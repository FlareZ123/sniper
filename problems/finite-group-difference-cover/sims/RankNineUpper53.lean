import Std

/-! A literal mixed-difference-cover upper witness in F₂^9.
The group is Fin 512 with untruncated Nat.xor; both factors are distinct
finite lists and cover means actual existential membership. This proves an
upper bound of 48, not the lower bound or an exact-minimum theorem. -/
noncomputable section
namespace RankNineUpper53

abbrev G := Fin 512

def xorBits {d : Nat} (x y : Fin (2^d)) : Fin (2^d) :=
  ⟨Nat.xor x.val y.val, Nat.xor_lt_two_pow x.isLt y.isLt⟩

def xorG (x y : G) : G := xorBits (d := 9) x y

/-- A canonical bijection with nine-bit vectors. The following three
theorems verify the exact coordinatewise mod-two group interpretation. -/
def encode (x : G) : BitVec 9 := BitVec.ofFin x
def decode (x : BitVec 9) : G := x.toFin

theorem decode_encode (x : G) : decode (encode x) = x := rfl
theorem encode_decode (x : BitVec 9) : encode (decode x) = x := rfl
theorem encode_xor (x y : G) : encode (xorG x y) = encode x ^^^ encode y := rfl

theorem coordinate_xor (x y : G) (i : Fin 9) :
    (encode (xorG x y)).getLsbD i.val =
      ((encode x).getLsbD i.val ^^ (encode y).getLsbD i.val) := by
  rw [encode_xor, BitVec.getLsbD_xor]

theorem xor_comm (x y : G) : xorG x y = xorG y x := by
  apply Fin.ext
  exact Nat.xor_comm x.val y.val

theorem xor_self (x : G) : xorG x x = 0 := by
  apply Fin.ext
  exact Nat.xor_self x.val

def low (x : Fin 16) : G := ⟨x.val, by have := x.isLt; omega⟩
def high (x : Fin 32) : G := ⟨16*x.val, by have := x.isLt; omega⟩

/-- The first coordinate subspace: precisely 0,...,15. -/
def A : List G := (List.finRange 16).map low
/-- The complementary coordinate subspace: precisely 0,16,...,496. -/
def B : List G := (List.finRange 32).map high

theorem distinct_sizes : A.Nodup ∧ B.Nodup ∧ A.length=16 ∧ B.length=32 := by
  decide

theorem low_mem (a : Fin 16) : low a ∈ A :=
  List.mem_map.mpr ⟨a, List.mem_finRange a, rfl⟩
theorem high_mem (b : Fin 32) : high b ∈ B :=
  List.mem_map.mpr ⟨b, List.mem_finRange b, rfl⟩

/-- Disjoint bit blocks add without a carry. This finite identity is proved
by ordinary kernel reduction over 16*32 inputs, not native_decide. -/
theorem separated_xor : ∀ (a : Fin 16) (b : Fin 32),
    (xorG (low a) (high b)).val = a.val + 16*b.val := by decide

theorem low_xor (a b : Fin 16) : low (xorBits (d := 4) a b) = xorG (low a) (low b) := rfl
theorem high_xor : ∀ (a b : Fin 32),
    high (xorBits (d := 5) a b) = xorG (high a) (high b) := by decide

theorem subspaces :
    (0:G) ∈ A ∧ (0:G) ∈ B ∧
    (∀ x ∈ A, ∀ y ∈ A, xorG x y ∈ A) ∧
    (∀ x ∈ B, ∀ y ∈ B, xorG x y ∈ B) ∧
    (∀ x ∈ A, x ∈ B → x = 0) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hy
    rw [← low_xor]
    exact low_mem _
  · intro x hx y hy
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hy
    rw [← high_xor]
    exact high_mem _
  · intro x hx hy
    obtain ⟨a, _, ha⟩ := List.mem_map.mp hx
    obtain ⟨b, _, hb⟩ := List.mem_map.mp hy
    have hab := congrArg Fin.val (ha.trans hb.symm)
    have ha16 := a.isLt
    apply Fin.ext
    have hx := congrArg Fin.val ha
    dsimp [low, high] at hab hx
    omega

def lowPart (x : G) : Fin 16 := ⟨x.val % 16, Nat.mod_lt _ (by decide)⟩
def highPart (x : G) : Fin 32 := ⟨x.val / 16, by have := x.isLt; omega⟩

/-- Explicit quotient/remainder decomposition for every actual group element. -/
theorem decomposition (x : G) : xorG (low (lowPart x)) (high (highPart x)) = x := by
  apply Fin.ext
  rw [separated_xor]
  exact Nat.mod_add_div x.val 16

/-- In an exponent-two group subtraction equals XOR; b-a is b XOR a. -/
def MixedDifferenceCover (C D : List G) : Prop :=
  ∀ x : G, ∃ a ∈ C, ∃ b ∈ D, xorG b a = x

theorem witness_cover : MixedDifferenceCover A B := by
  intro x
  refine ⟨low (lowPart x), low_mem _, high (highPart x), high_mem _, ?_⟩
  rw [xor_comm]
  exact decomposition x

/-- A source-faithful original-model upper witness. No exact-minimum claim. -/
theorem original_model_upper_witness :
    ∃ C D : List G, C.Nodup ∧ D.Nodup ∧ MixedDifferenceCover C D ∧ C.length+D.length=48 := by
  refine ⟨A, B, distinct_sizes.1, distinct_sizes.2.1, witness_cover, ?_⟩
  rw [distinct_sizes.2.2.1, distinct_sizes.2.2.2]

/-- The same result with the cover predicate fully expanded into literal
Nat.xor, so the final statement does not depend on a source-local alias. -/
theorem literal_nat_xor_upper_witness :
    ∃ C D : List (Fin 512), C.Nodup ∧ D.Nodup ∧
      (∀ x : Fin 512, ∃ a ∈ C, ∃ b ∈ D, Nat.xor b.val a.val = x.val) ∧
      C.length+D.length=48 := by
  obtain ⟨C, D, hC, hD, hcover, hsize⟩ := original_model_upper_witness
  refine ⟨C, D, hC, hD, ?_, hsize⟩
  intro x
  obtain ⟨a, ha, b, hb, hx⟩ := hcover x
  exact ⟨a, ha, b, hb, congrArg Fin.val hx⟩

#print axioms decode_encode
#print axioms encode_decode
#print axioms encode_xor
#print axioms coordinate_xor
#print axioms xor_comm
#print axioms xor_self
#print axioms distinct_sizes
#print axioms low_mem
#print axioms high_mem
#print axioms separated_xor
#print axioms low_xor
#print axioms high_xor
#print axioms subspaces
#print axioms decomposition
#print axioms witness_cover
#print axioms original_model_upper_witness
#print axioms literal_nat_xor_upper_witness
end RankNineUpper53
