import Std

namespace LucasNorm133

def normPair (D : Int) (z : Int × Int) : Int :=
  z.1 * z.1 + D * z.2 * z.2

def dotPair (D : Int) (a b : Int × Int) : Int :=
  a.1 * b.1 + D * a.2 * b.2

def state (x y q : Int) : Nat → ((Int × Int) × (Int × Int))
  | 0 => ((2, 0), (x, y))
  | n + 1 =>
      let s := state x y q n
      (s.2, (x * s.2.1 - q * s.1.1,
             x * s.2.2 - q * s.1.2))

theorem state_norm (D x y q : Int)
    (hxy : x * x + D * y * y = 4 * q) :
    ∀ n,
      normPair D (state x y q n).1 = 4 * q ^ n ∧
      normPair D (state x y q n).2 = 4 * q ^ (n + 1) ∧
      dotPair D (state x y q n).1 (state x y q n).2 = 2 * x * q ^ n := by
  intro n
  induction n with
  | zero =>
      simp [state, normPair, dotPair, hxy]
  | succ n ih =>
      rcases ih with ⟨hprev, hcurr, hcross⟩
      let s := state x y q n
      change
        normPair D s.2 = 4 * q ^ (n + 1) ∧
        normPair D (x * s.2.1 - q * s.1.1,
                    x * s.2.2 - q * s.1.2) = 4 * q ^ (n + 2) ∧
        dotPair D s.2 (x * s.2.1 - q * s.1.1,
                       x * s.2.2 - q * s.1.2) = 2 * x * q ^ (n + 1)
      constructor
      · exact hcurr
      constructor
      · have hnorm :
            normPair D (x * s.2.1 - q * s.1.1,
                        x * s.2.2 - q * s.1.2) =
              x * x * normPair D s.2 + q * q * normPair D s.1 -
                2 * x * q * dotPair D s.1 s.2 := by
            simp [normPair, dotPair]
            ring
        rw [hnorm, hcurr, hprev, hcross]
        have hp1 : q ^ (n + 1) = q ^ n * q := by rw [pow_succ]
        have hp2 : q ^ (n + 2) = q ^ (n + 1) * q := by rw [pow_succ]
        rw [hp1, hp2]
        ring
      · have hdot :
            dotPair D s.2 (x * s.2.1 - q * s.1.1,
                           x * s.2.2 - q * s.1.2) =
              x * normPair D s.2 - q * dotPair D s.1 s.2 := by
            simp [normPair, dotPair]
            ring
        rw [hdot, hcurr, hcross]
        have hp1 : q ^ (n + 1) = q ^ n * q := by rw [pow_succ]
        rw [hp1]
        ring

#print axioms state_norm

end LucasNorm133
