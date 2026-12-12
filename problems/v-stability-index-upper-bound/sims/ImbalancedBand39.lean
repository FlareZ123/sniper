import Std
namespace ImbalancedBand39

theorem unique_slot (K L h z : Int) (hL : 0 < L)
    (hr : 0 ≤ K-h*(3*L) ∧ K-h*(3*L) < 3*L)
    (hz : 0 < z* (3*L)-K ∧ z*(3*L)-K ≤ 3*L) : z = h+1 := by
  by_cases hc : z = h+1
  · exact hc
  have hz' : z ≤ h ∨ h+2 ≤ z := by omega
  rcases hz' with hz' | hz'
  · have hh := Int.mul_le_mul_of_nonneg_right hz' (by omega : 0 ≤ 3*L)
    omega
  · have hh := Int.mul_le_mul_of_nonneg_right hz' (by omega : 0 ≤ 3*L)
    rw [Int.add_mul] at hh
    omega

theorem high_crossing (a h B M e1 e2 D : Int)
    (hb : 2*M ≤ B) (hM : 0 < M) (hh : 0 ≤ h)
    (ha : h + 9*(B-M) ≤ a + e1)
    (ha' : a ≤ D + B + e2)
    (hk : D ≤ M) (he : e1+e2 < D) : False := by omega

theorem block_next_corner (A s t s' d c r : Int)
    (hit : A*s+t=d*c+r+1)
    (hstep : A*(s'-s) > t)
    : A*s' > d*c+r := by
  rw [Int.mul_sub] at hstep
  omega

theorem improvement (M Eold Enew A B e : Int)
    (hold : M*A-e ≤ Eold) (hnew : Enew ≤ M*B+e)
    (hgap : 2*e < M*(A-B)) : Enew < Eold := by
  rw [Int.mul_sub] at hgap
  omega

theorem persistent (q G g n : Int) (h : G ≤ g) : q+n+G < q+g+1+n := by omega

#print axioms unique_slot
#print axioms high_crossing
#print axioms block_next_corner
#print axioms improvement
#print axioms persistent
end ImbalancedBand39
