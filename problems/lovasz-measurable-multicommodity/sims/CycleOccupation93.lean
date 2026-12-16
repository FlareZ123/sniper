import Std

namespace CycleOccupation93

/-- Endpoint of a walk specified by its start and subsequent vertices. -/
def endpoint {V : Type} (x : V) : List V → V
  | [] => x
  | y :: ys => endpoint y ys

/-- Unnormalized finite occupation applied to an integer edge test. -/
def edgeSum {V : Type} (f : V → V → Int) (x : V) : List V → Int
  | [] => 0
  | y :: ys => f x y + edgeSum f y ys

theorem endpoint_append {V : Type} (x : V) (xs ys : List V) :
    endpoint x (xs ++ ys) = endpoint (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => rfl
  | cons y xs ih => exact ih y

theorem sum_append {V : Type} (f : V → V → Int) (x : V) (xs ys : List V) :
    edgeSum f x (xs ++ ys) = edgeSum f x xs + edgeSum f (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => simp [edgeSum, endpoint]
  | cons y xs ih =>
    simp only [List.cons_append, edgeSum, endpoint]
    rw [ih y]; omega

/-- Exact endpoint-divergence identity for every finite window. -/
theorem telescope {V : Type} (f : V → Int) (x : V) (xs : List V) :
    edgeSum (fun u v => f u - f v) x xs = f x - f (endpoint x xs) := by
  induction xs generalizing x with
  | nil => simp [edgeSum, endpoint]
  | cons y xs ih =>
    simp only [edgeSum, endpoint, ih y]; omega

theorem cycle_zero {V : Type} (f : V → Int) (x : V) (xs : List V)
    (hc : endpoint x xs = x) :
    edgeSum (fun u v => f u - f v) x xs = 0 := by
  rw [telescope, hc]; omega

/-- Bound on the *numerator* of the normalized empirical divergence. -/
theorem window_bound {V : Type} (f : V → Int) (K : Nat)
    (h : ∀ v, -(K : Int) ≤ f v ∧ f v ≤ K) (x : V) (xs : List V) :
    (edgeSum (fun u v => f u - f v) x xs).natAbs ≤ 2*K := by
  rw [telescope]
  have hx := h x
  have hy := h (endpoint x xs)
  omega

theorem sum_nonneg {V : Type} (f : V → V → Int) (h : ∀ u v, 0 ≤ f u v)
    (x : V) (xs : List V) : 0 ≤ edgeSum f x xs := by
  induction xs generalizing x with
  | nil => simp [edgeSum]
  | cons y xs ih =>
    have hxy := h x y
    have ht := ih y
    simp only [edgeSum]; omega

/-- A selected contiguous cycle segment has no greater nonnegative
    edge occupation than the whole finite window. This is the finite
    inequality used before integrating over the repeated-vertex event. -/
theorem segment_le_window {V : Type} (f : V → V → Int)
    (h : ∀ u v, 0 ≤ f u v) (x : V) (pre seg post : List V) :
    edgeSum f (endpoint x pre) seg ≤ edgeSum f x (pre ++ seg ++ post) := by
  rw [sum_append, sum_append, endpoint_append]
  have h1 := sum_nonneg f h x pre
  have h2 := sum_nonneg f h (endpoint (endpoint x pre) seg) post
  omega

/-- A mass-weighted finite collection of closed walks has zero divergence. -/
def weightedSum {V : Type} (f : V → V → Int) : List (Int × V × List V) → Int
  | [] => 0
  | (a,x,xs) :: cs => a * edgeSum f x xs + weightedSum f cs

theorem weighted_cycles_zero {V : Type} (f : V → Int)
    (cs : List (Int × V × List V))
    (h : ∀ c ∈ cs, endpoint c.2.1 c.2.2 = c.2.1) :
    weightedSum (fun u v => f u - f v) cs = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    rcases c with ⟨a,x,xs⟩
    have hc := h (a,x,xs) (by simp)
    have ht := ih (fun c hmem => h c (by simp [hmem]))
    simp only [weightedSum]
    rw [cycle_zero f x xs hc, ht]
    simp

#print axioms endpoint_append
#print axioms sum_append
#print axioms telescope
#print axioms cycle_zero
#print axioms window_bound
#print axioms sum_nonneg
#print axioms segment_le_window
#print axioms weighted_cycles_zero
end CycleOccupation93
