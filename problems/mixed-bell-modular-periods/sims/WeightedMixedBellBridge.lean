import Std

/-! Source-to-operator bridge for the normalized weighted mixed Bell numbers.
`translated l j k` is the coefficient of z^k in (l+z)^j by repeated multiplication.
`literal l n k` is the Stirling-weighted sum of these coefficients.
The recurrence is exactly the coefficient action of (l+z)(d/dz+1).
All results concern natural l, which suffices for every residue class. -/
namespace WeightedMixedBellBridge

def stirling : Nat → Nat → Nat
  | 0,k => if k=0 then 1 else 0
  | n+1,0 => 0
  | n+1,k+1 => (k+1)*stirling n (k+1)+stirling n k

def choose : Nat → Nat → Nat
  | 0,k => if k=0 then 1 else 0
  | n+1,0 => 1
  | n+1,k+1 => choose n (k+1)+choose n k

def translated (l : Nat) : Nat → Nat → Nat
  | 0,k => if k=0 then 1 else 0
  | j+1,0 => l * translated l j 0
  | j+1,k+1 => l*translated l j (k+1)+translated l j k

theorem stirling_high (n k : Nat) (h : n<k) : stirling n k = 0 := by
  induction n generalizing k with
  | zero => simp [stirling, show k≠0 by omega]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [stirling, ih k (by omega), ih (k+1) (by omega)]

theorem translated_high (l j k : Nat) (h : j<k) : translated l j k = 0 := by
  induction j generalizing k with
  | zero => simp [translated, show k≠0 by omega]
  | succ j ih =>
    cases k with
    | zero => omega
    | succ k => simp [translated, ih k (by omega), ih (k+1) (by omega)]

theorem choose_high (j k : Nat) (h : j<k) : choose j k = 0 := by
  induction j generalizing k with
  | zero => simp [choose, show k≠0 by omega]
  | succ j ih =>
    cases k with
    | zero => omega
    | succ k => simp [choose, ih k (by omega), ih (k+1) (by omega)]

theorem choose_zero (j : Nat) : choose j 0 = 1 := by cases j <;> rfl

theorem translated_choose (l j k : Nat) : translated l j k = choose j k * l^(j-k) := by
  induction j generalizing k with
  | zero => cases k <;> simp [translated, choose]
  | succ j ih =>
    cases k with
    | zero =>
      simp only [translated, choose, ih, Nat.sub_zero, choose_zero, Nat.one_mul, Nat.pow_succ]
      ac_rfl
    | succ k =>
      by_cases h : k<j
      · simp only [translated, choose, ih, Nat.succ_sub_succ_eq_sub]
        rw [show j-k = (j-(k+1))+1 by omega, Nat.pow_succ, Nat.add_mul]
        ac_rfl
      · by_cases he : k=j
        · subst k
          simp [translated, choose, ih, choose_high j (j+1) (by omega)]
        · have hh : j+1<k+1 := by omega
          rw [translated_high l (j+1) (k+1) hh, choose_high (j+1) (k+1) hh, Nat.zero_mul]

theorem translated_derivative (l j k : Nat) :
    j*translated l j k = k*translated l j k + l*(k+1)*translated l j (k+1) := by
  induction j generalizing k with
  | zero => cases k <;> simp [translated]
  | succ j ih =>
    cases k with
    | zero =>
      simp only [translated, Nat.zero_mul, Nat.zero_add, Nat.one_mul]
      calc
        (j+1)*(l*translated l j 0) = l*(j*translated l j 0)+l*translated l j 0 := by
          rw [Nat.add_mul, Nat.one_mul]; ac_rfl
        _ = l*(l*translated l j 1)+l*translated l j 0 := by simpa using congrArg (fun x => l*x+l*translated l j 0) (ih 0)
        _ = _ := by simp only [Nat.mul_add]; ac_rfl
    | succ k =>
      change (j+1)*(l*translated l j (k+1)+translated l j k) =
        (k+1)*(l*translated l j (k+1)+translated l j k)+l*(k+1+1)*(l*translated l j (k+1+1)+translated l j (k+1))
      calc
        _ = l*(j*translated l j (k+1)) + j*translated l j k + l*translated l j (k+1)+translated l j k := by
          simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul]; ac_rfl
        _ = l*((k+1)*translated l j (k+1)+l*(k+1+1)*translated l j (k+1+1)) +
          (k*translated l j k + l*(k+1)*translated l j (k+1)) + l*translated l j (k+1)+translated l j k := by rw [ih (k+1), ih k]
        _ = _ := by
          simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul]
          ac_rfl

def sumRange (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumRange f n + f n

theorem sumRange_congr (f g : Nat → Nat) (n : Nat) (h : ∀ i, i<n → f i=g i) :
    sumRange f n = sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumRange]; rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumRange_add (f g : Nat → Nat) (n : Nat) :
    sumRange (fun i => f i+g i) n = sumRange f n + sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumRange, ih]; ac_rfl

theorem sumRange_mul (c : Nat) (f : Nat → Nat) (n : Nat) :
    sumRange (fun i => c*f i) n = c*sumRange f n := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih => simp only [sumRange, ih, Nat.mul_add]

theorem sumRange_shift (f : Nat → Nat) (n : Nat) :
    sumRange f (n+1) = f 0 + sumRange (fun i => f (i+1)) n := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
    calc
      _ = sumRange f (n+1)+f (n+1) := rfl
      _ = _ := by rw [ih]; simp only [sumRange]; ac_rfl

def moment (n : Nat) (f : Nat → Nat) : Nat := sumRange (fun b => stirling n b*f b) (n+1)

theorem moment_recur (n : Nat) (f : Nat → Nat) :
    moment (n+1) f = moment n (fun b => b*f b+f (b+1)) := by
  unfold moment
  rw [sumRange_shift (fun b => stirling (n+1) b*f b) (n+1)]
  simp only [stirling, Nat.zero_mul, Nat.zero_add]
  rw [show (fun i => ((i+1)*stirling n (i+1)+stirling n i)*f (i+1)) = (fun i => (i+1)*stirling n (i+1)*f (i+1)+stirling n i*f (i+1)) by funext i; exact Nat.add_mul .., sumRange_add]
  have h : sumRange (fun i => (i+1)*stirling n (i+1)*f (i+1)) (n+1) =
      sumRange (fun i => i*stirling n i*f i) (n+1) := by
    have hh := sumRange_shift (fun i => i*stirling n i*f i) (n+1)
    simp only [Nat.zero_mul, Nat.zero_add] at hh
    rw [show sumRange (fun i => i*stirling n i*f i) (n+1+1) = sumRange (fun i => i*stirling n i*f i) (n+1) by
      simp only [sumRange, stirling_high n (n+1) (by omega), Nat.mul_zero, Nat.zero_mul, Nat.add_zero]] at hh
    exact hh.symm
  rw [h, ← sumRange_add]
  apply sumRange_congr
  intro i hi
  rw [Nat.mul_add]
  ac_rfl

def literal (l n k : Nat) : Nat := moment n (fun b => translated l b k)

theorem literal_formula (l n k : Nat) :
    literal l n k = sumRange (fun b => stirling n b*(choose b k*l^(b-k))) (n+1) := by
  unfold literal moment
  apply sumRange_congr
  intro i hi
  simp only [translated_choose]

theorem coefficient_zero (l b : Nat) :
    b*translated l b 0 + translated l (b+1) 0 = l*translated l b 0+l*translated l b 1 := by
  rw [translated_derivative l b 0]
  simp only [Nat.zero_mul, Nat.zero_add, Nat.mul_one, translated]
  ac_rfl

theorem coefficient_succ (l b k : Nat) :
    b*translated l b (k+1)+translated l (b+1) (k+1) =
    (l+k+1)*translated l b (k+1)+translated l b k+l*(k+2)*translated l b (k+2) := by
  rw [translated_derivative l b (k+1)]
  simp only [translated, Nat.add_mul, Nat.one_mul]
  ac_rfl

theorem literal_zero_step (l n : Nat) :
    literal l (n+1) 0 = l*literal l n 0+l*literal l n 1 := by
  unfold literal
  rw [moment_recur]
  unfold moment
  rw [← sumRange_mul, ← sumRange_mul, ← sumRange_add]
  apply sumRange_congr
  intro i hi
  dsimp only
  rw [coefficient_zero, Nat.mul_add]
  ac_rfl

theorem literal_succ_step (l n k : Nat) :
    literal l (n+1) (k+1) = (l+k+1)*literal l n (k+1)+literal l n k+l*(k+2)*literal l n (k+2) := by
  unfold literal
  rw [moment_recur]
  unfold moment
  rw [← sumRange_mul, ← sumRange_mul, ← sumRange_add, ← sumRange_add]
  apply sumRange_congr
  intro i hi
  dsimp only
  rw [coefficient_succ, Nat.mul_add, Nat.mul_add]
  ac_rfl

theorem literal_initial (l k : Nat) : literal l 0 k = if k=0 then 1 else 0 := by
  simp [literal, moment, sumRange, stirling, translated]

#print axioms literal_formula
#print axioms literal_zero_step
#print axioms literal_succ_step
#print axioms literal_initial
end WeightedMixedBellBridge
