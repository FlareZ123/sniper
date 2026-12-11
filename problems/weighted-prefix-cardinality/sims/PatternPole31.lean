import Std

namespace PatternPole31

def shiftContext {A : Type} (r : Nat) (s w : List A) : List A :=
  (s ++ w).drop ((s.length + w.length) - r)

theorem longWordReset {A : Type} (r : Nat) (s w : List A)
    (hr : r ≤ w.length) : shiftContext r s w = w.drop (w.length-r) := by
  unfold shiftContext
  have h : s.length + w.length - r = s.length + (w.length - r) := by omega
  rw [h, List.drop_append]
  simp

theorem longWordContextIndependent {A : Type} (r : Nat) (s t w : List A)
    (hr : r ≤ w.length) : shiftContext r s w = shiftContext r t w := by
  rw [longWordReset r s w hr, longWordReset r t w hr]

theorem sumConstantOn {S : Type} {z z0 : S} (terms : List (S → Int))
    (h : ∀ f ∈ terms, f z = f z0) :
    (terms.map (fun f => f z)).sum = (terms.map (fun f => f z0)).sum := by
  induction terms with
  | nil => simp
  | cons f fs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h f (by simp)]
    exact congrArg (fun n => f z0 + n) (ih (by intro g hg; exact h g (by simp [hg])))

theorem terminalCorrectionConstant {S : Type} (y : S → Int) (z z0 : S)
    (terms : List (S → Int))
    (eqn : y z - y z0 = (terms.map (fun f => f z)).sum - (terms.map (fun f => f z0)).sum)
    (h : ∀ f ∈ terms, f z = f z0) : y z = y z0 := by
  rw [sumConstantOn terms h] at eqn
  omega

theorem constantDifferenceAffine (f : Nat → Int) (d : Int)
    (h : ∀ n, f (n+1) = f n + d) : ∀ n, f n = f 0 + (n : Int) * d := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [h, ih, Int.natCast_add, Int.natCast_one, Int.add_mul, Int.one_mul]
    omega

#print axioms longWordReset
#print axioms longWordContextIndependent
#print axioms sumConstantOn
#print axioms terminalCorrectionConstant
#print axioms constantDifferenceAffine

end PatternPole31
