import Std

/- Integer lower Riemann sum for the degree-four pressure interval.
   Grid i/256, 0 <= i <= 64. Lower integrand values are rounded down
   to multiples of 10^-9 by Euclidean division with positive divisor. -/
namespace SmallActivity4_112

def D (i : Int) : Int := (256+5*i)*(256+6*i)*(256^2+10*256*i+15*i^2)
def N (i : Int) : Int := i^2*256^3+4*i^3*256^2-29*(i+1)^4*256-114*(i+1)^5
def lower (i : Int) : Int :=
  let n := N i
  let j := if n >= 0 then i+1 else i
  (10^9*n) / (256*D j)

def sumLower : Int := (List.range 64).foldl (fun s i => s + lower (Int.ofNat i)) 0

theorem lower_sum : sumLower = 9994489 := by decide
theorem positive_integral_bound : sumLower > 0 := by decide
#print axioms lower_sum
#print axioms positive_integral_bound
end SmallActivity4_112
