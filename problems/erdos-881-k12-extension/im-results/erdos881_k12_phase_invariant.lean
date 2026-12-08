import Std

/-!
# Order-12 phase/stage invariant distinction

The BEL one-phase lemma has 11 slots, whereas the later obstruction has 13
slots. This file formalizes that the 13-slot condition alone does not imply
the 11-slot phase condition. Lists are used as finite multiset encodings.
-/
namespace Erdos881K12

def PhaseForbFree (H Ta G : List Nat) : Prop :=
  ∀ s : List Nat, s ≠ [] → (∀ x, x ∈ s → x ∈ G) →
    (s.length < 11 → s.sum ∉ Ta) ∧ (s.length = 11 → s.sum ∉ H)

def StageForbFree (H Ta G : List Nat) : Prop :=
  ∀ s : List Nat, s ≠ [] → (∀ x, x ∈ s → x ∈ G) →
    (s.length < 13 → s.sum ∉ Ta) ∧ (s.length = 13 → s.sum ∉ H)

theorem singleton_sum_eq_length (s : List Nat)
    (h : ∀ x, x ∈ s → x = 1) : s.sum = s.length := by
  induction s with
  | nil => simp
  | cons a t ih =>
      have ha : a = 1 := h a (by simp)
      have ht : ∀ x, x ∈ t → x = 1 := by
        intro x hx
        exact h x (by simp [hx])
      simp [ha, ih ht]
      omega

theorem stage_forbids_not_phase_counterexample :
    ∃ H Ta G : List Nat, StageForbFree H Ta G ∧ ¬ PhaseForbFree H Ta G := by
  refine ⟨[11], [], [1], ?_, ?_⟩
  · intro s hs hmem
    constructor
    · intro _
      simp
    · intro hlen
      have hsum : s.sum = s.length := singleton_sum_eq_length s (by
        intro x hx
        have hxG := hmem x hx
        simpa using hxG)
      have : s.sum = 13 := by omega
      simp [this]
  · intro hphase
    let s : List Nat := List.replicate 11 1
    have hs : s ≠ [] := by simp [s]
    have hmem : ∀ x, x ∈ s → x ∈ [1] := by simp [s]
    have hlen : s.length = 11 := by simp [s]
    have hsum : s.sum = 11 := by simp [s]
    have hnot := (hphase s hs hmem).2 hlen
    exact hnot (by simp [hsum])

/-- A constant coefficient on eleven slots with total eleven is exactly one. -/
theorem constant_eleven_coefficients (c : Nat) (h : 11 * c = 11) : c = 1 := by
  omega

/-- A selected slot plus at most nine further occurrences cannot be constant
    across all eleven row labels. -/
theorem pt_constant_vector_impossible (c total : Nat)
    (hselected : 1 ≤ total) (hslots : total ≤ 10)
    (hconstant : 11 * c = total) : False := by
  omega

/-- A nonconstant row-count vector gives a nonzero two-coordinate minor. -/
theorem bel_two_coordinate_minor (a b : Nat) (h : a ≠ b) :
    (1 : Int) * b - (1 : Int) * a ≠ 0 := by
  intro hz
  have hab : (b : Int) = (a : Int) := by omega
  exact h (Int.ofNat.inj hab).symm


/-- Sum of at most L-bounded entries is at most length times L. -/
theorem sum_le_length_mul (s : List Nat) (L : Nat)
    (h : ∀ x, x ∈ s → x ≤ L) : s.sum ≤ s.length * L := by
  induction s with
  | nil => simp
  | cons a t ih =>
      have ha : a ≤ L := h a (by simp)
      have ht : ∀ x, x ∈ t → x ≤ L := by
        intro x hx
        exact h x (by simp [hx])
      have htail := ih ht
      have hsum : a + t.sum ≤ L + t.length * L := Nat.add_le_add ha htail
      simpa [List.sum_cons, List.length_cons, Nat.add_mul,
        Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hsum

/-- A range gap alone implies the 11-slot BEL invariant. -/
theorem phase_forbfree_of_gap (H Ta G : List Nat) (L : Nat)
    (hG : ∀ x, x ∈ G → x ≤ L)
    (hHGap : ∀ y, y ∈ H → 11 * L < y)
    (hTaGap : ∀ y, y ∈ Ta → 10 * L < y) :
    PhaseForbFree H Ta G := by
  intro s hs hmem
  have hsum := sum_le_length_mul s L (by
    intro x hx
    exact hG x (hmem x hx))
  constructor
  · intro hlen
    have hcard : s.length ≤ 10 := by omega
    have hmul := Nat.mul_le_mul_right L hcard
    have hmul' : s.length * L ≤ 10 * L := by
      simpa [Nat.mul_comm] using hmul
    have hupper : s.sum ≤ 10 * L := Nat.le_trans hsum hmul'
    intro hbad
    have hgap := hTaGap s.sum hbad
    omega
  · intro hlen
    have hmul : s.length * L = 11 * L := by
      have := congrArg (fun n => n * L) hlen
      simpa [Nat.mul_comm] using this
    have hupper : s.sum ≤ 11 * L := by
      rw [← hmul]
      exact hsum
    intro hbad
    have hgap := hHGap s.sum hbad
    omega

/-- If two old terms (each at most v) complete Q*y to Q*64L+b,
    then y is strictly larger than 11L whenever v<L. -/
theorem pair_completion_gt_11 (Q L v b y c1 c2 : Nat)
    (hQ : 1 ≤ Q) (hLv : v < L)
    (hc1 : c1 ≤ v) (hc2 : c2 ≤ v)
    (hEq : Q * y + c1 + c2 = Q * (64 * L) + b) :
    11 * L < y := by
  by_cases hlt : 11 * L < y
  · exact hlt
  · have hy : y ≤ 11 * L := by omega
    have hQy : Q * y ≤ Q * (11 * L) := Nat.mul_le_mul_left Q hy
    have hQL : L ≤ Q * L := by
      have h := Nat.mul_le_mul_right L hQ
      simpa using h
    have hbase : Q * (64 * L) = 64 * (Q * L) := by
      simp [Nat.mul_assoc, Nat.mul_comm]
    have hupper : Q * (11 * L) = 11 * (Q * L) := by
      simp [Nat.mul_assoc, Nat.mul_comm]
    have hpair : c1 + c2 ≤ 2 * v := by omega
    rw [hbase] at hEq
    rw [hupper] at hQy
    have hlarge : 2 * v < 53 * (Q * L) := by
      have hv : v < Q * L := by omega
      omega
    omega

/-- A completion by at most thirteen old terms lies above 10L. -/
theorem old_completion_gt_10 (Q L v b y t : Nat)
    (hQ : 1 ≤ Q) (hLv : v < L)
    (ht : t ≤ 13 * v)
    (hEq : Q * y + t = Q * (64 * L) + b) :
    10 * L < y := by
  by_cases hlt : 10 * L < y
  · exact hlt
  · have hy : y ≤ 10 * L := by omega
    have hQy : Q * y ≤ Q * (10 * L) := Nat.mul_le_mul_left Q hy
    have hQL : L ≤ Q * L := by
      have h := Nat.mul_le_mul_right L hQ
      simpa using h
    have hbase : Q * (64 * L) = 64 * (Q * L) := by
      simp [Nat.mul_assoc, Nat.mul_comm]
    have hupper : Q * (10 * L) = 10 * (Q * L) := by
      simp [Nat.mul_assoc, Nat.mul_comm]
    rw [hbase] at hEq
    rw [hupper] at hQy
    have hlarge : 13 * v < 54 * (Q * L) := by
      have hv : v < Q * L := by omega
      omega
    omega

/-- Special residue-trap bridge: H is made from two old terms and Ta from
    at most thirteen old terms. The first-level quotient block G is bounded
    by L, so the 11-slot phase invariant holds although the generic 13-slot
    predicate does not imply it. -/
theorem special_stage_phase_bridge
    (H Ta G : List Nat) (Q L v b : Nat)
    (hQ : 1 ≤ Q) (hLv : v < L)
    (hG : ∀ x, x ∈ G → x ≤ L)
    (hH : ∀ y, y ∈ H → ∃ c1 c2, c1 ≤ v ∧ c2 ≤ v ∧
      Q * y + c1 + c2 = Q * (64 * L) + b)
    (hTa : ∀ y, y ∈ Ta → ∃ t, t ≤ 13 * v ∧
      Q * y + t = Q * (64 * L) + b) :
    PhaseForbFree H Ta G := by
  apply phase_forbfree_of_gap H Ta G L hG
  · intro y hy
    obtain ⟨c1, c2, hc1, hc2, heq⟩ := hH y hy
    exact pair_completion_gt_11 Q L v b y c1 c2 hQ hLv hc1 hc2 heq
  · intro y hy
    obtain ⟨t, ht, heq⟩ := hTa y hy
    exact old_completion_gt_10 Q L v b y t hQ hLv ht heq

/-- The first-run block and old stage state fit within K=nu^13. -/
theorem bel_old_size_from_stage_bounds (nu O X1 : Nat)
    (hnu : 2 ≤ nu) (hO : O ≤ nu ^ 8)
    (hX : 8192 * X1 ≤ 1600 * nu ^ 13) :
    O + X1 ≤ nu ^ 13 := by
  have hnu5 : 32 ≤ nu ^ 5 := by
    have h2 : (2 : Nat) ^ 5 = 32 := by decide
    calc
      32 = 2 ^ 5 := h2.symm
      _ ≤ nu ^ 5 := Nat.pow_le_pow_left (by omega : 2 ≤ nu) 5
  have hO32 : 32 * O ≤ nu ^ 13 := by
    have h1 := Nat.mul_le_mul_left 32 hO
    have h2 : 32 * nu ^ 8 ≤ nu ^ 13 := by
      have hm := Nat.mul_le_mul_right (nu ^ 8) hnu5
      have hpow : nu ^ 5 * nu ^ 8 = nu ^ 13 := by
        rw [← Nat.pow_add]
      calc
        32 * nu ^ 8 ≤ nu ^ 5 * nu ^ 8 := by simpa [Nat.mul_comm] using hm
        _ = nu ^ 13 := hpow
    exact Nat.le_trans h1 h2
  have hX5 : 5 * X1 ≤ nu ^ 13 := by
    have h1 := Nat.mul_le_mul_left 5 hX
    have h2 : 5 * (1600 * nu ^ 13) ≤ 8192 * nu ^ 13 := by omega
    have h3 := Nat.le_trans h1 h2
    omega
  have hO160 : 160 * O ≤ 5 * nu ^ 13 := by
    have h := Nat.mul_le_mul_left 5 hO32
    omega
  have hX160 : 160 * X1 ≤ 32 * nu ^ 13 := by
    have h := Nat.mul_le_mul_left 32 hX5
    omega
  have hsum : 160 * (O + X1) ≤ 160 * nu ^ 13 := by
    have h := Nat.add_le_add hO160 hX160
    rw [Nat.mul_add]
    omega
  omega

/-- Starting with |Old| <= K, the first-run stage data fit the iterative
    half-budget 2*|Old| <= nu^14. -/
theorem bel_initial_old_half_budget (nu o : Nat)
    (hnu : 2 ≤ nu) (ho : o ≤ nu ^ 13) :
    2 * o ≤ nu ^ 14 := by
  have hmul := Nat.mul_le_mul_right (nu ^ 13) hnu
  have hpow : nu ^ 14 = nu * nu ^ 13 := by
    simpa [Nat.mul_comm] using (Nat.pow_succ nu 13)
  have hstart := Nat.mul_le_mul_left 2 ho
  omega

/-- The order-12 B5 union bound holds under the iterative invariant
    2*|Old| <= nu^14, leaving room for all 142 phases. -/
theorem bel_b5_budget_from_half_nu14 (nu o : Nat)
    (hnu : 2 ^ 256 ≤ nu) (ho : 2 * o ≤ nu ^ 14) :
    8 * (o + 11 * nu ^ 13 + 1) ^ 10 ≤ nu ^ 141 / 128 := by
  apply (Nat.le_div_iff_mul_le (by decide : 0 < 128)).2
  have hKpos : 1 ≤ nu ^ 13 := by
    have hpow := Nat.pow_le_pow_left (by omega : 1 ≤ nu) 13
    simpa using hpow
  have hsmall : 2 * (11 * nu ^ 13 + 1) ≤ nu ^ 14 := by
    have h23 : 23 ≤ nu := by omega
    have hnu2 : 2 ≤ nu := by omega
    have hK2 : 2 ≤ nu ^ 13 := by
      have hp := Nat.pow_le_pow_left hnu2 13
      have hc : 2 ≤ 2 ^ 13 := by decide
      omega
    have hmul := Nat.mul_le_mul_right (nu ^ 13) h23
    have hpow : nu ^ 14 = nu * nu ^ 13 := by
      simpa [Nat.mul_comm] using (Nat.pow_succ nu 13)
    omega
  have hsum : 2 * (o + 11 * nu ^ 13 + 1) ≤ 2 * nu ^ 14 := by
    calc
      2 * (o + 11 * nu ^ 13 + 1) = 2 * o + 2 * (11 * nu ^ 13 + 1) := by omega
      _ ≤ nu ^ 14 + nu ^ 14 := Nat.add_le_add ho hsmall
      _ = 2 * nu ^ 14 := by omega
  have hsize : o + 11 * nu ^ 13 + 1 ≤ nu ^ 14 :=
    Nat.le_of_mul_le_mul_left hsum (by decide : 0 < 2)
  have hpow : (o + 11 * nu ^ 13 + 1) ^ 10 ≤ (nu ^ 14) ^ 10 :=
    Nat.pow_le_pow_left hsize 10
  have hfactor : (nu ^ 14) ^ 10 = nu ^ 140 := by
    simpa using (Nat.pow_mul nu 14 10).symm
  have hconst : 1024 ≤ nu := by omega
  have hprod : 1024 * nu ^ 140 ≤ nu ^ 141 := by
    have hm := Nat.mul_le_mul_right (nu ^ 140) hconst
    have hp : nu ^ 141 = nu * nu ^ 140 := by
      simpa [Nat.mul_comm] using (Nat.pow_succ nu 140)
    omega
  have hscaled : (8 * (o + 11 * nu ^ 13 + 1) ^ 10) * 128 ≤ nu ^ 141 := by
    calc
      (8 * (o + 11 * nu ^ 13 + 1) ^ 10) * 128
          ≤ (8 * (nu ^ 14) ^ 10) * 128 := by
            exact Nat.mul_le_mul_right 128 (Nat.mul_le_mul_left 8 hpow)
      _ = 1024 * nu ^ 140 := by rw [hfactor]; omega
      _ ≤ nu ^ 141 := hprod
  exact hscaled

/-- Starting with |Old| <= K, 142 phases of at most 11K new labels
    preserve the iterative half-budget 2*|Old| <= nu^14. -/
theorem bel_level_old_half_budget (nu o : Nat)
    (hnu : 3126 ≤ nu) (ho : o ≤ nu ^ 13) :
    2 * (o + 142 * 11 * nu ^ 13) ≤ nu ^ 14 := by
  have hstart : o + 142 * 11 * nu ^ 13 ≤ 1563 * nu ^ 13 := by omega
  have hmul := Nat.mul_le_mul_right (nu ^ 13) hnu
  have hpow : nu ^ 14 = nu * nu ^ 13 := by
    simpa [Nat.mul_comm] using (Nat.pow_succ nu 13)
  omega

/-- The 3200K bound for G survives all 142 phases from the first-run
    estimate 8192*|G_0| <= 1600K. -/
theorem bel_level_G_bound (g K : Nat)
    (hstart : 8192 * g ≤ 1600 * K) :
    g + 142 * 11 * K ≤ 3200 * K := by omega

/-- The source stage condition 100v <= 2^(m+1) implies L=lo(m+1)>v. -/
theorem stage_L_gt_v (m v : Nat)
    (hm : 100 * v ≤ 2 ^ (m + 1)) :
    v < 2 ^ (141 * (m + 1)) := by
  have hexp : m + 1 ≤ 141 * (m + 1) := by omega
  have hpow : 2 ^ (m + 1) ≤ 2 ^ (141 * (m + 1)) :=
    Nat.pow_le_pow_right (by decide : 0 < 2) hexp
  have hpos : 0 < 2 ^ (m + 1) := Nat.pow_pos (by decide : 0 < 2)
  have hv : v < 2 ^ (m + 1) := by omega
  omega

#print axioms Erdos881K12.special_stage_phase_bridge
#print axioms Erdos881K12.bel_old_size_from_stage_bounds
#print axioms Erdos881K12.bel_initial_old_half_budget
#print axioms Erdos881K12.bel_b5_budget_from_half_nu14
#print axioms Erdos881K12.bel_level_old_half_budget
#print axioms Erdos881K12.bel_level_G_bound
#print axioms Erdos881K12.stage_L_gt_v

end Erdos881K12
