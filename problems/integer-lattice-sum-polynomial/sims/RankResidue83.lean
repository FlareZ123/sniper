import Std

/- Arithmetic finite checks accompanying the analytic residue theorem.
   These check the factor identities symbolically via coefficient multiplication
   and the moment totals of the six scale-dependent signed optima. -/
namespace RankResidue83
abbrev Poly := List Int

def mul (p q : Poly) : Poly :=
  (List.range (p.length + q.length - 1)).map fun k =>
    ((List.range (k+1)).map fun i => p.getD i 0 * q.getD (k-i) 0).foldl (· + ·) 0

def sub (p q : Poly) : Poly :=
  (List.range (max p.length q.length)).map fun k => p.getD k 0 - q.getD k 0

def factor (p q : Poly) (k : Nat) (c : Int) (fs : List Poly) : Bool :=
  sub p q == fs.foldl mul (List.replicate k 0 ++ [c])

def cases : List (Nat × Poly × Poly) := [
 (7,[0,0,5,12,7,4,3],[0,0,4,16,6,0,4,0,1]),
 (8,[0,0,1,10,11,4,3,2],[0,0,0,12,14,0,0,4,1]),
 (9,[0,0,0,4,14,8,0,4,1],[0,0,0,0,26,0,0,0,5]),
 (11,[0,0,0,0,5,10,10,5,0,0,0,1],[0,0,0,0,3,16,8,0,3,0,0,0,1]),
 (12,[0,0,0,0,1,8,12,8,1,0,0,0,1],[0,0,0,0,0,11,12,4,3,0,0,0,0,1]),
 (13,[0,0,0,0,0,3,12,12,3,0,0,0,0,1],[0,0,0,0,0,0,23,0,7,0,0,0,0,0,1])]

def moment (p : Poly) (j : Nat) : Int :=
  ((List.range p.length).map fun i => p.getD i 0 * (Int.ofNat i)^j).foldl (· + ·) 0

def checkMoments : Bool := cases.all fun (s,p,q) =>
  let t := Int.ofNat s
  moment p 0 == 31 && moment q 0 == 31 &&
  moment p 1 == 16*t && moment q 1 == 16*t &&
  moment p 2 == 8*(t*t+t) && moment q 2 == 8*(t*t+t+2)

theorem moment_totals : checkMoments = true := by decide

def fs : List (Nat × Int × List Poly) := [
  (2,1,[[1,-2,1],[1,1],[-1,3,1,1]]),
  (2,1,[[1,-2,1],[1,1],[1,1],[-1,2,1]]),
  (3,4,[[1,-2,1],[-1,1,1,1]]),
  (4,1,[[1,-2,1],[1,1],[-2,4,0,1,0,1]]),
  (4,1,[[1,-2,1],[1,1],[1,1],[-1,3,-2,2,-1,1]]),
  (5,1,[[1,-2,1],[-3,5,1,1,1,1,1,1]])]

theorem six_factorizations :
  ((cases.zip fs).all fun ((_,p,q),(k,c,f)) => factor q p k c f) = true := by decide

def aux : Poly := [0,0,0,0,4,14,8,0,3,2]

theorem aux_factors :
    (factor aux ((cases[3]!).2.1) 4 1 [[1,-2,1],[1,-1],[1,1],[-1,2,2,1]] &&
     factor aux ((cases[3]!).2.2) 4 (-1) [[1,-2,1],[1,1],[1,0,1],[-1,1,1,1]]) = true := by decide

theorem moment_defect (s : Int) : (s+2)-s=2 := by omega

theorem affine_hyperplane_obstruction : (15:Nat)*4 ≠ 8*7 := by decide

end RankResidue83
#print axioms RankResidue83.moment_totals
#print axioms RankResidue83.six_factorizations
#print axioms RankResidue83.aux_factors
#print axioms RankResidue83.affine_hyperplane_obstruction
