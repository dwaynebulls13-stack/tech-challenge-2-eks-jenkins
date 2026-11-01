
from flask import Flask
import time

app = Flask(__name__)


@app.route('/')
def home():
    return 'Hello, World!'


@app.route('/cpu-test')
def cpu_test():
    # Perform CPU calculations for approximately 2 seconds.
    # This endpoint is for controlled autoscaling tests only.
    end_time = time.monotonic() + 2
    result = 0

    while time.monotonic() < end_time:
        result += 1

    return f'CPU test complete. Iterations: {result}'


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
