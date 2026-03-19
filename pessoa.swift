// 2. Métodos, init e deinit

class Pessoa {
    var nome: String
    var idade: Int
    
    init(nome: String, idade: Int) {
        self.nome = nome
        self.idade = idade
        print("Pessoa \(nome) criada!")
    }

    func exibirInformacoes() {
        print("Nome: \(nome)")
        print("Idade: \(idade)")
    }

    deinit {
        print("Pessoa \(nome) sendo removida da memória.")
    }
}

var pessoa1: Pessoa? = Pessoa(nome: "Maria", idade: 25)

pessoa1?.exibirInformacoes()

pessoa1 = nil