import Lean

namespace Full35715

def target (E F : Int) : Int := min (7*E+F-1) (E+7*F-1)

theorem common_top (E F A B : Int) (hE : 9 ≤ E) (hF : 25 ≤ F)
    (hA : 3*A=2*E) (hB : 5*B=4*F) : target E F ≤ A*B := by
  have hm := Int.mul_nonneg (show 0 ≤ A-6 by omega) (show 0 ≤ B-20 by omega)
  have he : (A-6)*(B-20)=A*B-20*A-6*B+120 := by grind
  have ht := Int.min_le_left (7*E+F-1) (E+7*F-1)
  unfold target
  omega

theorem separate_tops (E F A B : Int) (_hE : 9 ≤ E) (_hF : 25 ≤ F) (hA : 3*A=2*E) (hB : 5*B=4*F)
    : target E F ≤ 4*A+2*B+6*min A B := by
  unfold target
  by_cases hab : A ≤ B
  · rw [Int.min_eq_left hab]
    by_cases h : E ≤ F
    · have ht := Int.min_le_left (7*E+F-1) (E+7*F-1)
      omega
    · have ht := Int.min_le_right (7*E+F-1) (E+7*F-1)
      omega
  · rw [Int.min_eq_right (by omega : B ≤ A)]
    have ht := Int.min_le_right (7*E+F-1) (E+7*F-1)
    omega

theorem e_top_only (E F K payment : Int) (_hE : 9 ≤ E) (hF : 25 ≤ F)
    (hK : 5*K ≤ F) (hp1 : K-1 ≤ payment) (hp2 : 2*E ≤ payment)
    : target E F ≤ F-K+7*(E-1)+7+payment ∧
      target E F ≤ 7*(F-K)+(E-1)+7+payment ∧
      target E F ≤ 6*(F-K)+6*(E-1)+1 := by
  unfold target
  have hl := Int.min_le_left (7*E+F-1) (E+7*F-1)
  have hr := Int.min_le_right (7*E+F-1) (E+7*F-1)
  by_cases hef : E ≤ F <;> omega

theorem no_e_top_easy (E F H payment : Int) (_hE : 9 ≤ E) (hF : 25 ≤ F)
    (hH : 3*H ≤ E) (hp : H-1 ≤ payment)
    : target E F ≤ E-H+7*(F-1)+7+payment ∧
      target E F ≤ 6*(E-H)+6*(F-1)+1 := by
  unfold target
  have hl := Int.min_le_left (7*E+F-1) (E+7*F-1)
  have hr := Int.min_le_right (7*E+F-1) (E+7*F-1)
  by_cases hef : E ≤ F <;> omega

-- The outstanding allocation counts only a single low mode per F frequency.
-- These inequalities give two sufficient low-excess targets.
theorem deficit_caps (E F H : Int) (_hE : 0 ≤ E) (_hF : 0 ≤ F) (hH : 3*H ≤ E) :
    target E F - (7*(E-H)+F) ≤ 7*H-1 ∧
    target E F - (7*(E-H)+F) ≤ 4*F := by
  unfold target
  have hl := Int.min_le_left (7*E+F-1) (E+7*F-1)
  have hr := Int.min_le_right (7*E+F-1) (E+7*F-1)
  by_cases hef : E ≤ F <;> omega

-- For a cover witness which itself is the maximal interaction, its larger
-- F multiplicity pays both the conductor-cover charge and interaction charge.
theorem same_block_payment (A k : Int) (hA : 2 ≤ A) (hk : 4 ≤ k) :
    (6*A-1)+4*(A-1) ≤ (6*A-1)*k := by
  have hm := Int.mul_nonneg (show 0 ≤ 6*A-1 by omega) (show 0 ≤ k-4 by omega)
  have he : (6*A-1)*(k-4)=(6*A-1)*k-24*A+4 := by grind
  omega

-- Sum the covering charges across powers 3,...,H, respectively 9,...,H.
-- The geometric totient sum is supplied by the analytic proof (H-1/H-3).
theorem cover_c1 (H j A : Int) (hH : 9 ≤ H) (hj : 3*j ≤ H)
    (hA : 3*A=2*H) : 7*H-1 ≤ 6*(H-1)-j+4*(A-1) := by omega

theorem cover_c3 (H j A B : Int) (hH : 9 ≤ H) (hj : 3*j ≤ H)
    (hA : 3*A=2*H) (hB : 20 ≤ B) :
    7*H-1 ≤ B+6*(H-3)-(j-1)+4*(A-1) := by omega

theorem small_h_e_larger (E F : Int) (hgap : F+2 ≤ E) :
    target E F ≤ 7*(E-3)+F+15 := by
  unfold target
  have hr := Int.min_le_right (7*E+F-1) (E+7*F-1)
  omega

theorem small_h_swap (E F : Int) (hE : 9 ≤ E) (hgap : E+4 ≤ F) :
    target E F ≤ 7*E+F+1 ∧ target E F ≤ 7*F+E-23 ∧
    target E F ≤ 6*F+6*E-29 := by
  unfold target
  have hl := Int.min_le_left (7*E+F-1) (E+7*F-1)
  omega

-- A finite residue obstruction: 5^b - 3^a cannot equal 2 when a,b >= 2.
-- Supply the two period-6 residues; prove that no compatible parity exists.
theorem no_gap_two_residue (a b : Nat) (ha : a%6 < 6) (hb : b%6 < 6)
    (h9 : (5^(b%6) : Nat)%9=2)
    (h7 : (5^(b%6) : Nat)%7=(3^(a%6)+2)%7)
    (h8 : (5^(b%2) : Nat)%8=(3^(a%2)+2)%8) : False := by
  have hB : b%6=5 := by
    have hb' : b%6=0 ∨ b%6=1 ∨ b%6=2 ∨ b%6=3 ∨ b%6=4 ∨ b%6=5 := by omega
    rcases hb' with h|h|h|h|h|h <;> rw [h] at h9 <;> simp at h9 ⊢ <;> omega
  have hA : a%6=0 := by
    rw [hB] at h7
    have ha' : a%6=0 ∨ a%6=1 ∨ a%6=2 ∨ a%6=3 ∨ a%6=4 ∨ a%6=5 := by omega
    rcases ha' with h|h|h|h|h|h <;> rw [h] at h7 <;> simp at h7 ⊢ <;> omega
  have hbp : b%2=1 := by omega
  have hap : a%2=0 := by omega
  rw [hbp,hap] at h8
  simp at h8

-- Promote the residue incompatibility to the unbounded exponential equation.
theorem pow_mod_period (x m k n : Nat) (h : x^k % m = 1) :
    x^n % m = x^(n%k)%m := by
  calc
    x^n%m = x^(n%k+k*(n/k))%m := by rw [Nat.mod_add_div]
    _ = (x^(n%k)*(x^k)^(n/k))%m := by rw [Nat.pow_add, Nat.pow_mul]
    _ = (((x^(n%k))%m) * (((x^k)^(n/k))%m))%m := Nat.mul_mod _ _ _
    _ = x^(n%k)%m := by
      rw [Nat.pow_mod (x^k) (n/k) m, h]
      simp

theorem no_gap_two (a b : Nat) (ha : 2 ≤ a) (hh : 5^b = 3^a+2) : False := by
  have hdvd : 9 ∣ 3^a := Nat.pow_dvd_pow 3 ha
  have hdiv := Nat.dvd_iff_mod_eq_zero.mp hdvd
  have h9 : 5^b%9=2 := by rw [hh,Nat.add_mod,hdiv]
  have h9' := (pow_mod_period 5 9 6 b (by decide)).symm.trans h9
  have h7 : 5^b%7=(3^a+2)%7 := congrArg (fun n : Nat => n%7) hh
  rw [pow_mod_period 5 7 6 b (by decide), Nat.add_mod, pow_mod_period 3 7 6 a (by decide)] at h7
  have h7' : 5^(b%6)%7=(3^(a%6)+2)%7 := by
    rw [Nat.add_mod]; exact h7
  have h8 : 5^b%8=(3^a+2)%8 := congrArg (fun n : Nat => n%8) hh
  rw [pow_mod_period 5 8 2 b (by decide), Nat.add_mod, pow_mod_period 3 8 2 a (by decide)] at h8
  have h8' : 5^(b%2)%8=(3^(a%2)+2)%8 := by
    rw [Nat.add_mod]; exact h8
  exact no_gap_two_residue a b (by omega) (by omega) h9' h7' h8'

theorem three_times_exponent (j : Nat) (hj : 1 ≤ j) : 3*j ≤ 3^j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : j=0
    · subst j; decide
    · rw [Nat.pow_succ]
      have hm := Nat.mul_le_mul_right 3 (ih (by omega))
      omega

#print axioms common_top
#print axioms separate_tops
#print axioms e_top_only
#print axioms no_e_top_easy
#print axioms deficit_caps
#print axioms same_block_payment
#print axioms cover_c1
#print axioms cover_c3
#print axioms small_h_e_larger
#print axioms small_h_swap
#print axioms no_gap_two_residue
#print axioms pow_mod_period
#print axioms no_gap_two
#print axioms three_times_exponent

end Full35715
