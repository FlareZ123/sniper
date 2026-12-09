import Std

/-! Agent31: abstract rank, graph-lift and equality-frontier lemmas for C55.
The geometric graph, lattice and polarity identifications are in the manuscript;
this file does not pretend to be a formal library of all subspaces over a field. -/
namespace SharedBlockC55

-- The rank bound gives nonnegative nullity. The join lies in the ambient
-- nullity-one space, and the meet of distinct circuits is independent.
theorem nullity_one_unique_core
    (c e i j rc re ri rj : Nat)
    (hc : rc + 1 = c) (he : re + 1 = e)
    (hi : ri = i) (hdim : c + e = i + j)
    (hsub : ri + rj <= rc + re) (hbound : j <= rj + 1) : False := by
  omega

-- Adjoining the block to a subspace already containing a full-rank slice
-- does not change rank. This is the step used for both graph lift families.
theorem full_rank_slice (rU rB rI rJoin : Nat)
    (hslice : rI = rB) (hsub : rI + rJoin <= rU + rB)
    (hmono : rU <= rJoin) : rJoin = rU := by
  omega

-- The rank in the contraction of the image of a disjoint space is at most
-- its original rank. This also handles the dual contraction.
theorem projected_rank_le (rC rB rCB rQ : Nat)
    (hsub : rCB <= rC + rB) (hcontract : rQ + rB = rCB) : rQ <= rC := by
  omega

-- If a lift is dependent but its image lies properly in a circuit in the
-- quotient, the quotient rank is its dimension; these facts contradict.
theorem circuit_projects_onto (dimC rankC rankImage : Nat)
    (hdep : rankC < dimC) (hproper : rankImage = dimC)
    (hproject : rankImage <= rankC) : False := by
  omega

-- The codimension-k slice construction has nullity one, for k=1 in the
-- primal and k=d-1 in the dual.
theorem slice_nullity_one (c k rT rB rU : Nat)
    (hT : rT + 1 = c) (hB : rB = k) (hU : rU = rT + rB) :
    rU + 1 = c + k := by
  omega

-- If reduction modulo every allowed slice is injective on the lift family,
-- a small-rank difference contradicts distinctness. The span extension
-- (small image lies in a slice) is a geometric premise, not an axiom added
-- to Lean.
theorem lift_distance {M S : Type} (lift : M -> Prop)
    (dist : M -> M -> Nat) (same : S -> M -> M -> Prop) (k : Nat)
    (cover : forall f g, dist f g <= k -> Exists (fun s => same s f g))
    (injective : forall s f g, lift f -> lift g -> same s f g -> f = g)
    (f g : M) (hf : lift f) (hg : lift g) (hne : f ≠ g) : k < dist f g := by
  by_cases hd : dist f g <= k
  · obtain ⟨s, hs⟩ := cover f g hd
    exact False.elim (hne (injective s f g hf hg hs))
  · omega

-- Surjectivity onto a slice quotient with at least two values yields two
-- distinct lifts, so a full-distance family cannot live on a small domain.
theorem full_distance_domain_bound {M V : Type} (lift : M -> Prop)
    (reduce : M -> V) (dist : M -> M -> Nat) (d c : Nat)
    (v0 v1 : V) (hne : v0 ≠ v1)
    (surj : forall v, Exists (fun f => lift f /\ reduce f = v))
    (distance : forall f g, lift f -> lift g -> f ≠ g -> d <= dist f g)
    (bound : forall f g, dist f g <= c) : d <= c := by
  obtain ⟨f, hf, h0⟩ := surj v0
  obtain ⟨g, hg, h1⟩ := surj v1
  have hd : f ≠ g := by
    intro eq
    apply hne
    rw [← h0, ← h1, eq]
  exact Nat.le_trans (distance f g hf hg hd) (bound f g)

-- The crucial plane matching: a prescribed dual graph restricted to a
-- primal quotient circuit plane is necessarily the unique primal lift.
-- Here ker is the dimension of intersection of two graphs over the plane.
theorem plane_matching {M : Type} (lift : M -> Prop)
    (dist ker : M -> M -> Nat) (g : M)
    (rank_null : forall f, dist f g + ker f g = 2)
    (zero_eq : forall f, dist f g = 0 -> f = g)
    (no_one : forall f, lift f -> ker f g ≠ 1)
    (surj : Exists (fun f => lift f /\ dist f g <= 1)) : lift g := by
  obtain ⟨f, hf, hdist⟩ := surj
  have hzero : dist f g = 0 := by
    have hn := no_one f hf
    have hr := rank_null f
    omega
  simpa [zero_eq f hzero] using hf

-- A nonzero dual lift on a quotient block must have full rank d. If the
-- block is larger than d, linear algebra supplies a two-dimensional slice
-- on which it has rank one. Matching and the primal distance forbid this.
theorem block_size_eq {P : Type} (isMatched : P -> Prop)
    (rankOn : P -> Nat) (b d : Nat) (hsmall : d <= b)
    (slice : d < b -> Exists (fun p => isMatched p /\ rankOn p = 1))
    (distance : forall p, isMatched p -> rankOn p ≠ 0 -> 2 <= rankOn p) : b = d := by
  by_cases hlt : d < b
  · obtain ⟨p, hp, hr⟩ := slice hlt
    have hd := distance p hp (by omega)
    omega
  · omega

-- A positive intersection with a rank-one graph cannot be partial:
-- a plane meeting a proper nonzero subspace in a line would violate N.
theorem saturated_match (i d : Nat) (hi : 0 < i) (hle : i <= d)
    (no_partial : 0 < i -> i < d -> False) : i = d := by
  by_cases hlt : i < d
  · exact False.elim (no_partial hi hlt)
  · omega

-- Quotient rank formula in the isotropic case, written over Int to avoid
-- truncated subtraction obscuring the exact dimension/rank identities.
theorem isotropic_dual_formula (u d R rPerp : Int) :
    (u-d)-(R-2)+(rPerp-1) = (u-R+rPerp)-(d-1) := by omega

-- Rank three gives rank one on the isotropic residual. The existence of a
-- dual quotient circuit, together with full-distance lifts, forces room
-- for at least one plane there.
theorem isotropic_residual_room (n d m : Nat)
    (hd : 2 <= d) (hdim : n = 2*d + m) (hfull : d <= m) :
    2 <= m /\ 3*d <= n := by omega

-- A uniform quotient obstruction: a rank-two lift of a circuit of
-- dimension r+1 has kernel dimension r-1, so r>=2 supplies a line.
theorem uniform_kernel (r c k q : Nat)
    (hr : 2 <= r) (hc : c = r+1) (hq : q = 2)
    (hnull : q+k = c) : k = r-1 /\ 1 <= k := by omega

-- In the isotropic shared-plane case, matching of a dual lift on a
-- quotient two-plane forces agreement of a first primal lift. Comparing
-- a second lift of rank-one difference on that plane violates N.
theorem isotropic_plane_conflict {M : Type} (f f' g : M)
    (dist ker : M -> M -> Nat)
    (match_first : f = g) (hRankOne : dist f' f = 1)
    (rankNull : dist f' g + ker f' g = 2) (noOne : ker f' g ≠ 1) : False := by
  subst g
  omega

-- Equality frontier: a hyperplane has at least b(R-1) dimensions, and
-- its cocircuit contains two blocks of dimension >=b. At n=b(R+1)
-- both inequalities become exact. Products are kept explicit to let
-- the arithmetic certificate work for arbitrary parameters.
theorem equality_frontier (n h D base b : Nat)
    (hn : n = base + 2*b) (hsum : h+D = n)
    (hH : base <= h) (hD : 2*b <= D) : h = base /\ D = 2*b := by omega

-- Extend a rank-f flat to a hyperplane, increasing dimension by at least
-- b each rank step; equality on hyperplanes forces equality everywhere.
theorem flat_dimension_exact (dimF dimH low steps : Nat)
    (hH : dimH = low + steps) (hF : low <= dimF)
    (hext : dimF + steps <= dimH) : dimF = low := by omega

-- Once every proper flat has exact dimension b times its rank, saturated
-- spaces have truncated free block rank. This is the strict-deficit core.
theorem saturated_deficit_impossible (b s k : Nat) (hb : 0 < b)
    (hsk : k < s) (hcontain : b*s <= b*k) : False := by
  have h := Nat.mul_lt_mul_of_pos_left hsk hb
  omega

-- A transversal of R+1 independent blocks is dependent at total rank R;
-- proper subspaces are independent by their block dimensions.
theorem transversal_circuit_core {S : Type} (dim rank : S -> Nat) (C : S)
    (proper : S -> S -> Prop) (R : Nat)
    (hCdim : dim C = R+1) (hCrank : rank C <= R)
    (hproper : forall U, proper U C -> rank U = dim U) :
    rank C < dim C /\ (forall U, proper U C -> rank U = dim U) := by
  constructor
  · omega
  · exact hproper

#print axioms nullity_one_unique_core
#print axioms full_rank_slice
#print axioms projected_rank_le
#print axioms circuit_projects_onto
#print axioms slice_nullity_one
#print axioms lift_distance
#print axioms full_distance_domain_bound
#print axioms plane_matching
#print axioms block_size_eq
#print axioms saturated_match
#print axioms isotropic_dual_formula
#print axioms isotropic_residual_room
#print axioms uniform_kernel
#print axioms isotropic_plane_conflict
#print axioms equality_frontier
#print axioms flat_dimension_exact
#print axioms saturated_deficit_impossible
#print axioms transversal_circuit_core
end SharedBlockC55
