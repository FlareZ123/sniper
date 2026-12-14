import Std
namespace GohM2Agent120

theorem factor_six (r q : Nat) (hr : 3 ≤ r) (hq : 1 ≤ q)
    (h : r*q=6) : (r=3 ∧ q=2) ∨ (r=6 ∧ q=1) := by
  have hqle : q ≤ 2 := by
    by_contra hn
    have hq3 : 3 ≤ q := by omega
    have hmul : 9 ≤ r*q := by
      calc 9 = 3*3 := by omega
           _ ≤ r*q := Nat.mul_le_mul hr hq3
    omega
  have hqc : q=1 ∨ q=2 := by omega
  rcases hqc with h1|h2
  · subst q; right; omega
  · subst q; left; omega

theorem factor_eight (r q : Nat) (hr : 3 ≤ r) (hq : 1 ≤ q)
    (h : r*q=8) : (r=4 ∧ q=2) ∨ (r=8 ∧ q=1) := by
  have hqle : q ≤ 2 := by
    by_contra hn
    have hq3 : 3 ≤ q := by omega
    have hmul : 9 ≤ r*q := by
      calc 9 = 3*3 := by omega
           _ ≤ r*q := Nat.mul_le_mul hr hq3
    omega
  have hqc : q=1 ∨ q=2 := by omega
  rcases hqc with h1|h2
  · subst q; right; omega
  · subst q; left; omega

def A8 : List Nat := [0,1,2,3,4,5,6,7]
def B2 (k : Nat) : List Nat := [k,k+1]
def C2 (k : Nat) : List Nat := A8.filter (fun x => !(B2 k).contains x)
def S2 : List Nat := [0,1,2,3,4,5,6,7,8]

theorem interval_pair_in_sumset (k : Nat) (hk : k ≤ 6) :
    ∃ x y, x ∈ C2 k ∧ y ∈ C2 k ∧ x ≠ y ∧ S2.contains (x+y) := by
  have hc : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 := by omega
  rcases hc with h0|h1|h2|h3|h4|h5|h6 <;> subst k <;> decide

#print axioms factor_six
#print axioms factor_eight
#print axioms interval_pair_in_sumset

end GohM2Agent120
