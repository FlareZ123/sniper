import Lean

/-! Agent 23. Arithmetic core for the rational-character metabelian upper bound.
    No primality is needed for the carry inequality: base p >= 2 suffices. -/
namespace MetabelianUpper23

def psum (p : Nat) (xs : List Nat) : Nat :=
  (xs.map (fun x => p^x)).sum

def zeros : List Nat → Nat
  | [] => 0
  | 0 :: xs => zeros xs + 1
  | (_+1) :: xs => zeros xs

def lower : List Nat → List Nat
  | [] => []
  | 0 :: xs => lower xs
  | (x+1) :: xs => x :: lower xs

theorem psum_append (p : Nat) (xs ys : List Nat) :
    psum p (xs ++ ys) = psum p xs + psum p ys := by
  simp [psum]

theorem psum_zeroes (p k : Nat) : psum p (List.replicate k 0) = k := by
  induction k with
  | zero => simp [psum]
  | succ k ih =>
    rw [List.replicate_succ]
    change 1 + psum p (List.replicate k 0) = k+1
    rw [ih, Nat.add_comm]

theorem psum_shift (p b : Nat) (xs : List Nat) :
    psum p (xs.map (fun x => b+x)) = p^b * psum p xs := by
  induction xs with
  | nil => simp [psum]
  | cons x xs ih =>
    change p^(b+x) + psum p (xs.map (fun x => b+x)) = p^b * (p^x + psum p xs)
    rw [ih, Nat.pow_add, Nat.mul_add]

theorem split_sum (p : Nat) (xs : List Nat) :
    psum p xs = zeros xs + p * psum p (lower xs) := by
  induction xs with
  | nil => simp [psum, zeros, lower]
  | cons x xs ih =>
    cases x with
    | zero =>
      change 1 + psum p xs = zeros xs + 1 + p * psum p (lower xs)
      rw [ih]; omega
    | succ x =>
      change p^(x+1) + psum p xs = zeros xs + p * (p^x + psum p (lower xs))
      rw [ih, Nat.pow_succ', Nat.mul_add]; omega

theorem split_length (xs : List Nat) : zeros xs + (lower xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [zeros, lower] <;> omega

theorem zero_mem_positive (xs : List Nat) (h : 0 ∈ xs) : 0 < zeros xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases x with
    | zero => simp [zeros]
    | succ x =>
      simp at h
      exact ih h

theorem succ_mem_lower (xs : List Nat) (a : Nat) (h : a+1 ∈ xs) : a ∈ lower xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases x with
    | zero => simp at h; exact ih h
    | succ x =>
      simp [lower, List.mem_cons] at *
      rcases h with h | h
      · exact Or.inl (by omega)
      · exact Or.inr (ih h)

/-- A positive sum of powers has bounded carry length from ANY chosen summand.
    The bound is sharp, and applies to arbitrary lists, without sorting. -/
theorem carry (p : Nat) (hp : 2 ≤ p) (v : Nat) :
    ∀ (xs : List Nat) (a : Nat), a ∈ xs → p^v ∣ psum p xs →
      (p-1)*v + 1 ≤ (p-1)*a + xs.length := by
  induction v with
  | zero =>
    intro xs a ha hd
    have hl := List.length_pos_of_mem ha
    simp; omega
  | succ v ih =>
    intro xs a ha hd
    have hp0 : 0 < p := by omega
    have hd0 : p ∣ psum p xs := by
      apply Nat.dvd_trans (show p ∣ p^(v+1) by rw [Nat.pow_succ']; exact Nat.dvd_mul_right _ _) hd
    rw [split_sum] at hd0
    have hz : p ∣ zeros xs := (Nat.dvd_add_iff_left (Nat.dvd_mul_right p (psum p (lower xs)))).mpr hd0
    obtain ⟨k,hk⟩ := hz
    let ys := List.replicate k 0 ++ lower xs
    have hs : psum p xs = p * psum p ys := by
      rw [split_sum, hk]
      simp only [ys, psum_append, psum_zeroes, Nat.mul_add]
    have hdy : p^v ∣ psum p ys := by
      rw [Nat.pow_succ', hs] at hd
      exact (Nat.mul_dvd_mul_iff_left hp0).mp hd
    have hl : ys.length + (p-1)*k = xs.length := by
      have h := split_length xs
      rw [hk] at h
      have he : (p-1)*k + k = p*k := by
        rw [Nat.sub_mul]; have hle : k ≤ p*k := by simpa using Nat.mul_le_mul_right k (show 1 ≤ p by omega)
        omega
      simp only [ys, List.length_append, List.length_replicate]
      omega
    cases a with
    | zero =>
      have hzpos := zero_mem_positive xs ha
      have hkpos : 0 < k := by
        cases k with
        | zero => simp at hk; omega
        | succ k => omega
      have hy : 0 ∈ ys := List.mem_append_left _ (List.mem_replicate.mpr ⟨by omega,rfl⟩)
      have hrec := ih ys 0 hy hdy
      have hcost : p-1 ≤ (p-1)*k := by
        simpa using Nat.mul_le_mul_left (p-1) (show 1 ≤ k by omega)
      rw [Nat.mul_succ]
      simp at hrec ⊢
      omega
    | succ a =>
      have hy : a ∈ ys := List.mem_append_right _ (succ_mem_lower xs a ha)
      have hrec := ih ys a hy hdy
      rw [Nat.mul_succ, Nat.mul_succ]
      omega

/-- Ordinary base-p digits as a list of powers, with bounded total digit sum. -/
theorem digit_expand (p : Nat) (hp : 2 ≤ p) (L : Nat) :
    ∀ c : Nat, c < p^L → ∃ xs : List Nat,
      psum p xs = c ∧ xs.length ≤ (p-1)*L := by
  induction L with
  | zero =>
    intro c hc
    simp at hc
    exact ⟨[], by simp [psum]; omega, by simp⟩
  | succ L ih =>
    intro c hc
    have hp0 : 0 < p := by omega
    have hq : c/p < p^L := by
      apply Nat.div_lt_of_lt_mul
      rwa [Nat.pow_succ'] at hc
    obtain ⟨xs,hs,hl⟩ := ih (c/p) hq
    let ys := List.replicate (c%p) 0 ++ xs.map (fun x => 1+x)
    refine ⟨ys,?_,?_⟩
    · simp [ys, psum_append, psum_zeroes, psum_shift, hs, Nat.mod_add_div]
    · have hr := Nat.mod_lt c hp0
      simp only [ys, List.length_append, List.length_replicate, List.length_map, Nat.mul_succ]
      omega

def wsum (p : Nat) (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun x => p^x.1 * x.2)).sum

/-- Expand positive bounded coefficients while preserving a summand at the
    base exponent of each coefficient; no within-block carry can erase it. -/
theorem grouped_expand (p : Nat) (hp : 2 ≤ p) (L : Nat) :
    ∀ xs : List (Nat × Nat),
      (∀ bc ∈ xs, 0 < bc.2 ∧ bc.2 ≤ p^L) →
      ∃ es : List Nat, psum p es = wsum p xs ∧
        es.length ≤ xs.length * (1+(p-1)*L) ∧
        (∀ bc ∈ xs, bc.1 ∈ es) := by
  intro xs
  induction xs with
  | nil => intro h; exact ⟨[], rfl, by simp, by simp⟩
  | cons bc xs ih =>
    intro h
    have hbc := h bc (by simp)
    obtain ⟨ds,hd,hdl⟩ := digit_expand p hp L (bc.2-1) (by omega)
    obtain ⟨es,he,hel,hem⟩ := ih (fun x hx => h x (by simp [hx]))
    let fs := (0::ds).map (fun x => bc.1+x)
    refine ⟨fs ++ es,?_,?_,?_⟩
    · rw [psum_append]
      have hf : psum p fs = p^bc.1 * bc.2 := by
        rw [show fs = (0::ds).map (fun x => bc.1+x) by rfl, psum_shift]
        congr 1
        change 1 + psum p ds = bc.2
        rw [hd]; omega
      rw [hf,he]
      rfl
    · simp only [fs, List.length_append, List.length_map, List.length_cons]
      rw [Nat.succ_mul]
      omega
    · intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · apply List.mem_append_left
        exact List.mem_map.mpr ⟨0, by simp, by simp⟩
      · exact List.mem_append_right _ (hem x hx)

/-- Exact arithmetic bound used after grouping the projected homomorphisms
    by their active long rational character components. -/
theorem grouped_carry (p : Nat) (hp : 2 ≤ p) (L v m : Nat)
    (xs : List (Nat × Nat))
    (hc : ∀ bc ∈ xs, 0 < bc.2 ∧ bc.2 ≤ p^L)
    (hb : ∃ bc ∈ xs, bc.1 ≤ m)
    (hd : p^v ∣ wsum p xs) :
    v ≤ m + xs.length*(L+1) := by
  obtain ⟨es,he,hl,hem⟩ := grouped_expand p hp L xs hc
  obtain ⟨bc,hbc,hbm⟩ := hb
  have hdiv : p^v ∣ psum p es := by rwa [he]
  have hcarry := carry p hp v es bc.1 (hem bc hbc) hdiv
  have hbmul := Nat.mul_le_mul_left (p-1) hbm
  have hfac : 1+(p-1)*L ≤ (p-1)*(L+1) := by rw [Nat.mul_succ]; omega
  have hlen := Nat.mul_le_mul_left xs.length hfac
  have hprod : xs.length*((p-1)*(L+1)) = (p-1)*(xs.length*(L+1)) := by
    simp [Nat.mul_assoc, Nat.mul_comm]
  rw [hprod] at hlen
  have hfinal : (p-1)*v ≤ (p-1)*(m + xs.length*(L+1)) := by
    rw [Nat.mul_add]; omega
  exact Nat.le_of_mul_le_mul_left hfinal (by omega)

#print axioms psum_append
#print axioms psum_zeroes
#print axioms psum_shift
#print axioms split_sum
#print axioms split_length
#print axioms zero_mem_positive
#print axioms succ_mem_lower
#print axioms carry
#print axioms digit_expand
#print axioms grouped_expand
#print axioms grouped_carry

end MetabelianUpper23
