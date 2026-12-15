import Std

/-! Arithmetic core of the fixed-point improvement of the sparse-SRG moved
    support bound. The graph identity, Cauchy--Schwarz, and prior coarse
    support argument are proved analytically in the manuscript. -/
namespace SparseFixedGap47

theorem variance_bound (n k mu a f : Nat) (ha : a ≤ k) (hf : f ≤ 6*k)
    (hm : 289*mu ≤ n) : 4*(n*a*f+mu*f*f) ≤ 25*n*k^2 := by
  have h1 : a*f ≤ k*(6*k) := Nat.mul_le_mul ha hf
  have h2 : f*f ≤ (6*k)*(6*k) := Nat.mul_le_mul hf hf
  have h3 : 144*mu ≤ n := by omega
  calc
    4*(n*a*f+mu*f*f) = 4*n*(a*f)+4*mu*(f*f) := by grind
    _ ≤ 4*n*(k*(6*k))+4*mu*((6*k)*(6*k)) := Nat.add_le_add
      (Nat.mul_le_mul_left _ h1) (Nat.mul_le_mul_left _ h2)
    _ = 24*n*k^2+144*mu*k^2 := by grind
    _ ≤ 24*n*k^2+n*k^2 := Nat.add_le_add_left (Nat.mul_le_mul_right _ h3) _
    _ = 25*n*k^2 := by grind

-- The scaled Cauchy--Schwarz premise is
-- (n-u)^2 (kf-mu*n)^2 <= n*u*(n*a*f+mu*f^2).
-- Here u is the number of vertices outside the moved endpoint union,
-- not merely the number of deleted sources.
theorem centered_bound (n k mu a f u delta : Nat)
    (hk : 0 < k) (hn : 17*k ≤ n) (hm : 17*mu ≤ k)
    (ha : a ≤ k) (hf : f ≤ 6*k) (hu : u ≤ 6*k)
    (hcs : (n-u)^2*delta^2 ≤ n*u*(n*a*f+mu*f*f)) :
    delta^2 ≤ 90*k^3 := by
  have hmu : 289*mu ≤ n := by omega
  have hv := variance_bound n k mu a f ha hf hmu
  have hnpos : 0 < n := by omega
  have h11 : 11*n ≤ 17*(n-u) := by omega
  have hs := Nat.pow_le_pow_left h11 2
  have hwide : 4*(n-u)^2*delta^2 ≤ 150*n^2*k^3 := by
    calc
      4*(n-u)^2*delta^2 = 4*((n-u)^2*delta^2) := by grind
      _ ≤ 4*(n*u*(n*a*f+mu*f*f)) := Nat.mul_le_mul_left _ hcs
      _ = n*u*(4*(n*a*f+mu*f*f)) := by grind
      _ ≤ n*u*(25*n*k^2) := Nat.mul_le_mul_left _ hv
      _ = u*(25*n^2*k^2) := by grind
      _ ≤ (6*k)*(25*n^2*k^2) := Nat.mul_le_mul_right _ hu
      _ = 150*n^2*k^3 := by grind
  have hfinal : n^2*(484*delta^2) ≤ n^2*(43350*k^3) := by
    calc
      n^2*(484*delta^2) = 4*(11*n)^2*delta^2 := by grind
      _ ≤ 4*(17*(n-u))^2*delta^2 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
      _ = 289*(4*(n-u)^2*delta^2) := by grind
      _ ≤ 289*(150*n^2*k^3) := Nat.mul_le_mul_left _ hwide
      _ = n^2*(43350*k^3) := by grind
  have hcancel := Nat.le_of_mul_le_mul_left hfinal (Nat.pow_pos hnpos)
  omega

-- Exact integer form of f <= k+1+sqrt(90*k).
theorem fixed_gap (n k mu f delta : Nat) (hk : 0 < k) (hm : mu ≤ k)
    (hparam : mu*n = k*k+mu) (hdelta : k*f = mu*n+delta)
    (hbound : delta^2 ≤ 90*k^3) : (f-(k+1))^2 ≤ 90*k := by
  by_cases h : f ≤ k+1
  · simp [Nat.sub_eq_zero_of_le h]
  · let d := f-(k+1)
    have he : f = k+1+d := by omega
    have heq : k*k+k+k*d = k*k+mu+delta := by
      calc
        k*k+k+k*d = k*(k+1+d) := by grind
        _ = k*f := by rw [← he]
        _ = mu*n+delta := hdelta
        _ = k*k+mu+delta := by rw [hparam]
    have hd : k*d ≤ delta := by omega
    have hs := Nat.pow_le_pow_left hd 2
    have hprod : k^2*d^2 ≤ k^2*(90*k) := by
      calc
        k^2*d^2 = (k*d)^2 := by grind
        _ ≤ delta^2 := hs
        _ ≤ 90*k^3 := hbound
        _ = k^2*(90*k) := by grind
    exact Nat.le_of_mul_le_mul_left hprod (Nat.pow_pos hk)

-- Centering the exact second moment; e is the number of edges induced by F.
theorem centered_identity (n k mu a f e S1 S2 : Int)
    (h1 : S1 = k*f) (h2 : S2 = a*f+mu*f*f-2*e)
    (hparam : k*k = mu*(n-1)) :
    n*n*S2-2*n*k*f*S1+n*(k*f)^2 = n*n*(a*f-2*e)+n*mu*f*f := by
  rw [h1,h2]
  calc
    n*n*(a*f+mu*f*f-2*e)-2*n*k*f*(k*f)+n*(k*f)^2 =
      n*n*(a*f-2*e)+n*f*f*(n*mu-k*k) := by grind
    _ = n*n*(a*f-2*e)+n*mu*f*f := by rw [hparam]; grind

#print axioms variance_bound
#print axioms centered_bound
#print axioms fixed_gap
#print axioms centered_identity
end SparseFixedGap47
