import Std.Tactic.Omega

abbrev Exp3 := Fin 3 → Nat

def expAdd (a b : Exp3) : Exp3 := fun i => a i + b i

def expUnit (i : Fin 3) : Exp3 := fun j => if j = i then 1 else 0

def expDivides (a b : Exp3) : Prop := ∀ j, a j ≤ b j

/-- If a product of generators divides x_i*x^a but not x^a, then
    removing any one factor that has positive i-coordinate leaves a product
    dividing x^a. This is the key fact behind nu(a)=k-1 for socle monomials. -/
theorem removePositiveFactor
    (g rest a : Exp3) (i : Fin 3)
    (hgi : 0 < g i)
    (hdiv : expDivides (expAdd g rest) (expAdd a (expUnit i)))
    (hnot : ¬ expDivides (expAdd g rest) a) :
    expDivides rest a := by
  intro j
  by_cases hji : j = i
  · subst j
    have htotal : g i + rest i ≤ a i + 1 := by
      simpa [expAdd, expUnit] using hdiv i
    have hgt : a i < g i + rest i := by
      by_contra hn
      have hle : g i + rest i ≤ a i := Nat.le_of_not_gt hn
      apply hnot
      intro j
      by_cases hj : j = i
      · subst j
        exact hle
      · have hjdiv := hdiv j
        simpa [expAdd, expUnit, hj] using hjdiv
    omega
  · have hjdiv := hdiv j
    simpa [expAdd, expUnit, hji] using hjdiv
