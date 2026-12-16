import Std

/-! Arithmetic interfaces of the rank-one near-square closure. All group,
    Fourier and inverse-sumset hypotheses are separate in the manuscript. -/
namespace NearSquare11

def tri (n : Int) : Int := n * (n + 1) / 2

-- The endpoint sum identities used with aperiodic Kneser.
theorem even_weak_payment (k : Int) : 2 * tri k = k*k+k := by
  unfold tri
  have h : (k*k+k) % 2 = 0 := by
    have hk : k % 2 = 0 ∨ k % 2 = 1 := by omega
    rcases hk with h | h <;>
      rw [Int.add_emod, Int.mul_emod, h] <;> decide
  rw [Int.mul_add, Int.mul_one]
  omega

theorem odd_balanced_payment (k : Int) : tri (k-1) + tri k = k*k := by
  have e := even_weak_payment k
  have f := even_weak_payment (k-1)
  have hf : (k-1)*(k-1) = k*k - 2*k + 1 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
    omega
  rw [hf] at f
  omega

theorem skew_payment (k : Int) : tri (k-2) + tri (k+1) = k*k+2 := by
  have e := even_weak_payment (k-2)
  have f := even_weak_payment (k+1)
  have he : (k-2)*(k-2) = k*k - 4*k + 4 := by
    simp only [Int.sub_mul, Int.mul_sub]
    omega
  have hf : (k+1)*(k+1) = k*k + 2*k + 1 := by
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    omega
  rw [he] at e
  rw [hf] at f
  omega

-- At the even ambient punctured endpoint the symmetric word-ball
-- growth loses at most one unit after radius two.
theorem endpoint_doubling_bound (s r n e D ball : Int)
    (hr : 2*r=s) (hn : n=(s+1)*(s+1)+1) (he : e=2*s+3)
    (hball : ball<=n-2) (hgrowth : D+(r-2)*(e+1)-1<=ball) :
    D<=2*e+3 := by
  have h1 : (s+1)*(s+1)+1=s*s+2*s+2 := by
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    omega
  have h2 : (r-2)*(e+1)=s*s-2*s-8 := by
    rw [he]
    have heq : 2*s+3+1=2*s+4 := by omega
    rw [heq]
    simp only [Int.sub_mul, Int.mul_add]
    have h3 : r*(2*s)=s*s := by rw [← Int.mul_assoc, Int.mul_comm r 2, hr]
    rw [h3]
    omega
  rw [h1] at hn
  rw [h2] at hgrowth
  omega

-- The new fibre loss bound uses two extreme translates with disjoint
-- off-central parts. The level weights sum to at most the set size.
theorem extreme_translate_budget (a wL wR h D : Nat)
    (hweights : wL+wR<=a) (hunion : h+(a-wL)+(a-wR)<=D) : h+a<=D := by
  omega

-- Symmetric fibre expansion, after excluding a nontrivial Lev kernel.
theorem kernel_payment (C L h a loss D : Nat)
    (hL : 2<=L) (hC : L<=C) (hcover : 2*a<=C*h+loss)
    (hspan : (C-1)*h<=D-a)
    (hpay : L*(D-a)<(L-1)*(2*a-loss)) : False := by
  have hA : (C-1)*h+h=C*h := by
    have hc : 0<C := by omega
    calc
      _ = ((C-1)+1)*h := by simp [Nat.add_mul]
      _ = C*h := by congr 1; omega
  have hB : (L-1)*h+h=L*h := by
    calc
      _ = ((L-1)+1)*h := by simp [Nat.add_mul]
      _ = L*h := by congr 1; omega
  have hc : (L-1)*h<=(C-1)*h := Nat.mul_le_mul_right h (by omega)
  have hcross : L*((C-1)*h) >= (L-1)*(C*h) := by
    have heq1 : L*((C-1)*h)=((L-1)*((C-1)*h))+(C-1)*h := by
      calc
        _ = ((L-1)+1)*((C-1)*h) := by congr 1; omega
        _ = _ := by simp [Nat.add_mul]
    have heq2 : (L-1)*(C*h)=(L-1)*((C-1)*h)+(L-1)*h := by
      rw [← hA, Nat.mul_add]
    rw [heq1, heq2]
    omega
  have hD := Nat.mul_le_mul_left L hspan
  have hlow : 2*a-loss<=C*h := by omega
  have hlow2 := Nat.mul_le_mul_left (L-1) hlow
  omega

#print axioms even_weak_payment
#print axioms odd_balanced_payment
#print axioms skew_payment
#print axioms endpoint_doubling_bound
#print axioms extreme_translate_budget
#print axioms kernel_payment
end NearSquare11
