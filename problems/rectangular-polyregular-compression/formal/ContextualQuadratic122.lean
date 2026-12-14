import Std

namespace ContextualQuadratic122

variable {M : Type} (mul : M → M → M) (one : M)
local infixl:70 " *ₘ " => mul
variable (assoc : ∀ a b c : M, mul (mul a b) c = mul a (mul b c))
variable (leftId : ∀ a : M, mul one a = a) (rightId : ∀ a : M, mul a one = a)

def power (e : M) : Nat → M
  | 0 => one
  | k+1 => mul e (power e k)

include assoc leftId

theorem absorb_left (e g : M) (h : e *ₘ g = g) (k : Nat) :
    power mul one e k *ₘ g = g := by
  induction k with
  | zero => exact leftId g
  | succ k ih => rw [power, assoc, ih, h]

omit leftId
include rightId

theorem absorb_right (e g : M) (h : g *ₘ e = g) (k : Nat) :
    g *ₘ power mul one e k = g := by
  induction k with
  | zero => exact rightId g
  | succ k ih => rw [power, ← assoc, h, ih]

include leftId

theorem independent_gap (e f g : M) (he : e *ₘ g = g) (hf : g *ₘ f = g)
    (a b : Nat) : power mul one e a *ₘ g *ₘ power mul one f b = g := by
  rw [absorb_left mul one assoc leftId e g he a,
      absorb_right mul one assoc rightId f g hf b]

omit leftId rightId

theorem baseline_prefix (l e qi a pi qj : M)
    (he : e *ₘ e = e) (hi : qi *ₘ a *ₘ pi = e) :
    l *ₘ e *ₘ qi *ₘ a *ₘ (pi *ₘ e *ₘ qj) = l *ₘ e *ₘ qj := by
  calc
    _ = l *ₘ e *ₘ (qi *ₘ a *ₘ pi) *ₘ e *ₘ qj := by simp only [assoc]
    _ = _ := by simp only [hi, assoc l e e, he]

theorem baseline_suffix (pi e qj b pj r : M)
    (he : e *ₘ e = e) (hj : qj *ₘ b *ₘ pj = e) :
    (pi *ₘ e *ₘ qj) *ₘ b *ₘ (pj *ₘ e *ₘ r) = pi *ₘ e *ₘ r := by
  calc
    _ = pi *ₘ e *ₘ (qj *ₘ b *ₘ pj) *ₘ e *ₘ r := by simp only [assoc]
    _ = _ := by simp only [hj, assoc pi e e, he]

omit assoc

theorem filter_partition {A : Type} (p : A → Bool) (xs : List A) :
    (xs.filter p).length + (xs.filter fun x => !p x).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x ys ih =>
    cases h : p x <;> simp [h] <;> omega

theorem complement_fixed_shift {A : Type} (p : A → Bool) (xs : List A) :
    (xs.filter fun x => !p x).length = xs.length - (xs.filter p).length := by
  have h := filter_partition p xs
  omega

#print axioms absorb_left
#print axioms absorb_right
#print axioms independent_gap
#print axioms baseline_prefix
#print axioms baseline_suffix
#print axioms filter_partition
#print axioms complement_fixed_shift
end ContextualQuadratic122
