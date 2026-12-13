import Std.Tactic

-- The graph and forcing arguments are mathematical; these are their exact scalar transfers.
theorem linear_seed_extension (a h r q g c c1 s t : Int)
    (hl : r + q = a + h) (hcg : c <= g) (hc1 : 0 <= c1)
    (hq : q >= 2*(a-g)+4*c+c1) (hs : 3*s <= r+2*g+2*t) :
    6*(a-g+c)+3*s <= 5*a+h+2*t := by omega

theorem deletion_gain (v e s t B : Int)
    (hs : 3*s <= 2*v-e+1+3*t) (ht : 3*t <= 2*B) :
    3*(v-2*s) >= 2*e-v-4*B-2 := by omega

theorem packing_gain (v e s B : Int)
    (hd : 3*(v-2*s) >= 2*e-v-4*B-2)
    (hp : 168*(v-2*s+1) >= B) :
    1350*s <= 675*(v+1)-(2*e-v) := by omega

theorem universal_seed_extension (a h r q g c c1 s : Int)
    (hl : r + q = a+h) (hcg : c <= g) (hc : 0 <= c)
    (hc1 : 0 <= c1) (hq : q >= 2*(a-g)+4*c+c1)
    (hs : 1350*s <= 674*r+677*g) :
    2700*(a-g+c)+1350*s <= 2700*a+674*(h-a) := by omega

theorem universal_threshold (a h : Int) (hh : 337*h < 1687*a) :
    1350*a+337*(h-a) < 2700*a := by omega

theorem linear_threshold (a h t : Int) (hh : h+2*t < 7*a) :
    5*a+h+2*t < 12*a := by omega

theorem tree_defect (a h t : Nat) (hconn : a <= h+1)
    (hnon : h+2*t < a) : h+1=a ∧ t=0 := by omega

theorem connected_absolute (a h t k : Int)
    (htree : k = (if h+2*t < a then 1 else 0))
    (hconn : a <= h+1) (ht : 0 <= t) :
    max (6*a) (5*a+h+2*t) = 5*a+h+2*t+k := by
  by_cases hn : h+2*t < a
  · simp [hn] at htree
    simp only [Int.max_def]
    split <;> omega
  · simp [hn] at htree
    simp only [Int.max_def]
    split <;> omega

#print axioms linear_seed_extension
#print axioms deletion_gain
#print axioms packing_gain
#print axioms universal_seed_extension
#print axioms universal_threshold
#print axioms linear_threshold
#print axioms tree_defect
#print axioms connected_absolute
