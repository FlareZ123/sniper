import Std

namespace CompressedScales46

def psum (a : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => psum a n + a n

@[simp] theorem partial_zero (a : Nat → Rat) : psum a 0 = 0 := rfl
@[simp] theorem partial_succ (a : Nat → Rat) (n : Nat) :
    psum a (n+1) = psum a n + a n := rfl

-- A finite geometric charge, stated without division, valid even at n=0.
theorem geometricBudget (a : Nat → Rat) (r : Rat)
    (hdec : ∀ j, a (j+1) ≤ r * a j) (n : Nat) :
    (1-r) * psum a n + a n ≤ a 0 := by
  induction n with
  | zero => simp <;> grind
  | succ n ih =>
    have h := hdec n
    rw [partial_succ]
    grind

theorem halfBudget (a : Nat → Rat) (A : Rat)
    (ha : ∀ j, 0 ≤ a j) (h0 : a 0 ≤ A)
    (hdec : ∀ j, a (j+1) ≤ a j/2) (n : Nat) : psum a n ≤ 2*A := by
  have h := geometricBudget a (1/2) (fun j => by have hj := hdec j; grind) n
  have hn := ha n
  grind

-- A nonnegative charge may start at any finite dyadic activation level.
theorem delayedBudget (a : Nat → Rat) (A : Rat) (b : Nat)
    (ha : ∀ j, 0 ≤ a j) (h0 : a b ≤ A)
    (hbefore : ∀ j, j < b → a j = 0)
    (hdec : ∀ j, b ≤ j → a (j+1) ≤ a j/2) (n : Nat) :
    psum a n ≤ 2*A := by
  have hA : 0 ≤ A := by have hb := ha b; grind
  have H : ∀ k, k ≤ b → psum a k = 0 := by
    intro k hk
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [partial_succ, ih (by omega), hbefore k (by omega)]
      grind
  by_cases hn : n ≤ b
  · rw [H n hn]; grind
  · have hn' : n = b + (n-b) := by omega
    have Hshift : ∀ k, psum a (b+k) = psum (fun j => a (b+j)) k := by
      intro k
      induction k with
      | zero => simpa using H b (Nat.le_refl b)
      | succ k ih =>
        simp only [Nat.add_succ, partial_succ, ih]
    rw [hn', Hshift]
    exact halfBudget _ A (fun j => ha (b+j)) (by simpa using h0)
      (fun j => by have h := hdec (b+j) (by omega); simpa [Nat.add_assoc] using h) _

abbrev sumOn (xs : List ι) (f : ι → Rat) : Rat := (xs.map f).sum
@[simp] theorem sumOn_nil (f : ι → Rat) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons (x : ι) (xs : List ι) (f : ι → Rat) :
    sumOn (x::xs) f = f x + sumOn xs f := rfl

theorem sumOn_le (xs : List ι) (f g : ι → Rat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn_cons]
    grind

theorem sumOn_add (xs : List ι) (f g : ι → Rat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    simp only [sumOn_cons, ih]
    grind

theorem partial_le (a b : Nat → Rat) (h : ∀ j, a j ≤ b j) (n : Nat) :
    psum a n ≤ psum b n := by
  induction n with
  | zero => simp <;> grind
  | succ n ih =>
    simp only [partial_succ]
    have hn := h n
    grind

theorem partial_swap (xs : List ι) (w : ι → Nat → Rat) (n : Nat) :
    psum (fun j => sumOn xs (fun x => w x j)) n =
      sumOn xs (fun x => psum (w x) n) := by
  induction n with
  | zero =>
    simp only [partial_zero]
    induction xs with
    | nil => rfl
    | cons x xs ih => rw [sumOn_cons, ih]; grind
  | succ n ih =>
    simp only [partial_succ, ih, sumOn_add]

-- If every active-level count is charged to edge weights and every edge
-- has budget B, the total count is bounded by the sum of those budgets.
-- List length is used, so no uniqueness assumption is needed.
theorem totalCharge (xs : List ι) (w : ι → Nat → Rat) (c : Nat → Rat)
    (B : Rat) (n : Nat)
    (hc : ∀ j, c j ≤ sumOn xs (fun x => w x j))
    (hb : ∀ x ∈ xs, psum (w x) n ≤ B) :
    psum c n ≤ sumOn xs (fun _ => B) := by
  have h1 := partial_le c (fun j => sumOn xs (fun x => w x j)) hc n
  rw [partial_swap] at h1
  have h2 := sumOn_le xs (fun x => psum (w x) n) (fun _ => B) hb
  exact Rat.le_trans h1 h2

-- Two endpoint decays may be summed separately, with either endpoint absent.
theorem twoEndpointBudget (a b c : Nat → Rat) (r : Rat)
    (hr : 0 ≤ 1-r) (ha : ∀ j, 0 ≤ a j) (hb : ∀ j, 0 ≤ b j)
    (hda : ∀ j, a (j+1) ≤ r*a j) (hdb : ∀ j, b (j+1) ≤ r*b j)
    (hc : ∀ j, c j ≤ a j+b j) (n : Nat) :
    (1-r)*psum c n ≤ a 0 + b 0 := by
  have H1 := geometricBudget a r hda n
  have H2 := geometricBudget b r hdb n
  have ha' := ha n
  have hb' := hb n
  have H3 := partial_le c (fun j => a j+b j) hc n
  have heq : ∀ k, psum (fun j => a j+b j) k = psum a k + psum b k := by
    intro k
    induction k with
    | zero => simp <;> grind
    | succ k ih => simp only [partial_succ, ih]; grind
  rw [heq] at H3
  have H4 := Rat.mul_le_mul_of_nonneg_left H3 hr
  grind

#print axioms geometricBudget
#print axioms halfBudget
#print axioms delayedBudget
#print axioms totalCharge
#print axioms twoEndpointBudget
end CompressedScales46
