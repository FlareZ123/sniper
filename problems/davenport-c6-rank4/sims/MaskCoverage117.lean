import AtomCubicClasses117
open Lean.Grind
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
namespace DavenportMaskCoverage117
open DavenportExact42 DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportAtomCubic117
abbrev Mask := BitVec 12
-- Twelve actual positions; a 12-bit mask selects each independently.
def maskSelected (m : Mask) (i : Fin 12) : Bool := m.getLsbD i.val

def freeMask (m : Mask) : C :=
  m.extractLsb' 5 7 ++ m.extractLsb' 3 1

def xorColumn (m : Mask) (i : Fin 12) : BitVec 4 :=
  if maskSelected m i then BitVec.ofNat 4 (i.val+4) else 0

def binarySum (m : Mask) : BitVec 4 := idxs.foldl (fun c i => c ^^^ xorColumn m i) 0

-- A bounded certificate for the exact F2-linear parameterization.  This
-- statement does not depend on any odd-coordinate label or any enumeration
-- of their possible values.
theorem iteBit (b : Bool) (x y : BitVec 4) (i : Nat) :
    (if b then x else y).getLsbD i = if b then x.getLsbD i else y.getLsbD i := by
  cases b <;> rfl

theorem pivot0_xor : ∀ a b c d e f g h : Bool, ((a ^^ (b ^^ (d ^^ (f ^^ h)))) ^^ ((a ^^ (c ^^ (d ^^ (g ^^ h)))) ^^ (a ^^ (e ^^ (f ^^ (g ^^ h)))))) = (h ^^ (e ^^ (c ^^ (b ^^ a)))) := by decide
theorem pivot1_xor : ∀ a b d f h : Bool, (a ^^ (b ^^ (d ^^ (f ^^ h)))) = (h ^^ (f ^^ (d ^^ (b ^^ a)))) := by decide
theorem pivot2_xor : ∀ a c d g h : Bool, (a ^^ (c ^^ (d ^^ (g ^^ h)))) = (h ^^ (g ^^ (d ^^ (c ^^ a)))) := by decide
theorem pivot4_xor : ∀ b c d e f g h : Bool, (b ^^ (c ^^ (d ^^ (e ^^ (f ^^ (g ^^ h)))))) = (h ^^ (g ^^ (f ^^ (e ^^ (d ^^ (c ^^ b)))))) := by decide

-- All four parity constraints follow by bit extraction; no SAT oracle or
-- enumerating 4096 masks is needed.
theorem free_complete : ∀ m : Mask, binarySum m=0 → ∀ i : Fin 12, maskSelected m i=selected (freeMask m) i := by
  intro m h i
  change ((0:BitVec 4) ^^^ (if m.getLsbD 0 then (4:BitVec 4) else 0) ^^^ (if m.getLsbD 1 then (5:BitVec 4) else 0) ^^^ (if m.getLsbD 2 then (6:BitVec 4) else 0) ^^^ (if m.getLsbD 3 then (7:BitVec 4) else 0) ^^^ (if m.getLsbD 4 then (8:BitVec 4) else 0) ^^^ (if m.getLsbD 5 then (9:BitVec 4) else 0) ^^^ (if m.getLsbD 6 then (10:BitVec 4) else 0) ^^^ (if m.getLsbD 7 then (11:BitVec 4) else 0) ^^^ (if m.getLsbD 8 then (12:BitVec 4) else 0) ^^^ (if m.getLsbD 9 then (13:BitVec 4) else 0) ^^^ (if m.getLsbD 10 then (14:BitVec 4) else 0) ^^^ (if m.getLsbD 11 then (15:BitVec 4) else 0))=0 at h
  have h0 := congrArg (fun x : BitVec 4 => x.getLsbD 0) h
  change ((0:BitVec 4) ^^^ (if m.getLsbD 0 then (4:BitVec 4) else 0) ^^^ (if m.getLsbD 1 then (5:BitVec 4) else 0) ^^^ (if m.getLsbD 2 then (6:BitVec 4) else 0) ^^^ (if m.getLsbD 3 then (7:BitVec 4) else 0) ^^^ (if m.getLsbD 4 then (8:BitVec 4) else 0) ^^^ (if m.getLsbD 5 then (9:BitVec 4) else 0) ^^^ (if m.getLsbD 6 then (10:BitVec 4) else 0) ^^^ (if m.getLsbD 7 then (11:BitVec 4) else 0) ^^^ (if m.getLsbD 8 then (12:BitVec 4) else 0) ^^^ (if m.getLsbD 9 then (13:BitVec 4) else 0) ^^^ (if m.getLsbD 10 then (14:BitVec 4) else 0) ^^^ (if m.getLsbD 11 then (15:BitVec 4) else 0)).getLsbD 0=(0:BitVec 4).getLsbD 0 at h0
  simp only [BitVec.getLsbD_xor,iteBit,BitVec.getLsbD_zero] at h0
  simp at h0
  have h1 := congrArg (fun x : BitVec 4 => x.getLsbD 1) h
  change ((0:BitVec 4) ^^^ (if m.getLsbD 0 then (4:BitVec 4) else 0) ^^^ (if m.getLsbD 1 then (5:BitVec 4) else 0) ^^^ (if m.getLsbD 2 then (6:BitVec 4) else 0) ^^^ (if m.getLsbD 3 then (7:BitVec 4) else 0) ^^^ (if m.getLsbD 4 then (8:BitVec 4) else 0) ^^^ (if m.getLsbD 5 then (9:BitVec 4) else 0) ^^^ (if m.getLsbD 6 then (10:BitVec 4) else 0) ^^^ (if m.getLsbD 7 then (11:BitVec 4) else 0) ^^^ (if m.getLsbD 8 then (12:BitVec 4) else 0) ^^^ (if m.getLsbD 9 then (13:BitVec 4) else 0) ^^^ (if m.getLsbD 10 then (14:BitVec 4) else 0) ^^^ (if m.getLsbD 11 then (15:BitVec 4) else 0)).getLsbD 1=(0:BitVec 4).getLsbD 1 at h1
  simp only [BitVec.getLsbD_xor,iteBit,BitVec.getLsbD_zero] at h1
  simp at h1
  have h2 := congrArg (fun x : BitVec 4 => x.getLsbD 2) h
  change ((0:BitVec 4) ^^^ (if m.getLsbD 0 then (4:BitVec 4) else 0) ^^^ (if m.getLsbD 1 then (5:BitVec 4) else 0) ^^^ (if m.getLsbD 2 then (6:BitVec 4) else 0) ^^^ (if m.getLsbD 3 then (7:BitVec 4) else 0) ^^^ (if m.getLsbD 4 then (8:BitVec 4) else 0) ^^^ (if m.getLsbD 5 then (9:BitVec 4) else 0) ^^^ (if m.getLsbD 6 then (10:BitVec 4) else 0) ^^^ (if m.getLsbD 7 then (11:BitVec 4) else 0) ^^^ (if m.getLsbD 8 then (12:BitVec 4) else 0) ^^^ (if m.getLsbD 9 then (13:BitVec 4) else 0) ^^^ (if m.getLsbD 10 then (14:BitVec 4) else 0) ^^^ (if m.getLsbD 11 then (15:BitVec 4) else 0)).getLsbD 2=(0:BitVec 4).getLsbD 2 at h2
  simp only [BitVec.getLsbD_xor,iteBit,BitVec.getLsbD_zero] at h2
  simp at h2
  have h3 := congrArg (fun x : BitVec 4 => x.getLsbD 3) h
  change ((0:BitVec 4) ^^^ (if m.getLsbD 0 then (4:BitVec 4) else 0) ^^^ (if m.getLsbD 1 then (5:BitVec 4) else 0) ^^^ (if m.getLsbD 2 then (6:BitVec 4) else 0) ^^^ (if m.getLsbD 3 then (7:BitVec 4) else 0) ^^^ (if m.getLsbD 4 then (8:BitVec 4) else 0) ^^^ (if m.getLsbD 5 then (9:BitVec 4) else 0) ^^^ (if m.getLsbD 6 then (10:BitVec 4) else 0) ^^^ (if m.getLsbD 7 then (11:BitVec 4) else 0) ^^^ (if m.getLsbD 8 then (12:BitVec 4) else 0) ^^^ (if m.getLsbD 9 then (13:BitVec 4) else 0) ^^^ (if m.getLsbD 10 then (14:BitVec 4) else 0) ^^^ (if m.getLsbD 11 then (15:BitVec 4) else 0)).getLsbD 3=(0:BitVec 4).getLsbD 3 at h3
  simp only [BitVec.getLsbD_xor,iteBit,BitVec.getLsbD_zero] at h3
  simp at h3
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · change m.getLsbD 0=parity8 ((151:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
    rw [h2,h0,h1]
    exact pivot0_xor (m.getLsbD 3) (m.getLsbD 5) (m.getLsbD 6) (m.getLsbD 7) (m.getLsbD 8) (m.getLsbD 9) (m.getLsbD 10) (m.getLsbD 11)
  · change m.getLsbD 1=parity8 ((171:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
    rw [h0]
    exact pivot1_xor (m.getLsbD 3) (m.getLsbD 5) (m.getLsbD 7) (m.getLsbD 9) (m.getLsbD 11)
  · change m.getLsbD 2=parity8 ((205:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
    rw [h1]
    exact pivot2_xor (m.getLsbD 3) (m.getLsbD 6) (m.getLsbD 7) (m.getLsbD 10) (m.getLsbD 11)
  · change m.getLsbD 3=parity8 ((1:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 4=parity8 ((254:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
    rw [h3]
    exact pivot4_xor (m.getLsbD 5) (m.getLsbD 6) (m.getLsbD 7) (m.getLsbD 8) (m.getLsbD 9) (m.getLsbD 10) (m.getLsbD 11)
  · change m.getLsbD 5=parity8 ((2:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 6=parity8 ((4:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 7=parity8 ((8:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 8=parity8 ((16:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 9=parity8 ((32:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 10=parity8 ((64:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp
  · change m.getLsbD 11=parity8 ((128:C) &&& freeMask m)
    simp only [parity8,parityPrefix,freeMask,BitVec.getLsbD_and,BitVec.getLsbD_append,BitVec.getLsbD_extractLsb']
    simp

-- Connect the XOR formulation to the original coordinate-sum definition.
theorem xorColumn_bit (m : Mask) (i : Fin 12) (k : Fin 4) :
    (xorColumn m i).getLsbD k.val = (maskSelected m i && ((bin i k).val==1)) := by
  revert i k
  intro i k
  unfold xorColumn
  cases h : maskSelected m i <;> simp only [h,Bool.false_eq_true,ite_true,ite_false,Bool.false_and,Bool.true_and]
  · exact BitVec.getLsbD_zero
  · have hh : ∀ i : Fin 12, ∀ k : Fin 4, (BitVec.ofNat 4 (i.val+4)).getLsbD k.val = ((bin i k).val==1) := by decide
    exact hh i k

theorem foldl_bit (m : Mask) (is : List (Fin 12)) (c : BitVec 4) (k : Fin 4) :
    (is.foldl (fun a i => a ^^^ xorColumn m i) c).getLsbD k.val =
      (c.getLsbD k.val ^^ ((coordSum ((is.filter (maskSelected m)).map bin) k % 2)==1)) := by
  induction is generalizing c with
  | nil => simp [coordSum]
  | cons i is ih =>
    simp only [List.foldl_cons,ih,BitVec.getLsbD_xor,xorColumn_bit,List.filter_cons]
    cases h : maskSelected m i <;> simp [h,coordSum]
    have hbin : (bin i k).val<2 := (bin i k).isLt
    have hb : (bin i k).val=0 ∨ (bin i k).val=1 := by omega
    rcases hb with hb|hb
    · simp [hb]
    · rw [hb]
      generalize hsum : (List.map ((fun x => (x k).val) ∘ bin) (List.filter (maskSelected m) is)).sum = n
      have hn : n%2=0 ∨ n%2=1 := by omega
      rcases hn with hn|hn
      · have hz : (1+n)%2=1 := by omega
        simp [hn,hz]
      · have hz : (1+n)%2=0 := by omega
        simp [hn,hz]

theorem mask_binary_equiv (m : Mask) : binarySum m=0 ↔ zeroSum ((idxs.filter (maskSelected m)).map bin) := by
  constructor
  · intro h k
    have hb := congrArg (fun c : BitVec 4 => c.getLsbD k.val) h
    rw [binarySum,foldl_bit] at hb
    simp at hb
    omega
  · intro h
    apply BitVec.eq_of_getLsbD_eq
    intro j hj
    let k : Fin 4 := ⟨j,hj⟩
    change (binarySum m).getLsbD k.val = (0:BitVec 4).getLsbD k.val
    rw [binarySum,foldl_bit,h k]
    simp

theorem every_binary_zero_mask (m : Mask) (h : zeroSum ((idxs.filter (maskSelected m)).map bin)) :
    ∃ u : C, ∀ i : Fin 12, maskSelected m i=selected u i :=
  ⟨freeMask m,free_complete m ((mask_binary_equiv m).mpr h)⟩

#print axioms free_complete
#print axioms foldl_bit
#print axioms mask_binary_equiv
#print axioms every_binary_zero_mask
end DavenportMaskCoverage117
