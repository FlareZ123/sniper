import Lean
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace RestrictedDifference62

/-- The previous digit in the cyclic alphabet {0,...,p-1}. -/
def prev (p x : Nat) : Nat := if x = 0 then p-1 else x-1

def next (p x : Nat) : Nat := if x+1=p then 0 else x+1

def alpha (x : Nat) : Int := x

def beta (p x : Nat) : Int := -((x : Int) + (prev p x : Int))

def gamma (p x : Nat) : Int := prev p x

theorem prev_lt (p x : Nat) (hx : x < p) : prev p x < p := by
  unfold prev
  split <;> omega

theorem next_lt (p x : Nat) (hx : x < p) : next p x < p := by
  unfold next
  split <;> omega

theorem prev_next (p x : Nat) (hx : x < p) : prev p (next p x) = x := by
  unfold next prev
  split <;> split <;> omega

theorem next_prev (p x : Nat) (hx : x < p) : next p (prev p x) = x := by
  unfold next prev
  split <;> split <;> omega

theorem alpha_injective (x y : Nat) (h : alpha x = alpha y) : x = y := by
  unfold alpha at h
  omega

theorem beta_injective (p x y : Nat) (hp : p % 2 = 1) (hx : x < p) (hy : y < p)
    (h : beta p x = beta p y) : x = y := by
  unfold beta prev at h
  split at h <;> split at h <;> omega

theorem gamma_injective (p x y : Nat) (hx : x < p) (hy : y < p)
    (h : gamma p x = gamma p y) : x = y := by
  unfold gamma at h
  have he : prev p x = prev p y := by omega
  have a := next_prev p x hx
  have b := next_prev p y hy
  rw [he] at a
  omega

theorem tight_zero (p x : Nat) : alpha x + beta p x + gamma p x = 0 := by
  unfold alpha beta gamma
  omega

theorem tight_one (p x : Nat) (hx : x < p) :
    alpha x + beta p (next p x) + gamma p (next p (next p x)) = 0 := by
  unfold alpha beta gamma
  rw [prev_next p x hx, prev_next p (next p x) (next_lt p x hx)]
  omega

/-- Digit maps take values within a common radix. -/
def bcode (p x : Nat) : Nat := x + prev p x

theorem bcode_lt (p x : Nat) (hx : x < p) : bcode p x < 2*p := by
  have := prev_lt p x hx
  unfold bcode
  omega

theorem bcode_injective (p x y : Nat) (hp : p % 2 = 1) (hx : x < p) (hy : y < p)
    (h : bcode p x = bcode p y) : x = y := by
  apply beta_injective p x y hp hx hy
  unfold beta
  unfold bcode at h
  omega

/-- Positional packing. -/
def pack (B : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => d + B * pack B ds

theorem pack_injective (B : Nat) (hB : 0 < B) (xs ys : List Nat)
    (hlen : xs.length = ys.length) (hx : ∀ x ∈ xs, x < B)
    (hy : ∀ y ∈ ys, y < B) (he : pack B xs = pack B ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hx0 : x < B := hx x (by simp)
      have hy0 : y < B := hy y (by simp)
      have hxt : ∀ a ∈ xs, a < B := by
        intro a ha
        exact hx a (by simp [ha])
      have hyt : ∀ a ∈ ys, a < B := by
        intro a ha
        exact hy a (by simp [ha])
      have hlen' : xs.length = ys.length := by simpa using hlen
      simp only [pack] at he
      have hm := congrArg (fun z : Nat => z % B) he
      simp only [Nat.add_mod, Nat.mul_mod_right, Nat.add_zero, Nat.mod_mod] at hm
      rw [Nat.mod_eq_of_lt hx0, Nat.mod_eq_of_lt hy0] at hm
      subst y
      have hm2 : B * pack B xs = B * pack B ys := Nat.add_left_cancel he
      have htail : pack B xs = pack B ys := Nat.eq_of_mul_eq_mul_left hB hm2
      rw [ih ys hlen' hxt hyt htail]

/-- Sum of three signed positional weights, componentwise cancellation. -/
def packInt (B : Int) : List Int → Int
  | [] => 0
  | x :: xs => x + B * packInt B xs

def Cancel3 : List Int → List Int → List Int → Prop
  | [], [], [] => True
  | x :: xs, y :: ys, z :: zs => x+y+z=0 ∧ Cancel3 xs ys zs
  | _, _, _ => False

theorem packInt_sum_zero (B : Int) (xs ys zs : List Int)
    (h : Cancel3 xs ys zs) :
    packInt B xs + packInt B ys + packInt B zs = 0 := by
  induction xs generalizing ys zs with
  | nil => cases ys <;> cases zs <;> simp_all [packInt, Cancel3]
  | cons x xs ih =>
    cases ys with
    | nil => simp [Cancel3] at h
    | cons y ys =>
      cases zs with
      | nil => simp [Cancel3] at h
      | cons z zs =>
        obtain ⟨h0,ht⟩ := h
        have hh := ih ys zs ht
        have hm : B * (packInt B xs + packInt B ys + packInt B zs) = 0 := by rw [hh,Int.mul_zero]
        simp only [Int.mul_add] at hm
        simp only [packInt]
        omega

#print axioms beta_injective
#print axioms tight_zero
#print axioms tight_one
#print axioms pack_injective
#print axioms packInt_sum_zero
end RestrictedDifference62
