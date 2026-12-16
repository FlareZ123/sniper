import Lean

namespace PillaiLattice

theorem terminalIdentity (A B c x y : Int)
    (he : B*(2*x-1)*(2*y-1)+1 = c*A*x*y) :
    (4*B-c*A)*x*y = 2*B*(x+y)-B-1 := by
  grind

theorem halfsumIdentity (A B c d H x y t : Int)
    (hd : 2*d = 4*B-c*A) (hh : 2*H = B+1)
    (hs : x+y = 2*t)
    (he : B*(2*x-1)*(2*y-1)+1 = c*A*x*y) :
    d*x*y = 2*B*t-H := by
  have h := terminalIdentity A B c x y he
  have h1 := congrArg (fun z : Int => z*x*y) hd
  have h2 := congrArg (fun z : Int => 2*B*z) hs
  grind

/-- The progression for the half-sum when Q is odd. -/
theorem halfsumOdd (B d H Q t w : Int)
    (hq : Q=2*w+1) (he : d*Q=2*B*t-H) :
    (H+d)%2=0 ∧ B*t=(H+d)/2+d*w := by
  have h := congrArg (fun z : Int => d*z) hq
  have hh : 2*(B*t-d*w)=H+d := by grind
  omega

/-- The stronger progression when the odd product has a prescribed mod-4 class. -/
theorem halfsumMod4 (B d H Q t w q4 : Int)
    (hq : Q=4*w+q4) (he : d*Q=2*B*t-H) :
    (H+d*q4)%2=0 ∧ B*t=(H+d*q4)/2+2*d*w := by
  have h := congrArg (fun z : Int => d*z) hq
  have hh : 2*(B*t-2*d*w)=H+d*q4 := by grind
  omega

def prodP : List Int → Int
  | [] => 1
  | u::us => (2*u+1)*prodP us

def prodT : List Int → Int
  | [] => 1
  | u::us => (4*u+1)*prodT us

/-- Every factor represented by u is 2u+1, hence odd. -/
theorem transformMod8 (us : List Int) :
    ∃ q w : Int, prodP us=2*q+1 ∧ prodT us=2*prodP us-1+8*w := by
  induction us with
  | nil => exact ⟨0,0,by simp [prodP],by simp [prodP,prodT]⟩
  | cons u us ih =>
    obtain ⟨q,w,hq,hw⟩ := ih
    refine ⟨u+q+2*u*q,w*(4*u+1)+u*q,?_,?_⟩
    · simp only [prodP]
      grind
    · simp only [prodP,prodT]
      grind

/-- The even-prefix product constraint modulo 4, with all divisions removed. -/
theorem evenPrefix (B C Q T b w : Int)
    (hb : B=2*b+1) (ht : T=2*Q-1+8*w)
    (he : B*T+1=2*C*Q) :
    (C-B)*Q = -b+4*B*w := by
  grind

/-- Both product and sum of the terminal rational pair decrease on the ordered interval.
    These cross-multiplied identities avoid any rational or floating arithmetic. -/
theorem productDifference (B D x z : Int) :
    x*(2*B*x-B-1)*(D*z-2*B) - z*(2*B*z-B-1)*(D*x-2*B)
    = 2*B*(z-x)*(2*B*(x+z)-B-1-D*x*z) := by grind

theorem sumDifference (B D x z : Int) :
    (x*(D*x-2*B)+2*B*x-B-1)*(D*z-2*B)
      -(z*(D*z-2*B)+2*B*z-B-1)*(D*x-2*B)
    = D*(z-x)*(2*B*(x+z)-B-1-D*x*z) := by grind

theorem intervalPositive (B D x z : Int)
    (hx : x<z) (hd : 0<D*z-2*B)
    (ho : D*z*z-4*B*z+B+1<0) :
    0<2*B*(x+z)-B-1-D*x*z := by
  have hp := Int.mul_pos (show 0<z-x by omega) hd
  have he : 2*B*(x+z)-B-1-D*x*z =
      (4*B*z-B-1-D*z*z)+(z-x)*(D*z-2*B) := by grind
  omega

theorem productMonotone (B D x z : Int)
    (hb : 0<B) (hx : x<z) (hd : 0<D*z-2*B)
    (ho : D*z*z-4*B*z+B+1<0) :
    z*(2*B*z-B-1)*(D*x-2*B) < x*(2*B*x-B-1)*(D*z-2*B) := by
  have h := productDifference B D x z
  have hp := intervalPositive B D x z hx hd ho
  have hp2 := Int.mul_pos (Int.mul_pos (show 0<2*B by omega) (show 0<z-x by omega)) hp
  omega

theorem sumMonotone (B D x z : Int)
    (hD : 0<D) (hx : x<z) (hd : 0<D*z-2*B)
    (ho : D*z*z-4*B*z+B+1<0) :
    (z*(D*z-2*B)+2*B*z-B-1)*(D*x-2*B) <
      (x*(D*x-2*B)+2*B*x-B-1)*(D*z-2*B) := by
  have h := sumDifference B D x z
  have hp := intervalPositive B D x z hx hd ho
  have hp2 := Int.mul_pos (Int.mul_pos hD (show 0<z-x by omega)) hp
  omega

end PillaiLattice

#print axioms PillaiLattice.halfsumIdentity
#print axioms PillaiLattice.halfsumOdd
#print axioms PillaiLattice.halfsumMod4
#print axioms PillaiLattice.transformMod8
#print axioms PillaiLattice.evenPrefix
#print axioms PillaiLattice.productMonotone
#print axioms PillaiLattice.sumMonotone
