import Std

/-- Integer-coordinate version of the lifted translation-cycle obstruction. -/
theorem translationCycle (p : Nat) (hp : 0 < p) (a : Int)
    (f : Nat → Int) (hcycle : f p = f 0)
    (hstep : ∀ i, i < p → ∃ z : Int,
      f (i+1) = f i + a + (p : Int)*(p : Int)*z)
    (hunit : ¬ ∃ z : Int, a = (p : Int)*z) : False := by
  have hsum : ∀ n, n ≤ p → ∃ z : Int,
      f n = f 0 + (n : Int)*a + (p : Int)*(p : Int)*z := by
    intro n
    induction n with
    | zero =>
      intro _
      exact ⟨0, by simp⟩
    | succ n ih =>
      intro hn
      obtain ⟨z,hz⟩ := ih (by omega)
      obtain ⟨w,hw⟩ := hstep n (by omega)
      refine ⟨z+w, ?_⟩
      rw [hw,hz,Int.natCast_succ,Int.add_mul,Int.mul_add]
      omega
  obtain ⟨z,hz⟩ := hsum p (Nat.le_refl p)
  rw [hcycle] at hz
  have he : (p : Int)*a + (p : Int)*(p : Int)*z = 0 := by omega
  have he' : (p : Int)*(a + (p : Int)*z) = 0 := by
    rw [Int.mul_add,← Int.mul_assoc]
    exact he
  have hp0 : (p : Int) ≠ 0 := by omega
  have hzero := (Int.mul_eq_zero.mp he').resolve_left hp0
  apply hunit
  refine ⟨-z, ?_⟩
  rw [Int.mul_neg]
  omega

theorem energy52 (d e : Nat) (hd : 14 ≤ d)
    (h : 12*e ≥ 52*51/2 + 11*d) : 124 ≤ e := by omega

theorem support39_energy : 12*51 < 39*38/2 := by decide

#print axioms translationCycle
#print axioms energy52
#print axioms support39_energy
