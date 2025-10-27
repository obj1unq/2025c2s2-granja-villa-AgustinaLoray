import wollok.game.*
import personaje.*
import cultivos.*

class Aspersor {
    var property image
    var property position  
    const property direccionesLimitrofes = []

    method initialize() {
        self.direccionesLimitrofes().clear()
        self.direccionesLimitrofes().addAll(
            [
            game.at(position.x(), position.y()+1),    // norte
            game.at(position.x()+1, position.y()+1),  // noroeste
            game.at(position.x() +1, position.y()),   // oeste
            game.at(position.x()+1, position.y()-1),  // suroeste
            game.at(position.x(), position.y()-1),    // sur
            game.at(position.x()-1, position.y()-1),  // sureste
            game.at(position.x()-1,position.y()),     // este
            game.at(position.x()-1, position.y()+1)   // noreste
            ]
           )

    }

    method regarHacia(direccion) {
        var objs = game.getObjectsIn(direccion)
        if (not objs.isEmpty()) {
            objs.first().regar()
        }
    }

    method regarTodo(){
        direccionesLimitrofes.forEach({direccion => self.regarHacia(direccion) })
    }

    method esUnMercado() {
        return false
    }

    method regar() {
        
    }
}