import Std

/-! Agent 56: countable indexed finite-circuit covers. Nat enumerates the edges;
    empty lists pad finite covers. The planar finite-capacity theorem and the
    graph interpretation of circuit validity are explicit hypotheses, not axioms. -/
namespace FiniteRepair56
abbrev Edge := Nat
abbrev Weight := Edge → Nat
abbrev Circuit := List Edge
abbrev Family := Nat → Circuit
abbrev Valid := Circuit → Prop
abbrev Incidence := Nat → List Edge

def hit (C : Circuit) (e : Edge) : Nat := if e ∈ C then 1 else 0

def tally (P : Family) : Nat → Weight
  | 0 => fun _ => 0
  | n+1 => fun e => tally P n e + hit (P n) e

def prefixEdges (P : Family) : Nat → List Edge
  | 0 => []
  | n+1 => prefixEdges P n ++ P n

def FamilyOK (V : Valid) (P : Family) : Prop := ∀ i, P i = [] ∨ V (P i)
def Stable (P : Family) (w : Weight) : Prop :=
  ∀ e, ∃ n, ∀ m, n ≤ m → tally P m e = w e

def Covered (V : Valid) (w : Weight) : Prop := ∃ P, FamilyOK V P ∧ Stable P w

def FiniteSupp (w : Weight) : Prop := ∃ L : List Edge, ∀ e, 0 < w e → e ∈ L

def SupportOK (V : Valid) (w : Weight) : Prop :=
  ∀ e, 0 < w e → ∃ C, V C ∧ e ∈ C ∧ ∀ f ∈ C, 0 < w f

def degree (I : Incidence) (w : Weight) (v : Nat) : Nat := ((I v).map w).sum

def EvenWeight (I : Incidence) (w : Weight) : Prop :=
  ∀ v, ∃ k, degree I w v = 2*k

def Admissible (V : Valid) (I : Incidence) (w : Weight) : Prop :=
  (∀ e, w e ≤ 2) ∧ EvenWeight I w ∧ SupportOK V w

def CircuitParity (V : Valid) (I : Incidence) : Prop := ∀ C, V C → EvenWeight I (hit C)

def FiniteCapacity (V : Valid) (I : Incidence) : Prop :=
  ∀ w, FiniteSupp w → Admissible V I w →
    ∃ (Q : Family) (L : Nat), FamilyOK V Q ∧ ∀ e, tally Q L e = w e

def FiniteDiff (w u : Weight) : Prop := ∃ D : List Edge, ∀ e, w e ≠ u e → e ∈ D

theorem hit_le_one (C : Circuit) (e : Edge) : hit C e ≤ 1 := by
  unfold hit; split <;> omega

theorem hit_empty (e : Edge) : hit [] e = 0 := by simp [hit]

theorem hit_pos (C : Circuit) (e : Edge) : 0 < hit C e ↔ e ∈ C := by
  unfold hit; split <;> simp_all

theorem tally_mono_add (P : Family) (e n k : Nat) : tally P n e ≤ tally P (n+k) e := by
  induction k with
  | zero => simp
  | succ k ih =>
    change tally P n e ≤ tally P (n+k) e + hit (P (n+k)) e
    omega

theorem tally_mono (P : Family) (e : Edge) {n m : Nat} (h : n ≤ m) :
    tally P n e ≤ tally P m e := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  exact tally_mono_add P e n k

theorem tally_le_weight {P : Family} {w : Weight} (hs : Stable P w) (n e : Nat) :
    tally P n e ≤ w e := by
  obtain ⟨k,hk⟩ := hs e
  have h := tally_mono P e (m := max n k) (by omega : n ≤ max n k)
  rw [hk (max n k) (Nat.le_max_right n k)] at h
  exact h

theorem prefix_pos (P : Family) (n e : Nat) :
    0 < tally P n e ↔ e ∈ prefixEdges P n := by
  induction n with
  | zero => simp [tally, prefixEdges]
  | succ n ih =>
    simp only [tally, prefixEdges, List.mem_append, ← ih, ← hit_pos (P n) e]
    omega

theorem prefix_witness (P : Family) (n e : Nat) (h : 0 < tally P n e) :
    ∃ i, i < n ∧ e ∈ P i := by
  induction n with
  | zero => simp [tally] at h
  | succ n ih =>
    simp only [tally] at h
    by_cases hn : 0 < tally P n e
    · obtain ⟨i,hi,he⟩ := ih hn
      exact ⟨i,by omega,he⟩
    · exact ⟨n,by omega,(hit_pos _ _).mp (by omega)⟩

theorem delta_witness (P : Family) (e n k : Nat)
    (h : tally P n e < tally P (n+k) e) :
    ∃ i, n ≤ i ∧ i < n+k ∧ e ∈ P i := by
  induction k with
  | zero => simp at h
  | succ k ih =>
    change tally P n e < tally P (n+k) e + hit (P (n+k)) e at h
    by_cases hk : tally P n e < tally P (n+k) e
    · obtain ⟨i,hi,hj,he⟩ := ih hk
      exact ⟨i,hi,by omega,he⟩
    · exact ⟨n+k,by omega,by omega,(hit_pos _ _).mp (by omega)⟩

theorem saturated_hit_zero {P : Family} {w : Weight} {e N i : Nat}
    (h : ∀ m, N ≤ m → tally P m e = w e) (hi : N ≤ i) : hit (P i) e = 0 := by
  have h0 := h i hi
  have h1 := h (i+1) (by omega)
  simp only [tally] at h1
  omega

theorem stable_on_list {P : Family} {w : Weight} (hs : Stable P w) (D : List Edge) :
    ∃ N, ∀ e ∈ D, ∀ m, N ≤ m → tally P m e = w e := by
  induction D with
  | nil => exact ⟨0,by simp⟩
  | cons d D ih =>
    obtain ⟨N,hN⟩ := hs d
    obtain ⟨M,hM⟩ := ih
    refine ⟨max N M, ?_⟩
    intro e he m hm
    rcases List.mem_cons.mp he with rfl | he
    · exact hN _ (by omega)
    · exact hM e he _ (by omega)

theorem sum_balance (l : List Edge) (a b c d : Weight)
    (h : ∀ e, a e + b e = c e + d e) :
    (l.map a).sum + (l.map b).sum = (l.map c).sum + (l.map d).sum := by
  induction l with
  | nil => simp
  | cons e l ih => simp only [List.map_cons, List.sum_cons]; have := h e; omega

theorem even_balance (I : Incidence) (a b c d : Weight)
    (h : ∀ e, a e + b e = c e + d e)
    (hb : EvenWeight I b) (hc : EvenWeight I c) (hd : EvenWeight I d) : EvenWeight I a := by
  intro v
  have hsum : degree I a v + degree I b v = degree I c v + degree I d v :=
    sum_balance (I v) a b c d h
  obtain ⟨x,hx⟩ := hb v
  obtain ⟨y,hy⟩ := hc v
  obtain ⟨z,hz⟩ := hd v
  exact ⟨(degree I a v)/2,by omega⟩

theorem degree_zero (I : Incidence) (v : Nat) : degree I (fun _ => 0) v = 0 := by
  unfold degree
  generalize I v = l
  induction l with
  | nil => rfl
  | cons e l ih => simp [ih]

theorem zero_even (I : Incidence) : EvenWeight I (fun _ => 0) := by
  intro v; exact ⟨0,by simp [degree_zero]⟩

theorem tally_even {V : Valid} {I : Incidence} {P : Family}
    (hp : CircuitParity V I) (hP : FamilyOK V P) (n : Nat) : EvenWeight I (tally P n) := by
  induction n with
  | zero => exact zero_even I
  | succ n ih =>
    have he : EvenWeight I (hit (P n)) := by
      rcases hP n with h | h
      · have : hit (P n) = fun _ => 0 := by rw [h]; funext e; exact hit_empty e
        rw [this]; exact zero_even I
      · exact hp _ h
    exact even_balance I (tally P (n+1)) (fun _ => 0) (tally P n) (hit (P n))
      (by intro e; simp [tally]) (zero_even I) ih he

-- A finite union of finite bypass circuits covers every positive edge of a finite patch.
theorem finite_bypasses {V : Valid} {w : Weight} (hu : SupportOK V w) (b : Weight)
    (hbu : ∀ e, b e ≤ w e) (D : List Edge) :
    ∃ L : List Edge, ∀ e ∈ D, 0 < b e →
      ∃ C, V C ∧ e ∈ C ∧ ∀ f ∈ C, f ∈ L ∧ 0 < w f := by
  induction D with
  | nil => exact ⟨[],by simp⟩
  | cons d D ih =>
    obtain ⟨L,hL⟩ := ih
    by_cases hd : 0 < b d
    · obtain ⟨C,hC,hdC,hpos⟩ := hu d (by have := hbu d; omega)
      refine ⟨C++L,?_⟩
      intro e he hepos
      rcases List.mem_cons.mp he with rfl | he
      · exact ⟨C,hC,hdC,fun f hf => ⟨List.mem_append.mpr (Or.inl hf),hpos f hf⟩⟩
      · obtain ⟨K,hK,heK,hKL⟩ := hL e he hepos
        exact ⟨K,hK,heK,fun f hf => ⟨List.mem_append.mpr (Or.inr (hKL f hf).1),(hKL f hf).2⟩⟩
    · refine ⟨L,?_⟩
      intro e he hepos
      rcases List.mem_cons.mp he with rfl | he
      · omega
      · exact hL e he hepos

def patch (P : Family) (w u : Weight) (N : Nat) : Weight :=
  fun e => tally P N e + u e - w e

theorem patch_properties {P : Family} {w u : Weight} {D : List Edge} {N : Nat}
    (hs : Stable P w) (hD : ∀ e, w e ≠ u e → e ∈ D)
    (hN : ∀ e ∈ D, tally P N e = w e) :
    (∀ e, patch P w u N e + w e = tally P N e + u e) ∧
    (∀ e, patch P w u N e ≤ u e) ∧
    (∀ e, e ∈ D → patch P w u N e = u e) ∧
    (∀ e, e ∉ D → patch P w u N e = tally P N e) ∧
    (∀ e, 0 < patch P w u N e → e ∈ D ++ prefixEdges P N) := by
  have hw (e : Edge) := tally_le_weight hs N e
  have heq : ∀ e, e ∉ D → w e = u e := by
    intro e h; by_cases he : w e = u e
    · exact he
    · exact False.elim (h (hD e he))
  have hon : ∀ e, e ∈ D → patch P w u N e = u e := by
    intro e he; unfold patch; rw [hN e he]; omega
  have hoff : ∀ e, e ∉ D → patch P w u N e = tally P N e := by
    intro e he; unfold patch; rw [heq e he]; omega
  refine ⟨?_,?_,hon,hoff,?_⟩
  · intro e; by_cases he : e ∈ D
    · rw [hon e he,hN e he]; omega
    · rw [hoff e he,heq e he]
  · intro e; by_cases he : e ∈ D
    · rw [hon e he]; exact Nat.le_refl _
    · rw [hoff e he,← heq e he]; exact hw e
  · intro e hp; by_cases he : e ∈ D
    · exact List.mem_append.mpr (Or.inl he)
    · rw [hoff e he] at hp
      exact List.mem_append.mpr (Or.inr ((prefix_pos P N e).mp hp))

def replace (P Q : Family) (N L : Nat) : Family := fun i =>
  if i < L then Q i else P (N + (i-L))

theorem replace_prefix (P Q : Family) (N L k e : Nat) (h : k ≤ L) :
    tally (replace P Q N L) k e = tally Q k e := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [tally,replace,ite_eq_left (show k < L by omega),ih (by omega)]

theorem replace_balance (P Q : Family) (N L k e : Nat) :
    tally (replace P Q N L) (L+k) e + tally P N e =
      tally Q L e + tally P (N+k) e := by
  induction k with
  | zero => simp [replace_prefix P Q N L L e (by omega)]
  | succ k ih =>
    have hn : L+k-L = k := by omega
    change tally (replace P Q N L) (L+k) e + hit (replace P Q N L (L+k)) e + tally P N e =
      tally Q L e + (tally P (N+k) e + hit (P (N+k)) e)
    simp only [replace,ite_eq_right (show ¬ L+k < L by omega),hn]
    omega

theorem finite_repair_forward {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I)
    (hw : Admissible V I w) (hu : Admissible V I u)
    (hd : FiniteDiff w u) (hc : Covered V w) : Covered V u := by
  obtain ⟨D,hD⟩ := hd
  obtain ⟨P,hP,hs⟩ := hc
  obtain ⟨N,hN⟩ := stable_on_list hs D
  obtain ⟨hb0,hb0u,hb0on,hb0off,hb0supp⟩ := patch_properties hs hD (fun e he => hN e he N (by omega))
  obtain ⟨L,hL⟩ := finite_bypasses hu.2.2 (patch P w u N) hb0u (D ++ prefixEdges P N)
  obtain ⟨K,hK⟩ := stable_on_list hs L
  let M := max N K
  have hNM : N ≤ M := by dsimp [M]; omega
  have hKM : K ≤ M := by dsimp [M]; omega
  obtain ⟨hb1,hb1u,hb1on,hb1off,hb1supp⟩ := patch_properties hs hD (fun e he => hN e he M hNM)
  have hsafe : SupportOK V (patch P w u M) := by
    intro e he
    by_cases hb0pos : 0 < patch P w u N e
    · obtain ⟨C,hC,heC,hCL⟩ := hL e (hb0supp e hb0pos) hb0pos
      refine ⟨C,hC,heC,?_⟩
      intro f hfC
      have hfL := (hCL f hfC).1
      have hfpos := (hCL f hfC).2
      have hfstable := hK f hfL M hKM
      unfold patch; rw [hfstable]; omega
    · have heD : e ∉ D := by
        intro hed
        have h0 := hb0on e hed
        have h1 := hb1on e hed
        omega
      have h0 := hb0off e heD
      have h1 := hb1off e heD
      obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hNM
      have hdelt : tally P N e < tally P (N+k) e := by rw [← hk]; omega
      obtain ⟨i,hiN,hiM,hei⟩ := delta_witness P e N k hdelt
      have hiM' : i < M := by omega
      have hvalid : V (P i) := by
        rcases hP i with hn | hv
        · rw [hn] at hei; simp at hei
        · exact hv
      refine ⟨P i,hvalid,hei,?_⟩
      intro f hfi
      have hfD : f ∉ D := by
        intro hfd
        have hz := saturated_hit_zero (fun m hm => hN f hfd m hm) hiN
        have hpos := (hit_pos _ _).mpr hfi
        omega
      have hpos := (hit_pos _ _).mpr hfi
      have hmono := tally_mono P f (n:=i+1) (m:=M) (by omega)
      simp only [tally] at hmono
      rw [hb1off f hfD]; omega
  have heven : EvenWeight I (patch P w u M) :=
    even_balance I _ w (tally P M) u hb1 hw.2.1 (tally_even hp hP M) hu.2.1
  have hadm : Admissible V I (patch P w u M) :=
    ⟨fun e => Nat.le_trans (hb1u e) (hu.1 e),heven,hsafe⟩
  obtain ⟨Q,T,hQ,hT⟩ := hf _ ⟨D++prefixEdges P M,hb1supp⟩ hadm
  refine ⟨replace P Q M T,?_,?_⟩
  · intro i; unfold replace; split
    · exact hQ i
    · exact hP _
  · intro e
    obtain ⟨J,hJ⟩ := hs e
    refine ⟨T+J,?_⟩
    intro m hm
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show T ≤ m by omega)
    have hbal := replace_balance P Q M T k e
    have hstable := hJ (M+k) (by omega)
    rw [hT e,hstable] at hbal
    have hb := hb1 e
    rw [hk]; omega

theorem finite_repair_iff {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I)
    (hw : Admissible V I w) (hu : Admissible V I u)
    (hd : FiniteDiff w u) : Covered V w ↔ Covered V u := by
  constructor
  · exact finite_repair_forward hp hf hw hu hd
  · apply finite_repair_forward hp hf hu hw
    obtain ⟨D,hD⟩ := hd
    exact ⟨D,fun e he => hD e (Ne.symm he)⟩


def subtract (w : Weight) (C : Circuit) : Weight := fun e => w e - hit C e

def Removable (V : Valid) (w : Weight) (C : Circuit) : Prop :=
  V C ∧ (∀ f ∈ C, 0 < w f) ∧ SupportOK V (subtract w C)

def LocalRemovable (V : Valid) (w : Weight) : Prop :=
  ∀ e, 0 < w e → ∃ C, Removable V w C ∧ e ∈ C

theorem subtract_support (w : Weight) (C : Circuit) (e : Edge) :
    0 < subtract w C e ↔ 0 < w e ∧ ¬ (w e = 1 ∧ e ∈ C) := by
  unfold subtract hit
  split <;> rename_i h <;> simp [h] <;> omega

theorem sub_empty (w : Weight) : subtract w [] = w := by
  funext e; simp [subtract,hit_empty]

theorem subtract_balance (w : Weight) (C : Circuit) (h : ∀ f ∈ C, 0 < w f) :
    ∀ e, subtract w C e + hit C e = w e := by
  intro e
  unfold subtract hit
  split
  · rename_i he; have := h e he; omega
  · omega

theorem sub_admissible {V : Valid} {I : Incidence} {w : Weight} {C : Circuit}
    (hp : CircuitParity V I) (hw : Admissible V I w) (hc : Removable V w C) :
    Admissible V I (subtract w C) := by
  refine ⟨?_,?_,hc.2.2⟩
  · intro e; have h := hw.1 e; unfold subtract; omega
  · exact even_balance I _ (hit C) w (fun _ => 0)
      (by intro e; rw [subtract_balance w C hc.2.1 e,Nat.add_zero])
      (hp C hc.1) hw.2.1 (zero_even I)

theorem sub_finite_diff (w : Weight) (C : Circuit) : FiniteDiff w (subtract w C) := by
  refine ⟨C,?_⟩
  intro e h
  by_cases he : e ∈ C
  · exact he
  · exfalso; apply h; simp [subtract,hit,he]

theorem diff_trans {w u z : Weight} (h1 : FiniteDiff w u) (h2 : FiniteDiff u z) : FiniteDiff w z := by
  obtain ⟨D,hD⟩ := h1
  obtain ⟨L,hL⟩ := h2
  refine ⟨D++L,?_⟩
  intro e he
  by_cases hw : w e = u e
  · exact List.mem_append.mpr (Or.inr (hL e (by rw [← hw]; exact he)))
  · exact List.mem_append.mpr (Or.inl (hD e hw))

theorem covered_support {V : Valid} {w : Weight} (hc : Covered V w) : SupportOK V w := by
  obtain ⟨P,hP,hs⟩ := hc
  intro e he
  obtain ⟨N,hN⟩ := hs e
  obtain ⟨i,hi,hei⟩ := prefix_witness P N e (by rw [hN N (Nat.le_refl _)]; exact he)
  have hv : V (P i) := by
    rcases hP i with hn | hv
    · rw [hn] at hei; simp at hei
    · exact hv
  refine ⟨P i,hv,hei,?_⟩
  intro f hf
  have h := tally_le_weight hs (i+1) f
  have hhit := (hit_pos _ _).mpr hf
  change tally P i f + hit (P i) f ≤ w f at h
  omega

theorem covered_delete_occurrence {V : Valid} {w : Weight} {P : Family}
    (hP : FamilyOK V P) (hs : Stable P w) (i : Nat) : Covered V (subtract w (P i)) := by
  refine ⟨replace P P (i+1) i,?_,?_⟩
  · intro j; unfold replace; split <;> exact hP _
  · intro e
    obtain ⟨N,hN⟩ := hs e
    refine ⟨i+N,?_⟩
    intro m hm
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show i ≤ m by omega)
    have hb := replace_balance P P (i+1) i k e
    have he := hN (i+1+k) (by omega)
    have hle := tally_le_weight hs (i+1) e
    change tally P i e + hit (P i) e ≤ w e at hle
    change tally (replace P P (i+1) i) (i+k) e + (tally P i e + hit (P i) e) =
      tally P i e + tally P (i+1+k) e at hb
    rw [he] at hb
    rw [hk]; unfold subtract; omega

theorem covered_local_removable {V : Valid} {w : Weight} (hc : Covered V w) : LocalRemovable V w := by
  obtain ⟨P,hP,hs⟩ := hc
  intro e he
  obtain ⟨N,hN⟩ := hs e
  obtain ⟨i,hi,hei⟩ := prefix_witness P N e (by rw [hN N (Nat.le_refl _)]; exact he)
  have hv : V (P i) := by
    rcases hP i with hn | hv
    · rw [hn] at hei; simp at hei
    · exact hv
  refine ⟨P i,⟨hv,?_,covered_support (covered_delete_occurrence hP hs i)⟩,hei⟩
  intro f hf
  have h := tally_le_weight hs (i+1) f
  have hhit := (hit_pos _ _).mpr hf
  change tally P i f + hit (P i) f ≤ w f at h
  omega

inductive Reachable (V : Valid) (w : Weight) : Weight → Prop
  | refl : Reachable V w w
  | step {u : Weight} {C : Circuit} : Reachable V w u → Removable V u C → Reachable V w (subtract u C)

def AllPerturbations (V : Valid) (I : Incidence) (w : Weight) : Prop :=
  ∀ u, Admissible V I u → FiniteDiff w u → LocalRemovable V u

def AllReachable (V : Valid) (w : Weight) : Prop := ∀ u, Reachable V w u → LocalRemovable V u

theorem reachable_adm_diff {V : Valid} {I : Incidence} {w u : Weight}
    (hp : CircuitParity V I) (hw : Admissible V I w) (hr : Reachable V w u) :
    Admissible V I u ∧ FiniteDiff w u := by
  induction hr with
  | refl => exact ⟨hw,⟨[],by simp⟩⟩
  | @step u C _ hc ih => exact ⟨sub_admissible hp ih.1 hc,diff_trans ih.2 (sub_finite_diff u C)⟩

theorem cover_all_perturbations {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I) (hw : Admissible V I w)
    (hc : Covered V w) : AllPerturbations V I w := by
  intro u hu hd; exact covered_local_removable (finite_repair_forward hp hf hw hu hd hc)

theorem perturbations_all_reachable {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hw : Admissible V I w) (ha : AllPerturbations V I w) : AllReachable V w := by
  intro u hr
  have h := reachable_adm_diff hp hw hr
  exact ha u h.1 h.2

def GreedyStep (V : Valid) (u : Weight) (C : Circuit) : Prop :=
  (C = [] ∧ ∀ e, u e = 0) ∨
  (Removable V u C ∧ ∃ e, 0 < u e ∧ e ∈ C ∧ ∀ f, f < e → u f = 0)

def GreedyRun (V : Valid) (w : Weight) (P : Family) (r : Nat → Weight) : Prop :=
  r 0 = w ∧ ∀ n, GreedyStep V (r n) (P n) ∧ r (n+1) = subtract (r n) (P n)

theorem least_positive (u : Weight) (h : ∃ e, 0 < u e) :
    ∃ e, 0 < u e ∧ ∀ f, f < e → u f = 0 := by
  classical
  obtain ⟨n,hn⟩ := h
  have aux : ∀ n, (∃ e, e ≤ n ∧ 0 < u e) → ∃ e, 0 < u e ∧ ∀ f, f < e → u f = 0 := by
    intro n
    induction n with
    | zero =>
      intro h; obtain ⟨e,he,hp⟩ := h
      have he0 : e=0 := Nat.le_zero.mp he
      subst e; exact ⟨0,hp,fun f hf => False.elim (Nat.not_lt_zero f hf)⟩
    | succ n ih =>
      intro h
      by_cases hp : ∃ e, e ≤ n ∧ 0 < u e
      · exact ih hp
      · obtain ⟨e,he,hpos⟩ := h
        have he' : e=n+1 := by
          by_cases hle : e ≤ n
          · exact False.elim (hp ⟨e,hle,hpos⟩)
          · exact Nat.le_antisymm he (Nat.succ_le_of_lt (Nat.lt_of_not_ge hle))
        subst e
        refine ⟨n+1,hpos,?_⟩
        intro f hf
        by_cases hf0 : u f = 0
        · exact hf0
        · exact False.elim (hp ⟨f,Nat.le_of_lt_succ hf,by omega⟩)
  exact aux n ⟨n,Nat.le_refl _,hn⟩

theorem step_exists {V : Valid} {w u : Weight} (ha : AllReachable V w) (hr : Reachable V w u) :
    ∃ C, GreedyStep V u C := by
  classical
  by_cases h : ∃ e, 0 < u e
  · obtain ⟨e,he,hfirst⟩ := least_positive u h
    obtain ⟨C,hC,heC⟩ := ha u hr e he
    exact ⟨C,Or.inr ⟨hC,e,he,heC,hfirst⟩⟩
  · refine ⟨[],Or.inl ⟨rfl,?_⟩⟩
    intro e; by_cases he : u e = 0
    · exact he
    · exact False.elim (h ⟨e,by omega⟩)

theorem step_reachable {V : Valid} {w u : Weight} {C : Circuit} (hr : Reachable V w u)
    (hs : GreedyStep V u C) : Reachable V w (subtract u C) := by
  rcases hs with ⟨rfl,_⟩ | ⟨hC,_⟩
  · rw [sub_empty]; exact hr
  · exact Reachable.step hr hC

noncomputable def chosen {V : Valid} {w : Weight} (ha : AllReachable V w)
    (s : {u : Weight // Reachable V w u}) : Circuit := Classical.choose (step_exists ha s.property)

theorem chosen_step {V : Valid} {w : Weight} (ha : AllReachable V w)
    (s : {u : Weight // Reachable V w u}) : GreedyStep V s.val (chosen ha s) :=
  Classical.choose_spec (step_exists ha s.property)

noncomputable def advance {V : Valid} {w : Weight} (ha : AllReachable V w)
    (s : {u : Weight // Reachable V w u}) : {u : Weight // Reachable V w u} :=
  ⟨subtract s.val (chosen ha s),step_reachable s.property (chosen_step ha s)⟩

noncomputable def states {V : Valid} {w : Weight} (ha : AllReachable V w) : Nat → {u : Weight // Reachable V w u}
  | 0 => ⟨w,Reachable.refl⟩
  | n+1 => advance ha (states ha n)

theorem greedy_exists {V : Valid} {w : Weight} (ha : AllReachable V w) :
    ∃ P r, GreedyRun V w P r := by
  refine ⟨fun n => chosen ha (states ha n),fun n => (states ha n).val,?_⟩
  exact ⟨rfl,fun n => ⟨chosen_step ha (states ha n),rfl⟩⟩

theorem greedy_balance {V : Valid} {w : Weight} {P : Family} {r : Nat → Weight}
    (h : GreedyRun V w P r) (n e : Nat) : r (n+1) e + hit (P n) e = r n e := by
  rw [(h.2 n).2]
  rcases (h.2 n).1 with ⟨hP,_⟩ | ⟨hC,_⟩
  · rw [hP,sub_empty,hit_empty,Nat.add_zero]
  · exact subtract_balance _ _ hC.2.1 e

theorem greedy_first {V : Valid} {w : Weight} {P : Family} {r : Nat → Weight}
    (h : GreedyRun V w P r) (n e : Nat) (he : 0 < r n e)
    (hfirst : ∀ f, f < e → r n f = 0) : e ∈ P n := by
  rcases (h.2 n).1 with ⟨_,hz⟩ | ⟨_,j,hj,hjP,hfirst'⟩
  · have := hz e; omega
  · have hej : e=j := by
      by_cases hel : e<j
      · have := hfirst' e hel; omega
      · by_cases hjl : j<e
        · have := hfirst j hjl; omega
        · exact Nat.le_antisymm (Nat.le_of_not_gt hjl) (Nat.le_of_not_gt hel)
    rwa [hej]

theorem residual_mono_add (P : Family) (r : Nat → Weight)
    (hb : ∀ n e, r (n+1) e + hit (P n) e = r n e) (e n k : Nat) : r (n+k) e ≤ r n e := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := hb (n+k) e
    change r (n+k+1) e ≤ r n e
    omega

theorem residual_mono (P : Family) (r : Nat → Weight)
    (hb : ∀ n e, r (n+1) e + hit (P n) e = r n e) (e : Nat) {n m : Nat} (h : n ≤ m) :
    r m e ≤ r n e := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  exact residual_mono_add P r hb e n k

-- Quantitative strengthening: after at most 2*k steps, the first k edges are zero.
theorem greedy_exhaustion (P : Family) (r : Nat → Weight)
    (h0 : ∀ e, r 0 e ≤ 2)
    (hb : ∀ n e, r (n+1) e + hit (P n) e = r n e)
    (hf : ∀ n e, 0 < r n e → (∀ f, f < e → r n f = 0) → e ∈ P n) :
    ∀ k j, j < k → r (2*k) j = 0 := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro j hj
    by_cases hjk : j < k
    · have hmono := residual_mono P r hb j (n:=2*k) (m:=2*(k+1)) (by omega)
      have hz := ih j hjk
      omega
    · have hje : j=k := by omega
      subst j
      let t := 2*k
      have hrange : r t k ≤ 2 := by
        have hm := residual_mono P r hb k (n:=0) (m:=t) (Nat.zero_le _)
        have := h0 k; omega
      have hfirst0 : ∀ f, f < k → r t f = 0 := by intro f hf; exact ih f hf
      have hfirst1 : ∀ f, f < k → r (t+1) f = 0 := by
        intro f hf
        have hz := hfirst0 f hf
        have hm := residual_mono P r hb f (n:=t) (m:=t+1) (by omega)
        omega
      have hh0 : 0 < r t k → hit (P t) k = 1 := by
        intro hpos
        have hmem := hf t k hpos hfirst0
        simp [hit,hmem]
      have hh1 : 0 < r (t+1) k → hit (P (t+1)) k = 1 := by
        intro hpos
        have hmem := hf (t+1) k hpos hfirst1
        simp [hit,hmem]
      have hb0 := hb t k
      have hb1 := hb (t+1) k
      have htadd : t+1+1=t+2 := by omega
      rw [htadd] at hb1
      have hz : r (t+2) k = 0 := by
        by_cases hp0 : 0 < r t k
        · have hh0' := hh0 hp0
          by_cases hp1 : 0 < r (t+1) k
          · have hh1' := hh1 hp1; omega
          · omega
        · omega
      have ht : 2*(k+1)=t+2 := by dsimp [t]; omega
      rw [ht]; exact hz

theorem run_tally_balance (P : Family) (r : Nat → Weight)
    (hb : ∀ n e, r (n+1) e + hit (P n) e = r n e) (n e : Nat) :
    tally P n e + r n e = r 0 e := by
  induction n with
  | zero => simp [tally]
  | succ n ih =>
    have h := hb n e
    change tally P n e + hit (P n) e + r (n+1) e = r 0 e
    omega

theorem greedy_run_covers {V : Valid} {w : Weight} {P : Family} {r : Nat → Weight}
    (hw : ∀ e, w e ≤ 2) (hg : GreedyRun V w P r) : FamilyOK V P ∧ Stable P w := by
  refine ⟨?_,?_⟩
  · intro n
    rcases (hg.2 n).1 with ⟨hp,_⟩ | ⟨hc,_⟩
    · exact Or.inl hp
    · exact Or.inr hc.1
  · intro e
    have h0 : ∀ f, r 0 f ≤ 2 := by rw [hg.1]; exact hw
    have hb := greedy_balance hg
    have hf := greedy_first hg
    have hz := greedy_exhaustion P r h0 hb hf (e+1) e (by omega)
    refine ⟨2*(e+1),?_⟩
    intro m hm
    have hmono := residual_mono P r hb e hm
    have hbal := run_tally_balance P r hb m e
    rw [hg.1] at hbal
    omega

theorem greedy_implies_covered {V : Valid} {w : Weight} (hw : ∀ e, w e ≤ 2)
    (hg : ∃ P r, GreedyRun V w P r) : Covered V w := by
  obtain ⟨P,r,hr⟩ := hg
  exact ⟨P,greedy_run_covers hw hr⟩

-- All four conditions are equivalent. FiniteCapacity is an explicit premise,
-- proved for finite planar graphs analytically using the four-colour theorem.
theorem characterization {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I) (hw : Admissible V I w) :
    (Covered V w ↔ AllPerturbations V I w) ∧
    (Covered V w ↔ AllReachable V w) ∧
    (Covered V w ↔ ∃ P r, GreedyRun V w P r) := by
  have h1 := cover_all_perturbations hp hf hw
  have h2 := perturbations_all_reachable hp hw
  have h3 : AllReachable V w → ∃ P r, GreedyRun V w P r := greedy_exists
  have h4 := greedy_implies_covered (V:=V) hw.1
  exact ⟨⟨h1,fun h => h4 (h3 (h2 h))⟩,⟨fun h => h2 (h1 h),fun h => h4 (h3 h)⟩,
    ⟨fun h => h3 (h2 (h1 h)),h4⟩⟩

-- Any reached locked edge is a genuine noncoverability certificate, with no
-- reference to a cover selection strategy or the existence of an infinite run.
theorem locked_obstruction {V : Valid} {I : Incidence} {w u : Weight} {e : Edge}
    (hp : CircuitParity V I) (hf : FiniteCapacity V I) (hw : Admissible V I w)
    (hr : Reachable V w u) (he : 0 < u e)
    (hlock : ¬ ∃ C, Removable V u C ∧ e ∈ C) : ¬ Covered V w := by
  intro hc
  have hall := perturbations_all_reachable hp hw (cover_all_perturbations hp hf hw hc)
  exact hlock (hall u hr e he)

#print axioms finite_repair_iff
#print axioms covered_delete_occurrence
#print axioms covered_local_removable
#print axioms reachable_adm_diff
#print axioms greedy_exists
#print axioms greedy_exhaustion
#print axioms greedy_run_covers
#print axioms characterization
#print axioms locked_obstruction
end FiniteRepair56
