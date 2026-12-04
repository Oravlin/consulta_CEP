import '../models/CEP.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ViacepService {
  Future<dynamic> buscarCEP(String cep) async{
    final urlBusca = 'https://viacep.com.br/ws/$cep/json/';
    final respostaBusca = await http.get(Uri.parse(urlBusca));
    final dadosCEP = json.decode(respostaBusca.body);
    var infoCEP = CEP.fromJson(dadosCEP);
    return infoCEP;
  }
}