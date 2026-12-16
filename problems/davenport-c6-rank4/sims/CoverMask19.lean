import CoverTags19
open Lean.Grind

/-! From actual occurrence counts to the fifteen-bit nonzero parity mask.
The finite mask cover itself is imported later from BinaryCoverKernel48;
this module proves the previously missing arbitrary-sequence interface. -/
namespace DavenportMask19
open DavenportCover19 DavenportTags19 DavenportCoefficient117

def oneHot (b : B) : Nat := if b=0 then 0 else 2^(b.toNat-1)
def oddMask : List Entry → Nat
  | [] => 0
  | t::ts => oneHot t.bin ^^^ oddMask ts

def bitWeight (s : Nat) : Nat := (List.range 15).countP (fun i => s.testBit i)

def rowMasks : List Nat := [0,21845,26214,13107,30840,11565,7710,19275,32640,10965,6630,19635,2040,21165,24990,13515]
def rowMask (a : B) : Nat := rowMasks[a.toNat]!

theorem rowMask_mem : ∀ a : B, rowMask a ∈ rowMasks := by decide

theorem rowMask_bit : ∀ (a : B) (i : Fin 15), (rowMask a).testBit i.val = dot a (BitVec.ofNat 4 (i.val+1)) := by decide

theorem oneHot_bound : ∀ b : B, oneHot b < 32768 := by decide

theorem oneHot_bit : ∀ (b : B) (i : Fin 15), (oneHot b).testBit i.val = (b == BitVec.ofNat 4 (i.val+1)) := by decide

theorem oddMask_bound (ts : List Entry) : oddMask ts < 32768 := by
  induction ts with
  | nil => decide
  | cons t ts ih =>
    change oneHot t.bin ^^^ oddMask ts < 2^15
    exact Nat.xor_lt_two_pow (n:=15) (oneHot_bound t.bin) ih

theorem oddMask_bit (ts : List Entry) (i : Fin 15) :
    (oddMask ts).testBit i.val = decide (countB (BitVec.ofNat 4 (i.val+1)) ts % 2 = 1) := by
  induction ts with
  | nil => simp [oddMask,countB]
  | cons t ts ih =>
    rw [oddMask,Nat.testBit_xor,oneHot_bit,ih,countB_cons]
    by_cases h : t.bin = BitVec.ofNat 4 (i.val+1)
    · simp only [h,beq_self_eq_true]
      by_cases hp : countB (BitVec.ofNat 4 (i.val+1)) ts % 2 = 1
      · have hp' : ¬ (countB (BitVec.ofNat 4 (i.val+1)) ts + 1)%2=1 := by omega
        simp [hp,hp']
      · have hp' : (countB (BitVec.ofNat 4 (i.val+1)) ts + 1)%2=1 := by omega
        simp [hp,hp']
    · have h' : (t.bin == BitVec.ofNat 4 (i.val+1)) = false := by simp [h]
      simp [h,h']

theorem nonzero_of_index : ∀ i : Fin 15, BitVec.ofNat 4 (i.val+1) ≠ 0 := by decide

theorem index_toNat : ∀ i : Fin 15, (BitVec.ofNat 4 (i.val+1)).toNat-1=i.val := by decide

theorem rows_split : rows = (0:B) :: ((List.range 15).map fun i => BitVec.ofNat 4 (i+1)) := by decide

theorem sumInt_map {α β : Type} (ls : List α) (f : α → β) (g : β → Int) :
    sumInt (ls.map f) g = sumInt ls (fun x => g (f x)) := by simp [sumInt,List.map_map,Function.comp_def]

theorem sumInt_mul {α : Type} (ls : List α) (f : α → Int) (c : Int) :
    sumInt ls (fun x => c*f x) = c*sumInt ls f := by
  induction ls with
  | nil => simp [sumInt]
  | cons x ls ih => simp only [sumInt,List.map_cons,List.sum_cons] at ih ⊢; rw [ih,Int.mul_add]

theorem countP_sumInt {α : Type} (ls : List α) (p : α → Bool) :
    sumInt ls (fun i => if p i then 1 else 0) = (ls.countP p : Int) := by
  induction ls with
  | nil => rfl
  | cons x ls ih =>
    simp only [sumInt,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih,List.countP_cons]
    split <;> omega

theorem sign_indicator (p q : Bool) :
    (if p then intSign q else 0) = (if p then 1 else 0) - 2*(if p && q then 1 else 0) := by
  cases p <;> cases q <;> decide

theorem corr_normal (g : Nat) (a : B) (ts : List Entry) :
    corr a (retag (normalTag g) ts) =
      (bitWeight (oddMask ts) : Int) - 2*(bitWeight (oddMask ts &&& (g ^^^ rowMask a)) : Int) - (countB 0 ts : Int) := by
  rw [corr_grouped,rows_split]
  change patSum (normalTag g) a 0 (countB 0 ts) +
    sumInt ((List.range 15).map (fun i => BitVec.ofNat 4 (i+1))) (fun b => patSum (normalTag g) a b (countB b ts)) = _
  rw [pat_normal_zero,sumInt_map]
  have he : ∀ i ∈ List.range 15,
    patSum (normalTag g) a (BitVec.ofNat 4 (i+1)) (countB (BitVec.ofNat 4 (i+1)) ts) =
      (if (oddMask ts).testBit i then (1:Int) else 0) + (-2)*(if (oddMask ts &&& (g ^^^ rowMask a)).testBit i then 1 else 0) := by
    intro i hi
    let j : Fin 15 := ⟨i,List.mem_range.mp hi⟩
    have hb := nonzero_of_index j
    have hj := index_toNat j
    have hm := oddMask_bit ts j
    have hr := rowMask_bit a j
    dsimp [j] at hb hj hm hr
    rw [pat_normal_nonzero g a _ hb,hj,Nat.testBit_and,Nat.testBit_xor,hr]
    change (if countB (BitVec.ofNat 4 (i+1)) ts %2=1 then intSign _ else 0) = _
    rw [hm]
    by_cases hp : countB (BitVec.ofNat 4 (i+1)) ts %2=1
    · simp only [hp,decide_true,ite_true,Bool.true_and]
      cases hq : (g.testBit i ^^ dot a (BitVec.ofNat 4 (i+1))) <;> decide
    · simp [hp]
  rw [sumInt_congr _ _ _ he,sumInt_add,sumInt_mul,countP_sumInt,countP_sumInt]
  change -(countB 0 ts : Int) + ((bitWeight (oddMask ts) : Int) + (-2)*(bitWeight (oddMask ts &&& (g ^^^ rowMask a)) : Int)) = _
  omega

theorem mask_corr_extra (g : Nat) (a v : B) (ts : List Entry) (hv : v≠0)
    (hpos : 2≤countB v ts) (heven : countB v ts%2=0) :
    corr a (retag (extraTag g v) ts) =
      (bitWeight (oddMask ts) : Int) - 2*(bitWeight (oddMask ts &&& (g ^^^ rowMask a)) : Int) - (countB 0 ts : Int) + 2*intSign (true ^^ dot a v) := by
  rw [corr_extra g a v ts hv hpos heven,corr_normal]

-- If the finite certificate supplies the (unrounded) bound t on the
-- nonzero odd-mask correlation, the literal zero-type count subtracts m0.
theorem normal_bound (g t : Nat) (ts : List Entry)
    (hg : ∀ r ∈ rowMasks, bitWeight (oddMask ts) ≤ 2*bitWeight (oddMask ts &&& (g ^^^ r)) + t) :
    ∀ a : B, corr a (retag (normalTag g) ts) ≤ (t:Int) - (countB 0 ts : Int) := by
  intro a
  rw [corr_normal]
  have h := hg (rowMask a) (rowMask_mem a)
  omega

theorem no_small_corr (ts : List Entry) (choose : B → Nat → Bool) (hf : ZeroSumFree ts) (hl : ts.length=37) :
    ¬ ∀ a : B, corr a (retag choose ts) ≤ 4 := by
  intro h
  obtain ⟨a,ha⟩ := exists_close_row (retag choose ts) (retag_zsf choose ts hf)
  have hc := h a
  rw [corr,retag_length,hl] at hc
  omega

-- The exact universal mask cover is a small, isolated finite premise.
-- The next module instantiates this from DavenportKernel48.exactCover.
def CoverWitness (s t : Nat) : Prop :=
    ∃ g : Nat, ∀ r ∈ rowMasks, bitWeight s ≤ 2*bitWeight (s &&& (g ^^^ r)) + t

theorem exceptional_no_zero (ts : List Entry) (hf : ZeroSumFree ts) (hl : ts.length=37)
    (hcover : CoverWitness (oddMask ts) 5) : countB 0 ts = 0 := by
  obtain ⟨g,hg⟩ := hcover
  apply Classical.byContradiction
  intro hz
  apply no_small_corr ts (normalTag g) hf hl
  intro a
  have h := normal_bound g 5 ts hg a
  omega

theorem exclude_cover4 (ts : List Entry) (hf : ZeroSumFree ts) (hl : ts.length=37) :
    ¬ CoverWitness (oddMask ts) 4 := by
  intro h
  obtain ⟨g,hg⟩ := h
  apply no_small_corr ts (normalTag g) hf hl
  intro a
  have h := normal_bound g 4 ts hg a
  omega

#print axioms oddMask_bit
#print axioms corr_normal
#print axioms exceptional_no_zero
#print axioms exclude_cover4
end DavenportMask19
