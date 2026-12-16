import Std

/-!
# Common-kernel reduction for a binary two-block operator

For
  D = [[A,C],[Ct,B]],  Omega = [[0,F],[Ft,0]],  E(x,y)=(0,y),
the conditions D(x,y)=0 and D(E(x,y))=Omega(x,y) are equivalent to
  D(x,y)=0, (Ct+Ft)x=0, (C+F)y=0.

This is the literal block identity used in the inactive-component census.
It is proved over explicit Boolean coordinate spaces. Ct and Ft are labels
for separately supplied linear maps; the identity does not require proving
that they are transposes, and does not require F to be invertible. Therefore
it applies in particular when the analytic application supplies those
additional properties. No matrix distribution or run-count formula is
asserted by this module.
-/

namespace CommonKernel117

abbrev Vec (n : Nat) := Fin n → Bool
def zero (n : Nat) : Vec n := fun _ => false
def add {n : Nat} (x y : Vec n) : Vec n := fun i => Bool.xor (x i) (y i)

theorem zero_add {n : Nat} (x : Vec n) : add (zero n) x = x := by
  funext i
  cases h : x i <;> simp [add, zero, h]

theorem add_self {n : Nat} (x : Vec n) : add x x = zero n := by
  funext i
  cases h : x i <;> simp [add, zero, h]

theorem add_zero_iff {n : Nat} (x y : Vec n) : add x y = zero n ↔ x = y := by
  constructor
  · intro h
    funext i
    have hi := congrFun h i
    cases hx : x i <;> cases hy : y i <;> simp [add, zero, hx, hy] at hi ⊢
  · intro h
    subst y
    exact add_self x

structure Linear (n m : Nat) where
  toFun : Vec n → Vec m
  map_zero : toFun (zero n) = zero m
  map_add : ∀ x y, toFun (add x y) = add (toFun x) (toFun y)

instance {n m : Nat} : CoeFun (Linear n m) (fun _ => Vec n → Vec m) := ⟨Linear.toFun⟩

def pairZero (n m : Nat) : Vec n × Vec m := (zero n, zero m)

def blockOperator {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C : Linear m n) (Ct : Linear n m) (p : Vec n × Vec m) : Vec n × Vec m :=
  (add (A p.1) (C p.2), add (Ct p.1) (B p.2))

def baseline {n m : Nat} (F : Linear m n) (Ft : Linear n m)
    (p : Vec n × Vec m) : Vec n × Vec m := (F p.2, Ft p.1)

def secondProjection {n m : Nat} (p : Vec n × Vec m) : Vec n × Vec m :=
  (zero n, p.2)

/-- The two cross-defects form a block-diagonal map into the swapped factors. -/
def crossDefect {n m : Nat} (C F : Linear m n) (Ct Ft : Linear n m)
    (p : Vec n × Vec m) : Vec m × Vec n :=
  (add (Ct p.1) (Ft p.1), add (C p.2) (F p.2))

theorem second_projection_image {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C : Linear m n) (Ct : Linear n m) (p : Vec n × Vec m) :
    blockOperator A B C Ct (secondProjection p) = (C p.2, B p.2) := by
  unfold blockOperator secondProjection
  rw [A.map_zero, Ct.map_zero, zero_add, zero_add]

theorem block_kernel_iff {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C : Linear m n) (Ct : Linear n m) (p : Vec n × Vec m) :
    blockOperator A B C Ct p = pairZero n m ↔
      A p.1 = C p.2 ∧ Ct p.1 = B p.2 := by
  constructor
  · intro h
    exact ⟨(add_zero_iff _ _).mp (congrArg Prod.fst h),
      (add_zero_iff _ _).mp (congrArg Prod.snd h)⟩
  · rintro ⟨hA, hB⟩
    apply Prod.ext
    · exact (add_zero_iff _ _).mpr hA
    · exact (add_zero_iff _ _).mpr hB

theorem cross_defect_kernel_iff {n m : Nat} (C F : Linear m n) (Ct Ft : Linear n m)
    (p : Vec n × Vec m) : crossDefect C F Ct Ft p = pairZero m n ↔
      Ct p.1 = Ft p.1 ∧ C p.2 = F p.2 := by
  constructor
  · intro h
    exact ⟨(add_zero_iff _ _).mp (congrArg Prod.fst h),
      (add_zero_iff _ _).mp (congrArg Prod.snd h)⟩
  · rintro ⟨hCt, hC⟩
    apply Prod.ext
    · exact (add_zero_iff _ _).mpr hCt
    · exact (add_zero_iff _ _).mpr hC

/-- The universal common-kernel block identity, with every vector quantified. -/
theorem common_kernel_block_identity {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C F : Linear m n) (Ct Ft : Linear n m) (p : Vec n × Vec m) :
    (blockOperator A B C Ct p = pairZero n m ∧
      blockOperator A B C Ct (secondProjection p) = baseline F Ft p) ↔
    (blockOperator A B C Ct p = pairZero n m ∧
      crossDefect C F Ct Ft p = pairZero m n) := by
  constructor
  · rintro ⟨hD, hE⟩
    refine ⟨hD, (cross_defect_kernel_iff C F Ct Ft p).mpr ?_⟩
    rw [second_projection_image] at hE
    have hC : C p.2 = F p.2 := congrArg Prod.fst hE
    have hB : B p.2 = Ft p.1 := congrArg Prod.snd hE
    have hCt : Ct p.1 = B p.2 := (block_kernel_iff A B C Ct p).mp hD |>.2
    exact ⟨hCt.trans hB, hC⟩
  · rintro ⟨hD, hX⟩
    refine ⟨hD, ?_⟩
    obtain ⟨hCt, hC⟩ := (cross_defect_kernel_iff C F Ct Ft p).mp hX
    have hB : Ct p.1 = B p.2 := (block_kernel_iff A B C Ct p).mp hD |>.2
    rw [second_projection_image]
    apply Prod.ext
    · exact hC
    · exact hB.symm.trans hCt

/-- The same identity with separate one-factor kernel constraints. -/
theorem common_kernel_separate_factors {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C F : Linear m n) (Ct Ft : Linear n m) (x : Vec n) (y : Vec m) :
    (blockOperator A B C Ct (x,y) = pairZero n m ∧
      blockOperator A B C Ct (secondProjection (x,y)) = baseline F Ft (x,y)) ↔
    (blockOperator A B C Ct (x,y) = pairZero n m ∧
      add (Ct x) (Ft x) = zero m ∧ add (C y) (F y) = zero n) := by
  rw [common_kernel_block_identity]
  constructor
  · rintro ⟨hD, hX⟩
    exact ⟨hD, congrArg Prod.fst hX, congrArg Prod.snd hX⟩
  · rintro ⟨hD, hCt, hC⟩
    exact ⟨hD, Prod.ext hCt hC⟩

/-- On the admissible product of cross-defect kernels, C and Ct can be replaced by F and Ft. -/
theorem restricted_baseline_replacement {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C F : Linear m n) (Ct Ft : Linear n m) (p : Vec n × Vec m)
    (hX : crossDefect C F Ct Ft p = pairZero m n) :
    blockOperator A B C Ct p = blockOperator A B F Ft p := by
  obtain ⟨hCt, hC⟩ := (cross_defect_kernel_iff C F Ct Ft p).mp hX
  unfold blockOperator
  rw [hCt, hC]

/-- The final restricted-kernel form used by a component census. -/
theorem common_kernel_restricted_baseline {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C F : Linear m n) (Ct Ft : Linear n m) (p : Vec n × Vec m) :
    (blockOperator A B C Ct p = pairZero n m ∧
      blockOperator A B C Ct (secondProjection p) = baseline F Ft p) ↔
    (crossDefect C F Ct Ft p = pairZero m n ∧
      blockOperator A B F Ft p = pairZero n m) := by
  rw [common_kernel_block_identity]
  constructor
  · rintro ⟨hD, hX⟩
    exact ⟨hX, (restricted_baseline_replacement A B C F Ct Ft p hX).symm.trans hD⟩
  · rintro ⟨hX, hF⟩
    exact ⟨(restricted_baseline_replacement A B C F Ct Ft p hX).trans hF, hX⟩

/-- Expanded equalities identify all remaining obligations after fixing the cross kernels. -/
theorem common_kernel_four_equations {n m : Nat} (A : Linear n n) (B : Linear m m)
    (C F : Linear m n) (Ct Ft : Linear n m) (x : Vec n) (y : Vec m) :
    (blockOperator A B C Ct (x,y) = pairZero n m ∧
      blockOperator A B C Ct (secondProjection (x,y)) = baseline F Ft (x,y)) ↔
    (Ct x = Ft x ∧ C y = F y ∧ A x = F y ∧ Ft x = B y) := by
  rw [common_kernel_restricted_baseline]
  rw [cross_defect_kernel_iff, block_kernel_iff]
  constructor
  · rintro ⟨⟨hCt, hC⟩, hA, hB⟩
    exact ⟨hCt, hC, hA, hB⟩
  · rintro ⟨hCt, hC, hA, hB⟩
    exact ⟨⟨hCt, hC⟩, hA, hB⟩

#print axioms second_projection_image
#print axioms block_kernel_iff
#print axioms cross_defect_kernel_iff
#print axioms common_kernel_block_identity
#print axioms common_kernel_separate_factors
#print axioms restricted_baseline_replacement
#print axioms common_kernel_restricted_baseline
#print axioms common_kernel_four_equations

end CommonKernel117
