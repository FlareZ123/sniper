import Lean
namespace MixedUnit21
theorem bulk_identity (L v s b : Int) :
  (L+1)*(L+v+1)*(L+v)+s*b*(L+v+1)*(L+v)
  -(L+1)*(L+v)*(L+2*s*(b+1))+s*L*(b+2)*(L+1)
  = (L+1)*((v+1)*(L+v)-2*s*v)+s*v*(v-1)*b := by grind

theorem edge_identity (s b Q : Int) :
  Q*(s+b+1+(s-1)*(b+1))-s*s*(b+2) = s*(b+2)*(Q-s) := by grind

theorem witness_main : ((3+1: Int)*(71+3)-286*(3-1))*(286+71+1)+286*3*(3-1)*52 = -9576 := by decide

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => (choose n k)*(n+1)/(k+1)
set_option maxRecDepth 2000 in
set_option maxHeartbeats 0 in
theorem witness_sign : 409142448 * choose 338 52 < 9576 * choose 409 52 := by decide

#print axioms bulk_identity
#print axioms edge_identity
#print axioms witness_main
#print axioms witness_sign
end MixedUnit21
