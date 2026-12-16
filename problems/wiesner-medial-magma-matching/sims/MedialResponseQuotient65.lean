import Std

namespace MedialResponseQuotient65

variable {A : Type}

-- Equality of all response coordinates indexed by products with b.
def ResponseEq (m : A → A → A) (b x y : A) : Prop :=
  ∀ a, m (m a b) x = m (m a b) y

def responseSetoid (m : A → A → A) (b : A) : Setoid A where
  r := ResponseEq m b
  iseqv := ⟨fun _ _ => rfl, fun h a => (h a).symm,
    fun h k a => (h a).trans (k a)⟩

def fiberSetoid (m : A → A → A) (b : A) : Setoid A where
  r x y := m b x = m b y
  iseqv := ⟨fun _ => rfl, Eq.symm, Eq.trans⟩

theorem rightFiberTransport (m : A → A → A)
    (med : ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (b c x y : A) (h : m b x = m b y) :
    ResponseEq m b (m c x) (m c y) := by
  intro a
  calc
    m (m a b) (m c x) = m (m a c) (m b x) := med a b c x
    _ = m (m a c) (m b y) := by rw [h]
    _ = m (m a b) (m c y) := (med a b c y).symm

theorem leftFiberTransport (m : A → A → A)
    (comm : ∀ a b, m a b = m b a)
    (med : ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (b c d x : A) (h : m b c = m b d) :
    ResponseEq m b (m c x) (m d x) := by
  rw [comm c x, comm d x]
  exact rightFiberTransport m med b x c d h

theorem blockConst (m : A → A → A)
    (comm : ∀ a b, m a b = m b a)
    (med : ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (b c d x y : A) (hc : m b c = m b d) (hx : m b x = m b y) :
    ResponseEq m b (m c x) (m d y) := by
  intro a
  exact ((leftFiberTransport m comm med b c d x hc) a).trans
    ((rightFiberTransport m med b d x y hx) a)

-- The block map from the fiber quotient to the response quotient.
def blockMap (m : A → A → A)
    (comm : ∀ a b, m a b = m b a)
    (med : ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (b : A) : Quotient (fiberSetoid m b) → Quotient (fiberSetoid m b) →
      Quotient (responseSetoid m b) :=
  fun q r => Quotient.liftOn₂ q r
    (fun c x => Quotient.mk _ (m c x))
    (fun c x d y hc hx => Quotient.sound (blockConst m comm med b c d x y hc hx))

theorem blockMap_mk (m : A → A → A)
    (comm : ∀ a b, m a b = m b a)
    (med : ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (b c x : A) :
    blockMap m comm med b (Quotient.mk _ c) (Quotient.mk _ x) =
      Quotient.mk (responseSetoid m b) (m c x) := rfl

-- A same-b-fiber edge in the bipartite graph forces equal response vectors.
theorem jointFiberStep (m : A → A → A)
    (med : ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (b c x y : A) (h : m b x = m b y) :
    ResponseEq m b (m c x) (m c y) := rightFiberTransport m med b c x y h

-- Any finite response-equality path preserves the response vector.
inductive ResponsePath (m : A → A → A) (b : A) : A → A → Prop where
  | nil (x : A) : ResponsePath m b x x
  | step {x y z : A} : ResponseEq m b x y → ResponsePath m b y z → ResponsePath m b x z

theorem pathConst (m : A → A → A) (b x y : A) (h : ResponsePath m b x y) :
    ResponseEq m b x y := by
  induction h with
  | nil x => intro a; rfl
  | step h _ ih => intro a; exact (h a).trans (ih a)

-- The elementary degree-moment coverage polynomial, with no division.
theorem coveragePolynomial (j k : Nat) (hj : 1 ≤ j) (hk : j ≤ k) :
    k + j*(j-1) ≤ k*j := by
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hj
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hk
  rw [hd, ha]
  have he : 1+a-1 = a := by omega
  rw [he]
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  rw [Nat.mul_comm d a]
  omega

#print axioms rightFiberTransport
#print axioms leftFiberTransport
#print axioms blockConst
#print axioms blockMap_mk
#print axioms jointFiberStep
#print axioms pathConst
#print axioms coveragePolynomial

end MedialResponseQuotient65
