import Std

namespace OneGroupWaste58

abbrev Adj (V : Type) := V → V → Prop
abbrev Hit (V : Type) := V → V → V → Prop

def CliqueAt {V : Type} (adj : Adj V) (hit : Hit V) (a : V) : Prop :=
  ∀ x y, adj a x → adj a y → x ≠ y → hit a x y ∨ hit a y x

def SymHit {V : Type} (hit : Hit V) : Prop :=
  ∀ a b c, hit a b c → hit b a c

def TwoSlots {V : Type} (hit : Hit V) : Prop :=
  ∀ a b x y z, x ≠ y → x ≠ z → y ≠ z →
    hit a b x → hit a b y → hit a b z → False

def Waste {V : Type} (adj : Adj V) (hit : Hit V) (a x y : V) : Prop :=
  ¬ adj a y ∨ (hit a x y ∧ hit a y x)

-- A unique hit at a regular-tournament root becomes a miss or reciprocal
-- at the other endpoint whenever its target has a one-group local graph.
theorem root_arc_waste {V : Type} {adj : Adj V} {hit : Hit V}
    {v e a : V} (hs : SymHit hit) (hclique : CliqueAt adj hit a)
    (hav : adj a v) (hae : adj e a → adj a e) (hne : v ≠ e)
    (hhit : hit v e a) (hunique : ¬hit v a e) :
    Waste adj hit e v a := by
  by_cases h : adj e a
  · right
    refine ⟨hs v e a hhit, ?_⟩
    rcases hclique v e hav (hae h) hne with hv | he
    · exact False.elim (hunique (hs a v e hv))
    · exact hs a e v he
  · exact Or.inl h

-- At a boundary, a good arrival with an odd source and no even image
-- forces a nonreciprocal hit of its source by the even neighbor's edge.
theorem good_arrival_hit {V : Type} {adj : Adj V} {hit : Hit V}
    {a x e : V} (h : CliqueAt adj hit a) (hx : adj a x)
    (he : adj a e) (hne : x ≠ e) (hno : ¬ hit a x e) :
    hit a e x ∧ ¬ hit a x e := by
  rcases h x e hx he hne with hh | hh
  · exact False.elim (hno hh)
  · exact ⟨hh,hno⟩

-- An image of an incoming source that hits the fourth (odd) neighbor c
-- forces a reverse hit on that source: uniqueness is at the source,
-- not at the boundary center.  If it does not hit c, the boundary
-- clique forces the same conclusion directly.
theorem fourth_odd_hits_source {V : Type} {adj : Adj V} {hit : Hit V}
    {a x c : V} (hs : SymHit hit) (ha : CliqueAt adj hit a)
    (hc : CliqueAt adj hit c) (hax : adj a x) (hac : adj a c)
    (hca : adj c a) (hne : x ≠ c) (hxa : x ≠ a)
    (hcontained : hit a x c → adj c x)
    (hunique : hit a x c → ¬ hit x c a) : hit a c x := by
  rcases ha x c hax hac hne with hx | hx
  · rcases hc x a (hcontained hx) hca hxa with hc1 | hc2
    · exact False.elim (hunique hx (hs c x a hc1))
    · exact hs c a x hc2
  · exact hx

-- If both arrivals have no even image, the even source must hit both.
-- A fourth even neighbor would have to hit both as well and cannot
-- conflict with the first even neighbor.  A fourth odd neighbor has
-- to hit both (previous lemma) and the even neighbor too, impossible.
theorem no_double_good {V : Type} {adj : Adj V} {hit : Hit V}
    {a x y e c : V} (hs : SymHit hit) (htwo : TwoSlots hit)
    (ha : CliqueAt adj hit a)
    (hax : adj a x) (hay : adj a y) (hae : adj a e) (hac : adj a c)
    (hxy : x ≠ y) (hxe : x ≠ e) (hye : y ≠ e)
    (hxc : x ≠ c) (hyc : y ≠ c) (hec : e ≠ c)
    (hxa : x ≠ a) (hya : y ≠ a)
    (hnxe : ¬hit a x e) (hnye : ¬hit a y e)
    (hcase : (¬hit a x c ∧ ¬hit a y c) ∨
      (CliqueAt adj hit c ∧ adj c a ∧
       (hit a x c → adj c x) ∧ (hit a y c → adj c y) ∧
       (hit a x c → ¬hit x c a) ∧ (hit a y c → ¬hit y c a))) : False := by
  have hex := (good_arrival_hit ha hax hae hxe hnxe).1
  have hey := (good_arrival_hit ha hay hae hye hnye).1
  have hecno : ¬hit a e c := fun hc => htwo a e x y c hxy hxc hyc hex hey hc
  have hce : hit a c e := by
    rcases ha e c hae hac hec with hh | hh
    · exact False.elim (hecno hh)
    · exact hh
  have hcx : hit a c x := by
    rcases hcase with hn | ho
    · exact (good_arrival_hit ha hax hac hxc hn.1).1
    · exact fourth_odd_hits_source hs ha ho.1 hax hac ho.2.1 hxc hxa
        ho.2.2.1 ho.2.2.2.2.1
  have hcy : hit a c y := by
    rcases hcase with hn | ho
    · exact (good_arrival_hit ha hay hac hyc hn.2).1
    · exact fourth_odd_hits_source hs ha ho.1 hay hac ho.2.1 hyc hya
        ho.2.2.2.1 ho.2.2.2.2.2
  exact htwo a c x y e hxy hxe hye hcx hcy hce

-- Roots n_i are single and m_i paired, classified by i even neighbors.
-- V is untagged slots at nonroot one-group vertices, X1/X2 are boundary
-- root arrivals with one/two even image endpoints, Y/J good arrivals
-- from roots/clean typed branches. D is the even deficit.
-- This is the exact integer scalar certificate, including the half
-- weight for root-root reciprocals at even centers.
theorem ratio_certificate
    (n0 n1 n2 n3 n4 n5 m2 m3 m4 f h0 h1 h2 low L D V X1 X2 Y J : Nat)
    (p g r C P H K O : Nat)
    (hp : p = m2+m3+m4)
    (hg : g = n0+n1+n2+n3+n4+n5+p)
    (hr : r = n1+2*n2+3*n3+4*n4+5*n5+2*m2+3*m3+4*m4)
    (hC : C = n2+3*n3+6*n4+10*n5+m2+3*m3+6*m4)
    (hP : P = m3+2*m4)
    (hH : H = h0+h1+h2+low) (hK : K = H+L+D) (hO : O=H+g)
    (hgtag : 10*g+3*h0+3*h1+2*h2+4*low+C ≤ 5*K+2*r)
    (hpair : 2*h2 ≤ 2*m2+m3)
    (htag : V+2*r ≤ 8*D)
    (hbad : X1+2*X2+C+2*p ≤ 2*r)
    (hforest : 5*g+2*f ≤ 3*L+p+r+X1+X2+Y+J)
    (hgood : 2*(Y+J) ≤ V)
    (htwoV : X1+Y+J ≤ V)
    (hrootV : 2*(X1+Y) ≤ V+2*h2)
    (hwaste : 4*r+2*J ≤ 2*C+P+4*D) :
    90*O+2*n1+4*n2+6*n3+8*n4+10*n5+28*f+2*low+42*L+2*X2+6*J ≤ 94*K := by
  have hsum := (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left 2 hgtag) (Nat.mul_le_mul_left 3 hpair)) (Nat.mul_le_mul_left 8 htag)) (Nat.mul_le_mul_left 8 hbad)) (Nat.mul_le_mul_left 14 hforest)) (Nat.mul_le_mul_left 4 hgood)) (Nat.mul_le_mul_left 2 htwoV)) (Nat.mul_le_mul_left 2 hrootV)) (Nat.mul_le_mul_left 5 hwaste))
  clear hgtag hpair htag hbad hforest hgood htwoV hrootV hwaste
  subst K O H g p r C P
  omega

theorem deficit_certificate
    (n0 n1 n2 n3 n4 n5 m2 m3 m4 f h2 L D V X1 X2 Y J c : Nat)
    (p g r C P : Nat)
    (hp : p = m2+m3+m4)
    (hg : g = n0+n1+n2+n3+n4+n5+p)
    (hr : r = n1+2*n2+3*n3+4*n4+5*n5+2*m2+3*m3+4*m4)
    (hC : C = n2+3*n3+6*n4+10*n5+m2+3*m3+6*m4)
    (hP : P = m3+2*m4)
    (hpair : 2*h2 ≤ 2*m2+m3)
    (htag : V+2*r ≤ 8*D)
    (hbad : X1+2*X2+C+2*p ≤ 2*r)
    (hroot : 5*g ≤ p+r+X1+X2+Y+c+3*L)
    (hc : c ≤ f)
    (hforest : 5*g+2*f ≤ 3*L+p+r+X1+X2+Y+J)
    (hgood : 2*(Y+J) ≤ V)
    (hone : X1+3*(Y+J) ≤ 2*V)
    (hrootV : 2*(X1+Y) ≤ V+2*h2)
    (hwaste : 4*r+2*J ≤ 2*C+P+4*D) :
    90*g+2*n1+4*n2+6*n3+8*n4+10*n5+2*X2+16*J ≤ 54*L+100*D := by
  have hsum := (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left 3 hpair) (Nat.mul_le_mul_left 10 htag)) (Nat.mul_le_mul_left 10 hbad)) (Nat.mul_le_mul_left 12 hroot)) (Nat.mul_le_mul_left 12 hc)) (Nat.mul_le_mul_left 6 hforest)) (Nat.mul_le_mul_left 3 hgood)) (Nat.mul_le_mul_left 2 hone)) (Nat.mul_le_mul_left 3 hrootV)) (Nat.mul_le_mul_left 5 hwaste))
  clear hpair htag hbad hroot hc hforest hgood hone hrootV hwaste
  subst g p r C P
  omega

theorem exact_through_seventeen (K O H g L D : Nat)
    (hK : K = H+L+D) (hO : O = H+g)
    (hpar : K % 2 = O % 2) (hbound : 90*g ≤ 54*L+100*D)
    (hsmall : D ≤ 17) : O ≤ K := by omega

#print axioms root_arc_waste
#print axioms good_arrival_hit
#print axioms fourth_odd_hits_source
#print axioms no_double_good
#print axioms ratio_certificate
#print axioms deficit_certificate
#print axioms exact_through_seventeen

end OneGroupWaste58
