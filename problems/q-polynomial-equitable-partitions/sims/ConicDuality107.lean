import Std

namespace ConicDuality107

/-- The nonprincipal multiplicities of an even Laurent conic are
    two, except for the one-dimensional terminal space. The pivot
    sets under terminal multiplication therefore determine reversal. -/
theorem reflection_from_tail_sets
    (d : Nat) (p : Nat -> Nat)
    (hinj : Function.Injective p)
    (hp : forall i, i <= d -> p i <= d)
    (htail : forall r j, r <= d -> j <= d ->
      ((Exists fun i => i <= r /\ j = d - p i) <->
      (Exists fun i => d-r <= i /\ i <= d /\ j = p i))) :
    forall r, r <= d -> p (d-r) = d-p r := by
  intro r hr
  have hmem : Exists fun i => i <= r /\ p (d-r) = d-p i := by
    apply (htail r (p (d-r)) hr (hp (d-r) (by omega))).mpr
    exact ⟨d-r, by omega, by omega, rfl⟩
  obtain ⟨i, hi, he⟩ := hmem
  have hir : i = r := by
    by_cases hn : i = r
    · exact hn
    have hir' : i <= r-1 := by omega
    have hr' : r-1 <= d := by omega
    have hmem' : Exists fun u => d-(r-1) <= u /\ u <= d /\ p (d-r) = p u := by
      apply (htail (r-1) (p (d-r)) hr' (hp (d-r) (by omega))).mp
      exact ⟨i, hir', he⟩
    obtain ⟨u, hu, hud, hpu⟩ := hmem'
    have heq : d-r = u := hinj hpu
    omega
  simpa [hir] using he

/-- If every nontrivial first conjugate has grade >= d/2 and the
    reflected first grade is also in the orbit, only the end pair
    1,d-1 can occur; the middle grade cannot be both images. -/
theorem reflected_high_orbit
    (d j : Nat) (hd : 3 <= d) (hj : 1 <= j) (hjd : j < d)
    (h1 : j = 1 \/ d <= 2*j)
    (h2 : d-j = 1 \/ d <= 2*(d-j))
    (hdist : j ≠ d-j) : j = 1 \/ j = d-1 := by
  rcases h1 with h | h
  · exact Or.inl h
  rcases h2 with h' | h'
  · exact Or.inr (by omega)
  have heq : j = d-j := by omega
  exact False.elim (hdist heq)

/-- Multiplication by the terminal vector pairs the first and last
    nontrivial flags: the Laurent exponents in the pairing lie in
    the vanishing interval of the barycentric weights. -/
theorem duality_exponent_interval
    (d r a b : Int) (hr : 0 <= r) (hrd : r < d)
    (ha : -r <= a) (ha' : a <= r)
    (hb : -(d-r-1) <= b) (hb' : b <= d-r-1) :
    -(d-1) <= a+b /\ a+b <= d-1 := by omega

/-- For odd n=2d+1, a stabilizer of the terminal two-space has a
    Mobius coordinate image. A nonterminal Laurent representative
    makes the cleared linear equation have width below n. -/
theorem odd_mobius_root_gate
    (d j : Int) (hj : 1 <= j) (hjd : j < d) :
    (j+1)-(-j) < 2*d+1 := by omega

/-- Counting roots with multiplicity: an actual singular scalar
    contributes a double root of the cleared conic polynomial and
    at most two vertices. If the polynomial is nonzero, n<=8. -/
theorem cleared_conic_root_count
    (regular singular exceptionalVertices n : Nat)
    (h1 : exceptionalVertices <= 2*singular)
    (h2 : regular + 2*singular <= 8)
    (h3 : n = regular + exceptionalVertices) : n <= 8 := by omega

/-- The only possible single anomalous terminal magnitude, once
    signs differ in count by at most two and all ordinary entries
    have magnitude one. Scale the exceptional entry to be positive. -/
theorem single_anomaly_is_three
    (d p q h : Int) (hp : 1 <= p) (hq : 0 <= q)
    (hn : p+q = 2*d)
    (hdiff : -2 <= q-p /\ q-p <= 2)
    (hpar : Exists fun t : Int => q-p = 2*t)
    (hmean : p-1+h=q) (hpos : 0 < h) (hne : h ≠ 1) :
    h=3 /\ p=d-1 /\ q=d+1 := by
  obtain ⟨t, ht⟩ := hpar
  obtain ⟨hl, hu⟩ := hdiff
  have htbound : -1 <= t /\ t <= 1 := by omega
  have htone : t=1 := by
    by_cases h0 : t=0
    · have hh : h=1 := by omega
      exact False.elim (hne hh)
    omega
  omega

/-- The weighted sign multisets have equal size d+1; the reciprocal
    overlap contains two consecutive coefficients when d>=4. -/
theorem repeated_node_overlap
    (d : Int) (hd : 4 <= d) :
    let M := d+1
    2 <= M-2 /\ 3 <= M-2 /\
    1 <= M-2 /\ M-2 <= d-1 /\
    1 <= M-3 /\ M-3 <= d-1 := by dsimp; omega

/-- Reciprocal overlap in an integral domain, represented here over
    integers: differing terminal products force a common internal
    coefficient to vanish. The manuscript uses the same identity
    over the real or complex numbers. -/
theorem reciprocal_overlap_zero
    (a b e f : Int) (hne : a ≠ b) (ha : e=a*f) (hb : e=b*f) :
    f=0 /\ e=0 := by
  have hprod : (a-b)*f=0 := by
    rw [Int.sub_mul, <-ha, <-hb]
    omega
  have hf : f=0 := by
    rcases Int.mul_eq_zero.mp hprod with h | h
    · exact False.elim (hne (Int.sub_eq_zero.mp h))
    · exact h
  exact ⟨hf, by simpa [hf] using ha⟩

end ConicDuality107

#print axioms ConicDuality107.reflection_from_tail_sets
#print axioms ConicDuality107.reflected_high_orbit
#print axioms ConicDuality107.duality_exponent_interval
#print axioms ConicDuality107.odd_mobius_root_gate
#print axioms ConicDuality107.cleared_conic_root_count
#print axioms ConicDuality107.single_anomaly_is_three
#print axioms ConicDuality107.repeated_node_overlap
#print axioms ConicDuality107.reciprocal_overlap_zero
