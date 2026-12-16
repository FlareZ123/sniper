import Lean
namespace PolynomialLattice15
set_option maxHeartbeats 200000

def floorAlpha (L e : Int) : Int := max 0 (L-e)
def level (L e : Int) : Int := e+2*floorAlpha L e

def Pair (E L e f : Int) : Prop := level L e ≤ E ∧ level L f ≤ E ∧ e%2=f%2

def Triple (E L e f g : Int) : Prop :=
    level L e ≤ E ∧ level L f ≤ E ∧ level L g ≤ E ∧ e%2=f%2 ∧ f%2=g%2

theorem lower_level (L e a : Int) (ha : 0≤a) (hs : L≤e+a) : level L e ≤ e+2*a := by
  unfold level floorAlpha
  omega

theorem minimum_level (E e f g a b c m : Int)
    (he : e≤E) (hf : f≤E) (hg : g≤E)
    (hp : a=0 ∨ b=0 ∨ c=0)
    (hm1 : m≤e+2*a) (hm2 : m≤f+2*b) (hm3 : m≤g+2*c) : m≤E := by omega

theorem pair_necessary (E L e f a b m : Int)
    (ha : 0≤a) (hb : 0≤b) (hsa : L≤e+a) (hsb : L≤f+b)
    (hm1 : e+2*a=m) (hm2 : f+2*b=m) (hm : m≤E) : Pair E L e f := by
  unfold Pair
  have h1 := lower_level L e a ha hsa
  have h2 := lower_level L f b hb hsb
  omega

theorem two_pairs_force_triple (E L e f g : Int) :
    (Pair E L e f ∧ Pair E L e g) ∨
    (Pair E L e f ∧ Pair E L f g) ∨
    (Pair E L e g ∧ Pair E L f g) → Triple E L e f g := by
  unfold Pair Triple
  omega

theorem triple_construct (E L e f g : Int)
    (_hL : 0≤L) (_he : 0≤e) (_hf : 0≤f) (_hg : 0≤g)
    (hE : E=max e (max f g)) (h : Triple E L e f g) :
    ∃ a b c : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ (a=0 ∨ b=0 ∨ c=0) ∧
      L≤e+a ∧ L≤f+b ∧ L≤g+c ∧
      e+2*a=E ∧ f+2*b=E ∧ g+2*c=E := by
  unfold Triple level floorAlpha at h
  refine ⟨(E-e)/2,(E-f)/2,(E-g)/2,?_⟩
  omega

theorem pair_construct (E L e f g : Int)
    (hL : 0≤L) (_he : 0≤e) (_hf : 0≤f) (hg : 0≤g)
    (hE : E=max e (max f g)) (hLE : L≤E)
    (h : Pair E L e f) (hn : ¬ Triple E L e f g) :
    ∃ a b c m : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ (a=0 ∨ b=0 ∨ c=0) ∧
      L≤e+a ∧ L≤f+b ∧ L≤g+c ∧
      e+2*a=m ∧ f+2*b=m ∧ m<g+2*c := by
  let m := max (level L e) (level L f)
  have hmE : m≤E := by unfold Pair at h; dsimp [m]; omega
  have hme : e≤m := by dsimp [m,level,floorAlpha]; omega
  have hmf : f≤m := by dsimp [m,level,floorAlpha]; omega
  have hpar : m%2=e%2 ∧ m%2=f%2 := by unfold Pair at h; dsimp [m,level,floorAlpha]; omega
  have hse : L≤e+(m-e)/2 := by dsimp [m,level,floorAlpha] at *; omega
  have hsf : L≤f+(m-f)/2 := by dsimp [m,level,floorAlpha] at *; omega
  by_cases hGE : g=E
  · have hmG : m<g := by
      by_cases hc : m<g
      · exact hc
      exfalso
      have hmEq : m=g := by omega
      have hLev : level L g≤E := by dsimp [level,floorAlpha]; omega
      apply hn
      unfold Triple Pair at *
      omega
    refine ⟨(m-e)/2,(m-f)/2,0,m,?_⟩
    omega
  · have hmax : e=E ∨ f=E := by omega
    have hEq : m=E := by omega
    refine ⟨(m-e)/2,(m-f)/2,E+L+1,m,?_⟩
    omega

-- All polynomial identities in the local-to-global lattice argument use this
-- ring identity, specialized here to arbitrary integers.
theorem cross_norm (c d e a b z u v w : Int) :
  c*(d*b*w-e*z*v)^2+d*(e*z*u-c*a*w)^2+e*(c*a*v-d*b*u)^2
    + c*d*e*(a*u+b*v+z*w)^2 =
  (c*a^2+d*b^2+e*z^2)*(d*e*u^2+e*c*v^2+c*d*w^2) := by grind

#print axioms lower_level
#print axioms minimum_level
#print axioms pair_necessary
#print axioms two_pairs_force_triple
#print axioms triple_construct
#print axioms pair_construct
#print axioms cross_norm
end PolynomialLattice15
