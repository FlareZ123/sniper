import Std
namespace Simple7

def sigma : List Nat := [2,5,0,3,6,1,4]

def standardize (p : List Nat) : List Nat := p.map (fun v => p.countP (fun w => w<v))

def remove (p : List Nat) (i : Nat) : List Nat :=
  standardize (((List.range p.length).filter (fun j => j != i)).map (fun j => p[j]!))

def interval (p : List Nat) (a len : Nat) : Bool :=
  let q := (p.drop a).take len
  let lo := q.foldl min p.length
  let hi := q.foldl max 0
  hi-lo == len-1

def simple (p : List Nat) : Bool :=
  p.length >= 4 && (List.range p.length).all (fun a =>
    (List.range (p.length+1)).all (fun len =>
      if 2 ≤ len && len < p.length && a+len ≤ p.length then !(interval p a len) else true))

def deletions : List (List Nat) := (List.range 7).map (remove sigma)

def distinctLists (ps : List (List Nat)) : Bool :=
  (List.range ps.length).all (fun i => (List.range ps.length).all (fun j =>
    if i < j then ps[i]! != ps[j]! else true))

theorem root_simple : simple sigma = true := by decide

theorem deletions_simple : deletions.all simple = true := by decide

theorem deletions_distinct : distinctLists deletions = true := by decide

theorem literal_deletions : deletions = [[4,0,2,5,1,3],[2,0,3,5,1,4],[1,4,2,5,0,3],
    [2,4,0,5,1,3],[2,5,0,3,1,4],[1,4,0,2,5,3],[2,4,0,3,5,1]] := by decide

-- Outward 10^-9 endpoints from the exact integer-weight entropy calculation.
theorem phase_upper : (1347717590 : Int) < 1348000000 := by decide

theorem phase_lower : (1361522292 : Int) - 7627189 > 1353000000 := by decide

#print axioms root_simple
#print axioms deletions_simple
#print axioms deletions_distinct
#print axioms literal_deletions
#print axioms phase_upper
#print axioms phase_lower
end Simple7
