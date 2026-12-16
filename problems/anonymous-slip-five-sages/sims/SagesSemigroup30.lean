import Std

namespace SagesSemigroup30
-- 0=A, 1=B, 2=absent. Doubled local weights of the indicator hole.
def localW (a b c : Nat) : Nat :=
  if [a,b,c] ∈ [[2,0,0],[2,1,0],[2,1,1],[0,0,0],[1,0,1],[1,0,2]] then 1 else 0

def seatW (s : List Nat) : Nat :=
  match s with
  | [a,b,c,d,e] => localW 2 a b + localW a b c + localW b c d + localW c d e + localW d e 2
  | _ => 0

def patterns : List (List Nat) :=
  [[0,0,0,1,1],[0,0,1,0,1],[0,0,1,1,0],[0,1,0,0,1],[0,1,0,1,0],
   [0,1,1,0,0],[1,0,0,0,1],[1,0,0,1,0],[1,0,1,0,0],[1,1,0,0,0]]

theorem pattern_sums : patterns.map seatW = [2,2,2,0,2,0,2,2,2,2] := by decide

theorem triangle_integer (a b c : Int)
    (h1 : a+b=1) (h2 : b+c=1) (h3 : c+a=1) : False := by omega

theorem hard_orbit (a b c t d e f g : Int)
    (h1 : a+b=1) (h2 : b+c=1) (h3 : a+c+t=1)
    (h4 : d+e=1) (h5 : e+f=1) (h6 : f+g=1) (h7 : d+g+t=1) : False := by omega

-- Telescoping interface formulas for extra-label suffix extension.
theorem interface (la A_a A_b T : Int) : (A_b-T)-la+A_a = -la-T+A_a+A_b := by omega
theorem suffix1 (A_b T : Int) : -T-(A_b-T)+A_b=0 := by omega
theorem suffix_end (A_b T : Int) : -(A_b-T)-(T-A_b)=0 := by omega

#print axioms pattern_sums
#print axioms triangle_integer
#print axioms hard_orbit
#print axioms interface
#print axioms suffix1
#print axioms suffix_end
end SagesSemigroup30
