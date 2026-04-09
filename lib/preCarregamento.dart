import 'package:flutter/material.dart';
import 'package:unifor_expo/opcoesEntrar.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';

class TelaPrecarregamento extends StatefulWidget {
  @override
  _TelaPrecarregamentoState createState() => _TelaPrecarregamentoState();
}

class _TelaPrecarregamentoState extends State<TelaPrecarregamento> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), _checkConnection);
  }

  void _checkConnection() async {
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());

    if (connectivityResult.contains(ConnectivityResult.wifi) || connectivityResult.contains(ConnectivityResult.mobile)) {

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => TelaOpcao()),
  );
} else {
  _mostrarPopUpReconectar(context);
}
  }

  Future<void> _mostrarPopUpReconectar(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Por favor conecte-se à internet'),
          actions: <Widget>[
            TextButton(
              child: Text('Sair'),
              onPressed: () {
                SystemNavigator.pop(); // Fecha o aplicativo
              },
            ),
            TextButton(
              child: Text('Tentar novamente'),
              onPressed: () {
                Navigator.of(context).pop();
                Future.delayed(Duration(seconds: 2), _checkConnection);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 0, 74, 247),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/Logo-anim.png',
                  height: constraints.maxHeight * 0.3,
                ),
                SizedBox(height: 20),
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
