import Std
set_option linter.unusedSectionVars false

namespace ConeZeroCritic

/-- Every positive vertex has its base value or its base value plus k. -/
def Bands (C k : Nat) (ps : List Nat) : Prop :=
  ∀ p ∈ ps, (0 < p ∧ p ≤ C) ∨ (k < p ∧ p ≤ k+C)

def High (k : Nat) (ps : List Nat) : Prop := ∀ p ∈ ps, k < p

/-- Stronger than graph safety: every processed zero vertex differs from
    every positive vertex, including pairs that need not be adjacent. -/
def Safe (k A : Nat) (ps zs : List Nat) : Prop :=
  (∀ p ∈ ps, A ≠ p) ∧
  (∀ z ∈ zs, z ≤ k ∧ A ≠ z ∧ ∀ p ∈ ps, z ≠ p)

def smallTag (k A : Nat) : Nat := if k-A = A then k-A-1 else k-A

def tag (C k j A : Nat) : Nat :=
  if A = 0 then j else if A ≤ C then smallTag k A
  else if A ≤ k then (if A = k then k-1 else k) else k

/-- j is the index of the next zero edge (one-based). -/
def Zone (C k j A : Nat) (ps zs : List Nat) : Prop :=
  (A = 0 ∧ High k ps ∧ (∀ z ∈ zs, z < j)) ∨
  (0 < A ∧ A ≤ C ∧ High k ps ∧ (∀ z ∈ zs, z < A ∨ z = smallTag k A)) ∨
  (C < A ∧ A ≤ k) ∨ k+C < A

def Inv (C k j A : Nat) (ps zs : List Nat) : Prop :=
  Bands C k ps ∧ Safe k A ps zs ∧ Zone C k j A ps zs

/-- A fixed-order perfect-information game on the remaining zero spokes.
    The existential label choice precedes the conjunction of the two
    adversary replies. The safety predicate is checked at every prefix. -/
def Win (C k : Nat) (ps : List Nat) : Nat → Nat → List Nat → Prop
  | 0, A, zs => Safe k A ps zs
  | n+1, A, zs => Safe k A ps zs ∧ ∃ t, 0 < t ∧ t ≤ k ∧
      Win C k ps n A (t::zs) ∧ Win C k ps n (A+t) (0::zs)

theorem small_arith {C k A : Nat} (hk : C+2 ≤ k) (ha : 0 < A) (hc : A ≤ C) :
    0 < smallTag k A ∧ smallTag k A ≤ k ∧ smallTag k A ≠ A ∧
    C < A + smallTag k A ∧ A + smallTag k A ≤ k := by
  unfold smallTag
  split <;> omega

theorem transition {C k j A : Nat} {ps zs : List Nat}
    (hk : C+2 ≤ k) (hj : 0 < j) (hjk : j ≤ k) (h : Inv C k j A ps zs) :
    0 < tag C k j A ∧ tag C k j A ≤ k ∧
    Inv C k (j+1) A ps (tag C k j A::zs) ∧
    Inv C k (j+1) (A+tag C k j A) ps (0::zs) := by
  rcases h with ⟨hb, ⟨hp, hz⟩, hzone⟩
  rcases hzone with ⟨rfl, hhi, hjz⟩ | ⟨ha, hc, hhi, hsmall⟩ | ⟨hc, hak⟩ | hlarge
  · have ht : tag C k j 0 = j := by simp [tag]
    rw [ht, Nat.zero_add]
    refine ⟨hj, hjk, ⟨hb, ⟨hp, ?_⟩, Or.inl ⟨rfl, hhi, ?_⟩⟩, ⟨hb, ⟨?_, ?_⟩, ?_⟩⟩
    · intro z hzmem
      rcases List.mem_cons.mp hzmem with rfl | hzmem
      · exact ⟨hjk, by omega, fun p hpm => by have := hhi p hpm; omega⟩
      · exact hz z hzmem
    · intro z hzmem
      rcases List.mem_cons.mp hzmem with rfl | hzmem
      · omega
      · have := hjz z hzmem; omega
    · intro p hpm; have := hhi p hpm; omega
    · intro z hzmem
      rcases List.mem_cons.mp hzmem with rfl | hzmem
      · exact ⟨by omega, by omega, fun p hpm => by have := hhi p hpm; omega⟩
      · have hh := hz z hzmem
        have hlt := hjz z hzmem
        exact ⟨hh.1, by omega, hh.2.2⟩
    · by_cases hJC : j ≤ C
      · right; left
        refine ⟨hj, hJC, hhi, ?_⟩
        intro z hzmem
        rcases List.mem_cons.mp hzmem with rfl | hzmem
        · left; omega
        · left; exact hjz z hzmem
      · exact Or.inr (Or.inr (Or.inl ⟨by omega, hjk⟩))
  · have ht : tag C k j A = smallTag k A := by simp [tag, Nat.ne_of_gt ha, hc]
    rw [ht]
    rcases small_arith hk ha hc with ⟨htp, htk, htne, hsumc, hsumk⟩
    refine ⟨htp, htk, ⟨hb, ⟨hp, ?_⟩, Or.inr (Or.inl ⟨ha,hc,hhi,?_⟩)⟩,
      ⟨hb, ⟨?_, ?_⟩, Or.inr (Or.inr (Or.inl ⟨hsumc, hsumk⟩))⟩⟩
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · exact ⟨htk, Ne.symm htne, fun p hpm => by have := hhi p hpm; omega⟩
      · exact hz z hzm
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · exact Or.inr rfl
      · exact hsmall z hzm
    · intro p hpm; have := hhi p hpm; omega
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · exact ⟨by omega, by omega, fun p hpm => by have := hhi p hpm; omega⟩
      · have hh := hz z hzm
        have hh' := hsmall z hzm
        refine ⟨hh.1, ?_, hh.2.2⟩
        rcases hh' with hlt | heq <;> omega
  · have ha : A ≠ 0 := by omega
    have hnc : ¬ A ≤ C := by omega
    have ht : tag C k j A = (if A = k then k-1 else k) := by simp [tag, ha, hnc, hak]
    rw [ht]
    let t := if A = k then k-1 else k
    change 0 < t ∧ t ≤ k ∧ Inv C k (j+1) A ps (t::zs) ∧ Inv C k (j+1) (A+t) ps (0::zs)
    have ht' : C < t ∧ t ≤ k ∧ t ≠ A ∧ k+C < A+t := by
      dsimp [t]; split <;> omega
    rcases ht' with ⟨htc, htk, htne, hsum⟩
    refine ⟨by omega, htk, ⟨hb, ⟨hp, ?_⟩, Or.inr (Or.inr (Or.inl ⟨hc,hak⟩))⟩,
      ⟨hb, ⟨?_, ?_⟩, Or.inr (Or.inr (Or.inr hsum))⟩⟩
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · refine ⟨htk, Ne.symm htne, ?_⟩
        intro p hpm; rcases hb p hpm with hlo | hhi <;> omega
      · exact hz z hzm
    · intro p hpm; rcases hb p hpm with hlo | hhi <;> omega
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · refine ⟨by omega, by omega, ?_⟩
        intro p hpm; rcases hb p hpm with hlo | hhi <;> omega
      · have hh := hz z hzm; exact ⟨hh.1, by omega, hh.2.2⟩
  · have ha : A ≠ 0 := by omega
    have hnc : ¬ A ≤ C := by omega
    have hnk : ¬ A ≤ k := by omega
    have ht : tag C k j A = k := by simp [tag, ha, hnc, hnk]
    rw [ht]
    refine ⟨by omega, by omega, ⟨hb, ⟨hp, ?_⟩, Or.inr (Or.inr (Or.inr hlarge))⟩,
      ⟨hb, ⟨?_, ?_⟩, Or.inr (Or.inr (Or.inr (by omega)))⟩⟩
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · refine ⟨by omega, by omega, ?_⟩
        intro p hpm; rcases hb p hpm with hlo | hhi <;> omega
      · exact hz z hzm
    · intro p hpm; rcases hb p hpm with hlo | hhi <;> omega
    · intro z hzm
      rcases List.mem_cons.mp hzm with rfl | hzm
      · refine ⟨by omega, by omega, ?_⟩
        intro p hpm; rcases hb p hpm with hlo | hhi <;> omega
      · have hh := hz z hzm; exact ⟨hh.1, by omega, hh.2.2⟩

theorem win_of_inv (C k n j A : Nat) (ps zs : List Nat)
    (hk : C+2 ≤ k) (hj : 0 < j) (hsupply : j+n ≤ k+1)
    (h : Inv C k j A ps zs) : Win C k ps n A zs := by
  induction n generalizing j A zs with
  | zero => exact h.2.1
  | succ n ih =>
    have hh := transition hk hj (by omega : j ≤ k) h
    exact ⟨h.2.1, tag C k j A, hh.1, hh.2.1,
      ih (j+1) A (tag C k j A::zs) (by omega) (by omega) hh.2.2.1,
      ih (j+1) (A+tag C k j A) (0::zs) (by omega) (by omega) hh.2.2.2⟩

end ConeZeroCritic

#print axioms ConeZeroCritic.small_arith
#print axioms ConeZeroCritic.transition
#print axioms ConeZeroCritic.win_of_inv

namespace ConeZeroCritic

universe u
variable {V : Type u} [DecidableEq V]

def bump (s : V → Nat) (v : V) (t : Nat) : V → Nat :=
  fun w => if w = v then s w + t else s w

@[simp] theorem bump_same (s : V → Nat) (v : V) (t : Nat) : bump s v t v = s v+t := by simp [bump]
@[simp] theorem bump_other (s : V → Nat) (v w : V) (t : Nat) (h : w ≠ v) : bump s v t w = s w := by simp [bump, h]

theorem map_bump (s : V → Nat) (v : V) (t : Nat) (l : List V) (h : v ∉ l) :
    l.map (bump s v t) = l.map s := by
  apply List.map_congr_left
  intro w hw
  apply bump_other
  intro he; subst w; exact h hw

/-- Literal spoke game: on each fixed spoke v, labeler chooses t before
    orienter chooses whether t enters v or the apex. -/
def SpokeWin (k : Nat) (goal : Nat → (V → Nat) → Prop) : List V → Nat → (V → Nat) → Prop
  | [], A, s => goal A s
  | v::vs, A, s => ∃ t, 0 < t ∧ t ≤ k ∧
      SpokeWin k goal vs A (bump s v t) ∧ SpokeWin k goal vs (A+t) s

def ConeProper (adj : V → V → Prop) (A : Nat) (s : V → Nat) : Prop :=
  (∀ v, A ≠ s v) ∧ (∀ u v, adj u v → s u ≠ s v)

def Shifted (k : Nat) (base s : V → Nat) (P : List V) : Prop :=
  ∀ v ∈ P, s v = base v ∨ s v = base v+k

theorem shifted_distinct {C k x y x' y' : Nat}
    (hk : C < k) (hx : 0 < x ∧ x ≤ C) (hy : 0 < y ∧ y ≤ C) (hxy : x ≠ y)
    (hxs : x' = x ∨ x' = x+k) (hys : y' = y ∨ y' = y+k) : x' ≠ y' := by
  rcases hxs with hxs | hxs <;> rcases hys with hys | hys <;> omega

/-- The arithmetic zero phase is lifted to a genuine cone graph, not
    merely a list of unrelated numeric inequalities. The base is already
    proper; P are positive vertices and D/R are played/unplayed zeros. -/
theorem finish_zero_spokes (adj : V → V → Prop) (base : V → Nat) (P : List V)
    (C k : Nat) (hk : C+2 ≤ k)
    (hbase : ∀ u v, adj u v → base u ≠ base v)
    (hP : ∀ p ∈ P, 0 < base p ∧ base p ≤ C)
    (R D : List V) (A j : Nat) (s : V → Nat)
    (hcover : ∀ v, v ∈ P ∨ v ∈ D ∨ v ∈ R)
    (hD : ∀ z ∈ D, base z = 0) (hR : ∀ z ∈ R, base z = 0 ∧ s z = 0)
    (hn : R.Nodup) (hDR : ∀ v ∈ R, v ∉ D)
    (hs : Shifted k base s P)
    (hj : 0 < j) (hsupply : j + R.length ≤ k+1)
    (hi : Inv C k j A (P.map s) (D.map s)) :
    SpokeWin k (ConeProper adj) R A s := by
  induction R generalizing D A j s with
  | nil =>
    change ConeProper adj A s
    have hcov : ∀ v, v ∈ P ∨ v ∈ D := by
      intro v; simpa using hcover v
    rcases hi with ⟨hb, ⟨hap, hdz⟩, hz⟩
    constructor
    · intro v
      rcases hcov v with hp | hd
      · exact hap (s v) (List.mem_map_of_mem hp)
      · exact (hdz (s v) (List.mem_map_of_mem hd)).2.1
    · intro u v huv
      have hneq := hbase u v huv
      rcases hcov u with hu | hu <;> rcases hcov v with hv | hv
      · exact shifted_distinct (by omega : C < k) (hP u hu) (hP v hv) hneq (hs u hu) (hs v hv)
      · exact Ne.symm ((hdz (s v) (List.mem_map_of_mem hv)).2.2 (s u) (List.mem_map_of_mem hu))
      · exact (hdz (s u) (List.mem_map_of_mem hu)).2.2 (s v) (List.mem_map_of_mem hv)
      · exact False.elim (hneq ((hD u hu).trans (hD v hv).symm))
  | cons v vs ih =>
    have hvR : v ∈ v::vs := List.mem_cons_self
    have hv0 := hR v hvR
    have hvP : v ∉ P := by intro h; have := (hP v h).1; omega
    have hvD := hDR v hvR
    have hvvs := (List.nodup_cons.mp hn).1
    have hn' := (List.nodup_cons.mp hn).2
    have hcov' : ∀ w, w ∈ P ∨ w ∈ v::D ∨ w ∈ vs := by
      intro w
      rcases hcover w with hw | hw | hw
      · exact Or.inl hw
      · exact Or.inr (Or.inl (List.mem_cons_of_mem _ hw))
      · rcases List.mem_cons.mp hw with h | h
        · subst w; exact Or.inr (Or.inl List.mem_cons_self)
        · exact Or.inr (Or.inr h)
    have hD' : ∀ w ∈ v::D, base w = 0 := by
      intro w hw; rcases List.mem_cons.mp hw with rfl | hw
      · exact hv0.1
      · exact hD w hw
    have hDR' : ∀ w ∈ vs, w ∉ v::D := by
      intro w hw hmem; rcases List.mem_cons.mp hmem with he | hd
      · subst w; exact hvvs hw
      · exact hDR w (List.mem_cons_of_mem _ hw) hd
    have hh := transition hk hj (by simp at hsupply; omega : j ≤ k) hi
    let t := tag C k j A
    change ∃ t, 0 < t ∧ t ≤ k ∧ SpokeWin k (ConeProper adj) vs A (bump s v t) ∧ SpokeWin k (ConeProper adj) vs (A+t) s
    refine ⟨t, hh.1, hh.2.1, ?_, ?_⟩
    · refine ih (v::D) A (j+1) (bump s v t) hcov' hD' ?_ hn' hDR' ?_ (by omega) (by simp at hsupply; omega) ?_
      · intro w hw
        have hwne : w ≠ v := by intro he; subst w; exact hvvs hw
        have hwr := hR w (List.mem_cons_of_mem _ hw)
        simpa [bump, hwne] using hwr
      · intro p hp
        have hpne : p ≠ v := by intro he; subst p; exact hvP hp
        simpa [bump, hpne] using hs p hp
      · rw [map_bump s v t P hvP, List.map_cons, map_bump s v t D hvD, bump_same, hv0.2, Nat.zero_add]
        exact hh.2.2.1
    · refine ih (v::D) (A+t) (j+1) s hcov' hD' ?_ hn' hDR' hs (by omega) (by simp at hsupply; omega) ?_
      · intro w hw; exact hR w (List.mem_cons_of_mem _ hw)
      · rw [List.map_cons, hv0.2]
        exact hh.2.2.2

/-- Fixed-order games compose: if the first phase can force the existence
    of a winning continuation, the concatenation is winning. -/
theorem spoke_append (k : Nat) (goal : Nat → (V → Nat) → Prop) (P Z : List V) (A : Nat) (s : V → Nat)
    (h : SpokeWin k (fun A s => SpokeWin k goal Z A s) P A s) : SpokeWin k goal (P++Z) A s := by
  induction P generalizing A s with
  | nil => exact h
  | cons v vs ih =>
    rcases h with ⟨t, ht, htk, h1, h2⟩
    exact ⟨t, ht, htk, ih A (bump s v t) h1, ih (A+t) s h2⟩

/-- Force the positive-spoke phase: every positive vertex has its base sum
    or its shift by k; the apex is a multiple of k, and if it is zero all
    played positive vertices are high. -/
def PositiveInv (k : Nat) (base : V → Nat) (D R Z : List V) (A : Nat) (s : V → Nat) : Prop :=
  (∃ m, A = m*k) ∧ Shifted k base s D ∧
  (∀ v ∈ R, s v = base v) ∧ (∀ v ∈ Z, s v = base v) ∧
  (A = 0 → ∀ v ∈ D, s v = base v+k)

theorem positive_phase (k : Nat) (hk : 0 < k) (base : V → Nat) (Z : List V)
    (goal : Nat → (V → Nat) → Prop) (R D : List V) (A : Nat) (s : V → Nat)
    (hn : R.Nodup) (hRD : ∀ v ∈ R, v ∉ D) (hRZ : ∀ v ∈ R, v ∉ Z)
    (h : PositiveInv k base D R Z A s)
    (hgoal : ∀ A' s', PositiveInv k base (R.reverse++D) [] Z A' s' → goal A' s') :
    SpokeWin k goal R A s := by
  induction R generalizing D A s with
  | nil => exact hgoal A s (by simpa using h)
  | cons v vs ih =>
    have hvR : v ∈ v::vs := List.mem_cons_self
    have hvD := hRD v hvR
    have hvZ := hRZ v hvR
    rcases List.nodup_cons.mp hn with ⟨hvvs, hn'⟩
    have hRD' : ∀ w ∈ vs, w ∉ v::D := by
      intro w hw hmem; rcases List.mem_cons.mp hmem with he | hd
      · subst w; exact hvvs hw
      · exact hRD w (List.mem_cons_of_mem _ hw) hd
    have hRZ' : ∀ w ∈ vs, w ∉ Z := fun w hw => hRZ w (List.mem_cons_of_mem _ hw)
    have hgoal' : ∀ A' s', PositiveInv k base (vs.reverse++v::D) [] Z A' s' → goal A' s' := by
      intro A' s' hh; apply hgoal A' s'; simpa [List.reverse_cons, List.append_assoc] using hh
    rcases h with ⟨hmul, hshift, hR, hZ, hhigh⟩
    have hvbase := hR v hvR
    change ∃ t, 0 < t ∧ t ≤ k ∧ SpokeWin k goal vs A (bump s v t) ∧ SpokeWin k goal vs (A+t) s
    refine ⟨k, hk, Nat.le_refl _, ?_, ?_⟩
    · apply ih (v::D) A (bump s v k) hn' hRD' hRZ' ?_ hgoal'
      refine ⟨hmul, ?_, ?_, ?_, ?_⟩
      · intro w hw; rcases List.mem_cons.mp hw with rfl | hw
        · exact Or.inr (by simp [hvbase])
        · have hwne : w ≠ v := by intro he; subst w; exact hvD hw
          simpa [bump, hwne] using hshift w hw
      · intro w hw
        have hwne : w ≠ v := by intro he; subst w; exact hvvs hw
        simpa [bump, hwne] using hR w (List.mem_cons_of_mem _ hw)
      · intro w hw
        have hwne : w ≠ v := by intro he; subst w; exact hvZ hw
        simpa [bump, hwne] using hZ w hw
      · intro hA w hw; rcases List.mem_cons.mp hw with rfl | hw
        · simp [hvbase]
        · have hwne : w ≠ v := by intro he; subst w; exact hvD hw
          simpa [bump, hwne] using hhigh hA w hw
    · apply ih (v::D) (A+k) s hn' hRD' hRZ' ?_ hgoal'
      refine ⟨?_, ?_, ?_, hZ, ?_⟩
      · rcases hmul with ⟨m, hm⟩; exact ⟨m+1, by rw [Nat.add_mul, Nat.one_mul, hm]⟩
      · intro w hw; rcases List.mem_cons.mp hw with rfl | hw
        · exact Or.inl hvbase
        · exact hshift w hw
      · intro w hw; exact hR w (List.mem_cons_of_mem _ hw)
      · intro hA; omega

/-- Exact, unbounded cone-extension theorem. Every base graph relation
    with a proper nonnegative base sum assignment at most C, and at most
    k zero vertices, admits a fixed-order adaptive winning spoke phase.
    P and Z enumerate all vertices without repeats. This is the entire
    novel graph-theoretic extension from the base phase to the cone. -/
theorem cone_extension (adj : V → V → Prop) (base : V → Nat) (P Z : List V) (C k : Nat)
    (hk : C+2 ≤ k) (hcover : ∀ v, v ∈ P ∨ v ∈ Z)
    (hPn : P.Nodup) (hZn : Z.Nodup) (hZk : Z.length ≤ k)
    (hP : ∀ p ∈ P, 0 < base p ∧ base p ≤ C) (hZ : ∀ z ∈ Z, base z = 0)
    (hbase : ∀ u v, adj u v → base u ≠ base v) :
    SpokeWin k (ConeProper adj) (P++Z) 0 base := by
  apply spoke_append
  refine positive_phase k (by omega) base Z _ P [] 0 base hPn ?_ ?_ ?_ ?_
  · simp
  · intro p hp hz; have := (hP p hp).1; have := hZ p hz; omega
  · refine ⟨⟨0, by simp⟩, ?_, ?_, ?_, ?_⟩ <;> simp [Shifted]
  · intro A s hh
    simp only [List.append_nil] at hh
    rcases hh with ⟨hmul, hshift, _, hsz, hhigh⟩
    have hPr : ∀ p ∈ P.reverse, 0 < base p ∧ base p ≤ C := by
      intro p hp; exact hP p (by simpa using hp)
    have hcov : ∀ v, v ∈ P.reverse ∨ v ∈ ([] : List V) ∨ v ∈ Z := by
      intro v; simpa using hcover v
    have hb : Bands C k (P.reverse.map s) := by
      intro p hp
      rcases List.mem_map.mp hp with ⟨v,hv,rfl⟩
      have hh := hPr v hv
      rcases hshift v hv with hlo | hhi
      · left; omega
      · right; omega
    rcases hmul with ⟨m, hm⟩
    have hAcase : A = 0 ∨ A = k ∨ k+C < A := by
      by_cases h0 : m = 0
      · left; simpa [h0] using hm
      by_cases h1 : m = 1
      · right; left; simpa [h1] using hm
      right; right
      have ht : 2*k ≤ m*k := Nat.mul_le_mul_right k (by omega)
      omega
    have hhigh' : A = 0 → High k (P.reverse.map s) := by
      intro hA p hp; rcases List.mem_map.mp hp with ⟨v,hv,rfl⟩
      have hh := hhigh hA v hv
      have := (hPr v hv).1; omega
    have hi : Inv C k 1 A (P.reverse.map s) ([].map s) := by
      refine ⟨hb, ⟨?_, by simp⟩, ?_⟩
      · intro p hp; rcases hAcase with h0 | h1 | h2
        · have := hhigh' h0 p hp; omega
        · rcases hb p hp with hlo | hhi <;> omega
        · rcases hb p hp with hlo | hhi <;> omega
      · rcases hAcase with h0 | h1 | h2
        · exact Or.inl ⟨h0,hhigh' h0,by simp⟩
        · exact Or.inr (Or.inr (Or.inl ⟨by omega,by omega⟩))
        · exact Or.inr (Or.inr (Or.inr h2))
    apply finish_zero_spokes adj base P.reverse C k hk hbase hPr Z [] A 1 s hcov (by simp) ?_ hZn (by simp) hshift (by omega) (by omega) hi
    intro z hz; exact ⟨hZ z hz, (hsz z hz).trans (hZ z hz)⟩

end ConeZeroCritic

#print axioms ConeZeroCritic.finish_zero_spokes
#print axioms ConeZeroCritic.positive_phase
#print axioms ConeZeroCritic.cone_extension

namespace ConeZeroCritic

universe u
variable {V : Type u} [DecidableEq V]

abbrev Edge (V : Type u) := V × V

def EdgeWin (k : Nat) (goal : (V → Nat) → Prop) : List (Edge V) → (V → Nat) → Prop
  | [], s => goal s
  | (u,v)::es, s => ∃ t, 0 < t ∧ t ≤ k ∧
      EdgeWin k goal es (bump s u t) ∧ EdgeWin k goal es (bump s v t)

def Proper (es : List (Edge V)) (s : V → Nat) : Prop :=
  ∀ e ∈ es, s e.1 ≠ s e.2

def incident (v : V) (e : Edge V) : Bool := decide (e.1 = v ∨ e.2 = v)
def degree (es : List (Edge V)) (v : V) : Nat := (es.filter (incident v)).length

theorem degree_cons (v : V) (e : Edge V) (es : List (Edge V)) :
    degree (e::es) v = degree es v + if incident v e then 1 else 0 := by
  unfold degree; rw [List.filter_cons]; split <;> simp [*]

def forbid (s : V → Nat) (v : V) (e : Edge V) : Nat :=
  if e.1 = v then s e.2 - s e.1 else s e.1 - s e.2

def forbiddens (es : List (Edge V)) (s : V → Nat) (v : V) : List Nat :=
  (es.filter (incident v)).map (forbid s v)

theorem forbidden_length (es : List (Edge V)) (s : V → Nat) (v : V) :
    (forbiddens es s v).length = degree es v := by simp [forbiddens,degree]

theorem fresh_tag (l : List Nat) (k : Nat) (h : l.length < k) :
    ∃ t, 0 < t ∧ t ≤ k ∧ t ∉ l := by
  classical
  apply Classical.byContradiction
  intro hn
  have hsub : List.range' 1 k ⊆ l := by
    intro t ht
    rcases List.mem_range'.mp ht with ⟨i,hi,he⟩
    simp at he
    apply Classical.byContradiction
    intro hnt
    exact hn ⟨t,by omega,by omega,hnt⟩
  have hle := (List.nodup_range' (s := 1) (n := k)).length_le_of_subset hsub
  simp at hle; omega

theorem proper_bump_of_avoid (es : List (Edge V)) (s : V → Nat) (v : V) (t : Nat)
    (hp : Proper es s) (havoid : t ∉ forbiddens es s v) (ht : 0 < t) :
    Proper es (bump s v t) := by
  intro e he
  have hp' := hp e he
  have hneq : e.1 ≠ e.2 := by intro hh; exact hp' (congrArg s hh)
  by_cases h1 : e.1 = v
  · have h2 : e.2 ≠ v := by intro hh; exact hneq (h1.trans hh.symm)
    have hmem : e ∈ es.filter (incident v) := List.mem_filter.mpr ⟨he, by simp [incident,h1]⟩
    have hbad : t ≠ s e.2 - s e.1 := by
      intro h; apply havoid
      apply List.mem_map.mpr; exact ⟨e,hmem,by simp [forbid,h1,h]⟩
    simp only [bump, h1, ite_true, h2, ite_false] at *
    omega
  · by_cases h2 : e.2 = v
    · have hmem : e ∈ es.filter (incident v) := List.mem_filter.mpr ⟨he, by simp [incident,h2]⟩
      have hbad : t ≠ s e.1 - s e.2 := by
        intro h; apply havoid
        apply List.mem_map.mpr; exact ⟨e,hmem,by simp [forbid,h1,h]⟩
      simp only [bump, h1, ite_false, h2, ite_true] at *
      omega
    · simpa [bump,h1,h2] using hp'

theorem proper_new_both (D : List (Edge V)) (s : V → Nat) (u v : V) (t : Nat)
    (hne : u ≠ v) (hp : Proper D s) (ht : 0 < t)
    (havoid : t ∉ (max (s u-s v) (s v-s u))::(forbiddens D s u ++ forbiddens D s v)) :
    Proper ((u,v)::D) (bump s u t) ∧ Proper ((u,v)::D) (bump s v t) := by
  have hbad : t ≠ max (s u-s v) (s v-s u) := by
    intro he; apply havoid; exact List.mem_cons.mpr (Or.inl he)
  have hu : t ∉ forbiddens D s u := by
    intro hh; apply havoid; exact List.mem_cons_of_mem _ (List.mem_append.mpr (Or.inl hh))
  have hv : t ∉ forbiddens D s v := by
    intro hh; apply havoid; exact List.mem_cons_of_mem _ (List.mem_append.mpr (Or.inr hh))
  constructor <;> intro e he <;> rcases List.mem_cons.mp he with rfl | he
  · simp [bump,Ne.symm hne]; omega
  · exact proper_bump_of_avoid D s u t hp hu ht e he
  · simp [bump,hne]; omega
  · exact proper_bump_of_avoid D s v t hp hv ht e he

/-- The greedy rule works for every edge ordering and every orientation,
    with each sum bounded by 2b times the number of processed incident edges. -/
theorem greedy_phase (b k : Nat) (hk : 2*b ≤ k) (goal : (V → Nat) → Prop)
    (R D : List (Edge V)) (s : V → Nat)
    (hsimple : ∀ e ∈ R, e.1 ≠ e.2)
    (hdeg : ∀ v, degree D v + degree R v ≤ b)
    (hproper : Proper D s) (hsum : ∀ v, s v ≤ (2*b) * degree D v)
    (hgoal : ∀ s', Proper (R.reverse++D) s' → (∀ v, s' v ≤ (2*b)*b) → goal s') :
    EdgeWin k goal R s := by
  induction R generalizing D s with
  | nil =>
    apply hgoal s (by simpa using hproper)
    intro v
    have h := hdeg v
    have hD : degree D v ≤ b := by omega
    exact Nat.le_trans (hsum v) (Nat.mul_le_mul_left (2*b) hD)
  | cons e es ih =>
    rcases e with ⟨u,v⟩
    have hmem : (u,v) ∈ (u,v)::es := List.mem_cons_self
    have huv := hsimple (u,v) hmem
    have hs' : ∀ e ∈ es, e.1 ≠ e.2 := fun e he => hsimple e (List.mem_cons_of_mem _ he)
    have hdeg' : ∀ w, degree ((u,v)::D) w + degree es w ≤ b := by
      intro w; have hh := hdeg w; rw [degree_cons] at hh ⊢; omega
    have hdu := hdeg u; have hdv := hdeg v
    rw [degree_cons] at hdu hdv
    simp [incident] at hdu hdv
    let bad := max (s u-s v) (s v-s u)::(forbiddens D s u ++ forbiddens D s v)
    have hbad : bad.length < 2*b := by
      simp [bad, forbidden_length]; omega
    rcases fresh_tag bad (2*b) hbad with ⟨t,ht,htk,havoid⟩
    have hboth := proper_new_both D s u v t huv hproper ht havoid
    have hgoal' : ∀ s', Proper (es.reverse++(u,v)::D) s' → (∀ w, s' w ≤ (2*b)*b) → goal s' := by
      intro s' h hsum'; apply hgoal s' ?_ hsum'; simpa [List.reverse_cons,List.append_assoc] using h
    have hsumu : ∀ w, bump s u t w ≤ (2*b)*degree ((u,v)::D) w := by
      intro w; by_cases he : w=u
      · subst w; simp [degree_cons,incident,Nat.mul_add]; have := hsum u; omega
      · rw [bump_other _ _ _ _ he, degree_cons, Nat.mul_add]; have := hsum w; omega
    have hsumv : ∀ w, bump s v t w ≤ (2*b)*degree ((u,v)::D) w := by
      intro w; by_cases he : w=v
      · subst w; simp [degree_cons,incident,Nat.mul_add]; have := hsum v; omega
      · rw [bump_other _ _ _ _ he, degree_cons, Nat.mul_add]; have := hsum w; omega
    exact ⟨t,ht,by omega, ih ((u,v)::D) (bump s u t) hs' hdeg' hboth.1 hsumu hgoal',
      ih ((u,v)::D) (bump s v t) hs' hdeg' hboth.2 hsumv hgoal'⟩

end ConeZeroCritic

#print axioms ConeZeroCritic.fresh_tag
#print axioms ConeZeroCritic.proper_new_both
#print axioms ConeZeroCritic.greedy_phase

namespace ConeZeroCritic

universe u
variable {V : Type u} [DecidableEq V]

/-- The actual game on a remaining edge list: labeler chooses ANY unused
    edge (a permutation puts it first), then the tag, then orienter chooses
    the receiving endpoint. The terminal goal is evaluated only at exhaustion. -/
inductive CanWin (k : Nat) (goal : (V → Nat) → Prop) : List (Edge V) → (V → Nat) → Prop
  | done {s} : goal s → CanWin k goal [] s
  | step {l r : List (Edge V)} {u v : V} {s : V → Nat} {t : Nat} :
      l.Perm ((u,v)::r) → 0 < t → t ≤ k →
      CanWin k goal r (bump s u t) → CanWin k goal r (bump s v t) → CanWin k goal l s

theorem game_perm (k : Nat) (goal : (V → Nat) → Prop) (l l' : List (Edge V)) (s : V → Nat)
    (hp : l'.Perm l) (h : CanWin k goal l s) : CanWin k goal l' s := by
  cases h with
  | done hg => rw [hp.eq_nil]; exact CanWin.done hg
  | step he ht hk h1 h2 => exact CanWin.step (hp.trans he) ht hk h1 h2

def extend (A : Nat) (s : V → Nat) : Option V → Nat
  | none => A
  | some v => s v

def liftEdge (e : Edge V) : Edge (Option V) := (some e.1, some e.2)
def spoke (v : V) : Edge (Option V) := (some v, none)

theorem bump_extend_vertex (A : Nat) (s : V → Nat) (v : V) (t : Nat) :
    bump (extend A s) (some v) t = extend A (bump s v t) := by
  funext w
  cases w with
  | none => simp [bump,extend]
  | some w => simp [bump,extend]

theorem bump_extend_apex (A : Nat) (s : V → Nat) (t : Nat) :
    bump (extend A s) none t = extend (A+t) s := by
  funext w; cases w <;> simp [bump,extend]

theorem spoke_game (k : Nat) (G : (Option V → Nat) → Prop) (L : List V) (A : Nat) (s : V → Nat)
    (h : SpokeWin k (fun A s => G (extend A s)) L A s) :
    CanWin k G (L.map spoke) (extend A s) := by
  induction L generalizing A s with
  | nil => exact CanWin.done h
  | cons v vs ih =>
    rcases h with ⟨t,ht,htk,h1,h2⟩
    have h1' := ih A (bump s v t) h1
    have h2' := ih (A+t) s h2
    rw [← bump_extend_vertex] at h1'
    rw [← bump_extend_apex] at h2'
    exact CanWin.step (List.Perm.refl _) ht htk h1' h2'

theorem lift_base_game (k : Nat) (G : (Option V → Nat) → Prop) (E : List (Edge V)) (L : List V) (s : V → Nat)
    (h : EdgeWin k (fun s => CanWin k G (L.map spoke) (extend 0 s)) E s) :
    CanWin k G (E.map liftEdge ++ L.map spoke) (extend 0 s) := by
  induction E generalizing s with
  | nil => exact h
  | cons e es ih =>
    rcases e with ⟨u,v⟩
    rcases h with ⟨t,ht,htk,h1,h2⟩
    have h1' := ih (bump s u t) h1
    have h2' := ih (bump s v t) h2
    rw [← bump_extend_vertex] at h1' h2'
    exact CanWin.step (List.Perm.refl _) ht htk h1' h2'

def Adj (E : List (Edge V)) (u v : V) : Prop := (u,v) ∈ E ∨ (v,u) ∈ E

theorem cone_proper_literal (E : List (Edge V)) (L : List V) (A : Nat) (s : V → Nat)
    (h : ConeProper (Adj E) A s) : Proper (E.map liftEdge ++ L.map spoke) (extend A s) := by
  intro e he
  rcases List.mem_append.mp he with he | he
  · rcases List.mem_map.mp he with ⟨⟨u,v⟩,huv,rfl⟩
    exact h.2 u v (Or.inl huv)
  · rcases List.mem_map.mp he with ⟨v,hv,rfl⟩
    exact Ne.symm (h.1 v)

theorem spoke_goal_mono (k : Nat) (G H : Nat → (V → Nat) → Prop) (L : List V) (A : Nat) (s : V → Nat)
    (h : SpokeWin k G L A s) (hm : ∀ A s, G A s → H A s) : SpokeWin k H L A s := by
  induction L generalizing A s with
  | nil => exact hm A s h
  | cons v vs ih =>
    rcases h with ⟨t,ht,htk,h1,h2⟩
    exact ⟨t,ht,htk,ih A (bump s v t) h1,ih (A+t) s h2⟩

/-- An independent set is a duplicate-free list containing no base edge.
    Requiring every such list to have length at most k is exactly alpha≤k. -/
def AlphaLe (E : List (Edge V)) (k : Nat) : Prop :=
  ∀ I : List V, I.Nodup → (∀ u ∈ I, ∀ v ∈ I, ¬ Adj E u v) → I.length ≤ k

/-- Literal full upper bound for the original adaptive game, with arbitrary
    graph size and maximum degree.  All edges are played exactly once,
    actual endpoint sums are updated, and the final objective compares
    actual sums on all original cone edges.  No finite enumeration. -/
theorem cone_upper (E : List (Edge V)) (L : List V) (b k : Nat)
    (hL : L.Nodup) (hcover : ∀ v, v ∈ L)
    (hsimple : ∀ e ∈ E, e.1 ≠ e.2) (hdeg : ∀ v, degree E v ≤ b)
    (hk : (2*b)*b+2 ≤ k) (hAlpha : AlphaLe E k) :
    CanWin k (Proper (E.map liftEdge ++ L.map spoke)) (E.map liftEdge ++ L.map spoke) (fun _ => 0) := by
  let G := Proper (E.map liftEdge ++ L.map spoke)
  have hkb : 2*b ≤ k := by
    by_cases h0 : b = 0
    · simp [h0]
    · have hmul := Nat.mul_le_mul_left (2*b) (by omega : 1 ≤ b)
      simp at hmul; omega
  have hbase : EdgeWin k (fun s => CanWin k G (L.map spoke) (extend 0 s)) E (fun _ => 0) := by
    refine greedy_phase b k hkb _ E [] (fun _ => 0) hsimple ?_ ?_ ?_ ?_
    · intro v; simpa [degree] using hdeg v
    · simp [Proper]
    · intro v; omega
    · intro s hp hC
      have hp' : ∀ u v, Adj E u v → s u ≠ s v := by
        intro u v he
        rcases he with he | he
        · exact hp (u,v) (by simpa using he)
        · exact Ne.symm (hp (v,u) (by simpa using he))
      let p : V → Bool := fun v => decide (0 < s v)
      let P := L.filter p
      let Z := L.filter (fun v => !p v)
      have hperm : (P++Z).Perm L := List.filter_append_perm p L
      have hnd := List.nodup_append.mp (hperm.symm.nodup hL)
      have hPr : ∀ v ∈ P, 0 < s v ∧ s v ≤ (2*b)*b := by
        intro v hv; have hh := (List.mem_filter.mp hv).2
        exact ⟨by simpa [p] using hh,hC v⟩
      have hZr : ∀ v ∈ Z, s v = 0 := by
        intro v hv; have hh := (List.mem_filter.mp hv).2
        simpa [p] using hh
      have hcov : ∀ v, v ∈ P ∨ v ∈ Z := by
        intro v; exact List.mem_append.mp ((hperm.mem_iff).mpr (hcover v))
      have hZk : Z.length ≤ k := by
        apply hAlpha Z hnd.2.1
        intro u hu v hv hadj
        exact hp' u v hadj ((hZr u hu).trans (hZr v hv).symm)
      have hext := cone_extension (Adj E) s P Z ((2*b)*b) k hk hcov hnd.1 hnd.2.1 hZk hPr hZr hp'
      have hext' := spoke_goal_mono k (ConeProper (Adj E)) (fun A s => G (extend A s)) (P++Z) 0 s hext (fun A s h => cone_proper_literal E L A s h)
      have hg := spoke_game k G (P++Z) 0 s hext'
      exact game_perm k G _ _ _ (hperm.symm.map spoke) hg
  have hw := lift_base_game k G E L (fun _ => 0) hbase
  have heq : extend (V := V) 0 (fun _ => 0) = fun _ => 0 := by funext v; cases v <;> rfl
  rw [heq] at hw
  exact hw

end ConeZeroCritic

#print axioms ConeZeroCritic.game_perm
#print axioms ConeZeroCritic.spoke_game
#print axioms ConeZeroCritic.lift_base_game
#print axioms ConeZeroCritic.cone_proper_literal
#print axioms ConeZeroCritic.cone_upper

namespace ConeZeroCritic

universe u
variable {V : Type u} [DecidableEq V]

def Inside (S : V → Bool) (e : Edge V) : Bool := S e.1 && S e.2

def Agree (S : V → Bool) (s r : V → Nat) : Prop := ∀ v, S v = true → s v = r v

theorem agree_bump (S : V → Bool) (s r : V → Nat) (v : V) (t : Nat)
    (h : Agree S s r) : Agree S (bump s v t) (bump r v t) := by
  intro w hw; by_cases he : w=v
  · subst w; simp [bump,h v hw]
  · simp [bump,he,h w hw]

theorem agree_bump_outside (S : V → Bool) (s r : V → Nat) (v : V) (t : Nat)
    (h : Agree S s r) (hv : S v = false) : Agree S (bump s v t) r := by
  intro w hw; have hne : w ≠ v := by intro he; subst w; simp [hv] at hw
  simpa [bump,hne] using h w hw

/-- Induced-subgraph monotonicity for the actual adaptive game, including
    arbitrary interleaving of deleted and retained edges. The adversary
    sends each deleted edge to an endpoint outside S. -/
theorem induced_projection (k : Nat) (whole rem : List (Edge V)) (S : V → Bool) (s r : V → Nat)
    (hwin : CanWin k (Proper whole) rem s) (ha : Agree S s r) :
    CanWin k (Proper (whole.filter (Inside S))) (rem.filter (Inside S)) r := by
  induction hwin generalizing r with
  | done hp =>
    apply CanWin.done
    intro e he
    rcases List.mem_filter.mp he with ⟨he,hI⟩
    have he' : S e.1 = true ∧ S e.2 = true := by simpa [Inside] using hI
    rw [← ha e.1 he'.1, ← ha e.2 he'.2]; exact hp e he
  | @step l rest u v s t he ht htk h1 h2 ih1 ih2 =>
    have hp := he.filter (Inside S)
    by_cases hu : S u = true
    · by_cases hv : S v = true
      · have hp' : (l.filter (Inside S)).Perm ((u,v)::rest.filter (Inside S)) := by simpa [Inside,hu,hv] using hp
        exact CanWin.step hp' ht htk (ih1 (bump r u t) (agree_bump S s r u t ha)) (ih2 (bump r v t) (agree_bump S s r v t ha))
      · have hv' : S v = false := by cases h : S v <;> simp_all
        have hp' : (l.filter (Inside S)).Perm (rest.filter (Inside S)) := by simpa [Inside,hv'] using hp
        exact game_perm k _ _ _ _ hp' (ih2 r (agree_bump_outside S s r v t ha hv'))
    · have hu' : S u = false := by cases h : S u <;> simp_all
      have hp' : (l.filter (Inside S)).Perm (rest.filter (Inside S)) := by simpa [Inside,hu'] using hp
      exact game_perm k _ _ _ _ hp' (ih1 r (agree_bump_outside S s r u t ha hu'))

/-- Equal sums on an already processed edge are fatal against the full
    adaptive game whenever no remaining edge has both endpoints in {x,y}. -/
theorem fatal_equal (k : Nat) (whole rem : List (Edge V)) (s : V → Nat)
    (hwin : CanWin k (Proper whole) rem s) (x y : V) (hxy : (x,y) ∈ whole)
    (heq : s x = s y)
    (hremain : ∀ e ∈ rem, ¬ ((e.1=x ∨ e.1=y) ∧ (e.2=x ∨ e.2=y))) : False := by
  induction hwin with
  | done hp => exact hp (x,y) hxy heq
  | @step l rest u v s t hp ht htk h1 h2 ih1 ih2 =>
    have hmem : (u,v) ∈ l := hp.mem_iff.mpr List.mem_cons_self
    have hb := hremain (u,v) hmem
    have hr : ∀ e ∈ rest, ¬ ((e.1=x ∨ e.1=y) ∧ (e.2=x ∨ e.2=y)) := by
      intro e he; exact hremain e (hp.mem_iff.mpr (List.mem_cons_of_mem _ he))
    by_cases hu : u=x ∨ u=y
    · have hvx : x ≠ v := by intro h; exact hb ⟨hu,Or.inl h.symm⟩
      have hvy : y ≠ v := by intro h; exact hb ⟨hu,Or.inr h.symm⟩
      exact ih2 (by simpa [bump,hvx,hvy] using heq) hr
    · have hux : x ≠ u := fun h => hu (Or.inl h.symm)
      have huy : y ≠ u := fun h => hu (Or.inr h.symm)
      exact ih1 (by simpa [bump,hux,huy] using heq) hr

theorem tag_capacity (ts : List Nat) (k : Nat) (hn : ts.Nodup)
    (hb : ∀ t ∈ ts, 0 < t ∧ t ≤ k) : ts.length ≤ k := by
  have hsub : ts ⊆ List.range' 1 k := by
    intro t ht; have hh := hb t ht
    apply List.mem_range'.mpr
    exact ⟨t-1,by omega,by simp; omega⟩
  have := hn.length_le_of_subset hsub
  simpa using this

/-- Pigeonhole lower bound for a star, with no restriction on edge order.
    Follow the outward branch for every fresh tag; a repeated tag would
    have an alternative inward branch with permanent equal sums. -/
theorem star_capacity (k : Nat) (L : List V) (rem : List (Edge (Option V))) (s : Option V → Nat)
    (hwin : CanWin k (Proper (L.map spoke)) rem s) (R D : List V)
    (hperm : rem.Perm (R.map spoke)) (hRn : R.Nodup)
    (hRsub : ∀ v ∈ R, v ∈ L) (hDsub : ∀ v ∈ D, v ∈ L)
    (hDR : ∀ v ∈ R, v ∉ D) (hA : s none = 0)
    (hRzero : ∀ v ∈ R, s (some v) = 0)
    (hDtag : ∀ v ∈ D, 0 < s (some v) ∧ s (some v) ≤ k)
    (hDnd : (D.map (fun v => s (some v))).Nodup) : D.length+R.length ≤ k := by
  induction hwin generalizing R D with
  | @done s hp =>
    have hrlen := hperm.length_eq; simp at hrlen
    have hh := tag_capacity (D.map (fun v => s (some v))) k hDnd (by
      intro t ht; rcases List.mem_map.mp ht with ⟨v,hv,rfl⟩; exact hDtag v hv)
    simp at hh; omega
  | @step l rest u v s t he ht htk h1 h2 ih1 ih2 =>
    have hmem : (u,v) ∈ R.map spoke := hperm.mem_iff.mp (he.mem_iff.mpr List.mem_cons_self)
    rcases List.mem_map.mp hmem with ⟨w,hw,heq⟩
    have hu : u = some w := by simpa [spoke] using (congrArg Prod.fst heq).symm
    have hv : v = none := by simpa [spoke] using (congrArg Prod.snd heq).symm
    subst u; subst v
    let R' := R.erase w
    have hp' : rest.Perm (R'.map spoke) := by
      have hh := (List.perm_cons_erase hw).map spoke
      exact (he.symm.trans (hperm.trans hh)).cons_inv
    have hR'n : R'.Nodup := hRn.erase w
    have hR'mem : ∀ z ∈ R', z ≠ w ∧ z ∈ R := by
      intro z hz; exact hRn.mem_erase_iff.mp hz
    have hwD := hDR w hw
    have hw0 := hRzero w hw
    have htnew : t ∉ D.map (fun v => s (some v)) := by
      intro hm
      rcases List.mem_map.mp hm with ⟨d,hd,hdt⟩
      have hdR : d ∉ R := by intro hdr; exact hDR d hdr hd
      have hEd : (some d,none) ∈ L.map spoke := List.mem_map.mpr ⟨d,hDsub d hd,rfl⟩
      have hfatal : bump s none t (some d) = bump s none t none := by simp [bump,hA,hdt]
      apply fatal_equal k (L.map spoke) rest (bump s none t) h2 (some d) none hEd hfatal
      intro e hem hh
      rcases List.mem_map.mp (hp'.mem_iff.mp hem) with ⟨z,hz,rfl⟩
      have hzR := (hR'mem z hz).2
      have hzd : z ≠ d := by intro h; subst z; exact hdR hzR
      simp [spoke,hzd] at hh
    have hD'map : (w::D).map (fun z => bump s (some w) t (some z)) = t::D.map (fun z => s (some z)) := by
      simp only [List.map_cons,bump_same,hw0,Nat.zero_add,List.cons.injEq,true_and]
      apply List.map_congr_left
      intro z hz; have hne : z ≠ w := by intro h; subst z; exact hwD hz
      simp [bump,hne]
    have hD'n : ((w::D).map (fun z => bump s (some w) t (some z))).Nodup := by
      rw [hD'map]; exact List.nodup_cons.mpr ⟨htnew,hDnd⟩
    have hsum : (w::D).length + R'.length ≤ k := by
      refine ih1 R' (w::D) hp' hR'n ?_ ?_ ?_ ?_ ?_ ?_ hD'n
      · intro z hz; exact hRsub z (hR'mem z hz).2
      · intro z hz; rcases List.mem_cons.mp hz with he | hz
        · subst z; exact hRsub w hw
        · exact hDsub z hz
      · intro z hz hm; rcases List.mem_cons.mp hm with h | h
        · exact (hR'mem z hz).1 h
        · exact hDR z (hR'mem z hz).2 h
      · simp [bump,hA]
      · intro z hz; have hz' := hR'mem z hz; simp [bump,hz'.1,hRzero z hz'.2]
      · intro z hz; rcases List.mem_cons.mp hz with rfl | hz
        · simpa [bump,hw0] using And.intro ht htk
        · have hne : z ≠ w := by intro h; subst z; exact hwD hz
          simpa [bump,hne] using hDtag z hz
    have hlen := (List.perm_cons_erase hw).length_eq
    change R.length = (w::R').length at hlen
    simp only [List.length_cons] at hsum hlen
    omega

theorem star_lower (k : Nat) (L : List V) (hL : L.Nodup)
    (h : CanWin k (Proper (L.map spoke)) (L.map spoke) (fun _ => 0)) : L.length ≤ k := by
  have hh := star_capacity k L (L.map spoke) (fun _ => 0) h L [] (List.Perm.refl _) hL (by simp) (by simp) (by simp) rfl (by simp) (by simp) (by simp)
  simpa using hh

/-- Exact alpha lower bound for the cone, even if base edges and apex
    spokes are arbitrarily interleaved by labeler. -/
theorem cone_lower (E : List (Edge V)) (L : List V) (k : Nat)
    (hL : L.Nodup) (hcover : ∀ v, v ∈ L)
    (h : CanWin k (Proper (E.map liftEdge ++ L.map spoke)) (E.map liftEdge ++ L.map spoke) (fun _ => 0)) :
    AlphaLe E k := by
  intro I hI hi
  let S : Option V → Bool := fun x => match x with | none => true | some v => decide (v ∈ I)
  have hproj := induced_projection k _ _ S (fun _ => 0) (fun _ => 0) h (by intro v hv; rfl)
  have hbase : (E.map liftEdge).filter (Inside S) = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro e he
    rcases List.mem_filter.mp he with ⟨hm,hIn⟩
    rcases List.mem_map.mp hm with ⟨⟨u,v⟩,huv,rfl⟩
    have hp : u ∈ I ∧ v ∈ I := by simpa [Inside,S,liftEdge] using hIn
    exact hi u hp.1 v hp.2 (Or.inl huv)
  let J := L.filter (fun v => decide (v ∈ I))
  have hspokes : (L.map spoke).filter (Inside S) = J.map spoke := by
    unfold J
    rw [List.filter_map]
    apply congrArg (fun l : List V => l.map spoke)
    apply List.filter_congr
    intro v hv; simp [Inside,S,spoke]
  rw [List.filter_append,hbase,hspokes,List.nil_append] at hproj
  have hJ : J.Nodup := List.filter_sublist.nodup hL
  have hJk := star_lower k J hJ hproj
  have hsub : I ⊆ J := by
    intro v hv; exact List.mem_filter.mpr ⟨hcover v,by simp [hv]⟩
  exact Nat.le_trans (hI.length_le_of_subset hsub) hJk

end ConeZeroCritic

#print axioms ConeZeroCritic.induced_projection
#print axioms ConeZeroCritic.fatal_equal
#print axioms ConeZeroCritic.star_capacity
#print axioms ConeZeroCritic.star_lower
#print axioms ConeZeroCritic.cone_lower

namespace ConeZeroCritic

universe u
variable {V : Type u} [DecidableEq V]

abbrev Pad (V : Type u) := Sum V (Fin 20)
def padEdge (e : Edge V) : Edge (Pad V) := (Sum.inl e.1, Sum.inl e.2)
def padEdges (E : List (Edge V)) := E.map padEdge
def padVertices (L : List V) : List (Pad V) := L.map Sum.inl ++ (List.finRange 20).map Sum.inr

def lefts : List (Pad V) → List V
  | [] => []
  | Sum.inl v::xs => v::lefts xs
  | Sum.inr _::xs => lefts xs

def rights : List (Pad V) → List (Fin 20)
  | [] => []
  | Sum.inl _::xs => rights xs
  | Sum.inr v::xs => v::rights xs

theorem mem_lefts (I : List (Pad V)) (v : V) : v ∈ lefts I ↔ Sum.inl v ∈ I := by
  induction I with
  | nil => simp [lefts]
  | cons x xs ih => cases x <;> simp [lefts,ih]

theorem mem_rights (I : List (Pad V)) (v : Fin 20) : v ∈ rights I ↔ Sum.inr v ∈ I := by
  induction I with
  | nil => simp [rights]
  | cons x xs ih => cases x <;> simp [rights,ih]

theorem lefts_nodup (I : List (Pad V)) (h : I.Nodup) : (lefts I).Nodup := by
  induction I with
  | nil => simp [lefts]
  | cons x xs ih =>
    rcases List.nodup_cons.mp h with ⟨hx,hn⟩
    cases x with
    | inl v => exact List.nodup_cons.mpr ⟨fun h => hx ((mem_lefts xs v).mp h), ih hn⟩
    | inr v => exact ih hn

theorem rights_nodup (I : List (Pad V)) (h : I.Nodup) : (rights I).Nodup := by
  induction I with
  | nil => simp [rights]
  | cons x xs ih =>
    rcases List.nodup_cons.mp h with ⟨hx,hn⟩
    cases x with
    | inl v => exact ih hn
    | inr v => exact List.nodup_cons.mpr ⟨fun h => hx ((mem_rights xs v).mp h), ih hn⟩

theorem split_length (I : List (Pad V)) : (lefts I).length + (rights I).length = I.length := by
  induction I with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [lefts,rights] <;> omega

theorem pad_vertices_nodup (L : List V) (h : L.Nodup) : (padVertices L).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨?_,?_,?_⟩
  · apply List.pairwise_map.mpr; exact h.imp (fun hn he => hn (Sum.inl.inj he))
  · apply List.pairwise_map.mpr; exact (List.nodup_finRange 20).imp (fun hn he => hn (Sum.inr.inj he))
  · intro a ha b hb
    rcases List.mem_map.mp ha with ⟨u,hu,rfl⟩
    rcases List.mem_map.mp hb with ⟨v,hv,rfl⟩
    simp

theorem pad_vertices_cover (L : List V) (h : ∀ v, v ∈ L) : ∀ w, w ∈ padVertices L := by
  intro w; cases w with
  | inl v => exact List.mem_append.mpr (Or.inl (List.mem_map_of_mem (h v)))
  | inr v => exact List.mem_append.mpr (Or.inr (List.mem_map_of_mem (List.mem_finRange v)))

theorem pad_adj_left (E : List (Edge V)) (u v : V) : Adj (padEdges E) (Sum.inl u) (Sum.inl v) ↔ Adj E u v := by
  simp [Adj,padEdges,padEdge,List.mem_map]

theorem pad_adj_only_left (E : List (Edge V)) (u v : Pad V) (h : Adj (padEdges E) u v) : ∃ a b, u = Sum.inl a ∧ v = Sum.inl b := by
  rcases h with he | he
  · rcases List.mem_map.mp he with ⟨⟨a,b⟩,hab,heq⟩
    exact ⟨a,b,(congrArg Prod.fst heq).symm,(congrArg Prod.snd heq).symm⟩
  · rcases List.mem_map.mp he with ⟨⟨a,b⟩,hab,heq⟩
    exact ⟨b,a,(congrArg Prod.snd heq).symm,(congrArg Prod.fst heq).symm⟩

theorem pad_degree_left (E : List (Edge V)) (v : V) : degree (padEdges E) (Sum.inl v) = degree E v := by
  induction E with
  | nil => rfl
  | cons e es ih =>
    simp only [padEdges] at ih
    simp [padEdges,degree_cons,padEdge,incident,ih]

theorem pad_degree_right (E : List (Edge V)) (v : Fin 20) : degree (padEdges E) (Sum.inr v) = 0 := by
  induction E with
  | nil => rfl
  | cons e es ih =>
    simp only [padEdges] at ih
    simp [padEdges,degree_cons,padEdge,incident,ih]

/-- The padding shifts the exact independence threshold by twenty. -/
theorem alpha_padding (E : List (Edge V)) (s : Nat) : AlphaLe (padEdges E) (s+20) ↔ AlphaLe E s := by
  constructor
  · intro hp I hI hi
    have h := hp (padVertices I) (pad_vertices_nodup I hI) (by
      intro u hu v hv hadj
      rcases pad_adj_only_left E u v hadj with ⟨a,b,rfl,rfl⟩
      have hua : a ∈ I := by simpa [padVertices,List.mem_map] using hu
      have hvb : b ∈ I := by simpa [padVertices,List.mem_map] using hv
      exact hi a hua b hvb ((pad_adj_left E a b).mp hadj))
    simp [padVertices] at h; omega
  · intro h I hI hi
    have hleft := h (lefts I) (lefts_nodup I hI) (by
      intro u hu v hv hadj
      exact hi (Sum.inl u) ((mem_lefts I u).mp hu) (Sum.inl v) ((mem_lefts I v).mp hv) ((pad_adj_left E u v).mpr hadj))
    have hright := (rights_nodup I hI).length_le_of_subset (show rights I ⊆ List.finRange 20 from fun v _ => List.mem_finRange v)
    simp at hright
    have hlen := split_length I
    omega

/-- Literal exact reduction from subcubic independence threshold to the
    winning-label threshold of the padded cone.  This is the mathematical
    identity used in the original NP-hardness proof.  The complexity-class
    and 3-SAT gadget argument is not formalized here. -/
theorem subcubic_reduction (E : List (Edge V)) (L : List V) (s : Nat)
    (hL : L.Nodup) (hcover : ∀ v, v ∈ L)
    (hsimple : ∀ e ∈ E, e.1 ≠ e.2) (hdeg : ∀ v, degree E v ≤ 3) :
    CanWin (s+20)
      (Proper ((padEdges E).map liftEdge ++ (padVertices L).map spoke))
      ((padEdges E).map liftEdge ++ (padVertices L).map spoke) (fun _ => 0) ↔ AlphaLe E s := by
  constructor
  · intro h
    exact (alpha_padding E s).mp (cone_lower (padEdges E) (padVertices L) (s+20)
      (pad_vertices_nodup L hL) (pad_vertices_cover L hcover) h)
  · intro h
    apply cone_upper (padEdges E) (padVertices L) 3 (s+20)
      (pad_vertices_nodup L hL) (pad_vertices_cover L hcover) ?_ ?_ (by omega) ((alpha_padding E s).mpr h)
    · intro e he
      rcases List.mem_map.mp he with ⟨⟨u,v⟩,hm,rfl⟩
      intro hh; exact hsimple (u,v) hm (Sum.inl.inj hh)
    · intro v; cases v with
      | inl u => rw [pad_degree_left]; exact hdeg u
      | inr u => simp [pad_degree_right]

end ConeZeroCritic

#print axioms ConeZeroCritic.alpha_padding
#print axioms ConeZeroCritic.subcubic_reduction
