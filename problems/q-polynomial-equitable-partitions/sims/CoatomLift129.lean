import Std.Tactic

namespace CoatomLift129

-- Only the discrete arithmetic core is formalized here. The graph/Fourier
-- and normalized cyclotomic residue transport are proved in the manuscript.

theorem pow3_not_div5 (k : Nat) : (3 : Int)^k % 5 ≠ 0 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Int.pow_succ, Int.mul_emod]
    have hl := Int.emod_nonneg ((3 : Int)^k) (by decide : (5 : Int) ≠ 0)
    have hu := Int.emod_lt_of_pos ((3 : Int)^k) (by decide : (0 : Int) < 5)
    have h3 : (3 : Int) % 5 = 3 := by decide
    rw [h3]
    omega

theorem bounded_digit_cancel (k : Nat) (x y : Int)
    (_hx : -3 ≤ x ∧ x ≤ 3) (_hy : -3 ≤ y ∧ y ≤ 3)
    (h : ((3 : Int)^k * (x-y)) % 5 = 0) : (x-y) % 5 = 0 := by
  rw [Int.mul_emod] at h
  have hl := Int.emod_nonneg ((3 : Int)^k) (by decide : (5 : Int) ≠ 0)
  have hu := Int.emod_lt_of_pos ((3 : Int)^k) (by decide : (0 : Int) < 5)
  have hn := pow3_not_div5 k
  have h_cases : (3 : Int)^k % 5 = 1 ∨ (3 : Int)^k % 5 = 2 ∨
      (3 : Int)^k % 5 = 3 ∨ (3 : Int)^k % 5 = 4 := by omega
  rcases h_cases with h1 | h2 | h3 | h4
  · rw [h1] at h; omega
  · rw [h2] at h; omega
  · rw [h3] at h; omega
  · rw [h4] at h; omega

theorem small_digit_tail_zero (e : Nat) (m : Nat → Int)
    (bound : ∀ s, -3 ≤ m s ∧ m s ≤ 3)
    (tail : m (e+1) = 0)
    (steps : ∀ s, 2 ≤ s → s ≤ e → ((3 : Int)^(s-1) * (m s-m (s+1))) % 5 = 0) :
    ∀ s, 2 ≤ s → s ≤ e+1 → m s = 0 := by
  have backwards : ∀ n : Nat, n ≤ e+1 → 2 ≤ e+1-n → m (e+1-n) = 0 := by
    intro n
    induction n with
    | zero => intro _ _; simpa using tail
    | succ n ih =>
      intro hn hs
      let s := e+1-(n+1)
      have hs2 : 2 ≤ s := hs
      have hsE : s ≤ e := by dsimp [s]; omega
      have heq : s+1 = e+1-n := by dsimp [s]; omega
      have hnext : m (s+1) = 0 := by rw [heq]; apply ih <;> omega
      have hdiv := bounded_digit_cancel (s-1) (m s) (m (s+1)) (bound s) (bound (s+1)) (steps s hs2 hsE)
      have hb := bound s
      rw [hnext] at hdiv
      have hz : m s = 0 := by omega
      exact hz
  intro s hs he
  have h := backwards (e+1-s) (by omega) (by omega)
  have heq : e+1-(e+1-s) = s := by omega
  rwa [heq] at h

-- At the adjacent top rank an AC diagonal or AA pair cannot occur:
-- the per-sheet jump bound is 16*p; on p=3 even AB is too large for trace.
theorem top_diagonal_exclusion (R p : Int) (hR : 7 ≤ R)
    (hp : p = 3 ∨ p = 5) : 16*p < 15*R := by omega

theorem top_three_AB_exclusion (R : Int) (hR : 7 ≤ R) : 32*3 < 15*R := by omega

theorem top_five_AB_exception (R : Int) (hR : R = 7 ∨ 11 ≤ R)
    (jump : 15*R ≤ 32*5) : R = 7 := by omega

theorem exceptional_S (S : Int) (small : -6 ≤ S ∧ S ≤ 6)
    (_nonzero : S ≠ 0) (mod5 : S % 5 = 0) (mod3 : S % 3 = 7 % 3) : S = -5 := by omega

theorem exception_CConly_impossible (m1 m2 : Int)
    (b1 : -3 ≤ m1 ∧ m1 ≤ 3) (b2 : -3 ≤ m2 ∧ m2 ≤ 3) :
    m1-m2 ≠ -10 := by omega

theorem pow3_high_div9 (k : Nat) : (9 : Int) ∣ (3 : Int)^(k+2) := by
  refine ⟨(3 : Int)^k, ?_⟩
  rw [Int.pow_succ, Int.pow_succ]
  omega

theorem exception_no_late_jump (s : Nat) (m m' : Int) (hs : 3 ≤ s) :
    (3 : Int)^(s-1)*(m-m') ≠ 12 ∧ (3 : Int)^(s-1)*(m-m') ≠ -12 := by
  have heq : s-1 = (s-3)+2 := by omega
  rw [heq]
  rcases pow3_high_div9 (s-3) with ⟨v,hv⟩
  rw [hv]
  have hf : 9*v*(m-m') = 9*(v*(m-m')) := by simp [Int.mul_assoc]
  rw [hf]
  omega

theorem exception_final_jump (m2 : Int) (hb : -3 ≤ m2 ∧ m2 ≤ 3) :
    3*m2 ≠ 12 := by omega

end CoatomLift129

#print axioms CoatomLift129.pow3_not_div5
#print axioms CoatomLift129.bounded_digit_cancel
#print axioms CoatomLift129.small_digit_tail_zero
#print axioms CoatomLift129.top_diagonal_exclusion
#print axioms CoatomLift129.top_three_AB_exclusion
#print axioms CoatomLift129.top_five_AB_exception
#print axioms CoatomLift129.exceptional_S
#print axioms CoatomLift129.exception_CConly_impossible
#print axioms CoatomLift129.pow3_high_div9
#print axioms CoatomLift129.exception_no_late_jump
#print axioms CoatomLift129.exception_final_jump
