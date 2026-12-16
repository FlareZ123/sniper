import Std

namespace BinaryGapDefect35

-- A path is described by the bits of its selected edges. Count its marked
-- vertices, including the first vertex when the preceding edge is selected.
def edgeCount : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + edgeCount bs

def vertexCount (prev : Bool) : List Bool → Nat
  | [] => if prev then 1 else 0
  | b :: bs => (if prev || b then 1 else 0) + vertexCount b bs

theorem path_incident (bs : List Bool) (prev : Bool) :
    edgeCount bs + (if prev || edgeCount bs > 0 then 1 else 0) ≤ vertexCount prev bs := by
  induction bs generalizing prev with
  | nil => cases prev <;> decide
  | cons b bs ih =>
    have hf := ih false
    have ht := ih true
    have hp1 : 0 < 1 + edgeCount bs := by omega
    by_cases hp : 0 < edgeCount bs
    all_goals
      cases prev <;> cases b <;>
      simp [edgeCount, vertexCount, hp, hp1] at * <;> omega

-- More directly isolate the inequality for a nonempty selected path.
theorem path_nonempty (bs : List Bool) (h : 0 < edgeCount bs) :
    edgeCount bs + 1 ≤ vertexCount false bs := by
  simpa [h] using path_incident bs false

-- Each component carries the actual path-endpoint counting inequality.
-- Interior components have t participating labels and k+1 genuine endpoints.
-- Boundary components have k genuine endpoints, with t labels not touching
-- the virtual boundary. The quantities below count incidences, not words.
structure Component where
  gaps : Nat
  edges : Nat
  interiorLabels : Nat
  boundaryNonTouch : Nat
  hEdges : edges ≤ gaps
  hInterior : interiorLabels ≤ gaps - edges + 1
  hBoundary : boundaryNonTouch ≤ gaps - edges

def excess (c : Component) := c.gaps - c.edges

def badInterior (c : Component) := if excess c = 0 then 0 else c.interiorLabels

theorem component_bad (c : Component) :
    badInterior c + c.boundaryNonTouch ≤ 3 * excess c := by
  unfold badInterior excess
  have h := c.hInterior
  have h' := c.hBoundary
  split <;> omega

def sumGaps : List Component → Nat
  | [] => 0
  | c :: cs => c.gaps + sumGaps cs

def sumEdges : List Component → Nat
  | [] => 0
  | c :: cs => c.edges + sumEdges cs

def sumBad : List Component → Nat
  | [] => 0
  | c :: cs => badInterior c + c.boundaryNonTouch + sumBad cs

theorem summed_budget (cs : List Component) :
    sumEdges cs ≤ sumGaps cs ∧ sumBad cs ≤ 3 * (sumGaps cs - sumEdges cs) := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    have h := component_bad c
    have he := c.hEdges
    unfold excess at h
    simp only [sumEdges, sumGaps, sumBad]
    omega

-- At least one interval per rare label. Multi-selected labels are charged
-- at most one each against the number of excess selected edges.
theorem exception_budget (cs : List Component) (n multi : Nat)
    (hn : n ≤ sumEdges cs) (hm : multi ≤ sumEdges cs - n) :
    n ≤ sumGaps cs ∧ multi + sumBad cs ≤ 4 * (sumGaps cs - n) := by
  have h := summed_budget cs
  omega

theorem boundary_prefix_length (k e delta p exc q d : Nat)
    (hk : k = e + delta) (he : e ≤ p + (q + 1) * exc)
    (hδ : delta ≤ d) (hx : exc ≤ 4*d) :
    k ≤ p + (4*(q+1)+1)*d := by
  have h := Nat.mul_le_mul_left (q+1) hx
  have hh : (q+1) * (4*d) + d = (4*(q+1)+1)*d := by
    calc
      (q+1)*(4*d)+d = ((q+1)*4)*d+d := by rw [Nat.mul_assoc]
      _ = (4*(q+1)+1)*d := by simp only [Nat.add_mul, Nat.one_mul]; rw [Nat.mul_comm 4 (q+1)]; simp [Nat.add_mul]
  omega

-- The padding construction adds exactly m selected gaps (the zero prefix)
-- and q*m positions; defect k-n is invariant, and free degree rises by
-- (q-1)*m. This includes the case when the seed has just one free gap.
theorem padding_degree (q n k m : Nat) (hq : 1 ≤ q) (hk : k ≤ q*n) :
    (k+m)-(n+m) = k-n ∧
    q*(n+m)-(k+m) = q*n-k+(q-1)*m := by
  have hm : q*m = (q-1)*m+m := by
    have eq : q-1+1 = q := by omega
    calc
      q*m = (q-1+1)*m := by rw [eq]
      _ = (q-1)*m+m := by simp [Nat.add_mul]
  rw [Nat.mul_add, hm]
  omega

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp [fact, ih]

theorem fact_step (n : Nat) : fact (n+1) = (n+1)*fact n := rfl

-- Central factorial growth: an exponential (already 2^h is enough)
-- relative to the product of the two balanced factorials.
theorem central_factorial (h : Nat) :
    2^h * (fact h * fact h) ≤ fact (2*h) := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [Nat.pow_succ, fact_step]
    rw [show 2*(h+1) = (2*h+1)+1 by omega, fact_step, fact_step]
    have hl : 2 * ((h+1)*(h+1)) ≤ (2*h+2)*(2*h+1) := by
      have a : h+1 ≤ 2*h+1 := by omega
      have eq : 2*(h+1) = 2*h+2 := by omega
      calc
        2*((h+1)*(h+1)) = (2*(h+1))*(h+1) := by ac_rfl
        _ ≤ (2*(h+1))*(2*h+1) := Nat.mul_le_mul_left _ a
        _ = (2*h+2)*(2*h+1) := by rw [eq]
    calc
      2^h*2 * ((h+1)*fact h*((h+1)*fact h))
          = (2*((h+1)*(h+1))) * (2^h*(fact h*fact h)) := by ac_rfl
      _ ≤ ((2*h+2)*(2*h+1)) * fact (2*h) := Nat.mul_le_mul hl ih
      _ = (2*h+1+1)*((2*h+1)*fact (2*h)) := by
        rw [show 2*h+2 = 2*h+1+1 by omega]
        ac_rfl

-- Deleting a fixed number of factorial factors costs only a polynomial.
theorem factorial_tail (n s : Nat) (hs : s ≤ n) :
    fact n ≤ n^s * fact (n-s) := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hsn : s ≤ n := by omega
    have h := ih hsn
    have hp : n-s = (n-(s+1))+1 := by omega
    rw [hp, fact_step] at h
    have hle : n-(s+1)+1 ≤ n := by omega
    have h' := Nat.mul_le_mul_right (fact (n-(s+1))) hle
    calc
      fact n ≤ n^s * ((n-(s+1)+1)*fact (n-(s+1))) := h
      _ ≤ n^s * (n*fact (n-(s+1))) := Nat.mul_le_mul_left _ h'
      _ = n^(s+1)*fact (n-(s+1)) := by rw [Nat.pow_succ, Nat.mul_assoc]

theorem balanced_factorial_gap (h s : Nat) (hs : s ≤ 2*h) :
    2^h*(fact h*fact h) ≤ (2*h)^s*fact (2*h-s) :=
  Nat.le_trans (central_factorial h) (factorial_tail (2*h) s hs)

#print axioms path_incident
#print axioms path_nonempty
#print axioms component_bad
#print axioms summed_budget
#print axioms exception_budget
#print axioms boundary_prefix_length
#print axioms padding_degree
#print axioms fact_pos
#print axioms central_factorial
#print axioms factorial_tail
#print axioms balanced_factorial_gap

end BinaryGapDefect35
