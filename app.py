from flask import Flask,request

app = Flask(__name__)

@app.route('/')
def index():
    return {'service': 'circuloop', 'status': 'running'}

@app.route('/health', methods=['GET'])
def health_check():
    return {'status':'ok'}

@app.route('/echo', methods=['POST'])
def echo():
    result = request.get_json(silent=True)
    if result is None:
        return {'error':'Invalid JSON'}, 400
    return result, 200

if __name__=='__main__':
    app.run(debug=True)