import Std
namespace MonotoneCap5

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n j : Nat) : Nat := fact n / (fact j * fact (n-j))

def moment (n k j : Nat) (d z0 z1 : Int) : Int :=
  d * ((List.range (n+1)).foldl (fun acc l => acc +
    (choose n l * fact (l+j) * fact (n-l+k-j) * (fact (n+3) / fact (n+k+1)) : Nat) *
      z0^(n-l) * z1^l) 0)

abbrev V := List Int

def int0 (n stop : Nat) (ds zs : V) : Int :=
  (List.range stop).foldl (fun a i => a+moment n 0 0 ds[i]! zs[i]! zs[i+1]!) 0

def int1 (n stop : Nat) (ds zs f : V) : Int :=
  (List.range stop).foldl (fun a i => a+
    moment n 1 0 ds[i]! zs[i]! zs[i+1]! * f[i]! +
    moment n 1 1 ds[i]! zs[i]! zs[i+1]! * f[i+1]!) 0

def int2 (n stop : Nat) (ds zs f g : V) : Int :=
  (List.range stop).foldl (fun a i => a+
    moment n 2 0 ds[i]! zs[i]! zs[i+1]! * f[i]! * g[i]! +
    moment n 2 1 ds[i]! zs[i]! zs[i+1]! * (f[i]! * g[i+1]! + f[i+1]! * g[i]!) +
    moment n 2 2 ds[i]! zs[i]! zs[i+1]! * f[i+1]! * g[i+1]!) 0

def value (n pa ps pt : Nat) (leftS leftT absolute : Bool) (d1 d2 d3 d4 v : Int) : Int :=
  let ds := [d1,d2,d3,d4]
  let xs := [0,d1,d1+d2,d1+d2+d3,d1+d2+d3+d4]
  let b := xs[4]!
  let a := xs[pa]!
  let ell := b-a
  let zs := xs.map (fun x => v+b-x)
  let f (p : Nat) : V := (List.range 5).map (fun i => ell*xs[min i p]!)
  let w (p : Nat) : V := (List.range 5).map (fun i =>
    if i ≤ pa then ell*xs[min i p]!
    else if p ≤ i then xs[p]!*(b-xs[i]!)
    else (b-xs[p]!)*xs[i]! + a*(xs[p]!-xs[i]!))
  let fs := f ps
  let ft := f pt
  let ws := w ps
  let wt := w pt
  let F := int0 n 4 ds zs
  let Fa := int0 n pa ds zs
  let X := int1 n 4 ds zs xs
  let Xa := int1 n pa ds zs xs
  let sg : Int := if absolute then 1 else -1
  let Delta := X*Fa+sg*Xa*F
  let Ps := int1 n 4 ds zs fs
  let Pt := int1 n 4 ds zs ft
  let Ws := int1 n 4 ds zs ws
  let Wt := int1 n 4 ds zs wt
  let Ds := if leftS then int1 n pa ds zs fs * F else Ps*Fa
  let Dt := if leftT then int1 n pa ds zs ft * F else Pt*Fa
  let cs := F*int2 n 4 ds zs xs ws+sg*X*Ws
  let ct := F*int2 n 4 ds zs xs wt+sg*X*Wt
  let br := F*int2 n 4 ds zs ws wt +
    (if leftS then 0 else sg*F*int2 n 4 ds zs fs wt+Ps*Wt) +
    (if leftT then 0 else sg*F*int2 n 4 ds zs ft ws+Pt*Ws)
  Ds*ct+Dt*cs+Delta*br

def check (n pa ps pt : Nat) (leftS leftT : Bool) : Bool :=
  let norm := (value n pa ps pt leftS leftT true 1 1 1 1 1).toNat
  let base : Nat := 2^(norm.log2+2)
  let rad := 4*n+10
  let slots := rad^4
  let v := value n pa ps pt leftS leftT false (base : Int) ((base^rad : Nat) : Int)
      ((base^(rad^2) : Nat) : Int) ((base^(rad^3) : Nat) : Int) 1
  let top := base^slots
  let mask := ((top-1)/(base-1))*(base/2)
  decide (norm < base/2) && decide (0 ≤ v) && decide (v.toNat < top) &&
    (v.toNat &&& mask == 0)

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000000

theorem n1astRR : check 1 1 2 3 false false = true := by decide
#print axioms n1astRR
theorem n1satRR : check 1 2 1 3 false false = true := by decide
#print axioms n1satRR
theorem n1staRR : check 1 3 1 2 false false = true := by decide
#print axioms n1staRR
theorem n1staLL : check 1 3 1 2 true true = true := by decide
#print axioms n1staLL
theorem n1tsaLR : check 1 3 2 1 true false = true := by decide
#print axioms n1tsaLR
theorem n1staLR : check 1 3 1 2 true false = true := by decide
#print axioms n1staLR
theorem n1satLR : check 1 2 1 3 true false = true := by decide
#print axioms n1satLR
theorem n2astRR : check 2 1 2 3 false false = true := by decide
#print axioms n2astRR
theorem n2satRR : check 2 2 1 3 false false = true := by decide
#print axioms n2satRR
theorem n2staRR : check 2 3 1 2 false false = true := by decide
#print axioms n2staRR
theorem n2staLL : check 2 3 1 2 true true = true := by decide
#print axioms n2staLL
theorem n2tsaLR : check 2 3 2 1 true false = true := by decide
#print axioms n2tsaLR
theorem n2staLR : check 2 3 1 2 true false = true := by decide
#print axioms n2staLR
theorem n2satLR : check 2 2 1 3 true false = true := by decide
#print axioms n2satLR
theorem n3astRR : check 3 1 2 3 false false = true := by decide
#print axioms n3astRR
theorem n3satRR : check 3 2 1 3 false false = true := by decide
#print axioms n3satRR
theorem n3staRR : check 3 3 1 2 false false = true := by decide
#print axioms n3staRR
theorem n3staLL : check 3 3 1 2 true true = true := by decide
#print axioms n3staLL
theorem n3tsaLR : check 3 3 2 1 true false = true := by decide
#print axioms n3tsaLR
theorem n3staLR : check 3 3 1 2 true false = true := by decide
#print axioms n3staLR
theorem n3satLR : check 3 2 1 3 true false = true := by decide
#print axioms n3satLR
end MonotoneCap5
