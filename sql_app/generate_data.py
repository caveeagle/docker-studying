
import random

from mimesis import Person, Address
from mimesis.locales import Locale
from datetime import date

#######################################################
#######################################################
#######################################################

N = 80  # Number of fake users

# random inner ids:
ids = [f"Wu{n:04d}" for n in random.sample(range(10_000), N)]
assert len(ids) == len(set(ids)), "IDs are not unique"

# Generator for English personal data
person_en = Person(locale=Locale.EN)
address_en = Address(locale=Locale.EN)

BIG_CITIES = ["London", "Paris", "Berlin", "Madrid", "Rome",
    "Milan", "Barcelona", "Amsterdam", "Brussels", "Vienna",
    "Prague", "Warsaw", "Budapest", "Stockholm", "Copenhagen",
    "Tokyo", "Seoul", "Beijing", "Shanghai", "Hong Kong",
    "Singapore", "Bangkok", "Jakarta", "Mumbai", "Delhi" ]

# Generator for Russian city names
address_ru = Address(locale=Locale.RU)

#######################################################

users = []

for i in range(N):

    birth_date = person_en.birthdate(
        min_year=1950,
        max_year=2000
    )
    
    users.append({
        'name': person_en.full_name(),
        'birth_date': birth_date.isoformat(),
        'residence_city': random.choice(BIG_CITIES),
        'birth_city': address_ru.city(),    
        'inner_id': ids[i]
    })

print('Data created')
    
#######################################################
#######################################################
#######################################################

import mariadb

import config

#######################################

SERVER_IP       = config.SERVER_IP
DB_NAME         = config.DB_NAME
WRITE_USER      = config.WRITE_USER
WRITE_USER_PWD  = config.WRITE_USER_PWD

config = {
    'user': WRITE_USER,
    'password': WRITE_USER_PWD,
    'host': SERVER_IP,
    'database': DB_NAME,
    'port': 3306 # by default
}

#######################################

with mariadb.connect(**config) as conn:
    cur = conn.cursor()
    cur.execute("SELECT 1 FROM information_schema.tables WHERE table_schema=DATABASE() AND table_name='training_users'")
    assert cur.fetchone(), "Table 'training_users' does not exist"

print('Connection checked')

#######################################

RESET_BEFORE_INSERT = 1

if(RESET_BEFORE_INSERT):
    with mariadb.connect(**config) as conn:
        cur = conn.cursor()
        cur.execute("TRUNCATE TABLE training_users")  # Remove all rows and reset AUTO_INCREMENT
        conn.commit()  # Apply changes

if(1):
    try:
        with mariadb.connect(**config) as conn:
            cur = conn.cursor()
    
            sql = """
                INSERT INTO training_users
                (inner_id, name, birth_date, residence_city, birth_city)
                VALUES (?, ?, ?, ?, ?)
            """
    
            data = [
                (
                    u['inner_id'],
                    u['name'],
                    u['birth_date'],
                    u['residence_city'],
                    u['birth_city']
                )
                for u in users
            ]
    
            cur.executemany(sql, data)
            conn.commit()
    
    except mariadb.IntegrityError as e:
        print(f"Data integrity error: {e}")
    
    except mariadb.OperationalError as e:
        print(f"Operational error (connection or query issue): {e}")
    
    except mariadb.Error as e:
        print(f"MariaDB error: {e}")
    
    except Exception as e:
        print(f"Unexpected error: {e}")

print('Data inserted')

#######################################

print('Job finished!')    
    