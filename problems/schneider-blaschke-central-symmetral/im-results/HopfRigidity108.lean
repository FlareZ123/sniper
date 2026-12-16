import Lean

namespace Hopf108

structure ZC where
  re : Int
  im : Int

def add (a b : ZC) : ZC := ⟨a.re+b.re,a.im+b.im⟩
def sub (a b : ZC) : ZC := ⟨a.re-b.re,a.im-b.im⟩
def mul (a b : ZC) : ZC := ⟨a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re⟩
def scl (n : Int) (a : ZC) : ZC := ⟨n*a.re,n*a.im⟩
def timesI (a : ZC) : ZC := ⟨-a.im,a.re⟩
def conj (a : ZC) : ZC := ⟨a.re,-a.im⟩
local infixl:65 " +z " => add
local infixl:65 " -z " => sub
local infixl:70 " *z " => mul

def cofactorTrace (u v w p a s : ZC) (e t : Int) : ZC :=
  let xx := u +z scl 2 v +z w
  let yy := scl (-1) u +z scl 2 v -z w
  let xy := timesI (u -z w)
  let c1 := scl 2 (timesI p)
  let c2 := scl 2 p
  scl (-2*t-2*s.re) (c2*z c2) +z
  scl (-2*t+2*s.re) (c1*z c1) +z
  scl (-4*s.im) (c1*z c2) +z
  scl (4*a.im) (xy*z c2 -z yy*z c1) +z
  scl (4*a.re) (xy*z c1 -z xx*z c2) +z
  scl e (xx*z yy -z xy*z xy)

def target (u v w p a s : ZC) (e : Int) : ZC :=
  scl (4*e) (v*z v -z u*z w) -z
  scl 16 (p*z p*z s) -z
  scl 16 (p*z (a*z v +z conj a*z u))

theorem cofactor_re (u v w p a s : ZC) (e t : Int) :
  (cofactorTrace u v w p a s e t).re = (target u v w p a s e).re := by
  simp [cofactorTrace,target,add,sub,mul,scl,timesI,conj]
  grind

theorem cofactor_im (u v w p a s : ZC) (e t : Int) :
  (cofactorTrace u v w p a s e t).im = (target u v w p a s e).im := by
  simp [cofactorTrace,target,add,sub,mul,scl,timesI,conj]
  grind

theorem adapted_re (u v w p a b : ZC) :
  (((v -z scl 2 (a*z p))*z (v -z scl 2 (a*z p)) -z
      u*z (w +z scl 4 (b*z p))).re) =
  ((v*z v -z u*z w -z scl 4 (p*z (a*z v +z b*z u)) +z
      scl 4 (a*z a*z p*z p)).re) := by
  simp [add,sub,mul,scl]; grind

theorem adapted_im (u v w p a b : ZC) :
  (((v -z scl 2 (a*z p))*z (v -z scl 2 (a*z p)) -z
      u*z (w +z scl 4 (b*z p))).im) =
  ((v*z v -z u*z w -z scl 4 (p*z (a*z v +z b*z u)) +z
      scl 4 (a*z a*z p*z p)).im) := by
  simp [add,sub,mul,scl]; grind

theorem spectralGap (t : Int) :
  2*t*t - (t*(t+1) + t*(t-3)) = 2*t := by grind

theorem quantitativeGap :
  49*97*(10000+98*98) - 2*51*51*103*100 -
  2*1*103*5*10000 > 4*103*10000 := by decide

#print axioms cofactor_re
#print axioms cofactor_im
#print axioms adapted_re
#print axioms adapted_im
#print axioms spectralGap
#print axioms quantitativeGap
end Hopf108
