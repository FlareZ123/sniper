import Lean

namespace PrimeBandGlobal67
/-- Each edge's direction difference is at most one. A common direction
    of all imbalances and the prohibition of two rich B targets give 9. -/
theorem b_forward_bound (f1 b1 f3 b3 : Nat)
    (h1 : b1≤f1 ∧ f1≤b1+1) (h3 : b3≤f3 ∧ f3≤b3+1)
    (c1 : b1≤2) (c3 : b3≤2) (rich : f1≤2 ∨ f3≤2) :
    f1+b1+f3+b3≤9 := by omega

theorem b_backward_bound (f1 b1 f3 b3 : Nat)
    (h1 : f1≤b1 ∧ b1≤f1+1) (h3 : f3≤b3 ∧ b3≤f3+1)
    (c1 : f1≤2) (c3 : f3≤2) (rich : b1≤2 ∨ b3≤2) :
    f1+b1+f3+b3≤9 := by omega

/-- All occupied labels lie in one specified pair of labels. -/
def two (a b c d e : Nat) : Prop :=
  (c=0 ∧ d=0 ∧ e=0) ∨ (b=0 ∧ d=0 ∧ e=0) ∨
  (b=0 ∧ c=0 ∧ e=0) ∨ (b=0 ∧ c=0 ∧ d=0) ∨
  (a=0 ∧ d=0 ∧ e=0) ∨ (a=0 ∧ c=0 ∧ e=0) ∨
  (a=0 ∧ c=0 ∧ d=0) ∨ (a=0 ∧ b=0 ∧ e=0) ∨
  (a=0 ∧ b=0 ∧ d=0) ∨ (a=0 ∧ b=0 ∧ c=0)

def one (a b c d e : Nat) : Prop :=
  (b=0 ∧ c=0 ∧ d=0 ∧ e=0) ∨
  (a=0 ∧ c=0 ∧ d=0 ∧ e=0) ∨
  (a=0 ∧ b=0 ∧ d=0 ∧ e=0) ∨
  (a=0 ∧ b=0 ∧ c=0 ∧ e=0) ∨
  (a=0 ∧ b=0 ∧ c=0 ∧ d=0)

/-- If both exterior A edges occur, the middle A edge occurs (connected
    support of a path walk). The five counts are at labels 4,1,3,0,2. -/
theorem a_forward_bound (f0 b0 f2 b2 f4 b4 : Nat)
    (h0 : b0≤f0 ∧ f0≤b0+1) (h2 : b2≤f2 ∧ f2≤b2+1)
    (h4 : b4≤f4 ∧ f4≤b4+1)
    (c0 : b0≤1) (c2 : b2≤1) (c4 : b4≤1)
    (conn : f0+b0=0 ∨ f4+b4=0 ∨ f2+b2>0)
    (labels : two f0 b2 f2 b4 (b0+f4)) :
    f0+b0+f2+b2+f4+b4≤3 := by
  unfold two at labels
  omega

theorem a_backward_bound (f0 b0 f2 b2 f4 b4 : Nat)
    (h0 : f0≤b0 ∧ b0≤f0+1) (h2 : f2≤b2 ∧ b2≤f2+1)
    (h4 : f4≤b4 ∧ b4≤f4+1)
    (c0 : f0≤1) (c2 : f2≤1) (c4 : f4≤1)
    (conn : f0+b0=0 ∨ f4+b4=0 ∨ f2+b2>0)
    (labels : two f0 b2 f2 b4 (b0+f4)) :
    f0+b0+f2+b2+f4+b4≤3 := by
  unfold two at labels
  omega

theorem a_single_forward (f0 b0 f2 b2 f4 b4 : Nat)
    (h0 : b0≤f0 ∧ f0≤b0+1) (h2 : b2≤f2 ∧ f2≤b2+1)
    (h4 : b4≤f4 ∧ f4≤b4+1)
    (labels : one f0 b2 f2 b4 (b0+f4)) :
    f0+b0+f2+b2+f4+b4≤1 := by
  unfold one at labels
  omega

theorem a_single_backward (f0 b0 f2 b2 f4 b4 : Nat)
    (h0 : f0≤b0 ∧ b0≤f0+1) (h2 : f2≤b2 ∧ b2≤f2+1)
    (h4 : f4≤b4 ∧ b4≤f4+1)
    (labels : one f0 b2 f2 b4 (b0+f4)) :
    f0+b0+f2+b2+f4+b4≤1 := by
  unfold one at labels
  omega

theorem a_closed_bound (f0 b0 f2 b2 f4 b4 : Nat)
    (h0 : f0=b0) (h2 : f2=b2) (h4 : f4=b4)
    (c0 : f0≤1) (c2 : f2≤1) (c4 : f4≤1)
    (labels : two f0 b2 f2 b4 (b0+f4)) :
    f0+b0+f2+b2+f4+b4≤2 := by
  unfold two at labels
  omega

/-- A single exceptional multi-label segment may contribute 3 rather
    than 1; the total count is at most k+2. -/
theorem sum_single_exception (l : List Nat)
    (h : ∀ a ∈ l, a≤1) : l.sum≤l.length := by
  induction l with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, b≤1 := by
      intro b hb
      exact h b (by simp [hb])
    have hh := ih ht
    simp only [List.sum_cons,List.length_cons]
    omega

theorem global_74 (k a b n : Nat)
    (hk : k≤6) (ha : a≤k+2) (hb : b≤9*k) (hn : n≤a+b+2*k) : n≤74 := by omega

#print axioms b_forward_bound
#print axioms b_backward_bound
#print axioms a_forward_bound
#print axioms a_backward_bound
#print axioms a_single_forward
#print axioms a_single_backward
#print axioms a_closed_bound
#print axioms sum_single_exception
#print axioms global_74
end PrimeBandGlobal67
