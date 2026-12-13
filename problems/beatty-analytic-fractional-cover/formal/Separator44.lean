import Std
namespace Separator44

structure Term where
  r : Int
  l : Int
  x : Int
  h : Int

def Term.actual (a : Term) : Int := a.r * a.x
def Term.support (a : Term) : Int := max (a.r * a.l) (a.r * a.h)
def Term.valid (a : Term) : Prop := a.l ≤ a.x ∧ a.x ≤ a.h

theorem term_bound (a : Term) (h : a.valid) : a.actual ≤ a.support := by
  unfold Term.valid at h
  unfold Term.actual Term.support
  by_cases hr : 0 ≤ a.r
  · have hb := Int.mul_le_mul_of_nonneg_left h.2 hr
    omega
  · have hn : a.r ≤ 0 := by omega
    have hb := Int.mul_le_mul_of_nonpos_left hn h.1
    omega

theorem sum_bound (xs : List Term) (h : ∀ a ∈ xs, a.valid) :
    (xs.map Term.actual).sum ≤ (xs.map Term.support).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := term_bound a (h a (by simp))
    have hs := ih (fun b hb => h b (by simp [hb]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem separation_sound (xs : List Term) (lhs : Int)
    (h : ∀ a ∈ xs, a.valid) (eq : lhs = (xs.map Term.actual).sum)
    (gap : (xs.map Term.support).sum < lhs) : False := by
  have hb := sum_bound xs h
  omega

theorem threshold_arithmetic : (4620 : Nat) * 21 * 5144 = 20576 * 24255 := by decide
#print axioms term_bound
#print axioms sum_bound
#print axioms separation_sound
#print axioms threshold_arithmetic
end Separator44
