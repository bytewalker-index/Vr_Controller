extends Node


var ip_address : String = "";
var port : int  = 0;
var socket : PacketPeerUDP = null;

func _ready() -> void:
	ip_address = "";
	port = 0;
	socket = PacketPeerUDP.new();

func send_controller_data(data: Dictionary) -> void:
	var json_text = JSON.stringify(data)
	var packet = json_text.to_utf8_buffer()
	var result = socket.put_packet(packet)
	if result == OK:
		print("Sent: ", json_text)
	else:
		print("UDP send failed: ", result)
