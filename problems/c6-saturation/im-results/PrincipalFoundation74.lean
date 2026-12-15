import Std

namespace PrincipalFoundation74

universe u
variable {V : Type u}

def P3 (E : V -> V -> Prop) (a b : V) : Prop :=
  exists x y, E a x /\ E x y /\ E y b /\ [a,x,y,b].Nodup

def P4 (E : V -> V -> Prop) (a b : V) : Prop :=
  exists x y z, E a x /\ E x y /\ E y z /\ E z b /\ [a,x,y,z,b].Nodup

def C6Free (E : V -> V -> Prop) : Prop :=
  forall a b c d e f, [a,b,c,d,e,f].Nodup ->
    E a b -> E b c -> E c d -> E d e -> E e f -> E f a -> False

variable {E : V -> V -> Prop}
variable (sym : forall a b, E a b -> E b a) (free : C6Free E)

-- Common neighbor rule, stated directly for actual simple paths.
include sym free in
theorem common_in_four (a b x y z q : V)
    (ha : E a x) (hb : E x y) (hc : E y z) (hd : E z b)
    (hn : [a,x,y,z,b].Nodup)
    (hqa : E a q) (hqb : E q b) (haneq : q ≠ a) (hbneq : q ≠ b) :
    q = x \/ q = y \/ q = z := by
  classical
  by_cases h : q = x \/ q = y \/ q = z
  · exact h
  exfalso
  apply free a x y z b q
  · simp [List.nodup_cons] at hn ⊢
    grind
  · exact ha
  · exact hb
  · exact hc
  · exact hd
  · exact sym _ _ hqb
  · exact sym _ _ hqa

-- Two nonadjacent common neighbors must occupy the first and third
-- interior positions.  The middle vertex must be a NEW common neighbor.
-- This is exactly the same-hue leafed-double obstruction; no assumption
-- on monochromatic marked edges occurs.
include sym free in
theorem double_same_hue_no_four (a b D h : V)
    (hD1 : E a D) (hD2 : E D b) (hh1 : E a h) (hh2 : E h b)
    (hD : D ≠ a /\ D ≠ b) (hh : h ≠ a /\ h ≠ b)
    (hDh : D ≠ h) (hno : Not (E D h))
    (hports : forall m, E D m -> E h m -> m = a \/ m = b) :
    Not (P4 E a b) := by
  rintro ⟨x,y,z,hax,hxy,hyz,hzb,hn⟩
  have iD := common_in_four sym free a b x y z D hax hxy hyz hzb hn hD1 hD2 hD.1 hD.2
  have ih := common_in_four sym free a b x y z h hax hxy hyz hzb hn hh1 hh2 hh.1 hh.2
  simp [List.nodup_cons] at hn
  rcases iD with hd | hd | hd <;> rcases ih with hj | hj | hj
  all_goals grind

-- A pair of pendant regular B supports with one mark each and a
-- common high-C neighbor must have a marked edge between the labels.
include sym in
theorem pendant_pair_mark_edge (x y H a b : V)
    (hx : forall z, E x z -> z = H \/ z = a)
    (hy : forall z, E y z -> z = H \/ z = b)
    (hHa : Not (E H a)) (hHb : Not (E H b))
    (hp : P3 E x y) : E a b /\ a ≠ b := by
  obtain ⟨p,q,hxp,hpq,hqy,hn⟩ := hp
  have i := hx p hxp
  have j := hy q (sym _ _ hqy)
  simp [List.nodup_cons] at hn
  have hqp := sym _ _ hpq
  rcases i with i | i <;> rcases j with j | j <;> grind

-- If H has only these two B neighbors, any common neighbor of H and
-- either singleton mark is one of the two B supports.  This condition
-- also allows arbitrary C neighbors at H, since C cannot meet marks.
-- A required four-path between the two supports then cannot exist,
-- independently of the hues of the marks.
include sym free in
theorem two_regular_pendants_no_four (x y H a b : V)
    (hx : forall z, E x z -> z = H \/ z = a)
    (hy : forall z, E y z -> z = H \/ z = b)
    (hxh : E x H) (hhy : E H y) (hH : H ≠ x /\ H ≠ y)
    (_hHa : Not (E H a)) (hHb : Not (E H b))
    (hca : forall z, E H z -> E z a -> z = x \/ z = y)
    (hcb : forall z, E H z -> E z b -> z = x \/ z = y) :
    Not (P4 E x y) := by
  rintro ⟨p,q,r,hxp,hpq,hqr,hry,hn⟩
  have iH := common_in_four sym free x y p q r H hxp hpq hqr hry hn hxh hhy hH.1 hH.2
  have i := hx p hxp
  have j := hy r (sym _ _ hry)
  simp [List.nodup_cons] at hn
  rcases iH with ih | ih | ih <;> rcases i with ip | ip <;> rcases j with ir | ir
  all_goals grind

-- If the two singleton marks share a hub, their forced edge witness
-- and pendant geometry cannot coexist with C6-freeness.
include free in
theorem pendant_pair_same_hue_impossible (x y H a b h : V)
    (hax : E a x) (hxH : E x H) (hHy : E H y) (hyb : E y b)
    (hbh : E b h) (hha : E h a) (hn : [a,x,H,y,b,h].Nodup) : False :=
  free a x H y b h hn hax hxH hHy hyb hbh hha

-- The three-pendant all-singleton high-C case would require three
-- pairwise opposite hub hues, impossible for two hubs.
theorem three_opposite_hues (a b c : Bool) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) : False := by
  cases a <;> cases b <;> cases c <;> simp_all

-- A high-C vertex H has exactly three B neighbors x,y,D; x and y
-- are regular singletons at distinct marks a,b, D is a regular double.
-- The four-path from x to D must contain H, and it forces the OTHER
-- singleton mark b to be a port of D.  The symmetric path forces a;
-- then a-x-H-y-b-D-a is a six-cycle.
include sym free in
theorem high_three_force_other_port (x y D H a b : V)
    (hx : forall z, E x z -> z = H \/ z = a)
    (hy : forall z, E y z -> z = H \/ z = b)
    (hHn : forall z, E H z -> z = x \/ z = y \/ z = D)
    (hxh : E x H) (hhD : E H D) (hH : H ≠ x /\ H ≠ D)
    (hHa : Not (E H a)) (_hHb : Not (E H b))
    (hab : a ≠ b) (hp : P4 E x D) : E b D := by
  obtain ⟨p,q,r,hxp,hpq,hqr,hrD,hn⟩ := hp
  have ih := common_in_four sym free x D p q r H hxp hpq hqr hrD hn hxh hhD hH.1 hH.2
  have ip := hx p hxp
  simp [List.nodup_cons] at hn
  rcases ih with ih | ih | ih <;> rcases ip with ip | ip
  all_goals grind

-- Scalar reserve: a cheap weight-five anchor forces at least one
-- extra port and one resource merge. A weight-six anchor with V=1
-- has no extra resources, and higher weights cannot have V=1.
theorem anchor_reserve (w X Y Z V : Nat)
    (hw : 5 ≤ w) (hv : V + 5 = w + X + Y + Z)
    (hcheap : w = 5 -> 1 ≤ X /\ 1 ≤ Z) :
    1 ≤ V /\ (V = 1 -> w = 6 /\ X = 0 /\ Y = 0 /\ Z = 0) := by
  have hs : w = 5 \/ 6 ≤ w := by omega
  rcases hs with h | h
  · obtain ⟨hx,hz⟩ := hcheap h
    omega
  · omega

-- If B=0 and there is a connector charge, ordinary triple payment
-- spends X>=1 and isolation failure spends Z>=1.  Under V<=2 the
-- sole possible anchor/resource budget is w=5, X=Z=1, Y=0, V=2.
theorem ordinary_charge_budget (w X Y Z V : Nat)
    (hw : 5 ≤ w) (hv : V + 5 = w + X + Y + Z)
    (hx : 1 ≤ X) (hz : 1 ≤ Z) (hV : V ≤ 2) :
    w = 5 /\ X = 1 /\ Y = 0 /\ Z = 1 /\ V = 2 := by omega

-- Principal bad budgets after neutral multiplicity and reserve.
theorem three_principal_budgets (B V Q K eps N : Nat)
    (hV : 1 ≤ V) (he : eps ≤ 2) (hN : N ≤ 1)
    (hbad : B + V + Q + K + 1 ≤ eps + N) :
    (V = 1 /\ B = 0) \/
    (V = 1 /\ B = 1 /\ eps = 2 /\ N = 1 /\ Q = 0 /\ K = 0) \/
    (V = 2 /\ B = 0 /\ eps = 2 /\ N = 1 /\ Q = 0 /\ K = 0) := by omega

-- Once every ordinary charged double is ruled out, a single
-- positive connector carrying a charge has the same four candidates
-- as in the peripheral proof, with no global order assumption.
theorem positive_candidates (r s t h : Nat)
    (hpay : r+s+t = h+2) (hactive : 2*h ≤ s) (ht : 1 ≤ t) :
    (r=0 /\ s=0 /\ t=2 /\ h=0) \/
    (r=1 /\ s=0 /\ t=1 /\ h=0) \/
    (r=0 /\ s=1 /\ t=1 /\ h=0) \/
    (r=0 /\ s=2 /\ t=1 /\ h=1) := by omega

#print axioms common_in_four
#print axioms double_same_hue_no_four
#print axioms pendant_pair_mark_edge
#print axioms two_regular_pendants_no_four
#print axioms pendant_pair_same_hue_impossible
#print axioms three_opposite_hues
#print axioms high_three_force_other_port
#print axioms anchor_reserve
#print axioms ordinary_charge_budget
#print axioms three_principal_budgets
#print axioms positive_candidates

end PrincipalFoundation74
