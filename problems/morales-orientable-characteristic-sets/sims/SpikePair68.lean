import Std

/-! Abstract exact lemmas for two-leg incidence-atom compression.
The formal power series group law and geometric compression are proved
in the accompanying mathematical manuscript. -/
namespace SpikePair68

/-- After normalizing the zero outside fiber to the diagonal, the two
components of every pair-supported stabilizer are the same map. -/
theorem pair_stabilizer_graph {X W : Type} (R : X → W → X) (w0 : W)
    (diag : ∀ x, R x w0 = x) (f g : X → X)
    (pres : ∀ x w, g (R x w) = R (f x) w) :
    f = g ∧ ∀ x w, f (R x w) = R (f x) w := by
  have he : f = g := by
    funext x
    have hh := pres x w0
    simpa [diag] using hh.symm
  exact ⟨he, by simpa [he] using pres⟩

/-- The diagonal relation is unchanged by lifting a preserving effective
map, and preservation of the original relation forces effective
preservation. The "section" is any representative of a difference value. -/
theorem compression_iff {X W R : Type} (d : X → X → R) (rho : W → R)
    (f g : X → X) (k : W → W) (eff : R → R)
    (sec : ∀ r, ∃ x y, d x y = r)
    (descends : ∀ x y, d (f x) (g y) = eff (d x y)) :
    (∀ x y w, d x y = rho w → d (f x) (g y) = rho (k w)) ↔
      (∀ w, eff (rho w) = rho (k w)) := by
  constructor
  · intro h w
    obtain ⟨x,y,hxy⟩ := sec (rho w)
    have hh := h x y w hxy
    rw [descends, hxy] at hh
    exact hh
  · intro h x y w hxy
    rw [descends,hxy,h]

/-- Intertwining every translation determines the affine normalizer
action from its action on the identity. -/
theorem affine_from_normalizer {X : Type}
    (add : X → X → X) (zero : X) (right_id : ∀ x, add x zero = x)
    (f beta : X → X)
    (normalizes : ∀ u x, f (add u x) = add (beta u) (f x)) :
    ∀ x, f x = add (beta x) (f zero) := by
  intro x
  simpa [right_id] using normalizes x zero

structure CommLaw (X : Type) where
  add : X → X → X
  neg : X → X
  zero : X
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  left_id : ∀ x, add zero x = x
  left_inv : ∀ x, add (neg x) x = zero
  neg_add : ∀ x y, neg (add x y) = add (neg x) (neg y)

theorem rearrange_four {X : Type} (G : CommLaw X) (a b c d : X) :
    G.add (G.add a b) (G.add c d) = G.add (G.add a c) (G.add b d) := by
  calc
    G.add (G.add a b) (G.add c d) = G.add a (G.add b (G.add c d)) := G.assoc _ _ _
    _ = G.add a (G.add (G.add b c) d) := by rw [G.assoc b c d]
    _ = G.add a (G.add (G.add c b) d) := by rw [G.comm b c]
    _ = G.add a (G.add c (G.add b d)) := by rw [G.assoc c b d]
    _ = G.add (G.add a c) (G.add b d) := (G.assoc _ _ _).symm

/-- Common affine automorphism on a pair induces the same automorphism
and the difference of the two translations on the effective coordinate. -/
theorem affine_difference {X : Type} (G : CommLaw X) (beta : X → X)
    (hom : ∀ x y, beta (G.add x y) = G.add (beta x) (beta y))
    (hneg : ∀ x, beta (G.neg x) = G.neg (beta x))
    (a b x y : X) :
    G.add (G.neg (G.add (beta x) a)) (G.add (beta y) b) =
      G.add (beta (G.add (G.neg x) y)) (G.add (G.neg a) b) := by
  rw [G.neg_add,hom,hneg]
  exact rearrange_four G _ _ _ _

/-- A difference coordinate has a representative on every fiber. -/
theorem difference_section {X : Type} (G : CommLaw X)
    (negzero : G.neg G.zero = G.zero) (r : X) :
    ∃ x y, G.add (G.neg x) y = r := by
  exact ⟨G.zero,r,by rw [negzero,G.left_id]⟩

/-- Cross-commutation with translations determines a right translation.
This is the algebraic core of the two-family centralizer lemma. -/
theorem cross_commutation {X : Type} (H : X → X → X) (e : X)
    (unit : ∀ x, H x e = x) (f : X → X)
    (cross : ∀ u x, f (H u x) = H u (f x)) :
    ∀ x, f x = H x (f e) := by
  intro x
  simpa [unit] using cross x e

/-- Associativity from commuting left and right translations, at a
parameter family which separates functions. In formal series, injection
of substitution by a nonconstant displacement gives 'separates'. -/
theorem associativity_from_cross {X S : Type}
    (H : X → X → X) (c : S → X)
    (separates : ∀ f g : X → X, (∀ s, f (c s) = g (c s)) → f = g)
    (cross : ∀ u v s, H (H u v) (c s) = H u (H v (c s))) :
    ∀ u v w, H (H u v) w = H u (H v w) := by
  intro u v w
  have he := separates (fun w => H (H u v) w) (fun w => H u (H v w)) (cross u v)
  exact congrFun he w

def bit (b : Bool) : Int := if b then 1 else 0
theorem pair_balance (x y : Bool) : bit x - bit y = 0 ↔ x = y := by
  cases x <;> cases y <;> decide

def splice {ι : Type} (a x y : ι → Bool) : ι → Bool :=
  fun i => if a i then x i else y i

/-- Pair duplication of a Boolean family; any partially chosen pair
is forbidden. A product cut lifts by assigning both copies to its block. -/
def doubled {ι : Type} (D : (ι → Bool) → Prop) (x : ι → Bool → Bool) : Prop :=
  (∀ i, x i false = x i true) ∧ D (fun i => x i false)

theorem doubled_splice {ι : Type} (D : (ι → Bool) → Prop)
    (a : ι → Bool)
    (cut : ∀ x y, D x → D y → D (splice a x y))
    (x y : ι → Bool → Bool) (hx : doubled D x) (hy : doubled D y) :
    doubled D (fun i j => if a i then x i j else y i j) := by
  constructor
  · intro i
    cases h : a i
    · simpa [h] using hy.1 i
    · simpa [h] using hx.1 i
  · exact cut _ _ hx.2 hy.2

/-- Zero balance at every duplicated leg is equivalent to whole-pair
selection. This is the independent-slack part of lifting a zero-sum
family; the ordinary effective sums are checked separately. -/
theorem all_pair_balance {ι : Type} (x : ι → Bool → Bool) :
    (∀ i, bit (x i false) - bit (x i true) = 0) ↔
      (∀ i, x i false = x i true) := by
  constructor
  · intro h i
    exact (pair_balance _ _).1 (h i)
  · intro h i
    exact (pair_balance _ _).2 (h i)

end SpikePair68

#print axioms SpikePair68.pair_stabilizer_graph
#print axioms SpikePair68.compression_iff
#print axioms SpikePair68.affine_from_normalizer
#print axioms SpikePair68.affine_difference
#print axioms SpikePair68.difference_section
#print axioms SpikePair68.cross_commutation
#print axioms SpikePair68.associativity_from_cross
#print axioms SpikePair68.pair_balance
#print axioms SpikePair68.doubled_splice
#print axioms SpikePair68.all_pair_balance
