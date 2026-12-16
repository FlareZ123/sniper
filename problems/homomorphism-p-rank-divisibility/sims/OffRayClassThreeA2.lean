import Std

namespace OffRayClassThreeA2
set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- Coordinates (s,t,lambda,mu) of the non-elementary Frattini chart.
def q (a b : Bool) (x : Nat) : Bool :=
  let s := x.testBit 0
  let t := x.testBit 1
  let l := x.testBit 2
  let m := x.testBit 3
  ((((a != b) && t) != (a && s && t)) != (!s && l)) != (t && m)

def polar (a b : Bool) (x y : Nat) : Bool :=
  (q a b (Nat.xor x y) != q a b x) != q a b y

def singular (a b : Bool) : List Nat :=
  (List.range 16).filter (fun x => x != 0 && !q a b x)

def pairs (a b : Bool) : Nat :=
  ((singular a b).map (fun x =>
    ((singular a b).filter (fun y => x != y && !polar a b x y)).length)).foldl (· + ·) 0

def parameters : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]

theorem full_chart_counts : parameters.all (fun ab =>
    (singular ab.1 ab.2).length == 9 && pairs ab.1 ab.2 == 36) = true := by
  decide

theorem full_chart_nondegenerate : parameters.all (fun ab =>
    (List.range 16).all (fun x => x == 0 ||
      (List.range 16).any (fun y => polar ab.1 ab.2 x y))) = true := by
  decide

-- Count all singular-span tuples from the number of good lines and planes.
theorem full_chart_polynomial (x : Int) :
    1+9*(x-1)+6*(x-1)*(x-2)=6*x*x-9*x+4 := by
  grind

theorem full_chart_residue (x : Int) (hx : x % 8 = 0) :
    (6*x*x-9*x+4) % 8 = 4 := by
  have h : (6*x*x) % 8 = 0 := by
    rw [Int.mul_emod, Int.mul_emod]
    simp [hx]
  rw [show 6*x*x-9*x+4 = 6*x*x+(-9*x+4) by omega, Int.add_emod, h]
  omega

theorem small_rank_exception : 6*(4:Int)*4-9*4+4=64 := by decide

-- Central order-four third commutator subgroup: the quotient's good
-- subgroups are those of a fixed elementary abelian group, plus 8 C4s.
theorem large_triple_two (x : Int) : x*x+8*x*(x-1) = x*(9*x-8) := by grind

theorem large_triple_three (x : Int) : x*x*x+8*x*(x-1) = x*(x*x+8*x-8) := by
  grind

#print axioms full_chart_counts
#print axioms full_chart_nondegenerate
#print axioms full_chart_polynomial
#print axioms full_chart_residue
#print axioms small_rank_exception
#print axioms large_triple_two
#print axioms large_triple_three
end OffRayClassThreeA2
