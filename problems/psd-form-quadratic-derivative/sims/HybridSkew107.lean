import Std
namespace HybridSkew107

def BD (a b c d0 : Nat) : Nat :=
  c*(b*b-a*a)^2 * (2*(b-a)^2) * (2*(b+a)^2) * (d0*b*b)
def BN (a b c d0 : Nat) : Nat :=
  b^4*(2*(b-a)^2)*(2*(b+a)^2)*(d0*b*b) +
  a*a*(c*(b*b-a*a)^2)*(2*(b+a)^2)*(d0*b*b) +
  a*a*(c*(b*b-a*a)^2)*(2*(b-a)^2)*(d0*b*b) +
  a*a*(c*(b*b-a*a)^2)*(2*(b-a)^2)*(2*(b+a)^2)

def E4N (q : Nat) := 6*q*q+4*q+1
def E4D (q : Nat) := 3*q^3
def E5N (q : Nat) := 10*q^3+10*q*q+5*q+1
def E5D (q : Nat) := 6*q^4

theorem four_skew_budgets :
    17^4*1024 >= 2*80^4 ∧
    60 <= 1024 ∧
    2*64*96 <= 13*1024 ∧
    1024*E4D 1024 >= 13*1024*E4N 1024+64*4*E4D 1024 ∧
    6*397*E4N 1024 <= 13*E4D 1024 ∧
    14*BN 17 80 64 64 <= BD 17 80 64 64 := by decide

theorem five_skew_budgets :
    227^4*384 >= 1000^4 ∧
    2*128 <= 384 ∧
    2*384*E5D 384 >= 12*384*E5N 384+128*5*E5D 384 ∧
    3*65*E5N 384 <= E5D 384 ∧
    14*BN 227 1000 128 64 <= BD 227 1000 128 64 := by decide

theorem dilution : (3 : Rat)/4*(4/3)+(1/4)*(2/3)=7/6 := by grind

theorem cancellation (c d C k x y z p h1 h2 ref : Rat) :
    2*c*k*(h1+(x+y)/2-ref/2)+k*(h2+c*ref+d*z-C*p) =
    k*(2*c*h1+h2+c*x+c*y+d*z-C*p) := by grind

#print axioms four_skew_budgets
#print axioms five_skew_budgets
#print axioms dilution
#print axioms cancellation
end HybridSkew107
