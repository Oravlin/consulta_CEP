import 'dart:js_interop';

import 'package:material_ui/material_ui.dart';
import '../models/CEP.dart';
import '../services/viacep_service.dart';
import '../models/erro.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});
  
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controleEditorTexto = TextEditingController();
  final ViacepService servico = ViacepService(); 
  bool carregando = false;
  dynamic cepInfo;
  Erro? erro = Erro(mensagem: "", tipo: "");

  Future<dynamic> pesquisar() async {
    setState(() {
      erro = Erro(mensagem: "", tipo: "");
    });

    if(controleEditorTexto.text.trim().length != 8){
      setState(() {
        erro = Erro(mensagem: "Erro! O CEP deve ter exatamente 8 caracteres!", tipo: "Erro de entrada");
      });
      print(erro!.mensagem);
      return erro;
    }

    setState(() {
      cepInfo = null;
    });

    setState(() {
      carregando = true;
    });

    try{
      cepInfo = await servico.buscarCEP(controleEditorTexto.text.trim());
    } catch(e){
      setState(() {
        carregando = false;
      });
      erro = Erro(mensagem: "Erro! Esse CEP não existe!", tipo: "CEP não existe");
      return erro;
    }

    setState(() {
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar CEP'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controleEditorTexto,
              decoration: InputDecoration(
                hintText: 'Digite o CEP',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(onPressed: pesquisar, icon: Icon(Icons.search))
              ),
            ),
            if (carregando) 
              const CircularProgressIndicator()
            else if (cepInfo != null || erro!.mensagem.isNotEmpty)
              buildInfo(context)
            ,
          ],
        ),
      ),
    );
    
  }

  Widget buildInfo(BuildContext context){
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(top: 10),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (erro!.mensagem.isEmpty)
              Text(
                "Logradouro: ${cepInfo?.logradouro}\n"
                "Complemento: ${cepInfo?.complemento}\n"
                "Unidade: ${cepInfo?.unidade}\n"
                "Bairro: ${cepInfo?.bairro}\n"
                "Localidade: ${cepInfo?.localidade}\n"
                "UF: ${cepInfo?.uf}\n"
                "Estado: ${cepInfo?.estado}\n"
                "Região: ${cepInfo?.regiao}\n"
                "IBGE: ${cepInfo?.ibge}\n"
                "GIA: ${cepInfo?.gia}\n"
                "DDD: ${cepInfo?.ddd}\n"
                "SIAFI: ${cepInfo?.siafi}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight(200)
                ),
              )
            else
              Text(
                erro!.mensagem,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red
                ),
              )
          ],
        ),
        )
    );
  }
}