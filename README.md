### text-to-sql

This project demonstrates how Large Language Models (LLMs) can bridge the gap between human language and structured databases by translating user input into accurate SQL queries.

#### Database

We have a retail data, that has the following tables:
| Table Name | Columns |
| -------------- | ------------------------------------------------------------------------------------------- |
| `customers` | customer_id, first_name, last_name, email, signup_date, country |
| `products` | product_id, product_name, category, price |
| `transactions` | transaction_id, customer_id, product_id, transaction_date, quantity, amount, payment_method |

#### Setting up the Project:

1. Use the uv package manager to sync the package dependencies. `uv sync`
2. source/activate the environment created by `uv`
3. Startup the database container, which contains the relevant db schema: `docker-compose up -d`. This will create a PostgreSQL container and load the init-db1.sql
4. run the app `uv run streamlit run app.py`

#### Interface

The screenshot demonstrates how the agent responds to user queries:
Sample:

- Output from the natural language query to processed SQL by the agent:
  ![sample_screenshots/text-to-sql.png](./sample_screenshots/text-to-sql.png)
- While the app is running, it logs its reasoning and the tools it is using
  ![sample_screenshots/Reasoning.png](./sample_screenshots/Reasoning.png)
