import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option warningAsError true

namespace GradedSplits52

-- Coefficient lists are monic and in descending degree order, reduced mod p.
def mulQuad (p z : Nat) (cs : List Nat) : List Nat :=
  List.zipWith (fun a b => (a+b)%p) (cs++[0,0]) ([0,0]++cs.map fun c => (p-((z*c)%p))%p)

def apPoly (p u : Nat) (odds : List Nat) : List Nat :=
  odds.foldl (fun cs b => mulQuad p ((b*b*u)%p) cs) [1]

def scan (p a acc : Nat) : List Nat → List Nat
  | [] => []
  | b::bs => let v := (b+a*acc)%p; v::scan p a v bs

-- Horner recurrence: for degree n with descending coefficients c_0..c_n,
-- y_0=c_0, y_i=c_i+a*y_(i-1). Quotient by X-a is y_0..y_(n-1),
-- and the remainder is y_n. This tests each repeated linear root exactly.
def synth (p a : Nat) (cs : List Nat) : List Nat × Nat :=
  let ys := scan p a 0 cs
  (ys.dropLast, ys.getLast?.getD 0)

def peel (p a : Nat) : Nat → List Nat → List Nat × List Nat
  | 0, cs => ([],cs)
  | fuel+1, cs =>
    if cs.length ≤ 1 then ([],cs) else
      let (qs,r) := synth p a cs
      if r = 0 then
        let (rs,ds) := peel p a fuel qs
        (a::rs,ds)
      else ([],cs)

def splitRoots (p : Nat) (cs : List Nat) : Option (List Nat) :=
  let (rs,ds) := (List.range p).foldl (fun (rs,ds) a =>
    let (rt,qt) := peel p a cs.length ds
    (rs++rt,qt)) ([],cs)
  if ds = [1] then some rs else none

def splitCases (p : Nat) (odds : List Nat) (freeIndex : Nat) : List (Nat × Nat × List Nat) :=
  (List.range p).flatMap fun u => (List.range p).filterMap fun b =>
    (splitRoots p ((apPoly p u odds).set freeIndex b)).map fun rs => (u,b,rs)

theorem splits11 : splitCases 11 [1,3,5] 5 = [
 (0,0,[0,0,0,0,0,0]),
 (0,1,[0,2,6,7,8,10]),
 (0,10,[0,1,3,4,5,9]),
 (1,0,[1,3,5,6,8,10]),
 (3,0,[3,4,5,6,7,8]),
 (4,0,[1,2,5,6,9,10]),
 (5,0,[1,2,4,7,9,10]),
 (9,0,[2,3,4,7,8,9])] := by decide

theorem splits17 : splitCases 17 [1,3,5,7] 8 = [
 (0,0,[0,0,0,0,0,0,0,0]),
 (0,1,[3,5,6,7,10,11,12,14]),
 (0,16,[1,2,4,8,9,13,15,16]),
 (1,9,[1,3,5,7,10,12,14,16]),
 (2,8,[1,4,6,8,9,11,13,16]),
 (4,9,[2,3,6,7,10,11,14,15]),
 (8,8,[1,2,5,8,9,12,15,16]),
 (9,8,[2,3,4,8,9,13,14,15]),
 (13,9,[5,6,7,8,9,10,11,12]),
 (15,8,[1,2,4,7,10,13,15,16]),
 (16,9,[3,4,5,6,11,12,13,14])] := by decide

-- Additional semantic checks: every successful root list is either a
-- centered AP (allowing the constant multiset), or exactly a dilation of
-- the indicated quadratic-residue exception. List insertion sorts are
-- structural so the kernel can evaluate them.
def insertSorted (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::insertSorted a bs

def sort (xs : List Nat) : List Nat := xs.foldl (fun rs a => insertSorted a rs) []
def apRoots (p m t : Nat) : List Nat := sort ((List.range m).map fun i => ((2*i+p-(m-1))*t)%p)
def qrRoots (p m t : Nat) : List Nat :=
  if p = 11 then sort (0::((List.range (m-1)).map fun i => (t*(i+1)*(i+1))%p))
  else sort ((List.range m).map fun i => (t*(i+1)*(i+1))%p)

def isClassified (p m : Nat) (rs : List Nat) : Bool :=
  (List.range p).any (fun t => apRoots p m t == rs) ||
  (List.range (p-1)).any (fun t => qrRoots p m (t+1) == rs)

theorem classification11 : (splitCases 11 [1,3,5] 5).all (fun t => isClassified 11 6 t.2.2) = true := by rw [splits11]; decide

theorem classification17 : (splitCases 17 [1,3,5,7] 8).all (fun t => isClassified 17 8 t.2.2) = true := by rw [splits17]; decide

#print axioms splits11
#print axioms splits17
#print axioms classification11
#print axioms classification17

end GradedSplits52
