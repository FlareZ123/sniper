import Std
namespace QuarticPair18

def f (x : Int) := x^4 - 10*x^2

theorem binomialSquare (a : Int) :
  (a*a+5*a+5)^2-1=(a+1)*(a+2)*(a+3)*(a+4) := by grind

theorem gaussianNorm (u v s t : Int) (hu : u=s+t) (hv : v=s-t) :
  u^2+v^2=2*(s^2+t^2) := by grind

theorem pellNorm (x y : Int) :
  (x*x+y*y-5)^2-2*(x*y)^2=f x+f y+25 := by simp [f]; grind

theorem normLink (E C M L : Int) (hC : C=384*E-18) (hM : M=12*E+1) (hL : L=C+25) :
  L=32*M-25 := by omega

theorem conjugateUnitParity (A P A' : Int) (hA : A%8=5) (hP : P%2=1)
    (he : A'=3*A-4*P) : A'%8=3 := by omega

theorem pellStep (s r : Int) :
  (9*s+20*r)^2-5*(4*s+9*r)^2=s^2-5*r^2 := by grind

theorem pairDiff (A r : Int) : f (A+r)-f (A-r)=8*A*r*(A^2+r^2-5) := by simp [f]; grind

theorem pairPell (s r : Int) (h : s^2-5*r^2 = -1) :
  f (2*s-r)+f (3*r+s)=f (2*s+r)+f (3*r-s) := by
  have h1 := pairDiff (2*s) r
  have h2 := pairDiff (3*r) s
  have h3 : 2*(4*s^2+r^2-5)=3*(9*r^2+s^2-5) := by omega
  calc
    f (2*s-r)+f (3*r+s) = f (2*s+r)+f (3*r-s) - 16*s*r*(4*s^2+r^2-5) + 24*s*r*(9*r^2+s^2-5) := by grind
    _ = f (2*s+r)+f (3*r-s) := by grind

theorem seed : (38:Int)^2-5*17^2 = -1 := by decide

theorem seedLevel : (28*29*30*31+43*44*45*46 : Int)=24*194650 ∧
  (45*46*47*48+5*6*7*8 : Int)=24*194650 := by decide

theorem residueNo : ∀ a : Fin 19, (Int.ofNat a.val+1)*(Int.ofNat a.val+2)*(Int.ofNat a.val+3)*(Int.ofNat a.val+4)%19 ≠ (24*14:Int)%19 := by decide

theorem periodThree (s r : Int) :
  let s1 := 9*s+20*r; let r1 := 4*s+9*r
  let s2 := 9*s1+20*r1; let r2 := 4*s1+9*r1
  let s3 := 9*s2+20*r2; let r3 := 4*s2+9*r2
  s3%38=s%38 ∧ r3%38=r%38 := by
    dsimp; omega

#print axioms binomialSquare
#print axioms gaussianNorm
#print axioms pellNorm
#print axioms normLink
#print axioms conjugateUnitParity
#print axioms pellStep
#print axioms pairDiff
#print axioms pairPell
#print axioms seed
#print axioms seedLevel
#print axioms residueNo
#print axioms periodThree
end QuarticPair18
