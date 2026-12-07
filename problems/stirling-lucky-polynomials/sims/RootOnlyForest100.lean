import Std

namespace RootOnlyForest100

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [fac]; exact Nat.mul_pos (Nat.succ_pos _) ih

theorem fac_step (n : Nat) : fac n ≤ fac (n+1) := by
  simp only [fac]
  calc
    fac n = 1 * fac n := by simp
    _ ≤ (n+1)*fac n := Nat.mul_le_mul_right _ (by omega)

theorem fac_mono {a b : Nat} (h : a ≤ b) : fac a ≤ fac b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    simp [he]
  | succ b ih =>
    by_cases hab : a ≤ b
    · exact Nat.le_trans (ih hab) (fac_step b)
    · have he : a = b+1 := by omega
      simp [he]

theorem factorial_merge (x y : Nat) : fac (x+1) * fac (y+1) ≤ fac (x+y+1) := by
  induction y with
  | zero => simp [fac]
  | succ y ih =>
    have h : y+2 ≤ x+y+2 := by omega
    calc
      fac (x+1) * fac (y+1+1) = (y+2) * (fac (x+1)*fac (y+1)) := by
        change fac (x+1) * ((y+2)*fac (y+1)) = _
        ac_rfl
      _ ≤ (y+2)*fac (x+y+1) := Nat.mul_le_mul_left _ ih
      _ ≤ (x+y+2)*fac (x+y+1) := Nat.mul_le_mul_right _ h
      _ = fac (x+(y+1)+1) := by
        have eq : x+(y+1)+1 = (x+y+1)+1 := by omega
        rw [eq, fac]; rfl

-- The carry at a label's lower boundary stays fixed until its close.
-- Each displacement is that carry plus the occupancy contribution of pairs.
theorem pair_parity (a u v : Nat) :
    (a+1+2*u)%2 + (a+2*v)%2 = 1 := by omega

theorem nonroot_even_positive (a u v : Nat) (ha : 0 < a) :
    0 < a+1+2*u ∧ 0 < a+2*v ∧
      (a+1+2*u)%2 + (a+2*v)%2 = 1 := by
  exact ⟨by omega, by omega, pair_parity a u v⟩

-- If a skeleton singleton is external, its odd displacement cannot
-- equal a real node's size class strictly above it.
theorem external_size_exclusion (q t s : Nat)
    (hq : 0 < q) (h : 2*s = q+2*t+1) : t < s := by omega

-- The mathematical forest proof supplies E≤ell and 2(t+b)≤p+E.
theorem no_external_budget (p t b : Nat) (h : 2*(t+b) ≤ p) :
    t+b ≤ p/2 := by omega

theorem external_budget (p t b ell E : Nat)
    (he : 0 < E) (hE : E ≤ ell) (hl : ell ≤ t+b)
    (h : 2*(t+b) ≤ p+E) : t+b-ell+1 ≤ (p+1)/2 := by omega

#print axioms factorial_merge
#print axioms fac_mono
#print axioms pair_parity
#print axioms nonroot_even_positive
#print axioms external_size_exclusion
#print axioms no_external_budget
#print axioms external_budget

end RootOnlyForest100
