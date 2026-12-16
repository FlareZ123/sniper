import Std

namespace BufferSwap39

variable {L : Type} [DecidableEq L]

def mass (n : Nat) (a i : L) : Nat := if a = i then n else 0

def left (p q : Nat) (a b r : L) (i : L) : Nat :=
  mass p a i + mass q b i + mass p r i

def right (p q : Nat) (a b r : L) (i : L) : Nat :=
  mass q a i + mass p b i + mass p r i

-- The three buffer moves are exact coordinatewise weight equalities.
theorem buffer_left_one (p q : Nat) (a b r : L) :
    left p q a b r = left p q r b a := by
  funext i
  simp only [left]
  omega

theorem buffer_right_two (p q : Nat) (a b r : L) :
    right p q r b a = right p q r a b := by
  funext i
  simp only [right]
  omega

theorem buffer_left_three (p q : Nat) (a b r : L) :
    left p q r a b = left p q b a r := by
  funext i
  simp only [left]
  omega

-- Context of fixed omitted slots is completely arbitrary.
theorem buffer_semantic {C : Type} (p q : Nat) (X Y : L → Nat)
    (F G : (L → Nat) → C)
    (h : ∀ a b r : L,
      F (fun i => X i + left p q a b r i) =
      G (fun i => Y i + right p q a b r i))
    (a b r : L) :
      F (fun i => X i + left p q a b r i) =
      F (fun i => X i + left p q b a r i) := by
  calc
    F (fun i => X i + left p q a b r i) =
        F (fun i => X i + left p q r b a i) := by rw [buffer_left_one]
    _ = G (fun i => Y i + right p q r b a i) := h r b a
    _ = G (fun i => Y i + right p q r a b i) := by rw [buffer_right_two]
    _ = F (fun i => X i + left p q r a b i) := (h r a b).symm
    _ = F (fun i => X i + left p q b a r i) := by rw [buffer_left_three]

-- If q=p+1, an opposite-pair swap transfers a common unit.
theorem adjacent_transfer_left (p : Nat) (a b : L) :
    (fun i => mass p a i + mass (p+1) b i + mass 1 a i) =
    (fun i => mass p b i + mass (p+1) a i + mass 1 b i) := by
  funext i
  by_cases ha : a = i <;> by_cases hb : b = i <;> simp [mass, ha, hb] <;> omega

theorem adjacent_transfer_right (p : Nat) (a b : L) :
    (fun i => mass (p+1) a i + mass p b i + mass 1 b i) =
    (fun i => mass (p+1) b i + mass p a i + mass 1 a i) := by
  funext i
  by_cases ha : a = i <;> by_cases hb : b = i <;> simp [mass, ha, hb] <;> omega

-- The common 3+unit versus weight 4 exchange, and 2+unit versus common 3.
theorem three_unit_four (a b : L) :
    (fun i => mass 3 a i + mass 1 a i + mass 4 b i) =
    (fun i => mass 3 b i + mass 1 b i + mass 4 a i) := by
  funext i
  by_cases ha : a = i <;> by_cases hb : b = i <;> simp [mass, ha, hb]

theorem two_unit_three (a b : L) :
    (fun i => mass 2 a i + mass 1 a i + mass 3 b i) =
    (fun i => mass 2 b i + mass 1 b i + mass 3 a i) := by
  funext i
  by_cases ha : a = i <;> by_cases hb : b = i <;> simp [mass, ha, hb]

-- The binary (one unit, one common 3, one reciprocal 2/4 pair) base.
def bEdge (x y : Nat) : Prop :=
  ∃ a b c d : Fin 2, x = a.val + 3*b.val + 2*c.val + 4*d.val ∧
                       y = a.val + 3*b.val + 4*c.val + 2*d.val

instance (x y : Nat) : Decidable (bEdge x y) := inferInstanceAs (Decidable (∃ a b c d : Fin 2, x = a.val + 3*b.val + 2*c.val + 4*d.val ∧ y = a.val + 3*b.val + 4*c.val + 2*d.val))

theorem binary_reciprocal (x y : Nat) : bEdge x y → bEdge y x := by
  rintro ⟨a,b,c,d,hx,hy⟩
  exact ⟨a,b,d,c,by omega,by omega⟩

theorem binary_loop_or_neighbor : ∀ x : Fin 11,
    bEdge x.val x.val ∨ ∃ y : Fin 11, bEdge x.val y.val ∧ bEdge y.val y.val := by decide

theorem binary_base {C : Type} (F G : Nat → C)
    (h : ∀ x y, bEdge x y → F x = G y) (x : Fin 11) : F x.val = G x.val := by
  rcases binary_loop_or_neighbor x with hloop | ⟨y,hxy,hyy⟩
  · exact h _ _ hloop
  · exact (h _ _ hxy).trans ((h _ _ hyy).symm.trans (h _ _ (binary_reciprocal _ _ hxy)))

-- The arithmetic in the small-coordinate induction.
theorem residual_visibility (k p m t x : Nat)
    (hk : k ≥ 3) (hp : p ≥ 2) (hm : m ≥ (k-1)*(p-1))
    (hvis : m+p*t ≥ p*(k-1)) (hx : x < p) :
    m-x ≥ (k-2)*(p-1) ∧ m-x+p*t ≥ p*(k-2)+1 := by
  have h1 : (k-1)*(p-1) = (k-2)*(p-1)+(p-1) := by
    have he : k-1 = (k-2)+1 := by omega
    rw [he, Nat.add_mul, Nat.one_mul]
  have h2 : p*(k-1) = p*(k-2)+p := by
    have he : k-1 = (k-2)+1 := by omega
    rw [he, Nat.mul_add, Nat.mul_one]
  omega

#print axioms buffer_semantic
#print axioms adjacent_transfer_left
#print axioms adjacent_transfer_right
#print axioms three_unit_four
#print axioms two_unit_three
#print axioms binary_base
#print axioms residual_visibility

end BufferSwap39
