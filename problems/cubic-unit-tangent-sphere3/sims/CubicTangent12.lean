import Lean

namespace CubicTangent12
open Lean.Grind

variable {R : Type} [CommRing R]

-- All identities are over an arbitrary commutative ring, rather than tests
-- on a finite sample. The no-zero-divisor hypothesis is explicit below.
structure Quat (R : Type) where
  w : R
  i : R
  j : R
  k : R
  deriving DecidableEq

def mulQ (a b : Quat R) : Quat R :=
  ⟨a.w*b.w-a.i*b.i-a.j*b.j-a.k*b.k,
   a.w*b.i+a.i*b.w+a.j*b.k-a.k*b.j,
   a.w*b.j-a.i*b.k+a.j*b.w+a.k*b.i,
   a.w*b.k+a.i*b.j-a.j*b.i+a.k*b.w⟩

def conjQ (a : Quat R) : Quat R := ⟨a.w,-a.i,-a.j,-a.k⟩
def normSq (a : Quat R) : R := a.w^2 + a.i^2 + a.j^2 + a.k^2
def dotQ (a b : Quat R) : R := a.w*b.w+a.i*b.i+a.j*b.j+a.k*b.k
def scaleQ (s : R) (a : Quat R) : Quat R := ⟨s*a.w,s*a.i,s*a.j,s*a.k⟩

theorem norm_mul (a b : Quat R) : normSq (mulQ a b) = normSq a * normSq b := by
  cases a; cases b; simp [normSq,mulQ]; grind

theorem dot_mul_left (x q : Quat R) : dotQ x (mulQ q x) = normSq x * q.w := by
  cases x; cases q; simp [dotQ,mulQ,normSq]; grind

theorem dot_mul_right (x q : Quat R) : dotQ x (mulQ x q) = normSq x * q.w := by
  cases x; cases q; simp [dotQ,mulQ,normSq]; grind

theorem conjugate_norm (x : Quat R) : normSq (conjQ x) = normSq x := by
  cases x; simp [normSq,conjQ]; grind

theorem left_reconstruct (x p q : Quat R)
    (h : mulQ p (conjQ x) = scaleQ (normSq x) q)
    (nz : ∀ a b : R, a*b = 0 → a = 0 ∨ b = 0)
    (hx : normSq x ≠ 0) : p = mulQ q x := by
  have cancel (a b : R) (hh : normSq x*a = normSq x*b) : a = b := by
    have hzero : normSq x*(a-b) = 0 := by grind
    rcases nz _ _ hzero with he|he
    · contradiction
    · grind
  have hh : mulQ (mulQ p (conjQ x)) x = scaleQ (normSq x) p := by
    cases x; cases p; simp [mulQ,conjQ,normSq,scaleQ]; congr <;> grind
  rw [h] at hh
  have hh2 : mulQ (scaleQ (normSq x) q) x = scaleQ (normSq x) (mulQ q x) := by
    cases x; cases q; simp [mulQ,normSq,scaleQ]; congr <;> grind
  rw [hh2] at hh
  cases p; cases q; cases x
  simp [scaleQ, mulQ, normSq] at hh ⊢
  obtain ⟨h1,h2,h3,h4⟩ := hh
  simp [normSq] at cancel
  exact ⟨cancel _ _ h1.symm, cancel _ _ h2.symm, cancel _ _ h3.symm, cancel _ _ h4.symm⟩

def hopf (a b c d : R) : Quat R :=
  ⟨0,2*(a*c+b*d),2*(b*c-a*d),a^2+b^2-c^2-d^2⟩

theorem hopf_norm (a b c d : R) : normSq (hopf a b c d) = (a^2+b^2+c^2+d^2)^2 := by
  simp [hopf,normSq]; grind

theorem param_left (x q : Quat R) (pure : q.w = 0) (hn : normSq q = normSq x ^ 2) :
    dotQ x (mulQ q x) = 0 ∧ normSq (mulQ q x) = normSq x ^ 3 := by
  rw [dot_mul_left,norm_mul,pure,hn]; constructor <;> grind

theorem param_right (x q : Quat R) (pure : q.w = 0) (hn : normSq q = normSq x ^ 2) :
    dotQ x (mulQ x q) = 0 ∧ normSq (mulQ x q) = normSq x ^ 3 := by
  rw [dot_mul_right,norm_mul,pure,hn]; constructor <;> grind

-- The rank-one cone proof is carried out in the polynomial ring in the
-- entries of u and v. Here we verify the ring identity underlying that step.
-- Rows r1,r2 = u_perp^T P; cols s1,s2 = P v_perp.
-- From det P = 0 and u_perp^T P v_perp = 0 all four pair products vanish.
theorem rank_one_products (p11 p12 p21 p22 u1 u2 v1 v2 : R)
    (hdet : p11*p22 - p12*p21 = 0)
    (hmix : u1*(p11*v1+p12*v2) + u2*(p21*v1+p22*v2) = 0) :
    (u1*p11+u2*p21)*(p11*v1+p12*v2) = 0 ∧
    (u1*p11+u2*p21)*(p21*v1+p22*v2) = 0 ∧
    (u1*p12+u2*p22)*(p11*v1+p12*v2) = 0 ∧
    (u1*p12+u2*p22)*(p21*v1+p22*v2) = 0 := by
  have e11 : (u1*p11+u2*p21)*(p11*v1+p12*v2) = p11*(u1*(p11*v1+p12*v2) + u2*(p21*v1+p22*v2))-u2*v2*(p11*p22-p12*p21) := by grind
  have e12 : (u1*p11+u2*p21)*(p21*v1+p22*v2) = p21*(u1*(p11*v1+p12*v2) + u2*(p21*v1+p22*v2))+u1*v2*(p11*p22-p12*p21) := by grind
  have e21 : (u1*p12+u2*p22)*(p11*v1+p12*v2) = p12*(u1*(p11*v1+p12*v2) + u2*(p21*v1+p22*v2))+u2*v1*(p11*p22-p12*p21) := by grind
  have e22 : (u1*p12+u2*p22)*(p21*v1+p22*v2) = p22*(u1*(p11*v1+p12*v2) + u2*(p21*v1+p22*v2))-u1*v1*(p11*p22-p12*p21) := by grind
  rw [e11,e12,e21,e22,hmix,hdet]; repeat' constructor <;> grind

theorem product_dichotomy (r1 r2 s1 s2 : R)
    (hzero : ∀ a b : R, a*b = 0 → a = 0 ∨ b = 0)
    (h11 : r1*s1 = 0) (h12 : r1*s2 = 0)
    (h21 : r2*s1 = 0) (h22 : r2*s2 = 0) :
    (r1=0 ∧ r2=0) ∨ (s1=0 ∧ s2=0) := by
  by_cases h : r1=0
  · by_cases h' : r2=0
    · exact Or.inl ⟨h,h'⟩
    · exact Or.inr ⟨(hzero _ _ h21).resolve_left h', (hzero _ _ h22).resolve_left h'⟩
  · exact Or.inr ⟨(hzero _ _ h11).resolve_left h, (hzero _ _ h12).resolve_left h⟩

theorem rank_one_dichotomy (p11 p12 p21 p22 u1 u2 v1 v2 : R)
    (hzero : ∀ a b : R, a*b = 0 → a = 0 ∨ b = 0)
    (hdet : p11*p22 - p12*p21 = 0)
    (hmix : u1*(p11*v1+p12*v2) + u2*(p21*v1+p22*v2) = 0) :
    (u1*p11+u2*p21=0 ∧ u1*p12+u2*p22=0) ∨
    (p11*v1+p12*v2=0 ∧ p21*v1+p22*v2=0) := by
  obtain ⟨h11,h12,h21,h22⟩ := rank_one_products p11 p12 p21 p22 u1 u2 v1 v2 hdet hmix
  exact product_dichotomy _ _ _ _ hzero h11 h12 h21 h22

-- Kernel of X11=u1v1, X12=u1v2, X21=u2v1, X22=u2v2.
-- A standard monomial has exponent of X11 or X22 zero; images are distinct.
theorem standard_monomial_injective (a b c d A B C D : Nat)
    (h1 : a=0 ∨ d=0) (h2 : A=0 ∨ D=0)
    (u1 : a+b=A+B) (u2 : c+d=C+D)
    (v1 : a+c=A+C) (_v2 : b+d=B+D) :
    a=A ∧ b=B ∧ c=C ∧ d=D := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

theorem monomial_reduction (a b c d : Nat) :
    let t := min a d
    let A := a-t
    let B := b+t
    let C := c+t
    let D := d-t
    (A=0 ∨ D=0) ∧ A+B=a+b ∧ C+D=c+d ∧ A+C=a+c ∧ B+D=b+d ∧ A+B+C+D=a+b+c+d := by
  dsimp; omega

-- Literal matrix identity for rank-one substitutions.
theorem rank_one_substitution (a b c d : R) : (a*c)*(b*d)-(a*d)*(b*c)=0 := by grind

#print axioms norm_mul
#print axioms dot_mul_left
#print axioms dot_mul_right
#print axioms conjugate_norm
#print axioms left_reconstruct
#print axioms hopf_norm
#print axioms param_left
#print axioms param_right
#print axioms rank_one_products
#print axioms product_dichotomy
#print axioms rank_one_dichotomy
#print axioms standard_monomial_injective
#print axioms monomial_reduction
#print axioms rank_one_substitution

end CubicTangent12
