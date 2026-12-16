import Std

namespace SplitMatroidGraphBound

/-- Monochromatic-edge contribution of one doubled label. -/
def monoContribution (a b : Fin 3) : Nat :=
  (if a.val = 1 then 0 else 1) + (if b.val = 1 then 0 else 1)

/-- Positive source-minus-target part of the cut imbalance. -/
def positivePart (a b : Fin 3) : Nat :=
  if a.val ≤ b.val then 0 else a.val - b.val

/-- Positive target-minus-source part of the cut imbalance. -/
def negativePart (a b : Fin 3) : Nat :=
  if b.val ≤ a.val then 0 else b.val - a.val

/-- A label wholly on one side at both endpoints (source and target). -/
def sameSideBoth (a b : Fin 3) : Nat :=
  if a = b then (if a.val = 1 then 0 else 1) else 0

/-- Per-label monochromatic count identity for multiplicities at most two. -/
theorem mono_eq (a b : Fin 3) :
    monoContribution a b =
      positivePart a b + negativePart a b + 2 * sameSideBoth a b := by
  decide

/-- Total monochromatic-edge count over a finite label set. -/
def monoTotal {n : Nat} (x y : Fin n → Fin 3) : Nat :=
  ∑ i, monoContribution (x i) (y i)

/-- Directed cut defect from the source side into the target side. -/
def cutDefect {n : Nat} (x y : Fin n → Fin 3) : Nat :=
  ∑ i, positivePart (x i) (y i)

/-- Number of labels wholly on one side at both endpoints. -/
def sameSideTotal {n : Nat} (x y : Fin n → Fin 3) : Nat :=
  ∑ i, sameSideBoth (x i) (y i)

theorem balance_local (a b : Fin 3) :
    a.val + negativePart a b = b.val + positivePart a b := by
  decide

/-- If the two endpoint tuples have the same number of occurrences in F,
    then M = 2*delta(F) + 2*q. -/
theorem cut_identity {n : Nat} (x y : Fin n → Fin 3)
    (htot : (∑ i, (x i).val) = (∑ i, (y i).val)) :
    monoTotal x y = 2 * cutDefect x y + 2 * sameSideTotal x y := by
  have hsum :
      (∑ i, (x i).val) + (∑ i, negativePart (x i) (y i)) =
      (∑ i, (y i).val) + (∑ i, positivePart (x i) (y i)) := by
    calc
      (∑ i, (x i).val) + (∑ i, negativePart (x i) (y i)) =
          ∑ i, ((x i).val + negativePart (x i) (y i)) := by
            simp [Finset.sum_add_distrib]
      _ = ∑ i, ((y i).val + positivePart (x i) (y i)) := by
            apply Finset.sum_congr rfl
            intro i hi
            exact balance_local (x i) (y i)
      _ = (∑ i, (y i).val) + (∑ i, positivePart (x i) (y i)) := by
            simp [Finset.sum_add_distrib]
  have hpn :
      (∑ i, negativePart (x i) (y i)) =
      (∑ i, positivePart (x i) (y i)) := by
    rw [htot] at hsum
    exact Nat.add_left_cancel hsum
  calc
    monoTotal x y =
        ∑ i, (positivePart (x i) (y i) + negativePart (x i) (y i) +
          2 * sameSideBoth (x i) (y i)) := by
            apply Finset.sum_congr rfl
            intro i hi
            exact mono_eq (x i) (y i)
    _ = (∑ i, positivePart (x i) (y i)) +
          (∑ i, negativePart (x i) (y i)) +
          2 * (∑ i, sameSideBoth (x i) (y i)) := by
            simp [Finset.sum_add_distrib, Nat.mul_sum, Nat.add_assoc]
    _ = 2 * cutDefect x y + 2 * sameSideTotal x y := by
            simp [cutDefect, sameSideTotal, hpn, Nat.mul_sum, Nat.add_assoc]

/-- The graph bound M <= 2*nu implies nu >= delta(F)+q. -/
theorem nu_lower_bound (nu delta q : Nat)
    (h : 2 * delta + 2 * q ≤ 2 * nu) : delta + q ≤ nu := by
  omega

/-- Every proper cut of defect at least two forces at least two reciprocal pairs. -/
theorem nu_at_least_two (nu delta q : Nat)
    (hcut : 2 ≤ delta)
    (hgraph : 2 * delta + 2 * q ≤ 2 * nu) : 2 ≤ nu := by
  omega

end SplitMatroidGraphBound
