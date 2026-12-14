import NilpotentSections117

/-!
# Unique binary square correction and constrained functional extensions

This module uses only `Std` and the previously checked, project-local
`NilpotentSections117` enumeration.  Its form theorem uses the explicit
vanishing-2x2-minors condition for rank at most one.  It proves the unique
square factor and its linearity, not merely a matrix-size calculation.

The extension theorem uses coordinates W = R ⊕ U0 ⊕ T after choosing a
complement U0 of U∩R in U and extending to W.  It counts actual linear
functionals extending prescribed data on R, and the subset also agreeing
with prescribed data on U0.  Existence of that coordinate splitting and
identification of the original subspaces with these coordinates remain
analytic inputs.  Agreement of diagonal data on an intersection is proved
for arbitrary supplied linear embeddings.  No assertion
about the subsequent radical-rank distribution is made here.
-/

namespace ConstrainedRankOne117

open SectionGraphs117

abbrev Functional (n : Nat) := Linear n 1
def value {n : Nat} (f : Functional n) (x : Vec n) : Bool := f x 0

theorem value_zero {n : Nat} (f : Functional n) : value f (vzero n) = false :=
  congrFun f.map_zero 0

theorem value_add {n : Nat} (f : Functional n) (x y : Vec n) :
    value f (vadd x y) = Bool.xor (value f x) (value f y) :=
  congrFun (f.map_add x y) 0

theorem functional_ext {n : Nat} {f g : Functional n}
    (h : ∀ x, value f x = value g x) : f = g := by
  apply Linear.ext
  intro x
  funext i
  have hi : i = 0 := Fin.ext (by omega)
  subst i
  exact h x

structure Bilinear (n : Nat) where
  toFun : Vec n → Vec n → Bool
  zero_left : ∀ y, toFun (vzero n) y = false
  zero_right : ∀ x, toFun x (vzero n) = false
  add_left : ∀ x y z, toFun (vadd x y) z = Bool.xor (toFun x z) (toFun y z)
  add_right : ∀ x y z, toFun x (vadd y z) = Bool.xor (toFun x y) (toFun x z)

instance {n : Nat} : CoeFun (Bilinear n) (fun _ => Vec n → Vec n → Bool) := ⟨Bilinear.toFun⟩

def Symmetric {n : Nat} (h : Bilinear n) : Prop := ∀ x y, h x y = h y x

/-- The literal determinantal criterion for binary rank at most one. -/
def MinorsZero {n : Nat} (h : Bilinear n) : Prop :=
  ∀ x y u v, Bool.and (h x u) (h y v) = Bool.and (h x v) (h y u)

theorem bool_xor_false_iff (b c : Bool) : Bool.xor b c = false ↔ b = c := by
  cases b <;> cases c <;> decide

theorem polar_zero_iff_symmetric {n : Nat} (h : Bilinear n) :
    (∀ x y, Bool.xor (h x y) (h y x) = false) ↔ Symmetric h := by
  constructor
  · intro hp x y
    exact (bool_xor_false_iff _ _).mp (hp x y)
  · intro hs x y
    exact (bool_xor_false_iff _ _).mpr (hs x y)

theorem diagonal_add {n : Nat} (h : Bilinear n) (hs : Symmetric h) (x y : Vec n) :
    h (vadd x y) (vadd x y) = Bool.xor (h x x) (h y y) := by
  rw [h.add_left, h.add_right, h.add_right, hs y x]
  cases hxx : h x x <;> cases hxy : h x y <;> cases hyy : h y y <;> rfl

def diagonalFunctional {n : Nat} (h : Bilinear n) (hs : Symmetric h) : Functional n where
  toFun x := fun _ => h x x
  map_zero := by
    funext i
    exact h.zero_left _
  map_add x y := by
    funext i
    exact diagonal_add h hs x y

theorem diagonal_value {n : Nat} (h : Bilinear n) (hs : Symmetric h) (x : Vec n) :
    value (diagonalFunctional h hs) x = h x x := rfl

/-- In characteristic two, the principal minors recover the unique square factor. -/
theorem symmetric_rank_one_square {n : Nat} (h : Bilinear n)
    (hs : Symmetric h) (hr : MinorsZero h) (x y : Vec n) :
    h x y = Bool.and (h x x) (h y y) := by
  have hm := hr x y x y
  rw [hs y x] at hm
  have hb : Bool.and (h x y) (h x y) = h x y := by
    cases h x y <;> rfl
  rw [hb] at hm
  exact hm.symm

theorem square_factor_unique {n : Nat} (h : Bilinear n) (hs : Symmetric h)
    (f : Functional n) (hf : ∀ x y, h x y = Bool.and (value f x) (value f y)) :
    f = diagonalFunctional h hs := by
  apply functional_ext
  intro x
  have hh := hf x x
  have hb : Bool.and (value f x) (value f x) = value f x := by
    cases value f x <;> rfl
  rw [hb] at hh
  exact hh.symm

theorem unique_linear_square_factor {n : Nat} (h : Bilinear n)
    (hs : Symmetric h) (hr : MinorsZero h) :
    ∃ f : Functional n,
      (∀ x y, h x y = Bool.and (value f x) (value f y)) ∧
      (∀ g : Functional n,
        (∀ x y, h x y = Bool.and (value g x) (value g y)) → g = f) := by
  refine ⟨diagonalFunctional h hs, ?_, ?_⟩
  · exact symmetric_rank_one_square h hs hr
  · intro g hg
    exact square_factor_unique h hs g hg

def corrected {n : Nat} (h : Bilinear n) (Q : Functional n) (x y : Vec n) : Bool :=
  Bool.xor (h x y) (Bool.and (value Q x) (value Q y))

/-- Vanishing of the corrected restriction fixes the whole functional uniquely. -/
theorem correction_vanishes_iff {n : Nat} (h : Bilinear n)
    (hs : Symmetric h) (hr : MinorsZero h) (Q : Functional n) :
    (∀ x y, corrected h Q x y = false) ↔ Q = diagonalFunctional h hs := by
  constructor
  · intro hQ
    apply square_factor_unique h hs Q
    intro x y
    exact (bool_xor_false_iff _ _).mp (hQ x y)
  · intro hQ
    subst Q
    intro x y
    apply (bool_xor_false_iff _ _).mpr
    exact symmetric_rank_one_square h hs hr x y

theorem square_implies_symmetric {n : Nat} (h : Bilinear n) (Q : Functional n)
    (hQ : ∀ x y, h x y = Bool.and (value Q x) (value Q y)) : Symmetric h := by
  intro x y
  rw [hQ x y, hQ y x]
  cases value Q x <;> cases value Q y <;> rfl

theorem square_implies_minors_zero {n : Nat} (h : Bilinear n) (Q : Functional n)
    (hQ : ∀ x y, h x y = Bool.and (value Q x) (value Q y)) : MinorsZero h := by
  intro x y u v
  rw [hQ x u, hQ y v, hQ x v, hQ y u]
  cases value Q x <;> cases value Q y <;> cases value Q u <;> cases value Q v <;> rfl

/-- No extra forms are counted by the correction event: its existence is exactly the square criterion. -/
theorem correction_exists_iff {n : Nat} (h : Bilinear n) :
    (∃ Q : Functional n, ∀ x y, corrected h Q x y = false) ↔
      Symmetric h ∧ MinorsZero h := by
  constructor
  · rintro ⟨Q, hQ⟩
    have hf : ∀ x y, h x y = Bool.and (value Q x) (value Q y) :=
      fun x y => (bool_xor_false_iff _ _).mp (hQ x y)
    exact ⟨square_implies_symmetric h Q hf, square_implies_minors_zero h Q hf⟩
  · rintro ⟨hs, hr⟩
    exact ⟨diagonalFunctional h hs, (correction_vanishes_iff h hs hr _).mpr rfl⟩

def restrictBilinear {n d : Nat} (h : Bilinear d) (i : Linear n d) : Bilinear n where
  toFun x y := h (i x) (i y)
  zero_left y := by rw [i.map_zero, h.zero_left]
  zero_right x := by rw [i.map_zero, h.zero_right]
  add_left x y z := by rw [i.map_add, h.add_left]
  add_right x y z := by rw [i.map_add, h.add_right]

/-- The square-factor data and radical diagonal agree on every literal intersection vector. -/
theorem diagonal_restrictions_agree {u r d : Nat} (h : Bilinear d)
    (i : Linear u d) (j : Linear r d)
    (hi : Symmetric (restrictBilinear h i)) (hj : Symmetric (restrictBilinear h j))
    {x : Vec u} {y : Vec r} (hxy : i x = j y) :
    value (diagonalFunctional (restrictBilinear h i) hi) x =
      value (diagonalFunctional (restrictBilinear h j) hj) y := by
  change h (i x) (i x) = h (j y) (j y)
  rw [hxy]

theorem vadd_shuffle {n : Nat} (a b c d : Vec n) :
    vadd (vadd a b) (vadd c d) = vadd (vadd a c) (vadd b d) := by
  funext i
  cases ha : a i <;> cases hb : b i <;> cases hc : c i <;> cases hd : d i <;>
    simp [vadd, ha, hb, hc, hd]

/-- Linear functionals on R⊕U0⊕T with fixed restriction q on R. -/
structure RadicalExtension (r u f : Nat) (q : Functional r) where
  toFun : Vec r → Vec u → Vec f → Vec 1
  map_zero : toFun (vzero r) (vzero u) (vzero f) = vzero 1
  map_add : ∀ x y z x' y' z',
    toFun (vadd x x') (vadd y y') (vadd z z') =
      vadd (toFun x y z) (toFun x' y' z')
  onRadical : ∀ x, toFun x (vzero u) (vzero f) = q x

theorem RadicalExtension.ext {r u f : Nat} {q : Functional r}
    {Q P : RadicalExtension r u f q}
    (h : ∀ x y z, Q.toFun x y z = P.toFun x y z) : Q = P := by
  cases Q with
  | mk Q Qz Qa Qr =>
    cases P with
    | mk P Pz Pa Pr =>
      have hQP : Q = P := funext (fun x => funext (fun y => funext (fun z => h x y z)))
      cases hQP
      rfl

def extensionFromPair {r u f : Nat} (q : Functional r)
    (g : Functional u) (t : Functional f) : RadicalExtension r u f q where
  toFun x y z := vadd (q x) (vadd (g y) (t z))
  map_zero := by rw [q.map_zero, g.map_zero, t.map_zero, zero_vadd, zero_vadd]
  map_add := by
    intro x y z x' y' z'
    rw [q.map_add, g.map_add, t.map_add]
    rw [vadd_shuffle (g y) (g y') (t z) (t z')]
    exact vadd_shuffle _ _ _ _
  onRadical := by
    intro x
    rw [g.map_zero, t.map_zero, zero_vadd, vadd_zero]

def restrictionU {r u f : Nat} {q : Functional r}
    (Q : RadicalExtension r u f q) : Functional u where
  toFun y := Q.toFun (vzero r) y (vzero f)
  map_zero := Q.map_zero
  map_add y y' := by
    simpa only [vadd_zero] using Q.map_add (vzero r) y (vzero f) (vzero r) y' (vzero f)

def restrictionFree {r u f : Nat} {q : Functional r}
    (Q : RadicalExtension r u f q) : Functional f where
  toFun z := Q.toFun (vzero r) (vzero u) z
  map_zero := Q.map_zero
  map_add z z' := by
    simpa only [vadd_zero] using Q.map_add (vzero r) (vzero u) z (vzero r) (vzero u) z'

theorem extension_decomposition {r u f : Nat} {q : Functional r}
    (Q : RadicalExtension r u f q) (x : Vec r) (y : Vec u) (z : Vec f) :
    Q.toFun x y z = vadd (q x) (vadd (restrictionU Q y) (restrictionFree Q z)) := by
  have h1 := Q.map_add x (vzero u) (vzero f) (vzero r) y z
  simp only [vadd_zero, zero_vadd] at h1
  rw [Q.onRadical] at h1
  have h2 := Q.map_add (vzero r) y (vzero f) (vzero r) (vzero u) z
  simp only [vadd_zero, zero_vadd] at h2
  rw [h2] at h1
  exact h1

theorem restrictionU_from_pair {r u f : Nat} (q : Functional r)
    (g : Functional u) (t : Functional f) :
    restrictionU (extensionFromPair q g t) = g := by
  apply Linear.ext
  intro y
  change vadd (q (vzero r)) (vadd (g y) (t (vzero f))) = g y
  rw [q.map_zero, t.map_zero, zero_vadd, vadd_zero]

theorem restrictionFree_from_pair {r u f : Nat} (q : Functional r)
    (g : Functional u) (t : Functional f) :
    restrictionFree (extensionFromPair q g t) = t := by
  apply Linear.ext
  intro z
  change vadd (q (vzero r)) (vadd (g (vzero u)) (t z)) = t z
  rw [q.map_zero, g.map_zero, zero_vadd, zero_vadd]

theorem extension_from_restrictions {r u f : Nat} {q : Functional r}
    (Q : RadicalExtension r u f q) :
    extensionFromPair q (restrictionU Q) (restrictionFree Q) = Q := by
  apply RadicalExtension.ext
  intro x y z
  exact (extension_decomposition Q x y z).symm

theorem extension_pair_injective {r u f : Nat} (q : Functional r)
    {p s : Functional u × Functional f}
    (h : extensionFromPair q p.1 p.2 = extensionFromPair q s.1 s.2) : p = s := by
  apply Prod.ext
  · have hU := congrArg restrictionU h
    simpa only [restrictionU_from_pair] using hU
  · have hF := congrArg restrictionFree h
    simpa only [restrictionFree_from_pair] using hF

def allRadicalExtensions {r : Nat} (q : Functional r) (u f : Nat) :
    List (RadicalExtension r u f q) :=
  (cartesian (allLinear u 1) (allLinear f 1)).map (fun p => extensionFromPair q p.1 p.2)

theorem allRadicalExtensions_complete {r u f : Nat} (q : Functional r)
    (Q : RadicalExtension r u f q) : Q ∈ allRadicalExtensions q u f := by
  apply List.mem_map.mpr
  exact ⟨(restrictionU Q, restrictionFree Q),
    mem_cartesian.mpr ⟨allLinear_complete u 1 _, allLinear_complete f 1 _⟩,
    extension_from_restrictions Q⟩

theorem allRadicalExtensions_nodup {r : Nat} (q : Functional r) (u f : Nat) :
    (allRadicalExtensions q u f).Nodup :=
  nodup_map_injective _ (cartesian_nodup (allLinear_nodup u 1) (allLinear_nodup f 1))
    (fun _ _ h => extension_pair_injective q h)

theorem allRadicalExtensions_length {r : Nat} (q : Functional r) (u f : Nat) :
    (allRadicalExtensions q u f).length = 2 ^ (u + f) := by
  simp only [allRadicalExtensions, List.length_map, cartesian_length, allLinear_length,
    Nat.mul_one, Nat.pow_add]

/-- The extra U0 restriction; compatibility on U∩R has already been absorbed into q. -/
abbrev ConstrainedExtension {r u : Nat} (q : Functional r) (ell : Functional u) (f : Nat) :=
  {Q : RadicalExtension r u f q // restrictionU Q = ell}

def constrainedFromFree {r u f : Nat} (q : Functional r) (ell : Functional u)
    (t : Functional f) : ConstrainedExtension q ell f :=
  ⟨extensionFromPair q ell t, restrictionU_from_pair q ell t⟩

theorem constrained_free_inverse {r u f : Nat} (q : Functional r) (ell : Functional u)
    (t : Functional f) : restrictionFree (constrainedFromFree q ell t).val = t :=
  restrictionFree_from_pair q ell t

theorem constrained_extension_inverse {r u f : Nat} (q : Functional r) (ell : Functional u)
    (Q : ConstrainedExtension q ell f) :
    constrainedFromFree q ell (restrictionFree Q.val) = Q := by
  apply Subtype.ext
  change extensionFromPair q ell (restrictionFree Q.val) = Q.val
  exact (congrArg (fun g : Functional u => extensionFromPair q g (restrictionFree Q.val))
    Q.property.symm).trans (extension_from_restrictions Q.val)

theorem constrained_from_free_injective {r u f : Nat} (q : Functional r) (ell : Functional u)
    {g t : Functional f} (h : constrainedFromFree q ell g = constrainedFromFree q ell t) :
    g = t := by
  have hf := congrArg (fun Q : ConstrainedExtension q ell f => restrictionFree Q.val) h
  simpa only [constrained_free_inverse] using hf

def allConstrainedExtensions {r u : Nat} (q : Functional r) (ell : Functional u) (f : Nat) :
    List (ConstrainedExtension q ell f) :=
  (allLinear f 1).map (constrainedFromFree q ell)

theorem allConstrainedExtensions_complete {r u f : Nat} (q : Functional r) (ell : Functional u)
    (Q : ConstrainedExtension q ell f) : Q ∈ allConstrainedExtensions q ell f := by
  apply List.mem_map.mpr
  exact ⟨restrictionFree Q.val, allLinear_complete f 1 _, constrained_extension_inverse q ell Q⟩

theorem allConstrainedExtensions_nodup {r u : Nat} (q : Functional r) (ell : Functional u)
    (f : Nat) : (allConstrainedExtensions q ell f).Nodup :=
  nodup_map_injective _ (allLinear_nodup f 1) (fun _ _ h => constrained_from_free_injective q ell h)

theorem allConstrainedExtensions_length {r u : Nat} (q : Functional r) (ell : Functional u)
    (f : Nat) : (allConstrainedExtensions q ell f).length = 2 ^ f := by
  simp only [allConstrainedExtensions, List.length_map, allLinear_length, Nat.mul_one]

/-- Exact conditioning multiplier from complete nonduplicating functional enumerations. -/
theorem radical_conditioning_multiplier {r u : Nat} (q : Functional r) (ell : Functional u)
    (f : Nat) :
    (allRadicalExtensions q u f).length = 2 ^ u * (allConstrainedExtensions q ell f).length := by
  rw [allRadicalExtensions_length, allConstrainedExtensions_length, Nat.pow_add]

theorem exact_radical_extension_counts {r u : Nat} (q : Functional r) (ell : Functional u)
    (f : Nat) :
    (allRadicalExtensions q u f).Nodup ∧
    (∀ Q, Q ∈ allRadicalExtensions q u f) ∧
    (allRadicalExtensions q u f).length = 2 ^ (u + f) ∧
    (allConstrainedExtensions q ell f).Nodup ∧
    (∀ Q, Q ∈ allConstrainedExtensions q ell f) ∧
    (allConstrainedExtensions q ell f).length = 2 ^ f ∧
    (allRadicalExtensions q u f).length = 2 ^ u * (allConstrainedExtensions q ell f).length :=
  ⟨allRadicalExtensions_nodup q u f, allRadicalExtensions_complete q,
    allRadicalExtensions_length q u f, allConstrainedExtensions_nodup q ell f,
    allConstrainedExtensions_complete q ell, allConstrainedExtensions_length q ell f,
    radical_conditioning_multiplier q ell f⟩

#print axioms polar_zero_iff_symmetric
#print axioms diagonal_add
#print axioms symmetric_rank_one_square
#print axioms square_factor_unique
#print axioms unique_linear_square_factor
#print axioms correction_vanishes_iff
#print axioms correction_exists_iff
#print axioms diagonal_restrictions_agree
#print axioms extension_from_restrictions
#print axioms extension_pair_injective
#print axioms constrained_free_inverse
#print axioms constrained_extension_inverse
#print axioms allRadicalExtensions_complete
#print axioms allRadicalExtensions_nodup
#print axioms allConstrainedExtensions_complete
#print axioms allConstrainedExtensions_nodup
#print axioms exact_radical_extension_counts

end ConstrainedRankOne117
