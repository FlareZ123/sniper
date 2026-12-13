import Std.Tactic

namespace PrismCircle32

def p : List Int := [527444559,-1992294400,2170084482,0,-83929041]
def choose (n k : Nat) : Nat :=
  match n,k with
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)
-- Power coefficient of 16*p((i+t)/2).
def powNum (i j : Nat) : Int := (List.range (5-j)).foldl
  (fun s off => let k := j+off; s+p[k]!*(choose k j : Int)*(i:Int)^(k-j)*2^(4-k)) 0
-- Multiply by 12, a common denominator of binomial(4,j).
def bernNum (i l : Nat) : Int := (List.range (l+1)).foldl
  (fun s j => s+powNum i j*(choose l j : Int)*(12/choose 4 j : Nat)) 0

theorem common_denominator : (List.range 5).all (fun j => 12 % choose 4 j == 0) = true := by decide

theorem quartic_bernstein : (List.range 2).all (fun i => (List.range 5).all (fun l => decide (bernNum i l > 0))) = true := by decide

theorem first_circle_branch : (256:Int)*4000 < 2871*405 := by decide

theorem sqrt_d_upper : (19:Int)^2*9 > 40*81 := by decide

theorem circle_neg_constant : 4*(4096:Int)*19 < 9075*5*9 := by decide

theorem circle_real_constant : (319:Int)^2*9075*2000 > 4096*481*800^2 := by decide

theorem small_r_first : 2*(289:Int)*81 < 144*400 := by decide

theorem small_r_second : (319:Int)^2*27*2000 > 16*273*800^2 := by decide

#print axioms common_denominator
#print axioms quartic_bernstein
#print axioms first_circle_branch
#print axioms sqrt_d_upper
#print axioms circle_neg_constant
#print axioms circle_real_constant
#print axioms small_r_first
#print axioms small_r_second

end PrismCircle32
