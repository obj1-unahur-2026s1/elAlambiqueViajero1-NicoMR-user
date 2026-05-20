object luke {
  /*ESTADOS*/
  var lugaresVisitados = 0
  var ultimoRecuerdo = "llavero"
  var vehiculoActual = alambiqueVeloz

  /*FUNCIONES*/
  method viajarA(unDestino) {
    if (unDestino.puedeViajar(vehiculoActual)) {
        ultimoRecuerdo = unDestino.recuerdo()
        vehiculoActual.sufreConsecuencias()
        lugaresVisitados += 1
    }
  }
    method lugaresVisitados() = lugaresVisitados
    method ultimoRecuerdo() = ultimoRecuerdo

  method cambiarVehiculoActual(nuevoVehiculo) {
    vehiculoActual = nuevoVehiculo
  }
}

object paris {
  method recuerdo() = "llavero de la torre eiffel" 
  method puedeViajar(vehiculoActual) = vehiculoActual.combustible() > 0
}

object buenosAires {
   var property presidenteActual = true
   method recuerdo() {
     if (presidenteActual) {
        return "mate con yerba"
     }
     else {
        return "mate sin yerba"
     }
   }
   method puedeViajar(vehiculoActual) = vehiculoActual.esRapido()
}

object bagdad {
  var property recuerdoCambia = "bidón con petróleo crudo" 
  method recuerdo() = recuerdoCambia
  method puedeViajar(vehiculoActual) = true 
}

object lasVegas {
  var property conmemoracion = paris
  method recuerdo() = conmemoracion.recuerdo()
  method puedeViajar(vehiculoActual) = conmemoracion.puedeViajar(vehiculoActual)
}

object alambiqueVeloz {
  var combustible = 100
  method esRapido() = true
  method sufreConsecuencias() {
    combustible -= 10
  }
  method combustible() = combustible

}