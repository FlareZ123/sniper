import Std

namespace Agent26Jordan

-- `offDiag` sums over ordered distinct positions, not just distinct values.
def offDiag : List Int -> Int
  | [] => 0
  | x :: xs => 2 * x * xs.sum + offDiag xs

def sqSum (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

theorem offDiag_identity (xs : List Int) :
    offDiag xs + sqSum xs = xs.sum * xs.sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [offDiag, sqSum, List.sum_cons] at *
    grind

-- Literal enumeration of products indexed by ordered unequal positions.
def distinctProducts : List Int -> List Int
  | [] => []
  | x :: xs => xs.map (fun y => x*y) ++ xs.map (fun y => y*x) ++ distinctProducts xs

theorem sum_mul_left (x : Int) (xs : List Int) :
    (xs.map (fun y => x*y)).sum = x*xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih => simp [ih]; grind

theorem sum_mul_right (x : Int) (xs : List Int) :
    (xs.map (fun y => y*x)).sum = x*xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih => simp [ih]; grind

theorem literal_offdiag (xs : List Int) : (distinctProducts xs).sum = offDiag xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [distinctProducts, offDiag, sum_mul_left, sum_mul_right, ih]; grind

def zeroCount : List Int -> Nat
  | [] => 0
  | x :: xs => (if x=0 then 1 else 0) + zeroCount xs

theorem square_mass (xs : List Int)
    (h : ∀ x ∈ xs, x = -1 ∨ x=0 ∨ x=1) :
    sqSum xs = (xs.length : Int) - (zeroCount xs : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : ∀ y ∈ xs, y = -1 ∨ y=0 ∨ y=1 := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih htail
    rcases hx with h1 | h0 | h1
    · simp [sqSum, zeroCount, h1] at *; omega
    · simp [sqSum, zeroCount, h0] at *; omega
    · simp [sqSum, zeroCount, h1] at *; omega

-- Enumeration is invariant under negation of the odd character values.
theorem sum_neg (xs : List Int) : (xs.map (fun x => -x)).sum = -xs.sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]; omega

theorem perm_sum {xs ys : List Int} (hp : xs.Perm ys) : xs.sum = ys.sum := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y xs => simp; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem odd_character_sum_zero (xs : List Int)
    (hp : xs.Perm (xs.map (fun x => -x))) : xs.sum = 0 := by
  have h := perm_sum hp
  rw [sum_neg] at h
  omega

theorem trace_cancel (q : Int) (xs : List Int)
    (hp : xs.Perm (xs.map (fun x => -x)))
    (hs : sqSum xs = q-3) : q*(q-3) + q*offDiag xs = 0 := by
  have hz := odd_character_sum_zero xs hp
  have h := offDiag_identity xs
  rw [hz, hs] at h
  grind

theorem trace_cancel_literal (q : Nat) (xs : List Int)
    (hp : xs.Perm (xs.map (fun x => -x)))
    (hval : ∀ x ∈ xs, x = -1 ∨ x=0 ∨ x=1)
    (hlen : xs.length=q) (hz : zeroCount xs=3) :
    (q:Int)*((q:Int)-3) + (q:Int)*(distinctProducts xs).sum = 0 := by
  rw [literal_offdiag]
  apply trace_cancel _ _ hp
  rw [square_mass xs hval, hlen, hz]
  rfl

-- The matrix is twice the author's multiplicity block. Scaling by 2
-- does not alter image/kernel or Jordan block sizes over characteristic 0.
def block (N e : Int) (v : Int × Int) : Int × Int :=
  (N * v.1 + e * v.2, -e * N * N * v.1 - N * v.2)

theorem block_square_zero (N e : Int) (he : e*e=1) (v : Int × Int) :
    block N e (block N e v) = (0,0) := by
  simp [block]
  grind

theorem block_nonzero (N e : Int) (he : e*e=1) : block N e (0,1) ≠ (0,0) := by
  simp [block]
  grind

-- Explicit independent image witnesses for q copies: their first
-- coordinates are e times the input, so no relation can be nontrivial.
def onCopies (N e : Int) {q : Nat} (v : Fin q -> Int × Int) : Fin q -> Int × Int :=
  fun i => block N e (v i)

theorem copies_square_zero (N e : Int) (he : e*e=1) (q : Nat)
    (v : Fin q -> Int × Int) :
    onCopies N e (onCopies N e v) = fun _ => (0,0) := by
  funext i
  exact block_square_zero N e he (v i)

theorem copies_independent (N e : Int) (he : e*e=1) (q : Nat)
    (coeff : Fin q -> Int)
    (h : onCopies N e (fun i => (0, coeff i)) = fun _ => (0,0)) :
    coeff = fun _ => 0 := by
  funext i
  have h1 := congrArg (fun f => (f i).1) h
  simp [onCopies, block] at h1
  grind

#print axioms offDiag_identity
#print axioms literal_offdiag
#print axioms square_mass
#print axioms trace_cancel_literal
#print axioms odd_character_sum_zero
#print axioms trace_cancel
#print axioms block_square_zero
#print axioms block_nonzero
#print axioms copies_square_zero
#print axioms copies_independent

end Agent26Jordan
