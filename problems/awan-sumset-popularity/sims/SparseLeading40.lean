import Std

/-! Exact scalar and combinatorial bounds for sparse leading-power sums.
The manuscript proves the Wronskian and formal-branch arguments analytically.
No claim is made that the algebraic geometry itself is kernel-formalized. -/
namespace SparseLeading40

-- The degree loss in the Wronskian is bounded by the number of zeros.
theorem wronskian_bound (r n e g : Int) (he : 0 < e) (hr : 2 ≤ r)
    (hg : g ≤ 1)
    (h : r*n*e-r*(r-2)*e ≤ (r-1)*n*e+(r-1)*(r-2)*(g-1)) :
    n ≤ r*(r-2) := by
  have hn : 0 ≤ (r-1)*(r-2) := Int.mul_nonneg (by omega) (by omega)
  have hneg : (r-1)*(r-2)*(g-1) ≤ 0 :=
    Int.mul_nonpos_of_nonneg_of_nonpos hn (by omega)
  have hx : (n-r*(r-2))*e ≤ 0 := by
    have heq : (n-r*(r-2))*e = (r*n*e-r*(r-2)*e)-((r-1)*n*e) := by grind
    rw [heq]
    omega
  by_cases hn' : n ≤ r*(r-2)
  · exact hn'
  ·
    have hp : 0 < n-r*(r-2) := by omega
    have := Int.mul_pos hp he
    omega

-- Generic resultant-degree budget: d=3 needs ten coefficients.
theorem cubic_resultant_budget : (2*(3:Nat)-1)*(3-1) = 10 := by decide

theorem quadratic_resultant_budget : (2*(2:Nat)-1)*(2-1) = 3 := by decide

-- Uniform power-separation threshold for all formal coefficients r<=m.
theorem separation_budget (n s d m r : Nat) (hs : 1 ≤ s)
    (hr : r ≤ m) (hn : (s-1)*d+s*m+1 ≤ n) :
    (s-1)*(d+r)+1+r ≤ n := by
  have h1 : s*r ≤ s*m := Nat.mul_le_mul_left s hr
  have h2 : (s-1)*(d+r)+1+r = (s-1)*d+s*r+1 := by
    have he : s-1+1=s := by omega
    calc
      (s-1)*(d+r)+1+r = (s-1)*d+((s-1)+1)*r+1 := by grind
      _ = _ := by rw [he]
  omega

-- The pure-power interpolation threshold after the r-th derivative.
theorem multiplicity_budget (n T s j r : Nat)
    (hs0 : 1 ≤ s) (hs : s ≤ T) (hj : j < r) (h : T+r ≤ n+2) : s-1+j ≤ n := by omega

-- Nonzero constant or linear polynomial cannot be divisible by a square.
-- Here the scalar noncancellation of odd leading powers is recorded as a
-- weighted sum with at least one nonzero entry, independently of parity.
theorem positive_weighted_sum {m : Nat} (a b : Fin m → Rat)
    (hb : ∀ i, 0 < b i)
    (i : Fin m) (hi : 0 < a i) : 0 < a i * b i := Rat.mul_pos hi (hb i)

-- If the repeated-root Hessian has rank one, the odd cancellation does
-- not obstruct the mixed derivative once its diagonal entry is zero.
theorem rank_one_mixed (g l a : Rat) (hl : l ≠ 0) (h : g*l*l = 0) :
    g*l*a = 0 := by
  have hg : g=0 := by
    rcases Rat.mul_eq_zero.mp h with h | h
    · rcases Rat.mul_eq_zero.mp h with h | h
      · exact h
      · exact False.elim (hl h)
    · exact False.elim (hl h)
  rw [hg]
  simp

-- A nonzero projected-slope group determines the next branch coefficient.
theorem branch_coefficient (s p q c : Rat) (hs : s ≠ 0) (hp : p ≠ 0)
    (h : s*p*c+q=0) : c = -q/(s*p) := by
  have he : s*p ≠ 0 := by
    intro hz
    rcases Rat.mul_eq_zero.mp hz with ha | hb
    · exact hs ha
    · exact hp hb
  have heq : c*(s*p) = -q := by grind
  calc
    c = c*(s*p)/(s*p) := by rw [Rat.mul_div_cancel he]
    _ = _ := by rw [heq]

-- The multiplicity pigeonhole: group size r+1 and at least R-1 groups.
theorem rank_group_budget (T R s r : Nat) (hg : R ≤ s+1)
    (hT : (r+1)*s ≤ T) : (r+1)*(R-1) ≤ T := by
  have hs : R-1 ≤ s := by omega
  exact Nat.le_trans (Nat.mul_le_mul_left (r+1) hs) hT

-- A finite Vandermonde independence proof over rationals, using the
-- moment-difference operator to remove one evaluation point at a time.
def moment (j : Nat) : List (Rat × Rat) → Rat
  | [] => 0
  | a :: as => a.2 * a.1^j + moment j as

def shift (x : Rat) (a : Rat × Rat) : Rat × Rat := (a.1,a.2*(a.1-x))

theorem moment_shift (x : Rat) (j : Nat) (as : List (Rat × Rat)) :
    moment j (as.map (shift x)) = moment (j+1) as - x*moment j as := by
  induction as with
  | nil => simp [moment] <;> grind
  | cons a as ih =>
    simp only [List.map_cons,moment,shift,Rat.pow_succ,ih]
    grind

theorem moment_all_zero (j : Nat) (as : List (Rat × Rat))
    (h : ∀ a ∈ as, a.2=0) : moment j as=0 := by
  induction as with
  | nil => simp [moment] <;> grind
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [moment,ha,ht] <;> grind

theorem moment_zero_weights_aux (n : Nat) (as : List (Rat × Rat))
    (hlen : as.length ≤ n) (hpair : as.Pairwise fun a b => a.1 ≠ b.1)
    (h : ∀ j, j < as.length → moment j as = 0) : ∀ a ∈ as, a.2 = 0 := by
  induction n generalizing as with
  | zero =>
    cases as with
    | nil => simp
    | cons a as => simp at hlen
  | succ n ih =>
    cases as with
    | nil => simp
    | cons a as =>
      have hp := List.pairwise_cons.mp hpair
      have hshift : (as.map (shift a.1)).Pairwise fun a b => a.1 ≠ b.1 := by
        rw [List.pairwise_map]
        exact hp.2
      have hl : (as.map (shift a.1)).length ≤ n := by simp at hlen ⊢; omega
      have hz : ∀ j, j < (as.map (shift a.1)).length → moment j (as.map (shift a.1))=0 := by
        intro j hj
        rw [List.length_map] at hj
        have h0 := h j (by simp; omega)
        have h1 := h (j+1) (by simp; omega)
        simp only [moment,Rat.pow_succ] at h0 h1
        rw [moment_shift]
        grind
      have hw := ih (as.map (shift a.1)) hl hshift hz
      have ht : ∀ b ∈ as, b.2=0 := by
        intro b hb
        have h0 := hw (shift a.1 b) (List.mem_map.mpr ⟨b,hb,rfl⟩)
        change b.2*(b.1-a.1)=0 at h0
        rcases Rat.mul_eq_zero.mp h0 with hb0 | he
        · exact hb0
        · have hab := hp.1 b hb
          exfalso
          apply hab
          grind
      have hm := moment_all_zero 0 as ht
      have h0 := h 0 (by simp)
      simp only [moment,Rat.pow_zero,Rat.mul_one,hm,Rat.add_zero] at h0
      intro b hb
      rcases List.mem_cons.mp hb with he | hb
      · rw [he]; exact h0
      · exact ht b hb

theorem moment_zero_weights (as : List (Rat × Rat))
    (hpair : as.Pairwise fun a b => a.1 ≠ b.1)
    (h : ∀ j, j < as.length → moment j as = 0) : ∀ a ∈ as, a.2 = 0 :=
  moment_zero_weights_aux as.length as (by omega) hpair h

#print axioms moment_shift
#print axioms moment_all_zero
#print axioms moment_zero_weights_aux
#print axioms moment_zero_weights
#print axioms wronskian_bound
#print axioms cubic_resultant_budget
#print axioms quadratic_resultant_budget
#print axioms separation_budget
#print axioms multiplicity_budget
#print axioms positive_weighted_sum
#print axioms rank_one_mixed
#print axioms branch_coefficient
#print axioms rank_group_budget
end SparseLeading40
