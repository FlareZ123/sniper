import Std

namespace InvertibleSeries31

-- Algebra of the degree-two commutator coefficient. The four scalars stand
-- for individual coordinate products; sum over the intermediate index.
theorem crossCoefficient (x y z w : Int) :
    (2*x+y)*(z+2*w) - (x+2*y)*(2*z+w) = 3*(x*w-y*z) := by
  grind

-- No matrix or analytic assumptions in the following group-word lemma.
structure Ops (M : Type) where
  one : M
  mul : M → M → M
  inv : M → M
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

variable {M Q A : Type}

def wp (m : Ops M) (letter : A → M) : List A → M
  | [] => m.one
  | a::w => m.mul (letter a) (wp m letter w)

def walk (step : Q → A → Q) : Q → List A → Q
  | q, [] => q
  | q, a::w => walk step (step q a) w

def edges (step : Q → A → Q) : Q → List A → List (Q × A)
  | _, [] => []
  | q, a::w => (q,a)::edges step (step q a) w

def edgeProd (m : Ops M) (letter : A → M) (rep : Q → M)
    (step : Q → A → Q) : List (Q × A) → M
  | [] => m.one
  | (q,a)::es => m.mul (m.mul (m.mul (rep q) (letter a)) (m.inv (rep (step q a))))
      (edgeProd m letter rep step es)

-- Telescoping the Schreier labels gives the literal matrix word product
-- including both end representatives.
theorem schreier_telescope (m : Ops M) (letter : A → M) (rep : Q → M)
    (step : Q → A → Q) (q : Q) (w : List A) :
    m.mul (edgeProd m letter rep step (edges step q w)) (rep (walk step q w))
      = m.mul (rep q) (wp m letter w) := by
  induction w generalizing q with
  | nil => simp [edgeProd,edges,walk,wp,m.one_mul,m.mul_one]
  | cons a w ih =>
    simp only [edgeProd,edges,walk,wp,m.assoc]
    rw [ih]
    rw [← m.assoc (m.inv (rep (step q a))),m.inv_mul,m.one_mul]

-- Commuting edge labels make their product independent of edge order.
theorem perm_product (m : Ops M) (label : A → M)
    (comm : ∀ a b, m.mul (label a) (label b) = m.mul (label b) (label a))
    {xs ys : List A} (h : xs.Perm ys) : wp m label xs = wp m label ys := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [wp,ih]
  | swap a b l =>
    simp only [wp, ← m.assoc]
    rw [comm b a]
  | trans _ _ h1 h2 => exact h1.trans h2

-- Edge inventory: peeling a suffix plus its closing edge into a recorded
-- cycle, rather than appending it to the active stack, is a permutation.
theorem pop_inventory (skeleton stackPrefix stackSuffix : List A)
    (e : A) (recorded : List A) :
    (skeleton ++ (stackPrefix ++ stackSuffix ++ [e]) ++ recorded).Perm
      (skeleton ++ stackPrefix ++ (recorded ++ (stackSuffix ++ [e]))) := by
  simp only [List.append_assoc]
  apply List.Perm.append_left
  apply List.Perm.append_left
  rw [← List.append_assoc]
  exact List.perm_append_comm

-- Reinsert the recorded cycles into a chosen skeleton; each insertion
-- leaves the multiset of skeleton edges and recorded edges unchanged.
theorem insert_inventory (left right cycle : List A) :
    (left ++ right ++ cycle).Perm (left ++ cycle ++ right) := by
  simp only [List.append_assoc]
  exact List.Perm.append_left _ List.perm_append_comm

end InvertibleSeries31

#print axioms InvertibleSeries31.crossCoefficient
#print axioms InvertibleSeries31.schreier_telescope
#print axioms InvertibleSeries31.perm_product
#print axioms InvertibleSeries31.pop_inventory
#print axioms InvertibleSeries31.insert_inventory
