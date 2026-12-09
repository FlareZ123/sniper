import Std

-- Scalar support for the analytic character proof.
theorem tripleDominance (r : Nat) (hr : 5 ≤ r) : 9*r*r < 3^r := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hr
  clear hr
  induction d with
  | zero => decide
  | succ d ih =>
    rw [show 5+(d+1) = (5+d)+1 by omega, Nat.pow_succ]
    have hp : 9*(5+d+1)*(5+d+1) < 9*(5+d)*(5+d)*3 := by
      simp only [Nat.add_mul, Nat.mul_add]
      omega
    exact Nat.lt_trans hp (Nat.mul_lt_mul_of_pos_right ih (by decide))

theorem centralRatioThree (l : Nat) (h : 3 ≤ l) : 3*(l+1) ≤ 4*l := by omega

def choose : Nat → Nat → Nat
  | 0,0 => 1
  | 0,_+1 => 0
  | _+1,0 => 1
  | n+1,k+1 => choose n k + choose n (k+1)

theorem firstLargeDominance : choose 14 7 > (15*15-1)*choose 4 2 := by decide

theorem orderNineDominance : choose 8 4 > 2*(27-1) := by decide

-- The only surviving half-sign character on U(20) is chi4 times chi5 squared.
def units20 : List Nat := [1,3,7,9,11,13,17,19]
def log5 (u : Nat) : Nat :=
  match u%5 with
  | 1 => 0
  | 2 => 1
  | 4 => 2
  | 3 => 3
  | _ => 0
def exponent (a b u : Nat) : Nat := (2*a*((u%4-1)/2)+b*log5 u)%4
def sign20 (u : Nat) : Int := if u<10 then 1 else -1
def reI (e : Nat) : Int := if e=0 then 1 else if e=2 then -1 else 0
def imI (e : Nat) : Int := if e=1 then 1 else if e=3 then -1 else 0
def coeff (a b : Nat) : Int × Int :=
  ((units20.map fun u => sign20 u * reI (exponent a b u)).sum,
   (units20.map fun u => sign20 u * imI (exponent a b u)).sum)

theorem support20 : ∀ a : Fin 2, ∀ b : Fin 4,
    coeff a.val b.val ≠ (0,0) ↔ a.val=1 ∧ b.val=2 := by decide

theorem modeAtThree : exponent 1 2 3 = 0 := by decide

#print axioms tripleDominance
#print axioms centralRatioThree
#print axioms firstLargeDominance
#print axioms orderNineDominance
#print axioms support20
#print axioms modeAtThree
