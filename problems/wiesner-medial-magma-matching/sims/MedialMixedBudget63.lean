import Std

namespace MedialMixedBudget63

-- Integer polynomial certificate for the contradiction at D = 681/100.
-- The coefficients are in ascending powers of x.
def coeff : List Int := [16422704532,151594195680,-79271131491,0,11872281600,-23744563200,11872281600,3486720000,-3486720000,0,256000000]

def binom (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a * (n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1

def shifted (i k : Nat) : Int :=
  ((List.range 11).map (fun r => if k <= r then
    coeff[r]! * (binom r k : Int) * (2000+61*(i:Int))^(r-k) * 61^k * 1000^(10-r)
    else 0)).sum

-- 10! times the Bernstein coefficient of degree 10, after multiplying
-- the polynomial by 1000^10 on the interval x=(2000+61*i+61*t)/1000.
def bernstein (i j : Nat) : Int :=
  ((List.range (j+1)).map (fun k =>
    shifted i k * (binom j k : Int) * (3628800 / (binom 10 k : Int)))).sum

theorem binom_divides : (List.range 11).all (fun k => decide (3628800 % binom 10 k = 0)) = true := by decide +kernel

theorem positive_bernstein : (List.range 10).all (fun i => (List.range 11).all (fun j => decide (bernstein i j > 0))) = true := by decide +kernel

theorem endpoint_range : (261:Int)^2 > 681 * 100 := by decide +kernel

theorem heavy_endpoint_positive : (4:Int)*100*2 - 681 > 0 := by decide +kernel

#print axioms binom_divides
#print axioms positive_bernstein
#print axioms endpoint_range
#print axioms heavy_endpoint_positive

end MedialMixedBudget63
