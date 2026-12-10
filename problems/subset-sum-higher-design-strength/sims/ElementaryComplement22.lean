import Std
namespace ElementaryComplement22

-- The exact zero-quotient modular mean equation forces r=p-1.
theorem quotient_zero (d p l r : Int) (_hp : 5 <= p) (hr : 0 <= r ∧ r < p)
    (hk : p*l+r < d) (he : d+p*(l+1)=2*(p*l+r+1)) : r+1=p := by
  grind

theorem quotient_zero_factor (d p l : Int) (he : d+p*(l+1)=2*(p*l+p)) : d=p*(l+1) := by grind

-- Vandermonde's retained index is between 2 and R-2; this
-- scalar margin checks the quantitative lower bound C(R,2)>N.
theorem binomial_margin (N L : Int) (hn : 25 <= N) (hl : 5*L <= N) :
    2*N < (N-L-1)*(N-L-2) := by
  have hR : 0 <= N-L-1 := by omega
  have hR2 : 4 <= N-L-2 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hR2 hR
  grind

-- Positive index margin for the two binomial ratios, where J=floor K/p.
theorem split_index (p K J : Int) (hp : 5 <= p) (hK : 3 <= K) (hJ : 0 <= J) (h : p*J <= K) : 2 <= K-1-J := by
  have h1 := Int.mul_le_mul_of_nonneg_right hp hJ
  omega

-- The centered equation after cancelling one factor d implies d divides
-- 2*v. Oddness of d then yields u=d*v a multiple of d^2.
theorem centered_square (d a p L J v : Int) (hd : d=2*a+1)
    (he : v*(d*v-1)*(d*L-1)*(d*L-2)=d*(p-1)*J*((p+2*d*v)*L-4*v-2*p*J)) :
    ∃ t : Int, d*v=d*d*t := by
  let w := v*(v*(d*L-1)*(d*L-2)-d*L*L+3*L)-(p-1)*J*((p+2*d*v)*L-4*v-2*p*J)
  have hw : 2*v=d*w := by
    dsimp [w]
    grind
  have hv : v=d*(v-a*w) := by grind
  exact ⟨v-a*w, by grind⟩

-- Complementing the size interchanges s=0 and s=d-1 for 1<=r<=p-3.
theorem complement_digits (p m l r : Int) : p*m-2-(p*l+r)=p*(m-l-1)+(p-2-r) := by grind

-- d=3, p=5, k=6 exceptional quotient-two corner.
def eps (X : Nat) : Int := (((5*2-1 : Int)-(X : Int))%3)-(((6+5 : Int)-(X : Int))%3)
theorem corner_eps : List.map eps [0,1,2]=[-2,1,1] := by decide

theorem corner_nonzero (M : Int) (h : M=15 ∨ 75 <= M) : 21-M ≠ 0 ∧ 18-M ≠ 0 := by omega

#print axioms quotient_zero
#print axioms quotient_zero_factor
#print axioms binomial_margin
#print axioms split_index
#print axioms centered_square
#print axioms complement_digits
#print axioms corner_eps
#print axioms corner_nonzero
end ElementaryComplement22
