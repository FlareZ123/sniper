import Std

/-! Independent near-clique comparison, Agent 47. Lean 4.36.0-rc2.
The forced-graph classification, subset incidence cover and asymptotic estimates
are proved in the accompanying paper. This module checks the oriented block-count
monotonicity, the one-mark half-loss and the exact signed/geometric tail budget. -/
namespace NearClique47

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [fac]; exact Nat.mul_pos (by omega) ih

theorem fac_step (n : Nat) : fac n ≤ fac (n+1) := by
  simp only [fac]
  calc
    fac n = 1 * fac n := by simp
    _ ≤ (n+1)*fac n := Nat.mul_le_mul_right _ (by omega)

/-- R(k,b) counts lists of distinct objects containing all b required objects,
with k optional objects. Split on the last optional object being present. -/
def R : Nat → Nat → Nat
  | 0, b => fac b
  | k+1, b => R k b + R k (b+1)

theorem R_req_mono (k b : Nat) : R k b ≤ R k (b+1) := by
  induction k generalizing b with
  | zero => exact fac_step b
  | succ k ih =>
    simp only [R]
    exact Nat.add_le_add (ih b) (ih (b+1))

theorem R_pos (k b : Nat) : 0 < R k b := by
  induction k generalizing b with
  | zero => exact fac_pos b
  | succ k ih =>
    simp only [R]
    have hp := ih b
    omega

/-- Removing the requirement from one required object increases the count.
Requiring it again loses at most half the lists. -/
theorem req_half (k b : Nat) :
    R k (b+1) ≤ R (k+1) b ∧ R (k+1) b ≤ 2*R k (b+1) := by
  simp only [R]
  have h := R_req_mono k b
  omega

theorem R_bound (k b : Nat) : R k b ≤ R (k+b) 0 := by
  induction b generalizing k with
  | zero => simp
  | succ b ih =>
    calc
      R k (b+1) ≤ R (k+1) b := (req_half k b).1
      _ ≤ R ((k+1)+b) 0 := ih (k+1)
      _ = R (k+(b+1)) 0 := by congr 1; omega

/-- Orienting a nonanchor block doubles its weight. -/
def F (k b : Nat) := 2^b * R k b

theorem F_mono_step (k b : Nat) : F (k+1) b ≤ F k (b+1) := by
  unfold F
  rw [Nat.pow_succ]
  have h := Nat.mul_le_mul_left (2^b) (req_half k b).2
  simpa [Nat.mul_assoc] using h

theorem F_step_upper (k b : Nat) : F k (b+1) ≤ 2 * F (k+1) b := by
  unfold F
  rw [Nat.pow_succ]
  calc
    2^b * 2 * R k (b+1) ≤ 2^b * 2 * R (k+1) b :=
      Nat.mul_le_mul_left _ (req_half k b).1
    _ = 2 * (2^b * R (k+1) b) := by ac_rfl

theorem F_monotone (k b d : Nat) : F (k+d) b ≤ F k (b+d) := by
  induction d generalizing k b with
  | zero => simp
  | succ d ih =>
    calc
      F (k+(d+1)) b = F ((k+d)+1) b := by rfl
      _ ≤ F (k+d) (b+1) := F_mono_step (k+d) b
      _ ≤ F k ((b+1)+d) := ih k (b+1)
      _ = F k (b+(d+1)) := by congr 1; omega

theorem F_bound (k b : Nat) : F k b ≤ 2^b * R (k+b) 0 :=
  Nat.mul_le_mul_left _ (R_bound k b)

/-- The loss of precisely one block is at most half the unrestricted
orientation budget for the larger number of blocks. -/
theorem one_block_loss (k b : Nat) :
    F k (b+1) - F (k+1) b ≤ 2^b * R (k+b+1) 0 := by
  have h := F_step_upper k b
  have h' := F_bound (k+1) b
  have he : k+1+b = k+b+1 := by omega
  rw [he] at h'
  omega

/-- For at least two marks the trivial common upper bound is covered
by the half-budget per mark; the zero/one-mark cases are supplied separately. -/
theorem marked_budget (M H U marks : Nat)
    (_hH : H ≤ M) (hM : M ≤ 2*U)
    (hzero : marks = 0 → M = H)
    (hone : marks = 1 → M-H ≤ U) : M-H ≤ marks*U := by
  by_cases h0 : marks = 0
  · simp [h0, hzero h0]
  by_cases h1 : marks = 1
  · simpa [h1] using hone h1
  have h2 : 2 ≤ marks := by omega
  exact Nat.le_trans (by omega) (Nat.mul_le_mul_right U h2)

/-- All odd-order differences are favorable. The signed comparison
only needs to pay the sum of even-order losses. -/
def signedLoss (xs : List (Bool × Nat)) : Int :=
  (xs.map (fun x => if x.1 then (x.2 : Int) else -(x.2 : Int))).sum

def adverse (xs : List (Bool × Nat)) : Nat :=
  (xs.map (fun x => if x.1 then 0 else x.2)).sum

theorem signed_adverse (xs : List (Bool × Nat)) :
    -(adverse xs : Int) ≤ signedLoss xs := by
  induction xs with
  | nil => simp [adverse, signedLoss]
  | cons x xs ih =>
    cases x with
    | mk b v =>
      cases b <;> simp [adverse, signedLoss] at ih ⊢ <;> omega

theorem strict_signed (first : Nat) (xs : List (Bool × Nat))
    (h : adverse xs < first) : 0 < (first : Int) + signedLoss xs := by
  have hl := signed_adverse xs
  omega

def pref (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => pref f n + f n

theorem pref_shift (f : Nat → Nat) (n : Nat) :
    pref f (n+1) = f 0 + pref (fun i => f (i+1)) n := by
  induction n with
  | zero => simp [pref]
  | succ n ih => simp only [pref] at ih ⊢; omega

theorem pref_cmp (f g : Nat → Nat) (D q n : Nat)
    (h : ∀ i, i < n → D*f i ≤ q*g i) : D*pref f n ≤ q*pref g n := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    have h0 := ih (fun i hi => h i (by omega))
    have h1 := h n (by omega)
    simp only [pref, Nat.mul_add]
    omega

theorem geom_tail (f : Nat → Nat) (D q n : Nat) (hq : q ≤ D)
    (h : ∀ i, i < n → D*f (i+1) ≤ q*f i) :
    (D-q)*pref f (n+1) ≤ D*f 0 := by
  have h0 := pref_cmp (fun i => f (i+1)) f D q n h
  have hs : pref f n ≤ pref f (n+1) := by simp [pref]
  have h1 := Nat.le_trans h0 (Nat.mul_le_mul_left q hs)
  have h2 : D*pref f (n+1) ≤ D*f 0+q*pref f (n+1) := by
    rw [pref_shift f n, Nat.mul_add]
    rw [← pref_shift f n] at *
    omega
  have he : (D-q)*pref f (n+1)+q*pref f (n+1)=D*pref f (n+1) := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hq]
  omega

/-- The first even-step ratio is exceptional. All later ones are smaller.
D0*f1≤q0*f0 and D*f(i+2)≤q*f(i+1) bound the complete finite tail. -/
theorem two_ratio (f : Nat → Nat) (D0 q0 D q n : Nat)
    (hD : q ≤ D) (hfirst : D0*f 1 ≤ q0*f 0)
    (hrest : ∀ i, i < n → D*f (i+2) ≤ q*f (i+1)) :
    (D0*(D-q))*pref f (n+2) ≤ (D0*(D-q)+D*q0)*f 0 := by
  have ht := geom_tail (fun i => f (i+1)) D q n hD (fun i hi => by
    simpa [Nat.add_assoc] using hrest i hi)
  have h1 := Nat.mul_le_mul_left D0 ht
  have h2 := Nat.mul_le_mul_left D hfirst
  have h3 : (D0*(D-q))*pref (fun i => f (i+1)) (n+1) ≤ D*q0*f 0 := by
    calc
      _ = D0*((D-q)*pref (fun i => f (i+1)) (n+1)) := by ac_rfl
      _ ≤ D0*(D*f 1) := h1
      _ = D*(D0*f 1) := by ac_rfl
      _ ≤ D*(q0*f 0) := h2
      _ = D*q0*f 0 := by ac_rfl
  rw [show n+2 = (n+1)+1 by omega, pref_shift, Nat.mul_add, Nat.add_mul]
  omega

/-- E1 even-tail ratio at x≤20/43: first 400/(6*1849), later 20/1849.
The coefficient on the first term is 5687/5487. -/
theorem E1_tail (f : Nat → Nat) (n : Nat)
    (hfirst : 5547*f 1 ≤ 200*f 0)
    (hrest : ∀ i, i < n → 1849*f (i+2) ≤ 20*f (i+1)) :
    5487*pref f (n+2) ≤ 5687*f 0 := by
  -- Using the reduced first ratio and the common denominator 1849.
  have h := two_ratio f 5547 200 1849 20 n (by decide) hfirst hrest
  omega

/-- E2 first ratio 200/1849, subsequent 100/5547.
The coefficient on the first term is 6047/5447. -/
theorem E2_tail (f : Nat → Nat) (n : Nat)
    (hfirst : 1849*f 1 ≤ 200*f 0)
    (hrest : ∀ i, i < n → 5547*f (i+2) ≤ 100*f (i+1)) :
    5447*pref f (n+2) ≤ 6047*f 0 := by
  have h := two_ratio f 1849 200 5547 100 n (by decide) hfirst hrest
  omega

/-- Exact rational comparisons for the 43/10 linear coefficient. -/
theorem rational_constants :
    10*(11374*5447 + 12094*5487) < 43*5487*5447 ∧
    4*12094 < 9*5447 := by decide

/-- Purely integer multiplication form of strict tail dominance. The
first-order margin T is measured in units of C, avoiding any division. -/
theorem margin_dominates (r b d C E1 E2 c T : Nat)
    (hr : 0 < r) (hb : 0 < b) (hd : 0 < d) (hC : 0 < C)
    (h1 : 5487*E1 ≤ 11374*r*C)
    (h2 : 5447*E2 ≤ 12094*C)
    (hc : d*c ≤ (d+1)*r*b)
    (hT : 86*d*r+45*r ≤ 20*d*T) : b*E1+c*E2 < b*T*C := by
  have hL1 : (5487*5447*d)*(b*E1) ≤ (11374*5447)*(d*r*b*C) := by
    calc
      _ = (5447*d*b)*(5487*E1) := by ac_rfl
      _ ≤ (5447*d*b)*(11374*r*C) := Nat.mul_le_mul_left _ h1
      _ = _ := by ac_rfl
  have hL2 : (5487*5447*d)*(c*E2) ≤ (12094*5487)*((d+1)*r*b*C) := by
    calc
      _ = (5487*(d*c))*(5447*E2) := by ac_rfl
      _ ≤ (5487*(d*c))*(12094*C) := Nat.mul_le_mul_left _ h2
      _ = (5487*12094*C)*(d*c) := by ac_rfl
      _ ≤ (5487*12094*C)*((d+1)*r*b) := Nat.mul_le_mul_left _ hc
      _ = _ := by ac_rfl
  have hL : (5487*5447*d)*(b*E1+c*E2) ≤
      (11374*5447+12094*5487)*(d*r*b*C)+(12094*5487)*(r*b*C) := by
    rw [Nat.mul_add]
    have hsplit : (12094*5487)*((d+1)*r*b*C) =
        (12094*5487)*(d*r*b*C)+(12094*5487)*(r*b*C) := by
      simp only [Nat.add_mul, Nat.one_mul, Nat.mul_add]
    rw [hsplit] at hL2
    rw [Nat.add_mul]
    omega
  have hpos : 0 < d*r*b*C := Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hd hr) hb) hC
  have hS1 : 20*(11374*5447+12094*5487)*(d*r*b*C) <
      (86*5487*5447)*(d*r*b*C) := by
    exact Nat.mul_lt_mul_of_pos_right (by decide) hpos
  have hS2 : 20*(12094*5487)*(r*b*C) ≤ (45*5487*5447)*(r*b*C) :=
    Nat.mul_le_mul_right _ (by decide)
  have hS : 20*((5487*5447*d)*(b*E1+c*E2)) <
      (5487*5447*b*C)*(86*d*r+45*r) := by
    have h := Nat.mul_le_mul_left 20 hL
    rw [Nat.mul_add, ← Nat.mul_assoc, ← Nat.mul_assoc] at h
    have hR : (5487*5447*b*C)*(86*d*r+45*r) =
      (86*5487*5447)*(d*r*b*C)+(45*5487*5447)*(r*b*C) := by
      rw [Nat.mul_add]
      congr 1 <;> ac_rfl
    rw [hR]
    omega
  have hF := Nat.mul_le_mul_left (5487*5447*b*C) hT
  have hG := Nat.lt_of_lt_of_le hS hF
  have hEq : (5487*5447*b*C)*(20*d*T) =
      (20*(5487*5447*d))*(b*T*C) := by ac_rfl
  rw [hEq, ← Nat.mul_assoc] at hG
  exact Nat.lt_of_mul_lt_mul_left hG

#print axioms req_half
#print axioms F_monotone
#print axioms one_block_loss
#print axioms marked_budget
#print axioms signed_adverse
#print axioms strict_signed
#print axioms two_ratio
#print axioms E1_tail
#print axioms E2_tail
#print axioms rational_constants
#print axioms margin_dominates
end NearClique47
