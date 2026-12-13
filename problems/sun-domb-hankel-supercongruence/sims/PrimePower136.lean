
import Std
set_option autoImplicit false

theorem pair_correction (p a b c d : Int) :
    (a+p*b)*(c+p*d) - (a*c+p*(a*d+b*c)) = p*p*(b*d) := by
  grind

def lowProd : List (Int × Int) → Int
  | [] => 1
  | x :: xs => x.1 * lowProd xs

def linearProd : List (Int × Int) → Int
  | [] => 0
  | x :: xs => x.2 * lowProd xs + x.1 * linearProd xs

def fullProd (p : Int) : List (Int × Int) → Int
  | [] => 1
  | x :: xs => (x.1 + p*x.2) * fullProd p xs

theorem linearization (p : Int) (xs : List (Int × Int)) :
    ∃ r : Int, fullProd p xs = lowProd xs + p*linearProd xs + p*p*r := by
  induction xs with
  | nil => exact ⟨0, by simp [fullProd, lowProd, linearProd]⟩
  | cons x xs ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨x.1*r + x.2*linearProd xs + p*x.2*r, ?_⟩
    simp only [fullProd, lowProd, linearProd, hr]
    grind

theorem tail_exponent (M d r : Int) :
    (M-1-r) - (d+1)*M = -1-d*M-r := by
  grind

theorem valuation_gap (e p d : Int) :
    (p-1)*e-d*e = (p-1-d)*e := by
  grind

theorem carry_pair_bound (p a b : Nat) (hp : 0 < p) (ha : a < p) (hb : b < p) :
    a + p*b < p*p := by
  have hb' : b+1 ≤ p := by omega
  have h1 : p*(b+1) ≤ p*p := Nat.mul_le_mul_left p hb'
  rw [Nat.mul_add, Nat.mul_one] at h1
  omega

theorem exponent_congruence (p k e : Int) (h : e-k = (p-1)*((e-k)/(p-1))) :
    ∃ v : Int, p*e-p*k = p*(p-1)*v := by
  exact ⟨(e-k)/(p-1), by grind⟩

#print axioms pair_correction
#print axioms linearization
#print axioms tail_exponent
#print axioms valuation_gap
#print axioms carry_pair_bound
#print axioms exponent_congruence
