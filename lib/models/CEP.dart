class CEP{
  final String cep;
  final String logradouro;
  final String complemento;
  final String unidade;
  final String bairro;
  final String localidade;
  final String uf;
  final String estado;
  final String regiao;
  final String ibge;
  final String gia;
  final String ddd;
  final String siafi;

  CEP({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.unidade,
    required this.bairro,
    required this.localidade,
    required this.uf,
    required this.estado,
    required this.regiao,
    required this.ibge,
    required this.gia,
    required this.ddd,
    required this.siafi
  });

  factory CEP.fromJson(Map<String, dynamic> json){
    return CEP(
      cep: json["cep"],
      logradouro: json["logradouro"] ?? "Não informado/não possui",
      complemento: json["complemento"] != "" ? json["complemento"] : "Não informado/não possui",
      unidade: json["unidade"] != "" ? json["unidade"] : "Não informado/não possui",
      bairro: json["bairro"] ?? "Não informado/não possui",
      localidade: json["localidade"] ?? "Não informado/não possui",
      uf: json["uf"],
      estado: json["estado"],
      regiao: json["regiao"],
      ibge: json["ibge"] ?? "Não informado/não possui",
      gia: json["gia"] ?? "Não informado/não possui",
      ddd: json["ddd"],
      siafi: json["siafi"] ?? "Não informado/não possui"
    );
  }

  void mostrarDados(){
    print("$cep \n$uf");
  }
}