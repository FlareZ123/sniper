import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace CuspCensus51

abbrev E := Int × Int

def addE (x y : E) : E := (x.1+y.1,x.2+y.2)
def subE (x y : E) : E := (x.1-y.1,x.2-y.2)
def mulE (x y : E) : E := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1+x.2*y.2)
def conjE (x : E) : E := (x.1+x.2,-x.2)
def normE (x : E) : Int := x.1*x.1+x.1*x.2+x.2*x.2
def ell (beta u : E) : Int := beta.1*u.1+(beta.1+beta.2)*u.2
def tau (r s : Int) (u : E) : Int := -s*u.1+r*u.2

def q8 (a b c d e f g h : Int) : Int :=
  a*a+a*b+b*b+c*c+c*d+d*d+e*e+e*f+f*f+g*g+g*h+h*h-
    (a*c+a*d+b*d+c*e+c*f+d*f+e*g+e*h+f*h)
def qBlock (a b c d : E) : Int := q8 a.1 a.2 b.1 b.2 c.1 c.2 d.1 d.2

def refl (left mid right : E) : E := addE (addE (mulE (0,-1) mid) right) (mulE (0,1) left)

theorem reflection_one (a b c d : E) : qBlock (refl (0,0) a b) b c d=qBlock a b c d := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩; rcases d with ⟨d1,d2⟩
  simp [qBlock,q8,refl,addE,mulE]
  grind

theorem reflection_two (a b c d : E) : qBlock a (refl a b c) c d=qBlock a b c d := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩; rcases d with ⟨d1,d2⟩
  simp [qBlock,q8,refl,addE,mulE]
  grind

theorem reflection_three (a b c d : E) : qBlock a b (refl b c d) d=qBlock a b c d := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩; rcases d with ⟨d1,d2⟩
  simp [qBlock,q8,refl,addE,mulE]
  grind

theorem reflection_four (a b c d : E) : qBlock a b c (refl c d (0,0))=qBlock a b c d := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩; rcases d with ⟨d1,d2⟩
  simp [qBlock,q8,refl,addE,mulE]
  grind

theorem reflection_order3 (a b c : E) : refl a (refl a (refl a b c) c) c=b := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩
  simp [refl,addE,mulE,Prod.mk.injEq]
  omega

-- The actual antiunitary C on a cap in the conjugate chain orientation.
def antiCap (a b c d : E) : E × E × E × E :=
  (conjE a,mulE (0,1) (conjE b),mulE (-1,1) (conjE c),mulE (-1,0) (conjE d))

theorem anti_cap_q (a b c d : E) :
  let (a',b',c',d'):=antiCap a b c d
  qBlock a' b' c' d'=qBlock a b c d := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩; rcases d with ⟨d1,d2⟩
  simp [antiCap,qBlock,q8,conjE,mulE]
  grind

-- HNF representative basis for E/beta E, beta=g(C+D*zeta).
theorem horizontal_basis (g C D : Int) :
  mulE (g*C,g*D) (C+D,-D)=(g*(C*C+C*D+D*D),0) := by
  simp [mulE,Prod.mk.injEq]
  grind

theorem vertical_basis (g C D r s : Int) (h : r*D+s*(C+D)=1) :
  mulE (g*C,g*D) (r,s)=(g*(r*C-s*D),g) := by
  simp [mulE,Prod.mk.injEq]
  constructor <;> grind

theorem change_of_basis_det (C D r s : Int) (h : r*D+s*(C+D)=1) :
  (C+D)*s-(-D)*r=1 := by grind

-- Bezout cross-level and central coordinate are a literal unimodular pair.
theorem central_coords (P Q r s a b : Int) (h : P*r+Q*s=1) :
  r*(P*a+Q*b)-Q*(-s*a+r*b)=a ∧
  s*(P*a+Q*b)+P*(-s*a+r*b)=b := by
  constructor <;> grind

theorem central_step (P Q r s a b j : Int) (h : P*r+Q*s=1) :
  P*(a+j*Q)+Q*(b-j*P)=P*a+Q*b ∧
  tau r s (a+j*Q,b-j*P)=tau r s (a,b)-j := by
  simp [tau]
  constructor <;> grind

-- A one-coordinate unipotent correction is the exact shift used by the census.
def cross (x y : E) : Int := x.1*y.1+x.1*y.2+x.2*y.2
def localQ (left mid right : E) : Int := normE mid-cross left mid-cross mid right
def lambda (left mid right : E) : E := subE (subE (mulE (1,1) mid) right) (mulE (0,1) left)
def du (beta k left mid right : E) : E :=
  addE (mulE beta (normE k,0)) (mulE (conjE k) (lambda left mid right))

theorem local_shift_level (beta k left mid right : E) :
  ell beta (du beta k left mid right)=
    localQ left (addE mid (mulE beta k)) right-localQ left mid right := by
  rcases beta with ⟨c,d⟩; rcases k with ⟨r,s⟩; rcases left with ⟨a,b⟩
  rcases mid with ⟨x,y⟩; rcases right with ⟨e,f⟩
  simp [ell,du,localQ,normE,addE,mulE,conjE,lambda,subE,cross]
  grind

-- The orientation-reversal action on the central coordinate, for any linear J
-- with J(kappa)=-kappa and J(u0)=(a,b).  Here u0=(r,s), kappa=(Q,-P).
theorem anti_central_tau (P Q r s t j a b : Int) (h : P*r+Q*s=1) :
  tau r s (t*a+j*Q,t*b-j*P) = t*tau r s (a,b)-j := by
  simp [tau]
  grind

theorem central_coprime_vanish (m p d x y k : Int)
    (bezout : x*m+y*p=1) (ann : m*d=p*k) : p ∣ d := by
  refine ⟨x*k+y*d,?_⟩
  grind

-- At a good inert prime the relative p^(1-s) gain for complex rank s
-- dominates all lower-rank contributions, uniformly in valuation a>=1.
theorem prime_gain_exponent (a s : Nat) (ha : 1≤a) (hs : 3≤s) (hs8 : s≤8) :
  7+2*a*s ≤ 16*a+s-1 := by
  have h : s=3 ∨ s=4 ∨ s=5 ∨ s=6 ∨ s=7 ∨ s=8 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> omega

-- Telescoping the central weight of any walk after a potential change.
def weights (l : List (Int × Int × Int)) : Int := (l.map fun x => x.2.1).sum
def residuals (l : List (Int × Int × Int)) : Int := (l.map fun x => x.1+x.2.1-x.2.2).sum
-- Chain records (potential at source, edge weight, potential at target).
def chain (a b : Int) : List (Int × Int × Int) → Prop
  | [] => a=b
  | (x,_w,y)::l => x=a ∧ chain y b l

theorem potential_telescopes (l : List (Int × Int × Int)) (a b : Int) (h : chain a b l) :
  weights l=b-a+residuals l := by
  induction l generalizing a with
  | nil => simp [chain] at h; simp [weights,residuals,h]
  | cons x l ih =>
    rcases x with ⟨x,w,y⟩
    simp [chain] at h
    obtain ⟨hx,hy⟩:=h
    have hh:=ih y hy
    simp [weights,residuals] at *
    omega

#print axioms reflection_one
#print axioms reflection_two
#print axioms reflection_three
#print axioms reflection_four
#print axioms reflection_order3
#print axioms anti_cap_q
#print axioms horizontal_basis
#print axioms vertical_basis
#print axioms change_of_basis_det
#print axioms central_coords
#print axioms central_step
#print axioms local_shift_level
#print axioms anti_central_tau
#print axioms central_coprime_vanish
#print axioms prime_gain_exponent
#print axioms potential_telescopes
end CuspCensus51
