// 4. Override e Final

class Funcionario {
    var nome: String
    var salario: Double
    
    init(nome: String, salario: Double) {
        self.nome = nome
        self.salario = salario
    }
    
    func calcularSalario() -> Double {
        return salario
    }
}

class Gerente: Funcionario {
    
    final override func calcularSalario() -> Double {
        return salario + 2000 
    }
}

let funcionario = Funcionario(nome: "João", salario: 3000)
print(funcionario.calcularSalario())

let gerente = Gerente(nome: "Maria", salario: 5000)
print(gerente.calcularSalario())