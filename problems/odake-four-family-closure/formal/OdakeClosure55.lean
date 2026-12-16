import Std
namespace OdakeClosure55

def jE (n a : Rat) := 4*n*(n+a)
def jGap (n k a : Rat) := jE (n+k) a-jE n a
def wE (n b : Rat) := n*(n+b-1)
def wGap (n k b : Rat) := wE (n+k) b-wE n b

theorem jacobiInvolution (n a k : Rat) :
    jE (-a-n) a=jE n a ∧ jGap (-a-n) k a=jGap n (-k) a := by
  unfold jGap jE
  grind

theorem wilsonInvolution (n b k : Rat) :
    wE (1-b-n) b=wE n b ∧ wGap (1-b-n) k b=wGap n (-k) b := by
  unfold wGap wE
  grind

theorem jacobiGapDifference (n a k : Rat) :
    jGap n k a-jGap n (-k) a=8*k*(2*n+a) := by
  unfold jGap jE
  grind

theorem wilsonGapDifference (n b k : Rat) :
    wGap n k b-wGap n (-k) b=2*k*(2*n+b-1) := by
  unfold wGap wE
  grind

def awZ (u v B : Rat) := u+v-1-B
def awGap (u v r s : Rat) := (s-1)*u+(r-1)*v

theorem askeyWilsonInvolution (u v B r s : Rat) :
    awZ u v B=awZ v u B ∧ awGap v u r s=awGap u v s r := by
  unfold awZ awGap
  grind

theorem askeyWilsonGapDifference (u v r s : Rat) :
    awGap u v r s-awGap v u r s=(s-r)*(u-v) := by
  unfold awGap
  grind

theorem pairedRemainder (A B u v : Rat) (h1 : A*u+B=0)
    (h2 : A*v+B=0) (hne : u≠v) : A=0 ∧ B=0 := by
  grind

def jBeta (k s : Rat) := 4*k^2-4*k*s
def wBeta (k s : Rat) := k^2-k*s

theorem jacobiFirstIff (s : Rat) : jBeta 1 s < 0 ↔ 1<s := by
  unfold jBeta
  grind

theorem jacobiStepIff (k s : Rat) : jBeta (k+1) s < jBeta k s ↔ 2*k+1<s := by
  unfold jBeta
  grind

theorem wilsonFirstIff (s : Rat) : wBeta 1 s < 0 ↔ 1<s := by
  unfold wBeta
  grind

theorem wilsonStepIff (k s : Rat) : wBeta (k+1) s < wBeta k s ↔ 2*k+1<s := by
  unfold wBeta
  grind

def awBeta (u v r s : Rat) := (r-1)*u+(s-1)*v

theorem awFirstFactor (u v q qi : Rat) (h : q*qi=1) :
    q*awBeta u v q qi=(1-q)*(v-q*u) := by
  unfold awBeta
  grind

theorem awStepFactor (u v q qi r ri : Rat) (h : q*qi=1) (hr : r*ri=1) :
    q*r*(awBeta u v (q*r) (qi*ri)-awBeta u v r ri)=(1-q)*(v-q*r*r*u) := by
  unfold awBeta
  grind

theorem awFirstIff (u v q qi : Rat) (h : q*qi=1) (hq : 0<q) (hq1 : q<1) :
    awBeta u v q qi<0 ↔ v<q*u := by
  have hF := awFirstFactor u v q qi h
  have hp : 0 < 1-q := by grind
  have h1 := Rat.mul_neg_iff_of_pos_left (b := awBeta u v q qi) hq
  have h2 := Rat.mul_neg_iff_of_pos_left (b := v-q*u) hp
  rw [hF] at h1
  grind

theorem awStepIff (u v q qi r ri : Rat) (h : q*qi=1) (hr : r*ri=1)
    (hq : 0<q) (hq1 : q<1) (hR : 0<r) :
    awBeta u v (q*r) (qi*ri)<awBeta u v r ri ↔ v<q*r*r*u := by
  have hF := awStepFactor u v q qi r ri h hr
  have hp : 0 < 1-q := by grind
  have hqr := Rat.mul_pos hq hR
  have h1 := Rat.mul_neg_iff_of_pos_left (b := awBeta u v (q*r) (qi*ri)-awBeta u v r ri) hqr
  have h2 := Rat.mul_neg_iff_of_pos_left (b := v-q*r*r*u) hp
  rw [hF] at h1
  grind

/-- Horner evaluation and remainder modulo u^2-S*u+P, coefficients low first. -/
def eval (u : Rat) : List Rat → Rat
  | [] => 0
  | c::cs => c+u*eval u cs

def rem2 (S P : Rat) : List Rat → Rat × Rat
  | [] => (0,0)
  | c::cs =>
    let (a,b) := rem2 S P cs
    (a*S+b,c-a*P)

theorem rem2Correct (S P u : Rat) (h : u*u-S*u+P=0) (cs : List Rat) :
    eval u cs = (rem2 S P cs).1*u+(rem2 S P cs).2 := by
  induction cs with
  | nil => simp [eval,rem2] <;> grind
  | cons c cs ih =>
    simp [eval,rem2]
    grind

theorem pairedDivisorRemainder (S P u v : Rat) (cs : List Rat)
    (hu : u*u-S*u+P=0) (hv : v*v-S*v+P=0) (hne : u≠v)
    (h1 : eval u cs=0) (h2 : eval v cs=0) : rem2 S P cs = (0,0) := by
  have hu' := rem2Correct S P u hu cs
  have hv' := rem2Correct S P v hv cs
  have ha := pairedRemainder (rem2 S P cs).1 (rem2 S P cs).2 u v (by grind) (by grind) hne
  exact Prod.ext ha.1 ha.2

#print axioms jacobiInvolution
#print axioms wilsonInvolution
#print axioms jacobiGapDifference
#print axioms wilsonGapDifference
#print axioms askeyWilsonInvolution
#print axioms askeyWilsonGapDifference
#print axioms pairedRemainder
#print axioms jacobiFirstIff
#print axioms jacobiStepIff
#print axioms wilsonFirstIff
#print axioms wilsonStepIff
#print axioms awFirstFactor
#print axioms awStepFactor
#print axioms awFirstIff
#print axioms awStepIff
#print axioms rem2Correct
#print axioms pairedDivisorRemainder
end OdakeClosure55
