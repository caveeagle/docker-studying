from datetime import date, datetime

from tabulate import tabulate

import mariadb

import safe_config

#######################################

### Change to your own parameters ! ###

SERVER_IP       = safe_config.SERVER_IP
DB_NAME         = safe_config.DB_NAME
READ_USER       = safe_config.READ_USER
READ_USER_PWD   = safe_config.READ_USER_PWD


#######################################

LIMIT = 8  # Number of output users  

# Параметры подключения
config = {
    'user': READ_USER,
    'password': READ_USER_PWD,
    'host': SERVER_IP,
    'database': DB_NAME,
    'port': 3306 
}

try:
    with mariadb.connect(**config) as conn:
        cur = conn.cursor(dictionary=True)

        cur.execute(
            """
            SELECT *
            FROM training_users
            ORDER BY inner_id
            LIMIT ?
            """,
            (LIMIT,)
        )
        
        today = date.today()
        
        table_data = []
        
        for row in cur.fetchall():
            birth = datetime.strptime(row["birth_date"], "%Y-%m-%d").date()
            age = today.year - birth.year

            table_data.append([
                row["inner_id"],
                row["name"],
                age,
                row["residence_city"],
                row["birth_city"]
            ])
            
        print(tabulate(
            table_data,
            headers=["Inner ID", "Name", "Age", "Residence City", "Birth City"],
            tablefmt="github"
        ))

except mariadb.Error as e:
    print(f"MariaDB error: {e}")
   