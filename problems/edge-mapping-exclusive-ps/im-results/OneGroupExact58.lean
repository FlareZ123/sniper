import Std

namespace OneGroupExact58

abbrev Adj (V : Type) := V → V → Prop
abbrev Hit (V : Type) := V → V → V → Prop

def CliqueAt {V : Type} (adj : Adj V) (hit : Hit V) (a : V) : Prop :=
  ∀ x y, adj a x → adj a y → x ≠ y → hit a x y ∨ hit a y x

def SymHit {V : Type} (hit : Hit V) : Prop :=
  ∀ a b c, hit a b c → hit b a c

-- A root incidence in a local K5 cannot hit an odd-budget leaf.
-- At that leaf the clique property forces a reciprocal, unless it
-- is not adjacent to the center (in which case the slot is missed).
theorem root_K5_no_odd_hit {V : Type} {adj : Adj V} {hit : Hit V}
    {v e a : V} (hs : SymHit hit) (hclique : CliqueAt adj hit a)
    (hav : adj a v) (hae : adj e a → adj a e) (hne : v ≠ e)
    (hunique : ¬ hit v a e)
    (hgood : ∀ x, hit e v x → adj e x ∧ ¬ hit e x v) : ¬ hit v e a := by
  intro h
  have h' := (hgood a (hs v e a h))
  rcases hclique v e hav (hae h'.1) hne with hv | he
  · exact hunique (hs a v e hv)
  · exact h'.2 (hs a e v he)

-- If two nonconflicting root leaves hit a common target, they cannot
-- both lie in local K5 groups: the target would have to belong to both.
theorem overlapping_images_not_two_groups {V : Type} {hit : Hit V}
    {e v w x : V} {G H : V → Prop}
    (hvg : G v) (hwh : H w) (hneq : v ≠ w)
    (hg : ∀ y, hit e v y → G y) (hh : ∀ y, hit e w y → H y)
    (hpartition : ∀ y, G y → H y → ∀ z, H z → G z)
    (hclique : ∀ y z, G y → G z → y ≠ z → hit e y z ∨ hit e z y)
    (hvx : hit e v x) (hwx : hit e w x)
    (hnvw : ¬ hit e v w) (hnwv : ¬ hit e w v) : False := by
  have hwg := hpartition x (hg x hvx) (hh x hwx) w hwh
  exact (hclique v w hvg hwg hneq).elim hnvw hnwv

-- A good arrival at an odd boundary forces a nonreciprocal hit of
-- the odd source by every even neighbor. Such a slot cannot be a
-- second-kind tag, hence that boundary leaf is not in that neighbor's K5.
theorem good_arrival_excludes_tag {V : Type} {adj : Adj V} {hit : Hit V}
    {a v e : V} (hc : CliqueAt adj hit a) (hav : adj a v)
    (hae : adj a e) (hne : v ≠ e) (hno : ¬ hit a v e)
    (htag : ∀ x, hit a e x → ¬ adj a x ∨ hit a x e) : False := by
  have hh : hit a e v := (hc v e hav hae hne).resolve_left hno
  exact (htag v hh).elim (fun h => h hav) hno

-- Classify the two incoming sources of a K5 root: any nonzero number
-- of odd incoming sources forces at least one untagged slot at such a
-- source, because the root has no outgoing odd hit and the two incoming
-- sources cannot both hit each other. The graph-to-count bridge is prose.
theorem two_source_charge (u et vt : Nat)
    (hu : u + et = 2) (hv : u > 0 → vt ≥ 1) : 2 ≤ 2*vt+et := by
  by_cases h : u = 0
  · omega
  · have := hv (by omega)
    omega

-- Fifteen graph-counting inequalities, proved in the manuscript.
-- B counts distinct root/branch wastes at even centers. I0 is the
-- isolated-root lower bound ignoring type m4; I1 includes type m4.
-- All hypotheses are linear natural-number counts; no floating-point
-- optimizer or unverified oracle is used in the proof.
theorem exact_certificate
    (n0 n1 n2 n3 n4 n5 m2 m3 m4 f h2 L D V X1 X2 Y J c Y0 Q Q0 A W Z HGR : Nat)
    (p g r C P I0 I1 B : Nat)
    (hp : p = m2+m3+m4)
    (hg : g = n0+n1+n2+n3+n4+n5+p)
    (hr : r = n1+2*n2+3*n3+4*n4+5*n5+2*m2+3*m3+4*m4)
    (hC : C = n2+3*n3+6*n4+10*n5+m2+3*m3+6*m4)
    (hP : P = m3+2*m4)
    (hI0 : I0 = n1+2*n2+2*n3+2*n4+2*m2+m3)
    (hI1 : I1 = I0+m4)
    (hB : B+C+Z = 2*r+J+Y0)
    (hpair : h2 ≤ p)
    (htag : V+2*r ≤ 8*D)
    (hbad : X1+2*X2+C+2*p ≤ 2*r)
    (hroot : 5*g ≤ 3*L+p+r+X1+X2+Y+c)
    (hc : c ≤ f)
    (hforest : 5*g+2*f ≤ 3*L+p+r+X1+X2+Y+J)
    (hrootV : 2*(X1+Y) ≤ V+2*h2)
    (hzero : 5*n0 ≤ Y0+c+3*L)
    (hdup : 2*Z ≤ P)
    (heven : 2*Q+A+W ≤ 10*D)
    (hdisj : V+2*r+B+2*Q0 ≤ 2*Q+W)
    (hi1 : 5*(I1+Z) ≤ Q+D+A)
    (hi2 : 5*(I0+P) ≤ Q+D+A+5*Z)
    (hi3 : 5*HGR ≤ Q+D+A+5*Z)
    (hk5 : 2*r+B+4*(Y+J) ≤ 2*V+W+2*HGR) :
    690*g+120*n2+150*n3+210*n4+60*n5+60*m2+44*J+30*Q0+12*Y0
      ≤ 414*L+690*D := by
  have hsum := Nat.add_le_add (Nat.mul_le_mul_left 60 hpair) (Nat.mul_le_mul_left 45 htag)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 60 hbad)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 74 hroot)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 92 hc)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 46 hforest)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 30 hrootV)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 18 hzero)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 60 hdup)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 30 heven)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 15 hdisj)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 6 hi1)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 18 hi2)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 6 hi3)
  have hsum := Nat.add_le_add hsum (Nat.mul_le_mul_left 15 hk5)
  clear hpair htag hbad hroot hc hforest hrootV hzero hdup heven hdisj hi1 hi2 hi3 hk5
  subst I1 I0 g p r C P
  omega

theorem one_group_exact (g L D H O K : Nat)
    (hg : 690*g ≤ 414*L+690*D)
    (hO : O = H+g) (hK : K = H+L+D) :
    O ≤ K ∧ 5*O+2*L ≤ 5*K := by omega

#print axioms root_K5_no_odd_hit
#print axioms overlapping_images_not_two_groups
#print axioms good_arrival_excludes_tag
#print axioms two_source_charge
#print axioms exact_certificate
#print axioms one_group_exact

end OneGroupExact58
