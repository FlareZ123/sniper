import Std
namespace TerminalDegenerate66

def ps (e : Nat) : List Nat → Nat
  | [] => 0
  | a::xs => a^e + ps e xs

theorem mem_pow_le (e : Nat) (a : Nat) (xs : List Nat) (h : a ∈ xs) : a^e ≤ ps e xs := by
  induction xs with
  | nil => simp at h
  | cons b xs ih =>
    rw [List.mem_cons] at h
    simp only [ps]
    rcases h with h | h
    · subst b; omega
    · have hh := ih h; omega

theorem small_entries (e : Nat) (xs : List Nat) (he : 2 ≤ e) (h : ps e xs ≤ 2) :
    ∀ a ∈ xs, a ≤ 1 := by
  intro a ha
  have hh := mem_pow_le e a xs ha
  by_cases hn : a ≤ 1
  · exact hn
  · have h2 : 2 ≤ a := by omega
    have hp := Nat.pow_le_pow_right (show 0<a by omega) he
    have hpp := Nat.pow_le_pow_left h2 2
    omega

theorem all_zero_ps (e : Nat) (xs : List Nat) (he : e ≠ 0)
    (h : ∀ a ∈ xs, a=0) : ps e xs = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, b=0 := by intro b hb; exact h b (List.mem_cons_of_mem _ hb)
    simp [ps, ha, Nat.zero_pow (show 0 < e by omega), ih ht]

theorem distinct_small_ps (e : Nat) (xs : List Nat) (he : e ≠ 0)
    (hd : xs.Nodup) (h : ∀ a ∈ xs, a≤1) : ps e xs ≤ 1 := by
  induction xs with
  | nil => simp [ps]
  | cons a xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp hd
    have ha := h a (by simp)
    have hh : ∀ b ∈ xs, b≤1 := by intro b hb; exact h b (List.mem_cons_of_mem _ hb)
    by_cases hz : a=0
    · simp [ps,hz,Nat.zero_pow (show 0 < e by omega),ih ht hh]
    · have ho : a=1 := by omega
      have hzall : ∀ b ∈ xs, b=0 := by
        intro b hb
        have hs := hh b hb
        by_cases h0 : b=0
        · exact h0
        · have hb1 : b=1 := by omega
          exact False.elim (hn (by simpa [ho,hb1] using hb))
      simp [ps, ho, all_zero_ps e xs he hzall]

theorem no_distinct_two (e : Nat) (xs : List Nat) (he : 2 ≤ e) (hd : xs.Nodup) :
    ps e xs ≠ 2 := by
  intro h
  have hs := small_entries e xs he (by omega : ps e xs ≤ 2)
  have hh := distinct_small_ps e xs (by omega) hd hs
  omega

theorem ps_succ_small (e : Nat) (xs : List Nat) (he : e ≠ 0)
    (h : ∀ a ∈ xs, a≤1) : ps (e+1) xs = ps e xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, b≤1 := by intro b hb; exact h b (List.mem_cons_of_mem _ hb)
    by_cases hz : a=0
    · simp [ps,hz,Nat.zero_pow (show 0 < e by omega),ih ht]
    · have ho : a=1 := by omega
      simp [ps,ho,ih ht]

theorem unit_moment_obstruction (m : Nat) (I J : List Nat) (hm : 2 ≤ m)
    (hd : J.Nodup) (hU : ps m I=1) (hcancel : ps (m+1) I+1=ps (m+1) J) : False := by
  have hI := small_entries m I hm (by omega : ps m I≤2)
  have hU' := ps_succ_small m I (by omega) hI
  have hn := no_distinct_two (m+1) J (by omega) hd
  exact hn (by omega)

-- Determinant of the C-normal and adjacent homogeneous moment coefficients.
theorem adjacent_det (p U V W Z t : Rat) (hp : p ≠ 0) :
    p*((-V)*(W-Z) - ((W-Z)/p)*(U-V+t)) = -(W-Z)*(U+(p-1)*V+t) := by grind

-- If the C-normal is nonzero only in x, the A-normal supplies y.
theorem equal_right_det (V Z : Rat) (hV : 0 < V) (hZ : 0 < Z) : V*Z > 0 :=
  Rat.mul_pos hV hZ

theorem retained_terminal_gradient (N M T s : Rat) (hN : 1 ≤ N) (hM : 2 ≤ M)
    (hT : M*M ≤ T) (hs : s ≤ 1) : N*T-M*s > 0 := by
  have hm : 0 ≤ M := by grind
  have hm1 : 0 < M*(M-1) := Rat.mul_pos (by grind) (by grind)
  have ht : 0 ≤ T := by grind
  have hnt := Rat.mul_le_mul_of_nonneg_right hN ht
  have hms := Rat.mul_le_mul_of_nonneg_left hs hm
  grind

theorem perpendicular_slope (M L i : Nat) (_hi : i ≤ L) : 1 ≤ 1+M*(L-i) := by omega

#print axioms no_distinct_two
#print axioms unit_moment_obstruction
#print axioms adjacent_det
#print axioms equal_right_det
#print axioms retained_terminal_gradient
#print axioms perpendicular_slope
end TerminalDegenerate66
