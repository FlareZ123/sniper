import Std

set_option maxHeartbeats 1000000

-- All symbols are integer-scaled counts. The first identity uses
-- a1 = m+n*u and 2*a2 = m*(m-1)-2*t+2*m*(n-d)*u+n*(n-1)*u^2.
theorem firstGap (n m t u d : Int) :
    (m+n*u)^2 - (m*(m-1)-2*t+2*m*(n-d)*u+n*(n-1)*u^2) =
      m+2*t+2*m*d*u+n*u^2 := by grind

#print axioms firstGap

def a1 (n m u : Rat) : Rat := m+n*u

def a2 (n m c u d : Rat) : Rat := c+m*(n-d)*u+n*(n-1)/2*u^2

def a3 (n m c b k u d : Rat) : Rat :=
  b+((n-2*d)*c-(1-d)*d*k)*u + m*(n-2)*((n+1)/2-d)*u^2+n*(n-1)*(n-2)/6*u^3

def g0 (m c b : Rat) : Rat := 2*c^2-3*m*b

def g1 (n m c b k d : Rat) : Rat := m*c*(n+2*d)+3*m*(1-d)*d*k-3*n*b

def g2 (n m c k d : Rat) : Rat :=
  m^2*(n^2/2+3*n/2+3-(n+6)*d+2*d^2) + n*(6*d-n-2)*c+3*n*(1-d)*d*k

def g3 (n m d : Rat) : Rat := m*n*(n+2+(n-4)*d)

def g4 (n : Rat) : Rat := n^2*(n-1)/2

theorem secondGap (n m c b k u d : Rat) :
  2*a2 n m c u d ^ 2 - 3*a1 n m u * a3 n m c b k u d =
    g0 m c b + g1 n m c b k d*u + g2 n m c k d*u^2 + g3 n m d*u^3 + g4 n*u^4 := by
  unfold a1 a2 a3 g0 g1 g2 g3 g4
  grind

#print axioms secondGap

theorem g1_nonneg (n m c b k d : Rat)
    (hn : 0 ≤ n) (hm : 0 ≤ m) (hc : 0 ≤ c) (hk : 0 ≤ k)
    (hd : 0 ≤ d) (hd1 : d ≤ 1) (hb : 3*b ≤ (m-2)*c) :
    0 ≤ g1 n m c b k d := by
  have h1 := Rat.mul_nonneg hm (Rat.mul_nonneg hc hd)
  have h2 := Rat.mul_nonneg hn hc
  have h3 := Rat.mul_nonneg hm (Rat.mul_nonneg (show 0 ≤ 1-d by grind) (Rat.mul_nonneg hd hk))
  have h4 := Rat.mul_nonneg hn (show 0 ≤ (m-2)*c-3*b by grind)
  unfold g1
  grind


theorem g2_nonneg (n m c k d : Rat)
    (hn : 3 ≤ n) (hm : 0 ≤ m) (hc : 0 ≤ c) (hk : 0 ≤ k)
    (hd : 0 ≤ d) (hd1 : d ≤ 1) (hc2 : 2*c ≤ m^2) :
    0 ≤ g2 n m c k d := by
  have hn0 : 0 ≤ n := by grind
  have hm2 := Rat.mul_nonneg hm hm
  have hnd := Rat.mul_nonneg hn0 (Rat.mul_nonneg (show 0 ≤ 1-d by grind) (Rat.mul_nonneg hd hk))
  have hd2 := Rat.mul_nonneg hd hd
  unfold g2
  by_cases h : 0 ≤ n*(6*d-n-2)
  · have hh := Rat.mul_nonneg h hc
    have H : 0 ≤ n^2/2+3*n/2+3-(n+6)*d+2*d^2 := by
      have H1 := Rat.mul_nonneg (show 0 ≤ n+6 by grind) (show 0 ≤ 1-d by grind)
      have H2 := Rat.mul_nonneg hn0 (show 0 ≤ n-1 by grind)
      grind
    have HH := Rat.mul_nonneg hm2 H
    grind
  · have hneg : 0 ≤ -(n*(6*d-n-2)) := by grind
    have H1 := Rat.mul_nonneg hneg (show 0 ≤ m^2-2*c by grind)
    have H2 := Rat.mul_nonneg (show 0 ≤ 2*n-6 by grind) hd
    have H3 : 0 ≤ n/2+3+(2*n-6)*d+2*d^2 := by grind
    have H4 := Rat.mul_nonneg hm2 H3
    grind

theorem g3_nonneg (n m d : Rat) (hn : 3 ≤ n) (hm : 0 ≤ m)
    (hd : 0 ≤ d) (hd1 : d ≤ 1) : 0 ≤ g3 n m d := by
  have hn0 : 0 ≤ n := by grind
  have H := Rat.mul_nonneg (show 0 ≤ n-3 by grind) hd
  have H1 : 0 ≤ n+2+(n-4)*d := by grind
  unfold g3
  exact Rat.mul_nonneg (Rat.mul_nonneg hm hn0) H1

theorem g4_nonneg (n : Rat) (hn : 3 ≤ n) : 0 ≤ g4 n := by
  have h : 0 ≤ n := by grind
  have H := Rat.mul_nonneg (Rat.mul_nonneg h h) (show 0 ≤ n-1 by grind)
  unfold g4
  grind

theorem second_gap_nonneg (n m c b k u d : Rat)
    (hn : 3 ≤ n) (hm : 0 ≤ m) (hc : 0 ≤ c) (hk : 0 ≤ k)
    (hu : 0 ≤ u) (hd : 0 ≤ d) (hd1 : d ≤ 1)
    (hc2 : 2*c ≤ m^2) (hb : 3*b ≤ (m-2)*c) (h0 : 0 ≤ g0 m c b) :
    0 ≤ 2*a2 n m c u d ^ 2 - 3*a1 n m u * a3 n m c b k u d := by
  rw [secondGap]
  have H1 := Rat.mul_nonneg (g1_nonneg n m c b k d (by grind) hm hc hk hd hd1 hb) hu
  have hu2 := Rat.mul_nonneg hu hu
  have H2 := Rat.mul_nonneg (g2_nonneg n m c k d hn hm hc hk hd hd1 hc2) hu2
  have H3 := Rat.mul_nonneg (g3_nonneg n m d hn hm hd hd1) (Rat.mul_nonneg hu2 hu)
  have H4 := Rat.mul_nonneg (g4_nonneg n hn) (Rat.mul_nonneg hu2 hu2)
  grind

#print axioms second_gap_nonneg

theorem first_gap_nonneg (n m t u d : Rat)
    (hn : 0 ≤ n) (hm : 0 ≤ m) (ht : 0 ≤ t) (hu : 0 ≤ u) (hd : 0 ≤ d) :
    0 ≤ (m+n*u)^2 - (m*(m-1)-2*t+2*m*(n-d)*u+n*(n-1)*u^2) := by
  have H := Rat.mul_nonneg hm (Rat.mul_nonneg hd hu)
  have H2 := Rat.mul_nonneg hn (Rat.mul_nonneg hu hu)
  grind

#print axioms first_gap_nonneg
