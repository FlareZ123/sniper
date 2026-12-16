import Std

/-! A group acting componentwise and regularly on a product has closed-factor
stabilizer analogues which act regularly on their respective factors. This
file checks the set-theoretic group-action and exact-factorization steps.
Lie topology, smoothness, de Rham uniqueness and cohomology are not modeled. -/
namespace ProductAction141

universe u v w
structure GroupData (G : Type u) where
  one : G
  mul : G → G → G
  inv : G → G
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

structure Action (D : GroupData G) (X : Type v) where
  act : G → X → X
  act_one : ∀ x, act D.one x = x
  act_mul : ∀ a b x, act (D.mul a b) x = act a (act b x)

variable {G : Type u} {X : Type v} {Y : Type w}
variable (D : GroupData G) (A : Action D X) (B : Action D Y)
variable (x₀ : X) (y₀ : Y)

def orbit (g : G) : X × Y := (A.act g x₀, B.act g y₀)
def FixY (g : G) : Prop := B.act g y₀ = y₀
def FixX (g : G) : Prop := A.act g x₀ = x₀

-- The two stabilizers really are subgroups.
theorem fixY_one : FixY D B y₀ D.one := B.act_one y₀

theorem fixY_mul {a b : G} (ha : FixY D B y₀ a) (hb : FixY D B y₀ b) :
    FixY D B y₀ (D.mul a b) := by
  unfold FixY at *
  rw [B.act_mul, hb, ha]

theorem fixY_inv {a : G} (ha : FixY D B y₀ a) : FixY D B y₀ (D.inv a) := by
  unfold FixY at *
  calc
    B.act (D.inv a) y₀ = B.act (D.inv a) (B.act a y₀) := by rw [ha]
    _ = B.act (D.mul (D.inv a) a) y₀ := (B.act_mul _ _ _).symm
    _ = y₀ := by rw [D.inv_mul, B.act_one]

theorem fixX_one : FixX D A x₀ D.one := A.act_one x₀

theorem fixX_mul {a b : G} (ha : FixX D A x₀ a) (hb : FixX D A x₀ b) :
    FixX D A x₀ (D.mul a b) := by
  unfold FixX at *
  rw [A.act_mul, hb, ha]

theorem fixX_inv {a : G} (ha : FixX D A x₀ a) : FixX D A x₀ (D.inv a) := by
  unfold FixX at *
  calc
    A.act (D.inv a) x₀ = A.act (D.inv a) (A.act a x₀) := by rw [ha]
    _ = A.act (D.mul (D.inv a) a) x₀ := (A.act_mul _ _ _).symm
    _ = x₀ := by rw [D.inv_mul, A.act_one]

variable (inj : Function.Injective (orbit D A B x₀ y₀))
variable (surj : ∀ p : X × Y, ∃ g, orbit D A B x₀ y₀ g = p)

-- Restricted orbit maps are bijective, not merely surjective.
include inj in
theorem factorX_inj {a b : G} (ha : FixY D B y₀ a) (hb : FixY D B y₀ b)
    (h : A.act a x₀ = A.act b x₀) : a = b := by
  apply inj
  unfold orbit FixY at *
  exact Prod.ext h (ha.trans hb.symm)

include surj in
theorem factorX_surj (x : X) : ∃ a : G, FixY D B y₀ a ∧ A.act a x₀ = x := by
  obtain ⟨a, ha⟩ := surj (x, y₀)
  exact ⟨a, congrArg Prod.snd ha, congrArg Prod.fst ha⟩

include inj in
theorem factorY_inj {a b : G} (ha : FixX D A x₀ a) (hb : FixX D A x₀ b)
    (h : B.act a y₀ = B.act b y₀) : a = b := by
  apply inj
  unfold orbit FixX at *
  exact Prod.ext (ha.trans hb.symm) h

include surj in
theorem factorY_surj (y : Y) : ∃ b : G, FixX D A x₀ b ∧ B.act b y₀ = y := by
  obtain ⟨b, hb⟩ := surj (x₀, y)
  exact ⟨b, congrArg Prod.fst hb, congrArg Prod.snd hb⟩

include inj in
theorem intersection_trivial {g : G} (hx : FixX D A x₀ g) (hy : FixY D B y₀ g) :
    g = D.one := by
  apply inj
  exact Prod.ext (hx.trans (A.act_one x₀).symm) (hy.trans (B.act_one y₀).symm)

-- Every element is an ordered product of the two stabilizers.
include surj in
theorem factorization_exists (g : G) :
    ∃ a b : G, FixY D B y₀ a ∧ FixX D A x₀ b ∧ D.mul a b = g := by
  obtain ⟨a, ha, heq⟩ := factorX_surj D A B x₀ y₀ surj (A.act g x₀)
  refine ⟨a, D.mul (D.inv a) g, ha, ?_, ?_⟩
  · unfold FixX
    rw [A.act_mul, ← heq, ← A.act_mul, D.inv_mul, A.act_one]
  · rw [← D.assoc, D.mul_inv, D.one_mul]

-- Uniqueness of the actual group product factorization.
include inj in
theorem factorization_unique {a b c d : G}
    (ha : FixY D B y₀ a) (hb : FixX D A x₀ b)
    (hc : FixY D B y₀ c) (hd : FixX D A x₀ d)
    (h : D.mul a b = D.mul c d) : a = c ∧ b = d := by
  have hx : A.act a x₀ = A.act c x₀ := by
    have hh := congrArg (fun z => A.act z x₀) h
    unfold FixX at hb hd
    simpa only [A.act_mul, hb, hd] using hh
  have hac := factorX_inj D A B x₀ y₀ inj ha hc hx
  subst c
  have hh := congrArg (D.mul (D.inv a)) h
  simp only [← D.assoc, D.inv_mul, D.one_mul] at hh
  exact ⟨rfl, hh⟩

-- A free-transitive componentwise action forces each factor to support a
-- group operation (transport of the stabilizer group via its orbit map).
-- This final theorem gives the literal injectivity/surjectivity of the
-- restricted orbit map, and is the form used in the smooth argument.
include inj surj in
theorem factorX_regular :
    Function.Injective (fun a : {g // FixY D B y₀ g} => A.act a.val x₀) ∧
    (∀ x : X, ∃ a : {g // FixY D B y₀ g}, A.act a.val x₀ = x) := by
  constructor
  · intro a b h
    apply Subtype.ext
    exact factorX_inj D A B x₀ y₀ inj a.property b.property h
  · intro x
    obtain ⟨a, ha, h⟩ := factorX_surj D A B x₀ y₀ surj x
    exact ⟨⟨a, ha⟩, h⟩

include inj surj in
theorem factorY_regular :
    Function.Injective (fun b : {g // FixX D A x₀ g} => B.act b.val y₀) ∧
    (∀ y : Y, ∃ b : {g // FixX D A x₀ g}, B.act b.val y₀ = y) := by
  constructor
  · intro a b h
    apply Subtype.ext
    exact factorY_inj D A B x₀ y₀ inj a.property b.property h
  · intro y
    obtain ⟨b, hb, h⟩ := factorY_surj D A B x₀ y₀ surj y
    exact ⟨⟨b, hb⟩, h⟩

#print axioms fixY_one
#print axioms fixY_mul
#print axioms fixY_inv
#print axioms fixX_one
#print axioms fixX_mul
#print axioms fixX_inv
#print axioms intersection_trivial
#print axioms factorX_regular
#print axioms factorY_regular
#print axioms factorization_exists
#print axioms factorization_unique
end ProductAction141
