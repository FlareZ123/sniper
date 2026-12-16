import Std

namespace JacobiBetaTail41

theorem cancel_right {a b c : Rat} (hc : c ≠ 0) (h : a*c=b*c) : a=b := by
  calc
    a = a*c/c := (Rat.mul_div_cancel hc).symm
    _ = b*c/c := congrArg (fun z : Rat => z/c) h
    _ = b := Rat.mul_div_cancel hc

-- Generalized falling and rising binomial coefficients. All denominators
-- are positive natural integers; the parameters are arbitrary rational.
def binom (b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => binom b n * (b-(n:Rat)) / ((n+1:Nat):Rat)

def rise (b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise b n * (b+((n+1:Nat):Rat)) / ((n+1:Nat):Rat)

-- A finite-difference table (j is the difference order, k the shift).
def table (b : Rat) : Nat → Nat → Rat
  | 0, k => rise b k
  | j+1,k => table b j k * (b-(j:Rat)) / ((k+j+1:Nat):Rat)

theorem table_at_zero (b : Rat) (j : Nat) : table b j 0 = binom b j := by
  induction j with
  | zero => rfl
  | succ j ih => simp [table,binom,ih]

-- Cross-multiplied adjacent-shift recurrence; no parameter division.
theorem table_shift (b : Rat) (j k : Nat) :
    table b j (k+1) * ((k+j+1:Nat):Rat) = table b j k * (b+((k+1:Nat):Rat)) := by
  induction j with
  | zero =>
    simp only [table, Nat.add_zero, rise]
    have h : ((k+1:Nat):Rat) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero k)
    exact Rat.div_mul_cancel h
  | succ j ih =>
    simp only [table]
    have h1 : ((k+j+1:Nat):Rat) ≠ 0 := by exact_mod_cast (show k+j+1 ≠ 0 by omega)
    have h2 : ((k+1+j+1:Nat):Rat) ≠ 0 := by exact_mod_cast (show k+1+j+1 ≠ 0 by omega)
    have he : ((k+(j+1)+1:Nat):Rat) = ((k+1+j+1:Nat):Rat) := by congr 1 <;> omega
    rw [he, Rat.div_mul_cancel h2]
    apply cancel_right h1
    have hc : table b j k * (b-(j:Rat)) / ((k+j+1:Nat):Rat) * ((k+j+1:Nat):Rat) = table b j k * (b-(j:Rat)) := Rat.div_mul_cancel h1
    grind

theorem table_diff (b : Rat) (j k : Nat) :
    table b j (k+1)-table b j k = table b (j+1) k := by
  have h1 : ((k+j+1:Nat):Rat) ≠ 0 := by exact_mod_cast (show k+j+1 ≠ 0 by omega)
  have hs := table_shift b j k
  change table b j (k+1)-table b j k = table b j k*(b-(j:Rat))/((k+j+1:Nat):Rat)
  apply cancel_right h1
  rw [Rat.div_mul_cancel h1]
  push_cast at hs ⊢
  grind

def shift (f : Nat → Rat) : Nat → Rat := fun k => f (k+1)
def diff (f : Nat → Rat) : Nat → Rat := fun k => f (k+1)-f k

-- Pascal recursions for the Bernstein and Newton evaluations. Equivalently
-- these are the two finite sums with ordinary binomial weights.
def bern (q : Rat) : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | n+1, f => (1-q)*bern q n f + q*bern q n (shift f)

def newton (q : Rat) : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | n+1, f => newton q n f + q*newton q n (shift f)

theorem bern_sub (q : Rat) (n : Nat) (f g : Nat → Rat) :
    bern q n (fun k => f k-g k) = bern q n f - bern q n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [bern]
    rw [ih f g]
    have he : shift (fun k => f k-g k) = (fun k => shift f k-shift g k) := rfl
    rw [he, ih (shift f) (shift g)]
    grind

theorem bern_step (q : Rat) (n : Nat) (f : Nat → Rat) :
    bern q (n+1) f = bern q n f + q*bern q n (diff f) := by
  change (1-q)*bern q n f+q*bern q n (shift f) = _
  have h := bern_sub q n (shift f) f
  change bern q n (diff f) = _ at h
  rw [h]
  grind

-- The exact Newton/Bernstein conversion for the generalized binomial table.
theorem bernstein_identity (b q : Rat) (n j : Nat) :
    bern q n (table b j) = newton q n (fun k => table b (j+k) 0) := by
  induction n generalizing j with
  | zero => simp [bern,newton]
  | succ n ih =>
    rw [bern_step]
    have hd : diff (table b j) = table b (j+1) := by
      funext k
      exact table_diff b j k
    rw [hd,ih j,ih (j+1)]
    simp only [newton]
    have he : (fun k => table b (j+1+k) 0) = shift (fun k => table b (j+k) 0) := by
      funext k
      unfold shift
      rw [show j+1+k=j+(k+1) by omega]
    rw [he]

theorem rise_pos (b : Rat) (hb : -1 < b) (k : Nat) : 0 < rise b k := by
  induction k with
  | zero => change (0:Rat)<1; decide
  | succ k ih =>
    have h : 0 < ((k+1:Nat):Rat) := by exact_mod_cast (Nat.succ_pos k)
    have hn : (0:Rat) ≤ (k:Rat) := Rat.natCast_nonneg
    have hb' : 0 < b+((k+1:Nat):Rat) := by push_cast; grind
    rw [rise, Rat.lt_div_iff h]
    have hp := Rat.mul_pos ih hb'
    simpa using hp

theorem bern_pos (q : Rat) (hq0 : 0 ≤ q) (hq1 : q < 1)
    (n : Nat) (f : Nat → Rat) (hf : ∀ k, 0 < f k) : 0 < bern q n f := by
  induction n generalizing f with
  | zero => exact hf 0
  | succ n ih =>
    have h1 : 0 < 1-q := by grind
    have hp := Rat.mul_pos h1 (ih f hf)
    have hs := ih (shift f) (fun k => hf (k+1))
    have hn := Rat.mul_nonneg hq0 (Rat.le_of_lt hs)
    rw [bern]
    grind

theorem generalized_binomial_positive (b q : Rat) (hb : -1 < b)
    (hq0 : 0 ≤ q) (hq1 : q < 1) (n : Nat) : 0 < newton q n (binom b) := by
  have h := bern_pos q hq0 hq1 n (table b 0) (rise_pos b hb)
  rw [bernstein_identity] at h
  simp only [Nat.zero_add,table_at_zero] at h
  exact h

#print axioms table_at_zero
#print axioms table_shift
#print axioms table_diff
#print axioms bernstein_identity
#print axioms generalized_binomial_positive
end JacobiBetaTail41
