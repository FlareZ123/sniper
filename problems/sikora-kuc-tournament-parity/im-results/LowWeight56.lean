import Std

namespace LowWeight56

def bx (xs : List Bool) : Bool := xs.foldr Bool.xor false

theorem bx_xor {α : Type} (ls : List α) (f g : α → Bool) :
    bx (ls.map (fun x => f x ^^ g x)) = (bx (ls.map f) ^^ bx (ls.map g)) := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons] at ih ⊢
    rw [ih]
    cases f x <;> cases g x <;> cases (xs.map f).foldr Bool.xor false <;>
      cases (xs.map g).foldr Bool.xor false <;> rfl

theorem bx_congr {α : Type} (ls : List α) (f g : α → Bool)
    (h : ∀ i ∈ ls, f i = g i) : bx (ls.map f) = bx (ls.map g) := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bx, List.foldr_cons]
    rw [h x (by simp)]
    exact congrArg (Bool.xor (g x)) (ih (fun y hy => h y (by simp [hy])))

def dot {α : Type} (ls : List α) (f g : α → Bool) : Bool :=
  bx (ls.map (fun i => f i && g i))

theorem dot_add_right {α : Type} (ls : List α) (f g h : α → Bool) :
    dot ls f (fun i => g i ^^ h i) = (dot ls f g ^^ dot ls f h) := by
  unfold dot
  rw [← bx_xor]
  apply bx_congr
  intro i _
  change (f i && (g i ^^ h i)) = ((f i && g i) ^^ (f i && h i))
  cases f i <;> cases g i <;> cases h i <;> rfl

theorem dot_self {α : Type} (ls : List α) (f : α → Bool) :
    dot ls f f = bx (ls.map f) := by
  unfold dot
  apply bx_congr
  intro i _
  cases f i <;> rfl

-- Two even members of one orthogonal coset intersect evenly. The second
-- premise expresses orthogonality of u to the codeword u+v.
theorem orthogonal_coset_even_intersection {α : Type} (ls : List α)
    (u v : α → Bool) (heven : bx (ls.map u) = false)
    (horth : dot ls u (fun i => u i ^^ v i) = false) :
    dot ls u v = false := by
  rw [dot_add_right, dot_self, heven] at horth
  simpa using horth

-- Orthogonality to pair-unions forces the intersection parities to agree.
theorem equal_pair_intersection {α : Type} (ls : List α)
    (u p q : α → Bool) (horth : dot ls u (fun i => p i ^^ q i) = false) :
    dot ls u p = dot ls u q := by
  rw [dot_add_right] at horth
  cases hp : dot ls u p <;> cases hq : dot ls u q <;> simp_all

-- For syndrome classes of coordinate pairs: in a self-orthogonal code
-- any low-weight word orthogonal to all pair-unions cannot meet every
-- pair oddly when the number of disjoint pairs exceeds its weight.
theorem large_class_even (weight : Nat) (parities : List Bool)
    (hsize : weight < parities.length)
    (hcount : (parities.filter id).length ≤ weight)
    (heq : ∀ a ∈ parities, ∀ b ∈ parities, a = b) :
    ∀ a ∈ parities, a = false := by
  intro a ha
  cases a with
  | false => rfl
  | true =>
    have ht : ∀ b ∈ parities, b = true := fun b hb => (heq true ha b hb).symm
    have hl : parities.filter id = parities := by
      apply List.filter_eq_self.mpr
      intro b hb
      exact ht b hb
    rw [hl] at hcount
    omega

-- Pair-class charge under eta -> a+eta, the elementary inequality used
-- in both the coset tetrad count and convolution bound.
theorem twice_product_le_squares (a b : Nat) : 2*a*b ≤ a*a+b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_assoc, Nat.add_mul, Nat.mul_add]
    rw [Nat.mul_comm k a]
    omega
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.mul_assoc, Nat.add_mul, Nat.mul_add]
    rw [Nat.mul_comm k b]
    omega

-- The exact constant charged for the large-class, small-partner, and
-- low-degree residual tetrads, using four times the integer quantities.
theorem coset_charge (N A removed large small rest : Nat)
    (hrem : 4*removed ≤ 12*A+2*N)
    (hlarge : 4*large ≤ 8*A+2*N)
    (hsmall : small ≤ 2*N)
    (hrest : 4*rest ≤ 7*N) : removed+large+small+rest ≤ 5*(A+N) := by
  omega

#print axioms orthogonal_coset_even_intersection
#print axioms equal_pair_intersection
#print axioms large_class_even
#print axioms twice_product_le_squares
#print axioms coset_charge
end LowWeight56
