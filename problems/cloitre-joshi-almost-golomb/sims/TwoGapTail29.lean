import Std

namespace TwoGapTail29

theorem low_window (p q g k v t : Int)
    (_hk : 0 < k) (_hkg : k < g)
    (hg : q - p = g ∨ q - p = g + 1)
    (hv : p+k <= v ∧ v < q)
    (ht : q <= t ∧ t < q+k) :
    v <= t ∧ t < v+g+1 := by
  omega

theorem no_other_high (p q g k v t u : Int)
    (_hk : 0 < k) (_hg : q-p = g ∨ q-p = g+1)
    (hv : p+k <= v ∧ v < q) (hu : q+g <= u)
    (ht : v <= t ∧ t < v+g+1) : p+k <= t ∧ t < u := by
  omega

theorem low_block_transfer (a S : Int -> Int) (r g m h v A : Int)
    (_hm : 0 < m) (hh : 0 < h ∧ h < m) (hg : 0 < g)
    (hv : 3 <= v)
    (hA : 0 <= A ∧ A < m)
    (hinv : forall j x : Int, 3 <= j -> (S j <= x ↔ j <= a x))
    (h0 : S (v+1) = S v + m)
    (h1 : S (v+g) <= S v + r - h)
    (h2 : S (v+g+1) = S v + r + (m-h))
    (h3 : S (v+g+2) >= S (v+g+1) + m) :
    a (S v+A+r) - a (S v+A) = if A < m-h then g else g+1 := by
  have hv0 : v <= a (S v+A) := (hinv v _ hv).mp (by omega)
  have hv1 : Not (v+1 <= a (S v+A)) := by
    intro H
    have H' := (hinv (v+1) _ (by omega)).mpr H
    omega
  have hbase : a (S v+A) = v := by omega
  have hlow : v+g <= a (S v+A+r) := (hinv (v+g) _ (by omega)).mp (by omega)
  have hupp : Not (v+g+2 <= a (S v+A+r)) := by
    intro H
    have H' := (hinv (v+g+2) _ (by omega)).mpr H
    omega
  split
  next H =>
    have H' : Not (v+g+1 <= a (S v+A+r)) := by
      intro J
      have J' := (hinv (v+g+1) _ (by omega)).mpr J
      omega
    omega
  next H =>
    have H' := (hinv (v+g+1) (S v+A+r) (by omega)).mp (by omega)
    omega

theorem window_fit (A r P g k v0 v : Int)
    (_hr : 0 < r) (hP : 0 < P ∧ P < r)
    (hg : 0 < g ∧ g < r) (hk : 0 < k ∧ k < g)
    (hv0 : A+r-1 <= v0 ∧ v0 <= A+r+P-2)
    (hv : v0 <= v ∧ v < v0+g+1-k) :
    A <= v+1-r ∧ v+g+1 < A+4*r := by omega

theorem block_total (g m h r s k P : Int)
    (hr : r = m*g+s) (hk : k=s-h) (hP : P=r-k) :
    (m-h)*g+h*(g+1) = P := by
  simp [Int.sub_mul, Int.mul_add]
  omega

#print axioms low_window
#print axioms no_other_high
#print axioms low_block_transfer
#print axioms window_fit
#print axioms block_total

end TwoGapTail29
