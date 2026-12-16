import Std

namespace QuadraticPathCriterion122

variable {M : Type} (mul : M → M → M) (one : M)
local infixl:70 " *ₘ " => mul
variable (assoc : ∀ a b c : M, mul (mul a b) c = mul a (mul b c))
variable (leftId : ∀ a : M, mul one a = a) (rightId : ∀ a : M, mul a one = a)

def power (e : M) : Nat → M
  | 0 => one
  | k+1 => mul e (power e k)

include assoc leftId

theorem absorb_left (a g : M) (h : a *ₘ g = g) (k : Nat) :
    power mul one a k *ₘ g = g := by
  induction k with
  | zero => exact leftId g
  | succ k ih => rw [power, assoc, ih, h]

omit leftId
include rightId

theorem absorb_right (a g : M) (h : g *ₘ a = g) (k : Nat) :
    g *ₘ power mul one a k = g := by
  induction k with
  | zero => exact rightId g
  | succ k ih => rw [power, ← assoc, h, ih]

include leftId

theorem direct_gap (x a g b y : M) (ha : a *ₘ g = g) (hb : g *ₘ b = g)
    (i j : Nat) :
    x *ₘ power mul one a i *ₘ g *ₘ power mul one b j *ₘ y = x *ₘ g *ₘ y := by
  rw [assoc x (power mul one a i) g,
      absorb_left mul one assoc leftId a g ha i,
      assoc x g (power mul one b j),
      absorb_right mul one assoc rightId b g hb j]

theorem forward_gap (x a g b q e p y : M) (ha : a *ₘ g = g) (hb : g *ₘ b = g)
    (i j : Nat) :
    x *ₘ power mul one a i *ₘ g *ₘ b *ₘ q *ₘ e *ₘ p *ₘ a *ₘ g *ₘ power mul one b j *ₘ y =
    x *ₘ g *ₘ b *ₘ q *ₘ e *ₘ p *ₘ a *ₘ g *ₘ y := by
  rw [assoc x (power mul one a i) g,
      absorb_left mul one assoc leftId a g ha i]
  rw [assoc (x *ₘ g *ₘ b *ₘ q *ₘ e *ₘ p *ₘ a) g (power mul one b j),
      absorb_right mul one assoc rightId b g hb j]

theorem reverse_gap (x a b q e p y : M) (ha : e *ₘ p *ₘ a = e *ₘ p)
    (hb : b *ₘ q *ₘ e = q *ₘ e) (i j : Nat) :
    x *ₘ power mul one b i *ₘ q *ₘ e *ₘ p *ₘ power mul one a j *ₘ y =
    x *ₘ q *ₘ e *ₘ p *ₘ y := by
  have hb' : b *ₘ (q *ₘ e) = q *ₘ e := by rw [← assoc, hb]
  have hleft := absorb_left mul one assoc leftId b (q *ₘ e) hb' i
  have hright := absorb_right mul one assoc rightId a (e *ₘ p) ha j
  calc
    _ = x *ₘ (power mul one b i *ₘ (q *ₘ e)) *ₘ p *ₘ power mul one a j *ₘ y := by simp only [assoc]
    _ = x *ₘ q *ₘ (e *ₘ p *ₘ power mul one a j) *ₘ y := by rw [hleft]; simp only [assoc]
    _ = _ := by rw [hright]; simp only [assoc]

omit assoc leftId rightId

theorem mixed_difference (w a b c : Int) (n m : Int) :
    (w*(n+1)*(m+1)+a*(n+1)+b*(m+1)+c) -
    (w*(n+1)*m+a*(n+1)+b*m+c) -
    (w*n*(m+1)+a*n+b*(m+1)+c) +
    (w*n*m+a*n+b*m+c) = w := by
  simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
  omega

private theorem sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    omega

theorem components_nonneg {A B : Type} (f : A → B → Int) (xs : List A) (ys : List B)
    (h : ∀ x ∈ xs, ∀ y ∈ ys, 0 ≤ f x y) :
    0 ≤ (xs.map fun x => (ys.map fun y => f x y).sum).sum := by
  apply sum_nonneg
  intro z hz
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz
  apply sum_nonneg
  intro w hw
  obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hw
  exact h x hx y hy

#print axioms direct_gap
#print axioms forward_gap
#print axioms reverse_gap
#print axioms mixed_difference
#print axioms components_nonneg
end QuadraticPathCriterion122
