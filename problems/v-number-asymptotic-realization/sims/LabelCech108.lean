import Std

/-! Combinatorial and arithmetic parts of the label-Cech bound. The
multigraded ideal exactness and regularity argument are analytic in the note. -/
namespace LabelCech108

theorem cone_membership {a : Type} (p : a → Prop) (j : a) (U : List a)
    (hj : ¬p j) : (∃ i ∈ j :: U, p i) ↔ (∃ i ∈ U, p i) := by
  constructor
  · rintro ⟨i, hi, hp⟩
    simp only [List.mem_cons] at hi
    rcases hi with h | h
    · subst i; exact False.elim (hj hp)
    · exact ⟨i, h, hp⟩
  · rintro ⟨i, hi, hp⟩
    exact ⟨i, by simp [hi], hp⟩

theorem slice_cech_budget (d r u a : Int)
    (h : a ≤ d+2-r-u) : a+u-1 ≤ d+1-r := by omega

theorem sum_cost (costs : List Int) (D : Int)
    (h : ∀ c ∈ costs, c ≤ D) : costs.sum ≤ (costs.length : Int)*D := by
  induction costs with
  | nil => simp
  | cons c cs ih =>
    have hc : c ≤ D := h c (by simp)
    have hs : ∀ a ∈ cs, a ≤ D := by
      intro a ha; exact h a (by simp [ha])
    have hsum := ih hs
    simp only [List.sum_cons, List.length_cons]
    have hlen : ((cs.length+1 : Nat) : Int) = (cs.length : Int)+1 := by omega
    rw [hlen, Int.add_mul, Int.one_mul]
    omega

theorem color_bound (b d r chi w : Int)
    (hr : 1 ≤ r) (hc : 1 ≤ chi) (hw : w ≤ chi*(d+1-r))
    (hb : b ≤ r-1+w) :
    b ≤ d+(chi-1)*(d+1-r) ∧ b ≤ chi*d := by
  have he : chi*(d+1-r) + r-1 = d+(chi-1)*(d+1-r) := by grind
  have hn : 0 ≤ (chi-1)*(r-1) := Int.mul_nonneg (by omega) (by omega)
  have he' : d+(chi-1)*(d+1-r)+(chi-1)*(r-1) = chi*d := by grind
  omega

theorem one_color (b d r w : Int)
    (hw : w ≤ d+1-r) (hb : b ≤ r-1+w) : b ≤ d := by omega

#print axioms cone_membership
#print axioms slice_cech_budget
#print axioms sum_cost
#print axioms color_bound
#print axioms one_color
end LabelCech108
