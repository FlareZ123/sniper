import Std

namespace NormalNine24

-- Basis: 0 is the zero vector; 1,2,3,4,5,6,7,8 are
-- X,Y,X^2,XY,Y^2,X^2Y,XY^2,X^2Y^2 in F_3[X,Y]/(X^3,Y^3).
def mx (i : Fin 9) : Fin 9 :=
  match i.val with
  | 1 => 3 | 2 => 4 | 4 => 6 | 5 => 7 | 7 => 8 | _ => 0
def my (i : Fin 9) : Fin 9 :=
  match i.val with
  | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 7 | 6 => 8 | _ => 0

private theorem neg_invol : ∀ a : Fin 3, -(-a) = a := by decide
private theorem neg_zero : -(0 : Fin 3) = 0 := by decide
private theorem rev (a b : Fin 3) (h : a = -b) : b = -a := by
  rw [h, neg_invol]

-- All positive-degree-three and degree-four monomials lie in the
-- radical of EVERY alternating form for which X and Y are skew adjoint.
-- No census of particular forms or particular symplectic dimensions.
theorem radicalRows (b : Fin 9 → Fin 9 → Fin 3)
    (h0 : ∀ i, b 0 i = 0) (h0' : ∀ i, b i 0 = 0)
    (hd : ∀ i, b i i = 0)
    (hx : ∀ i j, b (mx i) j = -(b i (mx j)))
    (hy : ∀ i j, b (my i) j = -(b i (my j))) :
    ∀ i j, 6 ≤ i.val → b i j = 0 := by
  have h34 : b 3 4 = 0 := by
    have h : b 0 2 = -(b 3 4) := hx 3 2
    rw [rev _ _ h, h0, neg_zero]
  have h45 : b 4 5 = 0 := by
    have h : b 4 5 = -(b 1 0) := hy 1 5
    rw [h, h0', neg_zero]
  have h64 : b 6 4 = 0 := by
    have h : b 0 2 = -(b 6 4) := hx 6 2
    rw [rev _ _ h, h0, neg_zero]
  have h65 : b 6 5 = 0 := by
    have h : b 6 5 = -(b 3 0) := hy 3 5
    rw [h, h0', neg_zero]
  have h74 : b 7 4 = 0 := by
    have h : b 0 1 = -(b 7 4) := hy 7 1
    rw [rev _ _ h, h0, neg_zero]
  have h84 : b 8 4 = 0 := by
    have h : b 0 1 = -(b 8 4) := hy 8 1
    rw [rev _ _ h, h0, neg_zero]
  intro i j hi
  have hi' : i = 6 ∨ i = 7 ∨ i = 8 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 := by omega
  rcases hi' with rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals first | exact h0' _ | exact hd _ | exact h64 | exact h65 | exact h74 | exact h84 | skip
  · have h : b 6 1 = -(b 3 4) := hy 3 1
    rw [h, h34, neg_zero]
  · have h : b 6 2 = -(b 4 4) := hx 4 2
    rw [h, hd, neg_zero]
  · have h : b 6 3 = -(b 4 0) := hx 4 3
    rw [h, h0', neg_zero]
  · have h : b 6 7 = -(b 3 0) := hy 3 7
    rw [h, h0', neg_zero]
  · have h : b 6 8 = -(b 3 0) := hy 3 8
    rw [h, h0', neg_zero]
  · have h : b 7 1 = -(b 4 4) := hy 4 1
    rw [h, hd, neg_zero]
  · have h : b 7 2 = -(b 4 5) := hy 4 2
    rw [h, h45, neg_zero]
  · have h : b 7 3 = -(b 5 0) := hx 5 3
    rw [h, h0', neg_zero]
  · have h : b 7 5 = -(b 4 0) := hy 4 5
    rw [h, h0', neg_zero]
  · have h : b 7 6 = -(b 5 0) := hx 5 6
    rw [h, h0', neg_zero]
  · have h : b 7 8 = -(b 4 0) := hy 4 8
    rw [h, h0', neg_zero]
  · have h : b 8 1 = -(b 6 4) := hy 6 1
    rw [h, h64, neg_zero]
  · have h : b 8 2 = -(b 6 5) := hy 6 2
    rw [h, h65, neg_zero]
  · have h : b 8 3 = -(b 6 6) := hy 6 3
    rw [h, hd, neg_zero]
  · have h : b 8 5 = -(b 6 0) := hy 6 5
    rw [h, h0', neg_zero]
  · have h : b 8 6 = -(b 7 0) := hx 7 6
    rw [h, h0', neg_zero]
  · have h : b 8 7 = -(b 6 0) := hy 6 7
    rw [h, h0', neg_zero]

-- Consequence at the exact basis level: every double product by X,Y
-- gives a vector in those radical rows (or zero).
theorem doubleProductRadical (b : Fin 9 → Fin 9 → Fin 3)
    (h0 : ∀ i, b 0 i = 0) (h0' : ∀ i, b i 0 = 0)
    (hd : ∀ i, b i i = 0)
    (hx : ∀ i j, b (mx i) j = -(b i (mx j)))
    (hy : ∀ i j, b (my i) j = -(b i (my j))) :
    ∀ i j, b (mx (mx i)) j = 0 ∧ b (mx (my i)) j = 0 ∧ b (my (my i)) j = 0 := by
  have h := radicalRows b h0 h0' hd hx hy
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    refine ⟨?_, ?_, ?_⟩ <;>
    first | exact h0 j | exact h _ j (by decide)

-- Numeric gap in the application, s=k+1.
theorem exponentGap (k : Nat) (hk : k ≥ 3) : k*k+5 < (k+1)*(k+1) := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

-- The transvection extension bracket is either not divisible by 3^5,
-- or is already divisible by 3^6.  Here q is the high-term quotient.
theorem bracketGap (n : Nat) (hn : n ≤ 27) (q : Int) :
    ¬ ((243 : Int) ∣ (729*q - 2*(n : Int)) ∧
       ¬ (729 : Int) ∣ (729*q - 2*(n : Int))) := by
  intro h
  rcases h with ⟨h5, h6⟩
  rcases h5 with ⟨m, hm⟩
  have hz : n = 0 := by omega
  subst n
  apply h6
  exact ⟨q, by simp⟩

theorem transvectionExponent (s : Nat) (hs : s ≥ 1) :
    (s-1)*(s-1)+(2*s-1) = s*s := by
  obtain ⟨u, rfl⟩ : ∃ u, s = u+1 := ⟨s-1, by omega⟩
  simp [Nat.add_mul, Nat.mul_add]
  omega

#print axioms bracketGap
#print axioms transvectionExponent
#print axioms radicalRows
#print axioms doubleProductRadical
#print axioms exponentGap
end NormalNine24
