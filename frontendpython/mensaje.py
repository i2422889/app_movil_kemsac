from flask import Flask, request, jsonify
import pywhatkit
import datetime

app = Flask(__name__)

@app.route('/enviar_mensaje', methods=['POST'])
def enviar_mensaje():
    data = request.json

    telefono = data['telefono']
    placa = data['placa']
    marca = data['marca']
    modelo = data['modelo']

    mensaje = f"""
Hola 👋
Su vehículo:
Placa: {placa}
Marca: {marca}
Modelo: {modelo}

Ya está LISTO para entrega.
Gracias por confiar en nosotros.
"""

    try:
        ahora = datetime.datetime.now()
        hora = ahora.hour
        minuto = ahora.minute + 1

        pywhatkit.sendwhatmsg(
            f"+51{telefono}",
            mensaje,
            hora,
            minuto
        )

        return jsonify({"status": "ok"})

    except Exception as e:
        return jsonify({"error": str(e)})

if __name__ == '__main__':
    app.run(host="0.0.0.0", port=5000)                                                                                                                                                      