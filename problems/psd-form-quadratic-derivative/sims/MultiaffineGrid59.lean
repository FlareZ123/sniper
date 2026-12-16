import Std

namespace MultiaffineGrid59

-- Denominator-cleared projection/Gram identities for a ternary block.
theorem triangle_null (a b c : Rat) :
    (a*a+b*b-c*c)+(a*a+c*c-b*b)=2*a*a := by grind

theorem triangle_sum (a b c : Rat) :
    c*(a*a+b*b-c*c)+b*(a*a+c*c-b*b)+a*(b*b+c*c-a*a)-2*a*b*c =
      (a+b-c)*(a+c-b)*(b+c-a) := by grind

theorem gram_third (a b c e : Rat) (h : 2*a*b*e=a*a+b*b-c*c) :
    a*a+b*b-2*a*b*e=c*c := by grind

-- Reciprocal chord inequality numerator, for any two positive endpoints.
theorem reciprocal_chord (a b x : Rat) :
    ((1-x)*a+x*b)*((1-x)*b+x*a)-a*b =
      (a-b)*(a-b)*x*(1-x) := by grind

def mass (ws : List (Nat × Nat)) (mask : Nat) : Nat :=
  (ws.filter fun p => p.1 &&& mask == mask).foldl (fun s p => s+p.2) 0

def valid (ms : List Nat) (den alpha beta : Nat) (ws : List (Nat × Nat)) : Bool :=
  mass ws 0 == den &&
  ws.all (fun p => p.1 < 2 ^ ms.length) &&
  (List.range ms.length).all (fun i =>
    mass ws (2^i) * ms[i]! == den &&
    (List.range i).all (fun j => mass ws (2^i + 2^j) * ms[i]! * ms[j]! == den)) &&
  mass ws (2^ms.length - 1) == alpha &&
  mass ws (2^ms.length - 2) == beta

-- Bit 0 is the arbitrary biased block, modeled by endpoints -1/2,1.
theorem c3_2222 : valid [3,2,2,2,2] 36 5 5
    [(24,4),(20,4),(12,4),(18,4),(10,4),(6,4),(1,3),(17,1),(9,1),(5,1),(3,1),(31,5)] = true := by decide

theorem c3_222 : valid [3,2,2,2] 36 5 5
    [(8,4),(4,4),(12,4),(2,4),(10,4),(6,4),(1,4),(9,1),(5,1),(3,1),(15,5)] = true := by decide

theorem c3_223 : valid [3,2,2,3] 36 4 4
    [(8,4),(4,6),(12,2),(2,6),(10,2),(6,4),(1,5),(5,1),(3,1),(7,1),(15,4)] = true := by decide

theorem c3_233 : valid [3,2,3,3] 18 2 2
    [(8,3),(4,3),(2,4),(10,1),(6,1),(1,3),(3,1),(15,2)] = true := by decide

theorem c3_224 : valid [3,2,2,4] 24 2 2
    [(8,2),(4,5),(12,1),(2,5),(10,1),(6,2),(1,4),(7,2),(15,2)] = true := by decide

theorem c3_2223 : valid [3,2,2,2,3] 36 4 4
    [(16,3),(24,2),(4,1),(20,1),(12,5),(2,1),(18,1),(10,5),(6,4),(22,1),(1,2),(9,2),(5,2),(3,2),(31,4)] = true := by decide

theorem c3_22222 : valid [3,2,2,2,2,2] 36 4 4
    [(48,2),(56,3),(36,3),(12,1),(44,1),(28,2),(34,1),(18,2),(10,3),(42,1),(38,1),(22,3),(14,1),(17,2),(9,2),(5,2),(35,2),(63,4)] = true := by decide

theorem c3_33 : valid [3,3,3] 9 1 1
    [(0,2),(4,2),(2,2),(1,2),(7,1)] = true := by decide

theorem c3_34 : valid [3,3,4] 36 3 3
    [(0,10),(4,6),(2,8),(1,8),(3,1),(7,3)] = true := by decide

theorem c3_24 : valid [3,2,4] 24 2 3
    [(0,5),(4,3),(2,7),(6,1),(1,4),(3,2),(7,2)] = true := by decide

theorem c3_23 : valid [3,2,3] 18 2 3
    [(0,3),(4,3),(2,5),(6,1),(1,3),(3,1),(7,2)] = true := by decide

-- Cost den/beta + (k-1)*den/(3*alpha) <=16.
def budget (k den alpha beta : Nat) : Bool :=
  3*alpha*den+(k-1)*den*beta <= 48*alpha*beta

theorem all_budgets :
    budget 3 36 5 5 = true ∧ budget 4 36 5 5 = true ∧
    budget 3 36 4 4 = true ∧ budget 2 18 2 2 = true ∧
    budget 2 24 2 2 = true ∧ budget 2 36 4 4 = true ∧
    budget 2 36 4 4 = true ∧ budget 3 9 1 1 = true ∧
    budget 2 36 3 3 = true ∧ budget 3 24 2 3 = true ∧
    budget 4 18 2 3 = true := by decide

-- Unbiased sign cubes, 4 bits: mass 1/12 on every singleton/pair,
-- mass 1/6 on all four. 5 bits: mass 1/12 on each pair, 1/6 on all five.
theorem sign4 : valid [2,2,2,2] 12 2 2
    [(1,1),(2,1),(4,1),(8,1),(3,1),(5,1),(9,1),(6,1),(10,1),(12,1),(15,2)] = true := by decide

theorem sign5 : valid [2,2,2,2,2] 12 2 2
    [(3,1),(5,1),(9,1),(17,1),(6,1),(10,1),(18,1),(12,1),(20,1),(24,1),(31,2)] = true := by decide

theorem triangle_reserve : 32-28=4 := by decide

theorem polygon_costs : 24<=16*2 ∧ 36*3<=16*8 ∧ 48*3<=16*16 ∧ 32*3<=16*8 := by decide

#print axioms triangle_null
#print axioms triangle_sum
#print axioms gram_third
#print axioms reciprocal_chord
#print axioms c3_2222
#print axioms c3_222
#print axioms c3_223
#print axioms c3_233
#print axioms c3_224
#print axioms c3_2223
#print axioms c3_22222
#print axioms c3_33
#print axioms c3_34
#print axioms c3_24
#print axioms c3_23
#print axioms all_budgets
#print axioms sign4
#print axioms sign5
#print axioms triangle_reserve
#print axioms polygon_costs
end MultiaffineGrid59
