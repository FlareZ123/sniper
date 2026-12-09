import Std

namespace QuadruplePunctured22
-- The ten events split into four singleton, one quadrupling,
-- three doubling and two tripling equations. Their multiplicities are
-- at most 2,1,2,1 respectively for nonzero a.
theorem event_cap (s f d t : Nat) (hs : s <= 2) (hf : f <= 1)
    (hd : d <= 2) (ht : t <= 1) : s + f + d + t <= 6 := by omega

theorem outside_exists (n u : Nat) (hn : 13 <= n) (hu : 6*u <= 5*n) :
    u + 2 < n := by omega

theorem active_two_cut (n q t B : Nat) (hq : q <= 8) (ht : t <= 9)
    (hB : B <= 4 + q*q + 3*q + 2*t) (hn : n <= B+2*q) : n <= 126 := by
  have hsq : q*q <= 8*8 := Nat.mul_le_mul hq hq
  omega

theorem active_three_cut (n t B : Nat) (ht : t <= 9)
    (hB : B <= 14+2*t) (hn : n <= 3*B+2*t) : n <= 114 := by omega

theorem odd_three_cut (h : Nat) (hh : h - 2 <= 14) : 3*h <= 48 := by omega

theorem odd_nine_cut (h : Nat) (hh : 3*(h-2) <= 26) : 9*h <= 90 := by omega

theorem odd_cut (n h : Nat) (h1 : n = 3*h ∨ n = 9*h)
    (h2 : n = 3*h → h <= 16) (h3 : n = 9*h → h <= 10) : n <= 90 := by omega

theorem constant_zero (n B d : Nat) (hn : B+2<n) (hm : d*(n-2) <= B) : d=0 := by
  by_cases hnz : d=0
  · exact hnz
  have hd : 1 <= d := by omega
  have hh : 1*(n-2) <= d*(n-2) := Nat.mul_le_mul_right (n-2) hd
  omega

#print axioms event_cap
#print axioms outside_exists
#print axioms active_two_cut
#print axioms active_three_cut
#print axioms odd_three_cut
#print axioms odd_nine_cut
#print axioms odd_cut
#print axioms constant_zero
end QuadruplePunctured22
