import Std

set_option warningAsError true

namespace BentSeam15

def sumPrefix (f : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => sumPrefix f k + f k

def mass (l b r x : Nat → Int) (j : Nat) : Int :=
  2*x j*(b (j+1)-b j) - (b (j+1)-r (j+1))*(b (j+1)-r (j+1)) -
  (l j-b j)*(l j-b j)

def squareSecond (l b r : Nat → Int) (j : Nat) : Int :=
  l j*l j-2*b j*b j+r j*r j

-- Exact identity behind the cancellation of all lower internal clips.
theorem square_second (l b r : Int) :
    l*l-2*b*b+r*r = 2*b*(l-2*b+r)+(l-b)*(l-b)+(b-r)*(b-r) := by grind

-- Arbitrary finite number of rows: no finite-height search is used here.
theorem prefix_mass (l b r x : Nat → Int) (hl : l 0=0) (hb : b 0=0)
    ( _hr : r 0=0) (kin : ∀ j, x (j+1)-x j=l (j+1)-2*b (j+1)+r (j+1))
    (a : Nat) :
    sumPrefix (mass l b r x) (a+1) =
      2*x a*b (a+1)-(b (a+1)-r (a+1))*(b (a+1)-r (a+1))-
      sumPrefix (fun j => squareSecond l b r (j+1)) a := by
  induction a with
  | zero => simp [sumPrefix, mass, hl, hb]
  | succ a ih =>
    simp only [sumPrefix] at *
    -- Use the induction hypothesis before expanding the new summand.
    have h := kin a
    unfold mass squareSecond at *
    grind

theorem prefix_add (f g : Nat → Int) (a : Nat) :
    sumPrefix (fun j => f j+g j) a = sumPrefix f a+sumPrefix g a := by
  induction a with
  | zero => rfl
  | succ a ih => simp only [sumPrefix, ih]; omega

theorem partial_cap_reindex (B z oldSum shiftSum S part : Int)
    (hB : B=z*z+oldSum) (hP : part=S-shiftSum) :
    B-part=z*z+(oldSum+shiftSum)-S := by omega

theorem seam_lower_bound (K x q c p Y : Int) (hK : K=2*x*Y-c*c-p*p)
    (hq : Y≤q) (hx : 0≤x) : K≤2*x*q-c*c := by
  have h := Int.mul_nonneg hx (show 0≤q-Y by omega)
  have hp : 0≤p*p := by
    by_cases hh : 0≤p
    · exact Int.mul_nonneg hh hh
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hh : 0≤2*(x*q)-2*(x*Y) := by grind
  grind

theorem mass_seam (x ql qa qa' c c' p : Int) (hc : qa-qa'=c) :
    (2*x*(qa-ql)-c*c-p*p) - (2*x*(qa'-ql)-c'*c'-p*p) =
      2*x*c+c'*c'-c*c := by grind

theorem width_seam (l b r x y y' : Int) (h : l-2*b+r=x-y) :
    l-2*b+r = x-y'+(y'-y) := by omega

theorem cap_obstruction (A E B B' S z sum : Int)
    (hB : B=z*z+sum) (hB' : B'=z*z+sum-S)
    (hS : A≤S) (hE : E<A) : E<B-B' := by omega

theorem fixture_equal_mass :
    2*(30:Int)*100-25*25=5375 ∧
    2*(36:Int)*75-5*5=5375 ∧
    2*(40:Int)*75-25*25=5375 ∧
    2*(40:Int)*70-15*15=5375 ∧
    2*(40:Int)*100-25*25=7375 ∧
    (131:Int)-2*100+75-(36-40)=10 := by decide

#print axioms square_second
#print axioms prefix_mass
#print axioms prefix_add
#print axioms partial_cap_reindex
#print axioms seam_lower_bound
#print axioms mass_seam
#print axioms width_seam
#print axioms cap_obstruction
#print axioms fixture_equal_mass
end BentSeam15
