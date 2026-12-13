import Std

/-! Finite rational block-shadow algebra for the fixed-y Tutte bound.
The analytic/combinatorial bridges (matroid exchange, generic linear forms,
Cohen--Macaulayness, and source identification) are not assumed as Lean theorems. -/
namespace TutteWeighted60

def geom (t : Rat) : Nat → Rat
  | 0 => 0
  | q+1 => 1 + t * geom t q

def block (t : Rat) (h : Nat → Rat) (i : Nat) : Nat → Rat
  | 0 => 0
  | q+1 => h i + t * block t h (i+1) q

def sumFirst (h : Nat → Rat) : Nat → Rat
  | 0 => 0
  | q+1 => sumFirst h q + h q

def totalWeight (t : Rat) (q : Nat → Nat) : Nat → Rat
  | 0 => 0
  | b+1 => totalWeight t q b + geom t (q b)

def totalBlock (t : Rat) (h : Nat → Rat) (q : Nat → Nat) : Nat → Rat
  | 0 => 0
  | b+1 => totalBlock t h q b + block t h b (q b)

theorem geom_nonneg (t : Rat) (ht : 0 ≤ t) (q : Nat) : 0 ≤ geom t q := by
  induction q with
  | zero => simp [geom]
  | succ q ih =>
    simp only [geom]
    have hm := Rat.mul_nonneg ht ih
    grind

theorem telescope (t : Rat) (f : Nat → Rat) (i q : Nat) :
    block t (fun j => f j - t * f (j+1)) i q = f i - (t^q) * f (i+q) := by
  induction q generalizing i with
  | zero => simp [block]; grind
  | succ q ih =>
    rw [block, ih]
    have hi : i + 1 + q = i + (q + 1) := by omega
    rw [hi, Rat.pow_succ]
    grind

theorem block_lower (t H : Rat) (h : Nat → Rat) (ht : 0 ≤ t)
    (i q : Nat) (hh : ∀ j, i ≤ j → j < i+q → H ≤ h j) :
    H * geom t q ≤ block t h i q := by
  induction q generalizing i with
  | zero => simp [geom, block]
  | succ q ih =>
    simp only [geom, block]
    have hs : H ≤ h i := hh i (by omega) (by omega)
    have hb := ih (i+1) (fun j hj hj' => hh j (by omega) (by omega))
    have hm := Rat.mul_le_mul_of_nonneg_left hb ht
    grind

theorem block_excess (t H : Rat) (h : Nat → Rat) (ht : 0 ≤ t)
    (i q : Nat) (hq : 0 < q)
    (hh : ∀ j, i < j → j < i+q → H ≤ h j) :
    h i + H * (geom t q - 1) ≤ block t h i q := by
  cases q with
  | zero => omega
  | succ q =>
    simp only [geom, block]
    have hb := block_lower t H h ht (i+1) q
      (fun j hj hj' => hh j (by omega) (by omega))
    have hm := Rat.mul_le_mul_of_nonneg_left hb ht
    grind

theorem aggregate_excess (t H : Rat) (h : Nat → Rat) (q : Nat → Nat)
    (ht : 0 ≤ t) (b : Nat)
    (hq : ∀ i, i < b → 0 < q i)
    (hh : ∀ i j, i < b → i < j → j < i + q i → H ≤ h j) :
    sumFirst h b + H * (totalWeight t q b - (b : Rat)) ≤ totalBlock t h q b := by
  induction b with
  | zero => simp [sumFirst, totalWeight, totalBlock]; grind
  | succ b ih =>
    simp only [sumFirst, totalWeight, totalBlock]
    have h1 := ih (fun i hi => hq i (by omega))
      (fun i j hi hj hj' => hh i j (by omega) hj hj')
    have h2 := block_excess t H h ht b (q b) (hq b (by omega))
      (fun j hj hj' => hh b j (by omega) hj hj')
    grind

theorem initial_sum_upper (h : Nat → Rat) (H : Rat) (b s : Nat) (hbs : b ≤ s)
    (hh : ∀ j, b ≤ j → j < s → h j ≤ H) :
    sumFirst h s ≤ sumFirst h b + H * ((s : Rat) - (b : Rat)) := by
  induction s with
  | zero => have : b = 0 := by omega
            subst b
            simp [sumFirst]; grind
  | succ s ih =>
    by_cases he : b = s+1
    · subst b
      simp; grind
    · have hbs' : b ≤ s := by omega
      have h1 := ih hbs' (fun j hj hj' => hh j hj (by omega))
      have h2 := hh s hbs' (by omega)
      simp only [sumFirst]
      grind

theorem fixed_parameter_shadow (t : Rat) (h : Nat → Rat) (q : Nat → Nat)
    (ht : 0 ≤ t) (b s : Nat) (hb : 0 < b) (hbs : b ≤ s)
    (hn : 0 ≤ h (b-1))
    (hq : ∀ i, i < b → 0 < q i ∧ i + q i ≤ b)
    (hmon : ∀ i j, i ≤ j → h j ≤ h i)
    (hw : (s : Rat) ≤ totalWeight t q b) :
    sumFirst h s ≤ totalBlock t h q b := by
  have ha := aggregate_excess t (h (b-1)) h q ht b
    (fun i hi => (hq i hi).1)
    (fun i j hi _ hj => hmon j (b-1) (by have := (hq i hi).2; omega))
  have hs := initial_sum_upper h (h (b-1)) b s hbs
    (fun j hj _ => hmon (b-1) j (by omega))
  have hd : (s : Rat) - (b : Rat) ≤ totalWeight t q b - (b : Rat) := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hd hn
  grind

-- A second check: descending finite difference yields monotone G = F - t F_shift.
theorem shadow_monotone_step (t a b c : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hab : b ≤ a) (_hbc : c ≤ b) (hd : b-c ≤ a-b) :
    b - t*c ≤ a - t*b := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hd ht
  have h2 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ a-b by grind)
  grind

theorem shadow_nonneg (t a b : Rat) (_ht : 0 ≤ t) (ht' : t ≤ 1)
    (hb : 0 ≤ b) (hab : b ≤ a) : 0 ≤ a-t*b := by
  have h := Rat.mul_le_mul_of_nonneg_right ht' hb
  grind

#print axioms telescope
#print axioms block_excess
#print axioms aggregate_excess
#print axioms initial_sum_upper
#print axioms fixed_parameter_shadow
#print axioms shadow_monotone_step
#print axioms shadow_nonneg
end TutteWeighted60
