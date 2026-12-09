import FK98
open Lean.Grind
open FK98
namespace FK678Algebra98
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {F : Type} [Field F] [IsCharP F 2]

def A (x:F) := x+x^4
def B (x:F) := x+x^4+x^16
def R (x:F) := (x^3+x^15)^3

def f67 (x t:F) := (B x)^2+t*(t+x)*(1+R x)
def f68 (x t:F) := x^32+t^2*(1+(A x)^9)

-- Literal displayed source formulas after S_(e+1)=S_e+x.
def source67 (x t:F) :=
  ((A x)^4*B x+x*B x+t*(t+x))*(1+(1+x^3)*(A x)^3)
  +x*(B x)^2*((1+x^3)*(A x)^2+x^2*(A x)^3)
  +(B x)^2*t*(t+x)*((1+x^3)*A x+x^5*(A x)^2)
def source68 (x t:F) :=
  x*B x+(A x)^4*B x+(A x)^5+A x*B x+t^2+x^4*A x+x^2*A x*t^2+A x*(B x)^2*t^2

theorem source67_eq (x t:F) : source67 x t=f67 x t := by
  unfold source67 f67 A B R; grind

theorem source68_eq (x t:F) : source68 x t=f68 x t := by
  unfold source68 f68 A B; grind

-- Independent digit-product coefficient expansion from the defining power sum.
def L67 (x t:F) : F :=
  let a:=A x; let b:=B x
  let r0:=a^3*b^2; let r1:=a^2*b^2; let r2:=a^3+a*b^2
  let r3:=a^2+b^2; let r4:=a
  r0+(x+x^4)*r1+r3+x^2+x^4*(r4+x)+t*(t+x)*(1+(1+x^3)*r2+x*r0+x^2*r1)

def L68 (x t:F) : F :=
  let a:=x; let b:=A x; let c:=B x; let d:=t+x
  x*b+a^2+c^2+d^2+b*(a^2*c^2+a^2*d^2+c^2*d^2)

theorem defining67_eq (x t:F) : L67 x t=f67 x t := by
  unfold L67 f67 R A B; dsimp; grind

theorem defining68_eq (x t:F) : L68 x t=f68 x t := by
  unfold L68 f68 A B; dsimp; grind

theorem S_fixed (e:Nat) (x:F) (hc:Q e x=x) : (S e x)^4=S e x := by
  have h:=S_tel e x; grind

theorem S_frob (e:Nat) (x:F) (hc:Q e x=x) : S e (x^4)=S e x := by
  rw [S_four,S_fixed e x hc]

theorem S_B (e:Nat) (x:F) (hc:Q e x=x) : S e (B x)=S e x := by
  have h16 : x^16=(x^4)^4 := by grind
  unfold B
  rw [S_add,S_add,h16,S_four e (x^4),S_four e x,S_fixed e x hc,S_fixed e x hc]; grind

theorem trace67 (e:Nat) (x:F) (hc:Q e x=x) (ht:S e x=1) :
  S e (f67 x (S e x))=S e (1:F)+S e ((1+x)*R x) := by
  rw [ht]; unfold f67
  have h : (1:F)*(1+x)*(1+R x)=1+x+(1+x)*R x := by grind
  rw [h,S_add,S_add,S_add,S_sq,S_B e x hc,ht]; grind

theorem S_32 (e:Nat) (x:F) : S e (x^32)=(S e x)^32 := by
  have h : x^32=((x^4)^4)^2 := by grind
  rw [h,S_sq,S_four,S_four]; grind

theorem trace_B9 (e:Nat) (x:F) (hc:∀ y:F,Q e y=y) : S e ((A x)^9)=S e (x^3+x^33) := by
  have he : (A x)^9=x^9+x^12+x^33+x^36 := by unfold A; grind
  have h12 : x^12=(x^3)^4 := by grind
  have h36 : x^36=(x^9)^4 := by grind
  rw [he,S_add,S_add,S_add,h12,h36,S_frob e _ (hc _),S_frob e _ (hc _),S_add]; grind

theorem trace68 (n:Nat) (x:F) (hc:∀ y:F,Q (2*n) y=y) (ht:S (2*n) x=1) :
  S (2*n) (f68 x (S (2*n) x))=1+S (2*n) (x^3+x^33) := by
  rw [ht]; unfold f68
  have h : (1:F)^2*(1+(A x)^9)=1+(A x)^9 := by grind
  rw [h,S_add,S_add,S_32,ht,S_one_even,trace_B9 _ _ hc]; grind

#print axioms source67_eq
#print axioms source68_eq
#print axioms defining67_eq
#print axioms defining68_eq
#print axioms trace67
#print axioms trace68
end FK678Algebra98
