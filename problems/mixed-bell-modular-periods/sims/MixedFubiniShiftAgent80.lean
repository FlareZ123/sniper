import MixedBellTransientAgent80

/-! Universal mixed-Fubini shift congruence, using the literal integer-weighted
Stirling sum.  No primality or factorial invertibility assumption. -/
namespace MixedFubiniShiftAgent80
open MixedBellTransientAgent80

abbrev Seq := Nat → Int

def sameSeq (q : Int) (f g : Seq) : Prop := ∀ j, same q (f j) (g j)

def step (a : Int) (f : Seq) : Seq := fun j => ((j:Int)-a)*f j+f (j+1)

theorem step_congr {q : Int} {f g : Seq} (h : sameSeq q f g) (a : Int) :
    sameSeq q (step a f) (step a g) := by
  intro j
  exact same_add (same_mul (same_rfl q ((j:Int)-a)) (h j)) (h (j+1))

theorem step_comm (a b : Int) (f : Seq) : step a (step b f) = step b (step a f) := by
  funext j
  simp only [step, Int.natCast_succ, Int.mul_add, ← Int.mul_assoc]
  rw [Int.mul_comm ((j:Int)-a) ((j:Int)-b)]
  simp only [Int.sub_mul, Int.add_mul, Int.one_mul]
  omega

def prod (a : Int) : Nat → Seq → Seq
  | 0, f => f
  | n+1, f => step a (prod (a+1) n f)

theorem prod_step (a b : Int) (n : Nat) (f : Seq) :
    prod a n (step b f) = step b (prod a n f) := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp only [prod, ih, step_comm a b]

theorem prod_append (a : Int) (n : Nat) (f : Seq) :
    prod a (n+1) f = prod a n (step (a+(n:Int)) f) := by
  induction n generalizing a with
  | zero => simp [prod]
  | succ n ih =>
    change step a (prod (a+1) (n+1) f) =
      step a (prod (a+1) n (step (a+((n+1:Nat):Int)) f))
    rw [ih (a+1), Int.natCast_succ, show a+1+(n:Int)=a+((n:Int)+1) by omega]

theorem prod_eval (j n : Nat) (f : Seq) : prod (j:Int) n f j = f (j+n) := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih =>
    simp only [prod, step, Int.sub_self, Int.zero_mul, Int.zero_add]
    rw [← Int.natCast_succ, ih, show j+1+n=j+(n+1) by omega]

theorem same_trans {q a b c : Int} (h : same q a b) (g : same q b c) : same q a c :=
  Eq.trans h g

theorem step_mod_period (q : Nat) (a : Int) (f : Seq) :
    sameSeq (q:Int) (step (a+(q:Int)) f) (step a f) := by
  intro j
  unfold step
  apply same_add _ (same_rfl _ _)
  apply same_mul _ (same_rfl _ _)
  apply same_of_dvd_sub
  refine ⟨-1, ?_⟩
  omega

theorem prod_move (q : Nat) (a : Int) (f : Seq) :
    sameSeq (q:Int) (prod (a+1) q f) (prod a q f) := by
  cases q with
  | zero => intro j; rfl
  | succ q =>
    rw [prod_append (a+1) q f, prod_step]
    change sameSeq ((q+1:Nat):Int) (step (a+1+(q:Int)) (prod (a+1) q f))
      (step a (prod (a+1) q f))
    rw [show a+1+(q:Int)=a+((q+1:Nat):Int) by simp; omega]
    exact step_mod_period (q+1) a _

theorem prod_start (q j : Nat) (f : Seq) :
    sameSeq (q:Int) (prod (j:Int) q f) (prod 0 q f) := by
  induction j with
  | zero => intro i; rfl
  | succ j ih =>
    intro i
    rw [Int.natCast_succ]
    exact same_trans (prod_move q (j:Int) f i) (ih i)

theorem prod_mod_shift (q : Nat) (f : Seq) :
    sameSeq (q:Int) (prod 0 q f) (fun j => f (j+q)) := by
  intro j
  have h := prod_start q j f j
  rw [prod_eval] at h
  exact h.symm

def iter : Nat → Seq → Seq
  | 0, f => f
  | n+1, f => step 0 (iter n f)

theorem iter_step (n : Nat) (a : Int) (f : Seq) :
    iter n (step a f) = step a (iter n f) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih, step_comm 0 a]

theorem iter_congr (n : Nat) {q : Int} {f g : Seq} (h : sameSeq q f g) :
    sameSeq q (iter n f) (iter n g) := by
  induction n with
  | zero => exact h
  | succ n ih => exact step_congr ih 0

def sequence (f : Seq) (n : Nat) : Int := iter n f 0

theorem sequence_stirling (f : Seq) (n : Nat) :
    sequence f n = sum (fun j => stirling n j*f j) (n+1) := by
  induction n generalizing f with
  | zero => simp [sequence, iter, sum, stirling]
  | succ n ih =>
    unfold sequence
    rw [iter, ← iter_step n 0 f]
    change sequence (step 0 f) n = _
    rw [ih, stirling_moment_recur]
    simp only [step, Int.sub_zero]

def seqStep (a : Int) (g : Seq) : Seq := fun n => g (n+1)-a*g n

def seqProd (a : Int) : Nat → Seq → Seq
  | 0, g => g
  | n+1, g => seqStep a (seqProd (a+1) n g)

theorem sequence_step (a : Int) (f : Seq) :
    sequence (step a f) = seqStep a (sequence f) := by
  funext n
  simp only [sequence, seqStep, iter_step, iter, step, Int.natCast_zero,
    Int.zero_sub, Int.neg_mul, Int.sub_zero, Int.zero_mul, Int.zero_add]
  omega

theorem sequence_prod (a : Int) (q : Nat) (f : Seq) :
    sequence (prod a q f) = seqProd a q (sequence f) := by
  induction q generalizing a with
  | zero => rfl
  | succ q ih => simp only [prod, seqProd, sequence_step, ih]

-- The coefficient equals j!/m! when j>=m, and zero otherwise.
def weight (m : Nat) : Nat → Int
  | 0 => if m=0 then 1 else 0
  | j+1 => if j+1=m then 1 else ((j:Int)+1)*weight m j

def rising (m : Nat) : Nat → Int
  | 0 => 1
  | k+1 => ((m:Int)+(k:Int)+1)*rising m k

theorem weight_low (m j : Nat) (h : j<m) : weight m j = 0 := by
  induction j with
  | zero => simp [weight, show m≠0 by omega]
  | succ j ih => simp [weight, show j+1≠m by omega, ih (by omega)]

theorem weight_self (m : Nat) : weight m m = 1 := by
  cases m with
  | zero => rfl
  | succ m => simp [weight]

theorem weight_rising (m k : Nat) : weight m (m+k) = rising m k := by
  induction k with
  | zero => simp [weight_self, rising]
  | succ k ih =>
    rw [show m+(k+1)=m+k+1 by omega, weight, ite_eq_right (by omega), ih, rising, Int.natCast_add]

-- Direct literal bridge: no division in a modular ring is used.
theorem weight_factorial_ratio (m k : Nat) :
    fact m * weight m (m+k) = fact (m+k) := by
  induction k with
  | zero => simp [weight_self]
  | succ k ih =>
    rw [show m+(k+1)=m+k+1 by omega, weight, ite_eq_right (by omega), fact]
    rw [← Int.mul_assoc, Int.mul_comm (fact m), Int.mul_assoc, ih]

-- Every complete crossed p-block contributes at least one factor p to the
-- integer factorial ratio.  This is the pole-valuation and transient bound.
theorem weight_block_dvd (p m j : Nat) (hm : m≤j) :
    (p:Int)^(j/p-m/p) ∣ weight m j := by
  obtain ⟨k,hk⟩ : ∃ k, j=m+k := ⟨j-m, by omega⟩
  subst j
  clear hm
  induction k with
  | zero => simp [weight_self]
  | succ k ih =>
    rw [show m+(k+1)=m+k+1 by omega, weight, ite_eq_right (by omega)]
    have hle : m/p ≤ (m+k)/p := Nat.div_le_div_right (by omega)
    rw [Nat.succ_div]
    by_cases h : p ∣ m+k+1
    · rw [ite_eq_left h, show (m+k)/p+1-m/p=((m+k)/p-m/p)+1 by omega, Int.pow_succ]
      obtain ⟨x,hx⟩ := ih
      obtain ⟨y,hy⟩ := h
      refine ⟨(y:Int)*x, ?_⟩
      have hy' : ((m+k:Nat):Int)+1 = (p:Int)*(y:Int) := by
        have hcast : ((m+k+1:Nat):Int) = ((p*y:Nat):Int) := congrArg (fun z : Nat => (z:Int)) hy
        simpa only [Int.natCast_add, Int.natCast_one, Int.natCast_mul] using hcast
      rw [hx, hy']
      ac_rfl
    · rw [ite_eq_right h, Nat.add_zero]
      exact Int.dvd_mul_of_dvd_right ih

theorem weight_shift_ge (q m : Nat) (hm : q≤m) (j : Nat) :
    same (q:Int) (weight m (j+q)) (weight (m-q) j) := by
  induction j with
  | zero =>
    by_cases h : m=q
    · subst m
      simp [weight_self, weight, same]
    · have hq : q<m := by omega
      have hm0 : m-q≠0 := by omega
      simp [weight_low m q hq, weight, hm0, same]
  | succ j ih =>
    rw [show j+1+q=j+q+1 by omega, weight, weight]
    by_cases h : j+q+1=m
    · have h' : j+1=m-q := by omega
      simp [h, h', same]
    · have h' : j+1≠m-q := by omega
      simp only [ite_eq_right h, ite_eq_right h']
      apply same_mul _ ih
      apply same_of_dvd_sub
      refine ⟨1, ?_⟩
      simp only [Int.natCast_add, Int.mul_one]
      omega

theorem weight_shift_lt (q m : Nat) (hm : m<q) (j : Nat) :
    same (q:Int) (weight m (j+q)) 0 := by
  induction j with
  | zero =>
    cases q with
    | zero => omega
    | succ q =>
      rw [Nat.zero_add]
      change same ((q+1:Nat):Int) (weight m (q+1)) 0
      rw [weight, ite_eq_right (by omega : q+1≠m)]
      apply same_zero_dvd
      exact ⟨weight m q, by simp [Int.natCast_succ]⟩
  | succ j ih =>
    rw [show j+1+q=j+q+1 by omega, weight, ite_eq_right (by omega)]
    have h := same_mul (same_rfl (q:Int) (((j+q:Nat):Int)+1)) ih
    simpa [Int.mul_zero] using h

-- Literal mixed Fubini number, from the source equation (10).
def mixed (n m : Nat) : Int := sum (fun j => stirling n j*weight m j) (n+1)

theorem mixed_sequence (m : Nat) : (fun n => mixed n m) = sequence (weight m) := by
  funext n
  exact (sequence_stirling (weight m) n).symm

theorem sequence_zero (n : Nat) : sequence (fun _ => 0) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold sequence at *
    rw [iter, ← iter_step n 0]
    have h : step 0 (fun _ => 0) = (fun _ => 0) := by funext j; simp [step]
    rw [h, ih]

/-- Source-normalized mixed Fubini number: the complete corrected recurrence
for every modulus q, including composite q, not just primes.  seqProd 0 q
is the product of q successive operators E-j for j=0,...,q-1. -/
theorem universal_shift (q m n : Nat) :
    same (q:Int) (seqProd 0 q (fun k => mixed k m) n)
      (if q≤m then mixed n (m-q) else 0) := by
  rw [mixed_sequence, ← sequence_prod]
  have hs := prod_mod_shift q (weight m)
  have h := iter_congr n hs 0
  change same (q:Int) (sequence (prod 0 q (weight m)) n)
      (sequence (fun j => weight m (j+q)) n) at h
  apply same_trans h
  by_cases hm : q≤m
  · rw [ite_eq_left hm]
    have hh := iter_congr n (weight_shift_ge q m hm) 0
    change same (q:Int) (sequence (fun j => weight m (j+q)) n) (sequence (weight (m-q)) n) at hh
    rw [← mixed_sequence] at hh
    exact hh
  · rw [ite_eq_right hm]
    have hh := iter_congr n (weight_shift_lt q m (by omega)) 0
    change same (q:Int) (sequence (fun j => weight m (j+q)) n) (sequence (fun _ => 0) n) at hh
    rw [sequence_zero] at hh
    exact hh

#print axioms prod_mod_shift
#print axioms weight_factorial_ratio
#print axioms weight_block_dvd
#print axioms universal_shift
end MixedFubiniShiftAgent80
