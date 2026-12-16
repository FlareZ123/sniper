import Std

namespace Li121

/-- row n means the source row n+1, j means exponent j+1. -/
def B : Nat → Nat → Nat
  | 0, j => if j = 0 then 1 else 0
  | n+1, 0 => 6 * B n 0
  | n+1, j+1 => (j+3)*(j+4)*(B n (j+1) + B n j)

def scaled (n j : Nat) : Nat := (j+2)*(j+3)*(j+4)*B n j

/-- The literal original recurrence after clearing denominators and multiplying all
source coefficients by 24. The k=1 boundary has no k=0 term. -/
def Source (a : Nat → Nat → Nat) : Prop :=
  a 0 0 = 24 ∧ (∀ j, a 0 (j+1) = 0) ∧
  (∀ n, a (n+1) 0 = 6 * a n 0) ∧
  (∀ n j, (j+2)*a (n+1) (j+1) =
    (j+2)*(j+3)*(j+4)*a n (j+1) +
    (j+3)*(j+4)*(j+5)*a n j)

theorem scaled_source : Source scaled := by
  refine ⟨by decide, ?_, ?_, ?_⟩
  · intro j; simp [scaled,B]
  · intro n; simp only [scaled,B]; ac_rfl
  · intro n j
    simp only [scaled,B,Nat.add_assoc,show 1+2=3 by decide,show 1+3=4 by decide,show 1+4=5 by decide]
    simp only [Nat.mul_add, Nat.add_mul]
    ac_rfl

/-- Source recurrence is uniquely determined for every row and exponent. -/
theorem unique_source (a b : Nat → Nat → Nat) (ha : Source a) (hb : Source b) : a = b := by
  funext n j
  induction n generalizing j with
  | zero =>
    cases j with
    | zero => exact ha.1.trans hb.1.symm
    | succ j => exact (ha.2.1 j).trans (hb.2.1 j).symm
  | succ n ih =>
    cases j with
    | zero => rw [ha.2.2.1 n, hb.2.2.1 n, ih]
    | succ j =>
      have h := (ha.2.2.2 n j).trans (by rw [ih (j+1), ih j, ← hb.2.2.2 n j])
      exact Nat.eq_of_mul_eq_mul_left (by omega) h

theorem exact_conjugation (a : Nat → Nat → Nat) (ha : Source a) : a = scaled :=
  unique_source a scaled ha scaled_source

theorem support (n j : Nat) (h : n < j) : B n j = 0 := by
  induction n generalizing j with
  | zero => simp [B, show j ≠ 0 by omega]
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j => simp [B, ih j (by omega), ih (j+1) (by omega)]

theorem leading_positive (n : Nat) : 0 < B n n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [B, support n (n+1) (by omega), Nat.zero_add]
    exact Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) ih

theorem first_positive (n : Nat) : 0 < B n 0 := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (by decide) ih

theorem source_degree (a : Nat → Nat → Nat) (ha : Source a) (n : Nat) :
    0 < a n n ∧ (∀ j, n < j → a n j = 0) ∧ 0 < a n 0 := by
  rw [exact_conjugation a ha]
  refine ⟨?_, ?_, ?_⟩
  · exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)) (leading_positive n)
  · intro j h; simp [scaled, support n j h]
  · exact Nat.mul_pos (by decide) (first_positive n)

/-- Unscaled rational coefficients: the source division is literal. -/
def coeff (n j : Nat) : Rat := (scaled n j : Rat) / 24

def SourceQ (a : Nat → Nat → Rat) : Prop :=
  a 0 0 = 1 ∧ (∀ j, a 0 (j+1) = 0) ∧
  (∀ n, a (n+1) 0 = 6 * a n 0) ∧
  (∀ n j, a (n+1) (j+1) =
    ((j+3 : Nat):Rat)*((j+4 : Nat):Rat)*a n (j+1) +
    (((j+3 : Nat):Rat)*((j+4 : Nat):Rat)*((j+5 : Nat):Rat) / ((j+2 : Nat):Rat))*a n j)

private theorem cast_nonzero (k : Nat) (h : k ≠ 0) : (k : Rat) ≠ 0 := by
  intro hk
  exact h (Rat.natCast_inj.mp (hk.trans (show (0:Rat) = ((0:Nat):Rat) by decide)))

private theorem cancelRat (a b k : Rat) (hk : k ≠ 0) (h : k*a = k*b) : a = b := by
  have h' := congrArg (fun x : Rat => k⁻¹*x) h
  simp only [← Rat.mul_assoc, Rat.inv_mul_cancel k hk, Rat.one_mul] at h'
  exact h'

private theorem rat_mul_left_comm (a b c : Rat) : a*(b*c)=b*(a*c) := by
  rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]

theorem coeff_source : SourceQ coeff := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [coeff, scaled_source.1, Rat.natCast_ofNat, Rat.div_def]
    exact Rat.mul_inv_cancel 24 (by decide)
  · intro j
    simp only [coeff, scaled_source.2.1 j, Rat.natCast_ofNat, Rat.div_def, Rat.zero_mul]
  · intro n
    have h := congrArg (fun x : Nat => (x : Rat) / 24) (scaled_source.2.2.1 n)
    simp only [Rat.natCast_mul, Rat.natCast_ofNat, Rat.div_def, Rat.mul_assoc] at h ⊢
    exact h
  · intro n j
    let k : Rat := ((j+2 : Nat):Rat)
    let p : Rat := ((j+3 : Nat):Rat)
    let q : Rat := ((j+4 : Nat):Rat)
    let w : Rat := ((j+5 : Nat):Rat)
    let a : Rat := (scaled n (j+1) : Rat)
    let b : Rat := (scaled n j : Rat)
    let c : Rat := (scaled (n+1) (j+1) : Rat)
    let r : Rat := (24:Rat)⁻¹
    have hk : k ≠ 0 := cast_nonzero _ (by omega)
    have h0 := congrArg (fun x : Nat => (x : Rat)) (scaled_source.2.2.2 n j)
    simp only [Rat.natCast_mul, Rat.natCast_add, Rat.natCast_ofNat] at h0
    have hh : k*c = k*p*q*a + p*q*w*b := by
      simpa only [k,p,q,w,a,b,c,Rat.natCast_add,Rat.natCast_ofNat] using h0
    change c / 24 = p*q*(a/24) + (p*q*w/k)*(b/24)
    simp only [Rat.div_def]
    change c*r = p*q*(a*r) + (p*q*w*k⁻¹)*(b*r)
    apply cancelRat _ _ k hk
    calc
      k*(c*r) = (k*c)*r := by rw [Rat.mul_assoc]
      _ = (k*p*q*a + p*q*w*b)*r := by rw [hh]
      _ = (k*p*q*a)*r + (p*q*w*b)*r := Rat.add_mul ..
      _ = k*(p*q*(a*r)) + k*((p*q*w*k⁻¹)*(b*r)) := by
        congr 1
        · simp only [Rat.mul_assoc]
        · symm
          calc
            _ = (k*k⁻¹)*((p*q*w*b)*r) := by simp only [Rat.mul_assoc, Rat.mul_comm, rat_mul_left_comm]
            _ = _ := by rw [Rat.mul_inv_cancel k hk, Rat.one_mul]
      _ = k*(p*q*(a*r) + (p*q*w*k⁻¹)*(b*r)) := (Rat.mul_add ..).symm

theorem unique_q (a b : Nat → Nat → Rat) (ha : SourceQ a) (hb : SourceQ b) : a = b := by
  funext n j
  induction n generalizing j with
  | zero =>
    cases j with
    | zero => exact ha.1.trans hb.1.symm
    | succ j => exact (ha.2.1 j).trans (hb.2.1 j).symm
  | succ n ih =>
    cases j with
    | zero => rw [ha.2.2.1 n, hb.2.2.1 n, ih]
    | succ j => rw [ha.2.2.2 n j,hb.2.2.2 n j,ih j,ih (j+1)]

theorem exact_source_q (a : Nat → Nat → Rat) (ha : SourceQ a) : a = coeff :=
  unique_q a coeff ha coeff_source

#print axioms exact_source_q
#print axioms coeff_source
#print axioms unique_q
#print axioms scaled_source
#print axioms unique_source
#print axioms exact_conjugation
#print axioms support
#print axioms leading_positive
#print axioms first_positive
#print axioms source_degree
end Li121
