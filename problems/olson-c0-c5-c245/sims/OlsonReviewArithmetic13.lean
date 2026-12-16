import Std
set_option autoImplicit false
namespace OlsonReview13
theorem longest_line_floor_bound (n : Nat) (hn : 49 <= n) : 43 <= (5*n+10)/6+1 := by omega
theorem generator_order_threshold (n : Nat) (hn : 49 <= n) : 5*n/7 < (5*n+10)/6+1 := by omega
theorem two_large_gaps_impossible (r e m : Nat) (hr : r <= 20) (hm : 43 <= m) : m <= r-5-e -> False := by omega
theorem finite_width_gap_contradiction (r e D W : Nat) (hD : 1 <= D) (hgap : D <= r-8-e) (hlower : r-8 <= W) (hupper : W <= D-1) : False := by omega
end OlsonReview13
