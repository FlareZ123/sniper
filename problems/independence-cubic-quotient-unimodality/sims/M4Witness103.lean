import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace M4Witness103

-- Polynomial of a complete multipartite graph, computed over Int.
def add (a b : List Int) : List Int :=
  match a,b with
  | [],_ => b
  | _,[] => a
  | x::xs,y::ys => (x+y)::add xs ys

def neg (a : List Int) : List Int := a.map (-·)
def scale (s : Int) (a : List Int) : List Int := a.map (s*·)
def shift (k : Nat) (a : List Int) : List Int := List.replicate k 0 ++ a
def mulLinear (a : List Int) (s : Int) : List Int := add a (0::scale s a)
def mp (sizes : List Int) : List Int := sizes.foldl mulLinear [1]

-- The two deleted edges in K_(1,2,2,2,3,3,4) have a common endpoint
-- in a 3-part. They meet the 1-part and the 4-part, respectively.
-- Inclusion-exclusion over cliques containing the deleted edges.
def core : List Int := add (add (add (mp [1,2,2,2,3,3,4])
    (neg (shift 2 (mp [2,2,2,3,4]))))
    (neg (shift 2 (mp [1,2,2,2,3]))))
    (shift 3 (mp [2,2,2,3]))

-- Sum the positive-degree coefficients of disjoint components; count the
-- empty clique exactly once. K_(4,4) minus one edge, and 8 isolates.
def positive (a : List Int) : List Int := a.drop 1
def whole : List Int := 1 :: add (add (add (add (add
    (positive core) (positive (mp [1,1,1,3])))
    (positive (mp [1,4,17]))) (positive (mp [1,1,1]))) [8,15]) [8]

theorem core_counts : core = [1,17,119,445,958,1180,760,192] := by decide
theorem whole_counts : whole = [1,64,238,524,961,1180,760,192] := by decide
theorem factor : whole = mulLinear (mulLinear (mulLinear (mulLinear [1,60,-8,192] 1) 1) 1) 1 := by decide
theorem quotient_at_neg_one : (1:Int)-60-8-192 = -259 := by decide
#print axioms core_counts
#print axioms whole_counts
#print axioms factor
#print axioms quotient_at_neg_one
end M4Witness103
