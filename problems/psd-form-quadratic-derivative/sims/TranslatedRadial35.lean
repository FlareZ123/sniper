import Std
namespace TranslatedRadial35
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a j => a*(n-j)/(j+1)) 1
def shift (p : List Rat) (a : Rat) : List Rat :=
  (List.range p.length).map fun k =>
    (List.range p.length).foldl (fun s i => if k <= i then s+p[i]! * (Int.ofNat (choose i k) : Rat) * a^(i-k) else s) 0
theorem variance_shift : shift [(-13:Rat)/5,3,9/40] (6/5) = [331/250,177/50,9/40] := by decide +kernel
theorem budget_shift : shift [-13520,18700,-11760,-1800,6030] (6/5) = [172376/125,609484/25,169296/5,27144,6030] := by decide +kernel
theorem variance_positive : ([331/250,177/50,9/40] : List Rat).all (fun a => a>0) = true := by decide +kernel
theorem budget_positive : ([172376/125,609484/25,169296/5,27144,6030] : List Rat).all (fun a => a>0) = true := by decide +kernel
theorem radial_variance : (3:Rat)/2 > (6/5)^2 ∧ (10:Rat) > (3/2)*2^2 := by decide +kernel
theorem pair_radial_moment : (5:Rat)/16*(3*2^2/(2*10))*(4*10/(3*2))^3 = 500/9 := by decide +kernel
#print axioms variance_shift
#print axioms budget_shift
#print axioms variance_positive
#print axioms budget_positive
#print axioms radial_variance
#print axioms pair_radial_moment
end TranslatedRadial35
