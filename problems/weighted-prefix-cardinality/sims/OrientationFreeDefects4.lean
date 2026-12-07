import Std

namespace OrientationFreeDefects4

-- Elementary binomial lower bound (only the first two terms are needed).
theorem power_growth (r q : Nat) (hq : r+1 ≤ q) (k : Nat) :
    (r+k+1)*r^k ≤ q^(k+1) := by
  induction k with
  | zero => simpa using hq
  | succ k ih =>
    calc
      (r+(k+1)+1)*r^(k+1) = ((r+k+2)*r)*r^k := by
        simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_assoc]
      _ ≤ ((r+k+1)*(r+1))*r^k := by
        apply Nat.mul_le_mul_right
        simp only [Nat.mul_add, Nat.mul_one, Nat.add_mul]
        omega
      _ = ((r+k+1)*r^k)*(r+1) := by ac_rfl
      _ ≤ q^(k+1)*q := Nat.mul_le_mul ih hq
      _ = q^(k+1+1) := (Nat.pow_succ q (k+1)).symm

-- If repeated concatenation maps q^k realizations injectively into r^(k+1)
-- phase vectors for every k, then a single core has at most r realizations.
theorem capacity_from_powers (r q : Nat) (hr : 0 < r)
    (h : ∀ k : Nat, q^k ≤ r^(k+1)) : q ≤ r := by
  apply Nat.le_of_not_gt
  intro hn
  have hq : r+1 ≤ q := by omega
  let k := r*r
  have hp := power_growth r q hq k
  have hbound := h (k+1)
  have hlt : r*r < r+k+1 := by dsimp [k]; omega
  have hpos : 0 < r^k := Nat.pow_pos hr
  have ht := Nat.mul_lt_mul_of_pos_right hlt hpos
  have heq : r^(k+1+1) = (r*r)*r^k := by
    simp only [Nat.pow_succ]
    ac_rfl
  rw [heq] at hbound
  omega

-- The r consecutive possible inter-core gap phases each have capacity r.
-- If two full cores generate r*r distinct pairs across them, every gap is full.
theorem sum_cap (xs : List Nat) (r : Nat) (h : ∀ x ∈ xs, x ≤ r) :
    xs.sum ≤ xs.length*r := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [Nat.succ_mul]
    omega

theorem sum_full (xs : List Nat) (r : Nat) (h : ∀ x ∈ xs, x ≤ r)
    (hfull : xs.length*r ≤ xs.sum) : ∀ x ∈ xs, x = r := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := sum_cap xs r (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, Nat.succ_mul, List.sum_cons] at hfull
    have hae : a = r := by omega
    have hte : xs.length*r ≤ xs.sum := by omega
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · simpa [e] using hae
    · exact ih (fun y hy => h y (by simp [hy])) hte x e

theorem full_all_gap_phases (r : Nat) (xs : List Nat) (hlen : xs.length = r)
    (h : ∀ x ∈ xs, x ≤ r) (hpairs : r*r ≤ xs.sum) : ∀ x ∈ xs, x = r := by
  exact sum_full xs r h (by simpa [hlen] using hpairs)

-- Bounds needed for the induction on the numerator of (1-x^r)^k E_(e+k).
def degBound (r d k : Nat) : Nat := (k+2)*d-r

theorem degree_base_term (r d k : Nat) (hrd : r ≤ d) (hk : 1 ≤ k) :
    (k-1)*r+2*d ≤ degBound r d k := by
  have hm := Nat.mul_le_mul_left (k-1) hrd
  have heq : (k-1)*d+d=k*d := by
    obtain ⟨j,hj⟩ : ∃ j, k=j+1 := ⟨k-1, by omega⟩
    rw [hj]
    simp [Nat.add_mul]
  unfold degBound
  rw [Nat.add_mul]
  omega

theorem degree_product_term (r d k j : Nat) (hrd : r ≤ d)
    (hj : 1 ≤ j) (hjk : j ≤ k) :
    d+(j-1)*r+degBound r d (k-j) ≤ degBound r d k := by
  have hm := Nat.mul_le_mul_left (j-1) hrd
  have heq : (j-1)*d+d=j*d := by
    obtain ⟨l,hl⟩ : ∃ l, j=l+1 := ⟨j-1, by omega⟩
    rw [hl]
    simp [Nat.add_mul]
  have hk : (k-j)*d+j*d=k*d := by rw [← Nat.add_mul, Nat.sub_add_cancel hjk]
  have hb : r ≤ (k-j+2)*d := by
    rw [Nat.add_mul]
    omega
  unfold degBound
  rw [Nat.add_mul, Nat.add_mul]
  omega

-- The leading-pole recurrence after clearing powers of 1-x^r.
def poleNumerator (r q h : Nat) : Nat → Nat
  | 0 => h
  | k+1 => r^(k+1)*h+q*poleNumerator r q h k

theorem full_b_pole (r h k : Nat) :
    poleNumerator r r h k = r^k*(k+1)*h := by
  induction k with
  | zero => simp [poleNumerator]
  | succ k ih =>
    simp only [poleNumerator, ih, Nat.pow_succ, Nat.add_mul, Nat.mul_add]
    ac_rfl

theorem first_layer_pole (r q k : Nat) (hq : q ≤ r) :
    poleNumerator r q (r-q) k = r^(k+1)-q^(k+1) := by
  induction k with
  | zero => simp [poleNumerator]
  | succ k ih =>
    have hpow : q^(k+1) ≤ r^(k+1) := Nat.pow_le_pow_left hq _
    simp only [poleNumerator, ih]
    rw [Nat.mul_sub_left_distrib, Nat.mul_sub_left_distrib]
    have h1 : r^(k+1)*q ≤ r^(k+1)*r := Nat.mul_le_mul_left _ hq
    have h2 : q*q^(k+1) ≤ q*r^(k+1) := Nat.mul_le_mul_left _ hpow
    rw [show r^(k+1+1)=r^(k+1)*r from Nat.pow_succ r (k+1),
        show q^(k+1+1)=q^(k+1)*q from Nat.pow_succ q (k+1)]
    rw [Nat.mul_comm q (r^(k+1)), Nat.mul_comm q (q^(k+1))] at h2 ⊢
    omega

#print axioms capacity_from_powers
#print axioms full_all_gap_phases
#print axioms degree_base_term
#print axioms degree_product_term
#print axioms full_b_pole
#print axioms first_layer_pole

end OrientationFreeDefects4
