import Std

set_option warningAsError true

namespace NearFreeOrbit58

/-- The order-theoretic core of the scalar-stabilizer lattice theorem. -/
structure LatticeOps (P : Type) where
  le : P → P → Prop
  sup : P → P → P
  inf : P → P → P
  refl : ∀ a, le a a
  trans : ∀ {a b c}, le a b → le b c → le a c
  antisymm : ∀ {a b}, le a b → le b a → a = b
  le_sup_left : ∀ a b, le a (sup a b)
  le_sup_right : ∀ a b, le b (sup a b)
  sup_le : ∀ {a b c}, le a c → le b c → le (sup a b) c
  inf_le_left : ∀ a b, le (inf a b) a
  inf_le_right : ∀ a b, le (inf a b) b
  le_inf : ∀ {a b c}, le a b → le a c → le a (inf b c)

structure Feasible {U T : Type} (R : LatticeOps T) (B : U → T) where
  u : U
  t : T
  ok : R.le (B u) t

def ple {U T : Type} (Q : LatticeOps U) (R : LatticeOps T) {B : U → T}
    (a b : Feasible R B) : Prop := Q.le a.u b.u ∧ R.le a.t b.t

def pjoin {U T : Type} (Q : LatticeOps U) (R : LatticeOps T) {B : U → T}
    (a b : Feasible R B) : Feasible R B where
  u := Q.sup a.u b.u
  t := R.sup (R.sup a.t b.t) (B (Q.sup a.u b.u))
  ok := R.le_sup_right _ _

def pmeet {U T : Type} (Q : LatticeOps U) (R : LatticeOps T) {B : U → T}
    (mono : ∀ {a b}, Q.le a b → R.le (B a) (B b))
    (a b : Feasible R B) : Feasible R B where
  u := Q.inf a.u b.u
  t := R.inf a.t b.t
  ok := R.le_inf
    (R.trans (mono (Q.inf_le_left _ _)) a.ok)
    (R.trans (mono (Q.inf_le_right _ _)) b.ok)

theorem join_spec {U T : Type} (Q : LatticeOps U) (R : LatticeOps T)
    {B : U → T} (mono : ∀ {a b}, Q.le a b → R.le (B a) (B b))
    (a b : Feasible R B) :
    ple Q R a (pjoin Q R a b) ∧ ple Q R b (pjoin Q R a b) ∧
      ∀ c, ple Q R a c → ple Q R b c → ple Q R (pjoin Q R a b) c := by
  refine ⟨⟨Q.le_sup_left _ _, R.trans (R.le_sup_left _ _) (R.le_sup_left _ _)⟩,
    ⟨Q.le_sup_right _ _, R.trans (R.le_sup_right _ _) (R.le_sup_left _ _)⟩, ?_⟩
  intro c ha hb
  have hu := Q.sup_le ha.1 hb.1
  exact ⟨hu, R.sup_le (R.sup_le ha.2 hb.2) (R.trans (mono hu) c.ok)⟩

theorem meet_spec {U T : Type} (Q : LatticeOps U) (R : LatticeOps T)
    {B : U → T} (mono : ∀ {a b}, Q.le a b → R.le (B a) (B b))
    (a b : Feasible R B) :
    ple Q R (pmeet Q R mono a b) a ∧ ple Q R (pmeet Q R mono a b) b ∧
      ∀ c, ple Q R c a → ple Q R c b → ple Q R c (pmeet Q R mono a b) := by
  refine ⟨⟨Q.inf_le_left _ _, R.inf_le_left _ _⟩,
    ⟨Q.inf_le_right _ _, R.inf_le_right _ _⟩, ?_⟩
  intro c ha hb
  exact ⟨Q.le_inf ha.1 hb.1, R.le_inf ha.2 hb.2⟩

/-- Equivariant injection of projective lines into central image subspaces. -/
theorem fixed_lines {L D : Type} (image : L → D)
    (inj : ∀ {a b}, image a = image b → a = b)
    (g : L → L) (h : D → D)
    (equiv : ∀ l, image (g l) = h (image l))
    (fixed : ∀ l, h (image l) = image l) : ∀ l, g l = l := by
  intro l
  exact inj ((equiv l).trans (fixed l))

/-- Distinct wedge-line spaces have dimension n-1 and intersection 1.
    Equality modulo a kernel requires kernel dimension at least n-2. -/
theorem kernel_dimension_obstruction (n k a b i : Nat)
    (ha : a+1=n) (hb : b+1=n) (hi : i=1)
    (quotientBound : a ≤ i+k) (small : k+2<n) : False := by
  omega

#print axioms join_spec
#print axioms meet_spec
#print axioms fixed_lines
#print axioms kernel_dimension_obstruction

end NearFreeOrbit58
