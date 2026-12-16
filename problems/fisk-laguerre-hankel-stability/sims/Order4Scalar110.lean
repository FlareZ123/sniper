import Std
namespace Order4Scalar110
set_option maxHeartbeats 0
set_option maxRecDepth 200000
-- Exact rational versions of every strict scalar margin in the analytic proof.
structure Q where
  num : Int
  den : Int
instance (n : Nat) : OfNat Q n := ⟨⟨Int.ofNat n,1⟩⟩
instance : Add Q := ⟨fun a b => ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩⟩
instance : Sub Q := ⟨fun a b => ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩⟩
instance : Mul Q := ⟨fun a b => ⟨a.num*b.num,a.den*b.den⟩⟩
instance : Div Q := ⟨fun a b => ⟨a.num*b.den,a.den*b.num⟩⟩
instance : Pow Q Nat := ⟨fun a n => ⟨a.num^n,a.den^n⟩⟩
instance : LT Q := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
def q (a b : Nat) : Q := ⟨a,b⟩

theorem root_and_grid :
  q 71 2 ^ 2 < 16^2*5 ∧ q 35 4 / q 71 2 < q 1 4 ∧
  q 35 100 ^ 2 * 80 < q 314 100 ^ 2 ∧
  q 22 7 ^ 2 < q 53 100 ^ 2 * q 71 2 ∧
  (1:Q) - q 21 20 ^ 2 * q 289 500 - q 1 36 > q 1 3 ∧
  (q 179 1000 / q 7 4 - q 67 1000) > q 53 1000 * (q 38 100+q 56 1000) ∧
  (1:Q) - q 13 10 ^ 2 * q 8000 (408^2) - q 1 4 > q 16 25 := by decide

theorem far :
  q (4*51+8) 51 / q 13 4 ^ 2 < q 2 5 ∧
  (1+q 3 51) / q 13 4 ^ 4 < q 1 100 ∧
  (q 1 100)*(1+q 2 5 ^ 2)^2/q 7 10 + q 1 100 < q 3 100 ∧
  (q 7 5)^2 < 2 ∧ (q 2 5 + 1)^2 < 2 := by decide

def improvement (L : Q) : Q := q 16 3 * (q 21 40 + L/250)/(1-L/250)
def b : Q := q 21 40 + q 3 250

theorem bulk :
  improvement 11 < q 13 4 ∧ improvement (q 13 4) < 3 ∧
  (q 133 9*b+3*(q 13 12+q 7 3*b+q 441 1600))/(1-q 3 250) < 17 ∧
  3^2+3*3+17 = (35:Nat) ∧
  q 13 12 ^ 2 - q 13 12 + 1 < q 21 20 ^ 2 ∧
  q 13 4 ^ 4 + 4 < 11^2 ∧
  q 13 4 ^ 4 * (q 13 4 ^ 4 +16) < 11^4 ∧
  q 13 4 ^ 4 +16 < q 23 2 ^ 2 ∧
  (q 13 4 ^ 4+16)^2 < 12^2*(q 13 4 ^ 4+4) ∧
  q 4 1*q 13 4/250+q 1540 (250^2) < q 77 1000 ∧
  q 4 1*q 13 4/250+q 3220 (250^2) < q 104 1000 ∧
  q 8 1*q 13 4/250+q 6720 (250^2) < q 212 1000 ∧
  2*(q 77 1000+q 212 1000+q 77 1000*q 212 1000)+2*q 104 1000+q 104 1000 ^ 2 < q 83 100 ∧
  q 83 100 ^ 2 < q 3 4 := by decide
#print axioms root_and_grid
#print axioms far
#print axioms bulk
end Order4Scalar110
