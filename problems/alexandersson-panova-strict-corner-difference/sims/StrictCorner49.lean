import Std

/-! Independent review of Alexandersson--Panova arXiv:1705.10353v2,
Conjecture 46. Source convention: ordinary directed arcs carry the ascent
weight; an absent strict corner adds only a strict inequality. -/
namespace StrictCorner49

abbrev Arc := Nat × Nat

def areaValid (a : List Nat) : Bool :=
  let n := a.length
  (List.range n).all fun i => a[i]! < n && a[i]! ≤ a[(i+1)%n]! + 1

def ordinary (a : List Nat) : List Arc :=
  (List.range a.length).flatMap fun i =>
    (List.range a[i]!).map fun j => (i,(i+j+1)%a.length)

def corner (a : List Nat) (u v : Nat) : Bool :=
  let n := a.length
  u < n && v < n && !(ordinary a).contains (u,v) &&
    (ordinary a).contains (u,(v+n-1)%n) &&
    (ordinary a).contains ((u+1)%n,v)

def words : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, B => (List.range B).flatMap fun c => (words n B).map (c :: ·)

theorem words_spec (n B : Nat) (f : List Nat) :
    f ∈ words n B ↔ f.length = n ∧ ∀ x ∈ f, x < B := by
  induction n generalizing f with
  | zero =>
    cases f <;> simp [words]
  | succ n ih =>
    cases f with
    | nil => simp [words, List.mem_flatMap, List.mem_map]
    | cons x xs =>
      simp only [words, List.mem_flatMap, List.mem_map, List.mem_range,
        List.cons.injEq, List.length_cons, Nat.succ.injEq, List.mem_cons]
      constructor
      · rintro ⟨c,hc,g,hg,hcx,hgx⟩
        subst c; subst g
        obtain ⟨hl,ha⟩ := (ih xs).1 hg
        exact ⟨hl, fun y hy => hy.elim (fun h => h ▸ hc) (ha y)⟩
      · rintro ⟨hl,ha⟩
        exact ⟨x,ha x (Or.inl rfl),xs,(ih xs).2 ⟨hl,fun y hy => ha y (Or.inr hy)⟩,rfl,rfl⟩

theorem words_nodup (n B : Nat) : (words n B).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    unfold words
    change List.Pairwise (fun a b => a ≠ b) ((List.range B).flatMap fun c =>
      (words n B).map (c :: ·))
    rw [List.pairwise_flatMap]
    constructor
    · intro a _
      rw [List.pairwise_map]
      exact ih.imp (fun h he => h (List.cons.inj he).2)
    · exact (List.nodup_range (n:=B)).imp (by
        intro a b hab x hx y hy hxy
        obtain ⟨xs,_,rfl⟩ := List.mem_map.mp hx
        obtain ⟨ys,_,rfl⟩ := List.mem_map.mp hy
        exact hab (List.cons.inj hxy).1)

def asc (E : List Arc) (f : List Nat) : Nat :=
  (E.filter fun uv => f[uv.1]! < f[uv.2]!).length

def feasible (S : List Arc) (f : List Nat) : Bool :=
  S.all fun uv => f[uv.1]! < f[uv.2]!

-- Pascal recurrence for the coefficient of q^d in (1+q)^a.
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | a+1, d+1 => binom a d + binom a (d+1)

theorem binom_above (a d : Nat) (h : a < d) : binom a d = 0 := by
  induction a generalizing d with
  | zero => cases d with | zero => omega | succ d => rfl
  | succ a ih =>
    cases d with
    | zero => omega
    | succ d =>
      simp only [binom]
      rw [ih d (by omega), ih (d+1) (by omega)]

theorem binom_top (a : Nat) : binom a a = 1 := by
  induction a with
  | zero => rfl
  | succ a ih =>
    simp only [binom]
    rw [ih, binom_above a (a+1) (by omega)]

-- All finite-alphabet colorings occur once. Their coefficient contributions
-- are exactly Pascal coefficients, with the marked polynomial shifted by k.
def coeff (n B : Nat) (E S : List Arc) (d : Nat) : Nat :=
  (((words n B).filter (feasible S)).map fun f => binom (asc E f) d).sum

def shifted (n B : Nat) (E S : List Arc) (d : Nat) : Nat :=
  if S.length ≤ d then coeff n B E S (d-S.length) else 0

def difference (n B : Nat) (E S : List Arc) (d : Nat) : Int :=
  (coeff n B E [] d : Int) - (shifted n B E S d : Int)

private theorem map_sum_zero {α : Type} (l : List α) (g : α → Nat)
    (h : ∀ x ∈ l, g x = 0) : (l.map g).sum = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

private theorem map_sum_at_least {α : Type} (l : List α) (g : α → Nat)
    (x : α) (h : x ∈ l) : g x ≤ (l.map g).sum := by
  induction l with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.mem_cons] at h
    simp only [List.map_cons, List.sum_cons]
    rcases h with h | h
    · subst y; omega
    · have h' := ih h; omega

-- A degree witness for arbitrary finite lists of ordinary and strict arcs.
theorem negative_degree_witness (n B : Nat) (E S : List Arc) (M : Nat)
    (hmax : ∀ f ∈ words n B, asc E f ≤ M)
    (f : List Nat) (hf : f ∈ words n B) (hs : feasible S f = true)
    (hg : M < asc E f + S.length) :
    difference n B E S (asc E f + S.length) < 0 := by
  have hu : coeff n B E [] (asc E f + S.length) = 0 := by
    unfold coeff
    apply map_sum_zero
    intro g hg'
    exact binom_above _ _ (by have := hmax g (List.mem_filter.mp hg').1; omega)
  have hm : 1 ≤ coeff n B E S (asc E f) := by
    unfold coeff
    have hmem : f ∈ (words n B).filter (feasible S) := List.mem_filter.mpr ⟨hf,hs⟩
    have hb := map_sum_at_least ((words n B).filter (feasible S))
      (fun g => binom (asc E g) (asc E f)) f hmem
    rw [binom_top] at hb
    exact hb
  unfold difference shifted
  rw [hu, ite_eq_left (by omega : S.length ≤ asc E f + S.length)]
  simp only [Nat.add_sub_cancel]
  omega

-- e_lambda(1,...,1) equals the product of binomial coefficients of the alphabet size.
def eValue (B : Nat) (lambda : List Nat) : Nat :=
  (lambda.map (binom B)).prod

-- This describes a coefficient of a finite e-positive expansion at x_i=1.
-- Each term carries a natural coefficient and an elementary-index partition.
def ePositiveCoeff (B : Nat) (terms : List (Nat × List Nat)) : Int :=
  ((terms.map fun t => t.1 * eValue B t.2).sum : Nat)

theorem ePositiveCoeff_nonneg (B : Nat) (terms : List (Nat × List Nat)) :
    0 ≤ ePositiveCoeff B terms := by
  unfold ePositiveCoeff
  omega

-- A genuine circular area sequence, with the strict corner absent from its
-- ordinary arc set and both neighboring ordinary arcs present.
def triangleArea : List Nat := [1,1,1]
def triangleMarks : List Arc := [(0,2)]

theorem triangle_area_valid : areaValid triangleArea = true := by decide

theorem triangle_ordinary_exact : ordinary triangleArea = [(0,1),(1,2),(2,0)] := by decide

theorem triangle_mark_is_corner : corner triangleArea 0 2 = true := by decide

theorem triangle_q3_unmarked : coeff 3 3 (ordinary triangleArea) [] 3 = 0 := by decide

theorem triangle_q3_marked : shifted 3 3 (ordinary triangleArea) triangleMarks 3 = 1 := by decide

theorem literal_counterexample : difference 3 3 (ordinary triangleArea) triangleMarks 3 = -1 := by decide

theorem no_e_positive_expansion_at_q3 (terms : List (Nat × List Nat)) :
    difference 3 3 (ordinary triangleArea) triangleMarks 3 ≠ ePositiveCoeff 3 terms := by
  rw [literal_counterexample]
  have h := ePositiveCoeff_nonneg 3 terms
  omega

/- New lemma: rotate ranks around an arbitrary cut. The ascent change on an
arc is exactly the difference of the endpoint cut indicators. Consequently
balanced cuts imply the total ascent count is invariant. -/
def rotateRank (n c a : Nat) : Nat := if a < c then a + n - c else a-c

def indicator (p : Prop) [Decidable p] : Int := if p then 1 else 0

theorem rotation_edge (n c a b : Nat) (ha : a<n) (hb : b<n) (hc : c≤n) :
    indicator (rotateRank n c a < rotateRank n c b) =
      indicator (a<b) + indicator (b<c) - indicator (a<c) := by
  unfold rotateRank indicator
  split <;> split <;> split <;> split <;> omega

theorem rotate_bounded (n c a : Nat) (ha : a<n) (hc : c≤n) : rotateRank n c a < n := by
  unfold rotateRank
  split <;> omega

theorem rotate_places_pair (n a b : Nat) (ha : a<n) (_hb : b<n) (hab : a≠b) :
    ∃ c, c≤n ∧ rotateRank n c a < rotateRank n c b := by
  by_cases h : a<b
  · exact ⟨0, by omega, by simp [rotateRank, h]⟩
  · refine ⟨a, by omega, ?_⟩
    have hb' : b<a := by omega
    simp only [rotateRank, Nat.lt_irrefl, ite_false, Nat.sub_self, ite_eq_left hb']
    omega

def ascentInt (E : List Arc) (f : Nat → Nat) : Int :=
  (E.map fun uv => indicator (f uv.1 < f uv.2)).sum

def cutTail (E : List Arc) (f : Nat → Nat) (c : Nat) : Int :=
  (E.map fun uv => indicator (f uv.1 < c)).sum

def cutHead (E : List Arc) (f : Nat → Nat) (c : Nat) : Int :=
  (E.map fun uv => indicator (f uv.2 < c)).sum

theorem rotation_sum (E : List Arc) (f : Nat → Nat) (n c : Nat)
    (hf : ∀ v, f v<n) (hc : c≤n) :
    ascentInt E (fun v => rotateRank n c (f v)) =
      ascentInt E f + cutHead E f c - cutTail E f c := by
  induction E with
  | nil => simp [ascentInt, cutHead, cutTail]
  | cons uv E ih =>
    simp only [ascentInt, cutHead, cutTail, List.map_cons, List.sum_cons] at *
    rw [rotation_edge n c (f uv.1) (f uv.2) (hf _) (hf _) hc, ih]
    omega

theorem balanced_rotation (E : List Arc) (f : Nat → Nat) (n c : Nat)
    (hf : ∀ v, f v<n) (hc : c≤n) (hbal : cutHead E f c = cutTail E f c) :
    ascentInt E (fun v => rotateRank n c (f v)) = ascentInt E f := by
  rw [rotation_sum E f n c hf hc, hbal]
  omega

theorem balanced_single_mark (E : List Arc) (f : Nat → Nat) (n u v : Nat)
    (hf : ∀ w, f w<n) (hne : f u ≠ f v)
    (hbal : ∀ c, cutHead E f c = cutTail E f c) :
    ∃ g : Nat → Nat, (∀ w, g w<n) ∧ g u<g v ∧ ascentInt E g = ascentInt E f := by
  obtain ⟨c,hc,hmark⟩ := rotate_places_pair n (f u) (f v) (hf u) (hf v) hne
  exact ⟨fun w => rotateRank n c (f w), fun w => rotate_bounded n c (f w) (hf w) hc,
    hmark, balanced_rotation E f n c hf hc (hbal c)⟩

#print axioms words_spec
#print axioms words_nodup
#print axioms negative_degree_witness
#print axioms triangle_area_valid
#print axioms triangle_mark_is_corner
#print axioms triangle_q3_unmarked
#print axioms triangle_q3_marked
#print axioms no_e_positive_expansion_at_q3
#print axioms rotation_edge
#print axioms balanced_single_mark
end StrictCorner49
