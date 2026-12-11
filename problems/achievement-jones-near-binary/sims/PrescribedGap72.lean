import Std

namespace PrescribedGap72

-- Labeled finite subset sums, with no numerical search or extra axioms.
def subsum : List Nat → Nat → Prop
  | [], x => x = 0
  | w :: ws, x => subsum ws x ∨ ∃ y, subsum ws y ∧ x = w + y

def binaryWeights : Nat → List Nat
  | 0 => []
  | n+1 => 2^n :: binaryWeights n

theorem binary_complete (n x : Nat) (hx : x < 2^n) :
    subsum (binaryWeights n) x := by
  induction n generalizing x with
  | zero => simp [binaryWeights, subsum] at *; omega
  | succ n ih =>
    simp only [binaryWeights, subsum]
    rw [Nat.pow_succ] at hx
    by_cases h : x < 2^n
    · exact Or.inl (ih x h)
    · right
      refine ⟨x-2^n, ih _ (by omega), ?_⟩
      omega

theorem binary_scaled (n x d : Nat) (hx : x < 2^n) :
    subsum ((binaryWeights n).map (fun w => d*w)) (d*x) := by
  induction n generalizing x with
  | zero =>
    have he : x = 0 := by simpa using Nat.lt_one_iff.mp (by simpa using hx)
    simp [binaryWeights, subsum, he]
  | succ n ih =>
    simp only [binaryWeights, List.map_cons, subsum]
    rw [Nat.pow_succ] at hx
    by_cases h : x < 2^n
    · exact Or.inl (ih x h)
    · right
      have hy : x-2^n < 2^n := by omega
      refine ⟨d*(x-2^n), ih _ hy, ?_⟩
      have he : x = 2^n+(x-2^n) := by omega
      calc
        d*x = d*(2^n+(x-2^n)) := congrArg (fun z => d*z) he
        _ = d*2^n+d*(x-2^n) := Nat.mul_add ..

theorem subsum_append (xs ys : List Nat) (x y : Nat)
    (hx : subsum xs x) (hy : subsum ys y) : subsum (xs ++ ys) (x+y) := by
  induction xs generalizing x with
  | nil => simp [subsum] at hx; simpa [hx] using hy
  | cons w ws ih =>
    simp only [subsum] at hx
    simp only [List.cons_append, subsum]
    rcases hx with h | ⟨z,hz,he⟩
    · exact Or.inl (ih x h)
    · right
      exact ⟨z+y,ih z hz,by omega⟩

-- Given two length-M progressions spaced 2*B units with offsets 0,1,
-- and a binary block of even digits 0,2,...,2*B-2,
-- the Minkowski sum contains every integer from 0 to 2*B*M-1.
theorem interleave (B M x : Nat) (hB : 0 < B) (hx : x < 2*B*M) :
    ∃ i j e : Nat, i < M ∧ j < B ∧ e < 2 ∧
       x = (2*B)*i + 2*j + e := by
  let u := x/2
  let i := u/B
  let j := u%B
  let e := x%2
  have hu : u < B*M := by
    dsimp [u]
    apply (Nat.div_lt_iff_lt_mul (by decide : 0 < 2)).2
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hx
  have hi : i < M := (Nat.div_lt_iff_lt_mul hB).2 (by simpa [Nat.mul_comm] using hu)
  have hj : j < B := Nat.mod_lt _ hB
  have he : e < 2 := Nat.mod_lt _ (by decide)
  have huv : B*i+j = u := by
    dsimp [i,j]
    have h := Nat.mod_add_div u B
    omega
  have hxv : 2*u+e = x := by
    dsimp [u,e]
    have h := Nat.mod_add_div x 2
    omega
  refine ⟨i,j,e,hi,hj,he,?_⟩
  calc
    x = 2*u+e := hxv.symm
    _ = 2*(B*i+j)+e := by rw [huv]
    _ = (2*B)*i+2*j+e := by rw [Nat.mul_add, Nat.mul_assoc]

-- Abstract predicates for prefix subset sums. All quantities are integer
-- scaled by the finest dyadic unit. d is the unit at the new gap,
-- B=2^(block length), v is the next positive shift.
def shiftUnion (S : Nat → Prop) (w : Nat) (x : Nat) : Prop :=
  S x ∨ ∃ y, S y ∧ x = y+w

def addBlock (S : Nat → Prop) (B d : Nat) (x : Nat) : Prop :=
  ∃ y j, S y ∧ j < B ∧ x = y+2*d*j

theorem grid_refinement (S : Nat → Prop) (l B M d : Nat)
    (hB : 0 < B)
    (h : ∀ i, i < M → S (l+(2*B)*d*i) ∧ S (l+(2*B)*d*i+d)) :
    ∀ x, x < 2*B*M → addBlock S B d (l+d*x) := by
  intro x hx
  obtain ⟨i,j,e,hi,hj,he,hxv⟩ := interleave B M x hB hx
  obtain ⟨h0,h1⟩ := h i hi
  have e01 : e = 0 ∨ e = 1 := by omega
  rcases e01 with hE|hE
  · refine ⟨l+(2*B)*d*i,j,h0,hj,?_⟩
    subst e
    rw [hxv]
    grind
  · refine ⟨l+(2*B)*d*i+d,j,h1,hj,?_⟩
    subst e
    rw [hxv]
    grind

-- One full grid becomes two overlapping-length grids after including or
-- excluding the next perturbed weight d+v. This is the renewal step.
theorem grid_renewal (S : Nat → Prop) (l N d v : Nat)
    (h : ∀ x, x < N → S (l+d*x)) :
    ∀ i, i+1 < N → shiftUnion S (d+v) (l+d*(i+1)) ∧
      shiftUnion S (d+v) (l+d*(i+1)+v) := by
  intro i hi
  constructor
  · exact Or.inl (h (i+1) hi)
  · right
    refine ⟨l+d*i,h i (by omega),?_⟩
    rw [Nat.mul_add, Nat.mul_one]
    omega

-- Exact interval budget: the coarse right endpoint plus one coarse
-- spacing equals the refined right endpoint plus one fine spacing.
theorem right_endpoint_invariant (l M B d : Nat) (hM : 0 < M) (hB : 0 < B) :
    l + M*(2*B*d) = l + (2*B*M-1)*d + d := by
  have hp : 0 < 2*B*M := Nat.mul_pos (Nat.mul_pos (by decide) hB) hM
  have h : 2*B*M = (2*B*M-1)+1 := by omega
  calc
    l+M*(2*B*d) = l+(2*B*M)*d := by grind
    _ = l+((2*B*M-1)+1)*d := by rw [← h]
    _ = l+(2*B*M-1)*d+d := by rw [Nat.add_mul, Nat.one_mul]; omega

-- Every scaled positive summand is excluded from a gap between the
-- tail total R and a lower bound A on all early terms.
theorem gap_exclusion (A R x early late : Nat)
    (hlo : R < x) (hhi : x < A) (hlate : late ≤ R)
    (hearly : early = 0 ∨ A ≤ early) : x ≠ early+late := by
  omega

end PrescribedGap72

#print axioms PrescribedGap72.binary_complete
#print axioms PrescribedGap72.binary_scaled
#print axioms PrescribedGap72.subsum_append
#print axioms PrescribedGap72.interleave
#print axioms PrescribedGap72.grid_refinement
#print axioms PrescribedGap72.grid_renewal
#print axioms PrescribedGap72.right_endpoint_invariant
#print axioms PrescribedGap72.gap_exclusion
