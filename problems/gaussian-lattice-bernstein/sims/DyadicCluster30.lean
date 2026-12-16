import Std
namespace DyadicCluster30
theorem separated_degree_budget (m g d : Nat) (hg : 2 <= g)
    (hd : d + g + 1 <= 2*m) : d <= 2*m-3 := by omega
theorem extremal_odd_two_groups (m g k : Nat) (hg : 2 <= g)
    (hm : m = k+2) (hd : (2*k+1) + g + 1 <= 2*m) : g = 2 := by omega
theorem degrees_saturate (a b d e : Nat) (ha : 1 <= a) (hb : 1 <= b)
    (hd : d <= 2*a-2) (he : e <= 2*b-2)
    (hs : 2*(a+b)-3 <= d+e+1) : d = 2*a-2 ∧ e = 2*b-2 := by omega
theorem one_nonconstant_group (a b : Nat) (_ha : 1 <= a) (_hb : 1 <= b)
    (h : 3 <= a+b) : 2 <= a ∨ 2 <= b := by omega
theorem highest_odd_missing (m : Nat) (hm : 2 <= m) : (2*m-3)%2 = 1 := by omega
theorem hermite_test_cancel (u : Int) (n : Nat) (hn : 1 <= n) :
    u*(n:Int)*u^(n-1) - (n:Int)*u^n = 0 := by
  have he : n = (n-1)+1 := by omega
  have hp : u^n = u^(n-1)*u := by
    calc
      u^n = u^((n-1)+1) := congrArg (fun t : Nat => u^t) he
      _ = u^(n-1)*u := by rw [Int.pow_succ]
  rw [hp]
  grind
theorem hermite_test_top_nonzero (n : Nat) (hn : 1 <= n) : -(n:Int) ≠ 0 := by omega
theorem hermite_test_degree (d e : Nat) (hd : 1 <= d) :
    (d-1)+(e+1)+1 = d+e+1 := by omega
theorem width_sensitive_budget (m w k : Nat) (hm : m = k+2) (hw : 3 <= w) :
    2*m-w-1 <= 2*k := by omega
theorem proper_critical_component (k n m : Nat) (hn : n <= k+3) (hmn : m < n)
    (h : 2*k+1 <= 2*m-2) : m = k+2 ∧ n = k+3 := by omega
theorem reflected_component_small (k n m : Nat) (hn : n <= 2*k+3) (hm : 2*m <= n) :
    m <= k+1 := by omega
theorem antisym_pair_budget (k n h : Nat) (hn : n = 2*h) (hh : k+2 <= h) :
    2*k+4 <= n := by omega
#print axioms separated_degree_budget
#print axioms extremal_odd_two_groups
#print axioms degrees_saturate
#print axioms one_nonconstant_group
#print axioms highest_odd_missing
#print axioms hermite_test_cancel
#print axioms hermite_test_top_nonzero
#print axioms hermite_test_degree
#print axioms width_sensitive_budget
#print axioms proper_critical_component
#print axioms reflected_component_small
#print axioms antisym_pair_budget
end DyadicCluster30
