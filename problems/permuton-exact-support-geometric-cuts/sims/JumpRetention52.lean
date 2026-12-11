import Std

namespace JumpRetention52

-- The mixed-radix evaluator works with arbitrary finite row lists.
structure Row where
  base : Int
  bound : Int
  left : Int
  right : Int

def modulus : List Row → Int
  | [] => 1
  | r :: rs => r.base * modulus rs

def evaluate (f : Row → Int) : List Row → Int
  | [] => 0
  | r :: rs => f r + r.base * evaluate f rs

theorem small_multiple_zero (B a z : Int) (ha : -B < a ∧ a < B)
    (he : a = B*z) : a = 0 := by
  have hd : B ∣ a := ⟨z, he⟩
  by_cases h : 0 ≤ a
  · have hm := Int.emod_eq_zero_of_dvd hd
    rw [Int.emod_eq_of_lt h ha.2] at hm
    exact hm
  · have hn : 0 ≤ -a := by omega
    have hb : -a < B := by omega
    have hd' : B ∣ -a := Int.dvd_neg.mpr hd
    have hm := Int.emod_eq_zero_of_dvd hd'
    rw [Int.emod_eq_of_lt hn hb] at hm
    omega

theorem mixed_zero (f : Row → Int) (rs : List Row)
    (hb : ∀ r ∈ rs, 0 < r.base ∧ -r.base < f r ∧ f r < r.base)
    (z : Int) (he : evaluate f rs = modulus rs * z) :
    ∀ r ∈ rs, f r = 0 := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have hr := hb r (by simp)
    have ht : ∀ q ∈ rs, 0 < q.base ∧ -q.base < f q ∧ f q < q.base := by
      intro q hq
      exact hb q (by simp [hq])
    simp only [evaluate, modulus] at he
    rw [Int.mul_assoc] at he
    have hfr : f r = r.base * (modulus rs * z - evaluate f rs) := by
      rw [Int.mul_sub]
      omega
    have hf0 := small_multiple_zero r.base (f r) _ hr.2 hfr
    rw [hf0, Int.zero_add] at he
    have htail := Int.eq_of_mul_eq_mul_left (by omega : r.base ≠ 0) he
    intro q hq
    rcases List.mem_cons.mp hq with h | h
    · rw [h, hf0]
    · exact ih ht htail q h

theorem evaluate_sub (f g : Row → Int) (rs : List Row) :
    evaluate (fun r => f r - g r) rs = evaluate f rs - evaluate g rs := by
  induction rs with
  | nil => simp [evaluate]
  | cons r rs ih =>
    simp only [evaluate, ih, Int.mul_sub]
    omega

-- The first raw exit from a noninterval digit alphabet cannot be repaired
-- by a carry: the raw prefix is within 2a and a canonical digit within a.
theorem first_exit_cannot_carry (rs : List Row)
    (hb : ∀ r ∈ rs, 0 < r.base ∧ 0 ≤ r.bound ∧ 3*r.bound < r.base ∧
      -(2*r.bound) ≤ r.left ∧ r.left ≤ 2*r.bound ∧
      -r.bound ≤ r.right ∧ r.right ≤ r.bound)
    (he : evaluate Row.left rs = evaluate Row.right rs) :
    ∀ r ∈ rs, r.left = r.right := by
  have hd : ∀ r ∈ rs, 0 < r.base ∧
      -r.base < (fun r => r.left-r.right) r ∧
      (fun r => r.left-r.right) r < r.base := by
    intro r hr
    have h := hb r hr
    dsimp
    omega
  have hz : evaluate (fun r => r.left-r.right) rs = modulus rs * 0 := by
    rw [evaluate_sub, he]
    simp
  have h := mixed_zero (fun r => r.left-r.right) rs hd 0 hz
  intro r hr
  have h0 := h r hr
  omega

-- General mixed-radix prefix magnitude bound, no bounded-radix hypothesis.
theorem evaluate_three_bound (f : Row → Int) (rs : List Row)
    (hb : ∀ r ∈ rs, 0 < r.base ∧ -(r.base-1) ≤ 3*f r ∧ 3*f r ≤ r.base-1) :
    -(modulus rs - 1) ≤ 3*evaluate f rs ∧
      3*evaluate f rs ≤ modulus rs-1 := by
  induction rs with
  | nil => simp [modulus, evaluate]
  | cons r rs ih =>
    have hr := hb r (by simp)
    have ht : ∀ q ∈ rs, 0 < q.base ∧ -(q.base-1) ≤ 3*f q ∧ 3*f q ≤ q.base-1 := by
      intro q hq
      exact hb q (by simp [hq])
    have htail := ih ht
    have hbase : 0 ≤ r.base := by omega
    have hlow := Int.mul_le_mul_of_nonneg_left htail.1 hbase
    have hhigh := Int.mul_le_mul_of_nonneg_left htail.2 hbase
    simp only [Int.mul_neg, Int.mul_sub, Int.mul_one] at hlow hhigh
    simp only [evaluate, modulus, Int.mul_add]
    rw [Int.mul_left_comm 3 r.base (evaluate f rs)]
    omega

-- A prefix inside the one-third window cannot represent a positive
-- forbidden integer up to a nonzero multiple of the modulus.
theorem residue_window (M x s z : Int)
    (hx : -(M-1) ≤ 3*x ∧ 3*x ≤ M-1)
    (hs : 0 < s ∧ 3*s < M) (he : x+s=M*z) : x = -s := by
  have hb : -M < x+s ∧ x+s < M := by omega
  have hz := small_multiple_zero M (x+s) z hb he
  omega

-- The heterogeneous cut inequality in integer units (any denominator).
theorem word_cut (cap c w : Nat) (ws : List Nat)
    (hcap : c+w=cap) (hcut : c ≤ ws.sum) : cap ≤ (w::ws).sum := by
  simp only [List.sum_cons]
  omega

-- An admissible retained phase path has strict cumulative cost <1,
-- including when some increments vanish. Scale the phase by any denominator.
theorem phase_budget (cap start : Nat) (ws : List Nat)
    (h : start+ws.sum < cap) : ws.sum < cap := by omega

theorem phase_translate (cap w t : Nat) (hw : w≤cap) (ht : t<cap-w) :
    w ≤ t+w ∧ t+w<cap := by omega

theorem phase_inverse (cap w t : Nat) (hw : w≤t) (ht : t<cap) :
    t-w<cap-w ∧ (t-w)+w=t := by omega

-- Finite potential telescoping on integer units, used only for the ledger.
def potentialDiff : List Int → Int
  | [] => 0
  | [_] => 0
  | a :: b :: rs => a-b + potentialDiff (b::rs)

theorem potential_telescope (a : Int) (rs : List Int) :
    potentialDiff (a::rs) = a - (a::rs).getLast (by simp) := by
  induction rs generalizing a with
  | nil => simp [potentialDiff]
  | cons b rs ih =>
    simp only [potentialDiff, List.getLast_cons_cons]
    rw [ih b]
    omega

-- Positive/negative contributions dominate a raw signed digit sum.
theorem positive_contrib (ds : List Int) :
    ds.sum ≤ (ds.map (fun d => max 0 d)).sum := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    simp only [List.sum_cons, List.map_cons]
    have hd : d ≤ max 0 d := Int.le_max_right _ _
    omega

#print axioms small_multiple_zero
#print axioms mixed_zero
#print axioms evaluate_sub
#print axioms first_exit_cannot_carry
#print axioms evaluate_three_bound
#print axioms residue_window
#print axioms word_cut
#print axioms phase_budget
#print axioms phase_translate
#print axioms phase_inverse
#print axioms potential_telescope
#print axioms positive_contrib

end JumpRetention52
