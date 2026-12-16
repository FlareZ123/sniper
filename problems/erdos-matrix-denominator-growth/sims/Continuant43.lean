import Std

/-!
Agent 43: universal shared-anchor bounds, positivity of outside coordinates,
and the all-length tridiagonal-to-continuant identity.

The scalar assumptions below are explicit consequences to be checked in the
graph construction.  The last two theorems instead take every tridiagonal
equation and both boundary values as inputs and prove the terminal identity
by induction for arbitrary path length.  No finite sampling is used.
-/

namespace Continuant43

theorem radiusLower (S : Rat) (hS : S ≤ (5 : Rat) / 6) :
    max (((2 : Rat) / 3 - S).abs) ((1 - S).abs) = 1 - S := by
  have h1 : 0 ≤ 1 - S := by grind
  by_cases h0 : 0 ≤ (2 : Rat) / 3 - S
  · rw [Rat.abs_of_nonneg h0, Rat.abs_of_nonneg h1, Rat.max_def]
    split <;> grind
  · have h0' : (2 : Rat) / 3 - S ≤ 0 := by grind
    rw [Rat.abs_of_nonpos h0', Rat.abs_of_nonneg h1, Rat.max_def]
    split <;> grind

theorem radiusUpper (S : Rat) (hS : (5 : Rat) / 6 ≤ S) :
    max (((2 : Rat) / 3 - S).abs) ((1 - S).abs) = S - (2 : Rat) / 3 := by
  have h0 : (2 : Rat) / 3 - S ≤ 0 := by grind
  by_cases h1 : 0 ≤ 1 - S
  · rw [Rat.abs_of_nonpos h0, Rat.abs_of_nonneg h1, Rat.max_def]
    split <;> grind
  · have h1' : 1 - S ≤ 0 := by grind
    rw [Rat.abs_of_nonpos h0, Rat.abs_of_nonpos h1', Rat.max_def]
    split <;> grind

/-- A genuine global bound: the hypotheses do not assume any sign of S. -/
theorem sharedAnchorScaled (K r S V C : Rat)
    (hr : 0 < r) (hKr : r < K)
    (hC : C = max (((2 : Rat) / 3 - S).abs) ((1 - S).abs))
    (hVlo : -r * C ≤ K * V) (hVhi : K * V ≤ r * C)
    (hrow : (2 * K + r) * S + K * V = K) :
    0 < S ∧ 2 * S ≤ 1 ∧ K - r ≤ 2 * K * S := by
  have hK : 0 < K := by grind
  have hS : S ≤ (5 : Rat) / 6 := by
    by_cases hs : S ≤ (5 : Rat) / 6
    · exact hs
    · have hSgt : (5 : Rat) / 6 < S := by grind
      have hC' : C = S - (2 : Rat) / 3 := by
        rw [hC]
        exact radiusUpper S (Rat.le_of_lt hSgt)
      have hsum : 2 * K * S + 2 * r / 3 ≤ K := by
        calc
          2 * K * S + 2 * r / 3 = (2 * K + r) * S + (-r * C) := by
            rw [hC']
            grind
          _ ≤ (2 * K + r) * S + K * V := Rat.add_le_add_left.mpr hVlo
          _ = K := hrow
      have hnonnegative : (0 : Rat) ≤ 2 * r / 3 := by grind
      have hbase : 2 * K * S ≤ 2 * K * S + 2 * r / 3 := by
        have h := (Rat.add_le_add_left (c := 2 * K * S)).mpr hnonnegative
        rw [Rat.add_zero] at h
        exact h
      have hbound : 2 * K * S ≤ K := Rat.le_trans hbase hsum
      have hscaled : K * (2 * S) ≤ K * 1 := by
        calc
          K * (2 * S) = 2 * K * S := by grind
          _ ≤ K := hbound
          _ = K * 1 := by grind
      have hhalf : 2 * S ≤ 1 := Rat.le_of_mul_le_mul_left hscaled hK
      grind
  have hC' : C = 1 - S := by
    rw [hC]
    exact radiusLower S hS
  have hlowAdd : K ≤ 2 * K * S + r := by
    calc
      K = (2 * K + r) * S + K * V := hrow.symm
      _ ≤ (2 * K + r) * S + r * C := Rat.add_le_add_left.mpr hVhi
      _ = 2 * K * S + r := by
        rw [hC']
        grind
  have hlow : K - r ≤ 2 * K * S := Rat.le_add_iff_sub_le.mp hlowAdd
  have huppSub : 2 * (K + r) * S - r ≤ K := by
    calc
      2 * (K + r) * S - r = (2 * K + r) * S + (-r * C) := by
        rw [hC']
        grind
      _ ≤ (2 * K + r) * S + K * V := Rat.add_le_add_left.mpr hVlo
      _ = K := hrow
  have hupp : 2 * (K + r) * S ≤ K + r := Rat.sub_right_le_iff_le_add.mp huppSub
  have huppmul : (K + r) * (2 * S) ≤ (K + r) * 1 := by
    calc
      (K + r) * (2 * S) = 2 * (K + r) * S := by grind
      _ ≤ K + r := hupp
      _ = (K + r) * 1 := by grind
  have hfactor : 0 < K + r := by grind
  have hhalf : 2 * S ≤ 1 :=
    Rat.le_of_mul_le_mul_left huppmul hfactor
  have hKSnonnegative : 0 ≤ 2 * K * S :=
    Rat.le_trans (show 0 ≤ K - r by grind) hlow
  have hKSne : (0 : Rat) ≠ 2 * K * S := by
    intro hz
    have hbad : K - r ≤ 0 := by
      calc
        K - r ≤ 2 * K * S := hlow
        _ = 0 := hz.symm
    grind
  have hKS : 0 < 2 * K * S := Rat.lt_of_le_of_ne hKSnonnegative hKSne
  have hpos : 0 < S := (Rat.mul_pos_iff_of_pos_left (show 0 < 2 * K by grind)).mp hKS
  exact ⟨hpos, hhalf, hlow⟩

theorem sharedAnchorBounds (K r S V C : Rat)
    (hr : 0 < r) (hKr : r < K)
    (hC : C = max (((2 : Rat) / 3 - S).abs) ((1 - S).abs))
    (hVlo : -r * C ≤ K * V) (hVhi : K * V ≤ r * C)
    (hrow : (2 * K + r) * S + K * V = K) :
    (K - r) / (2 * K) ≤ S ∧ S ≤ (1 : Rat) / 2 := by
  have hs := sharedAnchorScaled K r S V C hr hKr hC hVlo hVhi hrow
  have hden : 0 < 2 * K := by grind
  have hcancel : ((K - r) / (2 * K)) * (2 * K) = K - r :=
    Rat.div_mul_cancel (Rat.ne_of_gt hden)
  have hmul : ((K - r) / (2 * K)) * (2 * K) ≤ S * (2 * K) := by
    calc
      ((K - r) / (2 * K)) * (2 * K) = K - r := hcancel
      _ ≤ 2 * K * S := hs.2.2
      _ = S * (2 * K) := by grind
  have hlo : (K - r) / (2 * K) ≤ S :=
    Rat.le_of_mul_le_mul_right hmul hden
  exact ⟨hlo, by grind⟩

theorem leAbs (x : Rat) : x ≤ x.abs := by
  rw [Rat.abs]
  split <;> grind

theorem neighborUpperScaled (K e S N : Rat) (hK : 0 < K)
    (hN : N.abs ≤ e * (1 - S) / K) :
    K * N ≤ e * (1 - S) := by
  have hupper : N ≤ e * (1 - S) / K :=
    Rat.le_trans (leAbs N) hN
  have hmul := Rat.mul_le_mul_of_nonneg_right hupper (Rat.le_of_lt hK)
  have hcancel : (e * (1 - S) / K) * K = e * (1 - S) :=
    Rat.div_mul_cancel (Rat.ne_of_gt hK)
  grind

/-- An unmarked outside row has right-hand side 1. -/
theorem outsideOrdinaryPositive (K e S N y : Rat)
    (hK : 0 < K) (he : 0 ≤ e) (heK : e < K)
    (hS : S ≤ (1 : Rat) / 2)
    (hN : N.abs ≤ e * (1 - S) / K)
    (hrow : (K + e) * y = 1 - S - N) : 0 < y := by
  have hscaled := neighborUpperScaled K e S N hK hN
  have hproduct : 0 < (K - e) * (1 - S) :=
    Rat.mul_pos (by grind) (by grind)
  have hrowmul := congrArg (fun z : Rat => K * z) hrow
  have hpositive : 0 < (K * (K + e)) * y := by grind
  have hfactor : 0 < K * (K + e) := Rat.mul_pos hK (by grind)
  exact (Rat.mul_pos_iff_of_pos_left hfactor).mp hpositive

/-- A marked outside row has right-hand side 2/3; its degree excess satisfies 3e<K. -/
theorem outsideMarkedPositive (K e S N y : Rat)
    (hK : 0 < K) (he : 0 ≤ e) (heK : 3 * e < K)
    (hS : S ≤ (1 : Rat) / 2)
    (hN : N.abs ≤ e * (1 - S) / K)
    (hrow : (K + e) * y = (2 : Rat) / 3 - S - N) : 0 < y := by
  have hscaled := neighborUpperScaled K e S N hK hN
  have hKe : 0 ≤ K - e := by grind
  have hsmul := Rat.mul_le_mul_of_nonneg_left hS hKe
  have hrowmul := congrArg (fun z : Rat => K * z) hrow
  have hpositive : 0 < (K * (K + e)) * y := by grind
  have hfactor : 0 < K * (K + e) := Rat.mul_pos hK (by grind)
  exact (Rat.mul_pos_iff_of_pos_left hfactor).mp hpositive

/-- The load-shifting gadget works under the substantially weaker main bound 1/7. -/
theorem gadgetPositiveSeven (u v : Rat)
    (hu : 0 < u) (hv : 0 < v)
    (hu' : u ≤ (1 : Rat) / 7) (hv' : v ≤ (1 : Rat) / 7) :
    let e := (u + v) / 3 + 1 / 9
    let f := (2 : Rat) / 9 - (u + v) / 3
    0 < e ∧ 0 < f ∧ 0 < e - u ∧ 0 < e - v ∧
      3 * e + 3 * f = 1 ∧ 3 * e = u + v + 1 / 3 := by
  dsimp
  grind

/-- K_0=1, K_1=w_1, and K_(i+2)=w_(i+2)K_(i+1)-K_i. -/
def continuant (w : Nat → Rat) : Nat → Rat
  | 0 => 1
  | 1 => w 1
  | n + 2 => w (n + 2) * continuant w (n + 1) - continuant w n

theorem continuantStep (w : Nat → Rat) (n : Nat) :
    continuant w (n + 2) =
      w (n + 2) * continuant w (n + 1) - continuant w n := rfl

/-- All-length telescoping, with every interior tridiagonal equation as input. -/
theorem tridiagonalTelescoping (w x : Nat → Rat) (m : Nat)
    (hfirst : w 1 * x 1 + x 2 = (1 : Rat) / 3)
    (hstep : ∀ i : Nat, 1 ≤ i → i < m →
      x i + w (i + 1) * x (i + 1) + x (i + 2) = 0) :
    ∀ n : Nat, n < m →
      continuant w (n + 1) * x (n + 1) + continuant w n * x (n + 2) =
        (-1 : Rat) ^ n / 3 := by
  intro n
  induction n with
  | zero =>
      intro hn
      simpa [continuant] using hfirst
  | succ n ih =>
      intro hn
      have hprev := ih (by omega)
      have hnext := hstep (n + 1) (by omega) (by omega)
      have hmul := congrArg (fun z : Rat => continuant w (n + 1) * z) hnext
      change continuant w (n + 2) * x (n + 2) +
        continuant w (n + 1) * x (n + 3) = (-1 : Rat) ^ (n + 1) / 3
      rw [continuantStep, Rat.pow_succ]
      grind

/-- The forced endpoint is an actual coordinate difference, not a determinant factor. -/
theorem tridiagonalTerminal (w x : Nat → Rat) (m : Nat) (hm : 0 < m)
    (hzero : x 0 = 0) (hend : x (m + 1) = 0)
    (heq : ∀ i : Nat, 1 ≤ i → i ≤ m →
      x (i - 1) + w i * x i + x (i + 1) =
        if i = 1 then (1 : Rat) / 3 else 0) :
    continuant w m * x m = (-1 : Rat) ^ (m - 1) / 3 := by
  have hfirst : w 1 * x 1 + x 2 = (1 : Rat) / 3 := by
    have h := heq 1 (by omega) (by omega)
    change x 0 + w 1 * x 1 + x 2 = (1 : Rat) / 3 at h
    rw [hzero] at h
    grind
  have hstep : ∀ i : Nat, 1 ≤ i → i < m →
      x i + w (i + 1) * x (i + 1) + x (i + 2) = 0 := by
    intro i hi him
    have h := heq (i + 1) (by omega) (by omega)
    have hone : i + 1 ≠ 1 := by omega
    have hidx : i + 1 - 1 = i := by omega
    rw [ite_eq_right hone, hidx] at h
    exact h
  have h := tridiagonalTelescoping w x m hfirst hstep (m - 1) (by omega)
  have hi : m - 1 + 1 = m := by omega
  have hj : m - 1 + 2 = m + 1 := by omega
  rw [hi, hj, hend] at h
  grind

#print axioms sharedAnchorScaled
#print axioms sharedAnchorBounds
#print axioms outsideOrdinaryPositive
#print axioms outsideMarkedPositive
#print axioms gadgetPositiveSeven
#print axioms tridiagonalTelescoping
#print axioms tridiagonalTerminal

end Continuant43
