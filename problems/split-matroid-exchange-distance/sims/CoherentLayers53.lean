import Std
namespace CoherentLayers53

theorem odd_prep (n h p : Nat) (hn : n = 2*h+1) (hh : 1 <= h)
    (hp : p = h-1+2) : 2*p = n+1 := by omega

theorem two_cycle_budget (n prep rep rest : Nat) (hn : 2 <= n)
    (hp : prep <= n+1) (hr : rep = n) (hu : rest <= 4*(n-1)) :
    prep+rep+rest <= 3*(2*n-1) := by omega

theorem three_cycle_budget (k n prep residual : Nat) (hk : k = 3*n)
    (hn : 2 <= n) (hp : prep <= k+1) (hu : residual <= 6*(n-1)) :
    prep+residual <= 3*(k-1) := by omega

theorem long_budget (k t n prep residual : Nat) (ht : 4 <= t) (hn : 2 <= n)
    (hk : k = t*n) (hp : prep+n <= k) (hu : residual+2*t <= 2*k) :
    prep+residual+3 <= 3*k := by omega

theorem at_most_two_max_types (h : Nat) (hh : 2 <= h) : 2*h+1 < 3*h := by omega

#print axioms odd_prep
#print axioms two_cycle_budget
#print axioms three_cycle_budget
#print axioms long_budget
#print axioms at_most_two_max_types
end CoherentLayers53
