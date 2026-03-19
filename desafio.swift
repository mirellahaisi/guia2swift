// Desafio 

class DispositivoEletronico {
    
    let marca: String
    var modelo: String
    var ligado: Bool = false
    
    private(set) var numeroSerie: String
    
    var preco: Double {
        willSet {
            print("O preço vai mudar de \(preco) para \(newValue)")
        }
        didSet {
            print("O preço foi alterado de \(oldValue) para \(preco)")
        }
    }
    
    var precoComDesconto: Double {
        return preco * 0.9
    }
    
    init(marca: String, modelo: String, preco: Double) {
        self.marca = marca
        self.modelo = modelo
        self.preco = preco
        self.numeroSerie = DispositivoEletronico.gerarNumeroSerie()
    }
    
    convenience init(marca: String, modelo: String) {
        self.init(marca: marca, modelo: modelo, preco: 99.99)
    }
    
    func ligar() {
        if !ligado {
            ligado = true
            print("Dispositivo ligado.")
        }
    }
    
    func desligar() {
        if ligado {
            ligado = false
            print("Dispositivo desligado.")
        }
    }
    
    func exibirDetalhes() {
        print("""
        Marca: \(marca)
        Modelo: \(modelo)
        Número de Série: \(numeroSerie)
        Preço: \(preco)
        Status: \(ligado ? "Ligado" : "Desligado")
        """)
    }
    
    func aplicarDesconto(percentual: Double) {
        preco -= preco * percentual / 100
    }
    
    deinit {
        print("Dispositivo \(modelo) removido da memória")
    }
    
    private static func gerarNumeroSerie() -> String {
        let numero = Int.random(in: 10000...99999)
        return "DEV\(numero)"
    }
}

final class Smartphone: DispositivoEletronico {
    
    var tamanhoTela: Double
    var temCamera: Bool
    
    init(marca: String, modelo: String, preco: Double, tamanhoTela: Double, temCamera: Bool) {
        self.tamanhoTela = tamanhoTela
        self.temCamera = temCamera
        super.init(marca: marca, modelo: modelo, preco: preco)
    }
    
    override func exibirDetalhes() {
        super.exibirDetalhes()
        print("Tamanho da Tela: \(tamanhoTela)")
        print("Tem câmera: \(temCamera ? "Sim" : "Não")")
    }
    
    func tirarFoto() {
        if ligado && temCamera {
            print("Foto tirada")
        } else {
            print("Não é possível tirar foto")
        }
    }
    
    deinit {
        print("Smartphone removido")
    }
}

class Notebook: DispositivoEletronico {
    
    var tamanhoTela: Double
    var capacidadeArmazenamento: Int
    
    init(marca: String, modelo: String, preco: Double, tamanhoTela: Double, capacidade: Int) {
        self.tamanhoTela = tamanhoTela
        self.capacidadeArmazenamento = capacidade
        super.init(marca: marca, modelo: modelo, preco: preco)
    }
    
    override func exibirDetalhes() {
        super.exibirDetalhes()
        print("Tamanho da Tela: \(tamanhoTela)")
        print("Armazenamento: \(capacidadeArmazenamento)GB")
    }
    
    deinit {
        print("Notebook removido")
    }
}

protocol Atualizavel {
    func atualizarSoftware()
}

extension Notebook: Atualizavel {
    func atualizarSoftware() {
        print("Software do notebook atualizado com sucesso!")
    }
}

extension String {
    func formatarParaNumeroSerie(tamanho: Int) -> String {
        let faltando = tamanho - self.count
        if faltando > 0 {
            return String(repeating: "0", count: faltando) + self
        }
        return self
    }
}

// Para representar um acessório como carregador, capa ou fone, o ideal é usar struct, porque ele é um tipo simples,
// sem necessidade de herança e sem identidade própria complexa. 

struct Acessorio {
    var nome: String
    var preco: Double
}

let d1 = Smartphone(marca: "Apple", modelo: "iPhone", preco: 5000, tamanhoTela: 6.1, temCamera: true)
let d2 = Notebook(marca: "Dell", modelo: "Inspiron", preco: 3500, tamanhoTela: 15.6, capacidade: 512)

let dispositivos: [DispositivoEletronico] = [d1, d2]

for d in dispositivos {
    d.exibirDetalhes()
    print("-----")
}

d1.ligar()
d1.tirarFoto()

d2.ligar()
d2.atualizarSoftware()

d1.aplicarDesconto(percentual: 20)
print("Preço com desconto: \(d1.precoComDesconto)")