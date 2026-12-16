import Std

namespace Periodic21

-- A cube shift in direction i leaves the i-th hit exactly unchanged.
theorem toggle_hit (a d i h : Int) :
    a - i*h + i*(d+h) = a+i*d := by
  rw [Int.mul_add]
  omega

-- If the dominant common slope exceeds every residual slope, every
-- non-target hit varies injectively with the integer parameter.
theorem dominant_slope (D c j k : Int) (hp : 0 < D)
    (hc1 : -D < c) (hc2 : c < D) (hne : j ≠ k) :
    (j-k)*D+c ≠ 0 := by
  by_cases hj : j-k ≥ 1
  · have hh := Int.mul_le_mul_of_nonneg_right hj (Int.le_of_lt hp)
    simp only [Int.one_mul] at hh
    omega
  · have hneg : j-k ≤ -1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hneg (Int.le_of_lt hp)
    simp only [Int.neg_mul, Int.one_mul] at hh
    omega

theorem modulus_slope (D c : Int) (hc : -D < c) : 0 < D+c := by omega

theorem affine_injective (c s h h' : Int) (hs : s ≠ 0)
    (eq : c+s*h = c+s*h') : h=h' := by
  have hh : s*h = s*h' := by omega
  exact Int.eq_of_mul_eq_mul_left hs hh

-- Exact fullness: a positive first representative at most d, followed by
-- exactly k hits. The next representative is beyond the interval.
def Full (n a d k : Int) : Prop :=
  1 ≤ a ∧ a ≤ d ∧ 1 < d ∧ 1 ≤ k ∧ a+(k-1)*d ≤ n ∧ n < a+k*d

-- For the distinguished empty endpoint row, the extra hit equals x.
theorem empty_endpoint_full (n a d k x : Int)
    (ha : 1 ≤ a) (had : a ≤ d) (hd : 1 < d) (hk : 1 ≤ k)
    (hx : a+k*d=x) (hin : x≤n) (hout : n<x+d) :
    Full n a d (k+1) := by
  unfold Full
  have h1 : (k+1-1)*d=k*d := by congr 1 <;> omega
  have h2 : (k+1)*d=k*d+d := by rw [Int.add_mul, Int.one_mul]
  omega

-- Nonempty endpoint cubes have k hits and no extra endpoint hit.
theorem nonempty_endpoint_full (n a d k x h : Int)
    (ha : 1≤a) (had : a≤d) (hd : 1<d) (hk : 1≤k)
    (hprev : a+(k-1)*d≤n) (hh : x+h≤a+k*d)
    (hx : n<x+h) : Full n a d k := by
  exact ⟨ha,had,hd,hk,hprev,by omega⟩

-- Reflect a full row without changing its modulus or its hit count.
theorem reflect_full (n a d k : Int) (hf : Full n a d k) :
    Full n (n+1-a-(k-1)*d) d k := by
  obtain ⟨ha,had,hd,hk,hl,hr⟩ := hf
  unfold Full
  have he : k*d=(k-1)*d+d := by
    rw [Int.sub_mul, Int.one_mul]
    omega
  omega

-- Every proper unpaired hit lies earlier than its target, by at least h.
theorem unpaired_progress (x h s : Int) (hh : 0<h) (hs : 1≤s) :
    x-h*s ≤ x-h := by
  have hmul := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hh)
  simp only [Int.mul_one] at hmul
  omega

-- Pointwise multiplicities of the two states of a recursively combined trade.
-- At each point, C is the common layer; O and E the two unpaired layers;
-- B is the sum of child base multiplicities, X the one-point target.
theorem composition_counts (C O E B X : Nat) :
    (C+O)+(B+E) = C+O+E+B ∧
    (C+E+X)+(B+O) = C+O+E+B+X := by omega

-- Exact fullness bounds the reciprocal contribution: n < (k+1)*d,
-- and a row having at least K hits must have (K-1)*d < n.
theorem modulus_bounds (n a d k K H : Int)
    (hf : Full n a d k) (hK : K≤k) (hH : k≤H) :
    (K-1)*d < n ∧ n < (H+1)*d := by
  obtain ⟨ha,had,hd,hk,hl,hr⟩ := hf
  have h1 := Int.mul_le_mul_of_nonneg_right (show K-1≤k-1 by omega) (show 0≤d by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show k≤H by omega) (show 0≤d by omega)
  rw [Int.add_mul, Int.one_mul]
  omega

-- Capacity sum telescoping in the special case H=K: k rows are available
-- only for n/(k+1)<d<n/(k-1). The theorem itself needs no division.
theorem layer_bound (n d k j : Int) (h : (k-1)*d<n)
    (hj : j≤k) (hd : 0≤d) : (j-1)*d<n := by
  have hh := Int.mul_le_mul_of_nonneg_right (show j-1≤k-1 by omega) hd
  omega

end Periodic21

#print axioms Periodic21.toggle_hit
#print axioms Periodic21.dominant_slope
#print axioms Periodic21.modulus_slope
#print axioms Periodic21.affine_injective
#print axioms Periodic21.empty_endpoint_full
#print axioms Periodic21.nonempty_endpoint_full
#print axioms Periodic21.reflect_full
#print axioms Periodic21.unpaired_progress
#print axioms Periodic21.composition_counts
#print axioms Periodic21.modulus_bounds
#print axioms Periodic21.layer_bound
