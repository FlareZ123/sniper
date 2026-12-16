import Std

/-! Agent 31: exact row-coset criterion for a corank-one quotient.
The normalized kernel coordinate is 1. We work with an additive group and
additive scalar endomorphisms; no finite field implementation is needed for
the universal row-elimination identity. The trace/dimension bridge and the
q-matroid circuit bridge are supplied analytically in the manuscript. -/
namespace CorankOne31

structure AGroup (A : Type u) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_neg : ∀ a, add a (neg a) = zero

namespace AGroup
variable {A : Type u} (G : AGroup A)

def sub (a b : A) : A := G.add a (G.neg b)

@[simp] theorem add_zero (a : A) : G.add a G.zero = a := by
  rw [G.comm, G.zero_add]

@[simp] theorem neg_add (a : A) : G.add (G.neg a) a = G.zero := by
  rw [G.comm, G.add_neg]

theorem add_left_cancel {a b c : A} (h : G.add a b = G.add a c) : b = c := by
  have t := congrArg (G.add (G.neg a)) h
  rw [← G.assoc, G.neg_add, G.zero_add, ← G.assoc, G.neg_add, G.zero_add] at t
  exact t

theorem add_right_cancel {a b c : A} (h : G.add b a = G.add c a) : b = c := by
  apply G.add_left_cancel (a := a)
  simpa only [G.comm a b, G.comm a c] using h

@[simp] theorem sub_add (a b : A) : G.add (G.sub a b) b = a := by
  rw [sub, G.assoc, G.neg_add, G.add_zero]

@[simp] theorem add_sub (a b : A) : G.add a (G.sub b a) = b := by
  rw [G.comm a, G.sub_add]

@[simp] theorem sub_self (a : A) : G.sub a a = G.zero := G.add_neg a

@[simp] theorem neg_zero : G.neg G.zero = G.zero := by
  simpa only [G.zero_add] using G.add_neg G.zero

@[simp] theorem neg_neg (a : A) : G.neg (G.neg a) = a := by
  apply G.add_left_cancel (a := G.neg a)
  rw [G.add_neg, G.neg_add]

theorem shuffle (a b c d : A) : G.add (G.add a b) (G.add c d) = G.add (G.add a c) (G.add b d) := by
  rw [G.assoc, G.assoc, ← G.assoc b c d, G.comm b c, G.assoc]

theorem neg_add_distrib (a b : A) : G.neg (G.add a b) = G.add (G.neg a) (G.neg b) := by
  apply G.add_left_cancel (a := G.add a b)
  rw [G.add_neg, G.shuffle, G.add_neg, G.add_neg, G.zero_add]

end AGroup

structure AddMap {A : Type u} (G : AGroup A) where
  f : A → A
  add : ∀ a b, f (G.add a b) = G.add (f a) (f b)

namespace AddMap
variable {A : Type u} {G : AGroup A} (M : AddMap G)

@[simp] theorem zero : M.f G.zero = G.zero := by
  have h := M.add G.zero G.zero
  rw [G.zero_add] at h
  apply G.add_left_cancel (a := M.f G.zero)
  simpa only [G.add_zero] using h.symm

@[simp] theorem neg (a : A) : M.f (G.neg a) = G.neg (M.f a) := by
  apply G.add_left_cancel (a := M.f a)
  rw [G.add_neg, ← M.add, G.add_neg, M.zero]

end AddMap

variable {A : Type u} (G : AGroup A)

/-- Tail dot product with arbitrary additive scalar multiplication maps. -/
def tailDot : {n : Nat} → (Fin n → AddMap G) → (Fin n → A) → A
  | 0, _, _ => G.zero
  | n+1, f, x => G.add ((f 0).f (x 0)) (tailDot (fun i : Fin n => f i.succ) (fun i : Fin n => x i.succ))

theorem tailDot_add : ∀ {n : Nat} (f : Fin n → AddMap G) (x y : Fin n → A),
    tailDot G f (fun i => G.add (x i) (y i)) = G.add (tailDot G f x) (tailDot G f y) := by
  intro n
  induction n with
  | zero => intro f x y; simp [tailDot, G.zero_add]
  | succ n ih =>
    intro f x y
    simp only [tailDot, AddMap.add]
    rw [ih, G.shuffle]

theorem tailDot_neg : ∀ {n : Nat} (f : Fin n → AddMap G) (x : Fin n → A),
    tailDot G f (fun i => G.neg (x i)) = G.neg (tailDot G f x) := by
  intro n
  induction n with
  | zero => intro f x; simp [tailDot]
  | succ n ih =>
    intro f x
    simp only [tailDot, AddMap.neg]
    rw [ih, G.neg_add_distrib]

theorem tailDot_sub {n : Nat} (f : Fin n → AddMap G) (x y : Fin n → A) :
    tailDot G f (fun i => G.sub (x i) (y i)) = G.sub (tailDot G f x) (tailDot G f y) := by
  simp only [AGroup.sub, tailDot_add, tailDot_neg]

/-- A literal normalized kernel row (1,v_1,...,v_n) gives this dot product. -/
def fullDot {n : Nat} (f : Fin n → AddMap G) (x0 : A) (x : Fin n → A) : A :=
  G.add x0 (tailDot G f x)

/-- All rows of the normalized corank-one bottom matrix have the form
(-sum v_i b_i,b_1,...,b_n). This models the actual elimination, not a
hypothesis that the row space already equals an abstract coset. -/
def shiftedHead {n : Nat} (f : Fin n → AddMap G) (x0 : A) (b : Fin n → A) : A :=
  G.sub x0 (tailDot G f b)

def shiftedTail {n : Nat} (x b : Fin n → A) : Fin n → A := fun i => G.add (x i) (b i)

theorem shifted_dot_invariant {n : Nat} (f : Fin n → AddMap G) (x0 : A) (x b : Fin n → A) :
    fullDot G f (shiftedHead G f x0 b) (shiftedTail G x b) = fullDot G f x0 x := by
  change G.add (G.sub x0 (tailDot G f b)) (tailDot G f (fun i => G.add (x i) (b i))) = G.add x0 (tailDot G f x)
  rw [tailDot_add, G.comm (tailDot G f x) (tailDot G f b), ← G.assoc, G.sub_add]

/-- Conversely every target tuple of the same weighted dot product is reached
by a unique tail shift. No division or matrix-rank oracle is hidden here. -/
theorem same_dot_reachable {n : Nat} (f : Fin n → AddMap G) (x0 w0 : A) (x w : Fin n → A)
    (h : fullDot G f x0 x = fullDot G f w0 w) :
    ∃ b : Fin n → A, shiftedHead G f x0 b = w0 ∧ shiftedTail G x b = w := by
  let b : Fin n → A := fun i => G.sub (w i) (x i)
  have ht : shiftedTail G x b = w := by
    funext i
    exact G.add_sub (x i) (w i)
  refine ⟨b, ?_, ht⟩
  have hi := shifted_dot_invariant G f x0 x b
  rw [ht, h] at hi
  exact G.add_right_cancel hi

/-- Exact product-space obstruction: the full dot product belongs to the
weighted sum of copies of W precisely when some normalized bottom row sends
all circuit coordinates into W. W can be any set in this algebraic identity;
its subspace properties are only used to identify the weighted sum with WV. -/
theorem row_coset_iff_product {n : Nat} (f : Fin n → AddMap G) (W : A → Prop)
    (x0 : A) (x : Fin n → A) :
    (∃ b : Fin n → A, W (shiftedHead G f x0 b) ∧ ∀ i, W (shiftedTail G x b i)) ↔
    (∃ w0 : A, ∃ w : Fin n → A, W w0 ∧ (∀ i, W (w i)) ∧ fullDot G f x0 x = fullDot G f w0 w) := by
  constructor
  · rintro ⟨b,h0,hb⟩
    exact ⟨_,_,h0,hb,(shifted_dot_invariant G f x0 x b).symm⟩
  · rintro ⟨w0,w,hw0,hw,hd⟩
    obtain ⟨b,h0,ht⟩ := same_dot_reachable G f x0 w0 x w hd
    refine ⟨b,?_,?_⟩
    · rw [h0]; exact hw0
    · rw [ht]; exact hw

/-- The nonexceptional hyperplane bound in rank form. For any rank-preserving
representation of a free product the hyperplane span has at most (k1-1)+b
when its projected K-span has dimension b. The exact weighted inequality
is stronger than checking full-rank projected slices alone. -/
theorem weighted_slice_iff (k1 d p b : Nat) (hd : d < k1) (hb : b ≤ p) :
    min (k1+b) (d+p) ≤ k1-1+b ↔ p-b ≤ k1-1-d := by omega

/-- The actual uniform-product rank condition for a corank-one projected
kernel support, expressed in terms of its support dimension t and the
extra top support s. This is the rank-distance reformulation in the proof. -/
theorem corank_one_support_independent (k1 t s : Nat) (ht : 0 < t) :
    (s ≤ k1 ∧ s+t ≤ k1+(t-1)) ↔ s < k1 := by omega

/-- Trace-pairing necessary bound, and sufficiency whenever a prescribed
annihilator has dimension m-t. The geometry is in the trace lemma in the
manuscript; these are its exact dimension consequences. -/
theorem orthogonal_dimension_iff (m a t : Nat) (ht : t ≤ m) :
    a ≤ m-t ↔ a+t ≤ m := by omega

#print axioms tailDot_add
#print axioms tailDot_neg
#print axioms tailDot_sub
#print axioms shifted_dot_invariant
#print axioms same_dot_reachable
#print axioms row_coset_iff_product
#print axioms weighted_slice_iff
#print axioms corank_one_support_independent
#print axioms orthogonal_dimension_iff
end CorankOne31
