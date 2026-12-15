import Std

namespace MLQuadratic86

/-- Integer endpoints represent an interval scaled by 10^30. -/
abbrev Box := Int × Int
def S : Int := 10^30

def ceilDiv (n d : Int) : Int := -((-n) / d)
def exact (n : Int) : Box := (n*S,n*S)
def add (a b : Box) : Box := (a.1+b.1,a.2+b.2)
def neg (a : Box) : Box := (-a.2,-a.1)
def sub (a b : Box) : Box := add a (neg b)
def mul (a b : Box) : Box :=
  let p := a.1*b.1; let q := a.1*b.2; let r := a.2*b.1; let s := a.2*b.2
  ((min (min p q) (min r s))/S, ceilDiv (max (max p q) (max r s)) S)
def divPos (a : Box) (d : Int) : Box := (a.1/d, ceilDiv a.2 d)
def scl (a : Box) (k : Int) : Box := mul a (exact k)
def invPos (a : Box) : Box := (S*S/a.2, ceilDiv (S*S) a.1)
def inv (a : Box) : Box := if a.1 > 0 then invPos a else neg (invPos (neg a))
def div (a b : Box) : Box := mul a (inv b)
def sq (a : Box) : Box := mul a a

def piBox : Box := (3141592653589793238462643383279,3141592653589793238462643383280)
def gammaBox : Box := (577215664901532860606509878916,577215664901532860606512090752)
def logHalfBox : Box := (451582705289454864726195229894,451582705289454864726195229896)
def logPiBox : Box := (1144729885849400174143427351352,1144729885849400174143427351355)

/-- The sum of the reciprocal powers 1/j^m for j=1,...,n. -/
def harmonic (n m : Nat) : Box :=
  (List.range n).foldl (fun h j => add h (divPos (exact 1) ((Int.ofNat (j+1))^m))) (exact 0)

structure State where
  w : Box
  fa : Box
  faa : Box
  fat : Box

/-- Exact outward recurrence for the first 30 terms of the derivative series.
    b=beta at a=2, q=beta'(a), and t=pi/2 or pi respectively. -/
def derivs (b q : Nat) : State :=
  let t := if b=1 then divPos piBox 2 else piBox
  let lt := if b=1 then logHalfBox else logPiBox
  let t2 := sq t
  let it := invPos t
  let p2 := divPos (sq piBox) 6
  (List.range 30).foldl (fun st k =>
    let n := 2*k+b
    let psi := sub (harmonic (n-1) 1) gammaBox
    let psi1 := sub p2 (harmonic (n-1) 2)
    let A := sub (scl lt k) (scl psi (k+q))
    let v := mul st.w A
    let va := mul st.w (sub (sq A) (scl psi1 ((k+q)^2)))
    let vt := mul st.w (mul it (scl (add (scl A 2) (exact 1)) k))
    let w' := neg (divPos (mul st.w t2) (n*(n+1)))
    ⟨w', add st.fa v, add st.faa va, add st.fat vt⟩)
    ⟨exact 1, exact 0, exact 0, exact 0⟩

/-- A tail below 10^-33 is enclosed by one grid unit, 10^-30. -/
def pad (a : Box) : Box := (a.1-1,a.2+1)
def quadratic (b q : Nat) : Box × Box :=
  let d := derivs b q
  let ft := if b=1 then exact (-1) else neg (invPos piBox)
  let ftt := if b=1 then exact 0 else scl (invPos (sq piBox)) 2
  let c := div (pad d.fa) ft
  let d2 := neg (div (add (sub (pad d.faa) (scl (mul c (pad d.fat)) 2))
                       (mul (sq c) ftt)) (scl ft 2))
  (c,d2)

/-- The scalar analytic tail ratio bound for k>=30 is decreasing in k.
    Here we check its endpoint and the tail constant exactly. -/
def fact (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1

theorem tailConstants :
  ((32 : Rat)/31)^4*((22 : Rat)/7)^2/(61*62) < 1/2 ∧
  40*(31 : Rat)^4*((22 : Rat)/7)^60/(fact 60 : Rat) < 1/(10 : Rat)^33 := by
  decide +kernel

/-- All output intervals are strictly inside these 15-decimal brackets.
    Inputs and the analytic tail enclosure are hypotheses of the real-analysis
    bridge; the following is a finite integer certificate, not a theorem about
    real Mittag-Leffler functions in Std-only Lean. -/
def inside15 (a : Box) (lo hi : Int) : Bool :=
  decide (lo*10^15 < a.1 ∧ a.1 ≤ a.2 ∧ a.2 < hi*10^15)

theorem beta1 : inside15 (quadratic 1 0).1 (-129291555236964) (-129291555236963) = true ∧
                inside15 (quadratic 1 0).2 297319368603204 297319368603205 = true := by
  decide +kernel

theorem beta2 : inside15 (quadratic 2 0).1 1041685811636407 1041685811636408 = true ∧
                inside15 (quadratic 2 0).2 2291122102369329 2291122102369330 = true := by
  decide +kernel

theorem betaDiagonal : inside15 (quadratic 2 1).1 (-810251240346059) (-810251240346058) = true ∧
                       inside15 (quadratic 2 1).2 502419047202228 502419047202229 = true := by
  decide +kernel

#print axioms tailConstants
#print axioms beta1
#print axioms beta2
#print axioms betaDiagonal
end MLQuadratic86
