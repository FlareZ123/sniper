import Std

/-! Arithmetic kernel for heterogeneous edge-scope overlap.
No Mathlib, no numerical oracle. The graph/palette gluing is analytic. -/

namespace EdgeScope58

inductive Cost (n : Nat) where
  | zero
  | coord (i : Fin n)
  | add (a b : Cost n)
  | max (a b : Cost n)
  | scale (a : Nat) (b : Cost n)
  deriving Repr

def Cost.eval {n : Nat} (z : Fin n → Nat) : Cost n → Nat
  | .zero => 0
  | .coord i => z i
  | .add a b => a.eval z + b.eval z
  | .max a b => Nat.max (a.eval z) (b.eval z)
  | .scale a b => a * b.eval z

theorem floor_cost {n : Nat} (q : Nat) (z : Fin n → Nat) (f : Cost n) :
    q * f.eval (fun i => z i / q) ≤ f.eval z := by
  induction f with
  | zero => simp [Cost.eval]
  | coord i => exact Nat.mul_div_le (z i) q
  | add a b ha hb =>
    simp only [Cost.eval, Nat.mul_add]
    exact Nat.add_le_add ha hb
  | max a b ha hb =>
    simp only [Cost.eval]
    change q * max (a.eval (fun i => z i / q)) (b.eval (fun i => z i / q)) ≤ max (a.eval z) (b.eval z)
    rcases Nat.le_total (a.eval (fun i => z i / q)) (b.eval (fun i => z i / q)) with h | h
    · rw [Nat.max_eq_right h]
      exact Nat.le_trans hb (Nat.le_max_right _ _)
    · rw [Nat.max_eq_left h]
      exact Nat.le_trans ha (Nat.le_max_left _ _)
  | scale a b hb =>
    simp only [Cost.eval]
    rw [← Nat.mul_assoc, Nat.mul_comm q a, Nat.mul_assoc]
    exact Nat.mul_le_mul_left a hb

theorem floor_cap {n : Nat} (q k : Nat) (z : Fin n → Nat) (f : Cost n)
    (hq : 0 < q) (h : f.eval z ≤ q * k) :
    f.eval (fun i => z i / q) ≤ k := by
  apply Nat.le_of_mul_le_mul_left _ hq
  exact Nat.le_trans (floor_cost q z f) h

/-- All the (possibly nested max/sum) coordinate cost inequalities
    survive quotient rounding simultaneously. -/
theorem floor_budget {n : Nat} (q k a : Nat) (z : Fin n → Nat) (i : Fin n)
    (f : Cost n) (hq : 0 < q)
    (h : q * k + f.eval z ≤ q * a + z i) :
    k + f.eval (fun j => z j / q) ≤ a + z i / q := by
  have hh : q * (k + f.eval (fun j => z j / q)) ≤ q * a + z i := by
    rw [Nat.mul_add]
    exact Nat.le_trans (Nat.add_le_add_left (floor_cost q z f) _) h
  have hdiv := (Nat.le_div_iff_mul_le (x := k + f.eval (fun j => z j / q))
    (y := q * a + z i) hq).2 (by simpa [Nat.mul_comm] using hh)
  rw [Nat.mul_add_div hq] at hdiv
  exact hdiv

theorem two_threshold_nonclosure (r s : Nat) (hr : 2 ≤ r) (hs : 2 ≤ s) :
    r - 1 < r ∧ s - 1 < s ∧ r ≤ 2 * (r - 1) ∧ s ≤ 2 * (s - 1) := by
  omega

/-- Power membership of (x^r,y) in the two-variable exponent model. -/
def PairPower (r k a b : Nat) : Prop :=
  ∃ t ≤ k, r * t ≤ a ∧ k - t ≤ b

theorem pair_power_iff (r k a b : Nat) (hr : 0 < r) :
    PairPower r k a b ↔ k ≤ a / r + b := by
  constructor
  · rintro ⟨t, ht, h1, h2⟩
    have hh := (Nat.le_div_iff_mul_le hr).2 (by simpa [Nat.mul_comm] using h1)
    omega
  · intro h
    refine ⟨k - b, by omega, ?_, by omega⟩
    have hh : k - b ≤ a / r := (Nat.sub_le_iff_le_add).2 h
    simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hr).1 hh

theorem pair_root (r k a b q : Nat) (_hr : 0 < r) (hq : 0 < q)
    (h : PairPower r (q*k) (q*a) (q*b)) : PairPower r k a b := by
  obtain ⟨t, ht, hta, htb⟩ := h
  have h1 : q * (k - b) ≤ t := by
    rw [Nat.mul_sub_left_distrib]
    omega
  have h2 : q * (r * (k - b)) ≤ q * a := by
    calc
      q * (r * (k - b)) = r * (q * (k - b)) := by
        rw [← Nat.mul_assoc, Nat.mul_comm q r, Nat.mul_assoc]
      _ ≤ r * t := Nat.mul_le_mul_left r h1
      _ ≤ q * a := hta
  exact ⟨k-b, by omega, Nat.le_of_mul_le_mul_left h2 hq, by omega⟩

#print axioms floor_cost
#print axioms floor_cap
#print axioms floor_budget
#print axioms two_threshold_nonclosure
#print axioms pair_power_iff
#print axioms pair_root

end EdgeScope58

namespace EdgeScope58

def coverBit (w c i : Nat) : Nat :=
  if i ≠ w ∧ (i + (if i < w then 1 else 0)) % 2 = c then 0 else 1

theorem coverBit_le (w c i : Nat) : coverBit w c i ≤ 1 := by
  by_cases h : i ≠ w ∧ (i + (if i < w then 1 else 0)) % 2 = c
  <;> simp [coverBit,h]

theorem coverBit_path (w c i : Nat) :
    1 ≤ coverBit w c i + coverBit w c (i+1) := by
  by_cases h₁ : i ≠ w ∧ (i + (if i < w then 1 else 0)) % 2 = c
  · by_cases h₂ : i+1 ≠ w ∧ (i+1 + (if i+1 < w then 1 else 0)) % 2 = c
    · exfalso
      rcases h₁ with ⟨h₁,p₁⟩
      rcases h₂ with ⟨h₂,p₂⟩
      by_cases hlt : i < w
      · have hlt' : i+1 < w := by omega
        simp [hlt,hlt'] at p₁ p₂
        omega
      · have hlt' : ¬ i+1 < w := by omega
        simp [hlt,hlt'] at p₁ p₂
        omega
    · simp [coverBit,h₁,h₂]
  · simp [coverBit,h₁]

theorem coverBit_wrap (r w c : Nat) (hw : w < 2*r+1) :
    1 ≤ coverBit w c (2*r) + coverBit w c 0 := by
  by_cases h₁ : 2*r ≠ w ∧ (2*r + (if 2*r < w then 1 else 0)) % 2 = c
  · by_cases h₂ : 0 ≠ w ∧ (0 + (if 0 < w then 1 else 0)) % 2 = c
    · exfalso
      rcases h₁ with ⟨h₁,p₁⟩
      rcases h₂ with ⟨h₂,p₂⟩
      have hlt : ¬ 2*r < w := by omega
      have hlt' : 0 < w := by omega
      simp [hlt,hlt'] at p₁ p₂
      omega
    · unfold coverBit
      rw [if_pos h₁, if_neg h₂]
      omega
  · unfold coverBit
    rw [if_neg h₁]
    omega

theorem coverBit_pair (w i : Nat) :
    coverBit w 0 i + coverBit w 1 i = if i = w then 2 else 1 := by
  unfold coverBit
  split <;> split <;> split <;> simp_all
  all_goals omega

def weight (w₁ w₂ i : Nat) : Nat :=
  if i = w₁ ∨ i = w₂ then 2 else 1

def budget (w₁ w₂ i : Nat) : Nat :=
  if i = w₁ ∨ i = w₂ then 3 else 1

def CycleCover (r : Nat) (d x : Nat → Nat) : Prop :=
  (∀ i < 2*r, d i ≤ x i ∨ d (i+1) ≤ x (i+1)) ∧
  (d (2*r) ≤ x (2*r) ∨ d 0 ≤ x 0)

def weightedBit (w₁ w₂ w c i : Nat) : Nat :=
  weight w₁ w₂ i * coverBit w c i

theorem weighted_is_cover (r w₁ w₂ w c : Nat) (hw : w < 2*r+1) :
    CycleCover r (weight w₁ w₂) (weightedBit w₁ w₂ w c) := by
  constructor
  · intro i _
    have h := coverBit_path w c i
    have h₁ := coverBit_le w c i
    have h₂ := coverBit_le w c (i+1)
    have hh : coverBit w c i = 1 ∨ coverBit w c (i+1) = 1 := by omega
    rcases hh with hh | hh
    · left; simp [weightedBit,hh]
    · right; simp [weightedBit,hh]
  · have h := coverBit_wrap r w c hw
    have h₁ := coverBit_le w c (2*r)
    have h₂ := coverBit_le w c 0
    have hh : coverBit w c (2*r) = 1 ∨ coverBit w c 0 = 1 := by omega
    rcases hh with hh | hh
    · left; simp [weightedBit,hh]
    · right; simp [weightedBit,hh]

theorem four_budget (w₁ w₂ i : Nat) (h : w₁ ≠ w₂) :
    weightedBit w₁ w₂ w₁ 0 i + weightedBit w₁ w₂ w₁ 1 i +
    (weightedBit w₁ w₂ w₂ 0 i + weightedBit w₁ w₂ w₂ 1 i)
    = 2 * budget w₁ w₂ i := by
  simp only [weightedBit, ← Nat.mul_add, coverBit_pair]
  by_cases h₁ : i = w₁
  · subst i
    simp [weight,budget,h]
  · by_cases h₂ : i = w₂
    · subst i
      simp [weight,budget,h₁]
    · simp [weight,budget,h₁,h₂]

def flag (d x : Nat → Nat) (i : Nat) : Nat := if d i ≤ x i then 1 else 0

theorem flag_le (d x : Nat → Nat) (i : Nat) : flag d x i ≤ 1 := by
  unfold flag
  split <;> omega

theorem flag_edge (d x : Nat → Nat) (i j : Nat)
    (h : d i ≤ x i ∨ d j ≤ x j) :
    1 ≤ flag d x i + flag d x j := by
  rcases h with h | h <;> simp [flag,h]

theorem two_flags_budget (w₁ w₂ : Nat) (a b : Nat → Nat) (i : Nat)
    (h : a i + b i ≤ budget w₁ w₂ i) :
    flag (weight w₁ w₂) a i + flag (weight w₁ w₂) b i ≤ 1 := by
  by_cases hw : i = w₁ ∨ i = w₂
  · simp only [flag, weight, budget, if_pos hw] at h ⊢
    split <;> split <;> omega
  · simp only [flag, weight, budget, if_neg hw] at h ⊢
    split <;> split <;> omega

theorem alternating_even (f : Nat → Nat) (r : Nat)
    (h : ∀ i < 2*r, f i + f (i+1) = 1) : f (2*r) = f 0 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    have h₀ : ∀ i < 2*r, f i + f (i+1) = 1 := by
      intro i hi
      apply h i
      omega
    have h₁ := h (2*r) (by omega)
    have h₂ := h (2*r+1) (by omega)
    have h₃ := ih h₀
    rw [show 2*(r+1) = 2*r+1+1 by omega]
    omega

theorem no_two_covers (r w₁ w₂ : Nat) (a b : Nat → Nat)
    (ha : CycleCover r (weight w₁ w₂) a)
    (hb : CycleCover r (weight w₁ w₂) b)
    (hbudget : ∀ i ≤ 2*r, a i + b i ≤ budget w₁ w₂ i) : False := by
  let f := flag (weight w₁ w₂) a
  let g := flag (weight w₁ w₂) b
  have hfg : ∀ i ≤ 2*r, f i + g i ≤ 1 := by
    intro i hi
    exact two_flags_budget w₁ w₂ a b i (hbudget i hi)
  have he : ∀ i < 2*r, f i + f (i+1) = 1 := by
    intro i hi
    have h1 : 1 ≤ f i + f (i+1) := flag_edge _ _ _ _ (ha.1 i hi)
    have h2 : 1 ≤ g i + g (i+1) := flag_edge _ _ _ _ (hb.1 i hi)
    have h3 := hfg i (by omega)
    have h4 := hfg (i+1) (by omega)
    omega
  have h1 : 1 ≤ f (2*r) + f 0 := flag_edge _ _ _ _ ha.2
  have h2 : 1 ≤ g (2*r) + g 0 := flag_edge _ _ _ _ hb.2
  have h3 := hfg (2*r) (by omega)
  have h4 := hfg 0 (by omega)
  have h5 := alternating_even f r he
  omega

/-- Literal four-factor root hole in every odd cycle, with two distinct
    doubled-weight vertices. Nonadjacency is needed only for local normality. -/
theorem weighted_odd_cycle_hole (r w₁ w₂ : Nat)
    (h₁ : w₁ < 2*r+1) (h₂ : w₂ < 2*r+1) (h : w₁ ≠ w₂) :
    (∃ a b c d : Nat → Nat,
      CycleCover r (weight w₁ w₂) a ∧
      CycleCover r (weight w₁ w₂) b ∧
      CycleCover r (weight w₁ w₂) c ∧
      CycleCover r (weight w₁ w₂) d ∧
      ∀ i ≤ 2*r, a i + b i + c i + d i ≤ 2 * budget w₁ w₂ i) ∧
    ¬ (∃ a b : Nat → Nat,
      CycleCover r (weight w₁ w₂) a ∧
      CycleCover r (weight w₁ w₂) b ∧
      ∀ i ≤ 2*r, a i + b i ≤ budget w₁ w₂ i) := by
  constructor
  · refine ⟨weightedBit w₁ w₂ w₁ 0, weightedBit w₁ w₂ w₁ 1,
      weightedBit w₁ w₂ w₂ 0, weightedBit w₁ w₂ w₂ 1,
      weighted_is_cover r w₁ w₂ w₁ 0 h₁,
      weighted_is_cover r w₁ w₂ w₁ 1 h₁,
      weighted_is_cover r w₁ w₂ w₂ 0 h₂,
      weighted_is_cover r w₁ w₂ w₂ 1 h₂, ?_⟩
    intro i _
    have hh := four_budget w₁ w₂ i h
    omega
  · rintro ⟨a,b,ha,hb,hbgt⟩
    exact no_two_covers r w₁ w₂ a b ha hb hbgt

#print axioms coverBit_path
#print axioms coverBit_wrap
#print axioms coverBit_pair
#print axioms weighted_is_cover
#print axioms four_budget
#print axioms alternating_even
#print axioms no_two_covers
#print axioms weighted_odd_cycle_hole

end EdgeScope58
