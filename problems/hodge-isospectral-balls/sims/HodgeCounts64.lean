import Std

/-! Arithmetic of ordinary unweighted Hodge direct sums on pure
3-dimensional simplicial complexes of Euler characteristic one.
Graph and topology hypotheses are explicit numerical premises. -/
namespace HodgeCounts64

structure Counts where
  v : Nat
  e : Nat
  f : Nat
  q : Nat

def valid (c : Counts) : Prop :=
  4 ≤ c.v ∧ 3*c.v ≤ c.e+6 ∧ 2*c.e ≤ c.v*(c.v-1) ∧
  c.v+c.f = c.e+c.q+1

def dim (c : Counts) : Nat := c.v+c.e+c.f+c.q

def halfTrace (c : Counts) : Nat := 2*c.e+3*c.f+4*c.q

theorem moment_constraints (a b : Counts)
    (ha : valid a) (hb : valid b)
    (hd : dim a = dim b) (ht : halfTrace a = halfTrace b) :
    a.e+a.q = b.e+b.q ∧ 2*b.q+3*a.v = 2*a.q+3*b.v := by
  unfold valid at ha hb
  unfold dim at hd
  unfold halfTrace at ht
  omega

theorem same_vertices_same_counts (a b : Counts)
    (ha : valid a) (hb : valid b)
    (hd : dim a = dim b) (ht : halfTrace a = halfTrace b)
    (hv : a.v = b.v) :
    a.e=b.e ∧ a.f=b.f ∧ a.q=b.q := by
  have hm := moment_constraints a b ha hb hd ht
  unfold valid at ha hb
  omega

/-- The vertex difference is even; if b has 2k more vertices,
    it has 3k more tetrahedra and 3k fewer edges. -/
theorem difference_shape (a b : Counts)
    (ha : valid a) (hb : valid b)
    (hd : dim a = dim b) (ht : halfTrace a = halfTrace b)
    (h : a.v < b.v) :
    ∃ k : Nat, 1 ≤ k ∧ b.v = a.v+2*k ∧ b.q=a.q+3*k ∧ a.e=b.e+3*k := by
  have hm := moment_constraints a b ha hb hd ht
  refine ⟨(b.v-a.v)/2, ?_⟩
  omega

/-- Excludes an isospectral pair with different vertex counts even
    if the larger complex is not bounded in order. -/
theorem small_cross_order_impossible (a b : Counts)
    (ha : valid a) (hb : valid b)
    (hd : dim a = dim b) (ht : halfTrace a = halfTrace b)
    (hsmall : a.v ≤ 7) (h : a.v < b.v) : False := by
  obtain ⟨k,hk,hv,hq,he⟩ := difference_shape a b ha hb hd ht h
  unfold valid at ha hb
  have hvCases : a.v=4 ∨ a.v=5 ∨ a.v=6 ∨ a.v=7 := by omega
  obtain ⟨hminA,hloA,hupA,heuA⟩ := ha
  obtain ⟨hminB,hloB,hupB,heuB⟩ := hb
  rcases hvCases with h4 | h5 | h6 | h7
  · rw [h4] at hupA hloA hv; omega
  · rw [h5] at hupA hloA hv; omega
  · rw [h6] at hupA hloA hv; omega
  · rw [h7] at hupA hloA hv; omega

#print axioms moment_constraints
#print axioms same_vertices_same_counts
#print axioms difference_shape
#print axioms small_cross_order_impossible
end HodgeCounts64
