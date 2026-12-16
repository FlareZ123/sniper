import Std

/-! Independent graph-theoretic and projectivization bridge for the finite
nonassociative zero-divisor retract theorem. The random multiplication and the
linear-algebra proof of existence of the four good events are not formalized.
The rooted-tree parity labels are explicit hypotheses, with their ordinary
finite-forest construction justified in the accompanying mathematical review.
No associativity or commutativity of a field multiplication is assumed here. -/
namespace RetractReview21

universe u v w z s

/-- A retraction onto an induced copy of the target graph. -/
structure Retraction {P : Type u} {V : Type v}
    (H : P → P → Prop) (G : V → V → Prop) where
  embedding : V → P
  retract : P → V
  induced : ∀ a b, H (embedding a) (embedding b) ↔ G a b
  hom : ∀ p q, H p q → G (retract p) (retract q)
  fixes : ∀ a, retract (embedding a) = a

theorem embedding_injective {P : Type u} {V : Type v}
    {H : P → P → Prop} {G : V → V → Prop} (R : Retraction H G) :
    ∀ a b, R.embedding a = R.embedding b → a = b := by
  intro a b h
  have h' := congrArg R.retract h
  simpa only [R.fixes] using h'

/-- Choosing one member of each nonempty core support preserves adjacency
    when every cross-support pair is an edge of the target. -/
theorem support_selector_hom {P : Type u} {V : Type v}
    (H : P → P → Prop) (G : V → V → Prop) (core : P → Prop)
    (supp : P → V → Prop) (pick : P → V)
    (chosen : ∀ p, core p → supp p (pick p))
    (cross : ∀ p q a b, core p → core q → H p q →
       supp p a → supp q b → G a b) :
    ∀ p q, core p → core q → H p q → G (pick p) (pick q) := by
  intro p q hp hq h
  exact cross p q (pick p) (pick q) hp hq h (chosen p hp) (chosen q hq)

/-- Each exterior connected component has a two-coloring, and either no
attachment or a unique core anchor with the color of its attachment endpoint.
The conditions below are the edge-local consequences of those hypotheses. -/
structure ForestLabels {P : Type u} {C : Type w}
    (H : P → P → Prop) (core : P → Prop) where
  comp : P → C
  color : P → Bool
  anchor : C → Option (P × Bool)
  exterior : ∀ p q, ¬ core p → ¬ core q → H p q →
    comp p = comp q ∧ color p ≠ color q
  attach : ∀ p q, core p → ¬ core q → H p q →
    anchor (comp q) = some (p, color q)

def extend {P : Type u} {V : Type v} {C : Type w}
    {H : P → P → Prop} {core : P → Prop} [DecidablePred core]
    (L : ForestLabels (C := C) H core) (g : P → V) (nb : V → V)
    (a b : V) (p : P) : V :=
  if core p then g p else
    match L.anchor (L.comp p) with
    | none => if L.color p then a else b
    | some (r, c) => if L.color p = c then nb (g r) else g r

/-- Edge-local proof of extension of the core map over the exterior forest.
    Both orientations of an attachment are handled by symmetry. -/
theorem extend_hom {P : Type u} {V : Type v} {C : Type w}
    (H : P → P → Prop) (G : V → V → Prop) (core : P → Prop)
    [DecidablePred core] (L : ForestLabels (C := C) H core)
    (g : P → V) (nb : V → V) (a b : V)
    (hs : ∀ p q, H p q → H q p) (gs : ∀ x y, G x y → G y x)
    (hc : ∀ p q, core p → core q → H p q → G (g p) (g q))
    (hn : ∀ x, G x (nb x)) (he : G a b) :
    ∀ p q, H p q → G (extend L g nb a b p) (extend L g nb a b q) := by
  intro p q h
  by_cases hp : core p
  · by_cases hq : core q
    · simp [extend, hp, hq, hc p q hp hq h]
    · have ha := L.attach p q hp hq h
      simp [extend, hp, hq, ha, hn]
  · by_cases hq : core q
    · have ha := L.attach q p hq hp (hs p q h)
      simp [extend, hp, hq, ha, gs _ _ (hn (g q))]
    · obtain ⟨hcomp, hcolor⟩ := L.exterior p q hp hq h
      simp only [extend, hp, hq, ite_false, hcomp]
      cases ha : L.anchor (L.comp q) with
      | none =>
        cases cp : L.color p <;> cases cq : L.color q <;>
          simp_all [gs a b he]
      | some rc =>
        obtain ⟨r, c⟩ := rc
        cases cp : L.color p <;> cases cq : L.color q <;> cases c <;>
          simp_all [gs _ _ (hn (g r))]

/-- Projective lines and actual nonzero zero-divisors are distinct vertex types. -/
def IsZeroDivisor {A : Type z} (zero : A) (mul : A → A → A) (x : A) : Prop :=
  x ≠ zero ∧ ∃ y, y ≠ zero ∧ mul x y = zero

abbrev ZD {A : Type z} (zero : A) (mul : A → A → A) :=
  {x : A // IsZeroDivisor zero mul x}

def ZAdj {A : Type z} (zero : A) (mul : A → A → A) (x y : ZD zero mul) : Prop :=
  x.val ≠ y.val ∧ mul x.val y.val = zero

def PAdj {A : Type z} {P : Type u} (zero : A) (mul : A → A → A)
    (proj : A → P) (p q : P) : Prop :=
  p ≠ q ∧ ∃ x y, x ≠ zero ∧ y ≠ zero ∧ proj x = p ∧ proj y = q ∧ mul x y = zero

/-- No nonzero square-zero element ensures that a zero-product edge cannot
    collapse under projectivization, using scalar compatibility. -/
theorem projection_hom {A : Type z} {P : Type u} {K : Type s}
    (zero : A) (mul : A → A → A) (kzero : K) (scale : K → A → A)
    (proj : A → P)
    (fiber : ∀ x y, x ≠ zero → y ≠ zero → proj x = proj y →
      ∃ a, a ≠ kzero ∧ y = scale a x)
    (compat : ∀ a x, mul x (scale a x) = scale a (mul x x))
    (scale_ne : ∀ a x, a ≠ kzero → x ≠ zero → scale a x ≠ zero)
    (no_sq : ∀ x, x ≠ zero → mul x x ≠ zero) :
    ∀ x y : ZD zero mul, ZAdj zero mul x y → PAdj zero mul proj (proj x.val) (proj y.val) := by
  intro x y h
  have hx := x.property.1
  have hy := y.property.1
  have hp : proj x.val ≠ proj y.val := by
    intro eq
    obtain ⟨a, ha, hyax⟩ := fiber x.val y.val hx hy eq
    have hne := scale_ne a (mul x.val x.val) ha (no_sq x.val hx)
    have hz := h.2
    rw [hyax, compat] at hz
    exact hne hz
  exact ⟨hp, x.val, y.val, hx, hy, rfl, rfl, h.2⟩

/-- End-to-end deterministic bridge, conditional on the four good events in
    their graph-local form and explicit field-scalar compatibility.
    The zero-divisor graph consists ONLY of nonzero annihilating elements. -/
theorem actual_retract {A : Type z} {P : Type u} {V : Type v} {C : Type w} {K : Type s}
    (zero : A) (mul : A → A → A) (kzero : K) (scale : K → A → A)
    (proj : A → P) (G : V → V → Prop) (core : P → Prop) [DecidablePred core]
    (L : ForestLabels (C := C) (PAdj zero mul proj) core)
    (g : P → V) (nb : V → V) (a b : V) (e : V → A)
    (symMul : ∀ x y, mul x y = mul y x)
    (gs : ∀ x y, G x y → G y x)
    (hc : ∀ p q, core p → core q → PAdj zero mul proj p q → G (g p) (g q))
    (hn : ∀ x, G x (nb x)) (he : G a b)
    (enz : ∀ x, e x ≠ zero)
    (edge : ∀ x y, mul (e x) (e y) = zero ↔ G x y)
    (incore : ∀ x, core (proj (e x)))
    (fixcore : ∀ x, g (proj (e x)) = x)
    (fiber : ∀ x y, x ≠ zero → y ≠ zero → proj x = proj y →
      ∃ a, a ≠ kzero ∧ y = scale a x)
    (compat : ∀ a x, mul x (scale a x) = scale a (mul x x))
    (scale_ne : ∀ a x, a ≠ kzero → x ≠ zero → scale a x ≠ zero)
    (no_sq : ∀ x, x ≠ zero → mul x x ≠ zero) :
    Nonempty (Retraction (ZAdj zero mul) G) := by
  have hs : ∀ p q, PAdj zero mul proj p q → PAdj zero mul proj q p := by
    intro p q h
    obtain ⟨hne, x, y, hx, hy, hpx, hqy, hxy⟩ := h
    exact ⟨Ne.symm hne, y, x, hy, hx, hqy, hpx, by rwa [symMul]⟩
  let emb : V → ZD zero mul := fun x =>
    ⟨e x, enz x, e (nb x), enz (nb x), (edge x (nb x)).2 (hn x)⟩
  let r : ZD zero mul → V := fun x => extend L g nb a b (proj x.val)
  refine ⟨⟨emb, r, ?_, ?_, ?_⟩⟩
  · intro x y
    constructor
    · intro h
      exact (edge x y).1 h.2
    · intro h
      have hz := (edge x y).2 h
      refine ⟨?_, hz⟩
      intro eq
      have hz' : mul (e x) (e x) = zero := by
        change e x = e y at eq
        rw [← eq] at hz
        exact hz
      exact no_sq (e x) (enz x) hz'
  · intro x y h
    exact extend_hom _ G core L g nb a b hs gs hc hn he _ _
      (projection_hom zero mul kzero scale proj fiber compat scale_ne no_sq x y h)
  · intro x
    change extend L g nb a b (proj (e x)) = x
    simp [extend, incore x, fixcore x]

#print axioms embedding_injective
#print axioms support_selector_hom
#print axioms extend_hom
#print axioms projection_hom
#print axioms actual_retract
end RetractReview21
