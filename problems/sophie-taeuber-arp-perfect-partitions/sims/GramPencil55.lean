import Lean

namespace GramPencil55

-- The product divisibility of a reduced scale ratio is checked separately
-- from its use in the real absorption estimate.
theorem ratio_denominator (p q delta : Nat) (hq : q <= 3*p)
    (hpq : p*q <= delta) : q*q <= 3*delta := by
  have h1 := Nat.mul_le_mul_right q hq
  have h2 := Nat.mul_le_mul_left 3 hpq
  grind

-- Mixed-form entry after the two-prime relation, without division.
theorem gram_entry (n m r ci g h t k K L P : Int)
    (hK : r*K=6*n*n+g*ci) (hL : r*L=6*m*m+h*ci)
    (hq : t*ci=m*m*K+n*n*L-2*n*m*P)
    (hp : g*m*m+h*n*n-r*t=k*n*m) :
    n*m*(2*r*P-12*n*m-ci*k)=0 := by
  grind

-- Opposite nonzero signs force a common quadratic restriction to vanish.
theorem opposite_sign (a b x : Int) (ha : 0 < a) (hb : b < 0)
    (h1 : a*x <= 0) (h2 : b*x <= 0) : x=0 := by
  by_cases hx : 0 < x
  · have hh := Int.mul_pos ha hx
    omega
  · by_cases hy : x < 0
    · have hbn : 0 < -b := by omega
      have hxn : 0 < -x := by omega
      have hh := Int.mul_pos hbn hxn
      have he : (-b)*(-x)=b*x := by grind
      omega
    · omega

-- Principal rank-two block: the quadratic form governing a row pair.
theorem row_norm_identity (a b c u v : Int) :
    a*(c*u*u-2*b*u*v+a*v*v) =
      (a*v-b*u)*(a*v-b*u)-(b*b-a*c)*u*u := by
  grind

theorem row_norm (a b c u v g : Int)
    (h : c*u*u-2*b*u*v+a*v*v=(a*c-b*b)*g) :
    (a*v-b*u)*(a*v-b*u)-(b*b-a*c)*u*u =
      -a*(b*b-a*c)*g := by
  have hh := row_norm_identity a b c u v
  grind

-- Cleared Cramer relation for the common rational shape pencil.
theorem row_coefficients (a b c u v : Int) :
    a*(c*u-b*v)+b*(a*v-b*u)=(a*c-b*b)*u ∧
    b*(c*u-b*v)+c*(a*v-b*u)=(a*c-b*b)*v := by
  grind

-- Bounded average relative drop. k is the size of the first half-run;
-- Z is a lower bound for each of its length drops from the final height.
theorem drop_absorption (k Z y C : Nat) (hk : 2*C <= k)
    (hs : k*Z <= C*(y+Z)) : k*Z <= 2*C*y := by
  have h1 := Nat.mul_le_mul_right Z hk
  have h2 : C*(y+Z)=C*y+C*Z := Nat.mul_add C y Z
  have h3 : 2*C*Z=2*(C*Z) := by grind
  have h4 : 2*C*y=2*(C*y) := by grind
  omega

-- Weighted area comparison isolates the sum of relative drops, after
-- multiplying by common positive denominators (a<=b<=2a).
theorem count_drop_budget (a b N N' S C : Nat)
    (ha : 0 < a) (hab : a <= b) (hb : b <= 2*a)
    (hcount : N <= N'+C)
    (hdefect : (b-a)*N <= a)
    (hs : a*N'+b*S <= b*(N+2)+20*a) :
    S <= C+25 := by
  have h1 := Nat.mul_le_mul_left a hcount
  have h2 : b*N = a*N+(b-a)*N := by
    have he : a+(b-a)=b := Nat.add_sub_of_le hab
    calc
      b*N=(a+(b-a))*N := by rw [he]
      _=a*N+(b-a)*N := Nat.add_mul a (b-a) N
  have h3 : b*(N+2)=b*N+2*b := by grind
  have h4 : a*(N'+C)=a*N'+a*C := Nat.mul_add a N' C
  have h5 := Nat.mul_le_mul_right S hab
  have h6 : a*S <= a*C+25*a := by omega
  have h7 : a*(C+25)=a*C+25*a := by grind
  exact Nat.le_of_mul_le_mul_left (by omega) ha

#print axioms ratio_denominator
#print axioms gram_entry
#print axioms opposite_sign
#print axioms row_norm_identity
#print axioms row_norm
#print axioms row_coefficients
#print axioms drop_absorption
#print axioms count_drop_budget
end GramPencil55
