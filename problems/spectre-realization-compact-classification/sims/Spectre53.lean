import Std

namespace Spectre53

-- The literal additive group (Z/2)^2 is represented by two Boolean bits.
abbrev G := Bool × Bool

def add (x y : G) : G := (xor x.1 y.1, xor x.2 y.2)
def zero : G := (false, false)
def e1 : G := (true, false)
def e2 : G := (false, true)
def e12 : G := (true, true)

def target (x : G) : Prop := x = zero ∨ x = e1 ∨ x = e2
-- In this group minus equals plus. The formula below retains both signs.
def spectre (B : G → Prop) (a : G) : Prop :=
  ∀ x, B x → B (add x a) ∨ B (add x a)

theorem add_assoc (a b c : G) : add (add a b) c = add a (add b c) := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases c1 <;> cases c2 <;> rfl

theorem add_comm (a b : G) : add a b = add b a := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> rfl

theorem add_zero (a : G) : add a zero = a := by
  rcases a with ⟨a1,a2⟩; cases a1 <;> cases a2 <;> rfl

theorem add_self (a : G) : add a a = zero := by
  rcases a with ⟨a1,a2⟩; cases a1 <;> cases a2 <;> rfl

theorem stabilizer (B : G → Prop) (a : G) :
    spectre B a ↔ ∀ x, B x ↔ B (add x a) := by
  constructor
  · intro h x
    constructor
    · intro hx; exact (h x hx).elim id id
    · intro hx
      have hh := (h (add x a) hx).elim id id
      rw [add_assoc, add_self, add_zero] at hh
      exact hh
  · intro h x hx
    exact Or.inl ((h x).mp hx)

theorem spectre_closed_add (B : G → Prop) (a b : G)
    (ha : spectre B a) (hb : spectre B b) : spectre B (add a b) := by
  intro x hx
  have hxa : B (add x a) := (ha x hx).elim id id
  have hxab : B (add (add x a) b) := (hb _ hxa).elim id id
  rw [add_assoc] at hxab
  exact Or.inl hxab

theorem finite_original_counterexample :
    ¬ ∃ B : G → Prop, ∀ a, spectre B a ↔ target a := by
  rintro ⟨B,h⟩
  have h1 : spectre B e1 := (h e1).mpr (Or.inr (Or.inl rfl))
  have h2 : spectre B e2 := (h e2).mpr (Or.inr (Or.inr rfl))
  have h12 : spectre B e12 := spectre_closed_add B e1 e2 h1 h2
  have hbad : target e12 := (h e12).mp h12
  rcases hbad with he | he | he <;> contradiction

-- Abstract exact two-neighbor spectre.  No finite discretization is imposed
-- on the witness transfer: these lemmas quantify over an arbitrary type.
def S {X : Type} (plus minus : X → X → X) (B : X → Prop) (a : X) : Prop :=
  ∀ x, B x → B (plus x a) ∨ B (minus x a)

theorem projection {X Y : Type} (plus minus : X → X → X)
    (plusY minusY : Y → Y → Y) (F : X → Y) (B : X → Prop)
    (hp : ∀ x a, F (plus x a) = plusY (F x) (F a))
    (hm : ∀ x a, F (minus x a) = minusY (F x) (F a))
    (a : X) (ha : S plus minus B a) :
    S plusY minusY (fun y => ∃ x, B x ∧ F x = y) (F a) := by
  intro y hy
  obtain ⟨x,hx,rfl⟩ := hy
  rcases ha x hx with h | h
  · exact Or.inl ⟨plus x a,h,hp x a⟩
  · exact Or.inr ⟨minus x a,h,hm x a⟩

-- A perforated base: every hole is interior far enough that its opposite
-- neighbor is in the base, and the two neighbors cannot both be holes
-- unless the midpoint was removed. These are precisely the two geometric
-- checks of the paired-hole argument.
theorem perforation_preserves {X : Type} (plus minus : X → X → X)
    (K H : X → Prop) (a : X) (base : S plus minus K a)
    (marginP : ∀ x, H (plus x a) → K (minus x a))
    (marginM : ∀ x, H (minus x a) → K (plus x a))
    (midpoint : ∀ x, H (plus x a) → H (minus x a) → H x) :
    S plus minus (fun x => K x ∧ ¬ H x) a := by
  classical
  intro x hx
  rcases base x hx.1 with h | h
  · by_cases hh : H (plus x a)
    · right
      exact ⟨marginP x hh, fun hm => hx.2 (midpoint x hh hm)⟩
    · left; exact ⟨h,hh⟩
  · by_cases hh : H (minus x a)
    · left
      exact ⟨marginM x hh, fun hp => hx.2 (midpoint x hp hh)⟩
    · right; exact ⟨h,hh⟩

-- A supporting face witness excludes a direction even after arbitrary
-- perforation, as long as that boundary witness has been retained.
theorem retained_witness {X : Type} (plus minus : X → X → X)
    (K B : X → Prop) (a x : X) (sub : ∀ y, B y → K y)
    (hx : B x) (hp : ¬ K (plus x a)) (hm : ¬ K (minus x a)) :
    ¬ S plus minus B a := by
  intro h
  rcases h x hx with h | h
  · exact hp (sub _ h)
  · exact hm (sub _ h)

-- An exposed midpoint outside both moves, with only the latter
-- f-coordinate equality treated as a geometric premise.
theorem excluded_at_face {X F : Type} (plus minus : X → X → X)
    (K B : X → Prop) (f : X → F) (a x : X) (sub : ∀ y, B y → K y)
    (hx : B x)
    (p : f (plus x a) = f x) (m : f (minus x a) = f x)
    (noP : ¬ (K (plus x a) ∧ f (plus x a) = f x))
    (noM : ¬ (K (minus x a) ∧ f (minus x a) = f x)) :
    ¬ S plus minus B a := by
  exact retained_witness plus minus K B a x sub hx
    (fun h => noP ⟨h,p⟩) (fun h => noM ⟨h,m⟩)

-- Scaled integer gap check, for arbitrary ordered endpoints and displacement.
def gap (u v x : Int) : Prop := (-v-2 ≤ x ∧ x ≤ -v) ∨ (-u ≤ x ∧ x ≤ u) ∨ (v ≤ x ∧ x ≤ v+2)

theorem integer_gap_witness (u v s : Int) (hu : 0 ≤ u) (hv : u < s ∧ s < v) :
    gap u v 0 ∧ ¬ gap u v s ∧ ¬ gap u v (-s) := by
  unfold gap
  omega

#print axioms add_assoc
#print axioms add_comm
#print axioms add_zero
#print axioms add_self
#print axioms stabilizer
#print axioms spectre_closed_add
#print axioms finite_original_counterexample
#print axioms projection
#print axioms perforation_preserves
#print axioms retained_witness
#print axioms excluded_at_face
#print axioms integer_gap_witness
end Spectre53
