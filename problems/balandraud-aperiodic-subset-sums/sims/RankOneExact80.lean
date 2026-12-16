import Std

namespace RankOneExact80

-- Kneser and representation multiplicity give these two inequalities.
-- This theorem verifies their common integer consequence without division rounding.
theorem completionCap (b l I N : Nat) (hl : 0 < l)
    (hs : b + l - 1 <= N) (hp : b*l <= N*I) :
    b <= min (N-l+1) (N*I/l) := by
  apply Nat.le_min.mpr
  constructor
  · omega
  · exact (Nat.le_div_iff_mul_le hl).2 hp

-- Here h is the lifted subgroup order, q its index, L the minimum fibre,
-- d the projected full-fibre seed size, and z the remaining projected support.
theorem fullFibreCap (h q L N d z : Nat)
    (hL : L < h) (hd : 0 < d) (hz : 0 < z)
    (hs : q*L + (h-L)*(d+z-1) <= N)
    (hq : d+z-1 < q) :
    d <= min (q-1) ((N-q*L)/(h-L)) - z + 1 := by
  have hh : 0 < h-L := by omega
  have hm : (d+z-1)*(h-L) <= N-q*L := by
    rw [Nat.mul_comm]
    omega
  have hv := (Nat.le_div_iff_mul_le hh).2 hm
  have ht : d+z-1 <= min (q-1) ((N-q*L)/(h-L)) :=
    Nat.le_min.mpr ⟨by omega, hv⟩
  omega

-- Abstract invertible coordinate shear; no arithmetic-specific axiom.
def shear {A B : Type} (add : A -> A -> A) (f : B -> A)
    (x : A × B) : A × B := (add x.1 (f x.2), x.2)

def unshear {A B : Type} (sub : A -> A -> A) (f : B -> A)
    (x : A × B) : A × B := (sub x.1 (f x.2), x.2)

theorem shearLeftInverse {A B : Type} (add sub : A -> A -> A)
    (h : ∀ a b, sub (add a b) b = a) (f : B -> A) (x : A × B) :
    unshear sub f (shear add f x) = x := by
  cases x with
  | mk a b => simp [shear, unshear, h]

theorem shearRightInverse {A B : Type} (add sub : A -> A -> A)
    (h : ∀ a b, add (sub a b) b = a) (f : B -> A) (x : A × B) :
    shear add f (unshear sub f x) = x := by
  cases x with
  | mk a b => simp [shear, unshear, h]

theorem shearFixes {A B : Type} (add : A -> A -> A) (zero : A)
    (h : ∀ a, add a zero = a) (f : B -> A) (x : A × B)
    (hf : f x.2 = zero) : shear add f x = x := by
  cases x with
  | mk a b => simp_all [shear]

#print axioms completionCap
#print axioms fullFibreCap
#print axioms shearLeftInverse
#print axioms shearRightInverse
#print axioms shearFixes

end RankOneExact80
