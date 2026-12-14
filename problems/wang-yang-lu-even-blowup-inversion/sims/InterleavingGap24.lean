import Std
namespace InterleavingGap24

def bx (a b : Bool) : Bool := Bool.xor a b

-- For i<j<k, the reverse-bit pattern (x,y,z) on ij,ik,jk
-- is cyclic iff the adjacent bits agree and the long bit differs.
def cyclic (x y z : Bool) : Bool := (x == z) && !(x == y)

theorem repeated_type_forces_uniform : ∀ a b : Bool,
    cyclic a b a = false → a = b := by decide

theorem cross_type_one_order : ∀ inner a b : Bool,
    cyclic inner a b = false → cyclic inner b a = false → a = b := by decide

theorem cross_type_other_order : ∀ inner a b : Bool,
    cyclic a b inner = false → cyclic b a inner = false → a = b := by decide

-- The [Z B] coordinate evaluations for type (i,0) and (i,e_j)
-- span all 2s coefficient directions, even with arbitrary group bits.
theorem coordinate_separation {s : Nat} (hs : 0 < s)
    (x y : Fin s → Bool)
    (h0 : ∀ i, x i = false)
    (h1 : ∀ i j, bx (x i) (y j) = false) :
    (∀ i, x i = false) ∧ (∀ j, y j = false) := by
  refine ⟨h0, ?_⟩
  intro j
  let i : Fin s := ⟨0, hs⟩
  have h := h1 i j
  rw [h0 i] at h
  cases hj : y j <;> simp [bx, hj] at h ⊢

-- The block matrix [[C,I],[I,0]] is injective.  The first component
-- is written with an abstract function c because no property of C
-- except equality of its value on equal x is needed.
theorem hyperbolic_translate_injective {s : Nat}
    (c : (Fin s → Bool) → (Fin s → Bool))
    (x x' y y' : Fin s → Bool)
    (h1 : ∀ i, bx (c x i) (y i) = bx (c x' i) (y' i))
    (h2 : x = x') : y = y' := by
  subst x'
  funext i
  have h := h1 i
  cases hc : c x i <;> cases hy : y i <;> cases hy' : y' i <;>
    simp [bx, hc, hy, hy'] at h ⊢

-- Hyperbolic form local transition and special triangle pattern.
def hp (z1 z2 b1 b2 z1' z2' b1' b2' : Bool) : Bool :=
  bx (bx (z1 && b1') (z2 && b2')) (bx (b1 && z1') (b2 && z2'))

theorem gap_one_transition : ∀ z1 z2 b1 b2 z1' z2' b1' b2' : Bool,
    hp z1 z2 (!b1) b2 z1' z2' b1' b2' =
      bx (hp z1 z2 b1 b2 z1' z2' b1' b2') z1' := by decide

theorem gap_two_transition : ∀ z1 z2 b1 b2 z1' z2' b1' b2' : Bool,
    hp z1 z2 b1 (!b2) z1' z2' b1' b2' =
      bx (hp z1 z2 b1 b2 z1' z2' b1' b2') z2' := by decide

theorem special_triangle : ∀ b1 b2 : Bool,
    hp true true b1 b2 true true (!b1) b2 = true ∧
    hp true true (!b1) b2 true true (!b1) (!b2) = true ∧
    hp true true b1 b2 true true (!b1) (!b2) = false := by decide

theorem regular_triangle : ∀ a : Bool,
    bx a (true && false) = a ∧ bx a (false && true) = a ∧
    bx a (true && true) = !a := by decide

-- Forest bound arithmetic: h is number of distinct singleton heads,
-- c is number of non-path repeat-graph components, s the incidence rank.
theorem forest_rank_bound (c h s e g n cycles : Nat)
    (hh : h ≤ s) (hc : c ≤ h+2*(s-h))
    (he : e + cycles = n+2*s+g) :
    n+c+g+2*h ≤ e+cycles+h := by omega

theorem excess_gap (n m regular : Nat) (h : n=m+regular) :
    (n+4*m) - (regular+4*m) = m := by omega

#print axioms repeated_type_forces_uniform
#print axioms cross_type_one_order
#print axioms cross_type_other_order
#print axioms coordinate_separation
#print axioms hyperbolic_translate_injective
#print axioms gap_one_transition
#print axioms gap_two_transition
#print axioms special_triangle
#print axioms regular_triangle
#print axioms forest_rank_bound
#print axioms excess_gap
end InterleavingGap24
