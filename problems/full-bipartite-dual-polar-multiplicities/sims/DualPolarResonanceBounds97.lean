import Std
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
set_option linter.unusedVariables false

namespace ResonanceBounds97

structure Iv where
  lo : Rat
  hi : Rat
deriving Repr

def scale : Rat := 10000000000000000000000

def rounded (l h : Rat) : Iv :=
  ⟨Rat.ofInt ((l*scale).floor)/scale, Rat.ofInt ((h*scale).ceil)/scale⟩
def point (x : Rat) : Iv := rounded x x
instance : OfNat Iv n := ⟨point (Rat.ofInt (Int.ofNat n))⟩
def add (a b : Iv) : Iv := rounded (a.lo+b.lo) (a.hi+b.hi)
def neg (a : Iv) : Iv := rounded (-a.hi) (-a.lo)
def sub (a b : Iv) : Iv := add a (neg b)
def mul (a b : Iv) : Iv :=
  let x := a.lo*b.lo
  let y := a.lo*b.hi
  let z := a.hi*b.lo
  let w := a.hi*b.hi
  rounded (min (min x y) (min z w)) (max (max x y) (max z w))
def inv (a : Iv) : Iv := rounded (1/a.hi) (1/a.lo)
def div (a b : Iv) : Iv := mul a (inv b)
def pow (a : Iv) : Nat → Iv
  | 0 => 1
  | n+1 => mul a (pow a n)
instance : Add Iv := ⟨add⟩
instance : Neg Iv := ⟨neg⟩
instance : Sub Iv := ⟨sub⟩
instance : Mul Iv := ⟨mul⟩
instance : Div Iv := ⟨div⟩
instance : HPow Iv Nat Iv := ⟨pow⟩

def goodDen (x : Iv) : Bool := decide (x.lo > 0 ∧ x.lo ≤ x.hi)
def inside (x : Iv) (l h : Rat) : Bool := decide (l < x.lo ∧ x.lo ≤ x.hi ∧ x.hi < h)
def iNat (n : Nat) : Iv := point (Rat.ofInt (Int.ofNat n))

structure State where
  U : Iv
  dc : Iv
  dq : Iv
  de : Iv
  du : Iv
  dz : Iv
  ok : Bool

def start (q e c : Iv) (N : Nat) : State :=
  let r := 1/q
  let v := 1/(e-1)^2
  let tau := e*v
  let w := tau*r^(2*N+1)
  let d := c-r^(N+1)
  let b := w/d
  let all := rounded (-1) 1
  ⟨rounded 0 b.hi, all, all, all, all, all,
   goodDen q && goodDen ((e-1)^2) && goodDen d⟩

def step (q e c : Iv) (k : Nat) (old : State) : State :=
  let r := 1/q
  let v := 1/(e-1)^2
  let tau := e*v
  let p := r^(k+1)
  let w := tau*r^(2*k+1)
  let d := c-p
  let J := d+old.U
  let U := w/J
  let qW := -iNat (2*k+1)*tau*r^(2*k+2)
  let eW := -(e+1)/(e-1)^3*r^(2*k+1)
  let qD := iNat (k+1)*r^(k+2)
  ⟨U, (0-U*(1+old.dc))/J, (qW-U*(qD+old.dq))/J,
      (eW-U*old.de)/J, (v*p-U*old.du)/J, (-v-U*old.dz)/J,
      old.ok && goodDen J && goodDen ((e-1)^3)⟩

def tailLoop (q e c : Iv) : Nat → State → State
  | 0, st => st
  | k+1, st => tailLoop q e c k (step q e c k st)

structure Output where
  fc : Iv
  fq : Iv
  fe : Iv
  alpha : Iv
  beta : Iv
  ok : Bool

def outputs (q e c : Iv) : Output :=
  let v := 1/(e-1)^2
  let tau := e*v
  let st := tailLoop q e c 6 (start q e c 6)
  ⟨q+1-2*c-st.U+(q-c)*st.dc,
   c-1-tau+st.U+(q-c)*st.dq,
   q*(e+1)/(e-1)^3+(q-c)*st.de,
   v-(q-c)*st.du,
   v+(q-c)*st.dz,
   st.ok⟩

def qbox : Iv := rounded (36779852/10000000) (36779853/10000000)
def cl : Rat := 2280367/1000000
def cu : Rat := 2280370/1000000
def lowerOutput : Output := outputs qbox qbox (point cl)
def upperOutput : Output := outputs qbox qbox (point cu)
def fullOutput : Output := outputs qbox qbox (rounded cl cu)

def constantsGood : Bool :=
  let out := fullOutput
  let a := out.alpha/out.fe
  let b := out.beta/out.fe
  let ep := -out.fq/out.fe
  let r := 1/qbox
  let c := b*(1+r)/(a*(1-ep))
  let upper := a*a/(4*b)
  let lower := a*a*r/(b*(1+r)^2)
  out.ok && goodDen out.fe && goodDen (a*(1-ep)) &&
  goodDen (4*b) && goodDen (b*(1+r)^2) &&
  inside out.alpha (1133432/10000000) (1133434/10000000) &&
  inside out.beta (456662/10000000) (456667/10000000) &&
  inside out.fe (8499985/10000000) (8499989/10000000) &&
  inside a (1333451/10000000) (1333454/10000000) &&
  inside b (537251/10000000) (537256/10000000) &&
  inside ep (-949523/1000000) (-949518/1000000) &&
  inside c (2628572/10000000) (2628605/10000000) &&
  inside upper (827396/10000000) (827406/10000000) &&
  inside lower (556244/10000000) (556252/10000000)

theorem tail_budgets :
    (9/4:Rat)-1/9 > 2 ∧
    (3/4:Rat)*(1/27) < 1/27 ∧
    ((1:Rat)+2*(1/54))/2 < 1 ∧
    (4/8:Rat)<1 := by decide +kernel

theorem maximizing_c_enclosure :
    lowerOutput.ok = true ∧ upperOutput.ok = true ∧
    lowerOutput.fc.lo > 0 ∧ upperOutput.fc.hi < 0 := by decide +kernel

theorem exact_constant_enclosures : constantsGood = true := by decide +kernel

#print axioms tail_budgets
#print axioms maximizing_c_enclosure
#print axioms exact_constant_enclosures
end ResonanceBounds97
