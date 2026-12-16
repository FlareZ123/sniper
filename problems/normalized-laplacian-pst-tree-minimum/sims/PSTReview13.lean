import Std

namespace PSTReview13

-- A factor v^2-u^2, parameterized by positive odd u<v.
def gap (u v : Nat) : Nat := v*v-u*u

theorem odd_square (u : Nat) (hu : u % 2 = 1) : u*u % 8 = 1 := by
  have h : u % 8 = 1 ∨ u % 8 = 3 ∨ u % 8 = 5 ∨ u % 8 = 7 := by omega
  rw [Nat.mul_mod]
  rcases h with h|h|h|h <;> rw [h] <;> decide

theorem gap_multiple8 (u v : Nat) (hu : u % 2 = 1) (hv : v % 2 = 1) (hlt : u < v) :
    8 ∣ gap u v := by
  unfold gap
  have hs : u*u ≤ v*v := Nat.mul_le_mul (Nat.le_of_lt hlt) (Nat.le_of_lt hlt)
  have he := Nat.sub_add_cancel hs
  have h1 := odd_square u hu
  have h2 := odd_square v hv
  exact Nat.dvd_of_mod_eq_zero (by omega)

theorem gap_factor (u v : Nat) (_h : u ≤ v) : gap u v = (v-u)*(v+u) := by
  unfold gap
  rw [Nat.sub_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm u v]
  omega

theorem gap_positive (u v : Nat) (h : u < v) : 0 < gap u v := by
  rw [gap_factor u v (Nat.le_of_lt h)]
  exact Nat.mul_pos (Nat.sub_pos_of_lt h) (by omega)

theorem gap_ge8 (u v : Nat) (hu : u % 2 = 1) (hv : v % 2 = 1) (h : u < v) :
    8 ≤ gap u v := by
  have hp := gap_positive u v h
  have hd := gap_multiple8 u v hu hv h
  obtain ⟨k,hk⟩ := hd
  omega

-- The exact equality cases needed for the distinct-support-factor bounds.
theorem gap_eq8 (u v : Nat) (hu : u % 2 = 1) (hv : v % 2 = 1) (h : u < v)
    (he : gap u v = 8) : u = 1 ∧ v = 3 := by
  have h2 : 2 ≤ v-u := by omega
  have h4 : 4 ≤ v+u := by omega
  have hf := gap_factor u v (Nat.le_of_lt h)
  have hmul := Nat.mul_le_mul h2 (Nat.le_refl (v+u))
  have hsum : v+u ≤ 4 := by omega
  omega

theorem gap_eq16 (u v : Nat) (hu : u % 2 = 1) (hv : v % 2 = 1) (h : u < v)
    (he : gap u v = 16) : u = 3 ∧ v = 5 := by
  have h2 : 2 ≤ v-u := by omega
  have hf := gap_factor u v (Nat.le_of_lt h)
  have hmul := Nat.mul_le_mul h2 (Nat.le_refl (v+u))
  have hsum : v+u ≤ 8 := by omega
  by_cases hd : v-u = 2
  · rw [hd] at hf; omega
  · have h4 : 4 ≤ v-u := by omega
    have hmul2 := Nat.mul_le_mul h4 (Nat.le_refl (v+u))
    omega

theorem gap_ge16_of_ne8 (u v : Nat) (hu : u % 2 = 1) (hv : v % 2 = 1) (h : u < v)
    (he : gap u v ≠ 8) : 16 ≤ gap u v := by
  have hp := gap_positive u v h
  obtain ⟨k,hk⟩ := gap_multiple8 u v hu hv h
  omega

theorem gap_ge24_of_ne8_ne16 (u v : Nat) (hu : u % 2 = 1) (hv : v % 2 = 1) (h : u < v)
    (h8 : gap u v ≠ 8) (h16 : gap u v ≠ 16) : 24 ≤ gap u v := by
  have hp := gap_positive u v h
  obtain ⟨k,hk⟩ := gap_multiple8 u v hu hv h
  omega

def validPair (p : Nat × Nat) : Prop := p.1 % 2 = 1 ∧ p.2 % 2 = 1 ∧ p.1 < p.2

def pairGap (p : Nat × Nat) : Nat := gap p.1 p.2

theorem pair_ge8 (p : Nat × Nat) (h : validPair p) : 8 ≤ pairGap p :=
  gap_ge8 p.1 p.2 h.1 h.2.1 h.2.2

theorem pair_ge16 (p : Nat × Nat) (h : validPair p) (h8 : pairGap p ≠ 8) : 16 ≤ pairGap p :=
  gap_ge16_of_ne8 p.1 p.2 h.1 h.2.1 h.2.2 h8

theorem pair_ge24 (p : Nat × Nat) (h : validPair p) (h8 : pairGap p ≠ 8) (h16 : pairGap p ≠ 16) : 24 ≤ pairGap p :=
  gap_ge24_of_ne8_ne16 p.1 p.2 h.1 h.2.1 h.2.2 h8 h16

theorem pair_eq8 (p q : Nat × Nat) (hp : validPair p) (hq : validPair q)
    (ep : pairGap p = 8) (eq : pairGap q = 8) : p = q := by
  obtain ⟨p1,p2⟩ := p; obtain ⟨q1,q2⟩ := q
  obtain ⟨h1,h2⟩ := gap_eq8 p1 p2 hp.1 hp.2.1 hp.2.2 ep
  obtain ⟨h3,h4⟩ := gap_eq8 q1 q2 hq.1 hq.2.1 hq.2.2 eq
  simp_all

theorem pair_eq16 (p q : Nat × Nat) (hp : validPair p) (hq : validPair q)
    (ep : pairGap p = 16) (eq : pairGap q = 16) : p = q := by
  obtain ⟨p1,p2⟩ := p; obtain ⟨q1,q2⟩ := q
  obtain ⟨h1,h2⟩ := gap_eq16 p1 p2 hp.1 hp.2.1 hp.2.2 ep
  obtain ⟨h3,h4⟩ := gap_eq16 q1 q2 hq.1 hq.2.1 hq.2.2 eq
  simp_all

theorem two_gap_bound (p q : Nat × Nat) (hp : validPair p) (hq : validPair q) (hne : p ≠ q) :
    128 ≤ pairGap p * pairGap q := by
  by_cases h : pairGap p = 8
  · have hq8 : pairGap q ≠ 8 := fun e => hne (pair_eq8 p q hp hq h e)
    exact Nat.mul_le_mul (pair_ge8 p hp) (pair_ge16 q hq hq8)
  · exact Nat.mul_le_mul (pair_ge16 p hp h) (pair_ge8 q hq)

theorem two_ge16_bound (p q : Nat × Nat) (hp : validPair p) (hq : validPair q) (hne : p ≠ q)
    (h8p : pairGap p ≠ 8) (h8q : pairGap q ≠ 8) : 384 ≤ pairGap p * pairGap q := by
  by_cases h : pairGap p = 16
  · have hq16 : pairGap q ≠ 16 := fun e => hne (pair_eq16 p q hp hq h e)
    exact Nat.mul_le_mul (pair_ge16 p hp h8p) (pair_ge24 q hq h8q hq16)
  · exact Nat.mul_le_mul (pair_ge24 p hp h8p h) (pair_ge16 q hq h8q)

theorem three_gap_bound (p q r : Nat × Nat) (hp : validPair p) (hq : validPair q) (hr : validPair r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    3072 ≤ pairGap p * pairGap q * pairGap r := by
  by_cases ep : pairGap p = 8
  · have eq : pairGap q ≠ 8 := fun e => hpq (pair_eq8 p q hp hq ep e)
    have er : pairGap r ≠ 8 := fun e => hpr (pair_eq8 p r hp hr ep e)
    simpa [Nat.mul_assoc] using Nat.mul_le_mul (pair_ge8 p hp) (two_ge16_bound q r hq hr hqr eq er)
  · by_cases eq : pairGap q = 8
    · have er : pairGap r ≠ 8 := fun e => hqr (pair_eq8 q r hq hr eq e)
      have hm := Nat.mul_le_mul (pair_ge8 q hq) (two_ge16_bound p r hp hr hpr ep er)
      simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hm
    · by_cases er : pairGap r = 8
      · have hm := Nat.mul_le_mul (two_ge16_bound p q hp hq hpq ep eq) (pair_ge8 r hr)
        exact hm
      · have hm := Nat.mul_le_mul (Nat.mul_le_mul (pair_ge16 p hp ep) (pair_ge16 q hq eq)) (pair_ge16 r hr er)
        exact Nat.le_trans (by decide : 3072 ≤ 16*16*16) hm

def prod : List Nat → Nat
  | [] => 1
  | a::xs => a * prod xs

theorem prod_odd (xs : List Nat) (h : ∀ a ∈ xs, a % 2 = 1) : prod xs % 2 = 1 := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [prod, Nat.mul_mod, ha, ht]

theorem even_coefficient (C D : Nat) (us : List Nat)
    (hu : ∀ u ∈ us, u % 2 = 1)
    (h : C * prod us = 2*D) : 2 ∣ C := by
  have hp := prod_odd us hu
  have hm := congrArg (fun x : Nat => x % 2) h
  rw [Nat.mul_mod C (prod us) 2, hp] at hm
  exact Nat.dvd_of_mod_eq_zero (by omega)

theorem factor_product_divisible (xs : List Nat) (h : ∀ a ∈ xs, 8 ∣ a) :
    8^xs.length ∣ prod xs := by
  induction xs with
  | nil => simp [prod]
  | cons a xs ih =>
    obtain ⟨k,hk⟩ := h a (by simp)
    obtain ⟨l,hl⟩ := ih (fun b hb => h b (by simp [hb]))
    refine ⟨k*l, ?_⟩
    simp only [prod, List.length_cons, Nat.pow_succ, hk, hl]
    ac_rfl

theorem total_divisible (C m : Nat) (xs : List Nat) (hC : 2 ∣ C)
    (h : ∀ a ∈ xs, 8 ∣ a) (hm : m = C * prod xs) :
    2 * 8^xs.length ∣ m := by
  obtain ⟨k,hk⟩ := hC
  obtain ⟨l,hl⟩ := factor_product_divisible xs h
  refine ⟨k*l, ?_⟩
  rw [hm,hk,hl]
  ac_rfl

theorem pow_form (s : Nat) : 2 * 8^s = 2^(1+3*s) := by
  rw [Nat.pow_add, Nat.pow_mul]

theorem product_lower (xs : List Nat) (h : ∀ a ∈ xs, 8 ≤ a) : 8^xs.length ≤ prod xs := by
  induction xs with
  | nil => simp [prod]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    have hmul := Nat.mul_le_mul ha ht
    simpa [prod, Nat.pow_succ, Nat.mul_comm (8^xs.length) 8] using hmul

theorem minimum (C m : Nat) (xs : List Nat) (hC : 2 ≤ C)
    (hn : xs ≠ []) (h : ∀ a ∈ xs, 8 ≤ a) (hm : m = C * prod xs) : 16 ≤ m := by
  cases xs with
  | nil => contradiction
  | cons a xs =>
    have ha := h a (by simp)
    have ht := product_lower xs (fun b hb => h b (by simp [hb]))
    have hp : 1 ≤ prod xs := Nat.le_trans (Nat.one_le_pow _ _ (by decide)) ht
    have hmul := Nat.mul_le_mul hC (Nat.mul_le_mul ha hp)
    simpa [hm,prod] using hmul

theorem min_single (l u v : Nat) (hl : 1 ≤ l) (hu : u % 2 = 1) (hv : v % 2 = 1)
    (hlt : u < v) (hm : 2*l*gap u v = 16) : l = 1 ∧ u = 1 ∧ v = 3 := by
  have hg := gap_ge8 u v hu hv hlt
  have hmul := Nat.mul_le_mul (Nat.le_refl (2*l)) hg
  have hl1 : l = 1 := by omega
  subst l
  have he : gap u v = 8 := by omega
  exact ⟨rfl, gap_eq8 u v hu hv hlt he⟩

-- If the candidate's s=1 parameters attain 16 edges, r=1,d=9,k=7.
theorem minimum_tree_params (l u v r d k : Nat) (hl : 1 ≤ l)
    (hu : u % 2 = 1) (hv : v % 2 = 1) (hlt : u < v)
    (hm : 2*l*gap u v = 16) (hr : r = l*u*u)
    (hd : d*(r+1) = 2*l*v*v) (hk : d = k+2) : r = 1 ∧ d = 9 ∧ k = 7 := by
  obtain ⟨rfl,rfl,rfl⟩ := min_single l u v hl hu hv hlt hm
  simp at hr
  subst r
  omega

-- Rational random-walk representation on the arm-symmetric subspace of T_17.
-- D^{-1}A is similar to R, and the designated leaf degrees equal one.
abbrev SymVec := Rat × Rat × Rat × Rat

def walk17 (v : SymVec) : SymVec :=
  (v.2.1, (2*v.1+7*v.2.2.1)/9, (v.2.1+v.2.2.2)/2, v.2.2.1)

def scale (q : Rat) (v : SymVec) : SymVec :=
  (q*v.1, q*v.2.1, q*v.2.2.1, q*v.2.2.2)

def add (v w : SymVec) : SymVec :=
  (v.1+w.1, v.2.1+w.2.1, v.2.2.1+w.2.2.1, v.2.2.2+w.2.2.2)

def w1 : SymVec := (1,1,1,1)
def wm1 : SymVec := (1,-1,1,-1)
def w3 : SymVec := (1,1/3,-1/7,-3/7)
def wm3 : SymVec := (1,-1/3,-1/7,3/7)

theorem witness_modes : walk17 w1 = scale 1 w1 ∧ walk17 wm1 = scale (-1) wm1 ∧
    walk17 w3 = scale (1/3) w3 ∧ walk17 wm3 = scale (-1/3) wm3 := by decide +kernel

theorem witness_decomposition :
    add (add (scale (1/16) w1) (scale (1/16) wm1))
        (add (scale (7/16) w3) (scale (7/16) wm3)) = (1,0,0,0) := by decide +kernel

end PSTReview13
#print axioms PSTReview13.odd_square
#print axioms PSTReview13.gap_multiple8
#print axioms PSTReview13.gap_factor
#print axioms PSTReview13.gap_positive
#print axioms PSTReview13.gap_ge8
#print axioms PSTReview13.gap_eq8
#print axioms PSTReview13.gap_eq16
#print axioms PSTReview13.gap_ge16_of_ne8
#print axioms PSTReview13.gap_ge24_of_ne8_ne16
#print axioms PSTReview13.prod_odd
#print axioms PSTReview13.even_coefficient
#print axioms PSTReview13.factor_product_divisible
#print axioms PSTReview13.total_divisible
#print axioms PSTReview13.pow_form
#print axioms PSTReview13.product_lower
#print axioms PSTReview13.minimum
#print axioms PSTReview13.min_single
#print axioms PSTReview13.minimum_tree_params

#print axioms PSTReview13.pair_ge8
#print axioms PSTReview13.pair_ge16
#print axioms PSTReview13.pair_ge24
#print axioms PSTReview13.pair_eq8
#print axioms PSTReview13.pair_eq16
#print axioms PSTReview13.two_gap_bound
#print axioms PSTReview13.two_ge16_bound
#print axioms PSTReview13.three_gap_bound

#print axioms PSTReview13.witness_modes
#print axioms PSTReview13.witness_decomposition
