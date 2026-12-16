import Std

namespace MeteredSecondOrder18

/-- Integer comparison of the two second-order hazard envelopes. -/
theorem envelope_order (n t s : Nat) (ht : 0 < t) (hn : 0 < n)
    (hs : s = t + 1) (hwide : 3000 * s * s * s ≤ n * n) :
    t * n * n + t * (t - 1) * n + 1500 * t * t * t + 1500 * s * s * s <
      s * n * n + s * (s - 1) * n := by
  have hts : t ≤ s := by omega
  have hpow : t*t*t ≤ s*s*s := Nat.mul_le_mul (Nat.mul_le_mul hts hts) hts
  have h1 := Nat.mul_le_mul_left 1500 hpow
  have h2 : 1500*t*t*t ≤ 1500*s*s*s := by
    simpa only [Nat.mul_assoc] using h1
  have herror : 1500*t*t*t + 1500*s*s*s ≤ n*n := by
    have hdouble : 1500*s*s*s + 1500*s*s*s = 3000*s*s*s := by
      rw [← Nat.add_mul, ← Nat.add_mul, ← Nat.add_mul]
    omega
  have hsec : t*(t-1) < s*(s-1) := by
    have hlt : t-1 < t := by omega
    have hfirst := Nat.mul_lt_mul_of_pos_left hlt ht
    have hsecond := Nat.mul_le_mul_right t hts
    have hst : s-1 = t := by omega
    rw [hst]
    exact Nat.lt_of_lt_of_le hfirst hsecond
  have hsec' := Nat.mul_lt_mul_of_pos_right hsec hn
  have hlead : s*n*n = t*n*n+n*n := by
    rw [hs, Nat.add_mul, Nat.one_mul, Nat.add_mul]
  omega

/-- Cross-multiplication removes division from the conditional mean. -/
theorem hazard_order {n t s A B C D : Nat}
    (ht : 0 < t) (hn : 0 < n) (hs : s = t+1)
    (hwide : 3000*s*s*s ≤ n*n) (hA : 0 < A) (hC : 0 < C)
    (hu : n*n*n*B ≤ (t*n*n+t*(t-1)*n+1500*t*t*t)*A)
    (hl : (s*n*n+s*(s-1)*n)*C ≤ n*n*n*D+1500*s*s*s*C) : B*C < D*A := by
  have hsep := envelope_order n t s ht hn hs hwide
  have H := Nat.mul_lt_mul_of_pos_right hsep (Nat.mul_pos hA hC)
  have U := Nat.mul_le_mul_right C hu
  have L := Nat.mul_le_mul_right A hl
  have heq : (t*n*n+t*(t-1)*n+1500*t*t*t+1500*s*s*s)*(A*C) =
      ((t*n*n+t*(t-1)*n+1500*t*t*t)*A)*C+((1500*s*s*s*C)*A) := by
    simp only [Nat.add_mul]
    ac_rfl
  have heq' : (s*n*n+s*(s-1)*n)*(A*C) = ((s*n*n+s*(s-1)*n)*C)*A := by ac_rfl
  rw [heq, heq'] at H
  have L' : ((s*n*n+s*(s-1)*n)*C)*A ≤ (n*n*n*D)*A + (1500*s*s*s*C)*A := by
    calc
      _ ≤ (n*n*n*D+1500*s*s*s*C)*A := L
      _ = _ := Nat.add_mul _ _ _
  have H' : (n*n*n*B)*C < (n*n*n*D)*A := by omega
  have hleft : n*n*n*(B*C) = (n*n*n*B)*C := by ac_rfl
  have hright : n*n*n*(D*A) = (n*n*n*D)*A := by ac_rfl
  rw [←hleft, ←hright] at H'
  exact Nat.lt_of_mul_lt_mul_left H'

/-- Exact count recurrence and strict hazard order imply next-step count order. -/
theorem recurrence_step {n A B C D E F : Nat}
    (horder : C ≤ A) (hh : B*C < D*A)
    (hE : E+B = n*A) (hF : F+D = n*C) : F < E := by
  have H := congrArg (fun z : Nat => z*C) hE
  have K := congrArg (fun z : Nat => z*A) hF
  simp only [Nat.add_mul] at H K
  have hcom : n*A*C = n*C*A := by ac_rfl
  rw [hcom] at H
  have hstrict : F*A < E*C := by omega
  have hle : E*C ≤ E*A := Nat.mul_le_mul_left E horder
  exact Nat.lt_of_mul_lt_mul_right (Nat.lt_of_lt_of_le hstrict hle)

/-- All-length consequence of the exact count recurrences and second-order bounds. -/
theorem count_monotone {n t s : Nat} {At Bt As Bs : Nat → Nat}
    (ht : 0 < t) (hn : 0 < n) (hs : s = t+1) (hwide : 3000*s*s*s ≤ n*n)
    (hAt : ∀ m, 0 < At m) (hAs : ∀ m, 0 < As m)
    (rt : ∀ m, At (m+1)+Bt m = n*At m)
    (rs : ∀ m, As (m+1)+Bs m = n*As m)
    (eq : ∀ m, m ≤ s → As m = At m)
    (up : ∀ m, s ≤ m → n*n*n*Bt m ≤ (t*n*n+t*(t-1)*n+1500*t*t*t)*At m)
    (low : ∀ m, s ≤ m → (s*n*n+s*(s-1)*n)*As m ≤ n*n*n*Bs m+1500*s*s*s*As m) :
    (∀ m, As m ≤ At m) ∧ (∀ m, s < m → As m < At m) := by
  have main : ∀ m, As m ≤ At m ∧ (s < m → As m < At m) := by
    intro m
    induction m with
    | zero =>
      have h := eq 0 (by omega)
      omega
    | succ m ih =>
      by_cases h : s ≤ m
      · have ho := hazard_order ht hn hs hwide (hAt m) (hAs m) (up m h) (low m h)
        have hnext := recurrence_step ih.1 ho (rt m) (rs m)
        omega
      · have he := eq (m+1) (by omega)
        omega
  exact ⟨fun m => (main m).1,fun m => (main m).2⟩

end MeteredSecondOrder18

#print axioms MeteredSecondOrder18.envelope_order
#print axioms MeteredSecondOrder18.hazard_order
#print axioms MeteredSecondOrder18.recurrence_step
#print axioms MeteredSecondOrder18.count_monotone
