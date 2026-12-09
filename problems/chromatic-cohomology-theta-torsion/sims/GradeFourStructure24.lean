import Std
namespace GradeFourStructure24
open Lean.Grind
open Lean.Grind.AddCommMonoid Lean.Grind.AddCommGroup
variable {M : Type} [IntModule M]

-- Four-vertex path: all interior rows equal t, the sum of order-two
-- pentagon extensions. The six literal high-pair equations kill t.
theorem path_reduce (t Ec Ed Fa Fd Ga Gb : M)
    (ht : t+t=0)
    (h1 : t+Fa=0) (h2 : t+Ec+Gb=0) (h3 : t+Fd=0)
    (h4 : Ec+Fa+Ga=0) (h5 : Ed+Ga=0) (h6 : Ed+Fd+Gb=0) :
    t=0 ∧ Fa=0 ∧ Fd=0 ∧ Ec=Ed ∧ Ga=Gb ∧ Ed+Ga=0 := by
  have fa : Fa = -t := by clear ht h2 h3 h4 h5 h6; grind
  have fd : Fd = -t := by clear ht h1 h2 h4 h5 h6 fa; grind
  have ga : Ga = -Ed := by clear ht h1 h2 h3 h4 h6 fa fd; grind
  have ec : Ec = Ed+t := by clear ht h1 h2 h3 h5 h6 fd; grind
  have gb : Gb = t-Ed := by clear ht h1 h2 h3 h4 h5 fa ga ec; grind
  have h3t : t+t+t=0 := by clear ht h1 h3 h4 h5 h6 fa fd ga; grind
  have ht0 : t=0 := by
    calc
      t = (0:M)+t := by grind
      _ = (t+t)+t := by rw [ht]
      _ = 0 := h3t
  have fa0 : Fa=0 := by clear ht h1 h2 h3 h4 h5 h6 fd ga ec gb h3t; rw [ht0] at fa; grind
  have fd0 : Fd=0 := by clear ht h1 h2 h3 h4 h5 h6 fa ga ec gb h3t; rw [ht0] at fd; grind
  have ec0 : Ec=Ed := by clear ht h1 h2 h3 h4 h5 h6 fa fd ga gb h3t; rw [ht0] at ec; grind
  have gb0 : Gb=Ga := by clear ht h1 h2 h3 h4 h5 h6 fa fd ec h3t; rw [ht0] at gb; grind
  exact ⟨ht0,fa0,fd0,ec0,gb0.symm,h5⟩

theorem square_reduce (x xp y yp z zp w wp : M)
    (hx : xp=0) (hz : z=0)
    (h1 : z+w=0) (h2 : zp+wp=0) (h3 : xp+y=0)
    (h4 : x+yp=0) (h5 : x+zp+w+y=0) :
    y=0 ∧ w=0 ∧ yp= -x ∧ zp= -x ∧ wp=x := by grind

theorem square_inverse (x : M) :
    (0:M)+0=0 ∧ (-x)+x=0 ∧ (0:M)+0=0 ∧ x+(-x)=0 ∧
    x+(-x)+0+0=0 ∧ (0:M)+0+x+(-x)=0 := by grind

theorem star_reduce (a b c d e f : M)
    (h1 : a+b=0) (h2 : c+d=0) (h3 : e+f=0)
    (h4 : a+c=0) (h5 : b+e=0) (h6 : d+f=0) :
    b= -a ∧ c= -a ∧ d=a ∧ e=a ∧ f= -a := by grind

theorem wedge_reduce (X1 X2 X3 Z1 Z2 Z3 E1 E2 E3 E4 E5 E6 : M)
    (h0 : X2+Z2=0) (h1 : X2+Z1+E1=0) (h2 : Z2+X1+E2=0)
    (h3 : X3+Z1+E3=0) (h4 : X3+Z2+E4=0)
    (h5 : Z3+X1+E5=0) (h6 : Z3+X2+E6=0) (hz : Z3=0) :
    E1-E3+E4=0 ∧ E2-E5+E6=0 ∧ X2= -E6 ∧ Z2=E6 ∧
    Z1=E6-E1 ∧ X1= -E6-E2 ∧ X3= -E6-E4 := by grind

theorem wedge_inverse (E1 E2 E3 E4 E5 E6 : M)
    (hA : E1-E3+E4=0) (hB : E2-E5+E6=0) :
    (-E6)+E6=0 ∧ (-E6)+(E6-E1)+E1=0 ∧
    E6+(-E6-E2)+E2=0 ∧ (-E6-E4)+(E6-E1)+E3=0 ∧
    (-E6-E4)+E6+E4=0 ∧ (0:M)+(-E6-E2)+E5=0 ∧
    (0:M)+(-E6)+E6=0 := by grind

theorem pair_square (a b c d : M) (h : a+b+c+d=0) :
    (-(a+b))+(-(c+d))=0 := by grind

#print axioms path_reduce
#print axioms square_reduce
#print axioms square_inverse
#print axioms star_reduce
#print axioms wedge_reduce
#print axioms wedge_inverse
#print axioms pair_square
end GradeFourStructure24
