import Std

namespace ErodedTie16

-- At a common diagonal level, if the left path has only east steps
-- remaining, the current gap equals the final gap plus the right
-- path's remaining north-step count.
theorem currentGap (x y xe ye east north : Int)
    (hl : xe = x + east + north) (hr : ye = y + east)
    (hg : 1 ≤ ye - xe) (hn : 1 ≤ north) : x + 1 < y := by omega

theorem boundaryGap (x y xe ye east north : Int)
    (hl : xe = x + east + north) (hr : ye = y + east)
    (hg : 2 ≤ ye - xe) (hn : 0 ≤ north) : x + 1 < y := by omega

-- The only dangerous case is shifting the left path before the right.
theorem shiftedGap (x y sl sr : Int) (h : x < y)
    (hsl : sl = 0 ∨ sl = 1) (hsr : sr = 0 ∨ sr = 1)
    (danger : sl = 1 → sr = 0 → x + 1 < y) : x + sl < y + sr := by
  rcases hsl with hsl | hsl <;> rcases hsr with hsr | hsr <;> omega

-- In the original disjoint family, the switch coordinate of a left
-- path lies strictly left of the terminal run of its right neighbor.
theorem switchOrder (p q e : Int) (hp : p ≤ e)
    (disjoint : ¬ (q ≤ p ∧ p ≤ e)) : p < q := by omega

-- The inverse changes a specified east step to north; the remainder
-- of that path is translated one cell left and one cell up.
def translateAfter (j : Nat) (p : Nat → Int) (i : Nat) : Int :=
  p i + if j < i then 1 else 0

theorem inverseTranslate (j : Nat) (p : Nat → Int) (i : Nat) :
    translateAfter j p i - (if j < i then 1 else 0) = p i := by
  simp [translateAfter]

theorem inverseUnique (j : Nat) (p q : Nat → Int)
    (h : translateAfter j p = translateAfter j q) : p = q := by
  funext i
  have hi := congrFun h i
  simpa only [inverseTranslate] using congrArg (fun z : Int => z - (if j < i then 1 else 0)) hi

-- The switch coordinate p on the terminal run y=k-a determines
-- exactly the diagonal level j=p+k-a.
theorem switchLevelUnique (p k a j j' : Int)
    (h : j = p + k - a) (h' : j' = p + k - a) : j = j' := by omega

-- The q distinct switch coordinates belong to [-c,q-1].
theorem switchRange (a v c q p : Int)
    (ha : 1 ≤ a) (haq : a ≤ q) (hv : v ≤ c + 1)
    (hp1 : a - v ≤ p) (hp2 : p ≤ a - 1) : -c ≤ p ∧ p ≤ q - 1 := by omega

end ErodedTie16
#print axioms ErodedTie16.currentGap
#print axioms ErodedTie16.boundaryGap
#print axioms ErodedTie16.shiftedGap
#print axioms ErodedTie16.switchOrder
#print axioms ErodedTie16.inverseTranslate
#print axioms ErodedTie16.inverseUnique
#print axioms ErodedTie16.switchLevelUnique
#print axioms ErodedTie16.switchRange
