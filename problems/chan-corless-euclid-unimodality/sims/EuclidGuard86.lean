import Euclid86

namespace Euclid86

/-- Per-digit no-carry theorem (no bound on the sum of coefficients). -/
theorem digit_eval_each (b : Nat) (p : List Nat) (hb : 0 < b)
    (hp : ∀ a ∈ p, a < b) (i : Nat) : digit b (peval b p) i = p.getD i 0 := by
  induction p generalizing i with
  | nil =>
    induction i with
    | zero => simp [digit, peval]
    | succ i ih => simpa [digit, peval] using ih
  | cons a p ih =>
    have ha := hp a (by simp)
    have ht : ∀ x ∈ p, x < b := by intro x hx; exact hp x (by simp [hx])
    cases i with
    | zero => simp [digit, peval, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ha]
    | succ i =>
      simp [digit, peval, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt ha, ih ht i]

theorem digit_closed (b z i : Nat) : digit b z i = (z / b^i) % b := by
  induction i generalizing z with
  | zero => simp [digit]
  | succ i ih => rw [digit, ih, Nat.div_div_eq_div_mul, Nat.pow_succ, Nat.mul_comm b]

theorem lane_bit (w z i k : Nat) (hk : k < w) :
    (digit (2^w) z i).testBit k = z.testBit (w*i+k) := by
  rw [digit_closed, Nat.testBit_mod_two_pow]
  simp only [hk, decide_true, Bool.true_and]
  rw [← Nat.pow_mul, ← Nat.shiftRight_eq_div_pow, Nat.testBit_shiftRight]

theorem high_bit (w a : Nat) (ha : a < 2^(w+1)) :
    a.testBit w = true ↔ 2^w ≤ a := by
  have hbit : a.testBit w = (a / 2^w).testBit 0 := by
    rw [← Nat.shiftRight_eq_div_pow, Nat.testBit_shiftRight, Nat.add_zero]
  rw [hbit, Nat.testBit_zero]
  have hb : 0 < 2^w := Nat.pow_pos (by decide)
  have hdiv : a / 2^w < 2 := (Nat.div_lt_iff_lt_mul hb).2 (by simpa [Nat.pow_succ, Nat.mul_comm] using ha)
  have hle : 1 ≤ a / 2^w ↔ 2^w ≤ a := by simpa using (Nat.le_div_iff_mul_le hb (x:=1) (y:=a))
  rw [← hle]
  have hd : a / 2^w = 0 ∨ a / 2^w = 1 := by
    generalize a / 2^w = x at hdiv ⊢
    omega
  rcases hd with hd|hd <;> simp [hd]

theorem getD_replicate_nat (n a i : Nat) :
    (List.replicate n a).getD i 0 = if i < n then a else 0 := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_replicate]
  split <;> rfl

theorem eval_append (b : Nat) (p q : List Nat) :
    peval b (p++q) = peval b p + b^p.length * peval b q := by
  induction p with
  | nil => simp [peval]
  | cons a p ih =>
    simp only [List.cons_append, peval, ih, List.length_cons, Nat.pow_succ, Nat.mul_add]
    rw [Nat.mul_left_comm b, Nat.mul_assoc]
    omega

theorem eval_rep_unit (b n : Nat) (hb : 1 < b) :
    peval b (List.replicate n 1) * (b-1) = b^n - 1 := by
  induction n with
  | zero => simp [peval]
  | succ n ih =>
    have hpos : 0 < b^n := Nat.pow_pos (by omega)
    rw [List.replicate_succ, peval, Nat.add_mul, Nat.one_mul, Nat.mul_assoc, ih,
      Nat.pow_succ, Nat.mul_sub]
    have hbp : b ≤ b*b^n := by simpa using Nat.mul_le_mul_left b (by omega : 1 ≤ b^n)
    rw [Nat.mul_one, Nat.mul_comm b (b^n)] at *
    omega

theorem eval_rep_scale (b h n : Nat) :
    peval b (List.replicate n h) = h*peval b (List.replicate n 1) := by
  induction n with
  | zero => simp [peval]
  | succ n ih => simp [List.replicate_succ, peval, ih, Nat.mul_add, Nat.mul_left_comm]

def laneMask (b h n : Nat) : Nat := h*((b^n-1)/(b-1))

theorem mask_eval (b h n : Nat) (hb : 1 < b) :
    laneMask b h n = peval b (List.replicate n h) := by
  rw [laneMask, ← eval_rep_unit b n hb, Nat.mul_div_cancel _ (by omega)]
  exact (eval_rep_scale b h n).symm

theorem digit_mask (b h n i : Nat) (hb : 1 < b) (hh : h < b) :
    digit b (laneMask b h n) i = if i < n then h else 0 := by
  rw [mask_eval b h n hb, digit_eval_each _ _ (by omega), getD_replicate_nat]
  intro x hx
  simp at hx
  omega

theorem getD_append_nat (p q : List Nat) (i : Nat) :
    (p++q).getD i 0 = if i < p.length then p.getD i 0 else q.getD (i-p.length) 0 := by
  induction p generalizing i with
  | nil => simp
  | cons a p ih =>
    cases i with
    | zero => simp
    | succ i => simp only [List.cons_append, List.getD_cons_succ, List.length_cons, Nat.succ_lt_succ_iff, Nat.succ_sub_succ_eq_sub, ih]

theorem suffix_mask_eval (b h n m : Nat) (hb : 1 < b) (hm : m ≤ n) :
    laneMask b h n - laneMask b h m =
      peval b (List.replicate m 0 ++ List.replicate (n-m) h) := by
  have hre : List.replicate m h ++ List.replicate (n-m) h = List.replicate n h := by
    have he : n = m+(n-m) := by omega
    conv => rhs; rw [he]
    generalize n-m = k
    induction m with
    | zero => simp
    | succ m ih => simp [Nat.succ_add, List.replicate_succ]
  have hz : ∀ k, peval b (List.replicate k 0) = 0 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => simp [List.replicate_succ, peval, ih]
  have hzero := hz m
  rw [mask_eval b h n hb, ← hre, eval_append, ← mask_eval b h m hb,
    Nat.add_sub_cancel_left, eval_append, hzero, Nat.zero_add, List.length_replicate,
    List.length_replicate]

theorem suffix_mask_digit (b h n m i : Nat) (hb : 1 < b) (hh : h < b)
    (hm : m ≤ n) (hmi : m ≤ i) (hin : i < n) :
    digit b (laneMask b h n-laneMask b h m) i = h := by
  rw [suffix_mask_eval b h n m hb hm, digit_eval_each _ _ (by omega), getD_append_nat,
    List.length_replicate, ite_eq_right (by omega), getD_replicate_nat, ite_eq_left (by omega)]
  intro x hx
  simp at hx
  omega

/-- The guarded subtraction is digitwise ordinary subtraction: all lanes have
    a bias h and inputs are strictly smaller than h. -/
def biasedDiff (h : Nat) : List Nat → List Nat → List Nat
  | a::p, b::q => (h+b-a)::biasedDiff h p q
  | _, _ => []

theorem biased_bounds (h : Nat) (p q : List Nat)
    (hp : ∀ a ∈ p, a < h) (hq : ∀ a ∈ q, a < h) :
    ∀ a ∈ biasedDiff h p q, a < 2*h := by
  induction p generalizing q with
  | nil => simp [biasedDiff]
  | cons a p ih =>
    cases q with
    | nil => simp [biasedDiff]
    | cons b q =>
      intro x hx
      simp only [biasedDiff, List.mem_cons] at hx
      rcases hx with rfl | hx
      · have hb := hq b (by simp); omega
      · exact ih q (fun x hx => hp x (by simp [hx])) (fun x hx => hq x (by simp [hx])) x hx

theorem biased_eval (b h : Nat) (p q : List Nat) (hl : p.length = q.length)
    (hp : ∀ a ∈ p, a < h) :
    peval b (biasedDiff h p q) + peval b p =
      peval b (List.replicate p.length h) + peval b q := by
  induction p generalizing q with
  | nil =>
    have he : q=[] := by simpa using hl.symm
    subst q
    rfl
  | cons a p ih =>
    cases q with
    | nil => simp at hl
    | cons c q =>
      have ha := hp a (by simp)
      have ht := ih q (by simpa using hl) (fun x hx => hp x (by simp [hx]))
      have htc := congrArg (b*·) ht
      simp only [Nat.mul_add] at htc
      simp only [biasedDiff, peval, List.length_cons, List.replicate_succ]
      omega

theorem biased_digit (h : Nat) (p q : List Nat) (hl : p.length = q.length)
    (i : Nat) (hi : i < p.length) :
    (biasedDiff h p q).getD i 0 = h + q.getD i 0 - p.getD i 0 := by
  induction p generalizing q i with
  | nil => simp at hi
  | cons a p ih =>
    cases q with
    | nil => simp at hl
    | cons c q =>
      cases i with
      | zero => rfl
      | succ i =>
        simp only [biasedDiff, List.getD_cons_succ]
        exact ih q (by simpa using hl) i (by simpa using hi)

theorem guarded_bit_iff (w : Nat) (p q : List Nat) (hl : p.length = q.length)
    (hp : ∀ a ∈ p, a < 2^w) (hq : ∀ a ∈ q, a < 2^w)
    (i : Nat) (hi : i < p.length) :
    (laneMask (2^(w+1)) (2^w) p.length + peval (2^(w+1)) q - peval (2^(w+1)) p).testBit ((w+1)*i+w) = true
      ↔ p.getD i 0 ≤ q.getD i 0 := by
  have hh : 0 < 2^w := Nat.pow_pos (by decide)
  have hb : 1 < 2^(w+1) := by rw [Nat.pow_succ]; omega
  have he := biased_eval (2^(w+1)) (2^w) p q hl hp
  rw [← mask_eval _ _ _ hb] at he
  have hsub : laneMask (2^(w+1)) (2^w) p.length + peval (2^(w+1)) q - peval (2^(w+1)) p =
      peval (2^(w+1)) (biasedDiff (2^w) p q) := by omega
  rw [hsub, ← lane_bit (w+1) _ i w (by omega), digit_eval_each _ _ (by omega), biased_digit _ _ _ hl i hi]
  · rw [high_bit]
    · omega
    · have hq' : q.getD i 0 < 2^w := by
        rw [List.getD_eq_getElem?_getD]
        have hiq : i < q.length := by omega
        rw [List.getElem?_eq_getElem hiq]; simp
        exact hq _ (List.getElem_mem _)
      rw [Nat.pow_succ]; omega
  · intro a ha
    have ht := biased_bounds _ _ _ hp hq a ha
    rw [Nat.pow_succ]; omega

/-- Shift the coefficient row right by one lane, with a final zero. -/
def shifted (p : List Nat) : List Nat := p.tail ++ [0]

theorem shifted_length (p : List Nat) (hne : p ≠ []) : (shifted p).length = p.length := by
  cases p with
  | nil => contradiction
  | cons a p => simp [shifted]

theorem getD_zero_of_length (p : List Nat) (i : Nat) (hi : p.length ≤ i) :
    p.getD i 0 = 0 := by
  induction p generalizing i with
  | nil => simp
  | cons a p ih =>
    cases i with
    | zero => simp at hi
    | succ i => exact ih i (by simp at hi; omega)

theorem shifted_getD (p : List Nat) (i : Nat) : (shifted p).getD i 0 = p.getD (i+1) 0 := by
  cases p with
  | nil => cases i <;> simp [shifted]
  | cons a p =>
    simp only [shifted, List.tail_cons, List.getD_cons_succ, getD_append_nat]
    by_cases hi : i < p.length
    · simp [hi]
    · rw [ite_eq_right hi, getD_zero_of_length p i (by omega)]
      cases i-p.length <;> rfl

theorem shifted_bounds (h : Nat) (p : List Nat) (hh : 0 < h)
    (hp : ∀ a ∈ p, a < h) : ∀ a ∈ shifted p, a < h := by
  cases p with
  | nil => simp [shifted, hh]
  | cons a p =>
    intro x hx
    simp only [shifted, List.tail_cons, List.mem_append, List.mem_singleton] at hx
    rcases hx with hx|rfl
    · exact hp x (by simp [hx])
    · exact hh

theorem eval_shifted (b : Nat) (p : List Nat) (hb : 0 < b)
    (hp : ∀ a ∈ p, a < b) : peval b (shifted p) = peval b p / b := by
  cases p with
  | nil => simp [shifted, peval]
  | cons a p =>
    have ha := hp a (by simp)
    simp [shifted, eval_append, peval, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt ha]

theorem testBit_of_mask (X M k : Nat) (hm : M.testBit k = true)
    (h : X &&& M = M) : X.testBit k = true := by
  have he := congrArg (fun z : Nat => z.testBit k) h
  rw [Nat.testBit_and, hm, Bool.and_true] at he
  exact he

def guardCheck (w n m P : Nat) : Bool :=
  let h := 2^w
  let b := 2^(w+1)
  let Q := P / b
  let M := laneMask b h n
  let L := laneMask b h m
  let R := M-L
  (((M+Q-P) &&& L) == L) && (((M+P-Q) &&& R) == R)

/-- One pair of integer masks checks every adjacent inequality. -/
theorem guard_sound (w : Nat) (p : List Nat) (hne : p ≠ [])
    (m : Nat) (hm : m ≤ p.length-1)
    (hp : ∀ a ∈ p, a < 2^w)
    (hc : guardCheck w p.length m (peval (2^(w+1)) p) = true) :
    Unimodal (fun i => p.getD i 0) (p.length-1) := by
  have hh : 0 < 2^w := Nat.pow_pos (by decide)
  have hb : 1 < 2^(w+1) := by rw [Nat.pow_succ]; omega
  have hhb : 2^w < 2^(w+1) := by rw [Nat.pow_succ]; omega
  have hlen := shifted_length p hne
  have hq := shifted_bounds _ p hh hp
  have heq : peval (2^(w+1)) (shifted p) = peval (2^(w+1)) p / 2^(w+1) :=
    eval_shifted _ _ (by omega) (fun a ha => Nat.lt_trans (hp a ha) hhb)
  simp only [guardCheck, Bool.and_eq_true, beq_iff_eq] at hc
  rw [← heq] at hc
  refine ⟨m, hm, ?_, ?_⟩
  · intro i hi
    have hbL : (laneMask (2^(w+1)) (2^w) m).testBit ((w+1)*i+w) = true := by
      rw [← lane_bit (w+1) _ i w (by omega), digit_mask _ _ _ _ hb hhb, ite_eq_left hi,
        Nat.testBit_two_pow]
      simp
    have hbit := testBit_of_mask _ _ _ hbL hc.1
    have hle := (guarded_bit_iff w p (shifted p) hlen.symm hp hq i (by omega)).1 hbit
    rwa [shifted_getD] at hle
  · intro i hi hn
    have hbR : (laneMask (2^(w+1)) (2^w) p.length - laneMask (2^(w+1)) (2^w) m).testBit ((w+1)*i+w) = true := by
      rw [← lane_bit (w+1) _ i w (by omega), suffix_mask_digit _ _ _ _ _ hb hhb (by omega) hi (by omega),
        Nat.testBit_two_pow]
      simp
    have hbit := testBit_of_mask _ _ _ hbR hc.2
    have hcmp := guarded_bit_iff w (shifted p) p hlen hq hp i (by omega)
    rw [hlen] at hcmp
    have hle := hcmp.1 hbit
    rwa [shifted_getD] at hle

theorem member_le_sum (p : List Nat) (a : Nat) (ha : a ∈ p) : a ≤ peval 1 p := by
  induction p with
  | nil => simp at ha
  | cons c p ih =>
    simp only [List.mem_cons] at ha
    simp only [peval, Nat.one_mul]
    rcases ha with rfl|ha
    · omega
    · exact Nat.le_trans (ih ha) (Nat.le_add_left _ _)

def euclidGuard (t m : Nat) : Bool :=
  let d := 2^t
  let w := d+1
  guardCheck w (d+1) m (1+iterate (2^(w+1)) t)

theorem euclid_guard_sound (t m : Nat) (hm : m ≤ 2^t) (hc : euclidGuard t m = true) :
    Unimodal (fun i => (E t).getD i 0) (2^t) := by
  have hl := length_E t
  have hne : E t ≠ [] := by intro h; simp [h] at hl
  have hp : ∀ a ∈ E t, a < 2^(2^t+1) := by
    intro a ha
    have h := member_le_sum _ _ ha
    rw [eval_E] at h
    have hsum := bound_iterate t
    rw [Nat.pow_succ]
    have hpos : 0 < 2^(2^t) := Nat.pow_pos (by decide)
    omega
  have h := guard_sound (2^t+1) (E t) hne m (by omega) hp (by rw [length_E, eval_E]; exact hc)
  rw [hl, Nat.add_sub_cancel] at h
  exact h

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

theorem small_10 : Unimodal (fun i => (E 10).getD i 0) (2^10) :=
  euclid_guard_sound 10 587 (by decide) (by rfl)
theorem small_11 : Unimodal (fun i => (E 11).getD i 0) (2^11) :=
  euclid_guard_sound 11 1175 (by decide) (by rfl)
theorem small_12 : Unimodal (fun i => (E 12).getD i 0) (2^12) :=
  euclid_guard_sound 12 2349 (by decide) (by rfl)

theorem finite_to_twelve (t : Nat) (ht : t ≤ 12) :
    Unimodal (fun i => (E t).getD i 0) (2^t) := by
  have hc : t ≤ 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 := by omega
  rcases hc with h|h|h|h
  · exact finite_to_nine t h
  · subst t; exact small_10
  · subst t; exact small_11
  · subst t; exact small_12

/-- Exact reduction of the all-t original to the three A99 inequalities
    only. All exceptional finite cases are kernel-certified. -/
theorem all_of_large_windows
    (hleft : ∀ t, 13 ≤ t → ∀ i, 1 ≤ i → 2*i ≤ 2^t → (F t).getD i 0 ≤ (F t).getD (i+1) 0)
    (hright : ∀ t, 13 ≤ t → ∀ i, 2*(2^t)-1 ≤ 3*i → i < 2^t → (F t).getD (i+1) 0 ≤ (F t).getD i 0)
    (hlc : ∀ t, 13 ≤ t → ∀ i, 49*(2^t) ≤ 100*i → 100*i ≤ 68*(2^t) →
      (F t).getD (i-1) 0 * (F t).getD (i+1) 0 ≤ (F t).getD i 0 * (F t).getD i 0) :
    ∀ t, Unimodal (fun i => (E t).getD i 0) (2^t) := by
  intro t
  by_cases ht : 13 ≤ t
  · exact a99_bridge t ht (hleft t ht) (hright t ht) (hlc t ht)
  · exact finite_to_twelve t (by omega)

#print axioms digit_eval_each
#print axioms guarded_bit_iff
#print axioms guard_sound
#print axioms finite_to_twelve
#print axioms all_of_large_windows
end Euclid86
