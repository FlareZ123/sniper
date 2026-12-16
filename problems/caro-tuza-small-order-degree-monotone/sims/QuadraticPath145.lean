import Std
set_option warningAsError true

namespace QuadraticPath145

variable {V : Type} [DecidableEq V]

-- A proper rank coloring with edges oriented weakly upward in degree.
structure RankedGraph (V : Type) where
  rank : V → Nat
  degree : V → Nat
  adj : V → V → Bool
  symmetric : ∀ u v, adj u v = adj v u
  different : ∀ u v, adj u v = true → rank u ≠ rank v
  ordered : ∀ u v, rank u < rank v → adj u v = true → degree u ≤ degree v

variable (G : RankedGraph V)

-- An ordered list of pairwise adjacent, weakly increasing-degree vertices.
def Increasing : List V → Prop
  | [] => True
  | [_] => True
  | u :: v :: vs => G.adj u v = true ∧ G.degree u ≤ G.degree v ∧ Increasing (v :: vs)
def Path (xs : List V) : Prop := xs.Nodup ∧ Increasing G xs

-- At most delta missing neighbors in the given candidate list.
def Loss (v : V) (xs : List V) : Nat := (xs.filter fun w => !G.adj v w).length

theorem exists_neighbor_outside (v : V) (xs used : List V) (hnd : xs.Nodup)
    (delta : Nat) (hloss : Loss G v xs ≤ delta)
    (hsize : delta + used.length < xs.length) :
    ∃ w, w ∈ xs ∧ w ∉ used ∧ G.adj v w = true := by
  classical
  apply Classical.byContradiction
  intro h
  have sub : xs ⊆ used ++ xs.filter (fun w => !G.adj v w) := by
    intro w hw
    by_cases hu : w ∈ used
    · exact List.mem_append_left _ hu
    · have hnot : G.adj v w ≠ true := fun he => h ⟨w, hw, hu, he⟩
      have hn : (!G.adj v w) = true := by cases he : G.adj v w <;> simp_all
      exact List.mem_append_right _ (List.mem_filter.mpr ⟨hw, hn⟩)
  have hh := hnd.length_le_of_subset sub
  simp only [List.length_append] at hh
  unfold Loss at hloss
  omega


structure Layer (G : RankedGraph V) where
  index : Nat
  vertices : List V
  nodup : vertices.Nodup
  correct : ∀ v ∈ vertices, G.rank v = index

def GoodStep (delta : Nat) (A B : Layer G) : Prop :=
  (∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta) ∧
  (∀ u ∈ A.vertices, ∀ v ∈ B.vertices, G.adj u v = true → G.degree u ≤ G.degree v)

def Steps (delta : Nat) : List (Layer G) → Prop
  | [] => True
  | [_] => True
  | A :: B :: tail => GoodStep G delta A B ∧ Steps delta (B :: tail)

def vCount (i : Nat) (vs : List V) : Nat := (vs.filter fun v => G.rank v == i).length

def lCount (i : Nat) (ls : List (Layer G)) : Nat := (ls.filter fun l => l.index == i).length

-- The rank-local pigeonhole principle; vertices already used in other ranks
-- do not consume the target layer's availability.
theorem exists_neighbor_layer (v : V) (B : Layer G) (used : List V)
    (delta : Nat) (hloss : Loss G v B.vertices ≤ delta)
    (hsize : delta + vCount G B.index used < B.vertices.length) :
    ∃ w, w ∈ B.vertices ∧ w ∉ used ∧ G.adj v w = true := by
  obtain ⟨w, hw, hnot, he⟩ := exists_neighbor_outside G v B.vertices
    (used.filter fun u => G.rank u == B.index) B.nodup delta hloss hsize
  refine ⟨w, hw, ?_, he⟩
  intro hu
  apply hnot
  exact List.mem_filter.mpr ⟨hu, by simp [B.correct w hw]⟩

-- Given a compatible schedule, choose fresh vertices greedily.
-- The budget counts future and already-used occurrences of each rank exactly.
theorem greedyAux (delta : Nat) (tail : List (Layer G))
    (A : Layer G) (v : V) (used : List V)
    (hv : v ∈ A.vertices) (hvused : v ∈ used) (hnd : used.Nodup)
    (hsteps : Steps G delta (A :: tail))
    (hbudget : ∀ B ∈ tail, delta + vCount G B.index used + lCount G B.index tail ≤ B.vertices.length) :
    ∃ ext : List V, ext.length = tail.length ∧ Increasing G (v :: ext) ∧ (ext ++ used).Nodup := by
  induction tail generalizing A v used with
  | nil => exact ⟨[], rfl, trivial, hnd⟩
  | cons B tail ih =>
    have hb := hbudget B (by simp)
    have hb' : delta + vCount G B.index used < B.vertices.length := by
      simp only [lCount, List.filter_cons, beq_self_eq_true, ite_true, List.length_cons] at hb
      omega
    obtain ⟨w, hw, hwused, hEdge⟩ := exists_neighbor_layer G v B used delta (hsteps.1.1 v hv) hb'
    have hBudget' : ∀ C ∈ tail, delta + vCount G C.index (w :: used) + lCount G C.index tail ≤ C.vertices.length := by
      intro C hc
      have h := hbudget C (by simp [hc])
      have hr := B.correct w hw
      simp only [vCount, lCount, List.filter_cons, hr] at h ⊢
      split at h <;> split <;> simp_all <;> omega
    obtain ⟨ext, hext, hinc, hnodup⟩ := ih B w (w :: used) hw (by simp) (List.nodup_cons.mpr ⟨hwused,hnd⟩) hsteps.2 hBudget'
    refine ⟨w :: ext, by simp [hext], ?_, ?_⟩
    · exact ⟨hEdge, hsteps.1.2 v hv w hw hEdge, hinc⟩
    · exact List.Perm.nodup List.perm_middle hnodup

-- Complete schedule theorem, with a total per-rank capacity bound.
theorem schedule_path (delta : Nat) (layers : List (Layer G))
    (hsteps : Steps G delta layers)
    (hbudget : ∀ A ∈ layers, delta + lCount G A.index layers ≤ A.vertices.length) :
    ∃ path : List V, path.length = layers.length ∧ Path G path := by
  cases layers with
  | nil => exact ⟨[], rfl, List.nodup_nil, trivial⟩
  | cons A tail =>
    have hA := hbudget A (by simp)
    have hp : A.vertices ≠ [] := by
      intro he
      simp only [lCount, List.filter_cons, beq_self_eq_true, ite_true, List.length_cons, he, List.length_nil] at hA
      omega
    obtain ⟨v,hv⟩ : ∃ v, v ∈ A.vertices := by
      cases h : A.vertices with
      | nil => exact False.elim (hp h)
      | cons v vs => exact ⟨v, by simp⟩
    have hbudget' : ∀ B ∈ tail, delta + vCount G B.index [v] + lCount G B.index tail ≤ B.vertices.length := by
      intro B hb
      have h := hbudget B (by simp [hb])
      have hr := A.correct v hv
      simp only [vCount, lCount, List.filter_cons, List.filter_nil, hr] at h ⊢
      split at h <;> split <;> simp_all <;> omega
    obtain ⟨ext, hext, hinc, hnd⟩ := greedyAux G delta tail A v [v] hv (by simp) (by simp) hsteps hbudget'
    refine ⟨v :: ext, by simp [hext], ?_, hinc⟩
    exact List.Perm.nodup (List.perm_append_singleton v ext) hnd


-- Restriction to a quantile subset preserves its rank, simplicity and loss bounds.
def Layer.restrict (A : Layer G) (p : V → Bool) : Layer G where
  index := A.index
  vertices := A.vertices.filter p
  nodup := List.filter_sublist.nodup A.nodup
  correct v hv := A.correct v (List.mem_filter.mp hv).1

omit [DecidableEq V] in
theorem loss_subset (v : V) (xs ys : List V) (hnd : xs.Nodup) (hs : xs ⊆ ys) :
    Loss G v xs ≤ Loss G v ys := by
  unfold Loss
  exact (List.filter_sublist.nodup hnd).length_le_of_subset (List.filter_subset _ hs)

def Above (A : Layer G) (d : Nat) : Layer G := A.restrict G fun v => decide (d ≤ G.degree v)
def Below (A : Layer G) (d : Nat) : Layer G := A.restrict G fun v => decide (G.degree v ≤ d)

omit [DecidableEq V] in
theorem above_mem (A : Layer G) (d : Nat) (v : V) :
    v ∈ (Above G A d).vertices ↔ v ∈ A.vertices ∧ d ≤ G.degree v := by
  simp [Above, Layer.restrict]

omit [DecidableEq V] in
theorem below_mem (A : Layer G) (d : Nat) (v : V) :
    v ∈ (Below G A d).vertices ↔ v ∈ A.vertices ∧ G.degree v ≤ d := by
  simp [Below, Layer.restrict]

-- Between increasing ranks all existing edges are degree-increasing.
-- A large upper or lower quantile rules out every inversion, not just
-- inversions between its representatives.
theorem left_upper (delta : Nat) (A B : Layer G) (e : Nat)
    (hr : A.index < B.index)
    (hd : ∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta)
    (hbig : delta < (Below G B e).vertices.length) :
    ∀ u ∈ A.vertices, G.degree u ≤ e := by
  intro u hu
  have sub : (Below G B e).vertices ⊆ B.vertices := fun v hv => ((below_mem G B e v).mp hv).1
  have hl := Nat.le_trans (loss_subset G u _ _ (Below G B e).nodup sub) (hd u hu)
  obtain ⟨v,hv,_,he⟩ := exists_neighbor_outside G u (Below G B e).vertices [] (Below G B e).nodup delta hl (by simpa using hbig)
  obtain ⟨hvB,hde⟩ := (below_mem G B e v).mp hv
  have hRank : G.rank u < G.rank v := by simpa [A.correct u hu, B.correct v hvB] using hr
  exact Nat.le_trans (G.ordered u v hRank he) hde

theorem right_lower (delta : Nat) (A B : Layer G) (d : Nat)
    (hr : A.index < B.index)
    (hd : ∀ v ∈ B.vertices, Loss G v A.vertices ≤ delta)
    (hbig : delta < (Above G A d).vertices.length) :
    ∀ v ∈ B.vertices, d ≤ G.degree v := by
  intro v hv
  have sub : (Above G A d).vertices ⊆ A.vertices := fun u hu => ((above_mem G A d u).mp hu).1
  have hl := Nat.le_trans (loss_subset G v _ _ (Above G A d).nodup sub) (hd v hv)
  obtain ⟨u,hu,_,he⟩ := exists_neighbor_outside G v (Above G A d).vertices [] (Above G A d).nodup delta hl (by simpa using hbig)
  obtain ⟨huA,hdd⟩ := (above_mem G A d u).mp hu
  have hRank : G.rank u < G.rank v := by simpa [A.correct u huA, B.correct v hv] using hr
  exact Nat.le_trans hdd (G.ordered u v hRank (G.symmetric v u ▸ he))

theorem quantile_order (delta : Nat) (A B : Layer G) (d e : Nat)
    (hr : A.index < B.index)
    (hd : ∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta)
    (hhigh : delta < (Above G A d).vertices.length)
    (hlow : delta < (Below G B e).vertices.length) : d ≤ e := by
  have hb : (Above G A d).vertices ≠ [] := by
    intro h
    rw [h] at hhigh
    simp at hhigh
  obtain ⟨u,hu⟩ : ∃ u, u ∈ (Above G A d).vertices := by
    cases h : (Above G A d).vertices with
    | nil => exact False.elim (hb h)
    | cons u us => exact ⟨u, by simp⟩
  obtain ⟨huA,hdu⟩ := (above_mem G A d u).mp hu
  exact Nat.le_trans hdu (left_upper G delta A B e hr hd hlow u huA)

-- If the quantiles coincide, the relevant subsets have exactly one degree.
theorem coincident_quantiles (delta : Nat) (A B : Layer G) (d : Nat)
    (hr : A.index < B.index)
    (hdAB : ∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta)
    (hdBA : ∀ v ∈ B.vertices, Loss G v A.vertices ≤ delta)
    (hhigh : delta < (Above G A d).vertices.length)
    (hlow : delta < (Below G B d).vertices.length) :
    (∀ u ∈ (Above G A d).vertices, G.degree u = d) ∧
    (∀ v ∈ (Below G B d).vertices, G.degree v = d) := by
  constructor
  · intro u hu
    obtain ⟨huA,hdu⟩ := (above_mem G A d u).mp hu
    exact Nat.le_antisymm (left_upper G delta A B d hr hdAB hlow u huA) hdu
  · intro v hv
    obtain ⟨hvB,hdv⟩ := (below_mem G B d v).mp hv
    exact Nat.le_antisymm hdv (right_lower G delta A B d hr hdBA hhigh v hvB)


-- Relational schedule lemmas. Every element of a prefix may be linked
-- forward to every element of the suffix, so concatenation needs no
-- separate endpoint bookkeeping.
omit [DecidableEq V] in
theorem steps_append (delta : Nat) (xs ys : List (Layer G))
    (hx : Steps G delta xs) (hy : Steps G delta ys)
    (hcross : ∀ A ∈ xs, ∀ B ∈ ys, GoodStep G delta A B) :
    Steps G delta (xs ++ ys) := by
  induction xs with
  | nil => exact hy
  | cons A xs ih =>
    cases xs with
    | nil =>
      cases ys with
      | nil => trivial
      | cons B ys => exact ⟨hcross A (by simp) B (by simp), hy⟩
    | cons B xs =>
      exact ⟨hx.1, ih hx.2 (fun C hc D hd => hcross C (by simp [hc]) D hd)⟩

omit [DecidableEq V] in
theorem steps_of_pairwise (delta : Nat) (ls : List (Layer G))
    (h : ls.Pairwise (GoodStep G delta)) : Steps G delta ls := by
  induction ls with
  | nil => trivial
  | cons A ls ih =>
    cases ls with
    | nil => trivial
    | cons B ls =>
      rw [List.pairwise_cons] at h
      exact ⟨h.1 B (by simp), ih h.2⟩

omit [DecidableEq V] in
theorem ordered_step (delta : Nat) (A B : Layer G)
    (hr : A.index < B.index)
    (hd : ∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta) : GoodStep G delta A B := by
  refine ⟨hd, ?_⟩
  intro u hu v hv he
  exact G.ordered u v (by simpa [A.correct u hu, B.correct v hv] using hr) he

def Alternating : Nat → Layer G → Layer G → List (Layer G)
  | 0, _, _ => []
  | n+1, A, B => A :: Alternating n B A

omit [DecidableEq V] in
theorem alternating_length (n : Nat) (A B : Layer G) : (Alternating G n A B).length = n := by
  induction n generalizing A B with
  | zero => rfl
  | succ n ih => simp [Alternating, ih]

omit [DecidableEq V] in
theorem alternating_mem (n : Nat) (A B C : Layer G) (hc : C ∈ Alternating G n A B) : C = A ∨ C = B := by
  induction n generalizing A B with
  | zero => simp [Alternating] at hc
  | succ n ih =>
    simp only [Alternating, List.mem_cons] at hc
    rcases hc with h | h
    · exact Or.inl h
    · exact (ih B A h).symm

omit [DecidableEq V] in
theorem alternating_steps (delta n : Nat) (A B : Layer G)
    (hAB : GoodStep G delta A B) (hBA : GoodStep G delta B A) :
    Steps G delta (Alternating G n A B) := by
  induction n generalizing A B with
  | zero => trivial
  | succ n ih =>
    cases n with
    | zero => trivial
    | succ n => exact ⟨hAB, ih B A hBA hAB⟩

omit [DecidableEq V] in
theorem lCount_append (i : Nat) (xs ys : List (Layer G)) :
    lCount G i (xs ++ ys) = lCount G i xs + lCount G i ys := by
  simp [lCount]

omit [DecidableEq V] in
theorem lCount_zero (i : Nat) (xs : List (Layer G))
    (h : ∀ A ∈ xs, A.index ≠ i) : lCount G i xs = 0 := by
  induction xs with
  | nil => rfl
  | cons A xs ih =>
    have ha := h A (by simp)
    have hh := ih (fun B hb => h B (by simp [hb]))
    simp [lCount, ha] at hh ⊢
    exact hh

omit [DecidableEq V] in
theorem lCount_le_one_of_pairwise (i : Nat) (xs : List (Layer G))
    (h : xs.Pairwise (fun A B => A.index < B.index)) : lCount G i xs ≤ 1 := by
  induction xs with
  | nil => simp [lCount]
  | cons A xs ih =>
    rw [List.pairwise_cons] at h
    by_cases ha : A.index = i
    · have hzero := lCount_zero G i xs (fun B hb => by have hlt := h.1 B hb; omega)
      simp [lCount, ha] at hzero ⊢
      omega
    · have hle := ih h.2
      simpa [lCount, ha] using hle

omit [DecidableEq V] in
theorem lCount_alternating_bound (i n : Nat) (A B : Layer G) (hne : A.index ≠ B.index) :
    lCount G i (Alternating G n A B) ≤ (n+1)/2 := by
  induction n using Nat.strongRecOn generalizing A B with
  | ind n ih =>
    cases n with
    | zero => simp [lCount, Alternating]
    | succ n =>
      cases n with
      | zero =>
        simp only [Alternating, lCount, List.filter_cons, List.filter_nil]
        split <;> simp
      | succ n =>
        have hrec := ih n (by omega) A B hne
        simp only [Alternating, lCount, List.filter_cons]
        by_cases ha : A.index = i <;> by_cases hb : B.index = i
        · exact False.elim (hne (ha.trans hb.symm))
        · simp [ha,hb]; unfold lCount at hrec; omega
        · simp [ha,hb]; unfold lCount at hrec; omega
        · simp [ha,hb]; unfold lCount at hrec; omega


-- A layer in a schedule may be restricted from one of the original
-- mutually low-loss layers. This lets all the degree-order and density
-- hypotheses carry over to the alternating middle segment.
def Across (delta : Nat) (base : List (Layer G)) : Prop :=
  ∀ A ∈ base, ∀ B ∈ base, A.index ≠ B.index → ∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta

def Covered (base : List (Layer G)) (A : Layer G) : Prop :=
  ∃ A0 ∈ base, A.index = A0.index ∧ A.vertices ⊆ A0.vertices

omit [DecidableEq V] in
theorem covered_self (base : List (Layer G)) (A : Layer G) (h : A ∈ base) : Covered G base A :=
  ⟨A,h,rfl,fun _ hv => hv⟩

omit [DecidableEq V] in
theorem covered_restrict (base : List (Layer G)) (A : Layer G) (p : V → Bool) (h : A ∈ base) :
    Covered G base (A.restrict G p) :=
  ⟨A,h,rfl,fun _ hv => (List.mem_filter.mp hv).1⟩

omit [DecidableEq V] in
theorem covered_loss (delta : Nat) (base : List (Layer G)) (hd : Across G delta base)
    (A B : Layer G) (ha : Covered G base A) (hb : Covered G base B) (hne : A.index ≠ B.index) :
    ∀ u ∈ A.vertices, Loss G u B.vertices ≤ delta := by
  obtain ⟨A0,hA0,hrA,hsA⟩ := ha
  obtain ⟨B0,hB0,hrB,hsB⟩ := hb
  intro u hu
  have hne0 : A0.index ≠ B0.index := by simpa [hrA,hrB] using hne
  exact Nat.le_trans (loss_subset G u _ _ B.nodup hsB) (hd A0 hA0 B0 hB0 hne0 u (hsA hu))

-- Fully quantified omitted-rank bridge. The input is the ordered list of
-- good rank layers, split at two consecutive equal quantiles. Given q>=3
-- and quantile capacity delta+ceil(q/2), the conclusion is a simple
-- weakly increasing-degree path replacing these two layers by q vertices.
theorem collision_path (delta q : Nat) (pre post : List (Layer G)) (A B : Layer G) (d : Nat)
    (hq : 3 ≤ q)
    (hsorted : (pre ++ A :: B :: post).Pairwise (fun C D => C.index < D.index))
    (hd : Across G delta (pre ++ A :: B :: post))
    (houter : ∀ C ∈ pre ++ post, delta + 1 ≤ C.vertices.length)
    (hhigh : delta + (q+1)/2 ≤ (Above G A d).vertices.length)
    (hlow : delta + (q+1)/2 ≤ (Below G B d).vertices.length) :
    ∃ path : List V, path.length = pre.length + q + post.length ∧ Path G path := by
  let base := pre ++ A :: B :: post
  let X := Above G A d
  let Y := Below G B d
  let middle := Alternating G q X Y
  have hsort := List.pairwise_append.mp hsorted
  have hmidSort := List.pairwise_cons.mp hsort.2.1
  have hpostSort := List.pairwise_cons.mp hmidSort.2
  have hab : A.index < B.index := hmidSort.1 B (by simp)
  have hpreA : ∀ C ∈ pre, C.index < A.index := fun C hc => hsort.2.2 C hc A (by simp)
  have hpreB : ∀ C ∈ pre, C.index < B.index := fun C hc => hsort.2.2 C hc B (by simp)
  have hpostA : ∀ C ∈ post, A.index < C.index := fun C hc => hmidSort.1 C (by simp [hc])
  have hpostB : ∀ C ∈ post, B.index < C.index := fun C hc => hpostSort.1 C hc
  have hbaseA : A ∈ base := by simp [base]
  have hbaseB : B ∈ base := by simp [base]
  have hbasePre : ∀ C ∈ pre, C ∈ base := by intro C hc; simp [base,hc]
  have hbasePost : ∀ C ∈ post, C ∈ base := by intro C hc; simp [base,hc]
  have hX : Covered G base X := covered_restrict G base A _ hbaseA
  have hY : Covered G base Y := covered_restrict G base B _ hbaseB
  have hXindex : X.index = A.index := rfl
  have hYindex : Y.index = B.index := rfl
  have hco := coincident_quantiles G delta A B d hab
    (hd A hbaseA B hbaseB (by omega)) (hd B hbaseB A hbaseA (by omega))
    (by omega) (by omega)
  have hxy : GoodStep G delta X Y := ordered_step G delta X Y (by omega)
    (covered_loss G delta base hd X Y hX hY (by omega))
  have hyx : GoodStep G delta Y X := by
    refine ⟨covered_loss G delta base hd Y X hY hX (by omega), ?_⟩
    intro u hu v hv _
    have he := hco.2 u hu
    have he' := hco.1 v hv
    omega
  have hmiddle := alternating_steps G delta q X Y hxy hyx
  have hmiddleCover : ∀ C ∈ middle, Covered G base C := by
    intro C hc
    rcases alternating_mem G q X Y C hc with h | h <;> subst C <;> assumption
  have hpreMiddle : ∀ C ∈ pre, ∀ D ∈ middle, C.index < D.index := by
    intro C hc D hd'
    rcases alternating_mem G q X Y D hd' with h | h <;> subst D
    · simpa only [hXindex] using hpreA C hc
    · simpa only [hYindex] using hpreB C hc
  have hmiddlePost : ∀ C ∈ middle, ∀ D ∈ post, C.index < D.index := by
    intro C hc D hd'
    rcases alternating_mem G q X Y C hc with h | h <;> subst C
    · simpa only [hXindex] using hpostA D hd'
    · simpa only [hYindex] using hpostB D hd'
  have hprePost : ∀ C ∈ pre, ∀ D ∈ post, C.index < D.index := by
    intro C hc D hd'
    exact hsort.2.2 C hc D (by simp [hd'])
  have hforward : ∀ C D, Covered G base C → Covered G base D → C.index < D.index → GoodStep G delta C D := by
    intro C D hc hd' hlt
    exact ordered_step G delta C D hlt (covered_loss G delta base hd C D hc hd' (by omega))
  have hp := steps_of_pairwise G delta pre (hsort.1.imp_of_mem fun hc hd' hlt =>
    hforward _ _ (covered_self G base _ (hbasePre _ hc)) (covered_self G base _ (hbasePre _ hd')) hlt)
  have hs := steps_of_pairwise G delta post (hpostSort.2.imp_of_mem fun hc hd' hlt =>
    hforward _ _ (covered_self G base _ (hbasePost _ hc)) (covered_self G base _ (hbasePost _ hd')) hlt)
  have hpm := steps_append G delta pre middle hp hmiddle (fun C hc D hd' =>
    hforward C D (covered_self G base C (hbasePre C hc)) (hmiddleCover D hd') (hpreMiddle C hc D hd'))
  have hsteps := steps_append G delta (pre ++ middle) post hpm hs (by
    intro C hc D hd'
    rcases List.mem_append.mp hc with hc | hc
    · exact hforward C D (covered_self G base C (hbasePre C hc)) (covered_self G base D (hbasePost D hd')) (hprePost C hc D hd')
    · exact hforward C D (hmiddleCover C hc) (covered_self G base D (hbasePost D hd')) (hmiddlePost C hc D hd'))
  have hbudget : ∀ C ∈ (pre ++ middle) ++ post,
      delta + lCount G C.index ((pre ++ middle) ++ post) ≤ C.vertices.length := by
    intro C hc
    rw [lCount_append, lCount_append]
    rcases List.mem_append.mp hc with hc | hc
    · rcases List.mem_append.mp hc with hc | hc
      · have hb := houter C (List.mem_append_left _ hc)
        have h1 := lCount_le_one_of_pairwise G C.index pre hsort.1
        have h2 := lCount_zero G C.index middle (fun D hd' => by have hlt := hpreMiddle C hc D hd'; omega)
        have h3 := lCount_zero G C.index post (fun D hd' => by have hlt := hprePost C hc D hd'; omega)
        omega
      · have h1 := lCount_zero G C.index pre (fun D hd' => by have hlt := hpreMiddle D hd' C hc; omega)
        have h2 := lCount_alternating_bound G C.index q X Y (by omega)
        have h3 := lCount_zero G C.index post (fun D hd' => by have hlt := hmiddlePost C hc D hd'; omega)
        change lCount G C.index middle ≤ (q+1)/2 at h2
        rcases alternating_mem G q X Y C hc with h | h
        · subst C
          change delta + (q+1)/2 ≤ X.vertices.length at hhigh
          omega
        · subst C
          change delta + (q+1)/2 ≤ Y.vertices.length at hlow
          omega
    · have hb := houter C (List.mem_append_right _ hc)
      have h1 := lCount_zero G C.index pre (fun D hd' => by have hlt := hprePost D hd' C hc; omega)
      have h2 := lCount_zero G C.index middle (fun D hd' => by have hlt := hmiddlePost D hd' C hc; omega)
      have h3 := lCount_le_one_of_pairwise G C.index post hpostSort.2
      omega
  obtain ⟨path, hpLen, hpPath⟩ := schedule_path G delta ((pre ++ middle) ++ post) hsteps hbudget
  refine ⟨path, ?_, hpPath⟩
  rw [hpLen, List.length_append, List.length_append, show middle.length = q from alternating_length G q X Y]

#print axioms exists_neighbor_outside
#print axioms schedule_path
#print axioms quantile_order
#print axioms coincident_quantiles
#print axioms lCount_alternating_bound
#print axioms collision_path

end QuadraticPath145
