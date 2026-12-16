import Std

namespace BPIdentity

abbrev Data (Y : Type) := Y × Bool × Bool

def aGate {Y : Type} (eq : Y → Bool) : Data Y → Data Y
  | (y,a,b) => (y, a ^^ eq y, b)

def bGate {Y : Type} (q : Y → Bool) : Data Y → Data Y
  | (y,a,b) => (y,a,b ^^ (a && q y))

def lift {Y : Type} (u : Y → Y) : Data Y → Data Y
  | (y,a,b) => (u y,a,b)

def conjugate {Y : Type} (u v : Y → Y) (q : Y → Bool) (x : Data Y) : Data Y :=
  lift v (bGate q (lift u x))

theorem conjugate_eval {Y : Type} (u v : Y → Y) (h : ∀ y, v (u y) = y)
    (q : Y → Bool) (y : Y) (a b : Bool) :
    conjugate u v q (y,a,b) = (y,a,b ^^ (a && q (u y))) := by
  simp [conjugate, lift, bGate, h]

def word {Y : Type} (u v : Y → Y) (eq q : Y → Bool) (x : Data Y) : Data Y :=
  conjugate u v q (aGate eq (conjugate u v q (aGate eq x)))

theorem word_eval {Y : Type} (u v : Y → Y) (h : ∀ y, v (u y) = y)
    (eq q : Y → Bool) (y : Y) (a b : Bool) :
    word u v eq q (y,a,b) = (y,a,b ^^ (eq y && q (u y))) := by
  simp only [word, aGate, conjugate_eval u v h]
  generalize he : eq y = e
  generalize hq : q (u y) = r
  cases e <;> cases r <;> cases a <;> cases b <;> rfl

theorem identity_iff {Y : Type} [DecidableEq Y] (u v : Y → Y)
    (h : ∀ y, v (u y) = y) (q : Y → Bool) (y0 : Y) :
    (∀ x, word u v (fun y => decide (y = y0)) q x = x) ↔ q (u y0) = false := by
  constructor
  · intro H
    have H0 := H (y0,false,false)
    rw [word_eval u v h] at H0
    simpa using congrArg (fun x : Data Y => x.2.2) H0
  · intro H x
    rcases x with ⟨y,a,b⟩
    rw [word_eval u v h]
    by_cases hy : y = y0
    · subst y
      simp [H]
    · simp [hy]

-- If the complete word, read from phase zero, is the identity, so is any
-- cyclic rotation.  The two pieces are f (prefix) and g (suffix).
theorem rotate_identity {Y : Type} (f g : Y → Y)
    (surj : ∀ y, ∃ x, f x = y) (h : ∀ x, g (f x) = x) :
    ∀ y, f (g y) = y := by
  intro y
  obtain ⟨x,hx⟩ := surj y
  rw [← hx, h]

end BPIdentity
#print axioms BPIdentity.identity_iff
#print axioms BPIdentity.rotate_identity
