import Lean

namespace CubicTangent64
open Lean.Grind

variable {R : Type} [CommRing R]

-- A second, independent matrix argument for arbitrary-degree chirality.
-- A traceless singular 2x2 matrix is nilpotent. If its image of a vector
-- is aligned with that vector, the image vanishes over a domain.
theorem nilpotent_aligned_zero (a b c d u v : R)
    (htr : a+d=0) (hdet : a*d-b*c=0)
    (hw : (a*u+b*v)*v=(c*u+d*v)*u)
    (hz : forall x y : R, x*y=0 -> x=0 \/ y=0) :
    a*u+b*v=0 /\ c*u+d*v=0 := by
  have h11 : a*a+b*c=0 := by grind
  have h22 : d*d+b*c=0 := by grind
  have h12 : a*b+b*d=0 := by grind
  have h21 : c*a+d*c=0 := by grind
  have h1 : a*(a*u+b*v)+b*(c*u+d*v)=0 := by grind
  have h2 : c*(a*u+b*v)+d*(c*u+d*v)=0 := by grind
  have s1 : (a*u+b*v)*(a*u+b*v)=0 := by
    calc
      _ = u*(a*(a*u+b*v)+b*(c*u+d*v)) +
          b*((a*u+b*v)*v-(c*u+d*v)*u) := by grind
      _ = 0 := by rw [h1, hw]; grind
  have s2 : (c*u+d*v)*(c*u+d*v)=0 := by
    calc
      _ = v*(c*(a*u+b*v)+d*(c*u+d*v)) -
          c*((a*u+b*v)*v-(c*u+d*v)*u) := by grind
      _ = 0 := by rw [h2, hw]; grind
  exact ⟨(hz _ _ s1).elim id id, (hz _ _ s2).elim id id⟩

-- The rank-one matrix X = (u,v)^T (r,s) satisfies Q X = X Q' only
-- if both columns of QX vanish, provided Q is traceless and singular.
-- Here the two entries of the row (r,s) are not both zero.
theorem both_rankone_zero (a b c d u v r s alpha beta : R)
    (htr : a+d=0) (hdet : a*d-b*c=0)
    (h1 : (a*u+b*v)*r=u*alpha) (h2 : (c*u+d*v)*r=v*alpha)
    (h3 : (a*u+b*v)*s=u*beta) (h4 : (c*u+d*v)*s=v*beta)
    (hn : r ≠ 0 \/ s ≠ 0)
    (hz : forall x y : R, x*y=0 -> x=0 \/ y=0) :
    a*u+b*v=0 /\ c*u+d*v=0 := by
  have wr : ((a*u+b*v)*v-(c*u+d*v)*u)*r=0 := by grind
  have ws : ((a*u+b*v)*v-(c*u+d*v)*u)*s=0 := by grind
  have w : (a*u+b*v)*v-(c*u+d*v)*u=0 := by
    rcases hn with hr|hs
    · exact (hz _ _ wr).resolve_right hr
    · exact (hz _ _ ws).resolve_right hs
  exact nilpotent_aligned_zero a b c d u v htr hdet (by grind) hz

-- Explicit quaternion ring model for the independent harmonic invariant.
structure Q (R : Type) where
  w : R
  i : R
  j : R
  k : R

def mul (a b : Q R) : Q R :=
  ⟨a.w*b.w-a.i*b.i-a.j*b.j-a.k*b.k,
   a.w*b.i+a.i*b.w+a.j*b.k-a.k*b.j,
   a.w*b.j-a.i*b.k+a.j*b.w+a.k*b.i,
   a.w*b.k+a.i*b.j-a.j*b.i+a.k*b.w⟩
def conj (a : Q R) : Q R := ⟨a.w,-a.i,-a.j,-a.k⟩
def add (a b : Q R) : Q R := ⟨a.w+b.w,a.i+b.i,a.j+b.j,a.k+b.k⟩
def qi : Q R := ⟨0,1,0,0⟩
def hopfA (c s : R) (x : Q R) : Q R :=
  mul (mul (mul (mul (mul ⟨c,s,0,0⟩ x) qi) (conj x)) ⟨c,-s,0,0⟩) x
def hopfB (x : Q R) : Q R := mul (mul (mul (conj x) qi) x) x

def add6 (a b c d e f : Q R) : Q R := add (add (add (add (add a b) c) d) e) f
-- These six-sample formulas give the columns of Delta P for cubic P in
-- four variables; the scalar coefficient identities below prove this.
def lap0 (f : Q R -> Q R) : Q R := add6
  (f ⟨1,1,0,0⟩) (f ⟨1,-1,0,0⟩)
  (f ⟨1,0,1,0⟩) (f ⟨1,0,-1,0⟩)
  (f ⟨1,0,0,1⟩) (f ⟨1,0,0,-1⟩)
def lap1 (f : Q R -> Q R) : Q R := add6
  (f ⟨1,1,0,0⟩) (f ⟨-1,1,0,0⟩)
  (f ⟨0,1,1,0⟩) (f ⟨0,1,-1,0⟩)
  (f ⟨0,1,0,1⟩) (f ⟨0,1,0,-1⟩)
def lap2 (f : Q R -> Q R) : Q R := add6
  (f ⟨1,0,1,0⟩) (f ⟨-1,0,1,0⟩)
  (f ⟨0,1,1,0⟩) (f ⟨0,-1,1,0⟩)
  (f ⟨0,0,1,1⟩) (f ⟨0,0,1,-1⟩)
def lap3 (f : Q R -> Q R) : Q R := add6
  (f ⟨1,0,0,1⟩) (f ⟨-1,0,0,1⟩)
  (f ⟨0,1,0,1⟩) (f ⟨0,-1,0,1⟩)
  (f ⟨0,0,1,1⟩) (f ⟨0,0,-1,1⟩)

set_option maxHeartbeats 1000000 in
theorem a_lap0 (c s : R) : lap0 (hopfA c s) = ⟨-16*c*s,12*c^2-4*s^2,0,0⟩ := by
  simp [lap0,add6,add,hopfA,qi,mul,conj]; congr <;> grind
set_option maxHeartbeats 1000000 in
theorem a_lap1 (c s : R) : lap1 (hopfA c s) = ⟨-12*c^2+4*s^2,-16*c*s,0,0⟩ := by
  simp [lap1,add6,add,hopfA,qi,mul,conj]; congr <;> grind
set_option maxHeartbeats 1000000 in
theorem a_lap2 (c s : R) : lap2 (hopfA c s) = ⟨0,0,16*c*s,-12*c^2+4*s^2⟩ := by
  simp [lap2,add6,add,hopfA,qi,mul,conj]; congr <;> grind
set_option maxHeartbeats 1000000 in
theorem a_lap3 (c s : R) : lap3 (hopfA c s) = ⟨0,0,12*c^2-4*s^2,16*c*s⟩ := by
  simp [lap3,add6,add,hopfA,qi,mul,conj]; congr <;> grind

theorem b_lap0 : lap0 (hopfB (R := R)) = ⟨0,-4,0,0⟩ := by
  simp [lap0,add6,add,hopfB,qi,mul,conj]; congr <;> grind
theorem b_lap1 : lap1 (hopfB (R := R)) = ⟨-12,0,0,0⟩ := by
  simp [lap1,add6,add,hopfB,qi,mul,conj]; congr <;> grind
theorem b_lap2 : lap2 (hopfB (R := R)) = ⟨0,0,0,-4⟩ := by
  simp [lap2,add6,add,hopfB,qi,mul,conj]; congr <;> grind
theorem b_lap3 : lap3 (hopfB (R := R)) = ⟨0,0,4,0⟩ := by
  simp [lap3,add6,add,hopfB,qi,mul,conj]; congr <;> grind

def normSq (a : Q R) : R := a.w^2+a.i^2+a.j^2+a.k^2
def lapFrob (f : Q R -> Q R) : R :=
  normSq (lap0 f)+normSq (lap1 f)+normSq (lap2 f)+normSq (lap3 f)

theorem a_frob (c s : R) : lapFrob (hopfA c s) = 64*(c^2+s^2)*(9*c^2+s^2) := by
  rw [lapFrob,a_lap0,a_lap1,a_lap2,a_lap3]; simp [normSq]; grind

theorem b_frob : lapFrob (hopfB (R := R)) = 192 := by
  rw [lapFrob,b_lap0,b_lap1,b_lap2,b_lap3]; simp [normSq]; grind

theorem a_parameter_separation (c s c' s' : R)
    (h1 : c^2+s^2=1) (h2 : c'^2+s'^2=1)
    (hf : lapFrob (hopfA c s)=lapFrob (hopfA c' s'))
    (hn : (512 : R) ≠ 0)
    (hz : forall x y : R, x*y=0 -> x=0 \/ y=0) : c^2=c'^2 := by
  rw [a_frob,a_frob,h1,h2] at hf
  have h : (512:R)*(c^2-c'^2)=0 := by grind
  have h' := (hz _ _ h).resolve_left hn
  grind

-- Every homogeneous cubic in four variables is represented by these 20 coefficients.
structure Cubic (R : Type) where
  a3000 : R
  a2100 : R
  a2010 : R
  a2001 : R
  a1200 : R
  a1110 : R
  a1101 : R
  a1020 : R
  a1011 : R
  a1002 : R
  a0300 : R
  a0210 : R
  a0201 : R
  a0120 : R
  a0111 : R
  a0102 : R
  a0030 : R
  a0021 : R
  a0012 : R
  a0003 : R

def eval (p : Cubic R) (x : Q R) : R :=
  p.a3000*x.w^3 +
  p.a2100*x.w^2*x.i +
  p.a2010*x.w^2*x.j +
  p.a2001*x.w^2*x.k +
  p.a1200*x.w*x.i^2 +
  p.a1110*x.w*x.i*x.j +
  p.a1101*x.w*x.i*x.k +
  p.a1020*x.w*x.j^2 +
  p.a1011*x.w*x.j*x.k +
  p.a1002*x.w*x.k^2 +
  p.a0300*x.i^3 +
  p.a0210*x.i^2*x.j +
  p.a0201*x.i^2*x.k +
  p.a0120*x.i*x.j^2 +
  p.a0111*x.i*x.j*x.k +
  p.a0102*x.i*x.k^2 +
  p.a0030*x.j^3 +
  p.a0021*x.j^2*x.k +
  p.a0012*x.j*x.k^2 +
  p.a0003*x.k^3

theorem scalar_lap0 (p : Cubic R) :
  eval p ⟨1,1,0,0⟩ +
  eval p ⟨1,-1,0,0⟩ +
  eval p ⟨1,0,1,0⟩ +
  eval p ⟨1,0,-1,0⟩ +
  eval p ⟨1,0,0,1⟩ +
  eval p ⟨1,0,0,-1⟩ =
  6*p.a3000 + 2*p.a1200 + 2*p.a1020 + 2*p.a1002 := by simp [eval]; grind

theorem scalar_lap1 (p : Cubic R) :
  eval p ⟨1,1,0,0⟩ +
  eval p ⟨-1,1,0,0⟩ +
  eval p ⟨0,1,1,0⟩ +
  eval p ⟨0,1,-1,0⟩ +
  eval p ⟨0,1,0,1⟩ +
  eval p ⟨0,1,0,-1⟩ =
  6*p.a0300 + 2*p.a2100 + 2*p.a0120 + 2*p.a0102 := by simp [eval]; grind

theorem scalar_lap2 (p : Cubic R) :
  eval p ⟨1,0,1,0⟩ +
  eval p ⟨-1,0,1,0⟩ +
  eval p ⟨0,1,1,0⟩ +
  eval p ⟨0,-1,1,0⟩ +
  eval p ⟨0,0,1,1⟩ +
  eval p ⟨0,0,1,-1⟩ =
  6*p.a0030 + 2*p.a2010 + 2*p.a0210 + 2*p.a0012 := by simp [eval]; grind

theorem scalar_lap3 (p : Cubic R) :
  eval p ⟨1,0,0,1⟩ +
  eval p ⟨-1,0,0,1⟩ +
  eval p ⟨0,1,0,1⟩ +
  eval p ⟨0,-1,0,1⟩ +
  eval p ⟨0,0,1,1⟩ +
  eval p ⟨0,0,-1,1⟩ =
  6*p.a0003 + 2*p.a2001 + 2*p.a0201 + 2*p.a0021 := by simp [eval]; grind

#print axioms nilpotent_aligned_zero
#print axioms both_rankone_zero
#print axioms a_lap0
#print axioms a_lap1
#print axioms a_lap2
#print axioms a_lap3
#print axioms b_lap0
#print axioms b_lap1
#print axioms b_lap2
#print axioms b_lap3
#print axioms a_frob
#print axioms b_frob
#print axioms a_parameter_separation
#print axioms scalar_lap0
#print axioms scalar_lap1
#print axioms scalar_lap2
#print axioms scalar_lap3

end CubicTangent64
