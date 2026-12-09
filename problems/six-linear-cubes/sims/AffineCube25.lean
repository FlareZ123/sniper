import Std
open Lean.Grind Std
namespace AffineCube25
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

-- All coefficient lemmas below apply over characteristic-zero fields.
section Field
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def D (p q r s : R) : R := p*(r-s)+q*s
def E (p q r s : R) : R := p*(r^2-s^2)+q*s^2
def F (p q r s : R) : R := (r-s)*p^2+s*q^2

theorem mixedIdentities (x y p q r s : R) :
  x*(y^2-(y+r)^2)+(x+p)*((y+r)^2-(y+s)^2)+(x+q)*((y+s)^2-y^2) = 2*y*D p q r s+E p q r s /\
  y*(x^2-(x+q)^2)+(y+r)*((x+p)^2-x^2)+(y+s)*((x+q)^2-(x+p)^2) = 2*x*D p q r s+F p q r s := by
  unfold D E F
  constructor <;> grind

theorem rootElimination (p q r s : R) (hd : D p q r s=0) (he : E p q r s=0) : F p q r s=0 := by
  have h1 : E p q r s = p*(r-s)*r+s*D p q r s := by unfold D E; grind
  have h2 : F p q r s = p*(r-s)*(p-q)+q*D p q r s := by unfold D F; grind
  have h3 : p*(r-s)*r=0 := by grind
  by_cases h : p*(r-s)=0
  . grind
  . have hr : r=0 := by grind
    have hs : s ≠ 0 := by intro hh; apply h; grind
    have hpq : (q-p)*s=0 := by unfold D at hd; grind
    have hq : q=p := by grind
    grind

-- The three leading coefficients when both difference pairs vary.
theorem topCases (P Q Rr S : R) (hp : P ≠ 0 \/ Q ≠ 0) (hr : Rr ≠ 0 \/ S ≠ 0)
    (hd : D P Q Rr S=0) (he : E P Q Rr S=0) (hf : F P Q Rr S=0) :
    (P=0 /\ S=0 /\ Q≠0 /\ Rr≠0) \/
    (Rr=S /\ Q=0 /\ P≠0 /\ S≠0) \/
    (Rr=0 /\ P=Q /\ P≠0 /\ S≠0) := by
  have h1 : E P Q Rr S=P*(Rr-S)*Rr+S*D P Q Rr S := by unfold D E; grind
  have h2 : F P Q Rr S=P*(Rr-S)*(P-Q)+Q*D P Q Rr S := by unfold D F; grind
  by_cases h : P*(Rr-S)=0
  . by_cases hP : P=0
    . have hQ : Q≠0 := by grind
      have hS : S=0 := by unfold D at hd; grind
      exact Or.inl (by grind)
    . have hrs : Rr=S := by grind
      have hs : S≠0 := by grind
      have hQ : Q=0 := by unfold D at hd; grind
      exact Or.inr (Or.inl (by grind))
  . have hR : Rr=0 := by grind
    have hPQ : P=Q := by grind
    have hP : P≠0 := by intro hh; apply h; grind
    have hS : S≠0 := by grind
    exact Or.inr (Or.inr (by grind))

-- The linear coefficient of D and quadratic coefficient of E
-- for p=p0+P z, q=q0+Q z, r=r0+Rr z, s=s0+S z.
def D1 (p q r s P Q Rr S : R) := P*(r-s)+p*(Rr-S)+Q*s+q*S
def E2 (p q r s P Q Rr S : R) := p*(Rr^2-S^2)+2*P*(r*Rr-s*S)+q*S^2+2*Q*s*S

theorem bothMovingImpossible (p q r s P Q Rr S : R)
    (h0 : D p q r s ≠ 0) (h1 : D1 p q r s P Q Rr S=0)
    (h2 : E2 p q r s P Q Rr S=0)
    (hp : P ≠ 0 \/ Q ≠ 0) (hr : Rr ≠ 0 \/ S ≠ 0)
    (hd : D P Q Rr S=0) (he : E P Q Rr S=0) (hf : F P Q Rr S=0) : False := by
  rcases topCases P Q Rr S hp hr hd he hf with h | h | h
  . rcases h with ⟨hP,hS,hQ,hR⟩
    unfold D1 at h1; unfold E2 at h2
    have hA : p*Rr^2=0 := by grind
    have hp0 : p=0 := by grind
    have hB : Q*s=0 := by grind
    have hs0 : s=0 := by grind
    apply h0; unfold D; grind
  . rcases h with ⟨hrs,hQ,hP,hS⟩
    unfold D1 at h1; unfold E2 at h2
    have hA : P*(r-s)+q*S=0 := by grind
    have hB : q*S^2=0 := by grind
    have hq0 : q=0 := by grind
    have hC : P*(r-s)=0 := by grind
    have hrs0 : r=s := by grind
    apply h0; unfold D; grind
  . rcases h with ⟨hR,hPQ,hP,hS⟩
    unfold D1 at h1; unfold E2 at h2
    have hA : P*r+(q-p)*S=0 := by grind
    have hB : (q-p)*S^2=0 := by grind
    have hpq0 : p=q := by grind
    have hC : P*r=0 := by grind
    have hr0 : r=0 := by grind
    apply h0; unfold D; grind

-- If the second difference pair is constant, the linear coefficient
-- of E vanishes; if the first is constant, the linear coefficient of F does.
theorem secondConstant (P Q r s : R)
    (hd : P*(r-s)+Q*s=0) (hf : (r-s)*P^2+s*Q^2=0) :
    P*(r^2-s^2)+Q*s^2=0 := by
  have hA : P*(r-s)*(P-Q)=0 := by grind
  by_cases h : P*(r-s)=0
  . grind
  . have hPQ : P=Q := by grind
    have hP : P≠0 := by intro hh; apply h; grind
    have hB : P*r=0 := by grind
    have hr : r=0 := by grind
    grind

theorem firstConstant (p q Rr S : R)
    (hd : p*(Rr-S)+q*S=0) (he : p*(Rr^2-S^2)+q*S^2=0) :
    (Rr-S)*p^2+S*q^2=0 := by
  exact rootElimination p q Rr S hd he

-- Tangency equations in the paired singular-direction reduction.
theorem hesseBinary (A B C K X Y Z : R) (h : C*Z = -A*X-B*Y) :
    C^3*(X^3+Y^3+Z^3-3*K^2*X*Y*Z)=
      (C^3-A^3)*X^3+3*A*(K^2*C^2-A*B)*X^2*Y+
      3*B*(K^2*C^2-A*B)*X*Y^2+(C^3-B^3)*Y^3 := by
  grind

theorem tangentEliminate (A B C r q : R)
    (h1 : (C^3-A^3)*r^3+q*(A*r^2+B*r)+(C^3-B^3)=0)
    (h2 : 3*(C^3-A^3)*r^2+q*(2*A*r+B)=0) :
    (C^3-A^3)*r^3*(A*r+2*B)=(C^3-B^3)*(2*A*r+B) := by
  grind

theorem doubleRootZeroCoordinate (A B C K : R) (hB : B=C) (hK : K^2*C=A) :
    (C^3-B^3)=0 /\ 3*A*(K^2*C^2-A*B)=0 /\ 3*B*(K^2*C^2-A*B)=0 := by
  grind


-- Coordinates for a paired singular direction in the quotient by that direction.
theorem pairedRuling (a b c k S1 S2 S3 D2 D3 : R)
    (hS : a^2*S1+b^2*S2+c^2*S3=0)
    (hD2 : D2=c*k*S3) (hD3 : D3= -b*k*S2) :
    S1^3+S2^3+S3^3+3*(S2*D2^2+S3*D3^2)=
      S1^3+S2^3+S3^3-3*(a*k)^2*S1*S2*S3 := by
  grind

theorem tangentRulingEquation (b c k s t ss tt d e : R)
    (h : b*ss*d+c*tt*e+b*s*(c*k*tt)+c*t*(-b*k*ss)=0) :
    b*ss*d+c*tt*e+b*c*k*(tt*s-ss*t)=0 := by grind

-- The coefficient of the square of a general slope direction w on W.
-- This is the Segre factorization used to isolate the constant root.
theorem segrePencil (t y w2 w3 l0 lw : R) :
    (y*w3-t*y*w2)*(l0+y*lw)=
      y*(w3-t*w2)*l0+y^2*(w3-t*w2)*lw := by grind

end Field

-- Integer residue averaging, with no numerical search over slope vectors.
def signResidue (a : Int) : Int := if a%3=0 then 0 else if a%3=1 then 1 else -1

theorem residueRange (a : Int) : -1 <= signResidue a /\ signResidue a <= 1 := by
  unfold signResidue
  split
  . decide
  . split <;> decide

theorem residueAverage (u v : Int) :
    signResidue v+signResidue (v+u)+signResidue (v+2*u)=
      (if u%3=0 then 3*signResidue v else 0) := by
  unfold signResidue
  omega

theorem cubeResidue (a : Int) : a^3%9 = signResidue a%9 := by
  have h9 : (a^3)%9=((a%9)^3)%9 := by
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_emod, Int.emod_emod]
  have h3 : a%3=(a%9)%3 := by omega
  rw [h9]
  unfold signResidue
  rw [h3]
  have hs : a%9=0 \/ a%9=1 \/ a%9=2 \/ a%9=3 \/ a%9=4 \/ a%9=5 \/ a%9=6 \/ a%9=7 \/ a%9=8 := by omega
  rcases hs with h|h|h|h|h|h|h|h|h <;> rw [h] <;> decide

def lineSigns (xs : List (Int × Int)) (t : Int) : Int :=
  match xs with
  | [] => 0
  | (u,v)::ys => signResidue (v+t*u)+lineSigns ys t

-- A finite-list bound: with six coordinates, a sum of four of
-- the nonunit-coordinate signs forces four nonunit coordinates.
def zeroSigns (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => 0
  | (u,v)::ys => (if u%3=0 then signResidue v else 0)+zeroSigns ys

def nonunits (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => 0
  | (u,_)::ys => (if u%3=0 then 1 else 0)+nonunits ys

def units (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => 0
  | (u,_)::ys => (if u%3=0 then 0 else 1)+units ys

theorem lineAverage (xs : List (Int × Int)) :
    lineSigns xs 0+lineSigns xs 1+lineSigns xs 2=3*zeroSigns xs := by
  induction xs with
  | nil => simp [lineSigns,zeroSigns]
  | cons a xs ih =>
    rcases a with ⟨u,v⟩
    have h := residueAverage u v
    simp only [lineSigns,zeroSigns,Int.zero_mul,Int.add_zero,Int.one_mul]
    split at h <;> simp_all <;> omega

theorem signsBound (xs : List (Int × Int)) : zeroSigns xs <= nonunits xs := by
  induction xs with
  | nil => simp [zeroSigns,nonunits]
  | cons a xs ih =>
    rcases a with ⟨u,v⟩
    have h := (residueRange v).2
    simp only [zeroSigns,nonunits]
    split <;> omega

theorem unitCount (xs : List (Int × Int)) : nonunits xs+units xs=Int.ofNat xs.length := by
  induction xs with
  | nil => simp [nonunits,units]
  | cons a xs ih =>
    rcases a with ⟨u,v⟩
    simp only [nonunits,units,List.length_cons,Int.ofNat_eq_natCast,Int.natCast_add] at *
    split <;> omega

theorem exactFour (xs : List (Int × Int)) (hlen : xs.length=6) (hz : zeroSigns xs=4)
    (hu : 2 <= units xs) : nonunits xs=4 /\ units xs=2 := by
  have h1:= signsBound xs
  have h2:= unitCount xs
  rw [hlen] at h2
  change nonunits xs+units xs=6 at h2
  omega

theorem allFourPositive (xs : List (Int × Int)) (h : zeroSigns xs=nonunits xs) :
    forall a, a ∈ xs -> a.1%3=0 -> signResidue a.2=1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rcases x with ⟨u,v⟩
    have h1:=signsBound xs
    have h2:=(residueRange v).2
    simp only [zeroSigns,nonunits] at h
    by_cases h3:u%3=0
    . simp [h3] at h
      have hv: signResidue v=1 := by omega
      have h4: zeroSigns xs=nonunits xs := by omega
      intro a ha hau
      simp at ha
      rcases ha with ha|ha
      . rw [ha]; exact hv
      . exact ih h4 a ha hau
    . simp [h3] at h
      intro a ha hau
      simp at ha
      rcases ha with ha|ha
      . rw [ha] at hau; exact False.elim (h3 hau)
      . exact ih h a ha hau


-- Symbolic integer valuation consequences. These are not a formalization
-- of the 3-adic field or of the valuation computation for the gradients.
theorem sameSignValuationImpossible (k m h : Int)
    (hm : m=2*k-1) (hg : 2*h=m) : False := by omega

theorem oneUnitValuationImpossible (k m n h1 h2 : Int)
    (h : m+n=2*k-1) (hg1 : m=2*h1) (hg2 : m-n=2*h2) : False := by omega

theorem oppositeUnitValuations (k g1 g2 g3 vb vc : Int)
    (h1 : g1= -2*k) (h2 : g2=0) (h3 : g3=0)
    (hb : g2=g1+2*vb) (hc : g3=g1+2*vc) : vb=k /\ vc=k := by omega

theorem valuationParity (k ell : Int) : 1+2*k+2*ell ≠ 0 := by omega

#print axioms mixedIdentities
#print axioms rootElimination
#print axioms topCases
#print axioms bothMovingImpossible
#print axioms secondConstant
#print axioms firstConstant
#print axioms hesseBinary
#print axioms tangentEliminate
#print axioms doubleRootZeroCoordinate
#print axioms pairedRuling
#print axioms tangentRulingEquation
#print axioms segrePencil
#print axioms sameSignValuationImpossible
#print axioms oneUnitValuationImpossible
#print axioms oppositeUnitValuations
#print axioms valuationParity
#print axioms residueRange
#print axioms lineAverage
#print axioms residueAverage
#print axioms cubeResidue
#print axioms signsBound
#print axioms unitCount
#print axioms exactFour
#print axioms allFourPositive
end AffineCube25
