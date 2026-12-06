import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace MomentJets10

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def ecoef (x k : Nat) : Nat := ((x^k % 11)*((fact k % 11)^9 % 11))%11

def conv (x y k : Nat) : Nat := ((List.range (k+1)).foldl (fun s i => (s+ecoef x i*ecoef y (k-i))%11) 0)

-- Exact truncated exponential multiplication, all exponents of u below 11.
theorem exp_hom : ∀ x y k : Fin 11, conv x.val y.val k.val = ecoef ((x.val+y.val)%11) k.val := by decide

-- The exact residue condition used by the complete ternary relation search.
theorem ternary_mod5 : ∀ a b : Fin 5,
  ((a.val+b.val)%5=0 ∨ (a.val+b.val)%5=1 ∨ (a.val+b.val)%5=4) ↔
  (a.val+b.val≠2 ∧ a.val+b.val≠3 ∧ a.val+b.val≠7 ∧ a.val+b.val≠8) := by decide

-- Product-rule polynomial identities (valid universally over commutative rings).
theorem jet2 (f g a b c d : Int) :
  f*(a*a+b)*g + 2*(f*a)*(g*c) + f*g*(c*c+d) =
  (f*g)*((a+c)*(a+c)+(b+d)) := by grind

theorem jet3 (f g a b c d e h : Int) :
  f*(a*a*a+3*a*b+e)*g + 3*(f*(a*a+b))*(g*c) +
  3*(f*a)*(g*(c*c+d)) + f*g*(c*c*c+3*c*d+h) =
  (f*g)*((a+c)*(a+c)*(a+c)+3*(a+c)*(b+d)+(e+h)) := by grind

theorem one_factor2 (x u : Int) :
  (x*u)*(x*u) + x*x*(u-u*u) = x*x*u := by grind

theorem one_factor3 (x u : Int) :
  (x*u)*(x*u)*(x*u) + 3*(x*u)*(x*x*(u-u*u)) +
  x*x*x*(u-3*u*u+2*u*u*u) = x*x*x*u := by grind

-- 32-bit bound for the full weighted candidate count representation;
-- subset coefficients fit strictly below 2^75 (signed Int128 ample).
def choose (n k : Nat) : Nat := fact n / (fact k * fact (n-k))
theorem binomial_bound : choose 78 39 = 27217014869199032015600 ∧ choose 78 39 < 2^75 := by decide

theorem scalar_patterns : ∀ p : Fin 16,
  ((11+p.val%2)+(7+(p.val/2)%2)+(11+(p.val/4)%2)+(7+(p.val/8)%2)) ≤ 40 := by decide

#print axioms exp_hom
#print axioms ternary_mod5
#print axioms jet2
#print axioms jet3
#print axioms one_factor2
#print axioms one_factor3
#print axioms binomial_bound
#print axioms scalar_patterns
end MomentJets10
