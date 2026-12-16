import Std

namespace RoughCap110

abbrev Profile (X : Type) := X → Nat

def step {X : Type} (P : Profile X → Profile X) (G f : Profile X) : Profile X :=
  fun x => min (G x) (P f x)

def traj {X : Type} (P : Profile X → Profile X) (G : Profile X) : Nat → Profile X
  | 0 => G
  | n+1 => step P G (traj P G n)

def reach {X : Type} (R : X → X → Prop) : Nat → X → X → Prop
  | 0, x, y => x = y
  | n+1, x, y => x = y ∨ ∃ z, R x z ∧ reach R n z y

def localTransfer {X : Type} (P : Profile X → Profile X) (R : X → X → Prop) : Prop :=
  ∀ f g x, (∀ y, R x y → f y = g y) → P f x = P g x

theorem trajLocal {X : Type} (P : Profile X → Profile X) (R : X → X → Prop)
    (hP : localTransfer P R) (F G : Profile X) (n : Nat) (x : X)
    (h : ∀ y, reach R n x y → F y = G y) :
    traj P F n x = traj P G n x := by
  induction n generalizing x with
  | zero => exact h x rfl
  | succ n ih =>
    have hx : F x = G x := h x (Or.inl rfl)
    have hp : P (traj P F n) x = P (traj P G n) x := by
      apply hP
      intro z hxz
      apply ih z
      intro y hzy
      exact h y (Or.inr ⟨z, hxz, hzy⟩)
    simp [traj, step, hx, hp]

def gap (x y : Nat) : Nat := max x y - min x y

theorem clipGap (a b c d : Nat) :
    gap (min a b) (min c d) ≤ gap a c + gap b d := by
  simp only [gap]
  omega

def close {X : Type} (f g : Profile X) (k : Nat) : Prop :=
  ∀ x, gap (f x) (g x) ≤ k

def nonexp {X : Type} (P : Profile X → Profile X) : Prop :=
  ∀ f g k, close f g k → close (P f) (P g) k

theorem trajClose {X : Type} (P : Profile X → Profile X) (hP : nonexp P)
    (F G : Profile X) (k : Nat) (h : close F G k) (n : Nat) :
    close (traj P F n) (traj P G n) ((n+1)*k) := by
  induction n with
  | zero => simpa [traj] using h
  | succ n ih =>
    intro x
    have h1 := h x
    have h2 := hP _ _ _ ih x
    have h3 := clipGap (F x) (P (traj P F n) x) (G x) (P (traj P G n) x)
    change gap (min (F x) (P (traj P F n) x)) (min (G x) (P (traj P G n) x)) ≤ (n+1+1)*k
    rw [Nat.add_mul, Nat.one_mul]
    omega

#print axioms trajLocal
#print axioms clipGap
#print axioms trajClose
end RoughCap110
