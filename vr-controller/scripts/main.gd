extends Control


var open_connect : Button = null;
var connect_panel : Panel = null;
var close_connect : Button = null;
var enter_connect : Button = null;
var ip_input : LineEdit = null;
var port_input : LineEdit = null;

func _ready() -> void:
	open_connect = self.find_child("open_connect");
	connect_panel = self.find_child("ConnectPanel");
	open_connect.pressed.connect(func():
		connect_panel.visible = true;
	);
	close_connect = self.find_child("close_connect");
	close_connect.pressed.connect(func():
		connect_panel.visible = false;
	);
	
	ip_input = self.find_child("ip_input");
	port_input = self.find_child("port_input");
	enter_connect = self.find_child("enter_connect");
	enter_connect.pressed.connect(func():
		GlobalState.ip_address = ip_input.text;
		GlobalState.port = port_input.text.to_int();
		GlobalState.socket = PacketPeerUDP.new();
		
		var result = GlobalState.socket.set_dest_address(GlobalState.ip_address, GlobalState.port)
		if result == OK:
			print("UDP sender ready!")
			GlobalState.send_controller_data({"test": "Hello from controller!"})
			self.find_child("ConnectionStatus").text = "Connected : " + GlobalState.ip_address + ":" + str(GlobalState.port);
		else:
			print("UDP setup failed: ", result)
			self.find_child("ConnectionStatus").text = "Not Connected";
		connect_panel.visible = false;
	);
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
