import Std

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def restorationCost (e f : Nat) : Nat :=
  (6 - e) * f + choose2 f

def nonstarRestorations (xs : List (Nat × Nat)) : Nat :=
  (xs.map Prod.snd).sum

def nonstarCost (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => restorationCost p.1 p.2)).sum

theorem restorationCost_nonstar (e f : Nat) (he : e <= 2) :
    4 * f <= restorationCost e f := by
  have hc : 4 <= 6 - e := by omega
  have hm : 4 * f <= (6 - e) * f := Nat.mul_le_mul_right f hc
  have hadd : (6 - e) * f <= (6 - e) * f + choose2 f := by omega
  exact le_trans hm (by simpa [restorationCost] using hadd)

theorem nonstarCost_lower (xs : List (Nat × Nat))
    (hprofile : forall p, p ∈ xs -> p.1 <= 2) :
    4 * nonstarRestorations xs <= nonstarCost xs := by
  induction xs generalizing hprofile with
  | nil =>
      simp [nonstarRestorations, nonstarCost]
  | cons p xs ih =>
      have hp : p.1 <= 2 := hprofile p (by simp)
      have htail : forall q, q ∈ xs -> q.1 <= 2 := by
        intro q hq
        exact hprofile q (by simp [hq])
      have hpc := restorationCost_nonstar p.1 p.2 hp
      have hrest := ih htail
      change 4 * (p.2 + nonstarRestorations xs) <=
        restorationCost p.1 p.2 + nonstarCost xs
      calc
        4 * (p.2 + nonstarRestorations xs)
            = 4 * p.2 + 4 * nonstarRestorations xs := by omega
        _ <= restorationCost p.1 p.2 + nonstarCost xs :=
            Nat.add_le_add hpc hrest

theorem c5_star_reduction (f0 P X : Nat) (xs : List (Nat × Nat))
    (hprofile : forall p, p ∈ xs -> p.1 <= 2)
    (hstar : P + X >= restorationCost 4 f0 + nonstarCost xs + f0 + 1) :
    P + X >= 2 * f0 + choose2 f0 + 4 * nonstarRestorations xs + f0 + 1 := by
  have hsum := nonstarCost_lower xs hprofile
  have hbase :
      2 * f0 + choose2 f0 + 4 * nonstarRestorations xs + f0 + 1
        <= restorationCost 4 f0 + nonstarCost xs + f0 + 1 := by
    simp [restorationCost]
    omega
  exact le_trans hbase hstar

theorem c5_two_restorations_lower_bound (f0 g : Nat)
    (hfg : f0 + g = 2) :
    2 * f0 + choose2 f0 + 4 * g + f0 + 1 >= 8 := by
  have hf0 : f0 <= 2 := by omega
  by_cases h0 : f0 = 0
  · subst f0
    simp [choose2] at hfg ⊢
    omega
  · by_cases h1 : f0 = 1
    · subst f0
      simp [choose2] at hfg ⊢
      omega
    · have h2 : f0 = 2 := by omega
      subst f0
      simp [choose2] at hfg ⊢

theorem c5_restorations_at_most_one
    (F f0 P X D : Nat) (xs : List (Nat × Nat))
    (hprofile : forall p, p ∈ xs -> p.1 <= 2)
    (hF : f0 + nonstarRestorations xs = F)
    (hFle2 : F <= 2)
    (hbudget : P + 5 + X + D = 12)
    (hstar : P + X >= restorationCost 4 f0 + nonstarCost xs + f0 + 1) :
    F <= 1 := by
  have hred := c5_star_reduction f0 P X xs hprofile hstar
  by_cases hle : F <= 1
  · exact hle
  · have htwo : F = 2 := by omega
    have hfg : f0 + nonstarRestorations xs = 2 := by omega
    have hlower := c5_two_restorations_lower_bound f0 (nonstarRestorations xs) hfg
    omega

example : restorationCost 4 1 + 1 + 1 = 4 := by decide
example : restorationCost 2 1 + 1 = 5 := by decide
example : restorationCost 1 1 + 1 = 6 := by decide

#print axioms c5_star_reduction
#print axioms c5_restorations_at_most_one
