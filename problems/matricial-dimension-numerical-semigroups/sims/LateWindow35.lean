import Std

/- The all-characteristic support implication in A53's dimension-37 proof.
   All indices are integers: negative-index and degree-truncated coefficients
   are explicitly zero. Lean.Grind.Field is Lean's ordinary field interface. -/
namespace LateWindow35
open Lean.Grind

def Member (n : Int) : Prop :=
  ∃ x y z : Nat, n = 39 * (x : Int) + 40 * (y : Int) + 47 * (z : Int)

def Bad (j : Int) : Prop := Member (389-j)

def smallMember (n : Nat) : Bool :=
  (List.range 10).any fun x => (List.range 10).any fun y =>
    (List.range 10).any fun z => 39*x + 40*y + 47*z == n

theorem smallMember_iff (n : Nat) (hn : n ≤ 389) :
    smallMember n = true ↔ Member (n : Int) := by
  simp only [smallMember, List.any_eq_true, List.mem_range, beq_iff_eq, Member]
  constructor
  · rintro ⟨x, _, y, _, z, _, h⟩
    exact ⟨x,y,z, by omega⟩
  · rintro ⟨x,y,z,h⟩
    exact ⟨x, by omega, y, by omega, z, by omega, by omega⟩

-- A kernel-checked finite table, followed by the exact existential bridge.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem support_table : ∀ i : Fin 80,
  smallMember (389-i.val) = !([0,7,39,40,46,47,54,78,79] : List Nat).contains i.val := by
  decide

theorem support_iff (i : Nat) (hi : i < 80) :
    ¬ Bad (i : Int) ↔ i ∈ ([0,7,39,40,46,47,54,78,79] : List Nat) := by
  have ht := support_table ⟨i,hi⟩
  have he := smallMember_iff (389-i) (by omega)
  have hc : ((389-i : Nat) : Int) = 389-(i : Int) := by omega
  rw [hc] at he
  unfold Bad
  rw [← he, ht]
  simp
  omega

theorem bad_shift39 {j : Int} (h : Bad j) : Bad (j-39) := by
  rcases h with ⟨x,y,z,h⟩
  exact ⟨x+1,y,z, by omega⟩

theorem bad_shift40 {j : Int} (h : Bad j) : Bad (j-40) := by
  rcases h with ⟨x,y,z,h⟩
  exact ⟨x,y+1,z, by omega⟩

theorem bad_shift78 {j : Int} (h : Bad j) : Bad (j-78) := by
  have h' := bad_shift39 (bad_shift39 h)
  rwa [show j-39-39=j-78 by omega] at h'

theorem bad_shift79 {j : Int} (h : Bad j) : Bad (j-79) := by
  have h' := bad_shift40 (bad_shift39 h)
  rwa [show j-39-40=j-79 by omega] at h'

theorem bad_shift80 {j : Int} (h : Bad j) : Bad (j-80) := by
  have h' := bad_shift40 (bad_shift40 h)
  rwa [show j-40-40=j-80 by omega] at h'

theorem bad_41_45 (j : Int) (lo : 41 ≤ j) (hi : j ≤ 45) : Bad j := by
  exact ⟨(j-41).toNat,(45-j).toNat,4, by omega⟩

theorem bad_81_84 (j : Int) (lo : 81 ≤ j) (hi : j ≤ 84) : Bad j := by
  exact ⟨(j-81).toNat,(84-j).toNat,4, by omega⟩

variable {K : Type} [Field K]

-- Through degree 84 these are exactly the coefficients of Z/(1-aX^39-bX^40)^2.
def row (a b : K) (z : Int → K) (j : Int) : K :=
  z j + 2*a*z (j-39) + 2*b*z (j-40) +
  3*a*a*z (j-78) + 6*a*b*z (j-79) + 3*b*b*z (j-80)

theorem cancel_square (b x : K) (hb : b ≠ 0) (h : -b*b*x = 0) : x = 0 := by
  have h' : (b*b)*x = 0 := by grind
  rcases Field.of_mul_eq_zero h' with h'' | h''
  · rcases Field.of_mul_eq_zero h'' with h''' | h''' <;> contradiction
  · exact h''

set_option maxHeartbeats 5000000 in
theorem late_window (a b : K) (hb : b ≠ 0) (z : Int → K)
    (hout : ∀ i, i < 0 ∨ 80 ≤ i → z i = 0)
    (hrow : ∀ j, 5 ≤ j → j ≤ 84 → Bad j → row a b z j = 0) :
    ∀ j, Bad j → z j = 0 := by
  classical
  let w : Int → K := fun i => if Bad i then z i else 0
  have wbad (i : Int) (h : Bad i) : w i = z i := by simp [w,h]
  have wgood (i : Int) (h : ¬ Bad i) : w i = 0 := by simp [w,h]
  have wout (i : Int) (h : i < 0 ∨ 80 ≤ i) : w i = 0 := by simp [w,hout i h]
  have wr (j : Int) (lo : 5 ≤ j) (hi : j ≤ 84) (h : Bad j) : row a b w j = 0 := by
    unfold row
    rw [wbad j h, wbad _ (bad_shift39 h), wbad _ (bad_shift40 h),
      wbad _ (bad_shift78 h), wbad _ (bad_shift79 h), wbad _ (bad_shift80 h)]
    exact hrow j lo hi h
  have short (j : Int) (lo : 5 ≤ j) (hi : j ≤ 38) : w j = 0 := by
    by_cases h : Bad j
    · have e := wr j lo (by omega) h
      unfold row at e
      rw [wout (j-39) (Or.inl (by omega)), wout (j-40) (Or.inl (by omega)),
        wout (j-78) (Or.inl (by omega)), wout (j-79) (Or.inl (by omega)),
        wout (j-80) (Or.inl (by omega))] at e
      grind
    · exact wgood j h
  have middle (j : Int) (lo : 41 ≤ j) (hi : j ≤ 45) :
      w j = -2*a*w (j-39) - 2*b*w (j-40) := by
    have e := wr j (by omega) (by omega) (bad_41_45 j lo hi)
    unfold row at e
    rw [wout (j-78) (Or.inl (by omega)), wout (j-79) (Or.inl (by omega)),
      wout (j-80) (Or.inl (by omega))] at e
    grind
  have tail (j : Int) (lo : 81 ≤ j) (hi : j ≤ 84) :
      -a*a*w (j-78) - 2*a*b*w (j-79) - b*b*w (j-80) = 0 := by
    have e := wr j (by omega) hi (bad_81_84 j lo hi)
    unfold row at e
    rw [wout j (Or.inr (by omega)), middle (j-39) (by omega) (by omega),
      middle (j-40) (by omega) (by omega)] at e
    rw [show j-39-39=j-78 by omega, show j-39-40=j-79 by omega,
      show j-40-39=j-79 by omega, show j-40-40=j-80 by omega] at e
    grind
  have w6 := short 6 (by omega) (by omega)
  have w5 := short 5 (by omega) (by omega)
  have w4 : w 4 = 0 := by
    apply cancel_square b _ hb
    have e := tail 84 (by omega) (by omega)
    change -a*a*w 6 - 2*a*b*w 5 - b*b*w 4 = 0 at e
    rw [w6,w5] at e
    grind
  have w3 : w 3 = 0 := by
    apply cancel_square b _ hb
    have e := tail 83 (by omega) (by omega)
    change -a*a*w 5 - 2*a*b*w 4 - b*b*w 3 = 0 at e
    rw [w5,w4] at e
    grind
  have w2 : w 2 = 0 := by
    apply cancel_square b _ hb
    have e := tail 82 (by omega) (by omega)
    change -a*a*w 4 - 2*a*b*w 3 - b*b*w 2 = 0 at e
    rw [w4,w3] at e
    grind
  have w1 : w 1 = 0 := by
    apply cancel_square b _ hb
    have e := tail 81 (by omega) (by omega)
    change -a*a*w 3 - 2*a*b*w 2 - b*b*w 1 = 0 at e
    rw [w3,w2] at e
    grind
  have w0 : w 0 = 0 := wgood 0 ((support_iff 0 (by omega)).2 (by decide))
  have all_nonneg : ∀ n : Nat, n < 80 → w (n : Int) = 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hsmall : n < 5
      · have cases5 : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 := by omega
        rcases cases5 with rfl | rfl | rfl | rfl | rfl
        · exact w0
        · exact w1
        · exact w2
        · exact w3
        · exact w4
      · by_cases h : Bad (n : Int)
        · have e := wr (n : Int) (by omega) (by omega) h
          have prev (s : Int) (hs : 0 < s) : w ((n : Int)-s) = 0 := by
            by_cases hneg : (n : Int)-s < 0
            · exact wout _ (Or.inl hneg)
            · have he : (((n : Int)-s).toNat : Int) = (n : Int)-s := by omega
              have hlt : ((n : Int)-s).toNat < n := by omega
              have hlt80 : ((n : Int)-s).toNat < 80 := by omega
              rw [← he]
              exact ih _ hlt hlt80
          unfold row at e
          rw [prev 39 (by omega), prev 40 (by omega), prev 78 (by omega),
            prev 79 (by omega), prev 80 (by omega)] at e
          grind
        · exact wgood _ h
  intro j hj
  by_cases ho : j < 0 ∨ 80 ≤ j
  · exact hout j ho
  · have he : (j.toNat : Int) = j := by omega
    have hh : j.toNat < 80 := by omega
    have hw := all_nonneg j.toNat hh
    rw [he,wbad j hj] at hw
    exact hw

-- Final consequence with the precise allowed exponent list, not an informal mask.
theorem sparse_support (a b : K) (hb : b ≠ 0) (z : Int → K)
    (hout : ∀ i, i < 0 ∨ 80 ≤ i → z i = 0)
    (hrow : ∀ j, 5 ≤ j → j ≤ 84 → Bad j → row a b z j = 0)
    (i : Nat) (hi : i < 80) (hn : i ∉ ([0,7,39,40,46,47,54,78,79] : List Nat)) :
    z (i : Int) = 0 := by
  apply late_window a b hb z hout hrow
  by_cases h : Bad (i : Int)
  · exact h
  · exact False.elim (hn ((support_iff i hi).1 h))

#print axioms late_window
#print axioms sparse_support
end LateWindow35

namespace LateWindow35
open Lean.Grind
variable {K : Type} [Field K]

-- Multiplication by the actual squared denominator. This defines the formal
-- power-series relation without importing a particular series library.
def productRow (a b : K) (w : Int → K) (j : Int) : K :=
  w j - 2*a*w (j-39) - 2*b*w (j-40) +
  a*a*w (j-78) + 2*a*b*w (j-79) + b*b*w (j-80)

set_option maxHeartbeats 5000000 in
theorem inverse_row (a b : K) (z w : Int → K)
    (wn : ∀ i, i < 0 → w i = 0)
    (hm : ∀ i, i ≤ 84 → z i = productRow a b w i)
    (j : Int) (hj : j ≤ 84) : row a b z j = w j := by
  unfold row
  rw [hm j hj, hm (j-39) (by omega), hm (j-40) (by omega),
    hm (j-78) (by omega), hm (j-79) (by omega), hm (j-80) (by omega)]
  unfold productRow
  rw [show j-39-39=j-78 by omega, show j-39-40=j-79 by omega,
    show j-40-39=j-79 by omega, show j-40-40=j-80 by omega]
  -- Every triple or quadruple shift is beyond degree 84.
  rw [wn (j-39-78) (by omega), wn (j-39-79) (by omega), wn (j-39-80) (by omega),
    wn (j-40-78) (by omega), wn (j-40-79) (by omega), wn (j-40-80) (by omega),
    wn (j-78-39) (by omega), wn (j-78-40) (by omega), wn (j-78-78) (by omega),
    wn (j-78-79) (by omega), wn (j-78-80) (by omega),
    wn (j-79-39) (by omega), wn (j-79-40) (by omega), wn (j-79-78) (by omega),
    wn (j-79-79) (by omega), wn (j-79-80) (by omega),
    wn (j-80-39) (by omega), wn (j-80-40) (by omega), wn (j-80-78) (by omega),
    wn (j-80-79) (by omega), wn (j-80-80) (by omega)]
  grind

-- Exact sequence version of the lemma: if P^2 W = Z, the support implication
-- follows from the tested coefficients of W, with no inverse-series axiom.
theorem series_sparse_support (a b : K) (hb : b ≠ 0) (z w : Int → K)
    (hout : ∀ i, i < 0 ∨ 80 ≤ i → z i = 0)
    (wn : ∀ i, i < 0 → w i = 0)
    (hm : ∀ i, i ≤ 84 → z i = productRow a b w i)
    (hw : ∀ j, 5 ≤ j → j ≤ 84 → Bad j → w j = 0) :
    ∀ j, Bad j → z j = 0 := by
  apply late_window a b hb z hout
  intro j lo hi h
  rw [inverse_row a b z w wn hm j hi]
  exact hw j lo hi h

#print axioms inverse_row
#print axioms series_sparse_support
end LateWindow35

namespace LateWindow35
open Lean.Grind
variable {K : Type} [Field K]

-- Sharpness of cutoff 5: these polynomial identities yield the explicit
-- counterexample described in the companion mathematical note.
def sharpU (a b X : K) : K :=
  5*a^4*X - 4*a^3*b*X^2 + 3*a^2*b^2*X^3 - 2*a*b^3*X^4 + b^4*X^5

theorem sharp_identity (a b X : K) :
  (a+b*X)^2 * sharpU a b X = 5*a^6*X + 6*a^5*b*X^2 + b^6*X^7 := by
  unfold sharpU
  grind

theorem sharp_anchors : ∀ i : Fin 4,
  smallMember (389 - ([40,79,80,85] : List Nat)[i.val]!) = false := by decide

theorem forbidden_five : Bad 5 := by exact ⟨4,1,4,by omega⟩

#print axioms sharp_identity
end LateWindow35
