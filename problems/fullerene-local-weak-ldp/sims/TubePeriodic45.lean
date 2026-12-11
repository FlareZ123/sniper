import Std

set_option warningAsError true

namespace TubePeriodic45

/-- On an affine tail of integer vertex counts, the positive rational slope
    is an integer because consecutive vertex counts are integers. -/
theorem affine_integer_size (size : Nat → Int) (K : Nat) (a b c : Int)
    (hc : 0 < c) (hb : 0 < b)
    (h : ∀ k ≥ K, c * size k = a + b * (k : Int)) :
    ∃ d : Int, 0 < d ∧ c*d=b ∧ ∀ t : Nat, size (K+t)=size K+d*(t : Int) := by
  let d := size (K+1) - size K
  have hd : c*d=b := by
    dsimp [d]
    rw [Int.mul_sub, h (K+1) (by omega), h K (by omega)]
    push_cast
    rw [Int.mul_add]
    omega
  have hp : 0 < d := by
    by_cases hn : 0 < d
    · exact hn
    · have hnon : c*d ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  refine ⟨d,hp,hd,?_⟩
  intro t
  have hl : c * (size (K+t) - (size K+d*(t : Int))) = 0 := by
    rw [Int.mul_sub, Int.mul_add, ← Int.mul_assoc c d, hd, h (K+t) (by omega), h K (by omega)]
    push_cast
    rw [Int.mul_add]
    omega
  rcases Int.mul_eq_zero.mp hl with he | he
  · omega
  · omega

def inProgression (base d n : Nat) : Prop := ∃ t : Nat, n = base + d*t

theorem progression_periodic (base d period n : Nat)
    (hd : 0 < d) (hdiv : d ∣ period) (hn : base ≤ n) :
    inProgression base d n ↔ inProgression base d (n+period) := by
  rcases hdiv with ⟨s,hs⟩
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨t+s,?_⟩
    rw [ht,hs,Nat.mul_add]
    omega
  · rintro ⟨t,ht⟩
    rw [hs] at ht
    have hst : s ≤ t := Nat.le_of_mul_le_mul_left (by omega) hd
    refine ⟨t-s,?_⟩
    rw [Nat.mul_sub_left_distrib]
    omega

/-- A finite collection of progression tails, whether or not its members
    describe distinct graphs, has periodic support beyond all bases. -/
theorem union_periodic (ds : List (Nat × Nat)) (period n : Nat)
    (h : ∀ p ∈ ds, 0 < p.2 ∧ p.2 ∣ period ∧ p.1 ≤ n) :
    (∃ p ∈ ds, inProgression p.1 p.2 n) ↔
    (∃ p ∈ ds, inProgression p.1 p.2 (n+period)) := by
  constructor
  · rintro ⟨p,hp,hn⟩
    rcases h p hp with ⟨hd,hdiv,hbase⟩
    exact ⟨p,hp,(progression_periodic p.1 p.2 period n hd hdiv hbase).mp hn⟩
  · rintro ⟨p,hp,hn⟩
    rcases h p hp with ⟨hd,hdiv,hbase⟩
    exact ⟨p,hp,(progression_periodic p.1 p.2 period n hd hdiv hbase).mpr hn⟩

/-- For a fixed graph descriptor the caps contribute a constant number of
    roots, and the bulk either contributes all remaining roots or none. -/
def roots (bulk : Bool) (N exceptional cap : Nat) : Nat :=
  (if bulk then N-exceptional else 0)+cap

theorem roots_bulk (N exceptional cap C : Nat)
    (hcap : cap ≤ exceptional) (hC : exceptional ≤ C) (hN : 2*C ≤ N) :
    N/2 ≤ roots true N exceptional cap ∧ roots true N exceptional cap ≤ N := by
  simp [roots]
  omega

theorem roots_cap (N exceptional cap C : Nat)
    (hcap : cap ≤ exceptional) (hC : exceptional ≤ C) :
    roots false N exceptional cap = cap ∧ roots false N exceptional cap ≤ C := by
  simp [roots]
  omega

theorem roots_positive (bulk : Bool) (N exceptional cap : Nat) (hN : exceptional < N) :
    0 < roots bulk N exceptional cap ↔ bulk=true ∨ 0<cap := by
  cases bulk <;> simp [roots] <;> omega

/-- Crossing faces of a two-edge cut have two internal path sums. Each
    component contains a cycle, so girth >=4 forces both sums to be 4,
    and both crossing faces to be hexagons. -/
theorem two_cut_crossing_faces (p1 p2 q1 q2 : Nat)
    (hP : 4 ≤ p1+p2) (hQ : 4 ≤ q1+q2)
    (hF1 : p1+q1+2 ≤ 6) (hF2 : p2+q2+2 ≤ 6) :
    p1+p2=4 ∧ q1+q2=4 ∧ p1+q1+2=6 ∧ p2+q2+2=6 := by omega

theorem short_cycle_stubs (l a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (h : a+b ≤ l) :
    4 ≤ l ∧ (l=4 → a=2 ∧ b=2) := by omega

/-- A cubic graph with three-edge-connectivity cannot have two separating
    vertices: if adjacent there are too few stubs; if nonadjacent, the
    2+1 split yields a two-edge cut on adjoining the vertex to its majority. -/
theorem two_vertex_cut_stubs (a b c d uv : Nat)
    (hu : a+b+uv=3) (hv : c+d+uv=3)
    (hA : 3≤a+c) (hB : 3≤b+d) :
    uv=0 ∧ a+c=3 ∧ b+d=3 := by omega

theorem split_majority_cut (a b c d : Nat)
    (hu : a+b=3) (hv : c+d=3) (hA : a+c=3) (_hB : b+d=3)
    (hmixed : 0<a ∧ a<3) : b+c=2 ∨ a+d=2 := by omega

#print axioms affine_integer_size
#print axioms progression_periodic
#print axioms union_periodic
#print axioms roots_bulk
#print axioms roots_cap
#print axioms roots_positive
#print axioms two_cut_crossing_faces
#print axioms short_cycle_stubs
#print axioms two_vertex_cut_stubs
#print axioms split_majority_cut

end TubePeriodic45
