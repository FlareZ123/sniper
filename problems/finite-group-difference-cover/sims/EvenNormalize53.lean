import Std

/-! Literal common-translation normalization for finite binary covers.
Representation counts enumerate all ordered pairs in the actual lists.
Even-cardinality XOR sums are preserved, and a common point moves to zero.
The statements hold in every bit width, including the rank-ten quotient
and rank-eleven ambient cases. -/
noncomputable section
namespace EvenNormalize53

def shift (c : BitVec n) (A : List (BitVec n)) : List (BitVec n) :=
  A.map fun a => a ^^^ c

def pairSums (A B : List (BitVec n)) : List (BitVec n) :=
  A.flatMap fun a => B.map fun b => a ^^^ b

def representations (A B : List (BitVec n)) (x : BitVec n) : Nat :=
  (pairSums A B).count x

def excess (A B : List (BitVec n)) (x : BitVec n) : Int :=
  (representations A B x : Int) - 1

def xorTotal : List (BitVec n) → BitVec n
  | [] => 0#n
  | a :: A => a ^^^ xorTotal A

def repeatedXor (c : BitVec n) : Nat → BitVec n
  | 0 => 0#n
  | k+1 => c ^^^ repeatedXor c k

theorem xor_shuffle (a b c d : BitVec n) :
    (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  have h : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide
  apply BitVec.eq_of_getLsbD_eq
  intro i _hi
  simp only [BitVec.getLsbD_xor]
  exact h _ _ _ _

theorem xor_twice (a c : BitVec n) : (a ^^^ c) ^^^ c = a := by
  rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

theorem common_pair_sum (a b c : BitVec n) :
    (a ^^^ c) ^^^ (b ^^^ c) = a ^^^ b := by
  rw [xor_shuffle, BitVec.xor_self, BitVec.xor_zero]

/-- Equality of the actual ordered-pair sum lists, not only their sizes. -/
theorem pairSums_common_shift (A B : List (BitVec n)) (c : BitVec n) :
    pairSums (shift c A) (shift c B) = pairSums A B := by
  induction A with
  | nil => simp [pairSums, shift]
  | cons a A ih =>
    have hmap : (shift c B).map (fun b => (a ^^^ c) ^^^ b) =
        B.map (fun b => a ^^^ b) := by
      simp [shift, List.map_map, common_pair_sum]
    change (shift c B).map (fun b => (a ^^^ c) ^^^ b) ++
      pairSums (shift c A) (shift c B) =
      B.map (fun b => a ^^^ b) ++ pairSums A B
    rw [hmap, ih]

theorem representations_common_shift (A B : List (BitVec n)) (c x : BitVec n) :
    representations (shift c A) (shift c B) x = representations A B x := by
  exact congrArg (fun sums => sums.count x) (pairSums_common_shift A B c)

theorem excess_common_shift (A B : List (BitVec n)) (c x : BitVec n) :
    excess (shift c A) (shift c B) x = excess A B x := by
  simp only [excess, representations_common_shift]

theorem shift_length (A : List (BitVec n)) (c : BitVec n) :
    (shift c A).length = A.length := by simp [shift]

theorem shift_nodup (A : List (BitVec n)) (c : BitVec n) (hA : A.Nodup) :
    (shift c A).Nodup := by
  induction A with
  | nil => simp [shift]
  | cons a A ih =>
    obtain ⟨ha, hA⟩ := List.nodup_cons.mp hA
    change ((a ^^^ c) :: shift c A).Nodup
    apply List.nodup_cons.mpr
    refine ⟨?_, ih hA⟩
    intro hm
    obtain ⟨x, hx, he⟩ := List.mem_map.mp hm
    have hxa : x = a := by
      have h := congrArg (fun z => z ^^^ c) he
      simpa only [xor_twice] using h
    exact ha (hxa ▸ hx)

theorem zero_mem_shift (A : List (BitVec n)) (c : BitVec n) (hc : c ∈ A) :
    (0#n) ∈ shift c A :=
  List.mem_map.mpr ⟨c, hc, by rw [BitVec.xor_self]⟩

/-- The exact XOR-sum transformation law for arbitrary actual lists. -/
theorem xorTotal_shift (A : List (BitVec n)) (c : BitVec n) :
    xorTotal (shift c A) = xorTotal A ^^^ repeatedXor c A.length := by
  induction A with
  | nil => simp [shift, xorTotal, repeatedXor]
  | cons a A ih =>
    change (a ^^^ c) ^^^ xorTotal (shift c A) =
      (a ^^^ xorTotal A) ^^^ (c ^^^ repeatedXor c A.length)
    rw [ih]
    exact xor_shuffle a c (xorTotal A) (repeatedXor c A.length)

theorem repeatedXor_even (c : BitVec n) (k : Nat) : repeatedXor c (2*k) = 0#n := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h : 2*(k+1) = (2*k+1)+1 := by omega
    rw [h]
    simp only [repeatedXor, ih, BitVec.xor_zero, BitVec.xor_self]

theorem xorTotal_shift_even (A : List (BitVec n)) (c : BitVec n)
    (he : A.length % 2 = 0) : xorTotal (shift c A) = xorTotal A := by
  have hlen : A.length = 2*(A.length/2) := by
    have h := Nat.mod_add_div A.length 2
    omega
  rw [xorTotal_shift, hlen, repeatedXor_even, BitVec.xor_zero]

/-- A common member is moved to zero in both distinct finite lists. Every
actual representation count, signed excess, cardinality, and even XOR total
is retained. Thus a peak already at zero stays at zero after this step. -/
theorem even_common_member_normalization (A B : List (BitVec n)) (c : BitVec n)
    (hA : A.Nodup) (hB : B.Nodup) (hcA : c ∈ A) (hcB : c ∈ B)
    (heA : A.length % 2 = 0) (heB : B.length % 2 = 0) :
    (shift c A).Nodup ∧ (shift c B).Nodup ∧
    (0#n) ∈ shift c A ∧ (0#n) ∈ shift c B ∧
    (shift c A).length = A.length ∧ (shift c B).length = B.length ∧
    xorTotal (shift c A) = xorTotal A ∧ xorTotal (shift c B) = xorTotal B ∧
    (∀ x, representations (shift c A) (shift c B) x = representations A B x) ∧
    (∀ x, excess (shift c A) (shift c B) x = excess A B x) := by
  exact ⟨shift_nodup A c hA, shift_nodup B c hB,
    zero_mem_shift A c hcA, zero_mem_shift B c hcB,
    shift_length A c, shift_length B c,
    xorTotal_shift_even A c heA, xorTotal_shift_even B c heB,
    representations_common_shift A B c, excess_common_shift A B c⟩

#print axioms xor_shuffle
#print axioms xor_twice
#print axioms common_pair_sum
#print axioms pairSums_common_shift
#print axioms representations_common_shift
#print axioms excess_common_shift
#print axioms shift_length
#print axioms shift_nodup
#print axioms zero_mem_shift
#print axioms xorTotal_shift
#print axioms repeatedXor_even
#print axioms xorTotal_shift_even
#print axioms even_common_member_normalization
end EvenNormalize53
