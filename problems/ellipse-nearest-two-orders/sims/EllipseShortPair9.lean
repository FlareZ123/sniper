import Std

namespace EllipseShortPair9

-- A finite traversal of all other sites. This order property is implied by
-- strictly increasing then strictly decreasing distance along the ellipse.
def Between (f : Nat → Rat) (m : Nat) : Prop :=
  ∀ i j k, 1 ≤ i → i < j → j < k → k ≤ m → f i < f j ∨ f k < f j

theorem peak_implies_between (f : Nat → Rat) (m p : Nat)
    (up : ∀ i j, 1 ≤ i → i < j → j ≤ p → f i < f j)
    (down : ∀ j k, p ≤ j → j < k → k ≤ m → f k < f j) : Between f m := by
  intro i j k hi hij hjk hkm
  by_cases hp : j ≤ p
  · exact Or.inl (up i j hi hij hp)
  · exact Or.inr (down j k (by omega) hjk hkm)

-- Index 1 is the short partner; m is the outside cyclic neighbor; index 2
-- is the other outside neighbor (a diagonal for this vertex).
theorem nonEar_forces_crossPreference (f : Nat → Rat) (m : Nat)
    (hm : 3 ≤ m) (hshort : f 1 < f m)
    (hvalley : Between f m)
    (hbad : ∃ j, 2 ≤ j ∧ j < m ∧ (f j ≤ f 1 ∨ f j ≤ f m)) :
    f 2 ≤ f m := by
  obtain ⟨j,hj,hjm,hbadj⟩ := hbad
  have hw : f j ≤ f m := by grind
  by_cases h : j=2
  · simpa [h] using hw
  · have hh := hvalley 2 j m (by omega) (by omega) hjm (by omega)
    grind

-- P,Q are the consecutive pair, A and B the two distinct external sites.
-- f starts P,Q,B,...,A and g starts Q,P,A,...,B.
-- The order hypothesis is exactly the perpendicular-bisector crossing rule
-- along the arc A,P,Q,B: P cannot prefer B and Q prefer A, even with ties.
theorem short_pair_forces_valley (f g : Nat → Rat) (m : Nat)
    (hm : 3 ≤ m) (hf : f 1 < f m) (hg : g 1 < g m)
    (bf : ∃ j, 2 ≤ j ∧ j < m ∧ (f j ≤ f 1 ∨ f j ≤ f m))
    (bg : ∃ j, 2 ≤ j ∧ j < m ∧ (g j ≤ g 1 ∨ g j ≤ g m))
    (horder : ¬ (f 2 ≤ f m ∧ g 2 ≤ g m)) :
    ¬ Between f m ∨ ¬ Between g m := by
  by_cases hbf : Between f m
  · right
    intro hbg
    exact horder ⟨nonEar_forces_crossPreference f m hm hf hbf bf,
      nonEar_forces_crossPreference g m hm hg hbg bg⟩
  · exact Or.inl hbf

-- If both points are in the same horizontal half and lie in the critical
-- normalized x-cap, the stationary diagonal lower bound separates them
-- from all other clusters. These are squared Euclidean distances.
theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hp := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
    grind

theorem same_cap_close (R x y u v : Rat)
    (hR0 : 0 ≤ R) (hR3 : R ≤ 3)
    (hx : x*x ≤ 3/128) (hu : u*u ≤ 3/128)
    (hyv : (0 ≤ y ∧ y ≤ 1 ∧ 0 ≤ v ∧ v ≤ 1) ∨
           (-1 ≤ y ∧ y ≤ 0 ∧ -1 ≤ v ∧ v ≤ 0)) :
    R*(x-u)*(x-u)+(y-v)*(y-v) < 243/64 := by
  have hsum := sq_nonneg (x+u)
  have hd : (x-u)*(x-u) ≤ 3/32 := by grind
  have hnon := sq_nonneg (x-u)
  have ha := Rat.mul_nonneg (show 0 ≤ 3-R by grind) hnon
  have hb := Rat.mul_nonneg (show 0 ≤ 3/32-(x-u)*(x-u) by grind) (show 0 ≤ (3:Rat) by decide)
  have hd1 : 0 ≤ 1-(y-v) := by rcases hyv with h | h <;> grind
  have hd2 : 0 ≤ 1+(y-v) := by rcases hyv with h | h <;> grind
  have hc := Rat.mul_nonneg hd1 hd2
  grind

-- Polynomial cap inequality from the local-normal-minimum calculation.
theorem cap_bound (R u c : Rat)
    (h2 : 2 ≤ R) (h3 : R ≤ 3) (hu : 0 ≤ u) (hc : 0 ≤ c)
    (hU : u*(R*R-1) ≤ R*(R-2))
    (hC : c*(R+1)*(R+1) ≤ u*(R-2)*(R-2)) : c ≤ 3/128 := by
  have hp : 0 ≤ (3-R)*(5*R-1) := Rat.mul_nonneg (by grind) (by grind)
  have hU1 : 8*(R*(R-2)) ≤ 3*(R*R-1) := by grind
  have hD : 0 < R*R-1 := by
    have := Rat.mul_nonneg (show 0 ≤ R by grind) (show 0 ≤ R-2 by grind)
    grind
  have hu1 : u ≤ 3/8 := by
    by_cases hh : u ≤ 3/8
    · exact hh
    · have h := Rat.mul_pos (show 0 < u-3/8 by grind) hD
      grind
  have hq : 0 ≤ (3-R)*(5*R-7) := Rat.mul_nonneg (by grind) (by grind)
  have hsq : 16*(R-2)*(R-2) ≤ (R+1)*(R+1) := by
    have h := Rat.mul_nonneg (show 0 ≤ 3-R by grind) (show 0 ≤ 5*R-7 by grind)
    grind
  have hU2 := Rat.mul_nonneg hu (show 0 ≤ (R+1)*(R+1)-16*(R-2)*(R-2) by grind)
  have hU3 := Rat.mul_nonneg (show 0 ≤ 3/8-u by grind) (sq_nonneg (R+1))
  by_cases hh : c ≤ 3/128
  · exact hh
  · have hP : 0 < (R+1)*(R+1) := Rat.mul_pos (by grind) (by grind)
    have h := Rat.mul_pos (show 0 < c-3/128 by grind) hP
    grind

-- Combinatorial pigeonhole: three disjoint short pairs require three
-- distinct caps if any cross-pair endpoints have squared separation ≥ δ.
-- The Bool cap is upper/lower, not the identity of a particular vertex.
theorem three_caps_impossible (a b c : Bool)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem no_three_short_clusters {α : Type} (D : α → α → Rat)
    (cap : α → Bool) (a b c : α)
    (ha : ∀ x y, cap x = cap y → D x y < 243/64)
    (hab : 243/64 ≤ D a b) (hac : 243/64 ≤ D a c) (hbc : 243/64 ≤ D b c) : False := by
  apply three_caps_impossible (cap a) (cap b) (cap c)
  · intro h; have h' := ha a b h; grind
  · intro h; have h' := ha a c h; grind
  · intro h; have h' := ha b c h; grind

-- Direct extraction of a bracketed diagonal from the no-ear data.
-- The endpoint distances to both outside sites exceed or equal the witness.
theorem pair_bracket (f g : Nat → Rat) (m : Nat)
    (_hm : 3 ≤ m) (hf : f 1 < f m) (hg : g 1 < g m)
    (bf : ∃ j, 2 ≤ j ∧ j < m ∧ (f j ≤ f 1 ∨ f j ≤ f m))
    (bg : ∃ j, 2 ≤ j ∧ j < m ∧ (g j ≤ g 1 ∨ g j ≤ g m))
    (horder : ¬ (f 2 ≤ f m ∧ g 2 ≤ g m)) :
    (∃ j, 2 < j ∧ j < m ∧ f j ≤ f m ∧ f m < f 2) ∨
    (∃ j, 2 < j ∧ j < m ∧ g j ≤ g m ∧ g m < g 2) := by
  by_cases h : f 2 ≤ f m
  · right
    have h' : ¬ g 2 ≤ g m := fun h'' => horder ⟨h,h''⟩
    obtain ⟨j,hj,hjm,hb⟩ := bg
    have hw : g j ≤ g m := by grind
    refine ⟨j, ?_, hjm, hw, by grind⟩
    by_cases hj2 : j=2
    · subst j; contradiction
    · omega
  · left
    obtain ⟨j,hj,hjm,hb⟩ := bf
    have hw : f j ≤ f m := by grind
    refine ⟨j, ?_, hjm, hw, by grind⟩
    by_cases hj2 : j=2
    · subst j; contradiction
    · omega

-- Algebra behind the perpendicular-bisector order rule: the difference of
-- the squared distances is affine in a point on the normalized circle.
theorem bisector_affine (R a b c d x y : Rat) :
    (R*(x-a)*(x-a)+(y-b)*(y-b))-
      (R*(x-c)*(x-c)+(y-d)*(y-d)) =
    2*R*(c-a)*x+2*(d-b)*y+R*(a*a-c*c)+b*b-d*d := by grind

-- No nonzero quadratic can have three distinct roots. The analytic IVT and
-- circle intersection argument in the manuscript use this polynomial fact.
theorem quadratic_at_most_two (A B C x y z : Rat)
    (ha : A ≠ 0) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : A*x*x+B*x+C=0) (hy : A*y*y+B*y+C=0)
    (hz : A*z*z+B*z+C=0) : False := by
  have h1 : (x-y)*(A*(x+y)+B)=0 := by grind
  have h2 : (x-z)*(A*(x+z)+B)=0 := by grind
  have h3 : A*(x+y)+B=0 := by grind
  have h4 : A*(x+z)+B=0 := by grind
  have h5 : A*(y-z)=0 := by grind
  grind

-- Arc-length bounds: pi*sqrt(2)+(2/5)*sqrt(3) < 3*rho, using
-- pi<22/7, sqrt(2)<10/7, 5/3<sqrt(3)<7/4.
theorem cap_arc_constants : (2543:Nat)*8 < 45*490 := by decide

theorem stationary_cluster_constants : (440:Nat)*8 < 75*49 := by decide

-- Four long edges are split between opposite-cap arcs. Each cap-to-cap
-- arc has at most two long edges, hence exactly two on each. A shortest
-- diagonal cannot have this pattern: energy on a short parameter arc
-- forces two sides and equality, so the other arc is also short and
-- must have exactly two sides, violating n>=5.
theorem four_cluster_minDiagonal (n k l c d : Nat) (s t : Prop)
    (hn : 5 ≤ n) (hkl : k+l=n) (hc : c+d=4) (hc2 : c≤2) (hd2 : d≤2)
    (hst : s ∨ t)
    (hs : s → 2≤c → k=2 ∧ t)
    (ht : t → 2≤d → l=2 ∧ s) : False := by
  have hec : 2≤c := by omega
  have hed : 2≤d := by omega
  rcases hst with h | h
  · obtain ⟨hk,ht'⟩ := hs h hec
    obtain ⟨hl,_⟩ := ht ht' hed
    omega
  · obtain ⟨hl,hs'⟩ := ht h hed
    obtain ⟨hk,_⟩ := hs hs' hec
    omega

theorem four_cluster_single_long (c d : Nat) (h : c+d=4)
    (hc : c≤1) (hd : d≤2) : False := by omega

theorem remaining_size (n s : Nat) (hn : 5≤n) (hs : s≤2)
    (hclusters : n-s≤4) (hfour : n-s≠4) : n=5 ∧ s=2 := by omega

#print axioms peak_implies_between
#print axioms nonEar_forces_crossPreference
#print axioms short_pair_forces_valley
#print axioms same_cap_close
#print axioms cap_bound
#print axioms no_three_short_clusters
#print axioms pair_bracket
#print axioms bisector_affine
#print axioms quadratic_at_most_two
#print axioms cap_arc_constants
#print axioms stationary_cluster_constants
#print axioms four_cluster_minDiagonal
#print axioms four_cluster_single_long
#print axioms remaining_size

end EllipseShortPair9
