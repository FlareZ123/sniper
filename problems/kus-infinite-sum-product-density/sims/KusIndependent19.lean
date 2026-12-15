import Std

namespace KusIndependent19

/-- The two factor sets consist of positive integers and contain arbitrarily
large elements. No overlap, disjointness, or density assumption on the factors. -/
def PosUnbounded (S : Nat → Prop) : Prop :=
  ∀ N : Nat, ∃ n : Nat, S n ∧ 0 < n ∧ N ≤ n

def FullProduct (A B C : Nat → Prop) : Prop :=
  ∀ b c, B b → C c → A (b*c)

def FullSum (A B C : Nat → Prop) : Prop :=
  ∀ b c, B b → C c → A (b+c)

/-- The exact prime-block interface: a common block avoiding fixed anchors,
complete additivity and the activated integer windows. -/
theorem noProductRectangle
    (A B C : Nat → Prop) (v : Nat → Nat → Nat)
    (lo hi cutoff : Nat → Nat)
    (add : ∀ j x y, 0 < x → 0 < y → v j (x*y) = v j x + v j y)
    (avoid : ∀ x y, 0 < x → 0 < y → ∃ j, v j x = 0 ∧ v j y = 0)
    (window : ∀ j n, A n → cutoff j ≤ n → lo j ≤ v j n ∧ v j n ≤ hi j)
    (gap : ∀ j, hi j < 2 * lo j)
    (hB : PosUnbounded B) (hC : PosUnbounded C) : ¬ FullProduct A B C := by
  intro prod
  obtain ⟨b0,hb0,pb0,_⟩ := hB 1
  obtain ⟨c0,hc0,pc0,_⟩ := hC 1
  obtain ⟨j,zB,zC⟩ := avoid b0 c0 pb0 pc0
  obtain ⟨b,hb,pb,lb⟩ := hB (cutoff j)
  obtain ⟨c,hc,pc,lc⟩ := hC (cutoff j)
  have cut1 : cutoff j ≤ b*c0 := Nat.le_trans lb (Nat.le_mul_of_pos_right b pc0)
  have cut2 : cutoff j ≤ b0*c := Nat.le_trans lc (Nat.le_mul_of_pos_left c pb0)
  have cut3 : cutoff j ≤ b*c := Nat.le_trans lb (Nat.le_mul_of_pos_right b pc)
  have wb := (window j (b*c0) (prod b c0 hb hc0) cut1).1
  have wc := (window j (b0*c) (prod b0 c hb0 hc) cut2).1
  have wbc := (window j (b*c) (prod b c hb hc) cut3).2
  rw [add j b c0 pb pc0, zC, Nat.add_zero] at wb
  rw [add j b0 c pb0 pc, zB, Nat.zero_add] at wc
  rw [add j b c pb pc] at wbc
  have g := gap j
  omega

/-- A strictly increasing sequence of positive integers has unbounded range.
Indices start at 0 instead of 1, which is an exact reindexing. -/
theorem increasingRangeUnbounded (x : Nat → Nat)
    (inc : ∀ i, x i < x (i+1)) (pos : ∀ i, 0 < x i) :
    PosUnbounded (fun n => ∃ i, x i = n) := by
  have bound : ∀ i, i ≤ x i := by
    intro i
    induction i with
    | zero => omega
    | succ i ih => have h := inc i; omega
  intro N
  exact ⟨x N, ⟨N,rfl⟩, pos N, bound N⟩

/-- This conclusion directly negates the product part of the literal Q1.4,
so no hypothesis on its triangular additive part is necessary. -/
theorem noIncreasingProductSequences (A : Nat → Prop)
    (forbid : ∀ B C : Nat → Prop, PosUnbounded B → PosUnbounded C → ¬ FullProduct A B C)
    (x y : Nat → Nat) (ix : ∀ i, x i < x (i+1)) (iy : ∀ i, y i < y (i+1))
    (px : ∀ i, 0 < x i) (py : ∀ i, 0 < y i) :
    ¬ (∀ i j, A (x i * y j)) := by
  intro all
  apply forbid (fun n => ∃ i, x i = n) (fun n => ∃ j, y j = n)
    (increasingRangeUnbounded x ix px) (increasingRangeUnbounded y iy py)
  intro b c hb hc
  obtain ⟨i,rfl⟩ := hb
  obtain ⟨j,rfl⟩ := hc
  exact all i j

/-- Abstract exact original Q1.7 obstruction. bad=true corresponds to sign -1.
The separation assumption is the analytic conclusion of the overlapping/slow
phase constructions; this theorem does not prove that analytic conclusion. -/
theorem noSumProductRectangle (A B C : Nat → Prop) (bad : Nat → Bool)
    (mul : ∀ x y, 0 < x → 0 < y → bad (x*y) = Bool.xor (bad x) (bad y))
    (aBad : ∀ n, A n → bad n = true)
    (sep : ∀ c a, 0 < c → bad c = true → ∃ N, ∀ n, N ≤ n → ¬ (A (n+a) ∧ A (c*n)))
    (hB : PosUnbounded B) (hC : PosUnbounded C)
    (sum : FullSum A B C) (prod : FullProduct A B C) : False := by
  obtain ⟨b0,hb0,pb0,_⟩ := hB 1
  obtain ⟨c0,hc0,pc0,_⟩ := hC 1
  have cGood : ∀ c, C c → 0 < c → bad c = false := by
    intro c hc pc
    cases e : bad c with
    | false => rfl
    | true =>
      obtain ⟨N,hn⟩ := sep c c0 pc e
      obtain ⟨b,hb,_,lb⟩ := hB N
      exact False.elim (hn b lb ⟨sum b c0 hb hc0, by simpa [Nat.mul_comm] using prod b c hb hc⟩)
  have bGood : ∀ b, B b → 0 < b → bad b = false := by
    intro b hb pb
    cases e : bad b with
    | false => rfl
    | true =>
      obtain ⟨N,hn⟩ := sep b b0 pb e
      obtain ⟨c,hc,_,lc⟩ := hC N
      exact False.elim (hn c lc ⟨by simpa [Nat.add_comm] using sum b0 c hb0 hc, prod b c hb hc⟩)
  have contradiction := aBad (b0*c0) (prod b0 c0 hb0 hc0)
  rw [mul b0 c0 pb0 pc0, bGood b0 hb0 pb0, cGood c0 hc0 pc0] at contradiction
  simp at contradiction

/-- The arithmetic ceiling for a two-coordinate mask. -/
theorem fourMulLeSquare (a b : Nat) : 4*(a*b) ≤ (a+b)*(a+b) := by
  have ordered : ∀ x y : Nat, x ≤ y → 4*(x*y) ≤ (x+y)*(x+y) := by
    intro x y h
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add]
    rw [Nat.mul_comm d x]
    omega
  by_cases h : a ≤ b
  · exact ordered a b h
  · simpa only [Nat.add_comm b a, Nat.mul_comm b a] using ordered b a (by omega)

theorem quarterBound (m u k : Nat) (hu : u ≤ m) (hk : k ≤ u * (m-u)) :
    4*k ≤ m*m := by
  have hsq := fourMulLeSquare u (m-u)
  rw [Nat.add_sub_of_le hu] at hsq
  omega

#print axioms noProductRectangle
#print axioms increasingRangeUnbounded
#print axioms noIncreasingProductSequences
#print axioms noSumProductRectangle
#print axioms quarterBound
end KusIndependent19
