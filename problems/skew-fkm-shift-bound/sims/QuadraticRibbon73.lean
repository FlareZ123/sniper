import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuadraticRibbon73

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

-- Positive rational arithmetic with cross-multiplied natural comparisons.
abbrev Fr := Nat × Nat

def mulF (a b : Fr) : Fr := (a.1*b.1,a.2*b.2)
def subOneF (a : Fr) : Fr := (a.2-a.1,a.2)
def leF (a b : Fr) : Bool := decide (a.1*b.2 ≤ b.1*a.2)
def ltF (a b : Fr) : Bool := decide (a.1*b.2 < b.1*a.2)

def pUpper (n : Nat) : Fr := (n^n*100000^n,fac n*271828^n)
def edge (u v : Nat) : Fr :=
  (v*fac (u+v)*u^u*v^v,fac u*fac v*(u+v)^(u+v+1))
def upper (u v tail : Nat) : Fr := if v == tail then pUpper u else edge u v

def reserve : Nat → Fr
  | 1 => (1,2)
  | 2 => (3,8)
  | 3 => (5,16)
  | 4 => (9,32)
  | _ => (1,4)

def categoriesOK : Bool :=
  (List.range 5).all fun i => (List.range 5).all fun j =>
    if i == 0 && j == 0 then leF (upper 1 1 5) (1,4)
    else leF (upper (i+1) (j+1) 5)
      (mulF (983,1000) (mulF (reserve (i+1)) (subOneF (reserve (j+1)))))

theorem category_reserves : categoriesOK = true := by decide

theorem exponential_lower :
  271828*fac 9 < 100000*((List.range 10).map fun i => fac 9 / fac i).foldl (·+·) 0 := by decide

theorem edge_slack : ltF (mulF (401,400) (983,1000)) (79,80) = true := by decide

theorem one_cut_debt : ltF (mulF (mulF (2,1) (201,200)) (pUpper 1)) (4,5) = true := by decide

def tailFactor (n : Nat) : Fr := mulF (mulF (301,25) (401,400)) (pUpper n)
def tailProd (n : Nat) : Fr := ((List.range n).map fun i => tailFactor (i+10)).foldl mulF (1,1)

theorem finite_tail : (List.range 16).all (fun n => ltF (tailProd n) (13,1)) = true := by decide

theorem tail_decreases : ltF (tailFactor 25) (1,1) = true := by decide

theorem matching_step (x y c d e : Rat) (hx : 0 ≤ x)
    (hd : 0 ≤ 1-d) (hprev : c*x ≤ y) (hedge : e ≤ c*(1-d)) :
    d*y ≤ y-e*x := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hedge hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hprev hd
  have h3 : e*x ≤ (1-d)*y := by
    apply Rat.le_trans h1
    rw [Rat.mul_comm c (1-d), Rat.mul_assoc]
    exact h2
  apply Rat.le_sub_iff.mpr
  calc
    d*y + e*x ≤ d*y + (1-d)*y := Rat.add_le_add_left.mpr h3
    _ = (d + (1-d))*y := (Rat.add_mul d (1-d) y).symm
    _ = y := by rw [Rat.add_comm d (1-d), Rat.sub_add_cancel, Rat.one_mul]

#print axioms category_reserves
#print axioms edge_slack
#print axioms exponential_lower
#print axioms one_cut_debt
#print axioms finite_tail
#print axioms tail_decreases
#print axioms matching_step

end QuadraticRibbon73
