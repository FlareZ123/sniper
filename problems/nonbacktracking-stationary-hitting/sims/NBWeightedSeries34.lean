import Std

namespace NBWeightedSeries34

def penalty (d w : Rat) : Rat :=
  d * (-w*w/3 + 4*w/9) - (w-2/5)*(1-w)/3

-- The endpoint is the lower leverage 2s/(3-s), with s=1/2-d.
theorem lower_endpoint (d ell : Rat) (hd : 0 ≤ d)
    (he : (5+2*d)*ell = 2-4*d) : penalty d ell ≤ 43*d/135 := by
  have hD : 0 < 5+2*d := by grind
  have hD2 : 0 < (5+2*d)*(5+2*d) := Rat.mul_pos hD hD
  have hD3 : 0 < 135*((5+2*d)*(5+2*d)) := Rat.mul_pos (by decide) hD2
  have hsq : 0 ≤ (14*d-1)*(14*d-1) := by
    by_cases h : 0 ≤ 14*d-1
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(14*d-1) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hnon := Rat.mul_nonneg (Rat.mul_nonneg (show (0:Rat) ≤ 7 by decide) hd) hsq
  have hfac : 135*((5+2*d)*(5+2*d))*(43*d/135-penalty d ell) =
      7*d*((14*d-1)*(14*d-1)) := by
    unfold penalty
    calc
      _ = (5+2*d)*(5+2*d)*(43*d-18) -
          45*(1-d)*(((5+2*d)*ell)*((5+2*d)*ell)) -
          (60*d-63)*(5+2*d)*((5+2*d)*ell) := by grind
      _ = 7*d*((14*d-1)*(14*d-1)) := by rw [he]; grind
  have hprod : 0 ≤ 135*((5+2*d)*(5+2*d))*(43*d/135-penalty d ell) := by
    rw [hfac]; exact hnon
  have hzero : 135*((5+2*d)*(5+2*d))*0 ≤
      135*((5+2*d)*(5+2*d))*(43*d/135-penalty d ell) := by grind
  have h := Rat.le_of_mul_le_mul_left hzero hD3
  grind

theorem nonseries_penalty (d ell w : Rat) (hd : 0 ≤ d) (hd2 : d ≤ 1/2)
    (he : (5+2*d)*ell = 2-4*d) (hel : ell ≤ w) (hw : w ≤ 1) :
    penalty d w ≤ 43*d/135 := by
  have hlo := lower_endpoint d ell hd he
  have hhi : penalty d 1 ≤ 43*d/135 := by unfold penalty; grind
  have hA : 0 ≤ 1-w := by grind
  have hB : 0 ≤ w-ell := by grind
  have hC : 0 ≤ 43*d/135-penalty d ell := by grind
  have hE : 0 ≤ 43*d/135-penalty d 1 := by grind
  have hF : 0 ≤ (1-ell)*(1-d)/3 := by
    have hl : 0 ≤ 1-ell := by grind
    have hdd : 0 ≤ (1-d)/3 := by grind
    have hh := Rat.mul_nonneg hl hdd
    grind
  have hp := Rat.mul_nonneg hA hC
  have hq := Rat.mul_nonneg hB hE
  have hr := Rat.mul_nonneg (Rat.mul_nonneg hF hB) hA
  have hid : (1-ell)*(43*d/135-penalty d w) =
      (1-w)*(43*d/135-penalty d ell) + (w-ell)*(43*d/135-penalty d 1) +
      (1-ell)*(1-d)/3*(w-ell)*(1-w) := by unfold penalty; grind
  have hnon : 0 ≤ (1-ell)*(43*d/135-penalty d w) := by rw [hid]; grind
  by_cases hh : ell = 1
  · have hh2 : w = 1 := by grind
    simpa [hh2] using hhi
  · have hpos : 0 < 1-ell := by grind
    have hzero : (1-ell)*0 ≤ (1-ell)*(43*d/135-penalty d w) := by grind
    have hh2 := Rat.le_of_mul_le_mul_left hzero hpos
    grind

-- The class cancellation is exact: (1-d)(1/2+d)^2 = 1/4+3d/4-d^3.
theorem weighted_square_identity (d : Rat) :
    (1-d)*(1/2+d)*(1/2+d) = 1/4+3*d/4-d*d*d := by grind

theorem weighted_square_sum (l T U : Rat) (hl : 0 < l) (ht : 0 ≤ T) (hu : 0 ≤ U) :
    l*(l/4+3*T/4-U) ≤ (l/2+T)*(l/2+T) := by
  have h1 := Rat.mul_nonneg (Rat.le_of_lt hl) ht
  have h2 := Rat.mul_nonneg (Rat.le_of_lt hl) hu
  have h3 := Rat.mul_nonneg ht ht
  grind

-- Per-edge series delta coefficient after using z=s-(1-w).
theorem series_coefficient_identity (d s p : Rat) :
    d*(-(1-p)*(1-p)/3+4*(1-p)/9+2*(s-p)/9) =
    d/3-d*p*p/3-2*d*(1-s)/9 := by grind

-- f_l(s) convex and upper-bounded by the endpoint at s=1.
theorem series_endpoint (l s : Rat) (hl : 2 ≤ l) (hs : 0 ≤ s) (hs1 : s ≤ 1) :
    l*((l-1)*s/9-s/5) + s*s/3 ≤ l*((l-1)/9-1/5)+1/3 := by
  have hA : 0 ≤ 1-s := by grind
  have hB : 0 ≤ (l-2)*(l-2) := Rat.mul_nonneg (by grind) (by grind)
  have hC : 0 ≤ l-2 := by grind
  have hcoef : 0 ≤ l*((l-1)/9-1/5)+1/3 := by
    -- = (l-2)^2/9 + 2(l-2)/15 + 7/45
    grind
  have h1 := Rat.mul_nonneg hA hcoef
  have h2 := Rat.mul_nonneg hs hA
  grind

theorem series_length_slack (l : Rat) (hl : 2 ≤ l) :
    l*((l-1)/9-1/5)+1/3 ≤ l*((l-1)/9-1/30) := by grind

-- This is exactly the heterogeneous dual obtained from the quotient constraints.
theorem component_series_bound (q k t c Q J E : Rat)
    (hQ : Q = q-1) (hc : c = q+1-k/2+t/2)
    (hJ : J ≤ 5*Q/9-2*c/15+t/12+4*q/105+71*k/1260-83/315)
    (hE : E ≤ 1-q/4+t/20+J) :
    E ≤ 53*q/252+31*k/252+1/21+t/15 := by grind

theorem component_no_series_bound (q k t c Q J E : Rat)
    (hQ : Q = q-1) (hc : c = q+1-k/2+t/2)
    (hJ : J ≤ 5*Q/9-2*c/15+43*t/540)
    (hE : E ≤ 1-q/4+t/20+J) :
    E ≤ 31*q/180+k/15+14/45+17*t/270 := by grind

-- The degree-four/five cut packing improvement, written on rational scalars.
theorem cut_packing45 (q k t N S S5 : Rat)
    (h1 : 3*S+S5 ≤ 3*N+k)
    (h2 : 2*(N+1)-S ≤ q)
    (h3 : t-2*(q-N-1) ≤ S5) :
    5*N ≤ 5*q-8+k-t := by grind

theorem no_series_large45 (q k t N E : Rat)
    (hq : 193 ≤ q) (hk : 1 ≤ k) (ht : t ≤ q)
    (hN : 5*N ≤ 5*q-8+k-t)
    (hE : E ≤ 31*q/180+k/15+14/45+17*t/270-(q-1-N)/18) :
    E < 16651*q/73260+19147*(k-2)/73260 := by grind

-- Quotient packing with large leaf reserve and odd-cut parity.
theorem cut_packing45_reserve (q k t N S S5 L : Rat)
    (h1 : 3*S+S5 ≤ 3*N+k)
    (h2 : 2*(N+1)-S+3*L ≤ q)
    (h3 : t-2*(q-N-1)+3*L ≤ S5) :
    5*N ≤ 5*q-8+k-t-12*L := by grind

theorem cut_packing45_parity (q k t N S5 L : Rat)
    (h1 : t-2*(q-N-1)+3*L ≤ S5)
    (h2 : S5 ≤ 2*k+L-2) :
    N ≤ q-1-t/2-L+k-1 := by grind

theorem no_series_large45_parity (q k t N E L : Rat)
    (hq : 30 ≤ q) (hk : 1 ≤ k) (ht : t ≤ q)
    (hL : 0 ≤ L) (hL2 : 2-k ≤ L)
    (hN : N ≤ q-1-t/2-L+k-1)
    (hE : E ≤ 31*q/180+k/15+14/45+17*t/270-(q-1-N)/18) :
    E < 16651*q/73260+19147*(k-2)/73260 := by
  by_cases hk2 : k ≤ 2 <;> grind

theorem no_series_many_ports45 (q k t N E L : Rat)
    (hq : 9 ≤ q) (hk : 5 ≤ k) (ht : t ≤ q)
    (hL : 0 ≤ L)
    (hN : N ≤ q-1-t/2-L+k-1)
    (hE : E ≤ 31*q/180+k/15+14/45+17*t/270-(q-1-N)/18) :
    E < 16651*q/73260+19147*(k-2)/73260 := by grind

theorem no_series_root45 (q t N E L : Rat)
    (hq : 9 ≤ q) (ht : t ≤ q) (hL : 2 ≤ L)
    (hN : N ≤ q-1-t/2-L-1)
    (hE : E ≤ 31*q/180+14/45+17*t/270-(q-1-N)/18-3/4) :
    E < 16651*q/73260-2*19147/73260 := by grind

#print axioms lower_endpoint
#print axioms nonseries_penalty
#print axioms weighted_square_identity
#print axioms weighted_square_sum
#print axioms series_coefficient_identity
#print axioms series_endpoint
#print axioms series_length_slack
#print axioms component_series_bound
#print axioms component_no_series_bound
#print axioms cut_packing45
#print axioms no_series_large45
#print axioms cut_packing45_reserve
#print axioms cut_packing45_parity
#print axioms no_series_large45_parity
#print axioms no_series_many_ports45
#print axioms no_series_root45
end NBWeightedSeries34
