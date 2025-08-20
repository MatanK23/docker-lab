import os, time
from kafka import KafkaConsumer
import psycopg2

BOOTSTRAP = os.getenv("KAFKA_BOOTSTRAP", "kafka:9092")
TOPIC     = os.getenv("KAFKA_TOPIC", "test")
PG_DSN    = os.getenv("PG_DSN", "postgresql://app:app123@postgres:5432/appdb")

pg = psycopg2.connect(PG_DSN); pg.autocommit = True
cur = pg.cursor()
cur.execute("""CREATE TABLE IF NOT EXISTS events(
  id SERIAL PRIMARY KEY,
  payload TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
)""")

while True:
  try:
    consumer = KafkaConsumer(TOPIC, bootstrap_servers=[BOOTSTRAP],
                             auto_offset_reset='earliest',
                             enable_auto_commit=True)
    break
  except Exception as e:
    time.sleep(2)

for msg in consumer:
  cur.execute("INSERT INTO events(payload) VALUES (%s)", (msg.value.decode('utf-8', 'replace'),))
