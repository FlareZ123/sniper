import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace BodyArithmetic16

def Near (l z : Int) : Prop := (-l ≤ z ∧ z ≤ -1) ∨ (1 ≤ z ∧ z ≤ l)
def EvenA (l z : Int) : Prop := Near l z ∨ z = l+4 ∨ z = -l-4
def OddA (l z : Int) : Prop := Near l z ∨ z = l+5 ∨ z = -l-5 ∨ z = 2*l+5
/-- Congruence within the one-wrap range needed for the following checks. -/
def EqC (h x y : Int) : Prop := x=y ∨ x=y+2*h ∨ x=y-2*h

/-- Every positive distance up to 2l is a difference of two near offsets. -/
theorem near_diff (l u : Int) (hl : 2≤l) (hu : 0≤u ∧ u≤2*l) :
    ∃ a b : Int, Near l a ∧ Near l b ∧ a-b=u := by
  by_cases hz : u=0
  · exact ⟨1,1,by unfold Near; omega,by unfold Near; omega,by omega⟩
  by_cases ho : u=1
  · exact ⟨2,1,by unfold Near; omega,by unfold Near; omega,by omega⟩
  by_cases hs : u≤l+1
  · exact ⟨u-1,-1,by unfold Near; omega,by unfold Near; omega,by omega⟩
  · exact ⟨l,l-u,by unfold Near; omega,by unfold Near; omega,by omega⟩

theorem even_diff_nonneg (l u : Int) (hl : 4≤l) (hu : 0≤u ∧ u≤2*l+4) :
    ∃ a b : Int, EvenA l a ∧ EvenA l b ∧ a-b=u := by
  by_cases h : u≤2*l
  · obtain ⟨a,b,ha,hb,hab⟩ := near_diff l u (by omega) ⟨hu.1,h⟩
    exact ⟨a,b,Or.inl ha,Or.inl hb,hab⟩
  · refine ⟨l+4,l+4-u,?_,?_,by omega⟩
    · unfold EvenA; omega
    · unfold EvenA Near; omega

theorem even_diff (l u : Int) (hl : 4≤l) (hu : -(2*l+4)≤u ∧ u≤2*l+4) :
    ∃ a b : Int, EvenA l a ∧ EvenA l b ∧ a-b=u := by
  by_cases h : 0≤u
  · exact even_diff_nonneg l u hl ⟨h,hu.2⟩
  · obtain ⟨a,b,ha,hb,hab⟩ := even_diff_nonneg l (-u) hl (by omega)
    exact ⟨b,a,hb,ha,by omega⟩

theorem odd_diff_nonneg (l u : Int) (hl : 5≤l) (hu : 0≤u ∧ u≤2*l+5) :
    ∃ a b : Int, OddA l a ∧ OddA l b ∧ a-b=u := by
  by_cases h : u≤2*l
  · obtain ⟨a,b,ha,hb,hab⟩ := near_diff l u (by omega) ⟨hu.1,h⟩
    exact ⟨a,b,Or.inl ha,Or.inl hb,hab⟩
  · refine ⟨l+5,l+5-u,?_,?_,by omega⟩
    · unfold OddA; omega
    · unfold OddA Near; omega

theorem odd_diff (l u : Int) (hl : 5≤l) (hu : -(2*l+5)≤u ∧ u≤2*l+5) :
    ∃ a b : Int, OddA l a ∧ OddA l b ∧ a-b=u := by
  by_cases h : 0≤u
  · exact odd_diff_nonneg l u hl ⟨h,hu.2⟩
  · obtain ⟨a,b,ha,hb,hab⟩ := odd_diff_nonneg l (-u) hl (by omega)
    exact ⟨b,a,hb,ha,by omega⟩

/-- Intersecting the even offset set with its translate by 2 leaves only
near offsets in the tighter signed interval. -/
theorem even_intersection (l z u : Int) (hl : 4≤l)
    (hz : EvenA l z) (hu : EvenA l u) (hzu : EqC (2*l+4) z (u+2)) :
    -l+2≤z ∧ z≤l := by
  unfold EvenA Near EqC at *
  omega

theorem even_no_triple (l z u v : Int) (hl : 4≤l)
    (hz : EvenA l z) (hu : EvenA l u) (hv : EvenA l v)
    (hzu : EqC (2*l+4) z (u+2)) (hzv : EqC (2*l+4) z (v+2*l+5)) : False := by
  have hi := even_intersection l z u hl hz hu hzu
  unfold EvenA Near at hv
  unfold EqC at hzv
  omega

/-- For odd degree, use the four explicit residues in A intersect (A+h+1). -/
theorem odd_intersection (l z v : Int) (hl : 5≤l)
    (hz : OddA l z) (hv : OddA l v) (hzv : EqC (2*l+5) z (v+2*l+6)) :
    z=1 ∨ z=1-l ∨ z= -l-5 ∨ z=2*l+5 := by
  unfold OddA Near EqC at *
  omega

theorem odd_no_triple (l z u v x : Int) (hl : 5≤l)
    (hx : x=l+2 ∨ x=l+3) (hz : OddA l z) (hu : OddA l u) (hv : OddA l v)
    (hzu : EqC (2*l+5) z (u+x)) (hzv : EqC (2*l+5) z (v+2*l+6)) : False := by
  have hi := odd_intersection l z v hl hz hv hzv
  unfold OddA Near at hu
  unfold EqC at hzu
  omega

theorem odd_mixed_triple (l : Int) (hl : 5≤l) : ∃ x : Int,
    (x=l+2 ∨ x=l+3) ∧ x%2=1 ∧ 0<x ∧ x<2*l+6 ∧ 2*l+6<4*l+10 := by
  by_cases hp : l%2=0
  · exact ⟨l+3,Or.inr rfl,by omega,by omega,by omega,by omega⟩
  · exact ⟨l+2,Or.inl rfl,by omega,by omega,by omega,by omega⟩

theorem even_mixed_triple (l : Int) (hl : 4≤l) :
    (2*l+5)%2=1 ∧ 0<2 ∧ (2:Int)<2*l+5 ∧ 2*l+5<4*l+8 := by omega

/-- Any cross-parity common-neighbour body in the paired-hub scheme
requires d≥8 by counting unordered opposite-half pairs. This is only a
limitation of the sufficient local hypothesis, not a global impossibility. -/
theorem no_small_cross_cover (d : Nat) (hd : 4≤d ∧ d≤7) :
    2*((d-4)*(d-4)/4) < d-2 := by
  have he : d=4 ∨ d=5 ∨ d=6 ∨ d=7 := by omega
  rcases he with rfl | rfl | rfl | rfl <;> decide

#print axioms near_diff
#print axioms even_diff
#print axioms odd_diff
#print axioms even_intersection
#print axioms even_no_triple
#print axioms odd_intersection
#print axioms odd_no_triple
#print axioms odd_mixed_triple
#print axioms even_mixed_triple
#print axioms no_small_cross_cover
end BodyArithmetic16
