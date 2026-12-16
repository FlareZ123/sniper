import Std

/-! Staircase leading-degree certificate for the rectangular moment pairing.
The analytic Gram derivative identifies the coefficient functions of the
pairing polynomials. This file checks the degree-count and triangular linear
independence core over Rat. The same algebra applies over R or C. It does not
formalize the analytic moment map or Sard's theorem. -/
namespace DPVRank142

def staircase (a : Nat) (N J T : Nat → Nat) (i : Nat) : Nat :=
  if i < a then N i + J i else N (a-1) + T (i-a+1)

theorem staircase_strict (a b : Nat) (N J T : Nat → Nat)
    (ha : 0 < a) (hb : 0 < b)
    (hN : ∀ i j, i < j → j < a → N i < N j)
    (hJ : ∀ i j, i ≤ j → j < a → J i ≤ J j)
    (hT : ∀ i j, i < j → j < b → T i < T j)
    (hjoin : J (a-1) = T 0) :
    ∀ i j, i < j → j < a+b-1 →
      staircase a N J T i < staircase a N J T j := by
  intro i j hij hj
  unfold staircase
  by_cases hjA : j < a
  · have hiA : i < a := by omega
    simp only [ite_eq_left hiA, ite_eq_left hjA]
    exact Nat.add_lt_add_of_lt_of_le (hN i j hij hjA) (hJ i j (by omega) hjA)
  · simp only [ite_eq_right hjA]
    by_cases hiA : i < a
    · simp only [ite_eq_left hiA]
      have hn : N i ≤ N (a-1) := by
        by_cases e : i = a-1
        · simp [e]
        · exact Nat.le_of_lt (hN i (a-1) (by omega) (by omega))
      have hj' : J i ≤ T 0 := by
        rw [← hjoin]
        exact hJ i (a-1) (by omega) (by omega)
      have ht : T 0 < T (j-a+1) := hT 0 (j-a+1) (by omega) (by omega)
      exact Nat.add_lt_add_of_le_of_lt hn (Nat.lt_of_le_of_lt hj' ht)
    · simp only [ite_eq_right hiA]
      exact Nat.add_lt_add_left (hT (i-a+1) (j-a+1) (by omega) (by omega)) _

-- A finite sum of scalar multiples of coefficient functions.
def lincomb (p : Nat → Nat → Rat) (c : Nat → Rat) : Nat → Nat → Rat
  | 0, _ => 0
  | n+1, d => lincomb p c n d + c n * p n d

theorem lincomb_above (p : Nat → Nat → Rat) (c : Nat → Rat) (n d : Nat)
    (h : ∀ i, i < n → p i d = 0) : lincomb p c n d = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [lincomb, ih (fun i hi => h i (by omega)), h n (by omega)]
    rw [Rat.mul_zero, Rat.add_zero]

theorem distinct_leading_degrees_independent
    (p : Nat → Nat → Rat) (D : Nat → Nat) (c : Nat → Rat) (n : Nat)
    (hD : ∀ i j, i < j → j < n → D i < D j)
    (hnz : ∀ i, i < n → p i (D i) ≠ 0)
    (hz : ∀ i d, i < n → D i < d → p i d = 0)
    (hzero : ∀ d, lincomb p c n d = 0) :
    ∀ i, i < n → c i = 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hp : lincomb p c n (D n) = 0 :=
      lincomb_above p c n (D n) (fun i hi => hz i (D n) (by omega) (hD i n hi (by omega)))
    have hh := hzero (D n)
    rw [lincomb, hp, Rat.zero_add] at hh
    have hc : c n = 0 := (Rat.mul_eq_zero.mp hh).resolve_right (hnz n (by omega))
    have hz' : ∀ d, lincomb p c n d = 0 := by
      intro d
      have he := hzero d
      rw [lincomb, hc, Rat.zero_mul, Rat.add_zero] at he
      exact he
    intro i hi
    by_cases e : i = n
    · simpa [e] using hc
    · exact ih (fun i j hij hj => hD i j hij (by omega))
        (fun i hi => hnz i (by omega)) (fun i d hi hd => hz i d (by omega) hd)
        hz' i (by omega)

theorem rectangular_rank_certificate (a b : Nat) (N J T : Nat → Nat)
    (p : Nat → Nat → Rat) (c : Nat → Rat)
    (ha : 0 < a) (hb : 0 < b)
    (hN : ∀ i j, i < j → j < a → N i < N j)
    (hJ : ∀ i j, i ≤ j → j < a → J i ≤ J j)
    (hT : ∀ i j, i < j → j < b → T i < T j)
    (hjoin : J (a-1) = T 0)
    (hnz : ∀ i, i < a+b-1 → p i (staircase a N J T i) ≠ 0)
    (hz : ∀ i d, i < a+b-1 → staircase a N J T i < d → p i d = 0)
    (hzero : ∀ d, lincomb p c (a+b-1) d = 0) :
    ∀ i, i < a+b-1 → c i = 0 :=
  distinct_leading_degrees_independent p (staircase a N J T) c (a+b-1)
    (staircase_strict a b N J T ha hb hN hJ hT hjoin) hnz hz hzero

theorem projected_higher_nullity_codim_two (q : Nat) (hq : 2 ≤ q) :
    3 ≤ q+q-1 ∧ 2 ≤ (q+q-1)-1 := by omega

#print axioms staircase_strict
#print axioms lincomb_above
#print axioms distinct_leading_degrees_independent
#print axioms rectangular_rank_certificate
#print axioms projected_higher_nullity_codim_two
end DPVRank142
