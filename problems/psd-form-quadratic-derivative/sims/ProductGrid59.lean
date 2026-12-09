import Std

namespace ProductGrid59

def mass (ws : List (Nat × Nat)) (mask : Nat) : Nat :=
  (ws.filter fun p => p.1 &&& mask == mask).foldl (fun s p => s + p.2) 0

def valid (ms : List Nat) (den : Nat) (ws : List (Nat × Nat)) : Bool :=
  mass ws 0 == den &&
  ws.all (fun p => p.1 < 2 ^ ms.length) &&
  (List.range ms.length).all (fun i =>
    mass ws (2^i) * ms[i]! == den &&
    (List.range i).all (fun j => mass ws (2^i + 2^j) * ms[i]! * ms[j]! == den)) &&
  den < 16 * mass ws (2^ms.length - 1)

theorem c222222 : valid [2,2,2,2,2,2] 8
    [(9,1),(14,1),(19,1),(20,1),(34,1),(37,1),(56,1),(63,1)] = true := by decide
theorem c22223 : valid [2,2,2,2,3] 36
    [(3,4),(5,4),(6,4),(9,4),(10,4),(12,4),(16,3),(17,1),(18,1),(20,1),(24,1),(31,5)] = true := by decide
theorem c2224 : valid [2,2,2,4] 8
    [(1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(8,1),(15,1)] = true := by decide
theorem c2233 : valid [2,2,3,3] 36
    [(1,6),(2,6),(3,4),(4,4),(5,2),(6,2),(8,5),(9,1),(10,1),(11,1),(15,4)] = true := by decide
theorem c225 : valid [2,2,5] 20
    [(0,3),(1,5),(2,5),(3,3),(4,2),(7,2)] = true := by decide
theorem c234 : valid [2,3,4] 24
    [(0,5),(1,7),(2,4),(3,2),(4,3),(5,1),(7,2)] = true := by decide
theorem c333 : valid [3,3,3] 9
    [(0,2),(1,2),(2,2),(4,2),(7,1)] = true := by decide

def eqbit (a b : Bool) : Int := if a == b then 1 else 0
def allSame (a b c : Bool) : Int := if a == b && b == c then 1 else 0
theorem triple_eq (a b c : Bool) :
    2 * allSame a b c = eqbit a b + eqbit a c + eqbit b c - 1 := by
  cases a <;> cases b <;> cases c <;> decide
def bit (a : Bool) : Int := if a then 0 else 1
theorem midpoint_coefficient (a b c : Bool) :
    let k := bit a + bit b + bit c
    15 - 24*k + 8*k*k = 16*allSame a b c - 1 := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms c222222
#print axioms c22223
#print axioms c2224
#print axioms c2233
#print axioms c225
#print axioms c234
#print axioms c333
#print axioms triple_eq
#print axioms midpoint_coefficient

end ProductGrid59
