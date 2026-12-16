import Std
namespace MixedCover110
-- Averaging each 7-colour difference transition gives p*(6-q)<=14.
-- The following finite arithmetic is the only cardinality step needed
-- to force an empty endpoint among three five-site template pairs.
theorem noTwoWeak :
    ∀ a b c d : Fin 7,
      a.val >= 5 → a.val * (6-b.val) <= 14 →
      b.val * (6-c.val) <= 14 → c.val * (6-d.val) <= 14 → d.val >= 2 := by decide

theorem zeroLeftSizes :
    ∀ b c d : Fin 7,
      6 * (6-b.val) <= 14 → b.val * (6-c.val) <= 14 →
      c.val * (6-d.val) <= 14 → d.val <= 2 →
      b.val = 4 ∧ c.val = 3 ∧ d.val = 2 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 5000000 in
theorem weakRightSizes : (List.range 7).all (fun a => (List.range 7).all (fun b =>
    (List.range 7).all (fun c => (List.range 7).all (fun d =>
    !(a >= 4 && a * (6-b) <= 14 && b * (6-c) <= 14 && c * (6-d) <= 14 && d <= 1)
    || (a == 4 && b == 3 && c == 2))))) = true := by decide

-- Scaled clique weights 4,2,1 for zero, one, two odd memberships.
def w (o : Nat) : Nat := if o=0 then 4 else if o=1 then 2 else 1
theorem singleton (o : Nat) : w o <= 4 := by
  by_cases h : o=0 <;> by_cases h1 : o=1 <;> simp [w,h,h1]
theorem edgeWeight (a b : Nat) (ha : a>=1) (hb : b>=1) : w a + w b <= 4 := by
  unfold w; simp only [show a ≠ 0 by omega, show b ≠ 0 by omega, ite_false]; split <;> split <;> omega
theorem triangleWeight (a b c : Nat) (ha : a>=1) (hb : b>=2) (hc : c>=2) :
    w a + w b + w c <= 4 := by
  unfold w; simp only [show a ≠ 0 by omega, show b ≠ 0 by omega, show c ≠ 0 by omega,
    show b ≠ 1 by omega, show c ≠ 1 by omega, ite_false]; split <;> omega
theorem fourWeight (a b c d : Nat) (ha : a>=2) (hb : b>=2) (hc : c>=2) (hd : d>=2) :
    w a + w b + w c + w d <= 4 := by
  unfold w; simp only [show a ≠ 0 by omega, show b ≠ 0 by omega, show c ≠ 0 by omega,
    show d ≠ 0 by omega, show a ≠ 1 by omega, show b ≠ 1 by omega, show c ≠ 1 by omega,
    show d ≠ 1 by omega, ite_false]; omega
theorem oddMembershipBound (b o : Nat) (h : b+o<=3) (hd : b=0 → 8<=2*o) : o<=2 := by omega
theorem lengths (m c k : Nat) (hm : m<=15) (hc : c>=4) (hk : k>=5) (h : 2*c+k<=m) :
    c=4 ∨ (c=5 ∧ k=5) := by omega
#print axioms noTwoWeak
#print axioms zeroLeftSizes
#print axioms weakRightSizes
#print axioms singleton
#print axioms edgeWeight
#print axioms triangleWeight
#print axioms fourWeight
#print axioms oddMembershipBound
#print axioms lengths
end MixedCover110
