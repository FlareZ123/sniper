import Std

namespace BipartiteEdgeMetric27

-- All geometric heights and profile coordinates are doubled integers.
-- An actual edge midpoint in the bipartite height-labelled graph is odd.
theorem midpoint_height (h u q : Int) (hu : u=h+1 ∨ u=h-1) (hq : q=h+u) :
    q % 2 = 1 := by omega

theorem edge_distance_conversion (du dv : Int) :
    min (2*du+1) (2*dv+1) = 2*min du dv+1 := by omega

theorem integer_shadow_not_midpoint (q T w : Int) (odd : q%2=1) :
    q ≠ 2*(T+w) := by omega

-- Same-root distinct depths and cross-root penalties are accounted for in prose.
-- At two exposed hair roots with the same normalized profile, their midpoints
-- at depths 2*u+1 and 1 have the same doubled total height.
theorem hair_witness (p q u W : Int)
    (hu : 1≤u ∧ u<W) (hq : q=p+u) :
    1≤2*u+1 ∧ 2*u+1≤2*W-1 ∧ (2*u+1)%2=1 ∧
    2*p+(2*u+1)=2*q+1 := by omega

theorem sign_zero_midpoints (a : Int) :
    max (2*a+1) (2*a) = max (2*a) (2*a+1) := by omega

theorem sign_negative_roots (a Hs u : Int) (hu : u>0) (hh : Hs>a) :
    max (2*a) (2*Hs+2*u) = max (2*(Hs+u)) (2*a+2*u) := by omega

theorem sign_added_hair_distinct (a Hs w p q : Int)
    (hw : w>0) (hp : p>Hs) (hh : Hs>a+w) :
    max (2*p) (2*a-2*w) ≠ max (2*a) (2*Hs-2*w) ∧
    (q>Hs → (max (2*p) (2*a-2*w)=max (2*q) (2*a-2*w) ↔ p=q)) := by omega

theorem sign_added_no_core_midpoint (a p w q : Int)
    (hp : p>a) (hw : w>0) (odd : q%2=1) :
    max (2*p) (2*a-2*w) ≠ max q (2*a-2*w) ∧
    max (2*p) (2*a-2*w) ≠ max (2*a) (q-2*w) := by omega

theorem sign_added_no_vertex_shadow_within_one (a p w q : Int)
    (hp : p>a) (hw : w≥2) (hq : p<q ∧ q≤p+1) :
    max p (a-w) ≠ max q (a-w) ∧ max p (a-w) ≠ max a (q-w) := by omega

theorem pair_midpoint_shadow (a T d wi wj q : Int)
    (ht : T>a) (hd : d>0) :
    (max (2*a) (q-2*wi)=2*(T+d) ∧ max (2*a) (q-2*wj)=2*T) ↔
    (d=wj-wi ∧ q=2*(T+wj)) := by omega

theorem pair_no_core_midpoint (a T d wi wj q : Int)
    (ht : T>a) (hd : d>0) (odd : q%2=1) :
    ¬(max (2*a) (q-2*wi)=2*(T+d) ∧ max (2*a) (q-2*wj)=2*T) := by omega

theorem pair_q_strict_first (a T t wi : Int)
    (ht : T>a) (hw : wi<t) :
    max (2*a) (2*(T+t)-2*wi) = 2*(T+t-wi) := by omega

theorem pair_q_distinct (a T ti tj wi : Int)
    (ht : T>a) (hw : wi<ti ∧ wi<tj) (hne : ti≠tj) :
    max (2*a) (2*(T+ti)-2*wi) ≠ max (2*a) (2*(T+tj)-2*wi) := by omega

theorem pair_q_no_higher_stem (a T t wi q : Int)
    (ht : T>a) (hw : wi<t) (hq : q>2*(T+t)) :
    max (2*a) (q-2*wi) > max (2*a) (2*(T+t)-2*wi) := by omega

theorem pair_q_no_upper_arm (a T t U wi q : Int)
    (ht : T>a) (hw : wi<t) (hu : U>T+t) (hq : q≥2*U) :
    max (2*a) (2*U-2*wi) > max (2*a) (2*(T+t)-2*wi) ∧
    max (2*a) (q-2*wi) > max (2*a) (2*(T+t)-2*wi) := by omega

theorem pair_q_below_own_height (a T t wi wj q : Int)
    (ht : T>a) (hp : t>0) (hwi : wi>0) (hwj : wj>0) (hq : q≥2*(T+t)) :
    max (2*a) (2*(T+t)-2*wi)<q ∧ max (2*a) (2*(T+t)-2*wj)<q := by omega

theorem new_hair_confinement (a W K Hs T p l q : Int)
    (hk : K=a+2*W+4) (hs : Hs=a+W+1) (ht : T=a+1)
    (hw : W≥2)
    (sites : (p≤Hs ∧ l≤W) ∨ (p≤Hs+W-1 ∧ l≤1) ∨ (p≤T+W ∧ l≤1))
    (hq : q≤2*(p+l)) : q<2*K := by omega

#print axioms midpoint_height
#print axioms edge_distance_conversion
#print axioms integer_shadow_not_midpoint
#print axioms hair_witness
#print axioms sign_zero_midpoints
#print axioms sign_negative_roots
#print axioms sign_added_hair_distinct
#print axioms sign_added_no_core_midpoint
#print axioms sign_added_no_vertex_shadow_within_one
#print axioms pair_midpoint_shadow
#print axioms pair_no_core_midpoint
#print axioms pair_q_strict_first
#print axioms pair_q_distinct
#print axioms pair_q_no_higher_stem
#print axioms pair_q_no_upper_arm
#print axioms pair_q_below_own_height
#print axioms new_hair_confinement
end BipartiteEdgeMetric27
