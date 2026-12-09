import Std
open Lean.Grind Std
namespace DerivedGradeDirector
set_option maxHeartbeats 300000
set_option linter.unusedSectionVars false

section Algebra
variable {R : Type} [CommRing R]

structure M2 (R : Type) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq

def mm (M N : M2 R) : M2 R :=
  ⟨M.a*N.a+M.b*N.c,M.a*N.b+M.b*N.d,
   M.c*N.a+M.d*N.c,M.c*N.b+M.d*N.d⟩
def sub (M N : M2 R) : M2 R :=
  ⟨M.a-N.a,M.b-N.b,M.c-N.c,M.d-N.d⟩
def bracket (M N : M2 R) : M2 R := sub (mm M N) (mm N M)
def smul (t : R) (M : M2 R) : M2 R := ⟨t*M.a,t*M.b,t*M.c,t*M.d⟩
def X (i : R) : M2 R := ⟨i,0,0,-i⟩
def Y : M2 R := ⟨0,1,-1,0⟩
def Z (i : R) : M2 R := ⟨0,i,i,0⟩

theorem su2_xy (i : R) : bracket (X i) Y = smul 2 (Z i) := by
  simp [bracket,mm,sub,smul,X,Y,Z,M2.mk.injEq]; grind
theorem su2_xz (i : R) (hi : i*i = -1) :
    bracket (X i) (Z i) = smul (-2) Y := by
  simp [bracket,mm,sub,smul,X,Y,Z,M2.mk.injEq]; grind
theorem su2_double (i : R) (hi : i*i = -1) :
    bracket (bracket (X i) Y) (bracket (X i) (Z i)) = smul 8 (X i) := by
  rw [su2_xy, su2_xz i hi]
  simp [bracket,mm,sub,smul,X,Y,Z,M2.mk.injEq]; grind

-- Coefficients of [[L2,L2]] at order eps^2 in a two-transverse block.
theorem shared_factor_coeff (a b c d : R) (i : R) (_hi : i*i = -1) :
    bracket ⟨0, 2*i*a-2*b, 2*i*a+2*b,0⟩
      ⟨0,2*i*c-2*d,2*i*c+2*d,0⟩ =
      smul (8*(a*d-b*c)) (X i) := by
  simp [bracket,mm,sub,smul,X,M2.mk.injEq]; grind

-- Shared-index exterior products generate the three disjoint pairings.
theorem disjoint_wedge_span (a b c u v w : R)
    (hu : u=a+c) (hv : v=b-c) (hw : w=b-a) :
    2*a=u+v-w ∧ 2*b=u+v+w ∧ 2*c=u-v+w := by
  grind

-- Algebraic numerator in the double-integral complex moment.
-- The phase choice makes both corner powers equal to the real value v.
theorem corner_numerator (i t v z zb : R)
    (hz : z=1+i*t) (hb : zb=1-i*t) :
    v*z^2-v*zb^2=4*i*t*v := by
  grind

theorem corner_power (i t z zb v : R) (n : Nat)
    (hz : z=1+i*t) (hb : zb=1-i*t)
    (hp : z^n=v) (hm : zb^n=v) :
    z^(n+2)-zb^(n+2)=4*i*t*v := by
  rw [Semiring.pow_add,Semiring.pow_add,hp,hm]
  exact corner_numerator i t v z zb hz hb

-- Multiplication by a phase with d-th power -1 flips the leading term.
theorem phase_flip (a h v : R) (d : Nat) (hh : h^d = -1) :
    a*h^d*v = -(a*v) := by rw [hh]; grind
end Algebra

section Order
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

theorem strict_half_gap (C Q : R) (hC : 0<C) (hQ : C≤Q) :
    C < 2*Q := by grind

theorem sign_flip_positive (c q : R) (h : c*q < 0) : 0 < -(c*q) := by grind
end Order

theorem degree_nineteen (D m r : Nat)
    (hD : D ≤ 19) (hm : 5 ≤ m) (hr : 4 ≤ r) (hweight : m*r ≤ D) : False := by
  have hh : 5*4 ≤ m*r := Nat.mul_le_mul hm hr
  omega

#print axioms su2_xy
#print axioms su2_xz
#print axioms su2_double
#print axioms shared_factor_coeff
#print axioms disjoint_wedge_span
#print axioms corner_numerator
#print axioms corner_power
#print axioms phase_flip
#print axioms strict_half_gap
#print axioms sign_flip_positive
#print axioms degree_nineteen
end DerivedGradeDirector
