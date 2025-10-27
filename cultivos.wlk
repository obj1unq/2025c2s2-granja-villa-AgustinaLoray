import wollok.game.*
import personaje.*

class Maiz {
    var property position = game.at(1, 1)
    var property esBebe = null
    var property image = "corn_adult.png" 
    const property precio = 150

    method regar() {
        if (esBebe)
        {image = "corn_adult.png"
            esBebe = false }
    }

    method cosechar() {
        if (not esBebe)
        { personaje.listaDeVenta().add(self)
          game.removeVisual(self) }
    }

    method esVendida() {
        return self.precio()
    }

    method esUnMercado() {
        return false
    }
}

object maizBebe {
    var property image = "corn_baby.png"
    var property position = game.at(1,1)
    
    method regar() {
        game.removeVisual(self)
        game.addVisual(new Maiz(position = self.position(), esBebe = false))
    }

    method cosechar() {
        self.error("No se puede cosechar, es un maíz bebé")
    }

    method esVendida() {
        return 0
    }
}

class TrigoEtapa0 {
    var property position = game.at(1, 1)
    var property image = "wheat_0.png"

    method precio() {
        return 0
    }
     
    method regar() {
        game.removeVisual(self)
        game.addVisual(new TrigoEtapa1(position = self.position()))
    }

    method cosechar() {
        self.error("No se puede cosechar, todavía no está listo")
    }

    method esVendida() {
        return self.precio()
    }

    method esUnMercado() {
        return false
    }

}

class TrigoEtapa1 {
    var property position = game.at(1,1)
    var property image = "wheat_1.png"

    method regar() {
        game.removeVisual(self)
        game.addVisual(new TrigoEtapa2 (position = self.position()))
    }

    method cosechar() {
        self.error("No se puede cosechar, todavía no está listo")
    }

    method precio() {
        return 0
    }

    method esVendida() {
        return self.precio()
    }

    method esUnMercado() {
        return false
    }
}

class TrigoEtapa2 {
    var property position = game.at(1,1)
    var property image = "wheat_2.png"

    method regar() {
        game.removeVisual(self)
        game.addVisual(new TrigoEtapa3(position = self.position()))
    }

    method cosechar() {
        personaje.listaDeVenta().add(self)
        game.removeVisual(self)
    }

    method precio() {
        return 100
    }

    method esVendida() {
        return self.precio()
    }

    method esUnMercado() {
        return false
    }
}

class TrigoEtapa3 {
    var property position = game.at(1,1)
    var property image = "wheat_3.png"

    method regar() {
        // vuelve a etapa 0 
        game.removeVisual(self)
        game.addVisual(new TrigoEtapa0(position = self.position()))
    }

    method cosechar() {
        personaje.listaDeVenta().add(self)
        game.removeVisual(self)
    }

    method precio() {
        return 200
    }

    method esVendida() {
        return self.precio()
    }

    method esUnMercado() {
        return false
    }
}

class Tomaco {
    var property position = game.at(1, 1)
    var property image = "tomaco.png" 
    const property precio = 80

    method regar() {
        const ultimaFila = game.height() - 1
        if (position.y() == ultimaFila) {
            position = game.at(position.x(), 0)
        } else {
        position = game.at(position.x(), position.y() + 1)
        }
    }

    method cosechar() {
        personaje.listaDeVenta().add(self)
        game.removeVisual(self)
    }

    method esVendida() {
        return self.precio()
    }

    method esUnMercado() {
        return false
    }
}