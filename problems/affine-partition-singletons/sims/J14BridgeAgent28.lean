import Std
namespace J14BridgeAgent28

def collisions (n : Nat) : Nat := n * (n - 1)

theorem affine_point_cap (x : Nat) (h : collisions x <= 14) : x <= 4 := by
  by_cases hx0 : x <= 4
  · exact hx0
  have hx : 5 <= x := by omega
  have hy : 4 <= x - 1 := by omega
  have h20 : 20 <= x * (x - 1) := Nat.mul_le_mul hx hy
  change x * (x - 1) <= 14 at h
  omega

theorem infinity_point_cap (x : Nat) (h : collisions x <= 24) : x <= 5 := by
  by_cases hx0 : x <= 5
  · exact hx0
  have hx : 6 <= x := by omega
  have hy : 5 <= x - 1 := by omega
  have h30 : 30 <= x * (x - 1) := Nat.mul_le_mul hx hy
  change x * (x - 1) <= 24 at h
  omega

theorem e2_incidence_budget (J V D S : Int)
    (hJ : J <= 14) (hV : V <= 24) (hD : D = J + V) (hS : S = D - 6) :
    D <= 38 /\ S <= 32 := by omega

theorem e2_direction_budget (V I E : Int)
    (hI : 34 <= I) (hE : 5 * I <= E) (hEid : E = 608 - 17 * V) : V <= 25 := by omega

theorem e2_direction_even (V : Int) (hV : V <= 25) (hEven : V % 2 = 0) : V <= 24 := by omega

theorem rechart_not_small (d c : Nat) (h : 12 < 2 * (d - c)) : c + 7 <= d := by
  have h7 : 7 <= d - c := by omega
  omega

theorem distinguished_chart_is_j14 (v d cQ : Nat)
    (hd : d = v + 7) (hc : cQ = v) : 2 * (d - cQ) = 14 := by omega

theorem all_double_recharts_bounded (d c : Nat)
    (hd : d <= 8) (hc : c + 7 <= d) :
    14 <= 2 * (d - c) /\ 2 * (d - c) <= 16 /\ c <= 1 := by
  have h7 : 7 <= d - c := by omega
  have hUpper : d - c <= 8 := by omega
  omega

theorem pair_terminal_interface (v d cQ cR : Nat)
    (hd : d = v + 7) (hcQ : cQ = v)
    (hR : 12 < 2 * (d - cR)) (hd8 : d <= 8) :
    2 * (d - cQ) = 14 /\ cR <= 1 /\ 2 * (d - cR) <= 16 := by
  have hc : cR + 7 <= d := rechart_not_small d cR hR
  have hr := all_double_recharts_bounded d cR hd8 hc
  exact ⟨distinguished_chart_is_j14 v d cQ hd hcQ, hr.2.2, hr.2.1⟩

#print axioms affine_point_cap
#print axioms infinity_point_cap
#print axioms e2_incidence_budget
#print axioms e2_direction_budget
#print axioms pair_terminal_interface
end J14BridgeAgent28
