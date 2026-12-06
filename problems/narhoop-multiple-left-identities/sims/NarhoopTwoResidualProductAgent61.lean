import NarhoopProductAgent61

/-! Finite-dimensional right-translation structure and two-residual narhoops.
All order comparisons in the auxiliary results use the ordinary numerical order. -/
namespace NarhoopTwoResidualProductAgent61
open NarhoopProductAgent61

noncomputable section
attribute [local instance] Classical.propDecidable

variable {d : Nat}
abbrev V (d : Nat) := Fin d → Nat
abbrev H (d : Nat) := ProductNarhoop (Fin d)

def step (b : V d) (i : Fin d) (t : Nat) : V d :=
  fun j => b j + if j = i then t else 0

def axis (i : Fin d) (t : Nat) : V d := step zero i t

theorem step_self (b : V d) (i : Fin d) (t : Nat) : step b i t i = b i + t := by simp [step]
theorem step_other (b : V d) {i j : Fin d} (h : j ≠ i) (t : Nat) : step b i t j = b j := by simp [step,h]
theorem step_ge (b : V d) (i : Fin d) (t : Nat) : le b (step b i t) := by intro j; simp [step]
theorem step_zero (b : V d) (i : Fin d) : step b i 0 = b := by funext j; simp [step]

def q (A : H d) (b : V d) (i : Fin d) (t : Nat) : V d := A.div (step b i t) b

theorem q_criterion (A : H d) (b a : V d) (i : Fin d) (t : Nat) :
    le (q A b i t) a ↔ b i + t ≤ A.mul a b i := by
  change le (A.div (step b i t) b) a ↔ _
  have hres : le (step b i t) (A.mul a b) ↔ le (A.div (step b i t) b) a := A.res a b (step b i t)
  rw [← hres]
  change le (step b i t) (A.mul a b) ↔ _
  constructor
  · intro h
    simpa [step] using h i
  · intro h j
    by_cases hj : j = i
    · subst j; simpa [step] using h
    · simpa [step, hj] using base_le_mul A a b j

theorem q_zero (A : H d) (b : V d) (i : Fin d) : q A b i 0 = zero := by
  unfold q; rw [step_zero]; exact distinguished_unit A b

theorem q_exact (A : H d) (b : V d) (i : Fin d) (t : Nat) :
    A.mul (q A b i t) b = step b i t := section_eq A (step_ge b i t)

theorem q_mono (A : H d) (b : V d) (i : Fin d) {s t : Nat} (h : s ≤ t) :
    le (q A b i s) (q A b i t) := by
  apply (q_criterion A b _ i s).2
  rw [q_exact, step_self]
  omega

theorem list_sup_ge {l : List Nat} {a : Nat} (h : a ∈ l) : a ≤ l.foldr max 0 := by
  induction l with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    simp only [List.foldr_cons]
    rcases h with he | hm
    · subst x; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hm) (Nat.le_max_right _ _)

theorem list_sup_le {l : List Nat} {a : Nat} (h : ∀ x ∈ l, x ≤ a) : l.foldr max 0 ≤ a := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldr_cons]
    exact Nat.max_le.mpr ⟨h x (by simp), ih (fun y hy => h y (by simp [hy]))⟩

def supFin (f : Fin d → Nat) : Nat := (List.ofFn f).foldr max 0

theorem supFin_ge (f : Fin d → Nat) (i : Fin d) : f i ≤ supFin f := by
  exact list_sup_ge (List.mem_ofFn.mpr ⟨i,rfl⟩)

theorem supFin_le (f : Fin d → Nat) (a : Nat) (h : ∀ i, f i ≤ a) : supFin f ≤ a := by
  apply list_sup_le
  intro x hx
  obtain ⟨i,hi⟩ := List.mem_ofFn.mp hx
  rw [←hi]; exact h i

-- At every positive step a private coordinate must strictly increase and
-- dominate every threshold of every other output, even at arbitrary levels.
theorem private_step (A : H d) (b : V d) (i : Fin d) {t : Nat} (ht : 0 < t) :
    ∃ k : Fin d, q A b i (t-1) k < q A b i t k ∧
      ∀ j : Fin d, j ≠ i → ∀ u : Nat, q A b j u k < q A b i t k := by
  classical
  apply Classical.byContradiction
  intro hn
  have covers : ∀ k : Fin d, ∃ u : Nat,
      q A b i t k ≤ q A b i (t-1) k ∨
        ∃ j : Fin d, j ≠ i ∧ q A b i t k ≤ q A b j u k := by
    intro k
    by_cases h : q A b i t k ≤ q A b i (t-1) k
    · exact ⟨0, Or.inl h⟩
    · have hlt : q A b i (t-1) k < q A b i t k := by omega
      have hx : ∃ j : Fin d, ∃ u : Nat, j ≠ i ∧ q A b i t k ≤ q A b j u k := by
        apply Classical.byContradiction
        intro hh
        apply hn
        refine ⟨k, hlt, ?_⟩
        intro j hj u
        exact Nat.lt_of_not_ge (fun hu => hh ⟨j,u,hj,hu⟩)
      obtain ⟨j,u,hj,hu⟩ := hx
      exact ⟨u, Or.inr ⟨j,hj,hu⟩⟩
  let U : Fin d → Nat := fun k => Classical.choose (covers k)
  let M := supFin U
  let c : V d := fun j => b j + if j = i then t-1 else M
  have hbc : le b c := by intro j; simp [c]
  let a := A.div c b
  have ha : A.mul a b = c := section_eq A hbc
  have hprev : le (q A b i (t-1)) a := by
    apply (q_criterion A b a i (t-1)).2
    rw [ha]; simp [c]
  have hother (j : Fin d) (hj : j ≠ i) : le (q A b j M) a := by
    apply (q_criterion A b a j M).2
    rw [ha]; simp [c,hj]
  have hfull : le (q A b i t) a := by
    intro k
    rcases Classical.choose_spec (covers k) with hc | ⟨j,hj,hc⟩
    · exact Nat.le_trans hc (hprev k)
    · exact Nat.le_trans hc (Nat.le_trans (q_mono A b j (supFin_ge U k) k) (hother j hj k))
  have hbad := (q_criterion A b a i t).1 hfull
  rw [ha] at hbad
  simp [c] at hbad
  omega

-- A finite self-injection is surjective, with an explicit List cardinal proof.
theorem nodup_map_inj {α β : Type} (f : α → β) (hf : Function.Injective f)
    (l : List α) (hl : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hl
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      exact hl.1 (hf he ▸ hy)
    · exact ih hl.2

theorem fin_inj_surj (f : Fin d → Fin d) (hf : Function.Injective f) : Function.Surjective f := by
  intro k
  classical
  apply Classical.byContradiction
  intro hn
  let l := (List.finRange d).map f
  have hl : l.Nodup := nodup_map_inj f hf _ (List.nodup_finRange d)
  have hsub : l ⊆ (List.finRange d).erase k := by
    intro x hx
    have hxk : x ≠ k := by
      intro he; subst x
      obtain ⟨i,_,hi⟩ := List.mem_map.mp hx
      exact hn ⟨i,hi⟩
    exact (List.mem_erase_of_ne hxk).2 (List.mem_finRange x)
  have hlen := hl.length_le_of_subset hsub
  simp [l, List.length_erase_of_mem (List.mem_finRange k)] at hlen
  have hk := k.isLt
  omega

noncomputable def privateCoord (A : H d) (b : V d) (i : Fin d) : Fin d :=
  Classical.choose (private_step A b i (t:=1) (by decide))

theorem privateCoord_first (A : H d) (b : V d) (i : Fin d) :
    0 < q A b i 1 (privateCoord A b i) ∧
      ∀ j, j ≠ i → ∀ u, q A b j u (privateCoord A b i) < q A b i 1 (privateCoord A b i) := by
  have h : q A b i (1-1) (privateCoord A b i) < q A b i 1 (privateCoord A b i) ∧
      ∀ j, j ≠ i → ∀ u, q A b j u (privateCoord A b i) < q A b i 1 (privateCoord A b i) :=
    Classical.choose_spec (private_step A b i (t:=1) (by decide))
  refine ⟨?_, h.2⟩
  have hh := h.1
  rw [show 1-1=0 by decide, q_zero] at hh
  exact hh

theorem privateCoord_injective (A : H d) (b : V d) : Function.Injective (privateCoord A b) := by
  intro i j he
  by_cases hij : i = j
  · exact hij
  · have h1 := (privateCoord_first A b i).2 j (Ne.symm hij) 1
    have h2 := (privateCoord_first A b j).2 i hij 1
    rw [he] at h1
    omega

theorem privateCoord_surjective (A : H d) (b : V d) : Function.Surjective (privateCoord A b) :=
  fin_inj_surj _ (privateCoord_injective A b)

theorem privateCoord_step (A : H d) (b : V d) (i : Fin d) {t : Nat} (ht : 0 < t) :
    q A b i (t-1) (privateCoord A b i) < q A b i t (privateCoord A b i) := by
  obtain ⟨k,hk,hcross⟩ := private_step A b i ht
  obtain ⟨j,hj⟩ := privateCoord_surjective A b k
  by_cases hji : j = i
  · subst j; rw [hj]; exact hk
  · have hh := (privateCoord_first A b j).2 i (Ne.symm hji) t
    rw [hj] at hh
    exact (Nat.not_lt_of_ge (Nat.le_of_lt hh) (hcross j hji 1)).elim

theorem privateCoord_growth (A : H d) (b : V d) (i : Fin d) (t : Nat) :
    t ≤ q A b i t (privateCoord A b i) := by
  induction t with
  | zero => omega
  | succ t ih =>
    have h := privateCoord_step A b i (t:=t+1) (by omega)
    have hh : t+1-1=t := by omega
    rw [hh] at h
    omega

-- This exact normal form for every translation is a necessary condition;
-- the constructive converse is checked below via the private threshold lemma.
theorem right_translation_private_coordinates (A : H d) (b : V d) :
    ∃ sigma : Fin d → Fin d, Function.Injective sigma ∧ Function.Surjective sigma ∧
      (∀ i t, 0 < t → q A b i (t-1) (sigma i) < q A b i t (sigma i)) ∧
      (∀ i j, j ≠ i → ∀ u, q A b j u (sigma i) < q A b i 1 (sigma i)) :=
  ⟨privateCoord A b, privateCoord_injective A b, privateCoord_surjective A b,
    fun i _ ht => privateCoord_step A b i ht, fun i => (privateCoord_first A b i).2⟩

-- The left residual is an additional adjunction, not the dual hoop axiom.
def LeftAdj (A : H d) (L : V d → V d → V d) : Prop :=
  ∀ a b c, le c (A.mul a b) ↔ le (L a c) b

theorem axis_self (i : Fin d) (t : Nat) : axis i t i = t := by simp [axis, step, zero]
theorem axis_other {i j : Fin d} (h : j ≠ i) (t : Nat) : axis i t j = 0 := by simp [axis, step, zero,h]
theorem axis_le_iff (i : Fin d) (t : Nat) (a : V d) : le (axis i t) a ↔ t ≤ a i := by
  constructor
  · intro h; simpa [axis_self] using h i
  · intro h j
    by_cases hj : j = i
    · subst j; simpa [axis_self] using h
    · simp [axis_other hj]

theorem left_threshold (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    (a b : V d) (i : Fin d) (t : Nat) :
    t ≤ A.mul a b i ↔ L a (axis i t) i ≤ b i := by
  have h : le (L a (axis i t)) (axis i t) := (hL a (axis i t) (axis i t)).1 (base_le_mul A a _)
  rw [← axis_le_iff, hL]
  constructor
  · intro hh; exact hh i
  · intro hh j
    by_cases hj : j = i
    · subst j; exact hh
    · have hzero := h j
      rw [axis_other hj] at hzero
      omega

theorem coordinate_independent (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    (a : V d) {b b' : V d} (i : Fin d) (he : b i = b' i) :
    A.mul a b i = A.mul a b' i := by
  apply Nat.le_antisymm
  · apply (left_threshold A L hL a b' i _).2
    rw [← he]
    exact (left_threshold A L hL a b i _).1 (Nat.le_refl _)
  · apply (left_threshold A L hL a b i _).2
    rw [he]
    exact (left_threshold A L hL a b' i _).1 (Nat.le_refl _)

theorem q_independent (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    {b b' : V d} (i : Fin d) (he : b i = b' i) (t : Nat) : q A b i t = q A b' i t := by
  apply le_antisymm
  · apply (q_criterion A b _ i t).2
    rw [coordinate_independent A L hL _ i he, q_exact, step_self, he]
    exact Nat.le_refl _
  · apply (q_criterion A b' _ i t).2
    rw [coordinate_independent A L hL _ i he.symm, q_exact, step_self, he]
    exact Nat.le_refl _

theorem privateCoord_independent (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    {b b' : V d} (i : Fin d) (he : b i = b' i) : privateCoord A b i = privateCoord A b' i := by
  obtain ⟨j,hj⟩ := privateCoord_surjective A b' (privateCoord A b i)
  by_cases hji : j = i
  · subst j; exact hj.symm
  · let t := q A b' j 1 (privateCoord A b' j) + 1
    have hg := privateCoord_growth A b i t
    rw [q_independent A L hL i he, ←hj] at hg
    have hc := (privateCoord_first A b' j).2 i (Ne.symm hji) t
    change t ≤ q A b' i t (privateCoord A b' j) at hg
    have ht : t = q A b' j 1 (privateCoord A b' j) + 1 := rfl
    omega

theorem privateCoord_constant (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    (b : V d) (i : Fin d) : privateCoord A b i = privateCoord A zero i := by
  let c := axis i (b i)
  have hic : privateCoord A c i = privateCoord A b i :=
    privateCoord_independent A L hL i (axis_self i (b i))
  obtain ⟨j,hj⟩ := privateCoord_surjective A zero (privateCoord A b i)
  by_cases hji : j = i
  · subst j; exact hj.symm
  · have hjc : privateCoord A c j = privateCoord A zero j :=
      privateCoord_independent A L hL j (axis_other hji (b i))
    have he : privateCoord A c i = privateCoord A c j := by rw [hic,hjc,hj]
    exact (hji (privateCoord_injective A c he).symm).elim

def firstThreshold (A : H d) (i : Fin d) (s : Nat) : V d := q A (axis i s) i 1

theorem firstThreshold_pos (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    (i : Fin d) (s : Nat) : 0 < firstThreshold A i s (privateCoord A zero i) := by
  have h := (privateCoord_first A (axis i s) i).1
  rw [privateCoord_constant A L hL] at h
  exact h

theorem firstThreshold_cross (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L)
    (i j : Fin d) (hji : j ≠ i) (s t : Nat) :
    firstThreshold A j t (privateCoord A zero i) < firstThreshold A i s (privateCoord A zero i) := by
  let b : V d := fun k => if k=i then s else if k=j then t else 0
  have hi : b i = (axis i s) i := by simp [b,axis_self]
  have hj : b j = (axis j t) j := by simp [b,hji,axis_self]
  have h := (privateCoord_first A b i).2 j hji 1
  rw [privateCoord_constant A L hL, q_independent A L hL i hi, q_independent A L hL j hj] at h
  exact h

theorem bad_firstThreshold (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L) (a : V d) :
    bad A a ↔ ∃ i : Fin d, ∃ s : Nat, le (firstThreshold A i s) a := by
  constructor
  · rintro ⟨b,hb⟩
    have hx : ∃ i : Fin d, b i < A.mul a b i := by
      apply Classical.byContradiction
      intro hn
      apply hb
      apply le_antisymm _ (base_le_mul A a b)
      intro i
      exact Nat.le_of_not_gt (fun h => hn ⟨i,h⟩)
    obtain ⟨i,hi⟩ := hx
    refine ⟨i,b i,?_⟩
    have hq := (q_criterion A b a i 1).2 (Nat.succ_le_of_lt hi)
    rwa [q_independent A L hL i (axis_self i (b i)).symm] at hq
  · rintro ⟨i,s,hi⟩
    refine ⟨axis i s,?_⟩
    have h := (q_criterion A (axis i s) a i 1).1 hi
    intro he
    rw [he] at h
    omega

theorem two_residual_separating_thresholds (A : H d) (L : V d → V d → V d) (hL : LeftAdj A L) :
    ∃ sigma : Fin d → Fin d, Function.Injective sigma ∧ Function.Surjective sigma ∧
      ∃ Q : Fin d → Nat → V d,
      (∀ i s, 0 < Q i s (sigma i)) ∧
      (∀ i j, j ≠ i → ∀ s t, Q j t (sigma i) < Q i s (sigma i)) ∧
      (∀ a, bad A a ↔ ∃ i s, le (Q i s) a) :=
  ⟨privateCoord A zero, privateCoord_injective A zero, privateCoord_surjective A zero,
    firstThreshold A, firstThreshold_pos A L hL, firstThreshold_cross A L hL,
    bad_firstThreshold A L hL⟩

-- Generic converse: private threshold chains plus their literal scalar tests
-- construct the full right-residuated narhoop, including the derived meet.
def ThresholdTest (mul : V d → V d → V d) (Q : V d → Fin d → Nat → V d) : Prop :=
  ∀ a b i t, le (Q b i t) a ↔ b i + t ≤ mul a b i

def PrivateSteps (Q : V d → Fin d → Nat → V d) (sigma : Fin d → Fin d) : Prop :=
  (∀ b i, Q b i 0 = zero) ∧
  (∀ b i t, Q b i t (sigma i) < Q b i (t+1) (sigma i)) ∧
  (∀ b i j, j ≠ i → ∀ u, Q b j u (sigma i) < Q b i 1 (sigma i))

def rightDiv (Q : V d → Fin d → Nat → V d) (c b : V d) : V d :=
  fun k => supFin (fun i => Q b i (c i - b i) k)

theorem rightDiv_bound (Q : V d → Fin d → Nat → V d) (a c b : V d) :
    le (rightDiv Q c b) a ↔ ∀ i, le (Q b i (c i - b i)) a := by
  constructor
  · intro h i k
    exact Nat.le_trans (supFin_ge (fun j => Q b j (c j - b j) k) i) (h k)
  · intro h k
    exact supFin_le _ _ (fun i => h i k)

theorem rightDiv_res (mul : V d → V d → V d) (Q : V d → Fin d → Nat → V d)
    (hT : ThresholdTest mul Q) (hzero : ∀ b i, Q b i 0 = zero) (a b c : V d) :
    le c (mul a b) ↔ le (rightDiv Q c b) a := by
  rw [rightDiv_bound]
  constructor
  · intro h i
    apply (hT a b i _).2
    have hb := (hT a b i 0).1 (by rw [hzero]; exact zero_le _)
    have hc := h i
    omega
  · intro h i
    have hh := (hT a b i _).1 (h i)
    omega

theorem test_mono (mul : V d → V d → V d) (Q : V d → Fin d → Nat → V d)
    (hT : ThresholdTest mul Q) (b : V d) (i : Fin d) {s t : Nat} (h : s ≤ t) :
    le (Q b i s) (Q b i t) := by
  apply (hT _ b i s).2
  have ht := (hT _ b i t).1 (le_refl _)
  omega

theorem rightDiv_meet (mul : V d → V d → V d) (Q : V d → Fin d → Nat → V d)
    (sigma : Fin d → Fin d) (hT : ThresholdTest mul Q) (hP : PrivateSteps Q sigma)
    (c b : V d) : mul (rightDiv Q c b) b = join c b := by
  funext i
  let t := c i - b i
  let a := rightDiv Q c b
  have hlow : b i + t ≤ mul a b i := (hT a b i t).1 ((rightDiv_bound Q a c b).1 (le_refl a) i)
  have hpriv : rightDiv Q c b (sigma i) < Q b i (t+1) (sigma i) := by
    have hpos : 0 < Q b i (t+1) (sigma i) := Nat.lt_of_le_of_lt (Nat.zero_le _) (hP.2.1 b i t)
    have hbnd : rightDiv Q c b (sigma i) ≤ Q b i (t+1) (sigma i) - 1 := by
      apply supFin_le
      intro j
      by_cases hj : j = i
      · subst j
        have hs := hP.2.1 b i t
        change Q b i t (sigma i) ≤ Q b i (t+1) (sigma i) - 1
        omega
      · have hc := hP.2.2 b i j hj (c j - b j)
        have hm := test_mono mul Q hT b i (show 1 ≤ t+1 by omega) (sigma i)
        omega
    omega
  have hhigh : mul a b i < b i + t+1 := by
    apply Classical.byContradiction
    intro hn
    have hq := (hT a b i (t+1)).2 (Nat.le_of_not_gt hn)
    exact Nat.not_lt_of_ge (hq (sigma i)) hpriv
  change mul a b i = max (c i) (b i)
  unfold t at hlow hhigh
  omega

noncomputable def narhoopOfThresholds (mul : V d → V d → V d)
    (Q : V d → Fin d → Nat → V d) (sigma : Fin d → Fin d)
    (hT : ThresholdTest mul Q) (hP : PrivateSteps Q sigma) : H d where
  mul := mul
  div := rightDiv Q
  res a b c := rightDiv_res mul Q hT hP.1 a b c
  Nprime a b := by
    change le b a ↔ mul (rightDiv Q a b) b = a ∧ mul (rightDiv Q b a) a = a
    rw [rightDiv_meet mul Q sigma hT hP, rightDiv_meet mul Q sigma hT hP]
    constructor
    · intro hab
      constructor <;> funext i
      · exact Nat.max_eq_left (hab i)
      · exact Nat.max_eq_right (hab i)
    · intro h i
      have he := congrFun h.1 i
      change max (a i) (b i) = a i at he
      omega

-- Elementary least-natural operation and sparse scheduling of all thresholds.
theorem exists_least (F : Nat → Prop) (h : ∃ n, F n) :
    ∃ n, F n ∧ ∀ m, F m → n ≤ m := by
  obtain ⟨N,hN⟩ := h
  have aux : ∀ N, F N → ∃ n, F n ∧ ∀ m, F m → n ≤ m := by
    intro N
    induction N using Nat.strongRecOn with
    | ind N ih =>
      intro hN
      by_cases h : ∃ m, m < N ∧ F m
      · obtain ⟨m,hm,hFm⟩ := h; exact ih m hm hFm
      · exact ⟨N,hN,fun m hFm => Nat.le_of_not_gt (fun hm => h ⟨m,hm,hFm⟩)⟩
  exact aux N hN

noncomputable def least (F : Nat → Prop) (h : ∃ n, F n) : Nat := Classical.choose (exists_least F h)
theorem least_spec (F : Nat → Prop) (h : ∃ n, F n) : F (least F h) ∧ ∀ m, F m → least F h ≤ m :=
  Classical.choose_spec (exists_least F h)

def schedule (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | n+1 => max (schedule f n + 1) (f (n+1))

theorem schedule_ge (f : Nat → Nat) (n : Nat) : f n ≤ schedule f n := by
  cases n with
  | zero => exact Nat.le_refl _
  | succ n => exact Nat.le_max_right _ _

theorem schedule_strict (f : Nat → Nat) (n : Nat) : schedule f n < schedule f (n+1) := by
  have h : schedule f n + 1 ≤ schedule f (n+1) := Nat.le_max_left _ _
  omega

theorem schedule_inj (f : Nat → Nat) : Function.Injective (schedule f) := by
  have hmono : ∀ m n, m < n → schedule f m < schedule f n := by
    intro m n
    induction n with
    | zero => omega
    | succ n ih =>
      intro h
      by_cases hmn : m = n
      · subst m; exact schedule_strict f n
      · exact Nat.lt_trans (ih (by omega)) (schedule_strict f n)
  intro m n h
  by_cases he : m=n
  · exact he
  · by_cases hm : m<n
    · have hh := hmono m n hm; omega
    · have hh := hmono n m (by omega); omega

noncomputable def atIndex (f : Nat → Nat) (s : Nat) : Nat :=
  if h : ∃ n, schedule f n = s then Classical.choose h else 0

theorem atIndex_schedule (f : Nat → Nat) (n : Nat) : atIndex f (schedule f n) = n := by
  have h : ∃ m, schedule f m = schedule f n := ⟨n,rfl⟩
  unfold atIndex
  rw [dite_eq_left h]
  exact schedule_inj f (Classical.choose_spec h)

theorem atIndex_bound (f : Nat → Nat) (s : Nat) : f (atIndex f s) ≤ s + f 0 := by
  unfold atIndex
  split
  · rename_i h
    have he := Classical.choose_spec h
    have hh := schedule_ge f (Classical.choose h)
    rw [he] at hh
    omega
  · omega

-- A separated family of first thresholds: each output has a private input
-- coordinate; arbitrary countably many first thresholds may be prescribed.
structure Separated (sigma : Fin d → Fin d) (Q : Fin d → Nat → V d) : Prop where
  inj : Function.Injective sigma
  surj : Function.Surjective sigma
  positive : ∀ i s, 0 < Q i s (sigma i)
  cross : ∀ i j, j ≠ i → ∀ s t, Q j t (sigma i) < Q i s (sigma i)

variable (sigma : Fin d → Fin d) (Q : Fin d → Nat → V d)

def ownF (i : Fin d) (s : Nat) : Nat := Q i s (sigma i)

noncomputable def activeQ (i : Fin d) (s : Nat) : V d := Q i (atIndex (ownF sigma Q i) s)

theorem activeQ_cover (i : Fin d) (n : Nat) :
    activeQ sigma Q i (schedule (ownF sigma Q i) n) = Q i n := by
  unfold activeQ; rw [atIndex_schedule]

theorem activeQ_own_bound (i : Fin d) (s : Nat) :
    activeQ sigma Q i s (sigma i) ≤ s + ownF sigma Q i 0 :=
  atIndex_bound (ownF sigma Q i) s

noncomputable def minOwn (i : Fin d) : Nat :=
  least (fun m => ∃ s, ownF sigma Q i s = m) ⟨ownF sigma Q i 0,0,rfl⟩

theorem minOwn_attained (i : Fin d) : ∃ s, ownF sigma Q i s = minOwn sigma Q i := by
  unfold minOwn
  exact (least_spec (fun m => ∃ s, ownF sigma Q i s = m) ⟨ownF sigma Q i 0,0,rfl⟩).1

theorem minOwn_le (i : Fin d) (s : Nat) : minOwn sigma Q i ≤ ownF sigma Q i s :=
  (least_spec _ _).2 _ ⟨s,rfl⟩

variable (S : Separated sigma Q)

noncomputable def invCoord (k : Fin d) : Fin d := Classical.choose (S.surj k)

theorem invCoord_right (k : Fin d) : sigma (invCoord sigma Q S k) = k :=
  Classical.choose_spec (S.surj k)

theorem invCoord_left (i : Fin d) : invCoord sigma Q S (sigma i) = i :=
  S.inj (invCoord_right sigma Q S (sigma i))

noncomputable def cap (k : Fin d) : Nat := minOwn sigma Q (invCoord sigma Q S k) - 1

theorem cap_own_lt (i : Fin d) (s : Nat) : cap sigma Q S (sigma i) < Q i s (sigma i) := by
  unfold cap
  rw [invCoord_left]
  have hm := minOwn_le sigma Q i s
  change minOwn sigma Q i ≤ Q i s (sigma i) at hm
  obtain ⟨t,ht⟩ := minOwn_attained sigma Q i
  have hp := S.positive i t
  change Q i t (sigma i) = minOwn sigma Q i at ht
  omega

theorem cross_le_cap (i : Fin d) (s : Nat) (k : Fin d) (hk : k ≠ sigma i) :
    Q i s k ≤ cap sigma Q S k := by
  let j := invCoord sigma Q S k
  have hj : sigma j = k := invCoord_right sigma Q S k
  have hji : i ≠ j := by intro he; exact hk ((congrArg sigma he).trans hj).symm
  obtain ⟨t,ht⟩ := minOwn_attained sigma Q j
  have hh := S.cross j i hji t s
  change Q j t (sigma j) = minOwn sigma Q j at ht
  change Q i s k ≤ minOwn sigma Q j - 1
  rw [ht, hj] at hh
  omega

noncomputable def bump (a : V d) (i : Fin d) (s : Nat) : Nat :=
  if le (activeQ sigma Q i s) a then 1 else 0

theorem bump_le (a : V d) (i : Fin d) (s : Nat) : bump sigma Q a i s ≤ 1 := by
  unfold bump; split <;> omega

noncomputable def tail (a : V d) (i : Fin d) : Nat :=
  if ∀ k : Fin d, k ≠ sigma i → cap sigma Q S k ≤ a k
  then a (sigma i) + 1 - ownF sigma Q i 0 else 0

theorem tail_spec (a : V d) (i : Fin d) {t : Nat} (ht : 0 < t) :
    t ≤ tail sigma Q S a i ↔
      (∀ k : Fin d, k ≠ sigma i → cap sigma Q S k ≤ a k) ∧
        ownF sigma Q i 0 + t - 1 ≤ a (sigma i) := by
  unfold tail
  by_cases h : ∀ k : Fin d, k ≠ sigma i → cap sigma Q S k ≤ a k
  · rw [ite_eq_left h]
    constructor
    · intro hh; exact ⟨h,by omega⟩
    · intro hh; have := hh.2; omega
  · rw [ite_eq_right h]
    constructor
    · omega
    · intro hh; exact (h hh.1).elim

noncomputable def scalarMul (a : V d) (i : Fin d) (s : Nat) : Nat :=
  max (s + bump sigma Q a i s) (tail sigma Q S a i)

noncomputable def newMul (a b : V d) : V d := fun i => scalarMul sigma Q S a i (b i)

noncomputable def highThreshold (b : V d) (i : Fin d) (t : Nat) : V d :=
  fun k => if k = sigma i then ownF sigma Q i 0 + b i + t - 1 else cap sigma Q S k

noncomputable def newThreshold (b : V d) (i : Fin d) (t : Nat) : V d :=
  if t=0 then zero else if t=1 then activeQ sigma Q i (b i) else highThreshold sigma Q S b i t

theorem newThreshold_zero (b : V d) (i : Fin d) : newThreshold sigma Q S b i 0 = zero := by simp [newThreshold]
theorem newThreshold_one (b : V d) (i : Fin d) : newThreshold sigma Q S b i 1 = activeQ sigma Q i (b i) := by simp [newThreshold]
theorem newThreshold_high (b : V d) (i : Fin d) {t : Nat} (ht : 2 ≤ t) :
    newThreshold sigma Q S b i t = highThreshold sigma Q S b i t := by
  simp [newThreshold,show t≠0 by omega,show t≠1 by omega]

theorem highThreshold_test (a b : V d) (i : Fin d) (t : Nat) :
    le (highThreshold sigma Q S b i t) a ↔
      (∀ k : Fin d, k ≠ sigma i → cap sigma Q S k ≤ a k) ∧
      ownF sigma Q i 0 + b i + t - 1 ≤ a (sigma i) := by
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · intro k hk; simpa [highThreshold,hk] using h k
    · simpa [highThreshold] using h (sigma i)
  · intro h k
    by_cases hk : k=sigma i
    · subst k; simpa [highThreshold] using h.2
    · simpa [highThreshold,hk] using h.1 k hk

theorem tail_implies_first (a : V d) (i : Fin d) (s : Nat) (ht : s+1 ≤ tail sigma Q S a i) :
    le (activeQ sigma Q i s) a := by
  obtain ⟨hc,ho⟩ := (tail_spec sigma Q S a i (t:=s+1) (by omega)).1 ht
  intro k
  by_cases hk : k=sigma i
  · subst k
    have hb := activeQ_own_bound sigma Q i s
    omega
  · have hh := cross_le_cap sigma Q S i (atIndex (ownF sigma Q i) s) k hk
    exact Nat.le_trans hh (hc k hk)

theorem newThreshold_test : ThresholdTest (newMul sigma Q S) (newThreshold sigma Q S) := by
  intro a b i t
  by_cases ht0 : t=0
  · subst t
    rw [newThreshold_zero]
    constructor
    · intro _
      change b i + 0 ≤ max (b i + bump sigma Q a i (b i)) (tail sigma Q S a i)
      omega
    · intro _; exact zero_le _
  · by_cases ht1 : t=1
    · subst t
      rw [newThreshold_one]
      change le (activeQ sigma Q i (b i)) a ↔
        b i + 1 ≤ max (b i + bump sigma Q a i (b i)) (tail sigma Q S a i)
      constructor
      · intro h; unfold bump; rw [ite_eq_left h]; exact Nat.le_max_left _ _
      · intro h
        by_cases ha : le (activeQ sigma Q i (b i)) a
        · exact ha
        · unfold bump at h; rw [ite_eq_right ha] at h
          apply tail_implies_first sigma Q S a i (b i)
          omega
    · have ht : 2≤t := by omega
      rw [newThreshold_high sigma Q S b i ht, highThreshold_test]
      change ((∀ k : Fin d, k ≠ sigma i → cap sigma Q S k ≤ a k) ∧
        ownF sigma Q i 0 + b i + t - 1 ≤ a (sigma i)) ↔
        b i + t ≤ max (b i + bump sigma Q a i (b i)) (tail sigma Q S a i)
      have hb := bump_le sigma Q a i (b i)
      have he := tail_spec sigma Q S a i (t:=b i+t) (by omega)
      constructor
      · intro h
        have hs : b i+t ≤ tail sigma Q S a i := he.2 ⟨h.1,by omega⟩
        omega
      · intro h
        have hs : b i+t ≤ tail sigma Q S a i := by omega
        obtain ⟨hc,ho⟩ := he.1 hs
        exact ⟨hc,by omega⟩

theorem newThreshold_private : PrivateSteps (newThreshold sigma Q S) sigma := by
  refine ⟨newThreshold_zero sigma Q S,?_,?_⟩
  · intro b i t
    by_cases ht0 : t=0
    · subst t; rw [newThreshold_zero,newThreshold_one]
      exact S.positive i _
    · by_cases ht1 : t=1
      · subst t; rw [newThreshold_one,newThreshold_high sigma Q S b i (by decide : 2≤1+1)]
        simp [highThreshold]
        have h := activeQ_own_bound sigma Q i (b i)
        omega
      · have ht : 2≤t := by omega
        rw [newThreshold_high sigma Q S b i ht,newThreshold_high sigma Q S b i (show 2≤t+1 by omega)]
        simp [highThreshold]
        omega
  · intro b i j hji u
    rw [newThreshold_one]
    by_cases hu0 : u=0
    · subst u; rw [newThreshold_zero]; exact S.positive i _
    · by_cases hu1 : u=1
      · subst u; rw [newThreshold_one]; exact S.cross i j hji _ _
      · have hu : 2≤u := by omega
        rw [newThreshold_high sigma Q S b j hu]
        have hne : sigma i ≠ sigma j := fun he => hji (S.inj he).symm
        simp only [highThreshold,ite_eq_right hne]
        exact cap_own_lt sigma Q S i _

noncomputable def newNarhoop : H d :=
  narhoopOfThresholds (newMul sigma Q S) (newThreshold sigma Q S) sigma
    (newThreshold_test sigma Q S) (newThreshold_private sigma Q S)

theorem scalar_ge (a : V d) (i : Fin d) (s : Nat) : s ≤ scalarMul sigma Q S a i s := by
  unfold scalarMul; omega

theorem scalar_mono (a : V d) (i : Fin d) {s t : Nat} (h : s≤t) :
    scalarMul sigma Q S a i s ≤ scalarMul sigma Q S a i t := by
  by_cases he : s=t
  · subst t; exact Nat.le_refl _
  · unfold scalarMul
    have hb := bump_le sigma Q a i s
    omega

noncomputable def leftDiv (a c : V d) : V d :=
  fun i => least (fun s => c i ≤ scalarMul sigma Q S a i s) ⟨c i,scalar_ge sigma Q S a i (c i)⟩

theorem new_left_res : LeftAdj (newNarhoop sigma Q S) (leftDiv sigma Q S) := by
  intro a b c
  change le c (newMul sigma Q S a b) ↔ le (leftDiv sigma Q S a c) b
  constructor
  · intro h i
    exact (least_spec _ _).2 (b i) (h i)
  · intro h i
    have hmin : c i ≤ scalarMul sigma Q S a i (leftDiv sigma Q S a c i) := by
      unfold leftDiv
      exact (least_spec (fun s => c i ≤ scalarMul sigma Q S a i s) ⟨c i,scalar_ge sigma Q S a i (c i)⟩).1
    exact Nat.le_trans hmin (scalar_mono sigma Q S a i (h i))

theorem new_bad_iff (a : V d) : bad (newNarhoop sigma Q S) a ↔ ∃ i n, le (Q i n) a := by
  constructor
  · rintro ⟨b,hb⟩
    have hx : ∃ i : Fin d, b i < newMul sigma Q S a b i := by
      apply Classical.byContradiction
      intro hn
      apply hb
      change newMul sigma Q S a b = b
      funext i
      have hg := scalar_ge sigma Q S a i (b i)
      have hl := Nat.le_of_not_gt (fun hi => hn ⟨i,hi⟩)
      change newMul sigma Q S a b i = b i
      exact Nat.le_antisymm hl hg
    obtain ⟨i,hi⟩ := hx
    refine ⟨i,atIndex (ownF sigma Q i) (b i),?_⟩
    have h := (newThreshold_test sigma Q S a b i 1).2 (Nat.succ_le_of_lt hi)
    rwa [newThreshold_one] at h
  · rintro ⟨i,n,hn⟩
    let b := axis i (schedule (ownF sigma Q i) n)
    have he : b i = schedule (ownF sigma Q i) n := axis_self i _
    have hq : le (newThreshold sigma Q S b i 1) a := by
      rw [newThreshold_one,he,activeQ_cover]
      exact hn
    have h := (newThreshold_test sigma Q S a b i 1).1 hq
    refine ⟨b,?_⟩
    intro hh
    change newMul sigma Q S a b = b at hh
    rw [hh] at h
    omega

-- Exact characterization for any predicate U on the fixed finite product.
theorem exact_two_residual_bad_classification (U : V d → Prop) :
    (∃ A : H d, ∃ L, LeftAdj A L ∧ ∀ a, bad A a ↔ U a) ↔
    (∃ sigma : Fin d → Fin d, ∃ Q : Fin d → Nat → V d,
      Separated sigma Q ∧ ∀ a, U a ↔ ∃ i n, le (Q i n) a) := by
  constructor
  · rintro ⟨A,L,hL,hU⟩
    obtain ⟨s,hi,hs,R,hpos,hcross,hR⟩ := two_residual_separating_thresholds A L hL
    exact ⟨s,R,⟨hi,hs,hpos,hcross⟩,fun a => (hU a).symm.trans (hR a)⟩
  · rintro ⟨s,R,hS,hR⟩
    exact ⟨newNarhoop s R hS,leftDiv s R hS,new_left_res s R hS,
      fun a => (new_bad_iff s R hS a).trans (hR a).symm⟩

theorem exact_two_residual_identity_classification (E : V d → Prop) :
    (∃ A : H d, ∃ L, LeftAdj A L ∧ ∀ a, LeftIdentity A a ↔ E a) ↔
    (∃ sigma : Fin d → Fin d, ∃ Q : Fin d → Nat → V d,
      Separated sigma Q ∧ ∀ a, ¬ E a ↔ ∃ i n, le (Q i n) a) := by
  rw [← exact_two_residual_bad_classification (fun a => ¬ E a)]
  constructor
  · rintro ⟨A,L,hL,hE⟩
    exact ⟨A,L,hL,fun a => (bad_iff_not_leftIdentity A a).trans (not_congr (hE a))⟩
  · rintro ⟨A,L,hL,hE⟩
    refine ⟨A,L,hL,fun a => ?_⟩
    have h := (bad_iff_not_leftIdentity A a).symm.trans (hE a)
    constructor
    · intro ha
      exact Classical.byContradiction (fun he => (h.mpr he) ha)
    · intro he
      exact Classical.byContradiction (fun ha => (h.mp ha) he)

-- A strict separation at dimension three.
def U3 (a : V 3) : Prop := 0 < a 0 ∨ 0 < a 1

theorem U3_admissible : admissible U3 := by
  refine ⟨⟨axis 0 1,Or.inl (by rw [axis_self]; decide)⟩,?_,?_,?_⟩
  · simp [U3,zero]
  · intro p r h hp
    rcases hp with hp | hp
    · exact Or.inl (Nat.lt_of_lt_of_le hp (h 0))
    · exact Or.inr (Nat.lt_of_lt_of_le hp (h 1))
  · intro p hp
    by_cases h : le p (axis 0 1)
    · refine ⟨axis 1 1,Or.inr (by rw [axis_self]; decide),?_⟩
      intro h1
      have hp1 := h 1
      have hp0 := h1 0
      rw [axis_other (by decide : (1 : Fin 3) ≠ 0)] at hp1
      rw [axis_other (by decide : (0 : Fin 3) ≠ 1)] at hp0
      rcases hp with hp | hp <;> omega
    · exact ⟨axis 0 1,Or.inl (by rw [axis_self]; decide),h⟩

theorem U3_right_only : ∃ A : H 3, ∀ a, bad A a ↔ U3 a := by
  apply (exact_bad_set_classification (0 : Fin 3) (fun i => ?_) U3).2 U3_admissible
  by_cases h : i=0
  · exact ⟨1,by simp [h]⟩
  · exact ⟨0,h⟩

theorem U3_no_two_residual : ¬ ∃ A : H 3, ∃ L, LeftAdj A L ∧ ∀ a, bad A a ↔ U3 a := by
  rw [exact_two_residual_bad_classification]
  rintro ⟨s,R,S,hR⟩
  obtain ⟨i,hi⟩ := S.surj 2
  have hU : U3 (R i 0) := (hR _).2 ⟨i,0,le_refl _⟩
  have he : ∃ k : Fin 3, k ≠ 2 ∧ U3 (axis k 1) ∧ le (axis k 1) (R i 0) := by
    rcases hU with h0 | h1
    · exact ⟨0,by decide,Or.inl (by rw [axis_self]; decide),(axis_le_iff _ _ _).2 h0⟩
    · exact ⟨1,by decide,Or.inr (by rw [axis_self]; decide),(axis_le_iff _ _ _).2 h1⟩
  obtain ⟨k,hk,hUk,hki⟩ := he
  obtain ⟨j,n,hj⟩ := (hR _).1 hUk
  have hji : j = i := by
    apply Classical.byContradiction
    intro hne
    have hcross := S.cross j i (Ne.symm hne) n 0
    have hle := Nat.le_trans (hj (s j)) (hki (s j))
    omega
  subst j
  have hpos := S.positive i n
  have hle := hj (s i)
  rw [hi,axis_other (Ne.symm hk)] at hle
  rw [hi] at hpos
  omega

#print axioms private_step
#print axioms right_translation_private_coordinates
#print axioms coordinate_independent
#print axioms two_residual_separating_thresholds
#print axioms narhoopOfThresholds
#print axioms atIndex_schedule
#print axioms newThreshold_test
#print axioms newThreshold_private
#print axioms new_left_res
#print axioms exact_two_residual_bad_classification
#print axioms exact_two_residual_identity_classification
#print axioms U3_right_only
#print axioms U3_no_two_residual
end
end NarhoopTwoResidualProductAgent61
