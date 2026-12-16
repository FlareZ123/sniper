import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ConstantRow41
variable {R : Type} [CommRing R]
-- A grouped double-row baseline admits both equal-label extra factors.
theorem groupCapacity (m n : Nat) (h : m+n+2 < 5) : m+n <= 2 := by omega
-- Cap support has at most six labels; these budgets force five groups.
theorem bigMaxAtLeastThree (m mu : Nat) (hm : 6 <= m)
    (h : 2*m+1 <= 6*mu) : 3 <= mu := by omega
theorem fourCopiesBudget (m : Nat) (hm : 6 <= m) :
    9 <= 2*m+1-4 ∧ 4+3+(m-4) <= 2*m+1 := by omega
theorem threeCopiesBudget (m : Nat) (hm : 6 <= m) :
    10 <= 2*m+1-3 ∧ 7 <= 2*m+1-3-3 ∧
    3+3+3+(m-4) <= 2*m+1 := by omega
theorem equalityTriangle (a b : Nat) (ha : a <= 4) (hb : b <= 4)
    (h : a+b=7) : (a=3 ∧ b=4) ∨ (a=4 ∧ b=3) := by omega
theorem adaptiveRoom (k : Nat) (hk : k <= 4) : 7 <= 11-k := by omega
-- A literal 2+1 pattern has a unique completion to two distinct equal pairs.
def doubleRow (a b c d : Nat) : Bool :=
  (a==b && c==d && a != c) || (a==c && b==d && a != b) || (a==d && b==c && a != b)
theorem uniqueCompletion (a b c d e : Nat) (h : doubleRow a b c d = true)
    (j : doubleRow a b c e = true) : d=e := by
  simp [doubleRow, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h j
  grind
theorem socleProduct (B W L Q : R) : (B*W)*L*Q = (B*(L*Q))*W := by grind
def digitSum (n : Nat) : Nat := n%5+n/5%5+n/25%5+n/125%5
def admissible (n k : Nat) : Bool := (List.range 4).all (fun i => n/5^i%5 <= k)
def groupProfiles : Nat := ((List.range 625).filter (fun a => admissible a 2)).foldl
  (fun n a => n+((List.range 625).filter (fun c => admissible c 3 && digitSum a+digitSum c == 13)).length) 0
theorem countProfiles : groupProfiles = 1696 := by decide
#print axioms groupCapacity
#print axioms bigMaxAtLeastThree
#print axioms fourCopiesBudget
#print axioms threeCopiesBudget
#print axioms equalityTriangle
#print axioms adaptiveRoom
#print axioms uniqueCompletion
#print axioms socleProduct
#print axioms countProfiles
end ConstantRow41
