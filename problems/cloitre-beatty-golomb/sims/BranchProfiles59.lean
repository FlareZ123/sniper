import Std

namespace BranchProfiles59

-- Saturating Nat subtraction implements the zero padding when a 0 = 0.
def S (a : Nat → Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, n => S a k n + a (n-k)

def Mono (a : Nat → Nat) : Prop := ∀ n m, n ≤ m → a n ≤ a m

def UnitStep (a : Nat → Nat) : Prop := ∀ n, a (n+1) ≤ a n+1

theorem window_mono {a : Nat → Nat} (h : Mono a) (r n m : Nat) (hn : n ≤ m) :
    S a r n ≤ S a r m := by
  induction r with
  | zero => simp [S]
  | succ r ih =>
    simp only [S]
    exact Nat.add_le_add ih (h (n-r) (m-r) (by omega))

theorem window_upper {a : Nat → Nat} (h : Mono a) (r n : Nat) :
    S a r n ≤ r*a n := by
  induction r with
  | zero => simp [S]
  | succ r ih =>
    simp only [S, Nat.succ_mul]
    exact Nat.add_le_add ih (h (n-r) n (by omega))

theorem window_forward {a : Nat → Nat} (h : Mono a) (r n : Nat) :
    r*a n ≤ S a r (n+r-1) := by
  induction r with
  | zero => simp
  | succ r ih =>
    simp only [S, Nat.succ_mul]
    have hb : n+r+1-1-r = n := by omega
    have hb' : (n+(r+1)-1)-r = n := by omega
    rw [hb']
    exact Nat.add_le_add_right (Nat.le_trans ih (window_mono h r _ _ (by omega))) _

theorem anchor_sandwich {a : Nat → Nat} (h : Mono a) (r n : Nat)
    (eq : ∀ k, a (S a r k) = k) :
    S a r n ≤ a (r*n) ∧ a (r*n) ≤ S a r n+r-1 := by
  have hu := window_upper h r (S a r n)
  have hl := window_forward h r (S a r n)
  rw [eq] at hu hl
  constructor
  · have hh := h _ _ hu
    rw [eq] at hh
    exact hh
  · have hh := h _ _ hl
    rw [eq] at hh
    omega

theorem square_sandwich {a : Nat → Nat} (h : Mono a) (r n : Nat)
    (eq : ∀ k, a (S a r k) = k) :
    n ≤ a (r*a n) ∧ a (r*a n) ≤ n+r-1 := by
  have hu := h _ _ (window_upper h r n)
  have hl := h _ _ (window_forward h r n)
  rw [eq] at hu hl
  exact ⟨hu,hl⟩

-- Surjectivity follows from the actual anchor equation; unit steps are not an
-- additional property of a selected branch.
theorem forced_unit_step {a : Nat → Nat} (h : Mono a) (r : Nat)
    (eq : ∀ k, a (S a r k) = k) : UnitStep a := by
  intro n
  let k := S a r (a n+1)
  have he : a k = a n+1 := eq _
  have hn : n < k := by
    apply Nat.lt_of_not_ge
    intro hk
    have hb := h k n hk
    omega
  have hb := h (n+1) k (by omega)
  omega

theorem step_bound {a : Nat → Nat} (h : UnitStep a) (n k : Nat) :
    a (n+k) ≤ a n+k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hh := h (n+k)
    rw [← Nat.add_assoc]
    omega

theorem back_bound {a : Nat → Nat} (h : UnitStep a) (n j : Nat) :
    a n ≤ a (n-j)+j := by
  have hh := step_bound h (n-j) (min n j)
  have he : n-j+min n j=n := by omega
  rw [he] at hh
  omega

theorem triangular_bound {a : Nat → Nat} (h : UnitStep a) (r n : Nat) :
    2*(r*a n) ≤ 2*S a r n+r*(r-1) := by
  induction r with
  | zero => simp [S]
  | succ r ih =>
    have hb := back_bound h n r
    have he : (r+1)*(r+1-1) = r*(r-1)+2*r := by
      cases r with
      | zero => simp
      | succ r => simp only [Nat.succ_sub_one, Nat.succ_mul, Nat.mul_succ]; omega
    rw [he]
    simp only [S, Nat.succ_mul]
    omega

theorem dilation_bounds {a : Nat → Nat} (h : Mono a) (hs : UnitStep a)
    (r n : Nat) (eq : ∀ k, a (S a r k) = k) :
    2*(r*a n) ≤ 2*a (r*n)+r*(r-1) ∧ a (r*n) ≤ r*a n+r-1 := by
  have hb := anchor_sandwich h r n eq
  have ht := triangular_bound hs r n
  have hu := window_upper h r n
  constructor <;> omega

theorem source_dilation_bounds {a : Nat → Nat} (h : Mono a)
    (r n : Nat) (eq : ∀ k, a (S a r k) = k) :
    2*(r*a n) ≤ 2*a (r*n)+r*(r-1) ∧ a (r*n) ≤ r*a n+r-1 :=
  dilation_bounds h (forced_unit_step h r eq) r n eq

-- The strict anchor inversion used for the uniform power-law induction.
theorem strict_anchors {a : Nat → Nat} (h : Mono a) (r j k : Nat)
    (eq : ∀ i, a (S a r i) = i) (hj : j < k) : S a r j < S a r k := by
  apply Nat.lt_of_not_ge
  intro hh
  have hb := h _ _ hh
  rw [eq,eq] at hb
  omega

theorem inverse_anchors {a : Nat → Nat} (h : Mono a) (r n m : Nat)
    (eq : ∀ i, a (S a r i) = i) (hm : a n = m) (hp : 0 < m) :
    S a r (m-1) < n ∧ n < S a r (m+1) := by
  constructor
  · apply Nat.lt_of_not_ge
    intro hh
    have hb := h n (S a r (m-1)) hh
    rw [hm,eq] at hb
    omega
  · apply Nat.lt_of_not_ge
    intro hh
    have hb := h (S a r (m+1)) n hh
    rw [hm,eq] at hb
    omega

#print axioms window_forward
#print axioms anchor_sandwich
#print axioms square_sandwich
#print axioms triangular_bound
#print axioms forced_unit_step
#print axioms source_dilation_bounds
#print axioms strict_anchors
#print axioms inverse_anchors

end BranchProfiles59
