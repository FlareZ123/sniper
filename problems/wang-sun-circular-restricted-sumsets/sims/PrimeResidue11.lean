import Std

/-- The arithmetic row with start a, common difference d, and k terms. -/
def row (a d k : Nat) : List Nat :=
  (List.range k).map (fun j => a + j*d)

/-- Equal residues of two terms of a row imply divisibility of their index gap. -/
theorem residue_eq_dvd11 (a d i j : Nat) (hij : i < j)
    (h : (a + i*d) % 11 = (a + j*d) % 11) :
    11 ∣ (j-i)*d := by
  rcases (Nat.mod_eq_mod_iff).mp h with ⟨u,v,heq⟩
  have hle : i*d ≤ j*d := Nat.mul_le_mul_right d (Nat.le_of_lt hij)
  have huv : v ≤ u := by omega
  have hmul : (j-i)*d = 11*(u-v) := by
    rw [Nat.sub_mul]
    omega
  exact ⟨u-v, hmul⟩

/-- If 11 does not divide d, a row of at most 11 terms has distinct residues mod 11. -/
theorem distinct_mod11 (a d k i j : Nat)
    (hcopd : (11:Nat).Coprime d)
    (hij : i < j) (hjk : j < k) (hk : k ≤ 11)
    (hres : (a+i*d)%11 = (a+j*d)%11) : False := by
  have hdvd := residue_eq_dvd11 a d i j hij hres
  have hdvd' : 11 ∣ j-i := Nat.Coprime.dvd_of_dvd_mul_right hcopd hdvd
  have hlt : j-i < 11 := by omega
  have hpos : 0 < j-i := by omega
  have hdiv : 11 ≤ j-i := Nat.le_of_dvd hpos hdvd'
  omega

/-- For 11-coprime d, the residue map on the row's indices is injective. -/
theorem row_residues_injective_mod11 (a d k : Nat)
    (hcopd : (11:Nat).Coprime d) (hk : k ≤ 11) :
    Function.Injective (fun i : Fin k => (a + i.val*d)%11) := by
  intro i j hij
  apply Fin.ext
  by_cases hlt : i.val < j.val
  · exact False.elim (distinct_mod11 a d k i.val j.val hcopd hlt j.isLt hk hij)
  · by_cases hgt : j.val < i.val
    · exact False.elim (distinct_mod11 a d k j.val i.val hcopd hgt i.isLt hk (Eq.symm hij))
    · omega

/-- If 11 divides d, every point in a row has the same residue mod 11. -/
theorem row_residue_constant_mod11 (a d i : Nat)
    (hdiv : 11 ∣ d) :
    (a + i*d) % 11 = a % 11 := by
  have hd : d % 11 = 0 := (Nat.dvd_iff_mod_eq_zero).mp hdiv
  simp [Nat.add_mod, Nat.mul_mod, hd]

def positiveMultiple11 (x : Nat) : Bool :=
  (x > 0) && (x % 11 == 0)

/-- Count the positive multiples of 11 among 1,...,n. -/
theorem count_positive_multiples11_shift (n : Nat) :
    List.countP (fun x => (x+1) % 11 == 0) (List.range n) = n / 11 := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [List.range_succ, List.countP_append, ih]
      simp
      by_cases hmod : (n+1) % 11 = 0
      · simp [hmod]
        have h1 := Nat.mod_add_div n 11
        have h2 := Nat.mod_add_div (n+1) 11
        omega
      · simp [hmod]
        have h1 := Nat.mod_add_div n 11
        have h2 := Nat.mod_add_div (n+1) 11
        omega

theorem count_positive_multiples11_2000 :
    List.countP (fun x => (x+1) % 11 == 0) (List.range 2000) = 181 := by
  simpa using count_positive_multiples11_shift 2000

/-- Every exact partition of [1,2000] contains exactly 181 multiples of 11. -/
theorem exact_cover_has_181_multiples11 (rows : List (List Nat))
    (hcover : rows.flatten.Perm (List.range 2000 |>.map Nat.succ)) :
    (List.map (List.countP positiveMultiple11) rows).sum = 181 := by
  rw [← List.countP_flatten]
  rw [List.Perm.countP_eq positiveMultiple11 hcover]
  rw [List.countP_map]
  simpa [Function.comp_def, positiveMultiple11, Nat.succ_eq_add_one]
    using count_positive_multiples11_2000
