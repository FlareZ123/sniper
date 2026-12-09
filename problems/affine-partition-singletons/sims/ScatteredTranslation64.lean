import Std

namespace ScatteredTranslation64

/-- The ordered ratio count is three times the number of eligible scalars. -/
theorem ratioCount (n b : Nat)
    (h : 6*n = 3*(b-2)) : 2*n = b-2 := by omega

/-- Prime extension degree: each used direction contributes at most one time. -/
theorem primeBound (m q : Nat) (hm : 2 <= m) (hq : q = 2*m) :
    m-1 < q-2 := by omega

/-- Prime-square extension degree: the only proper subfield has size 2*k;
    write q=(2*k)*r. The maximum number of ordinary slices falls short. -/
theorem squareBound (k r : Nat) (hk : 2 <= k) (hr : 2 <= r) :
    k*r-1+(k-1)*(r-1) < 2*(k*r)-2 := by
  have h1 := Nat.sub_mul k 1 r
  rw [Nat.one_mul] at h1
  have h2 := Nat.mul_sub (k-1) r 1
  rw [Nat.mul_one] at h2
  have hp : k*r >= k := Nat.le_mul_of_pos_right k (by omega)
  have hp' : k*r >= r := by
    rw [Nat.mul_comm]
    exact Nat.le_mul_of_pos_right r (by omega)
  have h3 : (k-1)*r >= k-1 := Nat.le_mul_of_pos_right (k-1) (by omega)
  omega

/-- If the complete ordinary-time count is bounded by the scalar capacity,
    there is no solution in the prime-square case. -/
theorem squareImpossible (k r times : Nat) (hk : 2 <= k) (hr : 2 <= r)
    (hc : times <= k*r-1+(k-1)*(r-1))
    (ht : times = 2*(k*r)-2) : False := by
  have h := squareBound k r hk hr
  omega

#print axioms ratioCount
#print axioms primeBound
#print axioms squareBound
#print axioms squareImpossible
end ScatteredTranslation64
