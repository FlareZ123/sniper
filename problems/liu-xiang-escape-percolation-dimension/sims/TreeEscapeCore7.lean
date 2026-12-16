import Std

namespace TreeEscapeCore7

variable {V : Type} (d : V -> V -> Nat) (gamma : Nat -> V)

/-- Distance travelled along a discrete path with step length at most `S`.
The only metric input is the triangle inequality and zero self-distance. -/
theorem chain_bound
    {S : Nat}
    (refl : forall x, d x x = 0)
    (triangle : forall x y z, d x z <= d x y + d y z)
    (step : forall k, d (gamma k) (gamma (k + 1)) <= S)
    (i n : Nat) (hin : i <= n) :
    d (gamma i) (gamma n) <= (n - i) * S := by
  induction n generalizing i with
  | zero =>
      have hi : i = 0 := by omega
      subst i
      simp [refl]
  | succ n ih =>
      by_cases h : i <= n
      · have hp := ih i h
        have ht := triangle (gamma i) (gamma n) (gamma (n + 1))
        have hs := step n
        calc
          d (gamma i) (gamma (n + 1)) <= d (gamma i) (gamma n) + d (gamma n) (gamma (n + 1)) := ht
          _ <= (n - i) * S + S := Nat.add_le_add hp hs
          _ = (n + 1 - i) * S := by
            rw [show n + 1 - i = (n - i) + 1 by omega, Nat.add_mul]
            simp [Nat.add_comm]
      · have hi : i = n + 1 := by omega
        subst i
        simp [refl]

/-- A path that leaves and returns to a branch point within one step at each end
cannot make a long excursion while remaining a quasi-geodesic. -/
theorem excursion_bound
    {S L A i n j : Nat}
    (refl : forall x, d x x = 0)
    (triangle : forall x y z, d x z <= d x y + d y z)
    (symm : forall x y, d x y = d y x)
    (step : forall k, d (gamma k) (gamma (k + 1)) <= S)
    (hi : i < n) (hn : n < j)
    (left : d (gamma i) p <= S)
    (right : d (gamma j) p <= S)
    (lower : j - i <= L * (d (gamma i) (gamma j) + A)) :
    d (gamma n) p <= S + S * L * (2 * S + A) := by
  have dij1 := triangle (gamma i) p (gamma j)
  have dij : d (gamma i) (gamma j) <= 2 * S := by
    calc
      d (gamma i) (gamma j) <= d (gamma i) p + d p (gamma j) := dij1
      _ = d (gamma i) p + d (gamma j) p := by rw [symm (gamma j) p]
      _ <= S + S := Nat.add_le_add left right
      _ = 2 * S := by omega
  have hji : j - i <= L * (2 * S + A) := by
    calc
      j - i <= L * (d (gamma i) (gamma j) + A) := lower
      _ <= L * (2 * S + A) := Nat.mul_le_mul_left L (Nat.add_le_add_right dij A)
  have hin : i <= n := by omega
  have hni : n - i <= j - i := by omega
  have chain := chain_bound d gamma refl triangle step i n hin
  have hchain : d (gamma i) (gamma n) <= (L * (2 * S + A)) * S := by
    calc
      d (gamma i) (gamma n) <= (n - i) * S := chain
      _ <= (j - i) * S := Nat.mul_le_mul_right S hni
      _ <= (L * (2 * S + A)) * S := Nat.mul_le_mul_right S hji
  have hrev : d (gamma n) (gamma i) <= (L * (2 * S + A)) * S := by
    simpa [symm] using hchain
  have final := triangle (gamma n) (gamma i) p
  calc
    d (gamma n) p <= d (gamma n) (gamma i) + d (gamma i) p := final
    _ <= (L * (2 * S + A)) * S + S := Nat.add_le_add hrev left
    _ = S + S * L * (2 * S + A) := by
      rw [Nat.add_comm ((L * (2 * S + A)) * S) S]
      congr 1
      ac_rfl

end TreeEscapeCore7

#print axioms TreeEscapeCore7.chain_bound
#print axioms TreeEscapeCore7.excursion_bound
