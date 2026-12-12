import Std

namespace JacobiEndpoint114

def rise (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise a n * (a+n)

def fall (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => fall a n * (a-n)

def delta (f : Nat → Rat) (n : Nat) : Rat := f (n+1) - f n

def diffN (f : Nat → Rat) : Nat → Nat → Rat
  | 0 => f
  | k+1 => delta (diffN f k)

theorem rise_pos (a : Rat) (ha : 0 < a) (n : Nat) : 0 < rise a n := by
  induction n with
  | zero => change (0 : Rat) < 1; decide
  | succ n ih =>
    rw [rise]
    apply Rat.mul_pos ih
    grind

theorem ratio_step (a b : Rat) (ha : 0 < a) (k n : Nat) :
    rise b (n+1) / rise a (n+1+k) - rise b n / rise a (n+k) =
      (b-a-k) * (rise b n / rise a (n+(k+1))) := by
  have hn : n+1+k=n+k+1 := by omega
  have hk : n+(k+1)=n+k+1 := by omega
  rw [hn,hk]
  simp only [rise]
  have h : rise a (n+k) ≠ 0 := by have := rise_pos a ha (n+k); grind
  have h2 : a+((n+k : Nat) : Rat) ≠ 0 := by grind
  have h3 : rise a (n+k) * (a+((n+k : Nat) : Rat)) ≠ 0 := by grind
  have h4 := Rat.div_mul_cancel (a := rise b n * (b+(n : Rat))) h3
  have h5 := Rat.div_mul_cancel (a := rise b n) h
  have h6 := Rat.div_mul_cancel (a := rise b n) h3
  push_cast at *
  grind

theorem finite_difference (a b : Rat) (ha : 0<a) (k n : Nat) :
    diffN (fun j => rise b j / rise a j) k n =
      fall (b-a) k * (rise b n / rise a (n+k)) := by
  induction k generalizing n with
  | zero => simp [diffN,fall]
  | succ k ih =>
    rw [diffN,delta,ih (n+1),ih n,fall]
    have h := ratio_step a b ha k n
    grind

theorem fall_pos (c : Rat) (n : Nat) (h : ∀ j : Nat, j<n → (j : Rat)<c) :
    0 < fall c n := by
  induction n with
  | zero => change (0 : Rat) < 1; decide
  | succ n ih =>
    rw [fall]
    apply Rat.mul_pos (ih (by intro j hj; exact h j (by omega)))
    have := h n (by omega)
    grind

theorem fall_negative (c : Rat) (m : Nat) (h₁ : (m : Rat)<c) (h₂ : c<(m : Rat)+1) :
    fall c (m+2) < 0 := by
  have h : 0 < fall c (m+1) := by
    apply fall_pos
    intro j hj
    have hj' : j≤m := by omega
    have hj'' : (j : Rat) ≤ (m : Rat) := by exact_mod_cast hj'
    grind
  rw [fall]
  push_cast
  have hh : c-((m : Rat)+1)<0 := by grind
  have hm := Rat.mul_lt_mul_of_pos_left hh h
  grind

theorem endpoint_obstruction (a b : Rat) (ha : 0<a) (m : Nat)
    (h₁ : (m : Rat)<b-a) (h₂ : b-a<(m : Rat)+1) :
    diffN (fun j => rise b j / rise a j) (m+2) 0 < 0 := by
  rw [finite_difference a b ha]
  rw [Nat.zero_add]
  change fall (b-a) (m+2) * (1 / rise a (m+2)) < 0
  have hn := fall_negative (b-a) m h₁ h₂
  have hp := rise_pos a ha (m+2)
  have hi := (Rat.inv_pos).2 hp
  rw [Rat.div_def]
  simp only [Rat.one_mul]
  have hm := Rat.mul_lt_mul_of_pos_left hn hi
  grind

-- The coefficient functional of (X-1)^N, with coefficients in ascending order.
def evalCoeffs (f : Nat → Rat) : List Rat → Nat → Rat
  | [], _ => 0
  | c::cs, n => c*f n + evalCoeffs f cs (n+1)

def timesXSubOne : List Rat → List Rat
  | [] => []
  | c::cs => (-c)::go c cs
where
  go (prev : Rat) : List Rat → List Rat
    | [] => [prev]
    | c::cs => (prev-c)::go c cs

def shiftedPower : Nat → List Rat
  | 0 => [1]
  | n+1 => timesXSubOne (shiftedPower n)

theorem go_eval (f : Nat → Rat) (prev : Rat) (cs : List Rat) (n : Nat) :
    evalCoeffs f (timesXSubOne.go prev cs) n = prev*f n + evalCoeffs (delta f) cs n := by
  induction cs generalizing prev n with
  | nil => simp [timesXSubOne.go,evalCoeffs,Rat.add_zero]
  | cons c cs ih =>
    simp only [timesXSubOne.go, evalCoeffs, ih, delta]
    grind

theorem times_eval (f : Nat → Rat) (cs : List Rat) (n : Nat) :
    evalCoeffs f (timesXSubOne cs) n = evalCoeffs (delta f) cs n := by
  cases cs with
  | nil => rfl
  | cons c cs =>
    simp only [timesXSubOne,evalCoeffs,go_eval,delta]
    grind

theorem delta_commute (f : Nat → Rat) (k n : Nat) :
    diffN (delta f) k n = delta (diffN f k) n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    simp only [diffN,delta,ih]

theorem polynomial_difference (f : Nat → Rat) (k n : Nat) :
    evalCoeffs f (shiftedPower k) n = diffN f k n := by
  induction k generalizing f n with
  | zero => simp [shiftedPower, evalCoeffs, diffN, Rat.one_mul, Rat.add_zero]
  | succ k ih => rw [shiftedPower, times_eval, ih, delta_commute, diffN]

theorem polynomial_obstruction (a b : Rat) (ha : 0<a) (m : Nat)
    (h₁ : (m : Rat)<b-a) (h₂ : b-a<(m : Rat)+1) :
    evalCoeffs (fun j => rise b j / rise a j) (shiftedPower (m+2)) 0 < 0 := by
  rw [polynomial_difference]
  exact endpoint_obstruction a b ha m h₁ h₂

#print axioms rise_pos
#print axioms ratio_step
#print axioms finite_difference
#print axioms fall_pos
#print axioms fall_negative
#print axioms endpoint_obstruction
#print axioms go_eval
#print axioms times_eval
#print axioms delta_commute
#print axioms polynomial_difference
#print axioms polynomial_obstruction

end JacobiEndpoint114
