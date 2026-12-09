import Std

namespace TwoBiasCollision107

def mass (ws : List (Nat × Nat)) (mask : Nat) : Nat :=
  (ws.filter fun p => p.1 &&& mask == mask).foldl (fun s p => s+p.2) 0

def pairwise (ds : List Nat) (den : Nat) (ws : List (Nat × Nat)) : Bool :=
  mass ws 0 == den &&
  ws.all (fun p => p.1 < 2 ^ ds.length) &&
  (List.range ds.length).all (fun i =>
    mass ws (2^i) * ds[i]! == den &&
    (List.range i).all (fun j => mass ws (2^i + 2^j) * ds[i]! * ds[j]! == den))

-- Bits 0,1 arbitrary binary blocks, bits 2,3 uniform binary,
-- bit 4 uniform ternary. Entries use integer mass denominator 180.
def law223 : List (Nat × Nat) :=
  [(28,7),(29,7),(30,7),(31,9),
   (16,24),(17,2),(18,2),(19,2),(12,15),
   (4,17),(5,14),(6,14),(8,17),(9,14),(10,14),
   (1,3),(2,3),(3,9)]

theorem law223_valid : pairwise [3,3,2,2,3] 180 law223 = true ∧
    mass law223 28 = 30 ∧ mass law223 29 = 16 ∧
    mass law223 30 = 16 ∧ mass law223 31 = 9 := by decide

-- All four auxiliary means are 1/3; uniform blocks are ternary.
def law33 : List (Nat × Nat) := [(1,2),(2,2),(4,2),(8,2),(15,1)]

theorem law33_valid : pairwise [3,3,3,3] 9 law33 = true ∧
    mass law33 12 = 1 ∧ mass law33 13 = 1 ∧
    mass law33 14 = 1 ∧ mass law33 15 = 1 := by decide

-- Grouped 4-label arbitrary block followed by four fair bits.
def groupedLaw : List (Nat × Nat) :=
  [(1,3),(3,1),(5,1),(9,1),(17,1),
   (6,4),(10,4),(18,4),(12,4),(20,4),(24,4),(31,5)]

theorem grouped_valid : pairwise [3,2,2,2,2] 36 groupedLaw = true ∧
    mass groupedLaw 30 = 5 ∧ mass groupedLaw 31 = 5 := by decide

theorem corner223 : 16*16 <= 30*9 := by decide

theorem corner33 : 1*1 <= 1*1 := by decide

theorem product_excess (a b k x y : Rat) :
    a*(1+b*x+b*y)+(a*b*b+k)*x*y - a*(1+b*x)*(1+b*y) = k*x*y := by grind

theorem reciprocal_chord (a b x : Rat) :
    ((1-x)*a+x*b)*((1-x)*b+x*a)-a*b =
      (a-b)*(a-b)*x*(1-x) := by grind

-- Denominator-cleared values: C=507/32, r=5/507;
-- C=16; grouped C=72/5, r=1/9.
theorem exact_costs :
    3*16*5 = 30*8 ∧ 6*13*13*32 = 507*8*8 ∧
    16*32 = 507+5 ∧ 9*4*4 = 16*3*3 ∧
    36+36 = 72 ∧ 16*5*9 = 72*10 := by decide

#print axioms law223_valid
#print axioms law33_valid
#print axioms grouped_valid
#print axioms corner223
#print axioms corner33
#print axioms product_excess
#print axioms reciprocal_chord
#print axioms exact_costs

end TwoBiasCollision107
