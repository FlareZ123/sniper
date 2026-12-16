import Std

/-! Independent finite numerator checks for the eight nonhook sectors.
The numerator is over D = product (1-t^i)^2 for i=1,...,7.
The analytic dimension argument and character-row checks are separate. -/
namespace EightNonhookHilbert52
abbrev Poly := List Int
abbrev Family := List Nat × Nat × Nat
abbrev Term := Int × Nat × Nat

def cap : Nat := 100
def zero : Poly := List.replicate cap 0
def one : Poly := 1 :: List.replicate (cap-1) 0
def add (a b : Poly) : Poly := List.zipWith (· + ·) a b
def sub (a b : Poly) : Poly := List.zipWith (· - ·) a b
def scale (c : Int) (a : Poly) : Poly := a.map (c * ·)
def shift (a : Poly) (k : Nat) : Poly := (List.replicate k 0 ++ a).take cap
def factor (a : Poly) (k : Nat) : Poly := sub a (shift a k)
def factors (r s : Nat) : List Nat :=
  ((List.range 7).map (·+1)).flatMap (fun i => List.replicate (2 - (if i ≤ r then 1 else 0) - (if i ≤ s then 1 else 0)) i)
def term (b r s : Nat) : Poly := shift ((factors r s).foldl factor one) b

def rows : Nat → Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | n+1, lo, hi => (List.range (hi+1-lo)).flatMap fun i =>
      (rows n lo (lo+i)).map ((lo+i) :: ·)

def noncontainTerms (mu : List Nat) : List (Nat × Nat × Nat) :=
  (List.range mu.length).flatMap fun i =>
    let c := mu[i]?.getD 0
    (List.range (i+1)).flatMap fun r =>
      (rows (i-r) c (mu.headD 0 - 1)).filterMap fun v =>
        if (v.zip ((mu.drop r).take (i-r))).all (fun (a,b) => a ≥ b)
        then some (r*mu.headD 0+v.sum,r,c-1) else none

def check (mu : List Nat) (fam : List Family) (rhs : List Term) : Bool :=
  let ns := noncontainTerms mu
  let rs := ((List.range 8).map (fun l => (l,l,0)))
  let fs := fam.map (fun (b,l,m) => (b.sum+(l-b.length)*m,l-b.length,0))
  let es := rhs.map (fun (_,b,d) => (b,d,0))
  let within := (rs++fs++ns++es).all (fun (b,r,s) => b + (factors r s).sum < cap)
  let r := rs.foldl (fun p (b,l,s) => add p (term b l s)) zero
  let r := fs.foldl (fun p (b,l,s) => sub p (term b l s)) r
  let r := ns.foldl (fun p (b,l,s) => sub p (term b l s)) r
  let e := rhs.foldl (fun p (c,b,d) => add p (scale c (term b d 0))) zero
  within && r == e

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem shape62 : check [6, 2] [([1, 1, 1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1],7,2),([1, 1],7,2),([1],7,2),([],7,2),([1, 1, 1],6,3),([1, 1],6,2),([1],6,2),([],6,2)] [] = true := by decide
#print axioms shape62

theorem shape53 : check [5, 3] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1, 1, 1],7,2),([],6,2),([1],6,2),([1, 1],6,2),([1, 1, 1],6,3),([],5,3),([2],5,3),([2, 2],5,3)] [(1,17,4)] = true := by decide
#print axioms shape53

theorem shape44 : check [4, 4] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([],6,2),([1],6,3),([1, 2],6,3),([1, 1],6,3)] [(1,20,5)] = true := by decide
#print axioms shape44

theorem shape521 : check [5, 2, 1] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1, 1, 1],7,2),([],6,2),([1],6,2),([1, 1],6,2),([1, 1, 1],6,2),([1, 1, 1, 1],6,4),([1, 1, 1, 1, 3, 3],6,3),([],5,3),([2],5,3),([2, 2],5,3),([2, 2, 2],5,3),([2, 2, 2, 2, 3],5,3),([1],5,3),([1, 2],5,3),([1, 1],5,3)] [(1,11,2),(-1,14,2)] = true := by decide
#print axioms shape521

theorem shape431 : check [4, 3, 1] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1, 1, 1],7,2),([],6,2),([1],6,2),([1, 1],6,2),([1, 1, 1],6,2),([1, 1, 1, 1],6,4),([1, 1, 1, 1, 3, 3],6,3),([],5,3),([2],5,3),([2, 2],5,3),([1],5,3),([1, 2],5,3),([1, 1],5,3)] [(1,11,4),(-1,13,4),(-1,14,4),(-1,15,4),(2,16,4),(1,17,4),(1,18,4),(-1,20,4)] = true := by decide
#print axioms shape431

theorem shape422 : check [4, 2, 2] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1, 1, 1],7,2),([],6,2),([1],6,2),([1, 1],6,2),([1, 1, 1],6,3),([1, 1, 1, 2],6,3),([1, 1, 1, 2, 2],6,3),([],5,3),([2],5,3),([2, 2],5,3),([1],5,3),([1, 2],5,3),([1, 1],5,4)] [(1,12,4),(-1,15,4),(1,19,4)] = true := by decide
#print axioms shape422

theorem shape4211 : check [4, 2, 1, 1] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1, 1, 1],7,2),([],6,2),([1],6,2),([1, 1],6,2),([1, 1, 1],6,2),([1, 1, 1, 1],6,4),([1, 1, 1, 1, 3, 3],6,3),([],5,2),([1],5,3),([1, 2],5,3),([1, 2, 2],5,4),([1, 2, 2, 3, 3],5,3),([1, 1],5,3),([3, 3],4,4),([2],4,4)] [(1,11,4),(2,12,4),(-3,14,4),(-3,15,4),(2,17,4),(3,18,4),(2,19,4),(-1,20,4),(-2,21,4)] = true := by decide
#print axioms shape4211

theorem shape332 : check [3, 3, 2] [([],7,2),([1],7,2),([1, 1],7,2),([1, 1, 1],7,2),([1, 1, 1, 1],7,2),([1, 1, 1, 1, 1],7,2),([],6,2),([1],6,2),([1, 1],6,2),([1, 1, 1],6,3),([],5,3),([2],5,3),([2, 2],5,3),([1, 2],5,3)] [(1,16,4),(1,17,4)] = true := by decide
#print axioms shape332

end EightNonhookHilbert52
