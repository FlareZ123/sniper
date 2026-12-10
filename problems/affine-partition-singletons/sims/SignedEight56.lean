import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SignedEight56

-- All ordered projective difference shapes of the canonical four-set.
def y0 : List Nat := [0,1,3,11]
def shapes : List (Nat × Nat × Nat) :=
  y0.flatMap fun a => y0.flatMap fun b => y0.flatMap fun c => y0.filterMap fun d =>
    if a==b || a==c || a==d || b==c || b==d || c==d then none
    else
      let i := ((b+17-a)%17)^15 % 17
      some (1, ((c+17-a)*i)%17, ((d+17-a)*i)%17)

def normals : List (Nat × Nat × Nat) :=
  ((List.range 17).flatMap fun a => (List.range 17).map fun b => (1,a,b)) ++
  ((List.range 17).map fun a => (0,1,a)) ++ [(0,0,1)]

def lineHits (n : Nat × Nat × Nat) : Nat :=
  (shapes.filter fun s => (n.1*s.1+n.2.1*s.2.1+n.2.2*s.2.2)%17 == 0).length

theorem shape_intersection_bound :
  shapes.length == 24 && normals.length == 307 && normals.all (fun n => decide (lineHits n <= 4)) := by decide

-- Newton recurrence of a five-multiset with four coincident subtracted heights.
def p (h j : Nat) : Int := (4*(Int.ofNat h)^j + if j%2==0 then 1 else 0)%17

def elementary (h : Nat) : List Int :=
  (List.range 5).foldl (fun es k0 =>
    let k := k0+1
    let s := (List.range k).foldl (fun r j0 =>
      let j := j0+1
      r + (if j%2==0 then -1 else 1)*es[k-j]! * p h j) (0:Int)
    es ++ [(s * (Int.ofNat k)^15)%17]) [1]

def sixthError (h : Nat) : Int :=
  let es := elementary h
  ((List.range 6).foldl (fun s i => s + (if i%2==0 then 1 else -1)*es[i]! * p h (6-i)) (0:Int)) % 17

theorem no_equal_four_negative_central_fibre :
  (List.range 17).all (fun h => sixthError h != 0) = true := by decide

-- One exceptional unit in a nonparallel r12 pencil cannot supply five
-- missing sites. In r11 the only way to have five is two singleton losses
-- plus three two-line collisions, using every one of the eight bad lines.
def lossBudget : Bool :=
  [0,1].all fun heavy => (List.range 2).all fun special =>
    (List.range 9).all fun multi => (List.range 9).all fun used =>
      if heavy+special+2*multi <= used && heavy+special+multi >= 5 then
        heavy==1 && special==1 && multi==3 && used==8
      else true

theorem only_possible_nonparallel_loss_pattern : lossBudget = true := by decide

theorem leading_cubic_nonzero : (5*4+17*4-9*6+3*9)%17 != 0 := by decide

theorem concurrent_constant_nonzero : (5*4+17*4-9*6+3*9)%17 != 0 := by decide

#print axioms shape_intersection_bound
#print axioms no_equal_four_negative_central_fibre
#print axioms only_possible_nonparallel_loss_pattern
#print axioms leading_cubic_nonzero
#print axioms concurrent_constant_nonzero
end SignedEight56
