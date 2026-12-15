import Std

/-! Kernel-decided exact rational bounds for the cross-cutoff extension.
The analytic derivation and full theorem remain in the companion manuscript. -/
namespace LongCycleCrossBounds22
set_option maxRecDepth 20000
set_option maxHeartbeats 0

structure Q where
  num : Int
  den : Int

def qAdd (a b : Q) : Q := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def qSub (a b : Q) : Q := ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩
def qMul (a b : Q) : Q := ⟨a.num*b.num,a.den*b.den⟩
def qDiv (a b : Q) : Q := ⟨a.num*b.den,a.den*b.num⟩
instance (n : Nat) : OfNat Q n := ⟨⟨Int.ofNat n,1⟩⟩
instance : Coe Nat Q := ⟨fun n => ⟨Int.ofNat n,1⟩⟩
instance : Add Q := ⟨qAdd⟩
instance : Sub Q := ⟨qSub⟩
instance : Mul Q := ⟨qMul⟩
instance : Div Q := ⟨qDiv⟩
def qPow (a : Q) : Nat → Q
  | 0 => 1
  | n+1 => qMul a (qPow a n)
instance : HPow Q Nat Q := ⟨qPow⟩
def qLt (a b : Q) : Prop := 0<a.den ∧ 0<b.den ∧ a.num*b.den<b.num*a.den
instance : LT Q := ⟨qLt⟩
instance (a b : Q) : Decidable (a < b) :=
  inferInstanceAs (Decidable (0<a.den ∧ 0<b.den ∧ a.num*b.den<b.num*a.den))
def eqv (a b : Q) : Prop := 0<a.den ∧ 0<b.den ∧ a.num*b.den=b.num*a.den
instance (a b : Q) : Decidable (eqv a b) :=
  inferInstanceAs (Decidable (0<a.den ∧ 0<b.den ∧ a.num*b.den=b.num*a.den))


def neg (a : Q) : Q := ⟨-a.num, a.den⟩
def positivePart (a : Q) : Q := if a.num > 0 then a else 0
def signed (a : Q) (rev : Bool) (d : Nat) : Q := if rev && d % 2 == 1 then neg a else a

def mu (a : Nat) : Int := match a with
  | 1 | 6 => 1
  | 2 | 3 | 5 | 7 => -1
  | _ => 0

def harm (k : Nat) : Q := ((List.range (k-1)).map fun j => (1 : Q) / (j+1 : Nat)).sum

def coeff (k d : Nat) : Q :=
  (if d == 0 then harm k else 0) -
  ((List.range (k-1)).map fun j0 =>
    let j := j0+1
    ((List.range j).map fun a0 =>
      let a := a0+1
      if j%a == 0 && (d+j/a)%j == 0 then
        Q.mk (mu a) (Int.ofNat (d+j/a))
      else 0).sum).sum

def logMass (k : Nat) (rev pos : Bool) : Q :=
  4 * ((List.range 23).map fun i =>
    let d := i+2
    let c := signed (coeff k d) rev d
    positivePart (if pos then c else neg c) * (1/2 : Q)^d).sum + 24/(2:Q)^24

def divisorMass : Q := ((List.range 8).map fun j0 =>
  let j := j0+1
  ((List.range j).filter (fun a0 => j%(a0+1) == 0)).length / (j : Q)).sum

theorem logarithmTailBound : divisorMass < 6 := by decide

theorem zeroConstantLinear : (List.range 7).all (fun i =>
    decide (eqv (coeff (i+3) 0) 0 ∧ eqv (coeff (i+3) 1) 0)) = true := by decide

theorem signedLogBounds : (List.range 7).all (fun i =>
    [false,true].all (fun rev => decide
      (logMass (i+3) rev true < 17/200 ∧ logMass (i+3) rev false < 7/10))) = true := by decide

theorem smallUniformBounds :
    1/(1-harm 9/256)^256 < 16 ∧
    (64 : Q)*3^21*(3/4 : Q)^129 < 1/19000 ∧
    1/(1-((17/200 : Q)+7/10)/4)<5/4 ∧
    (9/4 : Q)/18999<1/8000 ∧
    (7/10 : Q)+1/2000<71/100 ∧
    (17/200 : Q)/(1-(17/200 : Q)/4)+1/2000<1/10 := by decide

def largeLogMass : Q :=
  ((List.range 20).map fun j0 =>
    let j := j0+10
    let divs := ((List.range j).map (·+1)).filter (fun a => j%a==0 && a%4!=0 && a%9!=0)
    ((divs.filter (·>1)).map fun a => (1/2 : Q)^(j-j/a)/(j:Q)).sum +
    (divs.map fun a => (1/2 : Q)^(2*j-j/a)).sum / (2*(j:Q)*(1-(1/2:Q)^10))).sum +
  (3/2 : Q)*(71/100:Q)^30/(1-71/100)

theorem largeLogMassBound : (1/2 : Q)<(71/100:Q)^2 ∧
    (1/2 : Q)^30 < 1/2 ∧ largeLogMass<7/1000 := by decide

theorem largeUniformBounds :
    1/(1-(255/100 : Q)/256)^256 < 16 ∧
    (2 : Q)*(7/993)+256*(50/93:Q)^64*16<3/200 ∧
    (129/128 : Q)^2*(50/93:Q)<1 ∧
    4*(3/200 : Q)<1/10 := by decide

def dev (q : Q) : Q := (81/100 : Q)*q/(q*q-71/100)
def L (r : Q) : Q := 2*(r/(1-r)^2+2*r/(1-r))
def lo : Q := 1-71/400
def lo4 : Q := 1-71/1600
def hi : Q := 41/40

theorem incrementBounds : dev 2+dev 3<4/5 ∧ dev 3+dev 4<51/100 := by decide

theorem rootNeighborBound : lo/hi-1/7-2/49>1/2 := by decide

theorem crossModalMargins : lo*(1/5)>hi*(9/5)*(2/50+L (1/2500)) ∧
    lo4*(49/100)>hi*(9/5)*(2/25+L (1/50)) := by decide

#print axioms logarithmTailBound
#print axioms zeroConstantLinear
#print axioms signedLogBounds
#print axioms smallUniformBounds
#print axioms largeLogMassBound
#print axioms largeUniformBounds
#print axioms incrementBounds
#print axioms rootNeighborBound
#print axioms crossModalMargins
end LongCycleCrossBounds22
