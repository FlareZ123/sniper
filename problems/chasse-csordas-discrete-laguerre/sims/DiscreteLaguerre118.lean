import Std

namespace DiscreteLaguerre118

-- The coefficient of the single branch escaping to infinity identifies
-- every coordinate after analytic continuation through a transitive orbit.
-- The analytic monodromy hypothesis itself is not asserted in Lean.
theorem transitive_coordinates (I : Type) (c d : I -> Int) (j : I)
    (move : I -> I -> I) (hmove : forall i, move i j = i)
    (hcoeff : forall i, c (move i j) = d (move i j)) : c = d := by
  funext i
  simpa [hmove i] using hcoeff i

theorem constant_pattern (I : Type) (c : I -> Int) (j : I)
    (move : I -> I -> I) (hmove : forall i, move i j = i)
    (hcoeff : forall i, c (move i j) = 1) : forall i, c i = 1 := by
  intro i
  simpa [hmove i] using hcoeff i

-- The discrete Laguerre inequality and its finite-nu completion.
def linfty (A B C : Rat) : Rat := (A-B)^2-4*C*(A+B-2*C)
def lnu (nu u v : Rat) : Rat := (nu-1)*(u-v)^2-4*nu*(u+v-2)

theorem linfty_identity (A B C : Rat) :
    linfty A B C = (A+B-2*C)^2+4*(C^2-A*B) := by
  unfold linfty
  grind

theorem lnu_completion (nu u v : Rat) :
    (nu-1)*lnu nu u v = ((nu-1)*(u+v)-2*nu)^2+
      4*(nu-1)^2*(1-u*v)-4 := by
  unfold lnu
  grind

theorem lnu_equalized_negative (nu r : Rat) (hn : 0 < nu) (hr : 1 < r) :
    lnu nu r r < 0 := by
  unfold lnu
  have h : 0 < nu*(r-1) := Rat.mul_pos hn (by grind)
  grind

theorem linfty_equalized_negative (r : Rat) (hr : 1 < r) :
    linfty r r 1 < 0 := by
  unfold linfty
  grind

-- Two same-side roots at e and e+d, with h=1.
theorem two_root_difference (e d : Rat) :
    ((1-e)*(1-e-d))*((-1-e)*(-1-e-d))-(e*(e+d))^2 =
      1-e^2-(e+d)^2 := by grind

-- Norm-degree bound: a factor whose escaping coordinate is 1 loses
-- its possible linear growth.  Summing this bound is just counting.
def growth (c : List Int) : Nat := c.countP (fun x => x != 1)

theorem growth_bound (c : List Int) : growth c <= c.length := by
  unfold growth
  exact List.countP_le_length

theorem growth_decompose (c : List Int) :
    growth c + c.countP (fun x => x == 1) = c.length := by
  induction c with
  | nil => decide
  | cons a c ih =>
    by_cases h : a = 1
    · subst a
      simp [growth] at ih ⊢
      omega
    · simp [growth, h] at ih ⊢
      omega

-- Cumulative pole-zero order = number of roots in a half-open h-window,
-- including repetitions. This verifies the finite combinatorial identity
-- that avoids assuming there are no cancellations at exactly mesh h.
def prefixCount (xs : List Rat) (t : Rat) : Nat := xs.countP (fun x => x <= t)
def window (xs : List Rat) (t h : Rat) : Nat :=
  xs.countP (fun x => t < x && x <= t+h)

theorem prefix_window (xs : List Rat) (t h : Rat) (hh : 0 <= h) :
    prefixCount xs (t+h) = prefixCount xs t + window xs t h := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    by_cases ht : a <= t
    · have hth : a <= t+h := by grind
      have hn : ¬ (t < a) := by grind
      simp [prefixCount, window, ht, hth] at ih ⊢
      rw [List.countP_cons]
      simp [hn]
      omega
    · have hgt : t < a := by grind
      by_cases hth : a <= t+h
      · simp [prefixCount, window, ht, hgt, hth] at ih ⊢
        omega
      · simp [prefixCount, window, ht, hgt, hth] at ih ⊢
        omega

#print axioms transitive_coordinates
#print axioms constant_pattern
#print axioms linfty_identity
#print axioms lnu_completion
#print axioms lnu_equalized_negative
#print axioms linfty_equalized_negative
#print axioms two_root_difference
#print axioms growth_bound
#print axioms growth_decompose
#print axioms prefix_window

end DiscreteLaguerre118
