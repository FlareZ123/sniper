import Std

namespace WeightedRepair

/-- The nonzero values are below-bottom weight a, and crossing weight b. -/
def weight (a b x y z : Nat) : Nat :=
  if y < x && z < x then if z < y then a else b else 0

/-- Local comparison preservation, global noninversion preservation, and
    prohibition of entering an originally-below interval imply domination. -/
theorem weight_domination (a b x y z X Y Z : Nat)
    (hxy : y < x ↔ Y < X)
    (hxz : x < z → X < Z) (hyz : y < z → Y < Z)
    (hp1 : x ≠ z) (hp2 : y ≠ z)
    (forbid : a < b → z < y → y < x → Z < X → Z < Y) :
    weight a b X Y Z ≤ weight a b x y z := by
  by_cases h : Y < X ∧ Z < X
  · have hyx : y < x := hxy.mpr h.1
    have hzx : z < x := by
      apply Classical.byContradiction; intro hn
      have hxz' : x < z := by omega
      have := hxz hxz'
      omega
    simp [weight, h.1, h.2, hyx, hzx]
    by_cases hz : z < y
    · by_cases hZ : Z < Y
      · simp [hz, hZ]
      · have hb : b ≤ a := by
          apply Classical.byContradiction; intro hn
          have ha : a < b := by omega
          exact hZ (forbid ha hz hyx h.2)
        simp [hz, hZ, hb]
    · have hyz' : y < z := by omega
      have hYZ := hyz hyz'
      have hn : ¬ Z < Y := by omega
      simp [hz, hn]
  · simp [weight, h]

/-- Feasibility of lowering a gap to below an interval bottom:
    earlier constraints are below it; later constraints cannot be inside
    a forbidden crossing interval nor above the current gap. -/
theorem lower_feasible (r bottom top gap : Nat)
    (hgap : bottom < gap ∧ gap ≤ top) (hr : r < gap)
    (outside : r < bottom ∨ top < r) : r < bottom := by omega

/-- A strictly increasing chain of positions of step at most K. -/
def Step (v : Nat → Nat) (K n : Nat) : Prop :=
  ∀ i, i < n → v i < v (i+1) ∧ v (i+1) ≤ v i + K

theorem step_bound (v : Nat → Nat) (K n : Nat) (hs : Step v K n)
    (i : Nat) (hi : i ≤ n) : v i ≤ v 0 + i*K := by
  induction i with
  | zero => simp
  | succ i ih =>
    have hb := ih (by omega)
    have hc := (hs i (by omega)).2
    rw [Nat.succ_mul]
    omega

theorem step_strict (v : Nat → Nat) (K n : Nat) (hs : Step v K n)
    (i j : Nat) (hij : i < j) (hj : j ≤ n) : v i < v j := by
  induction j with
  | zero => omega
  | succ j ih =>
    have hstep := (hs j (by omega)).1
    by_cases he : i = j
    · simpa [he] using hstep
    · have hprev := ih (by omega) (by omega)
      omega

/-- A forward local-upper path that extends beyond the local radius gives
    D distinct, nonadjacent positive neighbors of the initial record top. -/
theorem long_local_path (D K h n : Nat) (v : Nat → Nat)
    (_hD : 0 < D) (hv0 : v 0 ≤ h) (hv1 : h < v 1)
    (hs : Step v K n) (hfar : h + (D+1)*K < v n) :
    ∃ f : Fin D → Nat,
      (∀ i j, i ≠ j → f i ≠ f j) ∧
      (∀ i, h+1 < f i ∧ f i ≤ h+(D+1)*K ∧ ∃ t, t ≤ n ∧ f i = v t) := by
  have hn : D+1 < n := by
    apply Classical.byContradiction; intro hn'
    have hle : n ≤ D+1 := by omega
    have hb := step_bound v K n hs n (Nat.le_refl n)
    have hm := Nat.mul_le_mul_right K hle
    omega
  refine ⟨fun i => v (i.val+2), ?_, ?_⟩
  · intro i j hne heq
    dsimp at heq
    have hv : i.val ≠ j.val := by
      intro he
      exact hne (Fin.ext he)
    by_cases hlt : i.val < j.val
    · have ht := step_strict v K n hs (i.val+2) (j.val+2) (by omega) (by omega)
      omega
    · have ht := step_strict v K n hs (j.val+2) (i.val+2) (by omega) (by omega)
      omega
  · intro i
    dsimp
    have hl := step_strict v K n hs 1 (i.val+2) (by omega) (by omega)
    have hb := step_bound v K n hs (i.val+2) (by omega)
    have hm := Nat.mul_le_mul_right K (show i.val+2 ≤ D+1 by omega)
    exact ⟨by omega, by omega, i.val+2, by omega, rfl⟩

/-- The same step argument on distances of the reverse record chain:
    if an initial record was outside the full radius, there are D distinct
    records within that radius of the final singleton. -/
theorem reverse_record_band (D L n : Nat) (dist : Nat → Nat)
    (_hD : 0 < D) (hzero : 0 < dist 0) (hfirst : dist 0 ≤ L)
    (hs : Step dist L n) (hfar : D*L < dist n) :
    ∃ f : Fin D → Nat,
      (∀ i j, i ≠ j → f i ≠ f j) ∧
      (∀ i, 0 < f i ∧ f i ≤ D*L ∧ ∃ t, t ≤ n ∧ f i = dist t) := by
  have hn : D ≤ n := by
    apply Classical.byContradiction; intro hn'
    have hle : n+1 ≤ D := by omega
    have hb := step_bound dist L n hs n (Nat.le_refl n)
    have hm := Nat.mul_le_mul_right L hle
    rw [Nat.add_mul, Nat.one_mul] at hm
    omega
  refine ⟨fun i => dist i.val, ?_, ?_⟩
  · intro i j hne heq
    dsimp at heq
    have hv : i.val ≠ j.val := by
      intro he
      exact hne (Fin.ext he)
    by_cases hlt : i.val < j.val
    · have ht := step_strict dist L n hs i.val j.val hlt (by omega)
      omega
    · have ht := step_strict dist L n hs j.val i.val (by omega) (by omega)
      omega
  · intro i
    dsimp
    have hp : 0 < dist i.val := by
      by_cases hz : i.val = 0
      · simpa [hz] using hzero
      · have ht := step_strict dist L n hs 0 i.val (by omega) (by omega)
        omega
    have hb := step_bound dist L n hs i.val (by omega)
    have hm := Nat.mul_le_mul_right L (show i.val+1 ≤ D by omega)
    rw [Nat.add_mul, Nat.one_mul] at hm
    exact ⟨hp, by omega, i.val, by omega, rfl⟩

/-- The clipping budget: every removed high vertex has at least D edges,
    each counted at most twice. This is the scalar consequence of the
    double count, not a formalization of the permutation partition. -/
theorem clipping_budget (s D lam C A : Nat)
    (h : lam*D*s ≤ 2*A) (hC : 2*C ≤ lam*D) : C*s ≤ A := by
  have h' := Nat.mul_le_mul_right s hC
  rw [Nat.mul_assoc] at h'
  omega

end WeightedRepair

#print axioms WeightedRepair.weight_domination
#print axioms WeightedRepair.lower_feasible
#print axioms WeightedRepair.step_bound
#print axioms WeightedRepair.step_strict
#print axioms WeightedRepair.long_local_path
#print axioms WeightedRepair.reverse_record_band
#print axioms WeightedRepair.clipping_budget
