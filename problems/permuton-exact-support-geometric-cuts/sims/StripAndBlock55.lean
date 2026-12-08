import Std

/- Finite arithmetic used in the bounded-strip and block-value arguments.
The graph/measure-theoretic hypotheses and constructions are proved analytically. -/

theorem boundary_branch_bound
    (internalVertices boundaryVertices internalDegrees boundaryDegrees branches : Nat)
    (hi : 2 * internalVertices + branches ≤ internalDegrees)
    (ht : internalDegrees + boundaryDegrees ≤ 2 * (internalVertices + boundaryVertices)) :
    branches ≤ 2 * boundaryVertices := by omega

theorem strip_branch_bound
    (internalVertices boundaryVertices internalDegrees boundaryDegrees branches width span : Nat)
    (hi : 2 * internalVertices + branches ≤ internalDegrees)
    (ht : internalDegrees + boundaryDegrees ≤ 2 * (internalVertices + boundaryVertices))
    (hb : boundaryVertices ≤ 2 * width * span) :
    branches ≤ 4 * (width * span) := by
  have h := boundary_branch_bound internalVertices boundaryVertices internalDegrees boundaryDegrees branches hi ht
  have h2 : 2 * boundaryVertices ≤ 2 * (2 * width * span) := by omega
  calc
    branches ≤ 2 * boundaryVertices := h
    _ ≤ 2 * (2 * width * span) := h2
    _ = 4 * (width * span) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem two_edge_complement (x y : Int) (h : x + y = 1) :
    min x (1-x) = min y (1-y) := by
  have h1 : y = 1-x := by omega
  subst y
  have h2 : 1 - (1 - x) = x := by omega
  rw [h2]
  simp only [Int.min_def]
  split <;> split <;> omega

theorem opposite_sign_cancellation (x y e : Int) (h : x+y=1) :
    (x+e)+(y-e)=1 ∧ (x-e)+(y+e)=1 := by omega

theorem integer_min_perturbation (x cap e : Int)
    (h0 : 0 ≤ x) (h1 : x ≤ cap) (he : 0 ≤ e)
    (he1 : e ≤ x) (he2 : e ≤ cap-x) :
    0 ≤ x+e ∧ x+e ≤ cap ∧ 0 ≤ x-e ∧ x-e ≤ cap := by omega

theorem shifted_average_balance
    (start endpt rowSum colSum : Int)
    (h : rowSum-colSum = start-endpt) (hEndpoint : start=endpt) :
    rowSum=colSum := by omega

theorem block_replacement_bound
    (originalMiddle originalBoundary replacementBoundary B W : Int)
    (h1 : originalBoundary ≤ 2*B*W)
    (h2 : -(2*B*W) ≤ replacementBoundary) :
    originalMiddle+originalBoundary - (originalMiddle+replacementBoundary) ≤ 4*(B*W) := by
  have h3 : 2*B*W = 2*(B*W) := by simp [Int.mul_assoc]
  rw [h3] at h1 h2
  omega

theorem descent_step (i s : Nat) (hs : s ≤ i) :
    s ≤ max s (i-1) ∧ max s (i-1) ≤ i ∧
    (s < i → max s (i-1) = i-1) := by omega

theorem descent_order (i j s : Nat) (h : i < j) (hs : s ≤ i) :
    max s (i-1) < max (s+1) (j-1) := by omega

theorem descent_top (i s q : Nat) (hi : i ≤ q) (hs : s < q) :
    max s (i-1) < q := by omega

theorem rank_samples_count (k : Nat) (theta frac : Int)
    (h0 : 0 ≤ theta) (hf : 0 ≤ frac)
    (h1 : theta < 1000) (h2 : frac < 1000) :
    (∀ n : Nat, n < k → theta + (n:Int)*1000 < (k:Int)*1000 + frac) ∧
    (theta+(k:Int)*1000 < (k:Int)*1000+frac ↔ theta < frac) ∧
    (∀ n : Nat, k < n → (k:Int)*1000+frac ≤ theta+(n:Int)*1000) := by
  constructor
  · intro n hn
    omega
  · constructor
    · omega
    · intro n hn
      omega

#print axioms boundary_branch_bound
#print axioms strip_branch_bound
#print axioms two_edge_complement
#print axioms opposite_sign_cancellation
#print axioms integer_min_perturbation
#print axioms shifted_average_balance
#print axioms block_replacement_bound
#print axioms descent_step
#print axioms descent_order
#print axioms descent_top
#print axioms rank_samples_count
