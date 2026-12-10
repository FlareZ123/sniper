import Std

namespace Cantorval17

-- A digit is a subset of the three labeled atoms; the index is its bit mask.
def digit (m : Fin 8) : Int :=
  (if m.val % 2 = 1 then 6 else 0) +
  (if m.val / 2 % 2 = 1 then 5 else 0) +
  (if m.val / 4 % 2 = 1 then 4 else 0)

-- All eight residues are distinct, and none of the labels was collapsed.
theorem digit_residue_inj : ∀ a b : Fin 8, digit a % 8 = digit b % 8 → a = b := by decide

theorem digit_residue_cover : ∀ r : Fin 8, ∃ d : Fin 8, digit d % 8 = (r.val : Int) := by decide

-- Least significant block first. A list is the literal block-mask sequence.
def num : List (Fin 8) → Int
  | [] => 0
  | d :: ds => digit d + 8 * num ds

-- This stronger residue injection holds at every depth, not just for tested depths.
theorem prefix_residue_inj (a b : List (Fin 8)) (hlen : a.length = b.length)
    (hmod : num a % (8 : Int)^a.length = num b % (8 : Int)^a.length) : a = b := by
  induction a generalizing b with
  | nil => cases b <;> simp_all
  | cons d ds ih =>
    cases b with
    | nil => simp at hlen
    | cons e es =>
      have hdvd : (8 : Int) ∣ (8 : Int)^(ds.length+1) := by
        refine ⟨(8 : Int)^ds.length, ?_⟩
        rw [Int.pow_succ, Int.mul_comm]
      have h := congrArg (fun z : Int => z % 8) hmod
      simp only [List.length_cons] at h
      rw [Int.emod_emod_of_dvd _ hdvd, Int.emod_emod_of_dvd _ hdvd] at h
      simp only [num, Int.add_mul_emod_self_left] at h
      have de : d = e := digit_residue_inj d e h
      subst e
      have hp : (num (d :: ds) - num (d :: es)) % (8 : Int)^(ds.length+1) = 0 :=
        Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hmod
      have hd : (8 : Int)^(ds.length+1) ∣ num (d :: ds) - num (d :: es) := Int.dvd_iff_emod_eq_zero.mpr hp
      obtain ⟨k,hk⟩ := hd
      have heq : num ds - num es = (8 : Int)^ds.length * k := by
        rw [Int.pow_succ] at hk
        simp only [num] at hk
        have hk' : (8 : Int)^ds.length * 8 * k = 8 * ((8 : Int)^ds.length * k) := by
          rw [Int.mul_comm ((8 : Int)^ds.length) 8, Int.mul_assoc]
        rw [hk'] at hk
        omega
      have hd2 : (8 : Int)^ds.length ∣ num ds - num es := ⟨k,heq⟩
      have hm2 := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hd2)
      have len2 : ds.length = es.length := by simpa using hlen
      exact congrArg (List.cons d) (ih es len2 hm2)

-- Exact integer equality is consequently impossible between distinct equal-length prefixes.
theorem prefix_inj (a b : List (Fin 8)) (hlen : a.length = b.length)
    (h : num a = num b) : a = b := by
  apply prefix_residue_inj a b hlen
  rw [h]

-- Every residue at every depth is represented, using integer quotients (negative carry allowed).
theorem prefix_residue_surj (n : Nat) (x : Int) :
    ∃ a : List (Fin 8), a.length = n ∧ num a % (8 : Int)^n = x % (8 : Int)^n := by
  induction n generalizing x with
  | zero => exact ⟨[], by simp [num]⟩
  | succ n ih =>
    have hp : 0 ≤ x % 8 := Int.emod_nonneg _ (by decide)
    have hlt : x % 8 < 8 := Int.emod_lt_of_pos _ (by decide)
    let r : Fin 8 := ⟨(x % 8).toNat, by omega⟩
    obtain ⟨d,hd⟩ := digit_residue_cover r
    have hr : (r.val : Int) = x % 8 := Int.toNat_of_nonneg hp
    rw [hr] at hd
    have hdiv : (8 : Int) ∣ x - digit d := by
      apply Int.dvd_iff_emod_eq_zero.mpr
      exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hd.symm
    obtain ⟨y,hy⟩ := hdiv
    obtain ⟨ds,hls,hms⟩ := ih y
    have hdy : (8 : Int)^n ∣ num ds - y := Int.dvd_iff_emod_eq_zero.mpr (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hms)
    obtain ⟨k,hk⟩ := hdy
    refine ⟨d :: ds, by simp [hls], ?_⟩
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    apply Int.emod_eq_zero_of_dvd
    refine ⟨k,?_⟩
    rw [Int.pow_succ]
    simp only [num]
    have hk' : (8 : Int)^n * 8 * k = 8 * ((8 : Int)^n * k) := by
      rw [Int.mul_comm ((8 : Int)^n) 8, Int.mul_assoc]
    rw [hk']
    omega

-- Four integer numerators cannot lie in an interval of scaled length 15/7.
theorem four_distinct_too_wide (a b c d : Int) (hab : a < b) (hbc : b < c)
    (hcd : c < d) : 15 < 7 * (d - a) := by omega

-- These are the exact arithmetic inequalities for the witness: tail 15/7,
-- smallest atom 4, shifted tail 4 + 15/7, descending inter-block boundary.
theorem witness_arithmetic : 15 < 7*4 ∧ 7*6 < 7*4+15 ∧ 6 < 8*4 ∧ 15 < 7*3 := by decide

-- A second counterexample, to the converse: the base-16 block includes
-- the original Guthrie--Nymann two base-4 blocks plus one extra atom.
def reverseBlock : List Nat := [12, 8, 3, 2, 1]

def shiftedNumerator (i : Fin 5) : Nat :=
  if i.val < 4 then 60 * (reverseBlock.drop (i.val + 2)).sum + 4*reverseBlock.sum
  else 4*reverseBlock.sum - 45

theorem reverse_all_shifted : ∀ i : Fin 5,
    shiftedNumerator i < 60 * reverseBlock[i.val]! := by decide

theorem reverse_gap : 15 * ((reverseBlock.drop 2).sum) + reverseBlock.sum < 15 * 8 := by decide

theorem reverse_deletion : reverseBlock.take 4 = [4*3,4*2,3,2] ∧
    reverseBlock.sum = 26 ∧ 16 = 4^2 ∧ 12 < 16*1 := by decide

-- The analytic bounds for any infinite nonadjacent extra-index set and
-- rational inserted coefficient u = p/q in (55/56,5/4), q > 0.
-- Each expression is denominator-cleared; the manuscript gives the
-- tail correspondence. No finite search over p or q is involved.
theorem sparse_insertions (p q : Int) (_hq : 0 < q)
    (hl : 55*q < 56*p) (hu : 4*p < 5*q) :
    3*q < 4*p ∧ p < 2*q ∧ 16*p < 20*q ∧ p < 5*q ∧
    55*q + 4*p < 60*p ∧ 4*p + 25*q < 30*q := by omega

-- Literal count of admissible prefixes after deleting k of L labeled atoms.
theorem deletion_count_identity (L k : Nat) (h : k ≤ L) :
    2^(L-k) * 2^k = 2^L := by
  rw [← Nat.pow_add, Nat.sub_add_cancel h]

#print axioms digit_residue_inj
#print axioms digit_residue_cover
#print axioms prefix_residue_inj
#print axioms prefix_inj
#print axioms prefix_residue_surj
#print axioms four_distinct_too_wide
#print axioms witness_arithmetic
#print axioms reverse_all_shifted
#print axioms reverse_gap
#print axioms reverse_deletion
#print axioms sparse_insertions
#print axioms deletion_count_identity

end Cantorval17
