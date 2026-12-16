import Std

namespace BlockGaussian50

-- Unreduced positive rational arithmetic. All subtractions in the certificate
-- have nonnegative intended rational values; the denominator is never zero.
structure Fr where
  num : Nat
  den : Nat
  deriving Repr

def q (n d : Nat) : Fr := ⟨n,d⟩
def one : Fr := q 1 1
def add (a b : Fr) : Fr := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def sub (a b : Fr) : Fr := q (a.num*b.den-b.num*a.den) (a.den*b.den)
def mul (a b : Fr) : Fr := q (a.num*b.num) (a.den*b.den)
def div (a b : Fr) : Fr := q (a.num*b.den) (a.den*b.num)
def sq (a : Fr) : Fr := mul a a
def cube (a : Fr) : Fr := mul (sq a) a
def le (a b : Fr) : Bool := decide (a.num*b.den ≤ b.num*a.den)

def c (b : Fr) (odd : Bool) : Fr :=
  div (q 2 1) (if odd then add (q 3 1) (mul (q 2 1) b) else sub (q 3 1) b)
def d (b : Fr) (odd : Bool) : Fr :=
  if odd then mul (c b odd) (add (add one b) (mul (q 3 5) (sq b))) else c b odd

def expPartial (x : Fr) : Fr :=
  ((List.range 16).foldl (fun (ts : Fr × Fr) k =>
    let t := div (mul ts.1 x) (q (k+1) 1)
    (t,add ts.2 t)) (one,one)).2

def theta (B : Fr) : Fr :=
  let r := div one (expPartial (div (q 49 10) B))
  mul (q 11 7) (sq (add one (div (mul (q 2 1) r) (sub one (cube r)))))

def aratio (b : List Fr) : Fr :=
  let B := b.foldl add (q 0 1)
  if B.num == 0 then one else
    div (sub one (b.foldl (fun p t => mul p (sub one t)) one)) B

def endpoints (odd upperHalf : Bool) : Fr × Fr :=
  let mid := if odd then q 1 4 else q 1 6
  let max := if odd then q 1 2 else q 1 3
  if upperHalf then (mid,max) else (q 0 1,mid)

def bound (parities halfs : List Bool) : Fr :=
  let data := (parities.zip halfs).map (fun (p,h) => (p,endpoints p h))
  let lo := data.map (fun x => x.2.1)
  let hi := data.map (fun x => x.2.2)
  let eta := data.foldl (fun z x => mul z (c (if x.1 then x.2.1 else x.2.2) x.1)) one
  let gamma := data.foldl (fun z x => mul z (d x.2.2 x.1)) one
  add eta (mul (mul gamma (aratio lo)) (theta (hi.foldl add (q 0 1))))

def halfs : List (List Bool) :=
  [false,true].flatMap fun a => [false,true].flatMap fun b => [false,true].map fun c => [a,b,c]
def parities : List (List Bool) :=
  [[false,false,false],[true,false,false],[true,true,false],[true,true,true]]
def certificate : Bool :=
  parities.all (fun ps => halfs.all (fun hs => le (bound ps hs) one))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_boxes : certificate = true := by decide

#print axioms all_boxes
end BlockGaussian50
