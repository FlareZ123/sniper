import Std

namespace AdjacentCert2

-- A carry-free choice u has u mod q + b mod q < q at every base-p power q.
-- If the corresponding residues of r and b exceed q by t-1, u must be
-- at least t below r. This is the entire greedy-maximum lower bound.
theorem residueGap (r b u q t : Nat) (hq : 0 < q) (hu : u ≤ r)
    (hc : u%q + b%q < q) (hb : q+t ≤ r%q + b%q+1) : t ≤ r-u := by
  have hd := Nat.div_le_div_right (c := q) hu
  have hr := Nat.mod_add_div r q
  have hu' := Nat.mod_add_div u q
  have hbr := Nat.mod_lt b hq
  have hur := Nat.mod_lt u hq
  by_cases he : u/q = r/q
  · rw [he] at hu'
    omega
  · have hh : u/q+1 ≤ r/q := by omega
    have hm := Nat.mul_le_mul_left q hh
    rw [Nat.mul_add, Nat.mul_one] at hm
    omega

-- The carry at place i is determined by the two lower residues.
def zeroAt (p a b i : Nat) : Bool :=
  a % (p^i) + b % (p^i) < p^i

def carryCount (p a b d : Nat) : Nat :=
  (List.range' 1 d).countP (fun i => !(zeroAt p a b i))

theorem countComplement {α : Type} (xs : List α) (f : α → Bool) :
    xs.countP f + xs.countP (fun x => !f x) = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases h : f a <;> simp [h] at * <;> omega

-- A list of distinct witnesses where no carry occurs yields an upper bound
-- for the total valuation, without computing all high digits in the kernel.
theorem carryUpper (p a b d h : Nat) (zs : List Nat)
    (hn : zs.Nodup) (hl : d ≤ h + zs.length)
    (hz : ∀ i ∈ zs, 1 ≤ i ∧ i ≤ d ∧ zeroAt p a b i = true) :
    carryCount p a b d ≤ h := by
  have hsub : zs ⊆ (List.range' 1 d).filter (zeroAt p a b) := by
    intro i hi
    obtain ⟨hl,hu,hz⟩ := hz i hi
    apply List.mem_filter.mpr
    refine ⟨List.mem_range'.mpr ⟨i-1, by omega, by simp; omega⟩, hz⟩
  have hlen := hn.length_le_of_subset hsub
  have hcompl := countComplement (List.range' 1 d) (zeroAt p a b)
  rw [List.countP_eq_length_filter] at hcompl
  simp only [List.length_range'] at hcompl
  unfold carryCount
  omega

structure Witness where
  k : Nat
  p : Nat
  d : Nat
  h : Nat
  zeros : List Nat
  deriving Repr, DecidableEq

def Witness.check (w : Witness) : Bool :=
  let a := 2^w.k-1
  let b := 2^w.k
  let q := w.p^(w.h+1)
  (w.p == 3 || w.p == 5 || w.p == 7) && (b < w.p^w.d) &&
  (q + w.p^w.h ≤ a%q+b%q+1) && decide w.zeros.Nodup &&
  (w.d ≤ w.h+w.zeros.length) &&
  w.zeros.all (fun i => (1 ≤ i) && (i ≤ w.d) && zeroAt w.p a b i)

-- The obstruction is literal: for any candidate carry-free u, the alleged
-- augmentation inequality is violated with the carry count defined above.
theorem Witness.sound (w : Witness) (hw : w.check = true) (u : Nat)
    (hu : u ≤ 2^w.k-1)
    (hc : ∀ i : Nat, u % (w.p^i) + (2^w.k) % (w.p^i) < w.p^i) :
    w.p^(carryCount w.p (2^w.k-1) (2^w.k) w.d) ≤ (2^w.k-1)-u := by
  unfold Witness.check at hw
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, beq_iff_eq,
    List.all_eq_true] at hw
  obtain ⟨⟨⟨⟨⟨hp, hd⟩, hb⟩, hn⟩, hl⟩, hz⟩ := hw
  have hp' : 0 < w.p := by omega
  have hv := carryUpper w.p (2^w.k-1) (2^w.k) w.d w.h w.zeros hn hl (by
    intro i hi
    have x := hz i hi
    simpa only [Bool.and_eq_true, decide_eq_true_eq, and_assoc] using x)
  have hg := residueGap (2^w.k-1) (2^w.k) u (w.p^(w.h+1)) (w.p^w.h)
    (Nat.pow_pos hp') hu (hc (w.h+1)) hb
  exact Nat.le_trans (Nat.pow_le_pow_right hp' hv) hg


-- Search only the few digits needed for an independently checkable witness.
-- The search itself is not part of the trusted arithmetic implication.
def bound (p b : Nat) : Nat → Nat → Nat → Nat
  | 0, _, hi => hi
  | f+1, lo, hi =>
    if hi ≤ lo+1 then hi else
    let mid := (lo+hi)/2
    if b < p^mid then bound p b f lo mid else bound p b f mid hi

def topBad (p a b : Nat) : Nat → Nat
  | 0 => 0
  | h+1 =>
    let q := p^(h+1)
    if q + p^h ≤ a%q+b%q+1 then h else topBad p a b h

def firstZeros (p a b : Nat) : Nat → Nat → Nat → List Nat
  | 0, _, _ => []
  | f+1, i, need =>
    if need = 0 then [] else
    if zeroAt p a b i then i :: firstZeros p a b f (i+1) (need-1)
    else firstZeros p a b f (i+1) need

def propose (p k : Nat) : Witness :=
  let a := 2^k-1
  let b := 2^k
  let d := bound p b 16 0 (k+1)
  let h := topBad p a b d
  ⟨k,p,d,h,firstZeros p a b d 1 (d-h)⟩

def rejected (k : Nat) : Bool := [3,5,7].any (fun p => (propose p k).check)

def survive (lo n : Nat) : List Nat :=
  (List.range' lo n).filter (fun k => !(rejected k))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 10000 in
theorem finiteSurvivors : survive 1 3071 = [1,2,3,5] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 10000 in
example : (Witness.mk 3071 3 1938 1936 [8,9]).check = true := by decide

-- Each carry is the corresponding Legendre floor difference.
theorem floorCarry (a b q : Nat) (hq : 0 < q) :
    (a+b)/q-a/q-b/q = if a%q+b%q<q then 0 else 1 := by
  have ha := Nat.mod_add_div a q
  have hb := Nat.mod_add_div b q
  have hma := Nat.mod_lt a hq
  have hmb := Nat.mod_lt b hq
  by_cases h : a%q+b%q<q
  · have he : a%q+b%q+q*(a/q+b/q)=a+b := by rw [Nat.mul_add]; omega
    have hd : (a+b)/q = a/q+b/q := ((Nat.div_mod_unique hq).2 ⟨he,h⟩).1
    simp [h,hd]
  · have hlt : a%q+b%q-q<q := by omega
    have he : a%q+b%q-q+q*(a/q+b/q+1)=a+b := by
      rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]; omega
    have hd : (a+b)/q = a/q+b/q+1 := ((Nat.div_mod_unique hq).2 ⟨he,hlt⟩).1
    simp [h,hd]; omega

theorem rejectedWitness (k : Nat) (hr : rejected k = true) :
    ∃ w : Witness, w.k=k ∧ w.check=true := by
  obtain ⟨p, hp, hw⟩ := List.any_eq_true.mp hr
  exact ⟨propose p k, rfl, hw⟩

theorem Witness.domain (w : Witness) (hw : w.check=true) :
    (w.p=3 ∨ w.p=5 ∨ w.p=7) ∧ 2^w.k<w.p^w.d := by
  unfold Witness.check at hw
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, beq_iff_eq,
    List.all_eq_true] at hw
  obtain ⟨⟨⟨⟨⟨hp, hd⟩, hb⟩, hn⟩, hl⟩, hz⟩ := hw
  exact ⟨hp.elim (fun h => h.elim Or.inl (fun h => Or.inr (Or.inl h))) (fun h => Or.inr (Or.inr h)),hd⟩

-- Necessary augmentation arithmetic for all three small odd primes.
-- This is the finite reduction under the stated group-ring implication.
theorem finiteReduction (k : Nat) (hk1 : 1≤k) (hk2 : k≤3071)
    (necessary : ∀ p d : Nat, (p=3∨p=5∨p=7) → 2^k<p^d →
      ∃ u : Nat, u≤2^k-1 ∧
        (∀ i : Nat, u%(p^i)+(2^k)%(p^i)<p^i) ∧
        (2^k-1)-u < p^(carryCount p (2^k-1) (2^k) d)) :
    k ∈ [1,2,3,5] := by
  by_cases h : k ∈ [1,2,3,5]
  · exact h
  have hmem : k ∈ List.range' 1 3071 := List.mem_range'.mpr ⟨k-1, by omega, by simp; omega⟩
  have hrejected : rejected k=true := by
    cases hbool : rejected k with
    | true => rfl
    | false =>
      have hf : k ∈ survive 1 3071 := List.mem_filter.mpr ⟨hmem, by simp [hbool]⟩
      rw [finiteSurvivors] at hf
      exact False.elim (h hf)
  obtain ⟨w, hwk, hw⟩ := rejectedWitness k hrejected
  obtain ⟨hp,hd⟩ := w.domain hw
  rw [← hwk] at necessary
  obtain ⟨u,hu,hc,hn⟩ := necessary w.p w.d hp hd
  have hbad := w.sound hw u hu hc
  omega

#print axioms floorCarry
#print axioms finiteSurvivors
#print axioms finiteReduction
end AdjacentCert2
