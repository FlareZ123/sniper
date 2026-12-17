import Std

/-! Scoped kernel certificates for the bounded-alphabet-budget eventual
real-rootedness theorem.  These cover the exact triple-core inequalities and
new algebraic ingredients (derivative envelope, sign mesh cardinality and
indexing, modal dominance, and exterior margin).  The real/complex analytic
parts and the Gessel--Reutenauer correspondence remain manuscript proofs. -/
namespace BoundedBudget85
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The coefficient multiplier in h'(q) cancels the loss-one coefficient.
-- For loss d=k+2 and 2/q<=1/2, (d-1)*(2/q)^(d-2)<=1.
theorem derivativeWeight (r : Rat) (k : Nat) (hr0 : 0 ≤ r) (hr : r ≤ 1/2) :
    ((k+1 : Nat) : Rat)*r^k ≤ 1 := by
  induction k with
  | zero => simp [Rat.pow_zero]
  | succ k ih =>
    have hp : 0 ≤ r^k := Rat.pow_nonneg hr0
    have hk : 0 ≤ (k : Rat) := Rat.natCast_nonneg
    have ht : 0 ≤ ((k+2 : Nat) : Rat) := Rat.natCast_nonneg
    have hm := Rat.mul_le_mul_of_nonneg_left hr ht
    have hstep : ((k+2 : Nat) : Rat)*r ≤ ((k+1 : Nat) : Rat) := by
      simp only [Rat.natCast_add] at hm ⊢
      grind
    have hh := Rat.mul_le_mul_of_nonneg_right hstep hp
    rw [Rat.pow_succ]
    change ((k+2 : Nat) : Rat)*(r^k*r) ≤ 1
    have he : ((k+2 : Nat) : Rat)*(r^k*r) = (((k+2 : Nat) : Rat)*r)*r^k := by grind
    rw [he]
    exact Rat.le_trans hh ih

-- Weighted coefficient envelope: applies termwise after derivativeWeight.
theorem weightedEnvelope (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1) :
    (xs.map (fun p => p.1*p.2)).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨hp0, hp1, hp2⟩ := h p (by simp)
    have ht : ∀ q ∈ xs, 0 ≤ q.1 ∧ 0 ≤ q.2 ∧ q.2 ≤ 1 := by
      intro q hq
      exact h q (by simp [hq])
    have h1 := Rat.mul_le_mul_of_nonneg_left hp2 hp0
    have h2 := ih ht
    simp only [List.map_cons, List.sum_cons]
    grind

-- Factor lower bound used in the budget tail: log(1-y)>=-2y has this
-- finite algebraic counterpart, valid at every factor with error <=1/2.
theorem positiveFactor (f e : Rat) (he0 : 0 ≤ e) (he1 : e ≤ 1/2)
    (hf : 1-e ≤ f) : 0 < f ∧ 1 ≤ f*(1+2*e) := by
  have hnon : 0 ≤ e*(1-2*e) := Rat.mul_nonneg he0 (by grind)
  have hm := Rat.mul_le_mul_of_nonneg_right hf (by grind : 0 ≤ 1+2*e)
  grind

-- The exact scalar margin of the large-mode comparison, allowing all tail
-- parities and an additional small-alphabet tail cost of 1/10.
theorem largeModeMargin :
    let r : Rat := 7/100
    let c := (2/25)/(1-r*r)
    c < 1/10 ∧ 9/10 - 22/100 - (22/10)*r*(3-2*r)/(1-r)^2 - 1/10 > 7/100 :=
  by decide +kernel

theorem centralThreshold :
    (2*(21/10 : Rat)/((1/2)*24) ≤ 1/2) ∧
    ((11/4)*(21/10 : Rat)/((1/2)*24) ≤ 1/2) := by decide +kernel

-- Normalized dominant-term comparison (after factoring out its known sign).
theorem modalDominance (W main tail bound : Rat) (hw : 0 < W)
    (hmain : bound < main) (htail : -(W*bound) ≤ tail) : 0 < W*main + tail := by
  have hm := Rat.mul_lt_mul_of_pos_right hmain hw
  grind

-- Exact count of sign-mesh nodes, given the literal reverse-alphabet threshold.
-- Forward nodes J, middle n-2-2J, reverse J+2-q.  Thus n-q-1 gaps.
theorem meshCardinality (n J q : Nat) (hn : 2*J+2 < n)
    (hq0 : 2 ≤ q) (hq : q ≤ J+1) :
    J + (n-2-2*J) + (J+2-q) = n-q ∧
    (J + (n-2-2*J) + (J+2-q))-1 = n-q-1 := by omega

theorem forwardSignIndex (j : Nat) (hj : 2 ≤ j) :
    j % 2 = ((j-1)-1) % 2 := by omega

theorem reverseSignIndex (n j : Nat) (hj : 2 ≤ j) (hn : j+1 ≤ n) :
    (n-3+j) % 2 = ((n-j)-1) % 2 := by omega

theorem junctionIndices (n J : Nat) (hn : 2*J+2 < n) :
    (J+1)-1 = J ∧ (n-(J+1)) = (n-2-J)+1 := by omega

-- Literal normalized primitive factors for the two explicit triple cores.
-- These are G_j(s)=j s^j M_j(1/s), from the divisors of j=4,5,6,7,10.
def G4 (s : Rat) : Rat := 1-s^2

def G5 (s : Rat) : Rat := 1-s^4

def G6 (s : Rat) : Rat := 1-s^3-s^4+s^5

def G7 (s : Rat) : Rat := 1-s^6

def G10 (s : Rat) : Rat := 1-s^5-s^8+s^9

def tripleFactor (j : Nat) (g s : Rat) : Rat :=
  g*(g+j*s^j)*(g+2*j*s^j)

-- nu=(4^3,5^3,7^3), total size 48.
def core48 (s : Rat) : Rat :=
  tripleFactor 4 (G4 s) s * tripleFactor 5 (G5 s) s * tripleFactor 7 (G7 s) s

-- nu=(4^3,6^3,10), total size 40.
def core40 (s : Rat) : Rat :=
  tripleFactor 4 (G4 s) s * tripleFactor 6 (G6 s) s * G10 s

theorem triple48Increment :
    2*core48 (1/2) - 3*core48 (1/3) =
      201670739878574606461535853125/1409852939643675077467378286592 ∧
    3*core48 (1/3) < 2*core48 (1/2) := by decide +kernel

theorem triple40Increment :
    2*core40 (-1/2) - 3*core40 (-1/3) =
      355686174303512245375/20725679973818752303104 ∧
    3*core40 (-1/3) < 2*core40 (-1/2) := by decide +kernel

-- No reversed binary-alphabet degree loss for the odd lengths in core48.
theorem binaryNecklaceCapacity :
    (2^5-2)/5 = (6 : Nat) ∧ (2^7-2)/7 = (18 : Nat) ∧
    3 ≤ (2^5-2)/5 ∧ 3 ≤ (2^7-2)/7 := by decide +kernel

#print axioms derivativeWeight
#print axioms weightedEnvelope
#print axioms positiveFactor
#print axioms largeModeMargin
#print axioms centralThreshold
#print axioms modalDominance
#print axioms meshCardinality
#print axioms forwardSignIndex
#print axioms reverseSignIndex
#print axioms junctionIndices
#print axioms triple48Increment
#print axioms triple40Increment
#print axioms binaryNecklaceCapacity
end BoundedBudget85
