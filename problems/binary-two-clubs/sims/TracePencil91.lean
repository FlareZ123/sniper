import Lean
open Lean.Grind

/- The six-term determinant, in characteristic two. P,Q,R denote diagonal
entries of a constant matrix; a,b; c,d; e,f are opposite off-diagonal entries. -/
namespace TracePencil91
variable {F : Type} [Field F] [IsCharP F 2]
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def det3 (P Q R a b c d e f : F) : F :=
  P*Q*R + P*e*f + Q*c*d + R*a*b + a*e*d + b*f*c

-- Full symmetric pencil: X,Y,Z diagonal, U,V,W off-diagonal.
def full (P Q R a b c d e f X Y Z U V W : F) : F :=
  det3 (P+X) (Q+Y) (R+Z) (a+U) (b+U) (c+V) (d+V) (e+W) (f+W)

def target (X Y Z : F) : F := (1+X)*(1+Y)*(1+Z)

-- Only eight points of the pencil are needed: compare second differences
-- in the (X,W) and (U,V) directions.
theorem noFull (P Q R a b c d e f : F)
    (H : ∀ X Y Z U V W : F, (X=0 ∨ X=1) → (Y=0 ∨ Y=1) →
       (Z=0 ∨ Z=1) → (U=0 ∨ U=1) → (V=0 ∨ V=1) → (W=0 ∨ W=1) →
       full P Q R a b c d e f X Y Z U V W = target X Y Z) : False := by
  have h0 := H 0 0 0 0 0 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h1 := H 1 0 0 0 0 0 (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h2 := H 0 0 0 0 0 1 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl)
  have h3 := H 1 0 0 0 0 1 (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl)
  have h4 := H 0 0 0 1 0 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl)
  have h5 := H 0 0 0 0 1 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl)
  have h6 := H 0 0 0 1 1 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inr rfl) (Or.inl rfl)
  clear H
  unfold full det3 target at *
  grind (ringSteps := 100000)

-- Hankel pencil associated to 1,t,t^2; its middle diagonal equals entry 13.
def hankel (P Q R a b c d e f A B C D E : F) : F :=
  full P Q R a b c d e f A C E B C D

theorem noHankel (P Q R a b c d e f : F)
    (H : ∀ A B C D E : F, (A=0 ∨ A=1) → (B=0 ∨ B=1) →
       (C=0 ∨ C=1) → (D=0 ∨ D=1) → (E=0 ∨ E=1) →
       hankel P Q R a b c d e f A B C D E = target A C E) : False := by
  have h0 := H 0 0 0 0 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h1 := H 1 0 0 0 0 (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h2 := H 0 0 0 1 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl)
  have h3 := H 1 0 0 1 0 (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl)
  have h4 := H 0 1 0 0 0 (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h5 := H 0 0 1 0 0 (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl)
  have h6 := H 0 1 1 0 0 (Or.inl rfl) (Or.inr rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl)
  clear H
  unfold hankel full det3 target at *
  grind (ringSteps := 100000)

-- Pencil for 1,omega,t where omega^2=omega+1.
def gf4 (P Q R a b c d e f A B C D E : F) : F :=
  full P Q R a b c d e f A (A+B) E B C D

theorem noGF4 (P Q R a b c d e f : F)
    (H : ∀ A B C D E : F, (A=0 ∨ A=1) → (B=0 ∨ B=1) →
       (C=0 ∨ C=1) → (D=0 ∨ D=1) → (E=0 ∨ E=1) →
       gf4 P Q R a b c d e f A B C D E = target A (A+B) E) : False := by
  have h0 := H 0 0 0 0 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h1 := H 1 0 0 0 0 (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h2 := H 0 0 1 0 0 (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl)
  have h3 := H 1 0 1 0 0 (Or.inr rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl)
  have h4 := H 0 1 0 0 0 (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
  have h5 := H 0 0 0 1 0 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl)
  have h6 := H 0 1 0 1 0 (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl)
  clear H
  unfold gf4 full det3 target at *
  grind (ringSteps := 100000)

-- The disconnected three-dimensional Moore case. If the third factor is
-- scalar GF(8), its normalized columns 3 and 4 have support {0} and {1}.
-- The other factors cannot both have a nonzero nonsubfield coefficient.
theorem disconnected3 (a b c d : F) (h1 : a*c=0) (h2 : b*d=0)
    (h3 : (b^2+a^3)*(d^2+c^3)=0) : (a=0 ∧ b=0) ∨ (c=0 ∧ d=0) := by
  grind

#print axioms noFull
#print axioms noHankel
#print axioms noGF4
#print axioms disconnected3
end TracePencil91
