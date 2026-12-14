import SixBowtie90
import SixSlack90

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SixComplete90
open SixBowtie90

def seed25 : Edges := [(0,3),(0,6),(0,13),(0,14),(1,9),(1,10),(1,11),(1,12),(2,4),(2,5),(2,7),(2,8),(3,4),(3,15),(4,5),(5,16),(6,15),(6,16),(7,8),(7,17),(8,18),(9,10),(9,19),(10,20),(11,12),(11,21),(12,22),(13,14),(13,23),(14,24),(17,24),(18,22),(19,21),(20,23)]

theorem seed25_data : Valid 25 seed25 ∧ seed25.length = 34 := by unfold Valid; decide


-- The hypotheses are the analytic slack classifications and the order-seven exclusion.
def Admissible (p nE ell : Int) : Prop :=
  0≤ell ∧ ell≠1 ∧ (ell=0 → p%3=0) ∧
  (ell=2 → p≠5 ∧ p≠6 ∧ p≠7 ∧ p≠9) ∧
  nE=3*p-4*ell ∧ 5≤nE ∧ (nE=5 → p=15) ∧ (p=9 → nE≠7)

theorem exclude_r1_p7 (nE ell : Int) (h : Admissible 7 nE ell) (hr : nE%12=1) : False := by
  unfold Admissible at h
  omega

theorem exclude_r7_p5 (nE ell : Int) (h : Admissible 5 nE ell) (hr : nE%12=7) : False := by
  unfold Admissible at h
  omega

theorem exclude_r7_p9 (nE ell : Int) (h : Admissible 9 nE ell) (hr : nE%12=7) : False := by
  unfold Admissible at h
  omega

theorem exclude_r10_p6 (nE ell : Int) (h : Admissible 6 nE ell) (hr : nE%12=10) : False := by
  unfold Admissible at h
  omega

def offset (r : Nat) : Nat := [0,11,10,9,4,11,6,13,8,3,10,9][r%12]!

theorem offset_divisibility (n : Nat) : (5*n+offset n)%4=0 := by
  have h : n%12<12 := Nat.mod_lt _ (by decide)
  unfold offset
  have hr : n%12=0 ∨ n%12=1 ∨ n%12=2 ∨ n%12=3 ∨ n%12=4 ∨ n%12=5 ∨ n%12=6 ∨ n%12=7 ∨ n%12=8 ∨ n%12=9 ∨ n%12=10 ∨ n%12=11 := by omega
  rcases hr with h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h'|h' <;> simp [h'] <;> omega

#print axioms seed25_data
#print axioms exclude_r1_p7
#print axioms exclude_r7_p5
#print axioms exclude_r7_p9
#print axioms exclude_r10_p6
#print axioms offset_divisibility
end SixComplete90
