// 3. Herança, Polimorfismo e Encapsulamento

class Animal {
    var nome: String
    
    init(nome: String) {
        self.nome = nome
    }
    
    func fazerSom() {
        print("O \(nome) faz um som de animal.")
    }
}

class Cachorro: Animal {
    
    override func fazerSom() {
        print("O cachorro \(nome) late: Au Au!")
    }
}

let animal = Animal(nome: "Genérico")
animal.fazerSom()

let cachorro = Cachorro(nome: "Bolt")
cachorro.fazerSom()