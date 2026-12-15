import PunctureSparse132
import PunctureBridge132
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace DavenportPunctureSample132
open DavenportPunctureDual132 DavenportPunctureBridge132

def decode (a : Nat) : V := fun i => ⟨(a / 5^i.val)%5, by omega⟩
def sample : Fin 12 → V := fun i => decode ([1,1,5,5,13,13,25,25,125,125,29,29] : List Nat)[i.val]!
def cert : List Entry := [(0,2),(1,1),(2,4),(6,4),(7,1),(8,2),(9,2),(10,4),(14,1),(15,1),(24,2),(25,2),(26,4),(30,1),(31,3),(32,3),(37,1),(38,1),(43,1),(46,3),(47,4),(56,1),(60,1),(61,2),(62,3),(96,3),(97,4),(102,1),(121,1),(128,1)]

theorem sample_zero_rejection : sparseCheck (punctureRows sample 0 (decode 0)) cert=true := by decide
#print axioms sample_zero_rejection
end DavenportPunctureSample132
