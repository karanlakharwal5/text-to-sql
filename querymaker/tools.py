import psycopg2
from contextlib import contextmanager
from typing import Any, List

from langchain.tools import tool
from langchain_core.messages import ToolMessage
from langchain_core.messages.tool import ToolCall
from langchain_core.tools import BaseTool

from querymaker.logging import log, log_panel

def get_available_tools() ->List[BaseTool]:
    return [list_tables, sample_data, describe_table, execute_query]

def call_tool(tool_call: ToolCall) -> Any:
    tools_by_name = {tool.name: tool for tool in get_available_tools()}
    tool = tools_by_name[tool_call["name"]]
    response=tool.invoke(tool_call["args"])
    return ToolMessage(content=response, tool_call_id=tool_call["id"])

@contextmanager
def with_psql_cursor(readonly=True):
    conn = psycopg2.connect(
        dbname="shop_db",
        user="shopadmin",
        password="shoppass123",
        host="localhost",
        port=5432
    )
    cur = conn.cursor()
    try:
        yield cur
        if not readonly:
            conn.commit()
    except Exception:
        if not readonly:
            conn.rollback()
        raise
    finally:
        cur.close()
        conn.close()    

@tool(parse_docstring=True)
def list_tables(reasoning: str) -> str:
    """Lists all tables in the database, excluding system tables.
    
        Args:
            reasoning: A detailed explanation of why you need to see all the tables in relation to user query.
        
        Returns:
            String representation of table names in the database.
        """
    log_panel(title="List Tables Tool Called", content=f'Reasoning: {reasoning}')
    try:
        with with_psql_cursor() as cur:
            cur.execute("""
                SELECT table_name
                FROM information_schema.tables
                WHERE table_schema = 'public'
                AND table_type = 'BASE TABLE';
            """)
            tables = [row[0] for row in cur.fetchall()]
        return str(tables)
    except Exception as e:
        log(f"[red]Error in list_tables: {e}[/red]")
        return f"Error listing tables: {str(e)}"
    

@tool(parse_docstring=True)
def sample_data(table_name: str, reasoning: str, row_sample_size: int) -> str:
    """Retrieves a sample of rows from the specified table to understand the data structure and contento of the database.
    
    Args:
        table_name: Exact name of the table to sample data from (case-sensitive, no quotes needed).
        reasoning: A detailed explanation of why you need to see sample data from this table in relation to user query.
        row_sample_size: The number of rows to retrieve as a sample from the specified table.(recommended: 3-5 rows for readability)

    Returns:
        String with one row per line, showing all columns for each sampled row.
        """
    log_panel(title="Sample Data Tool Called", content=f'Table: {table_name}\nRows: {row_sample_size}\nReasoning: {reasoning}')
    try:
        with with_psql_cursor() as cur:
            cur.execute(f"SELECT * FROM {table_name} LIMIT {row_sample_size};")
            rows = cur.fetchall()
        return "\n".join(str(rows) for row in rows)
    except Exception as e:
        log(f"[red]Error sampling table: {e}[/red]")
        return f"Error sampling table: {str(e)}"
    
@tool(parse_docstring=True)
def describe_table(table_name: str, reasoning: str) -> str:
    """Returns detailed schema information about a table (columns, types, constraints) 
    
    Args:
        table_name: Exact name of the table to describe (case-sensitive, no quotes needed).
        reasoning: A detailed explanation of why you need to describe this table in relation to user query."""
    log_panel(title="Describe Table Tool Called", content=f'Table: {table_name}\nReasoning: {reasoning}')
    try:
        with with_psql_cursor() as cur:
            cur.execute(f"""
                SELECT column_name, data_type, is_nullable, column_default
                FROM information_schema.columns
                WHERE table_name = '{table_name}';
            """)
            columns = cur.fetchall()
        return "\n".join(str(col) for col in columns)
    except Exception as e:
        log(f"[red]Error describing table: {e}[/red]")
        return f"Error describing table: {str(e)}"
    
@tool(parse_docstring=True)
def execute_query(sql_query: str, reasoning: str) -> str:
    """Executes a SQL query against the database and returns the results.
    
    Args:
        sql_query: The properly formatted SQL query to execute (must be a SELECT statement for safety).
        reasoning: A detailed explanation of why this query is being run.

    Returns:
        String with query results."""
    log_panel(title="Execute Query Tool Called", content=f'Query: {sql_query}\nReasoning: {reasoning}')
    try:
        with with_psql_cursor() as cur:
            cur.execute(sql_query)
            results = cur.fetchall()
        return "\n".join(str(row) for row in results)
    except Exception as e:
        log(f"[red]Error executing query: {e}[/red]")
        return f"Error executing query: {str(e)}"