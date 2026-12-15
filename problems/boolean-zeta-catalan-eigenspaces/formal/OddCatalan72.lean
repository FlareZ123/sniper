import Std

/- A72 independent kernel checks for the odd Boolean Catalan theorem.
   Literal characteristic-five homogeneous evaluation, not a finite-degree test. -/
namespace OddCatalan72

abbrev F5 := Fin 5

private theorem two_pow_four (k : Nat) : (2 : F5) ^ (4*k) = 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.mul_succ]
    change (2 : F5) ^ (4*k+1+1+1+1) = 1
    rw [Fin.pow_succ, Fin.pow_succ, Fin.pow_succ, Fin.pow_succ, ih]
    decide

theorem two_pow_residue_one (k : Nat) : (2 : F5) ^ (4*k+1) = 2 := by
  rw [Fin.pow_succ, two_pow_four]
  decide

theorem two_pow_residue_three (k : Nat) : (2 : F5) ^ (4*k+3) = 3 := by
  change (2 : F5) ^ (4*k+1+1+1) = 3
  rw [Fin.pow_succ, Fin.pow_succ, two_pow_residue_one]
  decide

private theorem four_pow_four (k : Nat) : (4 : F5) ^ (4*k) = 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.mul_succ]
    change (4 : F5) ^ (4*k+1+1+1+1) = 1
    rw [Fin.pow_succ, Fin.pow_succ, Fin.pow_succ, Fin.pow_succ, ih]
    decide

theorem four_pow_residue_one (k : Nat) : (4 : F5) ^ (4*k+1) = 4 := by
  rw [Fin.pow_succ, four_pow_four]
  decide

theorem four_pow_residue_three (k : Nat) : (4 : F5) ^ (4*k+3) = 4 := by
  change (4 : F5) ^ (4*k+1+1+1) = 4
  rw [Fin.pow_succ, Fin.pow_succ, four_pow_residue_one]
  decide

def HomogeneousEval (m : Nat) (f : F5 → F5 → F5) : Prop :=
  ∀ c x y, f (c*x) (c*y) = c^m * f x y

def ReversalEval (eps : F5) (f : F5 → F5 → F5) : Prop :=
  ∀ x y, f y x = eps * f x y

def ShearThree (f : F5 → F5 → F5) : Prop :=
  ∀ x y, f x (x+y) + f (x+y) y = 3 * f x y

def ResidueLane (m : Nat) (eps : F5) : Prop :=
  (∃ k, m=4*k+3 ∧ eps=1) ∨ (∃ k, m=4*k+1 ∧ eps=4)

private theorem add_gate : ∀ x y : F5, y+x=3*x → y=2*x := by decide
private theorem cancel_three : ∀ x : F5, 3*x=0 → x=0 := by decide
private theorem cancel_two : ∀ x : F5, 2*x=0 → x=0 := by decide
private theorem minus_fixed : ∀ x : F5, x=4*x → x=0 := by decide
private theorem plus_four : ∀ x y : F5, x+4*x=3*y → y=0 := by decide
private theorem minus_four : ∀ x y : F5, x=0 → x+4*(4*x)=3*y → y=0 := by decide
private theorem two_three_gate : ∀ x y : F5, x=3*y → 3*x=y → x=0 ∧ y=0 := by decide
private theorem add_zero5 : ∀ x : F5, x+0=x := by decide
private theorem zero_add5 : ∀ x : F5, 0+x=x := by decide
private theorem mul_zero5 : ∀ x : F5, x*0=0 := by decide
private theorem zero_mul5 : ∀ x : F5, 0*x=0 := by decide
private theorem plus_rev_four : ∀ x : F5, (1:F5)*x=x := by decide

/-- All six projective values vanish for every degree in the two residue/sign lanes.
    The hypotheses are the actual two shear substitutions and homogeneous scaling. -/
theorem six_projective_values
    (m : Nat) (eps : F5) (f : F5 → F5 → F5)
    (hl : ResidueLane m eps) (hh : HomogeneousEval m f)
    (hr : ReversalEval eps f) (he : ShearThree f) :
    f 1 0=0 ∧ f 1 1=0 ∧ f 1 2=0 ∧ f 1 3=0 ∧ f 1 4=0 ∧ f 0 1=0 := by
  have ha := he 1 0
  change f 1 1 + f 1 0 = 3 * f 1 0 at ha
  have h10 := add_gate _ _ ha
  have hpow4 : (4:F5)^m=4 := by
    rcases hl with ⟨k,hk,_⟩ | ⟨k,hk,_⟩
    · rw [hk]; exact four_pow_residue_three k
    · rw [hk]; exact four_pow_residue_one k
  have hpow2 : eps*(2:F5)^m=3 := by
    rcases hl with ⟨k,hk,hs⟩ | ⟨k,hk,hs⟩
    · rw [hk,hs,two_pow_residue_three]; decide
    · rw [hk,hs,two_pow_residue_one]; decide
  have hinf := hr 1 0
  have h04 := hh 4 0 1
  change f 0 4 = (4:F5)^m * f 0 1 at h04
  rw [hpow4,hinf] at h04
  have h14 := he 1 4
  change f 1 0 + f 0 4 = 3*f 1 4 at h14
  rw [h04] at h14
  have hz4 : f 1 4=0 := by
    rcases hl with ⟨_,_,hs⟩ | ⟨_,_,hs⟩
    · rw [hs,plus_rev_four] at h14
      exact plus_four _ _ h14
    · have hfixed := hr 1 1
      rw [hs] at hfixed
      have hz1 := minus_fixed _ hfixed
      have hz0 : f 1 0=0 := cancel_two _ (h10.symm.trans hz1)
      rw [hs] at h14
      exact minus_four _ _ hz0 h14
  have h21 := hh 2 1 3
  change f 2 1 = (2:F5)^m * f 1 3 at h21
  have h12 := hr 2 1
  rw [h21,← Fin.mul_assoc,hpow2] at h12
  have h32 := hh 3 1 4
  change f 3 2 = (3:F5)^m * f 1 4 at h32
  rw [hz4,mul_zero5] at h32
  have he2 := he 1 2
  change f 1 3 + f 3 2 = 3 * f 1 2 at he2
  rw [h32,add_zero5] at he2
  have ⟨hz2,hz3⟩ := two_three_gate _ _ h12 he2.symm
  have he1 := he 1 1
  change f 1 2 + f 2 1 = 3*f 1 1 at he1
  have hrev := hr 1 2
  rw [hrev,hz2,mul_zero5] at he1
  have hz1 := cancel_three _ he1.symm
  have hz0 := cancel_two _ (h10.symm.trans hz1)
  have hzi : f 0 1=0 := by rw [hinf,hz0,mul_zero5]
  exact ⟨hz0,hz1,hz2,hz3,hz4,hzi⟩

#print axioms six_projective_values

/- Literal Boolean incidence on a word with k ordered disjoint pairs and
   one singleton. PairWord k has exactly 2*k+1 Boolean coordinates. -/
inductive PairWord : Nat → Type
  | single (b : Bool) : PairWord 0
  | pair (a b : Bool) (tail : PairWord k) : PairWord (k+1)

def bitInc (a b : Bool) : Int :=
  if a && !b then 0 else 1

def incidence : {k : Nat} → PairWord k → PairWord k → Int
  | _, .single b, .single c => bitInc b c
  | _, .pair a b x, .pair c d y =>
      bitInc a c * bitInc b d * incidence x y

def sumWords : {k : Nat} → (PairWord k → Int) → Int
  | 0, f => f (.single false) + f (.single true)
  | k+1, f =>
      sumWords (fun w : PairWord k => f (.pair false false w)) +
      sumWords (fun w : PairWord k => f (.pair false true w)) +
      sumWords (fun w : PairWord k => f (.pair true false w)) +
      sumWords (fun w : PairWord k => f (.pair true true w))

def alt (a b : Bool) : Int :=
  if a == b then 0 else if a then -1 else 1

def pairedVector : {k : Nat} → PairWord k → Int
  | _, .single _ => 1
  | _, .pair a b w => alt a b * pairedVector w

def upperSingle : {k : Nat} → PairWord k → Int
  | _, .single b => if b then 1 else 2
  | _, .pair _ _ w => upperSingle w

def lowerSingle : {k : Nat} → PairWord k → Int
  | _, .single b => if b then 2 else 1
  | _, .pair _ _ w => lowerSingle w

theorem sumWords_factor (k : Nat) (c : Int) (f : PairWord k → Int) :
    sumWords (fun w => c * f w) = c * sumWords f := by
  induction k with
  | zero => simp [sumWords, Int.mul_add]
  | succ k ih => simp [sumWords, ih, Int.mul_add]

theorem sumWords_add (k : Nat) (f g : PairWord k → Int) :
    sumWords (fun w => f w + g w) = sumWords f + sumWords g := by
  induction k with
  | zero => simp [sumWords]; omega
  | succ k ih => simp [sumWords, ih]; omega

private theorem factor4 (a b c d : Int) : (a*b)*(c*d) = (a*c)*(b*d) := by
  ac_rfl

theorem upper_action {k : Nat} (w : PairWord k) :
    sumWords (fun v => incidence w v * pairedVector v) =
    upperSingle w * pairedVector w := by
  induction w with
  | single b => cases b <;> decide
  | @pair k a b w ih =>
    simp only [sumWords, incidence, pairedVector, upperSingle]
    simp only [factor4, sumWords_factor, ih]
    cases a <;> cases b <;> simp [bitInc,alt,Int.mul_neg] <;> omega

theorem lower_action {k : Nat} (w : PairWord k) :
    sumWords (fun v => incidence v w * pairedVector v) =
    lowerSingle w * pairedVector w := by
  induction w with
  | single b => cases b <;> decide
  | @pair k a b w ih =>
    simp only [sumWords, incidence, pairedVector, lowerSingle]
    simp only [factor4, sumWords_factor, ih]
    cases a <;> cases b <;> simp [bitInc,alt,Int.mul_neg] <;> omega

theorem single_sum {k : Nat} (w : PairWord k) :
    upperSingle w + lowerSingle w = 3 := by
  induction w with
  | single b => cases b <;> decide
  | pair a b w ih => exact ih

/-- Literal inclusion-comparability matrix, diagonal counted twice.
    For every number of pairs, the alternating-pair/singleton vector
    is in the three eigenspace. Coordinates can be permuted to any matching. -/
theorem boolean_incidence_three {k : Nat} (w : PairWord k) :
    sumWords (fun v => (incidence w v + incidence v w) * pairedVector v) =
    3 * pairedVector w := by
  simp only [Int.add_mul, sumWords_add, upper_action, lower_action]
  rw [← Int.add_mul, single_sum]

#print axioms upper_action
#print axioms lower_action
#print axioms boolean_incidence_three

end OddCatalan72
