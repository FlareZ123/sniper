import Std

/-! Finite scalar checks for the effective matching threshold. The graph
reduction, probability estimates and analytic expansions remain prose. -/
namespace AboveBarrier12

def H : Nat := 10^50
def C1 : Nat := 10^12
def C2 : Nat := 10^25 * 40^8
def M : Nat := 10^7

theorem hub_margin : 400*C1 < 10^20 := by decide
theorem second_order_error : 1000*C2 < H := by decide
theorem centered_error : (1000*M^3+28*M^2+C2)*100 < H := by decide
theorem bounded_degree_error : ((1000*(1000*C1)+1)^3+4*(1000*(1000*C1))^2)*100 < H^2 := by decide
theorem rounding_error : 36*10^20 < H := by decide

theorem deficit_identity (N r S c D : Int)
    (hD : D=2*r*(S-1)-2*c) :
    N*S-2*c=N+(N-2*r)*(S-1)+D := by grind

theorem localized_d (h N d : Int) (hh : h>=100) (hN : N<=3*h*h)
    (hd : 1000*(d-2)*(h-1)<=1181*N) : d<4*h := by
  by_cases ht : d<4*h
  · exact ht
  · have p := Int.mul_nonneg (show 0<=d-4*h by omega) (show 0<=h-1 by omega)
    have q := Int.mul_nonneg (show 0<=h by omega) (show 0<=457*h-6000 by omega)
    grind

theorem triangular_rounding (h d : Int) :
    18*d>21*h+40 ↔ d >= (7*h+19)/6 := by omega

theorem pendant_rounding (h d : Int) :
    18*d>3*h-5 ↔ d >= (h+4)/6 := by omega

theorem matching_rounding (h d m : Int) :
    18*d>3*h-36*m+13 ↔ d >= (h+10)/6-2*m := by omega

theorem triangular_gap (h d : Int) : 18*d≠21*h+40 := by omega
theorem pendant_gap (h d : Int) : 18*d≠3*h-5 := by omega
theorem matching_gap (h d m : Int) : 18*d≠3*h-36*m+13 := by omega

#print axioms hub_margin
#print axioms second_order_error
#print axioms centered_error
#print axioms bounded_degree_error
#print axioms rounding_error
#print axioms deficit_identity
#print axioms localized_d
#print axioms triangular_rounding
#print axioms pendant_rounding
#print axioms matching_rounding
#print axioms triangular_gap
#print axioms pendant_gap
#print axioms matching_gap
end AboveBarrier12
