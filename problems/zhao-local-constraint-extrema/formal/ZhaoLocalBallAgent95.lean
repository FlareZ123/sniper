import Std

namespace ZhaoLocalBall95

universe u v
variable {P : Type u} {G : Type v}

/-- A walk of exactly `k` edges from the fixed root. Repetitions are permitted. -/
inductive Walk {V : Type _} (A : V → V → Prop) (r : V) : V → Nat → Prop where
  | nil : Walk A r r 0
  | step {x y k} : Walk A r x k → A x y → Walk A r y (k + 1)

def Ball {V : Type _} (A : V → V → Prop) (r : V) (R : Nat) (x : V) : Prop :=
  ∃ k, k ≤ R ∧ Walk A r x k

def Interior {V : Type _} (A : V → V → Prop) (r : V) (R : Nat) (x : V) : Prop :=
  ∃ k, k < R ∧ Walk A r x k

/-- Maximum degree at most three, expressed without any finiteness assumption. -/
def AtMostThree {V : Type _} (A : V → V → Prop) : Prop :=
  ∀ x a b c d, A x a → A x b → A x c → A x d →
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d

def HasThree {V : Type _} (A : V → V → Prop) (x : V) : Prop :=
  ∃ a b c, A x a ∧ A x b ∧ A x c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

/-- A walk maps along an adjacency-preserving map. -/
theorem mapWalk (A : P → P → Prop) (B : G → G → Prop) (e : P → G)
    (he : ∀ a b, A a b → B (e a) (e b)) {r x : P} {k : Nat}
    (h : Walk A r x k) : Walk B (e r) (e x) k := by
  induction h with
  | nil => exact .nil
  | step _ hxy ih => exact .step ih (he _ _ hxy)

/-- Saturation of interior vertices follows from exactly three distinct images
    of their neighbors in a graph with maximum degree at most three. -/
theorem interiorSaturated (A : P → P → Prop) (B : G → G → Prop)
    (e : P → G) (r : P) (R : Nat)
    (hinj : ∀ a b, e a = e b → a = b)
    (he : ∀ a b, A a b ↔ B (e a) (e b))
    (hdeg : AtMostThree B)
    (hs : ∀ x, Interior A r R x → HasThree A x) :
    ∀ x, Interior A r R x → ∀ y, B (e x) y → ∃ z, e z = y := by
  intro x hx y hxy
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := hs x hx
  rcases hdeg (e x) (e a) (e b) (e c) y
      ((he x a).mp ha) ((he x b).mp hb) ((he x c).mp hc) hxy with
    h | h | h | h | h | h
  · exact False.elim (hab (hinj a b h))
  · exact False.elim (hac (hinj a c h))
  · exact ⟨a,h⟩
  · exact False.elim (hbc (hinj b c h))
  · exact ⟨b,h⟩
  · exact ⟨c,h⟩

/-- Every walk of length at most R in the target lifts, using only saturation
    at vertices strictly before the last step. -/
theorem liftWalk (A : P → P → Prop) (B : G → G → Prop) (e : P → G)
    (r : P) (R : Nat)
    (he : ∀ a b, A a b ↔ B (e a) (e b))
    (hc : ∀ x, Interior A r R x → ∀ y, B (e x) y → ∃ z, e z = y)
    {y : G} {k : Nat} (h : Walk B (e r) y k) (hk : k ≤ R) :
    ∃ x, e x = y ∧ Walk A r x k := by
  induction h with
  | nil => exact ⟨r,rfl,.nil⟩
  | @step v w k h hw ih =>
    obtain ⟨x,hx,hwalk⟩ := ih (by omega)
    have hv : B (e x) w := by simpa [hx] using hw
    obtain ⟨z,hz⟩ := hc x ⟨k,by omega,hwalk⟩ w hv
    refine ⟨z,hz,.step hwalk ?_⟩
    apply (he x z).mpr
    rw [hx,hz]
    exact hw

/-- Exact image of a rooted radius-R pattern embedded as an induced subgraph
    of a subcubic graph, provided its interior vertices have degree three.
    This formalizes forgetting the distinguished root in the forbidden family.
    There is no assumption that the radius is exactly R. -/
theorem exactBall (A : P → P → Prop) (B : G → G → Prop)
    (e : P → G) (r : P) (R : Nat)
    (hinj : ∀ a b, e a = e b → a = b)
    (he : ∀ a b, A a b ↔ B (e a) (e b))
    (hdeg : AtMostThree B)
    (hs : ∀ x, Interior A r R x → HasThree A x)
    (hrad : ∀ x, Ball A r R x) (y : G) :
    Ball B (e r) R y ↔ ∃ x, e x = y := by
  constructor
  · rintro ⟨k,hk,hwalk⟩
    obtain ⟨x,hx,_⟩ := liftWalk A B e r R he
      (interiorSaturated A B e r R hinj he hdeg hs) hwalk hk
    exact ⟨x,hx⟩
  · rintro ⟨x,rfl⟩
    obtain ⟨k,hk,hwalk⟩ := hrad x
    exact ⟨k,hk,mapWalk A B e (fun a b => (he a b).mp) hwalk⟩

/-- Four strict integer inequalities certify the uniform separation used in
    the two undecidability reductions, after raising to positive powers. -/
theorem k4_below_150 : 5 * 2^4 < (3 : Nat)^4 := by decide

theorem module_above_151 : 99^2 * 703 * 100^38 > (151 : Nat)^38 := by decide

theorem module_below_156 : 166^2 * 703 * 100^38 < (156 : Nat)^38 := by decide

theorem k33_above_157 : 15 * 100^6 > (157 : Nat)^6 := by decide

#print axioms mapWalk
#print axioms interiorSaturated
#print axioms liftWalk
#print axioms exactBall
#print axioms k4_below_150
#print axioms module_above_151
#print axioms module_below_156
#print axioms k33_above_157
end ZhaoLocalBall95
