import Std

/-! Abstract algebraic core of pair-column collapse for a formal spike
hypersurface. No claims about formal power series or geometric instantiation
are encoded here; the manuscript proves those bridges. -/
namespace SpikePairCollapse44

structure Ops (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

variable {G : Type} (o : Ops G)

 theorem inv_unique (a b : G) (h : o.mul b a = o.one) : b = o.inv a := by
  calc
    b = o.mul b o.one := (o.mul_one b).symm
    _ = o.mul b (o.mul a (o.inv a)) := congrArg (o.mul b) (o.mul_inv a).symm
    _ = o.mul (o.mul b a) (o.inv a) := (o.assoc b a (o.inv a)).symm
    _ = o.inv a := by rw [h, o.one_mul]

 theorem inv_one : o.inv o.one = o.one := by
  have h := o.inv_mul o.one
  rw [o.mul_one] at h
  exact h

 theorem inv_mul_rev (a b : G) : o.inv (o.mul a b) = o.mul (o.inv b) (o.inv a) := by
  symm
  apply inv_unique o
  calc
    o.mul (o.mul (o.inv b) (o.inv a)) (o.mul a b)
      = o.mul (o.inv b) (o.mul (o.inv a) (o.mul a b)) := o.assoc _ _ _
    _ = o.mul (o.inv b) (o.mul (o.mul (o.inv a) a) b) :=
      congrArg (o.mul (o.inv b)) (o.assoc _ _ _).symm
    _ = o.one := by rw [o.inv_mul, o.one_mul, o.inv_mul]

 def quotient (x y : G) : G := o.mul y (o.inv x)

 theorem quotient_at_one (y : G) : quotient o o.one y = y := by
  unfold quotient
  rw [inv_one o, o.mul_one]

 theorem quotient_right_translate (x y b : G) :
    quotient o (o.mul x b) (o.mul y b) = quotient o x y := by
  unfold quotient
  rw [inv_mul_rev o]
  calc
    o.mul (o.mul y b) (o.mul (o.inv b) (o.inv x))
      = o.mul y (o.mul b (o.mul (o.inv b) (o.inv x))) := o.assoc _ _ _
    _ = o.mul y (o.mul (o.mul b (o.inv b)) (o.inv x)) :=
      congrArg (o.mul y) (o.assoc _ _ _).symm
    _ = o.mul y (o.inv x) := by rw [o.mul_inv, o.one_mul]

 theorem restore_pair (x y : G) : o.mul (quotient o x y) x = y := by
  unfold quotient
  rw [o.assoc, o.inv_mul, o.mul_one]

 theorem quotient_of_restored (x r : G) : quotient o x (o.mul r x) = r := by
  unfold quotient
  rw [o.assoc, o.mul_inv, o.mul_one]

 theorem pair_coordinates_bijective :
    (∀ x y : G, (x, o.mul (quotient o x y) x) = (x,y)) ∧
    (∀ x r : G, (x, quotient o x (o.mul r x)) = (x,r)) := by
  constructor
  · intro x y; rw [restore_pair o]
  · intro x r; rw [quotient_of_restored o]

/- Invariance under all right translations forces exact factorization through
   the quotient; works for any codomain and any frozen outside variables. -/
 theorem invariant_factors {W V : Type} (f : G → G → W → V)
    (invariant : ∀ x y b w, f (o.mul x b) (o.mul y b) w = f x y w) :
    ∀ x y w, f x y w = f o.one (quotient o x y) w := by
  intro x y w
  have h := invariant x y (o.inv x) w
  rw [o.mul_inv] at h
  exact h.symm

 theorem factors_invariant {W V : Type} (f : G → G → W → V)
    (factor : ∀ x y w, f x y w = f o.one (quotient o x y) w) :
    ∀ x y b w, f (o.mul x b) (o.mul y b) w = f x y w := by
  intro x y b w
  rw [factor (o.mul x b) (o.mul y b) w, quotient_right_translate o, factor x y w]

/- A pair map normalizing simultaneous translations induces a one-coordinate
   map on the quotient. The witness b' may depend on the input x,y,b; the
   exact group-law cancellation suffices. -/
 def induced (f g : G → G) (r : G) : G := quotient o (f o.one) (g r)

 theorem normalizer_descends (f g : G → G)
    (normalizes : ∀ x y b, ∃ b' : G,
       f (o.mul x b) = o.mul (f x) b' ∧
       g (o.mul y b) = o.mul (g y) b') :
    ∀ x y, quotient o (f x) (g y) = induced o f g (quotient o x y) := by
  intro x y
  obtain ⟨b', hf, hg⟩ := normalizes x y (o.inv x)
  rw [o.mul_inv] at hf
  change g (quotient o x y) = o.mul (g y) b' at hg
  unfold induced
  rw [hf, hg, quotient_right_translate o]

 theorem identity_induced : ∀ r : G, induced o id id r = r := by
  intro r; exact quotient_at_one o r

/- Exact graph predicate, including both directions of preservation. The
   reduced condition is universal over r,w (all reduced points), not merely
   a necessary test at a single fiber. -/
 theorem preserve_iff_reduced {W Z : Type} (K : G → W → Z)
    (f g : G → G) (out : W → W) (zmap : Z → Z)
    (normalizes : ∀ x y b, ∃ b' : G,
       f (o.mul x b) = o.mul (f x) b' ∧
       g (o.mul y b) = o.mul (g y) b') :
    (∀ x y w, zmap (K (quotient o x y) w) = K (quotient o (f x) (g y)) (out w)) ↔
    (∀ r w, zmap (K r w) = K (induced o f g r) (out w)) := by
  constructor
  · intro h r w
    have hh := h o.one r w
    rw [quotient_at_one o] at hh
    exact hh
  · intro h x y w
    rw [normalizer_descends o f g normalizes]
    exact h (quotient o x y) w

/- Exact general factorization of a relation invariant under a pair action.
   No topology or finite restriction appears in these statements. -/
 theorem relation_collapse {W Z : Type} (F : G → G → W → Z)
    (invariant : ∀ x y b w, F (o.mul x b) (o.mul y b) w = F x y w) :
    ∃ K : G → W → Z, ∀ x y w, F x y w = K (quotient o x y) w :=
  ⟨F o.one, invariant_factors o F invariant⟩

end SpikePairCollapse44

#print axioms SpikePairCollapse44.inv_mul_rev
#print axioms SpikePairCollapse44.quotient_right_translate
#print axioms SpikePairCollapse44.pair_coordinates_bijective
#print axioms SpikePairCollapse44.invariant_factors
#print axioms SpikePairCollapse44.factors_invariant
#print axioms SpikePairCollapse44.normalizer_descends
#print axioms SpikePairCollapse44.preserve_iff_reduced
#print axioms SpikePairCollapse44.relation_collapse
