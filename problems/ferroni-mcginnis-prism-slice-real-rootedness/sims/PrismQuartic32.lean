import Std.Tactic

namespace PrismQuartic32

def p : List Int := [1,-6,27,-54,56,-54,7,-6,-15,0,-4]
def choose (n k : Nat) : Nat :=
  match n,k with
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)
def den : Nat := 2520
def bernNum (i : Nat) : Int := (List.range (i+1)).foldl
  (fun s k => s+p[k]!*(19:Int)^k*40^(10-k)*((choose i k)*(den/choose 10 k):Nat)) 0

theorem common_denominator : (List.range 11).all (fun k => den % choose 10 k == 0) = true := by decide

theorem moment_bernstein : (List.range 11).all (fun i => decide (bernNum i > 0)) = true := by decide

theorem moment_threshold : 3*(40^3+19^3 : Nat)^2 < 2*(40^2+19^2)^3 := by decide

theorem chart_overlap : 3*81^2 < 2*100^2 ∧ 2*60^2 < 3*49^2 := by decide

#print axioms common_denominator
#print axioms moment_bernstein
#print axioms moment_threshold
#print axioms chart_overlap

end PrismQuartic32
