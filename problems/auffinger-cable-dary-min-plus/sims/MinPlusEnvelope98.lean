import Std

namespace MinPlusEnvelope98

/-- Tail-difference energy and its reflection cross term. For truncated
means at integer k, the list entries are D_j=P(Y>=j)-P(X>=j), j=1..k.
The sum branch's signed midpoint gap is minus cross(ds,ds.reverse);
the minimum branch's gap is energy(ds). -/
def energy (xs : List Rat) : Rat := (xs.map (fun x => x*x)).sum
def cross (xs ys : List Rat) : Rat := (List.zipWith (fun x y => x*y) xs ys).sum

private theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

theorem energy_nonneg (xs : List Rat) : 0 ≤ energy xs := by
  induction xs with
  | nil => simp [energy]
  | cons x xs ih =>
    have hx := square_nonneg x
    simp [energy] at ih ⊢
    grind

theorem cross_le_energy (xs ys : List Rat) (h : xs.length = ys.length) :
    2 * cross xs ys ≤ energy xs + energy ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => simp [cross,energy]; grind
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have hlen : xs.length=ys.length := by simpa using h
      have ht := ih ys hlen
      have hs := square_nonneg (x-y)
      simp [cross,energy,List.zipWith] at ht ⊢
      grind

theorem reflected_cross_le_energy (xs : List Rat) : cross xs xs.reverse ≤ energy xs := by
  have h := cross_le_energy xs xs.reverse (by simp)
  have he : energy xs.reverse = energy xs := by simp [energy, List.map_reverse, List.sum_reverse]
  rw [he] at h
  grind

/-- The literal midpoint truncated-mean gap after discrete summation by
parts is nonnegative for every finite tail difference and 0<=p<=1/2. -/
theorem midpoint_gap_nonneg (p : Rat) (hp0 : 0 ≤ p) (hp1 : p ≤ 1/2) (ds : List Rat) :
    0 ≤ (1-p)*energy ds-p*cross ds ds.reverse := by
  have hc := reflected_cross_le_energy ds
  have he := energy_nonneg ds
  have hm := Rat.mul_le_mul_of_nonneg_left hc hp0
  have hq : 0 ≤ 1-2*p := by grind
  have hb := Rat.mul_nonneg hq he
  grind

/-- Increasing concavity on integer mass values. -/
def IncConcave (phi : Nat → Rat) : Prop :=
    (∀ a b : Nat, a ≤ b → phi a ≤ phi b) ∧
    (∀ a b : Nat, a ≤ b → phi (b+1)-phi b ≤ phi (a+1)-phi a)

def delta (phi : Nat → Rat) (a b c : Nat) : Rat :=
    phi (min (a+b) c) - phi (min a (b+c)) +
      phi (min a b+c) - phi (a+min b c)

/-- The mixed-gate rotation gain is monotone in the outer mass c. This
is the pointwise step needed for the stochastic rotation lemma. -/
theorem rotation_step (phi : Nat → Rat) (hphi : IncConcave phi) (a b c : Nat) :
    delta phi a b c ≤ delta phi a b (c+1) := by
  obtain ⟨hm,hc⟩ := hphi
  have h1 : phi (min (a+b) c) - phi (min a (b+c)) ≤
      phi (min (a+b) (c+1)) - phi (min a (b+(c+1))) := by
    by_cases h : b+c<a
    · have hbc : b+c+1≤a := by omega
      have hca : c+1≤a+b := by omega
      have hcc : c≤a+b := by omega
      have hba : b+c≤a := by omega
      rw [Nat.min_eq_right hcc, Nat.min_eq_right hba, Nat.min_eq_right hca,
          Nat.min_eq_right (show b+(c+1)≤a by omega)]
      have hd := hc c (b+c) (by omega)
      rw [show b+(c+1)=b+c+1 by omega]
      grind
    · have hba : a≤b+c := by omega
      have hba1 : a≤b+(c+1) := by omega
      rw [Nat.min_eq_left hba, Nat.min_eq_left hba1]
      have hd := hm (min (a+b) c) (min (a+b) (c+1)) (by omega)
      grind
  have h2 : phi (min a b+c) - phi (a+min b c) ≤
      phi (min a b+(c+1)) - phi (a+min b (c+1)) := by
    by_cases h : c<b
    · have hc0 : c≤b := by omega
      have hc1 : c+1≤b := by omega
      rw [Nat.min_eq_right hc0,Nat.min_eq_right hc1]
      have hd := hc (min a b+c) (a+c) (by omega)
      rw [show min a b+(c+1)=min a b+c+1 by omega,
          show a+(c+1)=a+c+1 by omega]
      grind
    · have hb0 : b≤c := by omega
      have hb1 : b≤c+1 := by omega
      rw [Nat.min_eq_left hb0,Nat.min_eq_left hb1]
      have hd := hm (min a b+c) (min a b+(c+1)) (by omega)
      grind
  simp [delta]
  grind

theorem rotation_monotone (phi : Nat → Rat) (hphi : IncConcave phi) (a b c e : Nat) (h : c≤e) :
    delta phi a b c ≤ delta phi a b e := by
  induction e with
  | zero =>
    have he : c=0 := by omega
    rw [he]
    exact Rat.le_refl
  | succ e ih =>
    by_cases hce : c≤e
    · exact Rat.le_trans (ih hce) (rotation_step phi hphi a b e)
    · have he : c=e+1 := by omega
      subst c
      exact Rat.le_refl

theorem rotation_antisymmetric (phi : Nat → Rat) (a b c : Nat) :
    delta phi a b c = -delta phi c b a := by
  simp [delta,Nat.min_comm,Nat.add_comm]
  grind

/-- Changing one operand of a SUM cannot increase a concave utility
by more than changing that operand alone. -/
theorem shifted_step_le (phi : Nat → Rat) (hphi : IncConcave phi) (a z : Nat) :
    phi (a+1+z)-phi (a+z) ≤ phi (a+1)-phi a := by
  have hd := hphi.2 a (a+z) (by omega)
  rw [show a+1+z=a+z+1 by omega]
  exact hd

/-- Analogous contraction for a MIN. -/
theorem min_step_le (phi : Nat → Rat) (hphi : IncConcave phi) (a z : Nat) :
    phi (min (a+1) z)-phi (min a z) ≤ phi (a+1)-phi a := by
  by_cases h : a<z
  · rw [Nat.min_eq_left (show a+1≤z by omega),Nat.min_eq_left (show a≤z by omega)]
    exact Rat.le_refl
  · rw [Nat.min_eq_right (show z≤a+1 by omega),Nat.min_eq_right (show z≤a by omega)]
    have hm := hphi.1 a (a+1) (by omega)
    grind

#print axioms cross_le_energy
#print axioms midpoint_gap_nonneg
#print axioms rotation_step
#print axioms rotation_monotone
#print axioms rotation_antisymmetric
#print axioms shifted_step_le
#print axioms min_step_le

end MinPlusEnvelope98
