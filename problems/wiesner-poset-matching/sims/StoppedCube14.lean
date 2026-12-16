import Std

namespace StoppedCube14

variable {P : Type}

def minUB (le : P → P → Prop) (a x z : P) : Prop :=
  le a z ∧ le x z ∧ ∀ w, le w z → le a w → le x w → w = z

theorem comparableTransfer (le : P → P → Prop)
    (trans : ∀ {a b c}, le a b → le b c → le a c)
    {a b x z : P} (hab : le a b) (hbz : le b z)
    (h : minUB le a x z) : minUB le b x z := by
  refine ⟨hbz,h.2.1,?_⟩
  intro w hw hbw hxw
  exact h.2.2 w hw (trans hab hbw) hxw

-- At a strict crossing of the half threshold, the preceding vertex is
-- within one bounded cover increment of half. The final low endpoint
-- therefore gains at least a quarter of the target when D >= 4s.
theorem truncatedGain (D s lo hi : Nat) (hsmall : 4*s ≤ D)
    (_hlo : 2*lo ≤ D) (hhi : D < 2*hi) (hstep : hi ≤ lo+s) :
    D ≤ 4*lo := by omega

-- A set of bits is represented extensionally as a predicate.
abbrev Cube (A : Type) := A → Prop

def sub {A : Type} (x y : Cube A) : Prop := ∀ e, x e → y e

def join {A : Type} (x y : Cube A) : Cube A := fun e => x e ∨ y e

variable {I A E : Type}

abbrev Elem (I A E : Type) := Sum (I → Cube A) E

def ple (F : E → I → Cube A → Prop) : Elem I A E → Elem I A E → Prop
  | .inl a, .inl b => ∀ i, sub (a i) (b i)
  | .inr x, .inl b => ∀ i, F x i (b i)
  | .inl _, .inr _ => False
  | .inr x, .inr y => x = y

-- In a Boolean-product local block, a principal endpoint forces the
-- literal union, even if its other blocks are arbitrary rich upsets.
theorem principalJoin [DecidableEq I] (F : E → I → Cube A → Prop)
    (a z : I → Cube A) (x : E) (j : I) (D : Cube A)
    (hp : ∀ v, F x j v ↔ sub D v)
    (h : minUB (ple F) (.inl a) (.inr x) (.inl z)) :
    z j = join (a j) D := by
  let w : I → Cube A := fun i => if i = j then join (a j) D else z i
  have hw : ple F (.inl w) (.inl z) := by
    intro i e he
    by_cases hij : i = j
    · subst i
      have hh : a j e ∨ D e := by simpa [w,join] using he
      rcases hh with ha | hd
      · exact h.1 j e ha
      · exact (hp (z j)).mp (h.2.1 j) e hd
    · exact (by simpa [w,hij] using he)
  have haw : ple F (.inl a) (.inl w) := by
    intro i e he
    by_cases hij : i = j
    · subst i
      simpa [w,join] using Or.inl (b := D e) he
    · simpa [w,hij] using h.1 i e he
  have hxw : ple F (.inr x) (.inl w) := by
    intro i
    by_cases hij : i = j
    · subst i
      apply (hp (w j)).mpr
      intro e he
      simpa [w,join] using Or.inr (a := a j e) he
    · simpa [w,hij] using h.2.1 i
  have heq : w = z := Sum.inl.inj (h.2.2 (.inl w) hw haw hxw)
  simpa [w] using (congrFun heq j).symm

-- For two ordinary rows, a coordinate e belonging to the second row
-- but to neither the first row nor the endpoint's principal label is
-- a universal one-sided matching obstruction.
theorem ordinaryPairWitness [DecidableEq I] (F : E → I → Cube A → Prop)
    (a b : I → Cube A) (x : E) (y : Elem I A E) (j : I) (D : Cube A) (e : A)
    (hp : ∀ v, F x j v ↔ sub D v) (hb : b j e) (ha : ¬ a j e) (hd : ¬ D e) :
    ¬ ∃ z, minUB (ple F) (.inl a) (.inr x) z ∧ minUB (ple F) (.inl b) y z := by
  rintro ⟨z,hax,hby⟩
  cases z with
  | inr z => exact False.elim hax.1
  | inl z =>
    have heq := principalJoin F a z x j D hp hax
    have hbe : z j e := hby.1 j e hb
    rw [heq] at hbe
    exact hbe.elim ha hd

-- Directed differences of complementary choices at a code coordinate
-- are symmetric; the chosen label belongs to exactly one word.
def pick (b : Bool) : Bool → Prop := fun x => x = b

theorem pairedDifference (a b : Bool) (hne : a ≠ b) :
    pick a a ∧ ¬ pick b a ∧ pick b b ∧ ¬ pick a b := by
  exact ⟨rfl,hne,rfl,Ne.symm hne⟩

#print axioms comparableTransfer
#print axioms truncatedGain
#print axioms principalJoin
#print axioms ordinaryPairWitness
#print axioms pairedDifference

end StoppedCube14
