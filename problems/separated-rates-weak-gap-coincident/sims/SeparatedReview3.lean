import Std

/-! Independent algebraic core of the weak-gap/coincident-rate review.
    Integer jets model the universally valid additive/multiplicative identities;
    no claim is made to formalize real derivatives, Hankel inertia or HCIZ. -/
namespace SeparatedReview3

def op (a : Int) (f : Nat -> Int) (n : Nat) : Int := f (n+1) + a * f n

def iter (a : Int) : Nat -> (Nat -> Int) -> Nat -> Int
  | 0, f => f
  | k+1, f => op a (iter a k f)

def scale (c : Int) (f : Nat -> Int) (n : Nat) : Int := c * f n

theorem op_scale (a c : Int) (f : Nat -> Int) :
    op a (scale c f) = scale c (op a f) := by
  funext n
  simp [op, scale, Int.mul_add, Int.mul_left_comm]

theorem iter_scale (a c : Int) (k : Nat) (f : Nat -> Int) :
    iter a k (scale c f) = scale c (iter a k f) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [iter, ih, op_scale]

theorem iter_add (a : Int) (k l : Nat) (f : Nat -> Int) :
    iter a (k+l) f = iter a l (iter a k f) := by
  induction l with
  | zero => rfl
  | succ l ih =>
    change op a (iter a (k+l) f) = op a (iter a l (iter a k f))
    rw [ih]

def climb (a : Int) (F : Nat -> Nat -> Int) : Prop :=
  forall j, op a (F (j+1)) = scale a (F j)

theorem cancel_top (a : Int) (F : Nat -> Nat -> Int) (h : climb a F) (p : Nat) :
    iter a p (F p) = scale (a^p) (F 0) := by
  induction p with
  | zero => funext n; simp [iter, scale]
  | succ p ih =>
    have hsplit := iter_add a 1 p (F (p+1))
    rw [show 1+p = p+1 by omega] at hsplit
    rw [hsplit]
    change iter a p (op a (F (p+1))) = scale (a^(p+1)) (F 0)
    rw [h p, iter_scale, ih]
    funext n
    simp [scale, Int.pow_succ, Int.mul_assoc, Int.mul_comm]

theorem half_cancel (a : Int) (F : Nat -> Nat -> Int) (h : climb a F) (p : Nat) :
    iter a (2*((p+1)/2)) (F p) =
      scale (a^p) (iter a (2*((p+1)/2)-p) (F 0)) := by
  have hp : p + (2*((p+1)/2)-p) = 2*((p+1)/2) := by omega
  calc
    iter a (2*((p+1)/2)) (F p) = iter a (p+(2*((p+1)/2)-p)) (F p) := congrArg (fun k => iter a k (F p)) hp.symm
    _ = _ := by rw [iter_add, cancel_top a F h p, iter_scale]

def minority (m : Nat) : Nat := (m + m%2)/2

def oldMinority (m l : Nat) : Nat := (l + (m%2)*(l%2))/2

theorem parity_cancel (m p : Nat) (hp : p <= m) :
    minority m = oldMinority m (m-p) + (p+1)/2 := by
  unfold minority oldMinority
  have hm : m%2=0 ∨ m%2=1 := by omega
  rcases hm with he | ho
  · simp [he]; omega
  · simp [ho]; omega

theorem remaining_dimension (m p r : Nat) (hp : p <= m) (hr : m+1 <= r) :
    (r-(p+1)/2) - oldMinority m (m-p) = r-minority m := by
  have h := parity_cancel m p hp
  unfold minority at *
  omega

theorem tail_parity (m p : Nat) (hp : p <= m) :
    (m-p+(2*((p+1)/2)-p))%2 = m%2 := by omega

def actualNegative (m r : Nat) : Nat :=
  if m%2=0 then minority m else r-minority m

theorem first_allowed (m : Nat) : actualNegative m (m+1) = (m+1)/2 := by
  unfold actualNegative minority
  split <;> omega

theorem first_forbidden (m : Nat) :
    actualNegative m (m+2) % 2 ≠ ((m+2)/2)%2 := by
  unfold actualNegative minority
  split <;> omega

-- A block count is the number of poles preceding one successive zero.
-- At least one in each later block implies the sharp shifted domination.
theorem positive_blocks (xs : List Nat) (h : forall x, x ∈ xs -> 1 <= x) :
    xs.length <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : forall y, y ∈ xs -> 1 <= y := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

theorem zero_prefix_bound (d : Nat) (xs : List Nat)
    (h : forall x, x ∈ xs -> 1 <= x) :
    d + xs.length <= d + xs.sum := by
  have := positive_blocks xs h
  omega

theorem residue_flip (d : Nat) (hd : 1 <= d) : (d-1)%2 ≠ d%2 := by omega

end SeparatedReview3
#print axioms SeparatedReview3.half_cancel
#print axioms SeparatedReview3.parity_cancel
#print axioms SeparatedReview3.remaining_dimension
#print axioms SeparatedReview3.tail_parity
#print axioms SeparatedReview3.first_allowed
#print axioms SeparatedReview3.first_forbidden
#print axioms SeparatedReview3.zero_prefix_bound
#print axioms SeparatedReview3.residue_flip
