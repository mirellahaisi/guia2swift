// 6. Classes vs Structs

struct Ponto {
    var x: Int
    var y: Int
}

var ponto1 = Ponto(x: 10, y: 20)
var ponto2 = ponto1

ponto2.x = 30

print("Struct:")
print("ponto1.x =", ponto1.x)
print("ponto2.x =", ponto2.x)



class PontoClasse {
    var x: Int
    var y: Int
    
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
}

var ponto3 = PontoClasse(x: 10, y: 20)
var ponto4 = ponto3

ponto4.x = 30

print("\nClass:")
print("ponto3.x =", ponto3.x)
print("ponto4.x =", ponto4.x)


// Neste exemplo, a struct Ponto é um tipo de valor, ou seja, ao atribuir ponto1 para ponto2,
// é criada uma cópia independente. Por isso, ao alterar ponto2, ponto1 não é afetado.
// Já a class PontoClasse é um tipo de referência, então ponto3 e ponto4 apontam para o mesmo
// objeto na memória. Assim, ao alterar ponto4, ponto3 também é modificado.
// Isso demonstra a principal diferença entre struct (cópia) e class (referência).