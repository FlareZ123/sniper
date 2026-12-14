import Std

namespace StrideGaussian50
structure Fr where
  num : Nat
  den : Nat
  deriving Repr

def q (n d : Nat) : Fr := ⟨n,d⟩
def one : Fr := q 1 1
def zero : Fr := q 0 1
def add (a b : Fr) : Fr := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def sub (a b : Fr) : Fr := q (a.num*b.den-b.num*a.den) (a.den*b.den)
def mul (a b : Fr) : Fr := q (a.num*b.num) (a.den*b.den)
def div (a b : Fr) : Fr := q (a.num*b.den) (a.den*b.num)
def sq (a : Fr) : Fr := mul a a
def cube (a : Fr) : Fr := mul (sq a) a
def le (a b : Fr) : Bool := decide (a.num*b.den ≤ b.num*a.den)
def mn (a b : Fr) : Fr := if le a b then a else b

def c (b : Fr) (odd : Bool) : Fr :=
  div (q 2 1) (if odd then add (q 3 1) (mul (q 2 1) b) else sub (q 3 1) b)
def d (b : Fr) (odd : Bool) : Fr :=
  if odd then mul (c b odd) (add (add one b) (mul (q 3 5) (sq b))) else c b odd

def expPartial (x : Fr) : Fr :=
  ((List.range 16).foldl (fun (ts : Fr × Fr) k =>
    let t := div (mul ts.1 x) (q (k+1) 1)
    (t,add ts.2 t)) (one,one)).2

def thetaCore (x : Fr) : Fr :=
  let r := div one (expPartial x)
  sq (add one (div (mul (q 2 1) r) (sub one (cube r))))

def asum (b : List Fr) : Fr := sub one (b.foldl (fun p t => mul p (sub one t)) one)
def sum (b : List Fr) : Fr := b.foldl add zero
def aratio (b : List Fr) : Fr :=
  let B := sum b
  if B.num == 0 then one else div (asum b) B

abbrev Box := List (Fr × Fr)

def bound (ps : List Bool) (box : Box) : Fr :=
  let data := ps.zip (box.take 3)
  let lo := data.map (fun x => x.2.1)
  let hi := data.map (fun x => x.2.2)
  let (u,v) := box[3]?.getD (zero,q 4 1)
  let blo := sum lo
  let bhi := sum hi
  let elo := add blo u
  let ehi := add bhi v
  let eta := data.foldl (fun z x => mul z (c (if x.1 then x.2.1 else x.2.2) x.1)) one
  let gam := data.foldl (fun z x => mul z (d x.2.2 x.1)) one
  let rr := if (add bhi u).num == 0 then one else
     div (add (mul bhi (aratio lo)) (div u (q 3 1))) (add bhi u)
  let R := if elo.num == 0 then rr else mn rr (div one elo)
  let F := mul (mul R (q 11 7)) (thetaCore (div (q 49 10) ehi))
  let G := if elo.num == 0 then F else
    mul (mn one (add (asum hi) (div v (q 3 1)))) (thetaCore (mul (q 2 1) elo))
  add eta (mul gam (mn F G))

def split (box : Box) (i : Nat) : Box × Box :=
  let (l,h) := box[i]?.getD (zero,one)
  let m := div (add l h) (q 2 1)
  (box.set i (l,m),box.set i (m,h))

def check (ps : List Bool) (box : Box) : List Nat → Bool
  | [] => le (bound ps box) one
  | i::is => if le (bound ps box) one then true else
      let (x,y) := split box i
      check ps x is && check ps y is

def schedule : List Nat := [3,3,0,1,2,3,0,1,2,3,0,1,2]
def parities : List (List Bool) :=
  [[false,false,false],[true,false,false],[true,true,false],[true,true,true]]
def root (ps : List Bool) : Box := ps.map (fun p => (zero,if p then q 1 2 else q 1 3)) ++ [(zero,q 4 1)]
def tail (ps : List Bool) : Fr :=
  let eta := ps.foldl (fun z p => mul z (c (if p then zero else q 1 3) p)) one
  let gam := ps.foldl (fun z p => mul z (d (if p then q 1 2 else q 1 3) p)) one
  add eta (mul gam (thetaCore (q 8 1)))
def certificate : Bool := parities.all (fun ps => check ps (root ps) schedule && le (tail ps) one)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_boxes : certificate = true := by decide

#print axioms all_boxes
end StrideGaussian50
