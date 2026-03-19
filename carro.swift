// 1. Classes, Objetos e Propriedades

class Carro{
    var marca: String
    var modelo: String
    
    var ano: Int{
        willSet{ 
            print("O ano do carro vai mudar de \(ano) para \(newValue)")
        }
    }
    init(marca: String, modelo: String, ano: Int) {
        self.marca = marca
        self.modelo = modelo
        self.ano = ano
    }
    
    func exibirInformacoes() {
        print("Marca: \(marca)")
        print("Modelo: \(modelo)")
        print("Ano: \(ano)")
    }
}

let carro1 = Carro(marca: "Toyota", modelo: "Corolla", ano: 2020)

carro1.exibirInformacoes()

carro1.ano = 2022