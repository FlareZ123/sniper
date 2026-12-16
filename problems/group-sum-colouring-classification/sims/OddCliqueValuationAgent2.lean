import Lean
namespace OddCliqueValuationAgent2

theorem choice_odd (m a b : Nat) (ha : a ≤ m) (hb : b ≤ m)
    (h : (a+b)%2 = 1) : ((m-a)+(m-b))%2=1 := by omega

theorem weighted_odd (a b x y : Int) (h : (a+b)%2=1)
    (hx : x%2=1) (hy : y%2=1) : (a*x+b*y)%2=1 := by
  rw [Int.add_emod (a*x) (b*y) 2, Int.mul_emod a x 2, Int.mul_emod b y 2, hx, hy]
  simp only [Int.mul_one, Int.emod_emod]
  rw [← Int.add_emod]
  exact h

theorem paired_congruence (u v d x y : Int) (hx : x%2=1) (hy : y%2=1)
    (hu : u=d*x) (hv : v=d*y) : (u+v)=2*d*((x+y)/2) := by
  rw [hu,hv]
  have h : x+y=2*((x+y)/2) := by omega
  calc
    d*x+d*y=d*(x+y) := by grind
    _ = d*(2*((x+y)/2)) := by rw [← h]
    _ = 2*d*((x+y)/2) := by grind

theorem carry_at_most_one (p r s : Nat) (hp : 2≤p) (hr:r<p) (hs:s<p) :
    (r+s+1)/p ≤ 1 := by
  apply (Nat.div_le_iff_le_mul (by omega : 0 < p)).2
  omega

#print axioms choice_odd
#print axioms weighted_odd
#print axioms paired_congruence
#print axioms carry_at_most_one
end OddCliqueValuationAgent2
