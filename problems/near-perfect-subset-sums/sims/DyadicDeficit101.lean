import Std

namespace DyadicDeficit101

-- The polynomial part of a residue decomposition can contribute only at the
-- central baseline index; the primitive baseline is anti-reciprocal there.
theorem unique_residual_degree (h k j i : Nat) (hh : 1 < h)
    (hi : i ≤ 2*h-2) (he : h*j+i=h*k+h-1) : j=k ∧ i=h-1 := by
  by_cases hj : j<k
  · have hm := Nat.mul_le_mul_left h (show j+1≤k by omega)
    rw [Nat.mul_add,Nat.mul_one] at hm
    omega
  by_cases hk : k<j
  · have hm := Nat.mul_le_mul_left h (show k+1≤j by omega)
    rw [Nat.mul_add,Nat.mul_one] at hm
    omega
  have hkj : j=k := by omega
  subst j
  omega

theorem anti_reciprocal_central (a : Int) (h : a = -a) : a = 0 := by omega

-- First-order product modulo the square of a uniform small parameter.
-- This is the integer analogue of the local cyclotomic residue argument.
def shiftedProd (P : Int) : List Int → Int
  | [] => 1
  | a::xs => (1+P*a)*shiftedProd P xs

theorem first_order_product (P : Int) (xs : List Int) :
    ∃ q : Int, shiftedProd P xs = 1+P*xs.sum+P*P*q := by
  induction xs with
  | nil => exact ⟨0, by simp [shiftedProd]⟩
  | cons a xs ih =>
    obtain ⟨q,hq⟩ := ih
    refine ⟨q+a*xs.sum+P*a*q, ?_⟩
    rw [shiftedProd,hq,List.sum_cons]
    simp only [Int.mul_add,Int.add_mul,Int.one_mul,Int.mul_one]
    ac_rfl

theorem odd_sum (xs : List Int) (h : ∀ a ∈ xs, a%2=1) :
    xs.sum%2 = (xs.length : Int)%2 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    rw [List.sum_cons,List.length_cons,Int.natCast_succ]
    rw [Int.add_emod,ha,hs,Int.add_emod]
    omega

theorem odd_product_nonidentity (P : Int) (xs : List Int)
    (hP : P ≠ 0) (hE : P%2=0) (hL : (xs.length : Int)%2=1)
    (h : ∀ a ∈ xs, a%2=1) : shiftedProd P xs ≠ 1 := by
  intro he
  obtain ⟨q,hq⟩ := first_order_product P xs
  have hs := odd_sum xs h
  have hz : P*(xs.sum+P*q)=0 := by
    rw [Int.mul_add,←Int.mul_assoc]
    omega
  have hx : xs.sum+P*q=0 := by
    rcases Int.mul_eq_zero.mp hz with h0|h0
    · contradiction
    · exact h0
  have hm := congrArg (fun x : Int => x%2) hx
  simp only [Int.add_emod,Int.mul_emod,hE,Int.zero_mul,Int.zero_emod,
    Int.add_zero,Int.emod_emod] at hm
  omega

-- Pascal coefficients: necessary binomial parity conditions for a single
-- concentrated deficit. No imported binomial implementation is assumed.
def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)

theorem choose_zero (n : Nat) : choose n 0=1 := by cases n <;> rfl

theorem choose_one (n : Nat) : choose n 1=n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose,choose_zero,ih,Nat.add_comm]

theorem choose_two_mod_four (n : Nat) :
    choose n 2 % 2 = if n%4=2 ∨ n%4=3 then 1 else 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [choose,choose_one,Nat.add_mod,ih]
    split <;> rename_i h <;> split <;> rename_i h' <;> omega

theorem no_deficit_one (e : Nat) : ¬ (choose e 0%2=0) := by simp [choose_zero]

theorem no_deficit_two (e : Nat) : ¬ (choose e 1%2=0 ∧ choose e 0%2=0) := by
  simp [choose_zero]

theorem deficit_three_opposite_multiple_four (e : Nat)
    (h1 : choose e 2%2=0) (h2 : choose e 1%2=0) : e%4=0 := by
  rw [choose_one] at h2
  rw [choose_two_mod_four] at h1
  split at h1 <;> omega

-- Box classification: all pairs of upper cells obey the lower bound iff the
-- high count belongs to the displayed interval. Optional normalization.
theorem box_iff (n c L : Nat) (hc : c≤n) :
    (L≤c ∧ L≤n-c) ↔ (L≤c ∧ c≤n-L ∧ L≤n) := by omega

theorem normalized_box_iff (n c L : Nat) (hc : c≤n) :
    (L≤c ∧ L≤n-c ∧ c≤n/2) ↔ (L≤c ∧ c≤min (n-L) (n/2) ∧ L≤n) := by omega

#print axioms unique_residual_degree
#print axioms anti_reciprocal_central
#print axioms first_order_product
#print axioms odd_sum
#print axioms odd_product_nonidentity
#print axioms choose_zero
#print axioms choose_one
#print axioms choose_two_mod_four
#print axioms no_deficit_one
#print axioms no_deficit_two
#print axioms deficit_three_opposite_multiple_four
#print axioms box_iff
#print axioms normalized_box_iff
end DyadicDeficit101
