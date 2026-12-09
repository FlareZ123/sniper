import Std
namespace NCISunflowerAgent3

theorem same_sign_pair (x y z : Int) :
    ((0 ≤ x ∧ 0 ≤ y) ∨ (x ≤ 0 ∧ y ≤ 0)) ∨
    ((0 ≤ x ∧ 0 ≤ z) ∨ (x ≤ 0 ∧ z ≤ 0)) ∨
    ((0 ≤ y ∧ 0 ≤ z) ∨ (y ≤ 0 ∧ z ≤ 0)) := by omega

theorem middle_admissible (x y A B a b : Int)
    (ha : 0 ≤ a ∧ a ≤ A) (hb : 0 ≤ b ∧ b ≤ B)
    (h : x + y = (A-a)-(B-b))
    (same : (0 ≤ x ∧ 0 ≤ y) ∨ (x ≤ 0 ∧ y ≤ 0)) :
    b-B ≤ x ∧ x ≤ A-a ∧ b-B ≤ y ∧ y ≤ A-a := by omega

theorem first_last (A B a b : Int)
    (ha : 0 ≤ a ∧ a ≤ A) (hb : 0 ≤ b ∧ b ≤ B) :
    b-B ≤ 0 ∧ 0 ≤ A-a ∧
    b-B ≤ (A-B)-(a-b) ∧ (A-B)-(a-b) ≤ A-a := by omega

theorem reverse_order (A B a b s : Int) :
    (b-B ≤ s ∧ s ≤ A-a) ↔
    (b-B ≤ (A-B)-(a-b)-s ∧ (A-B)-(a-b)-s ≤ A-a) := by omega

theorem empty_trace_budget (chi A B : Int)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (h : chi-1=A-B)
    (s : Int) (hs : min 0 (chi-1) ≤ s ∧ s ≤ max 0 (chi-1)) :
    -B ≤ s ∧ s ≤ A := by omega

theorem guard_add (A B a b c d s t : Int)
    (hs : -b ≤ s ∧ s ≤ a) (ht : -d ≤ t ∧ t ≤ c)
    (hA : a+c ≤ A) (hB : b+d ≤ B) : -B ≤ s+t ∧ s+t ≤ A := by omega

#print axioms same_sign_pair
#print axioms middle_admissible
#print axioms first_last
#print axioms reverse_order
#print axioms empty_trace_budget
#print axioms guard_add
end NCISunflowerAgent3
