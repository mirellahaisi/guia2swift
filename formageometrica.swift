// 5. Protocolos e Extensões

protocol FormaGeometrica {
    func calcularArea() -> Double
}

struct Retangulo: FormaGeometrica {
    
    var largura: Double
    var altura: Double
    
    func calcularArea() -> Double {
        return largura * altura
    }
}

let ret = Retangulo(largura: 5.0, altura: 3.0)

print(ret.calcularArea())