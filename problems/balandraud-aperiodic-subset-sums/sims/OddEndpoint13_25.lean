import Std
namespace OddEndpoint13_25

-- All cyclic three-run patterns except two extreme shapes fit the quarter arc
-- even at k=13, with j=1,2,4. The expressions are doubled radii.
theorem quarter13 (k r b : Nat) (hk : 13 <= k) (_hb : 1 <= b)
    (hr : 1 <= r) (hb2 : 2 <= b) (hs : r+b=k) :
    4*(3*r+2*(b-1)) < k*k+k+1 ∧
    4*(r+2*(b-1)) < k*k+k+1 ∧
    4*(2*r+2*(b-1)) < k*k+k+1 ∧
    4*(3*(b-1)) < k*k+k+1 ∧
    4*(4*r) < k*k+k+1 ∧
    4*(4*(b-1)) < k*k+k+1 := by
  have h := Nat.mul_le_mul_right k hk
  by_cases hk16 : 16 <= k
  · have hh := Nat.mul_le_mul_right k hk16
    omega
  · have hs' : k=13 ∨ k=14 ∨ k=15 := by omega
    rcases hs' with h13|h14|h15 <;> subst k <;> omega

-- For j=1 the exact radius of the outside run is bounded by the max
-- of 3r+2beta and r+4beta, beta=(b-1)/2. We use 2beta=b-1 and a looser bound.
-- The broad bound below does not require the nonextreme restrictions.
theorem quarter13_j12 (k r b : Nat) (hk : 13 <= k) (_hb : 1 <= b)
    (hs : r+b=k) :
    4*(3*r+(b-1)) < k*k+k+1 ∧
    4*(r+2*(b-1)) < k*k+k+1 ∧
    4*(2*r+2*(b-1)) < k*k+k+1 ∧
    4*(3*(b-1)) < k*k+k+1 := by
  have h := Nat.mul_le_mul_right k hk
  omega

theorem scale13 (k h : Nat) (hk : 13 <= k) (hh : 3*h=k*k+k+1) :
    4*k < h := by
  have h := Nat.mul_le_mul_right k hk
  omega

theorem invariant13 (k : Nat) (hk : 13 <= k) :
    8*k < k*k+k+1 := by
  have h := Nat.mul_le_mul_right k hk
  omega

-- The all-reflected-run extreme r=0 falls under the sharp two-run theorem.
theorem twoRunScale (k N : Nat) (hk : 13 <= k)
    (hh : 2*N=k*k+k) : 5*k-4 <= N := by
  have h := Nat.mul_le_mul_right k hk
  omega

-- In the single-outside-element extreme, the central interval has T(k-1)+1
-- points and its complement contains at least k points.
theorem singleOutsideScale (k M L : Nat) (hk : 13 <= k)
    (hm : M=k*k+k+1) (hl : 2*L=k*(k-1)+2) :
    k <= L ∧ L+k <= M ∧ 2*(L+k)=k*(k+1)+2 := by
  have h := Nat.mul_le_mul_right k hk
  have he : k*(k-1)+k=k*k := by
    rw [← Nat.mul_succ]
    have hp : k-1+1=k := by omega
    change k * (k-1+1) = k*k
    rw [hp]
  have he2 : k*(k+1)=k*k+k := by simp [Nat.mul_add]
  omega

#print axioms quarter13
#print axioms quarter13_j12
#print axioms scale13
#print axioms invariant13
#print axioms twoRunScale
#print axioms singleOutsideScale
end OddEndpoint13_25
