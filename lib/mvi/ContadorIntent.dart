// **INTENT (INTENCIÓN):** Clase base para todas las acciones del usuario.
abstract class ContadorIntent {}

// Intención de incrementar el contador.
class IncrementIntent extends ContadorIntent {}

// Intención de decrementar el contador.
class DecrementIntent extends ContadorIntent {}