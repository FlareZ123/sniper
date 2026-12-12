import Std

/-! Metric trace lemmas for the paired-endpoint finite proof of Problem 15.
    No graph library or nonstandard axioms. A trace of length L is indexed
    0,...,L. Adjacent steps have metric length one; the endpoint distance
    is L. The first theorem derives exact distances for EVERY subtrace. -/
namespace GeodesicPairedReview32
variable {V : Type} (d : V → V → Nat)

def Triangle : Prop := ∀ a b c, d a c ≤ d a b + d b c

def UnitTrace (v : Nat → V) (L : Nat) : Prop :=
  ∀ i, i < L → d (v i) (v (i+1)) = 1

def IsGeodesic (v : Nat → V) (L : Nat) : Prop :=
  UnitTrace d v L ∧ d (v 0) (v L) = L

theorem trace_upper (tri : Triangle d) (v : Nat → V) (L : Nat)
    (step : UnitTrace d v L) (diag : ∀ a, d a a = 0)
    (i j : Nat) (hij : i ≤ j) (hj : j ≤ L) :
    d (v i) (v j) ≤ j-i := by
  induction j with
  | zero =>
    have e : i = 0 := by omega
    subst i
    simp [diag]
  | succ j ih =>
    by_cases h : i = j+1
    · subst i; simp [diag]
    · have h' : i ≤ j := by omega
      have a := ih h' (by omega)
      have b := tri (v i) (v j) (v (j+1))
      have c := step j (by omega)
      omega

/-- The subtrace condition is derived, not assumed. -/
theorem subtrace_exact (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (v : Nat → V) (L : Nat) (g : IsGeodesic d v L)
    (i j : Nat) (hij : i ≤ j) (hj : j ≤ L) :
    d (v i) (v j) = j-i := by
  have p := trace_upper d tri v L g.1 diag 0 i (by omega) (by omega)
  have q := trace_upper d tri v L g.1 diag i j hij hj
  have r := trace_upper d tri v L g.1 diag j L hj (by omega)
  have s := tri (v 0) (v i) (v L)
  have t := tri (v i) (v j) (v L)
  have z := g.2
  omega

/-- A common predecessor of two vertices on opposite arms is impossible
    once they are at least three trace steps apart. -/
theorem no_common_predecessor (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (sym : ∀ a b, d a b = d b a) (v : Nat → V) (L : Nat)
    (g : IsGeodesic d v L) (i j : Nat) (hj : j ≤ L) (gap : i+2 < j)
    (z : V) (a : d (v i) z = 1) (b : d (v j) z = 1) : False := by
  have h := subtrace_exact d tri diag v L g i j (by omega) hj
  have t := tri (v i) z (v j)
  rw [sym z (v j), b, a] at t
  omega

/-- A chord between cross-arm vertices cannot occur. -/
theorem no_chord (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (v : Nat → V) (L : Nat) (g : IsGeodesic d v L)
    (i j : Nat) (hj : j ≤ L) (gap : i+1 < j) :
    d (v i) (v j) ≠ 1 := by
  rw [subtrace_exact d tri diag v L g i j (by omega) hj]
  omega

/-- When the short arm ends, the next vertex identifies the long arm
    uniquely: it cannot be a neighbor of both old tips. -/
theorem terminal_exclusive (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (_sym : ∀ a b, d a b = d b a) (v : Nat → V) (L i j : Nat)
    (g : IsGeodesic d v L) (hj : j+1 ≤ L) (gap : i+1 < j) :
    d (v j) (v (j+1)) = 1 ∧ d (v i) (v (j+1)) ≠ 1 := by
  exact ⟨g.1 j (by omega), no_chord d tri diag v L g i (j+1) hj (by omega)⟩

/-- A level function that changes by at most one per metric unit gives
    a lower bound on distance. Thus a monotone layered unit trace is
    geodesic, even after a new consecutive-layer edge is inserted. -/
theorem monotone_geodesic (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (v : Nat → V) (L : Nat) (s : UnitTrace d v L)
    (level : V → Nat) (lip : ∀ a b, level b ≤ level a + d a b)
    (up : ∀ i, i < L → level (v (i+1)) = level (v i)+1) :
    IsGeodesic d v L := by
  have levels : ∀ i, i ≤ L → level (v i) = level (v 0)+i := by
    intro i hi
    induction i with
    | zero => omega
    | succ i ih =>
      have u := up i (by omega)
      have h := ih (by omega)
      omega
  have lo := lip (v 0) (v L)
  have hi := trace_upper d tri v L s diag 0 L (by omega) (by omega)
  have e := levels L (by omega)
  exact ⟨s, by omega⟩

/-- A complete cut forbids a geodesic from crossing twice and then
    crossing a third time. Take the vertex just before the first crossing
    and just after the third; they are opposite boundary vertices. -/
theorem complete_cut_three_crossings (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (v : Nat → V) (L : Nat) (g : IsGeodesic d v L)
    (level : V → Nat) (t a b : Nat) (hb : b+1 ≤ L) (gap : a+2 ≤ b)
    (first : level (v a) = t) (last : level (v (b+1)) = t+1)
    (complete : ∀ x y, level x=t → level y=t+1 → d x y=1) : False := by
  exact no_chord d tri diag v L g a (b+1) hb (by omega)
    (complete _ _ first last)

/-- An excursion between vertices of one boundary of a complete cut
    has length at most two: the opposite boundary gives a two-step route.
    Consequently a geodesic that leaves and returns to a block can only
    use the immediately neighboring exterior layer. -/
theorem complete_cut_excursion (tri : Triangle d) (diag : ∀ a, d a a = 0)
    (sym : ∀ a b, d a b = d b a) (v : Nat → V) (L : Nat)
    (g : IsGeodesic d v L) (level : V → Nat) (t i j : Nat)
    (hij : i ≤ j) (hj : j ≤ L) (a : level (v i) = t)
    (b : level (v j) = t) (z : V) (hz : level z = t+1)
    (complete : ∀ x y, level x=t → level y=t+1 → d x y=1) : j-i ≤ 2 := by
  have h := subtrace_exact d tri diag v L g i j hij hj
  have c := tri (v i) z (v j)
  rw [complete _ _ a hz, sym z (v j), complete _ _ b hz] at c
  omega

/-- Distinct old tip choices are forced into exclusive neighbor classes.
    Here adjacency is literal Boolean membership, and countP counts
    actual vertices in a finite enumerating list. -/
theorem exclusive_partition {α : Type} (xs : List α) (P Q : α → Bool) :
    (xs.filter (fun x => P x && !Q x)).length +
    (xs.filter (fun x => Q x && !P x)).length ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    cases hp : P a <;> cases hq : Q a <;> simp [hp,hq,List.filter] at * <;> omega

/-- The two exclusive neighbor sets together consume one missing edge
    per selected vertex, so their total is bounded by the missing-edge
    count even if other missing edges are present. -/
theorem exclusive_missing {α : Type} (xs : List α) (P Q : α → Bool) :
    (xs.filter (fun x => P x && !Q x)).length +
    (xs.filter (fun x => Q x && !P x)).length ≤
    (xs.filter (fun x => !P x)).length +
    (xs.filter (fun x => !Q x)).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    cases hp : P a <;> cases hq : Q a <;> simp [hp,hq,List.filter] at * <;> omega

#print axioms subtrace_exact
#print axioms no_common_predecessor
#print axioms no_chord
#print axioms terminal_exclusive
#print axioms monotone_geodesic
#print axioms complete_cut_three_crossings
#print axioms complete_cut_excursion
#print axioms exclusive_partition
#print axioms exclusive_missing
end GeodesicPairedReview32
