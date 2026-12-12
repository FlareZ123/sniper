import Std
open Lean.Grind Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace ChowlaMixed15

-- A marker includes both the exponential level and its prime character.
-- Distinct target markers, each present in a proposed representation,
-- force exactly one summand per marker when total degree is bounded.
theorem exact_markers_of_length_bound {A : Type} [BEq A] [LawfulBEq A]
    (targets actual : List A) (hn : targets.Nodup)
    (hs : targets ⊆ actual) (hl : actual.length ≤ targets.length) :
    targets.Perm actual := by
  induction targets generalizing actual with
  | nil =>
    have he : actual.length = 0 := Nat.eq_zero_of_le_zero hl
    have hz : actual = [] := List.length_eq_zero_iff.mp he
    subst actual
    exact List.Perm.refl []
  | cons t ts ih =>
    have hmem : t ∈ actual := hs (by simp)
    have hne : t ∉ ts := (List.nodup_cons.mp hn).1
    have hnod : ts.Nodup := (List.nodup_cons.mp hn).2
    have hsub : ts ⊆ actual.erase t := by
      intro x hx
      have hxt : x ≠ t := by
        intro he; subst x; exact hne hx
      exact (List.mem_erase_of_ne hxt).mpr (hs (by simp [hx]))
    have her := List.length_erase_of_mem hmem
    have hlen : (actual.erase t).length ≤ ts.length := by
      simp at hl
      omega
    exact (List.Perm.cons t (ih (actual.erase t) hnod hsub hlen)).trans (List.perm_cons_erase hmem).symm

section Field
variable {R : Type} [Field R]

-- Indicator evaluation of finitely many distinct divisibility classes.
-- Evaluating at the increasing divisors gives a triangular matrix.
def divEval (c : Nat → R) : List Nat → Nat → R
  | [], _ => 0
  | b :: bs, r => (if b ∣ r then c b else 0) + divEval c bs r

theorem divEval_zero (c : Nat → R) (bs : List Nat) (r : Nat)
    (h : ∀ b ∈ bs, ¬ b ∣ r) : divEval c bs r = 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [divEval, hb, ht]
    grind

theorem divEval_mod (c : Nat → R) (bs : List Nat) (r M : Nat)
    (h : ∀ b ∈ bs, b ∣ M) : divEval c bs (r % M) = divEval c bs r := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb := Nat.dvd_mod_iff (m := r) (h b (by simp))
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [divEval, hb, ht]

theorem divisibility_independence (c : Nat → R) (bs : List Nat)
    (hpos : ∀ b ∈ bs, 0 < b) (hord : bs.Pairwise (· < ·))
    (hz : ∀ r ∈ bs, divEval c bs r = 0) : ∀ b ∈ bs, c b = 0 := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hp := hpos b (by simp)
    have ho := List.pairwise_cons.mp hord
    have hn : ∀ x ∈ bs, ¬ x ∣ b := by
      intro x hx hd
      have hlt := ho.1 x hx
      have hle := Nat.le_of_dvd hp hd
      omega
    have ht := divEval_zero c bs b hn
    have hzb := hz b (by simp)
    simp only [divEval, Nat.dvd_refl, ite_true, ht] at hzb
    have hb : c b = 0 := by grind
    have hzt : ∀ r ∈ bs, divEval c bs r = 0 := by
      intro r hr
      have h := hz r (by simp [hr])
      simp only [divEval, hb, ite_self] at h
      grind
    have hall := ih (fun x hx => hpos x (by simp [hx])) ho.2 hzt
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · subst x; exact hb
    · exact hall x hm

-- The actual residue classes are 0,...,M-1.  It suffices to test each
-- divisor reduced modulo M, including the case b=M (residue zero).
theorem residue_divisibility_independence (c : Nat → R) (bs : List Nat) (M : Nat)
    (hM : 0 < M) (hpos : ∀ b ∈ bs, 0 < b) (hord : bs.Pairwise (· < ·))
    (hdiv : ∀ b ∈ bs, b ∣ M) (hz : ∀ r, r < M → divEval c bs r = 0) :
    ∀ b ∈ bs, c b = 0 := by
  apply divisibility_independence c bs hpos hord
  intro r hr
  have h := hz (r % M) (Nat.mod_lt r hM)
  rw [divEval_mod c bs r M hdiv] at h
  exact h

-- Common leading-rate modulus determines the rational d-th-power class.
def powR (x : R) : Nat → R
  | 0 => 1
  | n+1 => x * powR x n

theorem pow_quotient (x y : R) (n : Nat) (hy : y ≠ 0) :
    powR (x/y) n * powR y n = powR x n := by
  induction n with
  | zero => simp [powR]; grind
  | succ n ih =>
    simp only [powR]
    grind

theorem pow_nonzero (y : R) (n : Nat) (hy : y ≠ 0) : powR y n ≠ 0 := by
  induction n with
  | zero => simp [powR]; grind
  | succ n ih => simp only [powR]; grind

theorem equal_modulus_same_power_class (x y A B : R) (d : Nat)
    (hy : y ≠ 0) (hA : A ≠ 0) (_hB : B ≠ 0)
    (h : powR x d / A = powR y d / B) : A/B = powR (x/y) d := by
  have hp := pow_quotient x y d hy
  have hpy := pow_nonzero y d hy
  grind

end Field

#print axioms exact_markers_of_length_bound
#print axioms divEval_mod
#print axioms divisibility_independence
#print axioms residue_divisibility_independence
#print axioms pow_quotient
#print axioms equal_modulus_same_power_class
end ChowlaMixed15
