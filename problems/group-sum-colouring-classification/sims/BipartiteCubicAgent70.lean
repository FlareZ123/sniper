import Lean

namespace BipartiteCubicAgent70

def p (q t : Int) : Int :=
  q^7 - 3*q^6 + 5*q^5 - 7*q^4 + q^3*t + 6*q^3 - q^2*t^2 +
  2*q^2*t - 6*q^2 - 2*q*t^2 + 5*q*t - t^2

-- Scale each type-count row by q^2 and each projected internal wire by q.
def a0 (q t : Int) := t*q
def b0 (q t : Int) := (q-t)*q
def d0 (q t : Int) := q^2*(q-2)+t*q
def a1 (q t : Int) := q-t
def b1 (q t : Int) := q^2-2*q+t
def d1 (q t : Int) := (q-1)*q^2-2*(q-1)*q+(q-t)
def k (q a b d a' b' d' : Int) :=
  q^2*(a*d'+d*a'+2*b*b')+2*q*(q-1)*(b*d'+d*b')+(q-1)^2*d*d'
def k00 (q t : Int) := k q (a0 q t) (b0 q t) (d0 q t) (a0 q t) (b0 q t) (d0 q t)
def k01 (q t : Int) := k q (a0 q t) (b0 q t) (d0 q t) (a1 q t) (b1 q t) (d1 q t)
def k11 (q t : Int) := k q (a1 q t) (b1 q t) (d1 q t) (a1 q t) (b1 q t) (d1 q t)
def scaledTrace (q t : Int) := 2*q*k01 q t + q*(q-1)*k11 q t

theorem scaled_commutator (q t : Int) :
    q*(q-1)*k00 q t + q*(q-1)^2*k01 q t - q^3*k11 q t = q^2*p q t := by
  unfold k00 k01 k11 k a0 b0 d0 a1 b1 d1 p
  grind

theorem scaled_trace_difference (q t u : Int) :
    scaledTrace q t - scaledTrace q u =
      -q*(t-u)*((q+1)^3*(t+u-2)+2) := by
  unfold scaledTrace k01 k11 k a0 b0 d0 a1 b1 d1
  grind

theorem endpoint_zero (q : Int) :
    p q 0 = q^2 * ((q-3)^5 + 12*(q-3)^4 + 59*(q-3)^3 +
                  146*(q-3)^2 + 180*(q-3) + 84) := by
  unfold p
  grind

theorem endpoint_full (q : Int) : p q q = q^2 * (q-1)^3 * (q^2+2) := by
  unfold p
  grind

theorem chord (q t : Int) :
    q*p q t = (q-t)*p q 0 + t*p q q + q*(q+1)^2*t*(q-t) := by
  unfold p
  grind

theorem endpoint_positive (q : Int) (hq : 3 <= q) : 0 < p q 0 ∧ 0 < p q q := by
  have hq0 : 0 < q := by omega
  have hx : 0 <= q-3 := by omega
  have h1 : 0 < q-1 := by omega
  have h2 : 0 < q^2 := Int.pow_pos hq0
  have h3 : 0 < (q-1)^3 := Int.pow_pos h1
  have hx2 : 0 <= (q-3)^2 := Int.pow_nonneg hx
  have hx3 : 0 <= (q-3)^3 := Int.pow_nonneg hx
  have hx4 : 0 <= (q-3)^4 := Int.pow_nonneg hx
  have hx5 : 0 <= (q-3)^5 := Int.pow_nonneg hx
  constructor
  · rw [endpoint_zero]
    apply Int.mul_pos h2
    omega
  · rw [endpoint_full]
    exact Int.mul_pos (Int.mul_pos h2 h3) (by omega)

theorem commutator_positive (q t : Int) (hq : 3 <= q) (ht : 0 <= t) (htq : t <= q) :
    0 < p q t := by
  obtain ⟨h0,h1⟩ := endpoint_positive q hq
  have hqt : 0 <= q-t := by omega
  have hq0 : 0 < q := by omega
  have hq1 : 0 <= q+1 := by omega
  have h2 : 0 <= q*(q+1)^2*t*(q-t) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) (Int.pow_nonneg hq1)) ht) hqt
  have h3 : 0 <= (q-t)*p q 0 := Int.mul_nonneg hqt (by omega)
  have h4 : 0 <= t*p q q := Int.mul_nonneg ht (by omega)
  have h5 : 0 < q*p q t := by
    rw [chord]
    by_cases hz : t=0
    · have hpos : 0 < (q-t)*p q 0 := Int.mul_pos (by omega) h0
      omega
    · have hpos : 0 < t*p q q := Int.mul_pos (by omega) h1
      omega
  by_cases hp : 0 < p q t
  · exact hp
  · have hn' : p q t <= 0 := by omega
    have hbad : q*p q t <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hn'
    omega

theorem trace_factor_nonzero (q t u : Int) (hq : 3 <= q) :
    (q+1)^3 * (t+u-2) + 2 ≠ 0 := by
  have hq1 : 0 < q+1 := by omega
  have hp : 0 < (q+1)^3 := Int.pow_pos hq1
  have hq2 : 4 <= q+1 := by omega
  have hs : 4 <= (q+1)^2 := by
    have := Int.mul_le_mul_of_nonneg_right hq2 (show 0 <= q+1 by omega)
    rw [Int.pow_succ, Int.pow_one]
    omega
  have hc : 4 <= (q+1)^3 := by
    have := Int.mul_le_mul_of_nonneg_right hs (show 0 <= q+1 by omega)
    rw [Int.pow_succ]
    omega
  by_cases htu : 0 <= t+u-2
  · have := Int.mul_nonneg (show 0 <= (q+1)^3 by omega) htu
    omega
  · have hm : t+u-2 <= -1 := by omega
    have hk := Int.mul_le_mul_of_nonneg_left hm (show 0 <= (q+1)^3 by omega)
    omega

theorem distinct_trace (q t u : Int) (hq : 3 <= q) (h : t ≠ u) :
    (t-u)*((q+1)^3*(t+u-2)+2) ≠ 0 :=
  Int.mul_ne_zero (by omega) (trace_factor_nonzero q t u hq)

theorem odd_stub_count (k : Nat) : (2*k+1)-k = k+1 := by omega

theorem cubic_branch_bound (n : Nat) : 2*2049*n + 2*62*n = 4222*n := by omega

#print axioms scaled_commutator
#print axioms scaled_trace_difference
#print axioms endpoint_zero
#print axioms endpoint_full
#print axioms chord
#print axioms commutator_positive
#print axioms distinct_trace
#print axioms odd_stub_count
#print axioms cubic_branch_bound
end BipartiteCubicAgent70
