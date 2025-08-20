import os
from flask import Flask, request, jsonify
from kafka import KafkaProducer
import psycopg2

BOOTSTRAP = os.getenv("KAFKA_BOOTSTRAP", "kafka:9092")
TOPIC     = os.getenv("KAFKA_TOPIC", "test")
PG_DSN    = os.getenv("PG_DSN", "postgresql://app:app123@postgres:5432/appdb")

app = Flask(__name__)
producer = KafkaProducer(bootstrap_servers=[BOOTSTRAP], value_serializer=lambda v: v.encode())

@app.route("/produce", methods=["POST"])
def produce():
    msg = str(request.get_json(force=True).get("message", "")).strip()
    if not msg: return jsonify(error="message required"), 400
    producer.send(TOPIC, msg); producer.flush()
    return jsonify(status="ok", sent=msg)

@app.route("/events", methods=["GET"])
def events():
    conn = psycopg2.connect(PG_DSN); cur = conn.cursor()
    cur.execute("SELECT id, payload, created_at FROM events ORDER BY id DESC LIMIT 50")
    rows = cur.fetchall(); cur.close(); conn.close()
    return jsonify([{"id":r[0], "payload":r[1], "created_at":r[2].isoformat()} for r in rows])

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
