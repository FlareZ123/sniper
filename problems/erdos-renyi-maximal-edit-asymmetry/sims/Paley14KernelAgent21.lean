import Std.Tactic.BVDecide

namespace TruthTable
set_option maxHeartbeats 0
set_option exponentiation.threshold 20000
set_option maxRecDepth 8192

def col : (w : Nat) → Nat → BitVec (2^w)
  | 0, _ => 0
  | w+1, i =>
    let h : 2^w + 2^w = 2^(w+1) := by rw [Nat.pow_succ]; omega
    if i = w then (BitVec.allOnes (2^w) ++ (0 : BitVec (2^w))).cast h
    else (col w i ++ col w i).cast h

theorem col_bit (w i a : Nat) (hi : i < w) (ha : a < 2^w) :
  (col w i).getLsbD a = a.testBit i := by
  induction w generalizing a with
  | zero => omega
  | succ w ih =>
    have hp : 2^(w+1) = 2^w + 2^w := by rw [Nat.pow_succ]; omega
    rw [hp] at ha
    simp only [col, BitVec.getLsbD_cast]
    by_cases h : i = w
    · subst i
      simp only [ite_true, BitVec.getLsbD_cast, BitVec.getLsbD_append, BitVec.getLsbD_zero, BitVec.getLsbD_allOnes]
      by_cases hal : a < 2^w
      · rw [if_pos hal, Nat.testBit_lt_two_pow hal]; exact BitVec.getLsbD_zero
      · have hb : a - 2^w < 2^w := by omega
        have he : a = 2^w + (a - 2^w) := by omega
        have ht : a.testBit w = true := by
          rw [he, Nat.testBit_two_pow_add_eq, Nat.testBit_lt_two_pow hb]
          rfl
        rw [if_neg hal, ht]; exact decide_eq_true hb
    · have hlt : i < w := by omega
      simp only [h, ite_false, BitVec.getLsbD_cast, BitVec.getLsbD_append]
      by_cases hal : a < 2^w
      · rw [if_pos hal, ih a hlt hal]
      · have hb : a - 2^w < 2^w := by omega
        have he : a = 2^w + (a - 2^w) := by omega
        have ht : a.testBit i = (a - 2^w).testBit i := by
          calc
            a.testBit i = (2^w + (a - 2^w)).testBit i := congrArg (fun b => b.testBit i) he
            _ = (a - 2^w).testBit i := Nat.testBit_two_pow_add_gt hlt _
        rw [if_neg hal, ih (a - 2^w) hlt hb, ht]

end TruthTable

namespace Paley14

set_option maxHeartbeats 0
set_option exponentiation.threshold 20000
set_option maxRecDepth 8192

-- Vertices 0,...,12 are F_13, vertex 13 is infinity.
def baseRows : List Nat := [13850,11317,14442,12501,8619,9046,9900,11608,15024,13665,10947,13702,11021,8191]
def baseAdj (i j : Fin 14) : Bool := (baseRows.getD i.val 0).testBit j.val

def residues : List Nat := [1,3,4,9,10,12]
def paleyAdj (i j : Fin 14) : Bool := i != j && (i.val == 13 || j.val == 13 || residues.contains ((i.val + 13 - j.val) % 13))
theorem base_is_paley : ∀ i j : Fin 14, baseAdj i j = paleyAdj i j := by decide

def adj (x : BitVec 14) (i j : Fin 14) : Bool := if i = j then false else baseAdj i j ^^ x.getLsbD i.val ^^ x.getLsbD j.val

structure Cert where
  perm : List Nat
  twist : BitVec 14

-- All certificates carry an explicit inverse-free finite bijection check.
def Cert.p (c : Cert) (i : Fin 14) : Fin 14 := Fin.ofNat 14 (c.perm.getD i.val 0)
def Cert.good (c : Cert) : Prop :=
  (∀ i j : Fin 14, c.p i = c.p j → i = j) ∧
  (∀ j : Fin 14, ∃ i : Fin 14, c.p i = j) ∧
  (∃ i : Fin 14, c.p i ≠ i) ∧
  (∀ i j : Fin 14, (baseAdj i j ^^ baseAdj (c.p i) (c.p j)) = (c.twist.getLsbD i.val ^^ c.twist.getLsbD j.val))

instance (c : Cert) : Decidable c.good := by unfold Cert.good; infer_instance

def Cert.resid (c : Cert) (x : BitVec 14) (i : Fin 14) : Bool :=
  x.getLsbD i.val ^^ x.getLsbD (c.p i).val ^^ c.twist.getLsbD i.val

def Cert.stable (c : Cert) (x : BitVec 14) : Bool :=
  (List.finRange 14).all (fun i => c.resid x i == c.resid x 0)

private theorem parity (a b c d e f g h : Bool) :
  ((a ^^ b) = (g ^^ h)) → (((c ^^ d) ^^ g) = ((e ^^ f) ^^ h)) →
  ((a ^^ c ^^ e) = (b ^^ d ^^ f)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;> decide

-- If the finite signed-automorphism certificate passes, stability really is
-- ordinary graph symmetry, not merely two-graph symmetry.
theorem cert_sound (c : Cert) (x : BitVec 14) (hg : c.good) (hs : c.stable x = true) :
  Function.Injective c.p ∧ Function.Surjective c.p ∧ (∃ i, c.p i ≠ i) ∧
  ∀ i j, adj x i j = adj x (c.p i) (c.p j) := by
  rcases hg with ⟨hinj, hsurj, hnon, hbase⟩
  refine ⟨hinj, hsurj, hnon, ?_⟩
  intro i j
  by_cases h : i = j
  · subst j; simp [adj]
  · have hp : c.p i ≠ c.p j := fun e => h (hinj i j e)
    have h1 := (List.all_eq_true.mp hs) i (List.mem_finRange _)
    have h2 := (List.all_eq_true.mp hs) j (List.mem_finRange _)
    have heq : c.resid x i = c.resid x j := (beq_iff_eq.mp h1).trans (beq_iff_eq.mp h2).symm
    have hb := hbase i j
    simp only [adj, if_neg h, if_neg hp]
    unfold Cert.resid at heq
    exact parity _ _ _ _ _ _ _ _ hb heq

-- A whole truth table is a BitVec of length 2^14. No trusted native_decide
-- or SAT oracle is used: the kernel evaluates a closed bitwise union.
abbrev Table := BitVec (2^14)

def tconst (b : Bool) : Table := if b then BitVec.allOnes _ else 0

theorem tconst_bit (b : Bool) (a : Nat) (ha : a < 2^14) :
  (tconst b).getLsbD a = b := by
  cases b
  · exact BitVec.getLsbD_zero
  · change (BitVec.allOnes (2^14)).getLsbD a = true
    rw [BitVec.getLsbD_allOnes]
    exact decide_eq_true ha

def Cert.residMask (c : Cert) (i : Fin 14) : Table :=
  TruthTable.col 14 i.val ^^^ TruthTable.col 14 (c.p i).val ^^^ tconst (c.twist.getLsbD i.val)

theorem residMask_bit (c : Cert) (x : BitVec 14) (i : Fin 14) :
  (c.residMask i).getLsbD x.toNat = c.resid x i := by
  unfold Cert.residMask
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_xor,
    TruthTable.col_bit _ _ _ i.isLt x.isLt,
    TruthTable.col_bit _ _ _ (c.p i).isLt x.isLt,
    tconst_bit _ _ x.isLt]
  rfl

def Cert.stableMask (c : Cert) : Table :=
  (List.finRange 14).foldr (fun i r => ~~~(c.residMask i ^^^ c.residMask 0) &&& r) (BitVec.allOnes _)

theorem stableMask_bit (c : Cert) (x : BitVec 14) :
  c.stableMask.getLsbD x.toNat = c.stable x := by
  unfold Cert.stableMask Cert.stable
  generalize List.finRange 14 = l
  induction l with
  | nil =>
    change (BitVec.allOnes (2^14)).getLsbD x.toNat = true
    rw [BitVec.getLsbD_allOnes]
    exact decide_eq_true x.isLt
  | cons i l ih =>
    simp only [List.foldr_cons, BitVec.getLsbD_and, BitVec.getLsbD_not,
      BitVec.getLsbD_xor, residMask_bit, List.all_cons, ih, decide_eq_true x.isLt, Bool.true_and]
    cases c.resid x i <;> cases c.resid x 0 <;> rfl

def unionMask (l : List Cert) : Table := l.foldr (fun c r => c.stableMask ||| r) 0

theorem unionMask_bit (l : List Cert) (x : BitVec 14) :
  (unionMask l).getLsbD x.toNat = l.any (fun c => c.stable x) := by
  induction l with
  | nil => exact BitVec.getLsbD_zero
  | cons c l ih =>
    simp only [unionMask, List.foldr_cons, BitVec.getLsbD_or, stableMask_bit, List.any_cons]
    exact congrArg (fun z => c.stable x || z) ih

theorem cover_of_union (l : List Cert) (h : unionMask l = BitVec.allOnes _) (x : BitVec 14) :
  l.any (fun c => c.stable x) = true := by
  rw [← unionMask_bit, h, BitVec.getLsbD_allOnes]
  exact decide_eq_true x.isLt

#print axioms TruthTable.col_bit
#print axioms base_is_paley
#print axioms cert_sound
#print axioms cover_of_union

def cs0 : List Cert := [
  ⟨[13, 1, 7, 9, 10, 8, 11, 2, 5, 3, 4, 6, 12, 0], 2532#14⟩,
  ⟨[13, 10, 5, 12, 9, 2, 6, 7, 11, 4, 1, 8, 3, 0], 2532#14⟩,
  ⟨[0, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 13], 0#14⟩,
  ⟨[12, 2, 1, 6, 10, 5, 3, 13, 11, 9, 4, 8, 0, 7], 11736#14⟩,
  ⟨[12, 10, 4, 13, 2, 9, 7, 6, 8, 5, 1, 11, 0, 3], 3874#14⟩,
  ⟨[2, 12, 0, 8, 4, 9, 11, 13, 3, 5, 10, 6, 1, 7], 11736#14⟩,
  ⟨[0, 2, 1, 12, 6, 13, 4, 11, 9, 8, 10, 7, 3, 5], 9078#14⟩
]
theorem good0 : cs0.all (fun c => decide c.good) = true := by decide

def cs1 : List Cert := [
  ⟨[9, 4, 11, 8, 1, 5, 6, 10, 3, 0, 7, 2, 13, 12], 1266#14⟩,
  ⟨[5, 11, 2, 3, 7, 0, 10, 4, 12, 13, 6, 1, 8, 9], 2206#14⟩,
  ⟨[9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 12, 11, 10, 13], 0#14⟩,
  ⟨[7, 1, 4, 10, 2, 13, 8, 0, 6, 9, 3, 12, 11, 5], 9078#14⟩,
  ⟨[2, 8, 0, 13, 6, 11, 4, 7, 1, 10, 9, 5, 12, 3], 3874#14⟩,
  ⟨[1, 0, 5, 9, 4, 2, 13, 10, 8, 3, 7, 12, 11, 6], 9964#14⟩,
  ⟨[0, 3, 9, 1, 13, 7, 12, 5, 8, 2, 11, 10, 6, 4], 7748#14⟩
]
theorem good1 : cs1.all (fun c => decide c.good) = true := by decide

def cs2 : List Cert := [
  ⟨[8, 7, 6, 5, 4, 3, 2, 1, 0, 12, 11, 10, 9, 13], 0#14⟩,
  ⟨[8, 5, 12, 7, 13, 1, 9, 3, 0, 6, 10, 11, 2, 4], 7748#14⟩,
  ⟨[11, 1, 8, 4, 3, 12, 6, 9, 2, 7, 13, 0, 5, 10], 4412#14⟩,
  ⟨[4, 6, 13, 11, 0, 5, 1, 9, 10, 7, 8, 3, 12, 2], 14446#14⟩,
  ⟨[3, 6, 10, 0, 11, 12, 1, 7, 13, 9, 2, 4, 5, 8], 15280#14⟩,
  ⟨[0, 11, 13, 6, 4, 12, 3, 8, 7, 10, 9, 1, 5, 2], 14446#14⟩,
  ⟨[0, 6, 8, 9, 7, 10, 1, 4, 2, 3, 5, 11, 13, 12], 1266#14⟩
]
theorem good2 : cs2.all (fun c => decide c.good) = true := by decide

def cs3 : List Cert := [
  ⟨[7, 6, 5, 4, 3, 2, 1, 0, 12, 11, 10, 9, 8, 13], 0#14⟩,
  ⟨[6, 4, 7, 11, 1, 12, 0, 2, 8, 13, 10, 3, 5, 9], 2206#14⟩,
  ⟨[5, 13, 10, 12, 4, 0, 8, 9, 6, 7, 2, 11, 3, 1], 5064#14⟩,
  ⟨[3, 2, 1, 0, 12, 11, 10, 9, 8, 7, 6, 5, 4, 13], 0#14⟩,
  ⟨[11, 12, 7, 3, 8, 10, 13, 2, 4, 9, 5, 0, 1, 6], 9964#14⟩,
  ⟨[10, 13, 5, 3, 11, 2, 7, 6, 9, 8, 0, 4, 12, 1], 5064#14⟩,
  ⟨[10, 1, 2, 6, 12, 9, 3, 11, 13, 5, 0, 7, 4, 8], 15280#14⟩
]
theorem good3 : cs3.all (fun c => decide c.good) = true := by decide

def cs4 : List Cert := [
  ⟨[6, 12, 2, 9, 5, 4, 0, 7, 10, 3, 8, 13, 1, 11], 15750#14⟩,
  ⟨[4, 2, 1, 3, 0, 9, 6, 8, 7, 5, 12, 13, 10, 11], 15750#14⟩,
  ⟨[1, 0, 2, 12, 8, 5, 7, 6, 4, 11, 13, 9, 3, 10], 4412#14⟩,
  ⟨[13, 9, 11, 3, 12, 7, 8, 5, 6, 1, 10, 2, 4, 0], 2532#14⟩,
  ⟨[13, 4, 2, 10, 1, 6, 5, 8, 7, 12, 3, 11, 9, 0], 2532#14⟩,
  ⟨[0, 13, 2, 8, 10, 11, 9, 12, 3, 6, 4, 5, 7, 1], 5064#14⟩,
  ⟨[0, 7, 3, 2, 11, 5, 8, 1, 6, 13, 12, 4, 10, 9], 2206#14⟩
]
theorem good4 : cs4.all (fun c => decide c.good) = true := by decide

def cs5 : List Cert := [
  ⟨[12, 1, 11, 7, 4, 6, 5, 3, 10, 13, 8, 2, 0, 9], 2206#14⟩,
  ⟨[9, 1, 10, 5, 6, 3, 4, 12, 8, 0, 2, 13, 7, 11], 15750#14⟩,
  ⟨[7, 9, 2, 13, 4, 10, 12, 0, 11, 1, 5, 8, 6, 3], 3874#14⟩,
  ⟨[0, 8, 12, 4, 3, 6, 5, 10, 1, 9, 7, 13, 2, 11], 15750#14⟩,
  ⟨[11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 12, 13], 0#14⟩,
  ⟨[11, 5, 3, 2, 4, 1, 10, 7, 9, 8, 6, 0, 13, 12], 1266#14⟩,
  ⟨[9, 3, 13, 1, 8, 6, 5, 7, 4, 0, 10, 12, 11, 2], 14446#14⟩
]
theorem good5 : cs5.all (fun c => decide c.good) = true := by decide

def cs6 : List Cert := [
  ⟨[7, 11, 3, 2, 5, 4, 9, 0, 8, 6, 13, 1, 12, 10], 4412#14⟩,
  ⟨[5, 1, 6, 8, 13, 0, 2, 7, 3, 11, 12, 9, 10, 4], 7748#14⟩,
  ⟨[13, 3, 8, 1, 4, 11, 7, 6, 2, 9, 12, 5, 10, 0], 2532#14⟩,
  ⟨[13, 12, 6, 4, 3, 5, 2, 11, 8, 10, 9, 7, 1, 0], 2532#14⟩,
  ⟨[0, 1, 5, 11, 8, 2, 10, 13, 4, 12, 6, 3, 9, 7], 11736#14⟩,
  ⟨[0, 9, 4, 5, 2, 3, 11, 7, 12, 1, 13, 6, 8, 10], 4412#14⟩,
  ⟨[0, 10, 6, 3, 5, 4, 2, 9, 13, 7, 1, 12, 11, 8], 15280#14⟩
]
theorem good6 : cs6.all (fun c => decide c.good) = true := by decide

def cs7 : List Cert := [
  ⟨[0, 5, 7, 13, 12, 1, 6, 2, 10, 11, 8, 9, 4, 3], 3874#14⟩,
  ⟨[0, 4, 10, 7, 1, 9, 13, 3, 11, 5, 2, 8, 12, 6], 9964#14⟩,
  ⟨[12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 13], 0#14⟩,
  ⟨[12, 4, 8, 3, 1, 13, 9, 7, 2, 6, 11, 10, 0, 5], 9078#14⟩,
  ⟨[12, 8, 2, 5, 11, 3, 13, 9, 1, 7, 10, 4, 0, 6], 9964#14⟩,
  ⟨[11, 13, 4, 9, 2, 5, 12, 8, 7, 3, 10, 0, 6, 1], 5064#14⟩,
  ⟨[11, 6, 2, 7, 9, 13, 1, 3, 8, 4, 12, 0, 10, 5], 9078#14⟩
]
theorem good7 : cs7.all (fun c => decide c.good) = true := by decide

def cs8 : List Cert := [
  ⟨[10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 12, 11, 13], 0#14⟩,
  ⟨[10, 2, 1, 4, 3, 8, 12, 7, 5, 13, 0, 11, 6, 9], 2206#14⟩,
  ⟨[10, 5, 13, 12, 7, 1, 11, 4, 8, 9, 0, 6, 3, 2], 14446#14⟩,
  ⟨[10, 8, 9, 11, 4, 13, 6, 12, 1, 2, 0, 3, 7, 5], 9078#14⟩,
  ⟨[9, 5, 2, 4, 3, 1, 8, 13, 6, 0, 11, 10, 12, 7], 11736#14⟩,
  ⟨[9, 6, 12, 3, 4, 8, 1, 11, 5, 0, 13, 7, 2, 10], 4412#14⟩,
  ⟨[8, 3, 4, 1, 2, 10, 6, 11, 0, 13, 5, 7, 12, 9], 2206#14⟩
]
theorem good8 : cs8.all (fun c => decide c.good) = true := by decide

def cs9 : List Cert := [
  ⟨[8, 1, 13, 3, 9, 11, 12, 10, 0, 4, 7, 5, 6, 2], 14446#14⟩,
  ⟨[8, 11, 9, 10, 12, 5, 13, 7, 0, 2, 3, 1, 4, 6], 9964#14⟩,
  ⟨[8, 10, 2, 11, 6, 7, 4, 5, 0, 9, 1, 3, 13, 12], 1266#14⟩,
  ⟨[7, 12, 13, 5, 10, 3, 6, 0, 9, 8, 4, 11, 1, 2], 14446#14⟩,
  ⟨[7, 8, 10, 3, 13, 5, 11, 0, 1, 12, 2, 6, 9, 4], 7748#14⟩,
  ⟨[6, 5, 4, 3, 2, 1, 0, 12, 11, 10, 9, 8, 7, 13], 0#14⟩,
  ⟨[6, 7, 5, 8, 12, 2, 0, 1, 3, 9, 13, 11, 4, 10], 4412#14⟩
]
theorem good9 : cs9.all (fun c => decide c.good) = true := by decide

def cs10 : List Cert := [
  ⟨[6, 2, 1, 10, 4, 7, 0, 5, 13, 11, 3, 9, 12, 8], 15280#14⟩,
  ⟨[6, 1, 12, 13, 7, 5, 0, 4, 9, 8, 11, 10, 2, 3], 3874#14⟩,
  ⟨[5, 4, 3, 2, 1, 0, 12, 11, 10, 9, 8, 7, 6, 13], 0#14⟩,
  ⟨[5, 9, 12, 10, 11, 0, 6, 13, 8, 1, 3, 4, 2, 7], 11736#14⟩,
  ⟨[5, 7, 8, 6, 9, 0, 3, 1, 2, 4, 10, 13, 12, 11], 15750#14⟩,
  ⟨[4, 3, 2, 1, 0, 12, 11, 10, 9, 8, 7, 6, 5, 13], 0#14⟩,
  ⟨[4, 13, 11, 6, 0, 10, 3, 7, 8, 12, 5, 2, 9, 1], 5064#14⟩
]
theorem good10 : cs10.all (fun c => decide c.good) = true := by decide

def cs11 : List Cert := [
  ⟨[4, 11, 6, 13, 0, 8, 2, 12, 5, 9, 10, 1, 7, 3], 3874#14⟩,
  ⟨[4, 1, 3, 2, 0, 7, 13, 5, 12, 10, 9, 11, 8, 6], 9964#14⟩,
  ⟨[3, 10, 7, 0, 4, 5, 9, 2, 12, 6, 1, 13, 8, 11], 15750#14⟩,
  ⟨[3, 9, 6, 0, 8, 13, 2, 10, 4, 1, 7, 11, 12, 5], 9078#14⟩,
  ⟨[3, 7, 2, 0, 13, 8, 6, 1, 5, 10, 9, 12, 11, 4], 7748#14⟩,
  ⟨[3, 1, 9, 0, 5, 4, 7, 6, 11, 2, 10, 8, 13, 12], 1266#14⟩,
  ⟨[2, 1, 0, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 13], 0#14⟩
]
theorem good11 : cs11.all (fun c => decide c.good) = true := by decide

def cs12 : List Cert := [
  ⟨[2, 13, 0, 7, 5, 4, 6, 3, 12, 9, 11, 10, 8, 1], 5064#14⟩,
  ⟨[2, 3, 0, 1, 9, 5, 10, 12, 13, 4, 6, 11, 7, 8], 15280#14⟩,
  ⟨[2, 7, 0, 3, 10, 6, 5, 1, 8, 11, 4, 9, 13, 12], 1266#14⟩,
  ⟨[1, 0, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 13], 0#14⟩,
  ⟨[1, 0, 9, 3, 6, 12, 4, 13, 10, 2, 8, 11, 5, 7], 11736#14⟩,
  ⟨[1, 0, 3, 2, 7, 11, 6, 4, 13, 12, 10, 5, 9, 8], 15280#14⟩,
  ⟨[1, 0, 11, 5, 13, 3, 10, 8, 7, 9, 6, 2, 12, 4], 7748#14⟩
]
theorem good12 : cs12.all (fun c => decide c.good) = true := by decide

def cs13 : List Cert := [
  ⟨[8, 11, 2, 5, 3, 4, 6, 12, 13, 1, 7, 9, 10, 0], 15280#14⟩,
  ⟨[5, 3, 4, 6, 12, 13, 1, 7, 9, 10, 8, 11, 2, 0], 9078#14⟩,
  ⟨[11, 3, 12, 7, 8, 5, 6, 1, 10, 2, 4, 13, 9, 0], 15750#14⟩,
  ⟨[2, 4, 13, 9, 11, 3, 12, 7, 8, 5, 6, 1, 10, 0], 14446#14⟩,
  ⟨[9, 2, 6, 7, 11, 4, 1, 8, 3, 13, 10, 5, 12, 0], 2206#14⟩,
  ⟨[4, 1, 8, 3, 13, 10, 5, 12, 9, 2, 6, 7, 11, 0], 7748#14⟩,
  ⟨[7, 6, 2, 9, 12, 5, 10, 13, 3, 8, 1, 4, 11, 0], 11736#14⟩
]
theorem good13 : cs13.all (fun c => decide c.good) = true := by decide

def cs14 : List Cert := [
  ⟨[6, 2, 9, 12, 5, 10, 13, 3, 8, 1, 4, 11, 7, 0], 9964#14⟩,
  ⟨[10, 1, 6, 5, 8, 7, 12, 3, 11, 9, 13, 4, 2, 0], 4412#14⟩,
  ⟨[3, 11, 9, 13, 4, 2, 10, 1, 6, 5, 8, 7, 12, 0], 3874#14⟩,
  ⟨[1, 13, 12, 6, 4, 3, 5, 2, 11, 8, 10, 9, 7, 0], 5064#14⟩,
  ⟨[12, 6, 4, 3, 5, 2, 11, 8, 10, 9, 7, 1, 13, 0], 1266#14⟩,
  ⟨[0, 9, 5, 1, 10, 6, 2, 11, 7, 3, 12, 8, 4, 13], 0#14⟩,
  ⟨[0, 10, 3, 7, 8, 12, 5, 2, 9, 4, 13, 11, 6, 1], 4412#14⟩
]
theorem good14 : cs14.all (fun c => decide c.good) = true := by decide

def cs15 : List Cert := [
  ⟨[0, 4, 12, 10, 13, 5, 3, 11, 2, 7, 6, 9, 8, 1], 7748#14⟩,
  ⟨[0, 8, 4, 9, 11, 13, 3, 5, 10, 6, 1, 2, 12, 7], 9078#14⟩,
  ⟨[0, 6, 13, 8, 1, 3, 4, 2, 5, 9, 12, 10, 11, 7], 14446#14⟩,
  ⟨[0, 11, 6, 10, 2, 1, 4, 3, 8, 12, 7, 5, 13, 9], 1266#14⟩,
  ⟨[0, 12, 1, 11, 7, 4, 6, 5, 3, 10, 13, 8, 2, 9], 4412#14⟩,
  ⟨[0, 5, 13, 11, 3, 9, 12, 6, 2, 1, 10, 4, 7, 8], 14446#14⟩,
  ⟨[0, 1, 9, 5, 10, 12, 13, 4, 6, 11, 7, 2, 3, 8], 9964#14⟩
]
theorem good15 : cs15.all (fun c => decide c.good) = true := by decide

def cs16 : List Cert := [
  ⟨[0, 3, 1, 2, 4, 10, 13, 12, 5, 7, 8, 6, 9, 11], 9964#14⟩,
  ⟨[0, 7, 10, 3, 8, 13, 1, 6, 12, 2, 9, 5, 4, 11], 9078#14⟩,
  ⟨[0, 12, 10, 4, 13, 2, 9, 7, 6, 8, 5, 1, 11, 3], 7748#14⟩,
  ⟨[0, 8, 2, 12, 5, 9, 10, 1, 7, 4, 11, 6, 13, 3], 1266#14⟩,
  ⟨[9, 5, 1, 10, 6, 2, 11, 7, 3, 12, 8, 4, 0, 13], 0#14⟩,
  ⟨[3, 6, 9, 12, 2, 5, 8, 11, 1, 4, 7, 10, 0, 13], 0#14⟩,
  ⟨[10, 6, 3, 5, 4, 2, 9, 13, 7, 1, 12, 11, 0, 8], 11736#14⟩
]
theorem good16 : cs16.all (fun c => decide c.good) = true := by decide

def cs17 : List Cert := [
  ⟨[5, 13, 11, 3, 9, 12, 6, 2, 1, 10, 4, 7, 0, 8], 5064#14⟩,
  ⟨[7, 10, 3, 8, 13, 1, 6, 12, 2, 9, 5, 4, 0, 11], 7748#14⟩,
  ⟨[4, 5, 9, 2, 12, 6, 1, 13, 8, 3, 10, 7, 0, 11], 11736#14⟩,
  ⟨[8, 13, 2, 10, 4, 1, 7, 11, 12, 3, 9, 6, 0, 5], 5064#14⟩,
  ⟨[2, 1, 12, 6, 13, 4, 11, 9, 8, 10, 7, 3, 0, 5], 7748#14⟩,
  ⟨[11, 1, 5, 8, 6, 7, 9, 2, 13, 4, 10, 12, 0, 3], 15280#14⟩,
  ⟨[1, 12, 2, 6, 9, 7, 8, 10, 3, 13, 5, 11, 0, 4], 2206#14⟩
]
theorem good17 : cs17.all (fun c => decide c.good) = true := by decide

def cs18 : List Cert := [
  ⟨[6, 10, 11, 2, 8, 5, 12, 7, 13, 1, 9, 3, 0, 4], 15280#14⟩,
  ⟨[5, 1, 10, 6, 2, 11, 7, 3, 12, 8, 4, 0, 9, 13], 0#14⟩,
  ⟨[6, 9, 12, 2, 5, 8, 11, 1, 4, 7, 10, 0, 3, 13], 0#14⟩,
  ⟨[1, 11, 7, 4, 6, 5, 3, 10, 13, 8, 2, 0, 12, 9], 15280#14⟩,
  ⟨[8, 13, 10, 3, 5, 6, 4, 7, 11, 1, 12, 0, 2, 9], 5064#14⟩,
  ⟨[3, 9, 13, 11, 4, 6, 7, 5, 8, 12, 2, 0, 1, 10], 14446#14⟩,
  ⟨[4, 5, 2, 3, 11, 7, 12, 1, 13, 6, 8, 0, 9, 10], 15280#14⟩
]
theorem good18 : cs18.all (fun c => decide c.good) = true := by decide

def cs19 : List Cert := [
  ⟨[2, 7, 11, 6, 4, 13, 12, 10, 5, 9, 1, 0, 3, 8], 9078#14⟩,
  ⟨[7, 13, 12, 1, 6, 2, 10, 11, 8, 9, 4, 0, 5, 3], 5064#14⟩,
  ⟨[10, 4, 13, 2, 9, 7, 6, 8, 5, 1, 11, 0, 12, 3], 14446#14⟩,
  ⟨[9, 4, 2, 13, 10, 8, 3, 7, 12, 11, 1, 0, 5, 6], 3874#14⟩,
  ⟨[1, 10, 6, 2, 11, 7, 3, 12, 8, 4, 0, 9, 5, 13], 0#14⟩,
  ⟨[9, 12, 2, 5, 8, 11, 1, 4, 7, 10, 0, 3, 6, 13], 0#14⟩,
  ⟨[8, 1, 3, 4, 2, 5, 9, 12, 10, 11, 0, 6, 13, 7], 1266#14⟩
]
theorem good19 : cs19.all (fun c => decide c.good) = true := by decide

def cs20 : List Cert := [
  ⟨[7, 12, 8, 3, 4, 1, 2, 10, 6, 11, 0, 13, 5, 9], 15750#14⟩,
  ⟨[4, 3, 6, 5, 10, 1, 9, 7, 13, 2, 0, 8, 12, 11], 15280#14⟩,
  ⟨[2, 4, 10, 13, 12, 5, 7, 8, 6, 9, 0, 3, 1, 11], 3874#14⟩,
  ⟨[6, 4, 12, 3, 8, 7, 10, 9, 1, 5, 0, 11, 13, 2], 1266#14⟩,
  ⟨[3, 13, 8, 10, 2, 11, 6, 7, 4, 5, 0, 9, 1, 12], 5064#14⟩,
  ⟨[5, 3, 2, 4, 1, 10, 7, 9, 8, 6, 0, 13, 11, 12], 15750#14⟩,
  ⟨[6, 10, 5, 3, 13, 11, 9, 4, 8, 0, 12, 2, 1, 7], 7748#14⟩
]
theorem good20 : cs20.all (fun c => decide c.good) = true := by decide

def cs21 : List Cert := [
  ⟨[8, 2, 10, 13, 4, 12, 6, 3, 9, 0, 1, 5, 11, 7], 3874#14⟩,
  ⟨[2, 7, 9, 13, 1, 3, 8, 4, 12, 0, 10, 11, 6, 5], 3874#14⟩,
  ⟨[3, 1, 13, 9, 7, 2, 6, 11, 10, 0, 12, 4, 8, 5], 14446#14⟩,
  ⟨[4, 7, 1, 10, 9, 5, 12, 2, 8, 0, 13, 6, 11, 3], 4412#14⟩,
  ⟨[1, 9, 13, 3, 11, 5, 2, 8, 12, 0, 4, 10, 7, 6], 14446#14⟩,
  ⟨[7, 3, 8, 10, 13, 2, 4, 9, 5, 0, 1, 11, 12, 6], 7748#14⟩,
  ⟨[5, 1, 8, 11, 4, 9, 13, 2, 7, 0, 3, 10, 6, 12], 9964#14⟩
]
theorem good21 : cs21.all (fun c => decide c.good) = true := by decide

def cs22 : List Cert := [
  ⟨[6, 2, 11, 7, 3, 12, 8, 4, 0, 9, 5, 1, 10, 13], 0#14⟩,
  ⟨[2, 5, 8, 11, 1, 4, 7, 10, 0, 3, 6, 9, 12, 13], 0#14⟩,
  ⟨[5, 2, 4, 3, 1, 8, 13, 6, 0, 11, 10, 12, 9, 7], 9964#14⟩,
  ⟨[4, 13, 10, 2, 8, 11, 5, 1, 0, 9, 3, 6, 12, 7], 5064#14⟩,
  ⟨[3, 13, 1, 8, 6, 5, 7, 4, 0, 10, 12, 11, 9, 2], 5064#14⟩,
  ⟨[7, 1, 10, 9, 5, 12, 2, 8, 0, 13, 6, 11, 4, 3], 2206#14⟩,
  ⟨[1, 8, 11, 4, 9, 13, 2, 7, 0, 3, 10, 6, 5, 12], 9078#14⟩
]
theorem good22 : cs22.all (fun c => decide c.good) = true := by decide

def cs23 : List Cert := [
  ⟨[2, 11, 7, 3, 12, 8, 4, 0, 9, 5, 1, 10, 6, 13], 0#14⟩,
  ⟨[5, 8, 11, 1, 4, 7, 10, 0, 3, 6, 9, 12, 2, 13], 0#14⟩,
  ⟨[3, 11, 2, 7, 6, 9, 8, 0, 4, 12, 10, 13, 5, 1], 15750#14⟩,
  ⟨[4, 3, 8, 12, 7, 5, 13, 0, 11, 6, 10, 2, 1, 9], 9964#14⟩,
  ⟨[6, 1, 13, 8, 3, 10, 7, 0, 4, 5, 9, 2, 12, 11], 14446#14⟩,
  ⟨[1, 7, 11, 12, 3, 9, 6, 0, 8, 13, 2, 10, 4, 5], 2206#14⟩,
  ⟨[4, 1, 2, 10, 6, 11, 0, 13, 5, 7, 12, 8, 3, 9], 11736#14⟩
]
theorem good23 : cs23.all (fun c => decide c.good) = true := by decide

def cs24 : List Cert := [
  ⟨[1, 6, 13, 12, 4, 10, 0, 7, 3, 2, 11, 5, 8, 9], 14446#14⟩,
  ⟨[3, 12, 4, 6, 13, 11, 0, 5, 1, 9, 10, 7, 8, 2], 7748#14⟩,
  ⟨[5, 8, 2, 11, 10, 6, 0, 3, 9, 1, 13, 7, 12, 4], 4412#14⟩,
  ⟨[2, 11, 6, 7, 4, 5, 0, 9, 1, 3, 13, 8, 10, 12], 4412#14⟩,
  ⟨[3, 6, 4, 5, 7, 0, 13, 2, 8, 10, 11, 9, 12, 1], 9964#14⟩,
  ⟨[4, 8, 1, 11, 5, 0, 13, 7, 2, 9, 6, 12, 3, 10], 9964#14⟩,
  ⟨[2, 3, 5, 11, 13, 0, 6, 8, 9, 7, 10, 1, 4, 12], 7748#14⟩
]
theorem good24 : cs24.all (fun c => decide c.good) = true := by decide

def cs25 : List Cert := [
  ⟨[1, 5, 6, 10, 3, 0, 7, 2, 13, 9, 4, 11, 8, 12], 15280#14⟩,
  ⟨[3, 12, 8, 4, 0, 9, 5, 1, 10, 6, 2, 11, 7, 13], 0#14⟩,
  ⟨[1, 4, 7, 10, 0, 3, 6, 9, 12, 2, 5, 8, 11, 13], 0#14⟩,
  ⟨[2, 5, 4, 9, 0, 8, 6, 13, 1, 12, 7, 11, 3, 10], 11736#14⟩,
  ⟨[2, 1, 3, 0, 9, 6, 8, 7, 5, 12, 13, 10, 4, 11], 4412#14⟩,
  ⟨[1, 3, 2, 0, 7, 13, 5, 12, 10, 9, 11, 8, 4, 6], 9078#14⟩,
  ⟨[1, 2, 0, 3, 7, 10, 8, 9, 11, 4, 13, 6, 12, 5], 4412#14⟩
]
theorem good25 : cs25.all (fun c => decide c.good) = true := by decide

def certs : List Cert := cs0 ++ cs1 ++ cs2 ++ cs3 ++ cs4 ++ cs5 ++ cs6 ++ cs7 ++ cs8 ++ cs9 ++ cs10 ++ cs11 ++ cs12 ++ cs13 ++ cs14 ++ cs15 ++ cs16 ++ cs17 ++ cs18 ++ cs19 ++ cs20 ++ cs21 ++ cs22 ++ cs23 ++ cs24 ++ cs25
theorem all_good : certs.all (fun c => decide c.good) = true := by
  simp only [certs, List.all_append, good0, good1, good2, good3, good4, good5, good6, good7, good8, good9, good10, good11, good12, good13, good14, good15, good16, good17, good18, good19, good20, good21, good22, good23, good24, good25, Bool.true_and]
theorem union_all : unionMask certs = BitVec.allOnes _ := by decide

-- This is the actual graph assertion for every switch (not just a sign-vector count).
theorem all_switches_symmetric (x : BitVec 14) :
  ∃ p : Fin 14 → Fin 14, Function.Injective p ∧ Function.Surjective p ∧
    (∃ i, p i ≠ i) ∧ ∀ i j, adj x i j = adj x (p i) (p j) := by
  obtain ⟨c, hc, hstable⟩ := List.any_eq_true.mp (cover_of_union certs union_all x)
  have hg := of_decide_eq_true (List.all_eq_true.mp all_good c hc)
  exact ⟨c.p, cert_sound c x hg hstable⟩

#print axioms all_good
#print axioms union_all
#print axioms all_switches_symmetric
end Paley14
