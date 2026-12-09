import Std

namespace MeteredHazard18

/-- Cross-multiplication of the analytic hazard bounds for adjacent meters.
A and C count successful prefixes; B and D sum their trailing occupied lengths. -/
theorem hazard_order {n t s A B C D : Nat}
    (hs : s = t+1) (hn : 64*s*s ≤ n) (hA : 0 < A) (hC : 0 < C)
    (hu : n*n*B ≤ (t*n+55*t*t)*A)
    (hl : s*n*C ≤ n*n*D+3*s*s*C) : B*C < D*A := by
  have htt : t*t ≤ s*s := Nat.mul_le_mul (by omega) (by omega)
  have hss : 0 < s*s := Nat.mul_pos (by omega) (by omega)
  have hsep : t*n+55*t*t+3*s*s < s*n := by
    subst s
    simp only [Nat.succ_mul, Nat.add_mul, Nat.mul_add, Nat.mul_one] at *
    omega
  have hAC : 0 < A*C := Nat.mul_pos hA hC
  have H := Nat.mul_lt_mul_of_pos_right hsep hAC
  have U := Nat.mul_le_mul_right C hu
  have L := Nat.mul_le_mul_right A hl
  have hc : (t*n+55*t*t+3*s*s)*(A*C) = ((t*n+55*t*t)*A)*C+((3*s*s*C)*A) := by
    simp only [Nat.add_mul]
    ac_rfl
  have hc' : s*n*(A*C) = (s*n*C)*A := by ac_rfl
  rw [hc,hc'] at H
  have H' : (n*n*B)*C < (n*n*D)*A := by
    simp only [Nat.add_mul] at L
    omega
  have heq : n*n*(B*C) = (n*n*B)*C := by ac_rfl
  have heq' : n*n*(D*A) = (n*n*D)*A := by ac_rfl
  rw [←heq,←heq'] at H'
  exact Nat.lt_of_mul_lt_mul_left H'

/-- Hazard order gives strict next-step count order whenever the previous
successful-word count of the larger meter is no larger. -/
theorem recurrence_step {n A B C D E F : Nat}
    (_hA : 0 < A) (horder : C ≤ A) (hh : B*C < D*A)
    (hE : E+B = n*A) (hF : F+D = n*C) : F < E := by
  have H := congrArg (fun z : Nat => z*C) hE
  have K := congrArg (fun z : Nat => z*A) hF
  simp only [Nat.add_mul] at H K
  have hcom : n*A*C = n*C*A := by ac_rfl
  rw [hcom] at H
  have hstrict : F*A < E*C := by omega
  have hle : E*C ≤ E*A := Nat.mul_le_mul_left E horder
  exact Nat.lt_of_mul_lt_mul_right (Nat.lt_of_lt_of_le hstrict hle)

/-- Abstract all-length consequence of the exact count recurrences and
proved analytic hazard bounds. The index m counts arrivals already parked. -/
theorem count_monotone {n t s : Nat} {At Bt As Bs : Nat → Nat}
    (hs : s = t+1) (hn : 64*s*s ≤ n)
    (hAt : ∀ m, 0 < At m) (hAs : ∀ m, 0 < As m)
    (rt : ∀ m, At (m+1)+Bt m = n*At m)
    (rs : ∀ m, As (m+1)+Bs m = n*As m)
    (eq : ∀ m, m ≤ s → As m = At m)
    (up : ∀ m, s ≤ m → n*n*Bt m ≤ (t*n+55*t*t)*At m)
    (low : ∀ m, s ≤ m → s*n*As m ≤ n*n*Bs m+3*s*s*As m) :
    (∀ m, As m ≤ At m) ∧ (∀ m, s < m → As m < At m) := by
  have main : ∀ m, As m ≤ At m ∧ (s < m → As m < At m) := by
    intro m
    induction m with
    | zero =>
      have h := eq 0 (by omega)
      omega
    | succ m ih =>
      by_cases h : s ≤ m
      · have ho := hazard_order hs hn (hAt m) (hAs m) (up m h) (low m h)
        have hnext := recurrence_step (hAt m) ih.1 ho (rt m) (rs m)
        omega
      · have he := eq (m+1) (by omega)
        omega
  exact ⟨fun m => (main m).1,fun m => (main m).2⟩

end MeteredHazard18

#print axioms MeteredHazard18.hazard_order
#print axioms MeteredHazard18.recurrence_step
#print axioms MeteredHazard18.count_monotone
