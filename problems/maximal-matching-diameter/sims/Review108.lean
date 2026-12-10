import Std
set_option warningAsError true
set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace DiameterReview108
-- Integer polynomial value/derivative at one; no floating point.
structure Stat where
  n : Int
  d : Int
  deriving Repr, DecidableEq, Inhabited

def Stat.add (x y : Stat) : Stat := ⟨x.n+y.n,x.d+y.d⟩
def Stat.mul (x y : Stat) : Stat := ⟨x.n*y.n,x.d*y.n+x.n*y.d⟩
def Stat.z (x : Stat) : Stat := ⟨x.n,x.d+x.n⟩
def Stat.det (x y : Stat) : Int := x.d*y.n-y.d*x.n
def Stat.scale (x : Stat) (k : Int) : Stat := ⟨k*x.n,k*x.d⟩
def zero : Stat := ⟨0,0⟩
def one : Stat := ⟨1,0⟩
def atom : Stat := ⟨1,1⟩
def paths : Array Stat := Id.run do
  let mut fs := #[one,one,atom]
  for i in [3:51] do
    fs := fs.push ((fs[i-2]!.add fs[i-3]!).z)
  return fs

-- All finite coefficients of the single-site comparison (shifted k-1).
def single (fs : Array Stat) (a b : Nat) : Bool :=
  let x := fs[a]!.mul fs[b]!
  let y := (fs[a-1]!.mul fs[b]!).add (fs[a]!.mul fs[b-1]!)
  let u := fs[a+b-1]!
  let v := u.add fs[a+b-2]!
  let A := x.det u
  let B := x.det v + y.det u
  let C := y.det v
  decide (0 ≤ A ∧ 0 ≤ 2*A+B ∧ 0 < A+B+C)

def singles : Bool :=
  let fs := paths
  (List.range 14).all fun i =>
    (List.range 14).all fun j =>
      if i ≤ j then single fs (i+2) (j+2) else true

theorem finite_single : singles = true := by decide +kernel

-- Enumerate the disjoint forced-edge choices. Each entry gives the number
-- of vertices deleted from the three segments and the number of chosen edges.
structure Pattern where
  a : Nat
  b : Nat
  c : Nat
  h : Nat
  deriving Repr, DecidableEq, Inhabited
def patterns (b : Nat) : List Pattern :=
  if b == 0 then
    ⟨0,0,0,1⟩ :: (List.range 2).flatMap (fun x => (List.range 2).map fun z => ⟨x,0,z,2⟩)
  else
    (List.range 3).flatMap fun u => (List.range 3).filterMap fun v =>
      let m := (if u == 2 then 1 else 0) + (if v == 2 then 1 else 0)
      if b == 1 && m == 2 then none
      else some ⟨if u == 1 then 1 else 0,m,if v == 1 then 1 else 0,2⟩

def two (fs : Array Stat) (a b c : Nat) : Stat :=
  (patterns b).foldl (fun w p =>
    let x := (fs[a-p.a]!.mul fs[b-p.b]!).mul fs[c-p.c]!
    let x := if p.h == 1 then x.z else x.z.z
    w.add x) zero

def checkRow (fs : Array Stat) (a : Nat) : Bool :=
  (List.range 15).all fun j =>
    let c := j+1
    (List.range 16).all fun b =>
      if a ≤ c && !(a == 1 && c == 1) && a+b+c ≥ 8 then
        decide (0 < (two fs a b c).det fs[a+b+c]!.z)
      else true

-- Separate rows keep kernel reduction memory small; all 15 rows are checked.
def finiteRows : List Bool := (List.range 15).map fun a => checkRow paths (a+1)
theorem finite_two : finiteRows = List.replicate 15 true := by decide +kernel

-- Direct tiling recurrence, valid for arbitrary pendant leaf multiplicities.
def tilings : List Int → Stat × Stat × Stat
  | [] => (one,one,one)
  | k::ks =>
    let (a,b,c) := tilings ks
    -- a,b: suffix totals when previous vertex is covered/uncovered;
    -- c: unrestricted suffix with its first vertex removed.
    let leaf := (a.scale k).z
    let edge := if ks.isEmpty then zero else c.z
    let allowed := leaf.add edge
    let uncovered := if k == 0 then b else zero
    (allowed.add uncovered,allowed,a)

def caterpillar (ks : List Int) : Stat := (tilings ks).1

def shortCheck : Bool :=
  let fs := paths
  (List.range 5).all fun j =>
    let p := j+3
    (List.range p).all fun i =>
      let a := i+1
      (List.range p).all fun h =>
        let c := h+1
        if a ≤ c && a+c ≤ p && !(a == 1 && c == 1) then
          let b := p-a-c
          let v := (two fs a b c).det fs[p]!.z
          if (a,b,c) == (1,2,4) then decide (v < 0)
          else decide (0 ≤ v)
        else true

theorem short_cases : shortCheck = true := by decide +kernel

def shortExt : List Int := (List.range 7).map fun j =>
  let ks := (List.range 9).map fun i =>
    (if i == 1 || i == 4 then 1 else 0) + (if i == j+1 then 1 else 0)
  (caterpillar ks).det paths[7]!.z

theorem short_extensions : shortExt.all (fun x => decide (0 < x)) = true := by decide +kernel

theorem short_broom : 0 < (caterpillar [0,1,0,0,1,0,0,0,0]).det (caterpillar [0,2,0,0,0,0,0,0,0]) := by decide +kernel

-- Integer scaled intervals: endpoints represent multiples of 1/1000000.
-- Products are outward-rounded by Euclidean division (positive scale).
def sc : Int := 1000000
structure Iv where
  lo : Int
  hi : Int
  deriving Repr, DecidableEq, Inhabited
def Iv.ofInt (x : Int) : Iv := ⟨x*sc,x*sc⟩
def Iv.add (a b : Iv) : Iv := ⟨a.lo+b.lo,a.hi+b.hi⟩
def Iv.neg (a : Iv) : Iv := ⟨-a.hi,-a.lo⟩
def Iv.sub (a b : Iv) : Iv := a.add b.neg
def Iv.mul (a b : Iv) : Iv :=
  let u := a.lo*b.lo; let v := a.lo*b.hi
  let w := a.hi*b.lo; let x := a.hi*b.hi
  ⟨min (min u v) (min w x) / sc, -((-max (max u v) (max w x))/sc)⟩
def Iv.frac (a b : Int) : Iv := ⟨a*sc/b,-((-a*sc)/b)⟩
instance : Add Iv := ⟨Iv.add⟩
instance : Sub Iv := ⟨Iv.sub⟩
instance : Mul Iv := ⟨Iv.mul⟩
instance : OfNat Iv n := ⟨Iv.ofInt n⟩
def E : Iv := ⟨-9788,9788⟩
def T : Iv := ⟨750588,759167⟩
def Delta : Iv := ⟨391920,431072⟩
def ell : Iv := ⟨411495,411496⟩
def gamma : Iv := ⟨-135503,-135502⟩

-- Small exact rational path quantities rounded outward.
def alpha (fs : Array Stat) (n : Nat) : Iv := Iv.frac fs[n]!.d fs[n]!.n
def tt (fs : Array Stat) (j : Nat) : Iv := Iv.frac fs[j-1]!.n fs[j]!.n
def dd (fs : Array Stat) (j : Nat) : Iv :=
  let x := fs[j]!; let y := fs[j-1]!
  Iv.frac (x.det y) (x.n*y.n)

def td (fs : Array Stat) (j : Option Nat) (i : Nat := 0) : Iv × Iv :=
  match j with
  | none => (T,Delta)
  | some n => (tt fs (n-i),dd fs (n-i))

def lengthGap (fs : Array Stat) (js : List (Option Nat)) (offset : Nat) : Iv :=
  let m := js.count none
  let s := js.foldl (fun acc j => match j with
    | none => acc
    | some n => acc + (alpha fs n - Iv.ofInt n * ell)) (0 : Iv)
  s + Iv.ofInt (Int.ofNat m-1)*gamma + Iv.ofInt offset*ell + Iv.ofInt (m+1)*E

def tailOne (fs : Array Stat) (a : Option Nat) : Bool :=
  let L := lengthGap fs [a,none] 1
  let (ta,da) := td fs a; let (tb,db) := td fs none
  let S := ta+tb; let R := 1+T
  let U := ta*da+tb*db; let V := T*Delta
  let B := L*(2+S+R)+V-U
  let C := L*(1+S)*(1+R)-(1+R)*U+(1+S)*V
  decide (0 < L.lo ∧ 0 < B.lo ∧ 0 < C.lo)

def tailOneCheck : Bool :=
  let fs := paths
  ((List.range 14).map (fun i => some (i+2)) ++ [none]).all (tailOne fs)

theorem infinite_single : tailOneCheck = true := by decide +kernel

def deleteMsg (fs : Array Stat) (j : Option Nat) (s : Nat) : Iv × Iv :=
  (List.range s).foldl (fun (w,l) i =>
    let (tj,dj) := td fs j i
    (w*tj,l+dj)) (1,0)

def tailTwo (fs : Array Stat) (a b c : Option Nat) : Iv :=
  let L := lengthGap fs [a,b,c] 0
  let ps := patterns (b.getD 2)
  ps.foldl (fun acc p =>
    let (wa,la) := deleteMsg fs a p.a
    let (wb,lb) := deleteMsg fs b p.b
    let (wc,lc) := deleteMsg fs c p.c
    acc + (wa*wb*wc)*(Iv.ofInt (Int.ofNat p.h-1)+L-la-lb-lc)) 0

def tailCheck : Bool :=
  let fs := paths
  let opts : List (Option Nat) := (List.range 15).map (fun i => some (i+1)) ++ [none]
  let bs : List (Option Nat) := (List.range 16).map some ++ [none]
  opts.all fun a => opts.all fun c => bs.all fun b =>
    if a.getD 16 ≤ c.getD 16 && !(a == some 1 && c == some 1) &&
       (a.isNone || b.isNone || c.isNone) then
      decide (0 < (tailTwo fs a b c).lo)
    else true

theorem infinite_two : tailCheck = true := by decide +kernel

-- Exact rational endpoint calculations for the root/error enclosures.
structure RI where
  lo : Rat
  hi : Rat
  deriving Repr

def RI.ofRat (x : Rat) : RI := ⟨x,x⟩
def RI.add (a b : RI) : RI := ⟨a.lo+b.lo,a.hi+b.hi⟩
def RI.neg (a : RI) : RI := ⟨-a.hi,-a.lo⟩
def RI.sub (a b : RI) : RI := a.add b.neg
def RI.mul (a b : RI) : RI :=
  let u := a.lo*b.lo; let v := a.lo*b.hi
  let w := a.hi*b.lo; let x := a.hi*b.hi
  ⟨min (min u v) (min w x),max (max u v) (max w x)⟩
def RI.div (a b : RI) : RI := a.mul ⟨1/b.hi,1/b.lo⟩
instance : Add RI := ⟨RI.add⟩
instance : Sub RI := ⟨RI.sub⟩
instance : Mul RI := ⟨RI.mul⟩
instance : Div RI := ⟨RI.div⟩
instance : OfNat RI n := ⟨RI.ofRat n⟩
def rr : RI := ⟨132471795/100000000,132471796/100000000⟩
abbrev encloses (i : Iv) (j : RI) : Prop :=
  (i.lo : Rat)/sc ≤ j.lo ∧ j.hi ≤ (i.hi : Rat)/sc

def rootCheck : Bool :=
  let r := rr
  let l := (r+1)/(2*r+3)
  let g := (0-(r+3))/((2*r+3)*(2*r+3))
  let cr := r*r*(r+1)/(2*r+3)
  let md := 9-6*r+4/r
  let q : Rat := 2/3
  let co : Rat := 3/4
  let ea := co*q^14*(1+14/5)/(1-co*q^14)
  let et := co*(q^14+q^15)/(1-co*q^15)
  let ti := (1/r)+⟨-et,et⟩
  let di := l+⟨-2*ea,2*ea⟩
  decide (r.lo^3-r.lo-1 < 0 ∧ 0 < r.hi^3-r.hi-1 ∧
    (1/(r*r*r)).hi < (4:Rat)/9 ∧ 4 < md.lo ∧ 0 < cr.lo ∧
    (4/(r*r*r*r*r*md*cr*cr)).hi < (9:Rat)/16 ∧
    ((2*r*r+1/r)/(md*(2*r+3)*(2*r+3))).hi < (1:Rat)/25 ∧
    ((9-3*r+1/r)/(md*md)).hi < (16:Rat)/25 ∧ -g.lo < (1:Rat)/5 ∧
    encloses ell l ∧ encloses gamma g ∧ encloses E ⟨-ea,ea⟩ ∧ encloses T ti ∧ encloses Delta di)

theorem root_and_error_bounds : rootCheck = true := by decide +kernel

#print axioms finite_single
#print axioms finite_two
#print axioms short_cases
#print axioms short_extensions
#print axioms short_broom
#print axioms infinite_single
#print axioms infinite_two
#print axioms root_and_error_bounds
end DiameterReview108
