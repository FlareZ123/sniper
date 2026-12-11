import Std

namespace StrictCut2

-- A literal 3-cycle, with marked corner 0 -> 2; natural colors are
-- one less than the source's positive integer colors.
def asc3 (x y z : Nat) : Nat :=
  (if x < y then 1 else 0) + (if y < z then 1 else 0) +
  (if z < x then 1 else 0)

theorem triangle_degree (x y z : Nat) : asc3 x y z <= 2 := by
  unfold asc3
  split <;> split <;> split <;> omega

def words3 : List (Nat × Nat × Nat) :=
  (List.range 3).flatMap fun x =>
    (List.range 3).flatMap fun y => (List.range 3).map fun z => (x,y,z)

def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | a+1, b+1 => binom a b + binom a (b+1)

def squarefree (w : Nat × Nat × Nat) : Bool :=
  decide (w.1 ≠ w.2.1 ∧ w.1 ≠ w.2.2 ∧ w.2.1 ≠ w.2.2)

def unmarked (d : Nat) : Nat := (words3.map fun w =>
  if squarefree w then binom (asc3 w.1 w.2.1 w.2.2) d else 0).sum

def marked (d : Nat) : Nat := (words3.map fun w =>
  if squarefree w && decide (w.1 < w.2.2) then
    binom (asc3 w.1 w.2.1 w.2.2) d else 0).sum

-- Actual x1*x2*x3 coefficients of G(1+q) and the marked G(1+q).
theorem triangle_coefficients :
  (List.range 4).map unmarked = [6,9,3,0] ∧
  (List.range 4).map marked = [3,4,1,0] := by decide

theorem literal_negative : (unmarked 3 : Int) - (marked 2 : Int) = -1 := by decide

-- Incident arcs crossing a gap after q other vertices, with the
-- distinguished vertex at 0. N=n-1, a=outdegree, b=indegree.
def incident (N a b q : Int) : Int := max 0 (a-q) + max 0 (b+q-N)

theorem incident_before (N a b : Int) (ha : a ≤ N) (hb : 0 ≤ b) :
  incident N a b N = b := by
  unfold incident
  simp [Int.max_eq_left (by omega : a - N ≤ 0), Int.max_eq_right hb]

theorem expensive_gap {N a b q : Int} (ha : a ≤ N) (hb : 0 ≤ b)
    (hq : q ≤ N) (h : b < incident N a b q) : q < a-b := by
  unfold incident at h
  by_cases h1 : 0 ≤ a-q
  · rw [Int.max_eq_right h1] at h
    by_cases h2 : 0 ≤ b+q-N
    · rw [Int.max_eq_right h2] at h
      omega
    · rw [Int.max_eq_left (by omega : b+q-N ≤ 0)] at h
      omega
  · rw [Int.max_eq_left (by omega : a-q ≤ 0)] at h
    by_cases h2 : 0 ≤ b+q-N
    · rw [Int.max_eq_right h2] at h
      omega
    · rw [Int.max_eq_left (by omega : b+q-N ≤ 0)] at h
      omega

-- If the removed vertex sends an arc to i, deleting it reduces
-- indegree by one and outdegree by at most one.
theorem degree_after_delete {a b d i ai bi e : Int}
    (h : d = a-b) (ha : a-i ≤ ai) (hb : bi ≤ b+i)
    (he0 : 0 ≤ e) (he1 : e ≤ 1) : d-2*i ≤ (ai-e)-(bi-1) := by omega

-- Prefix sum of the linearly deteriorating degree surplus.
def linearSum (d : Int) : Nat → Int
  | 0 => 0
  | q+1 => linearSum d q + (d - 2*((q+1 : Nat) : Int))

theorem linearSum_formula (d : Int) (q : Nat) :
  linearSum d q = (q : Int)*(d-(q : Int)-1) := by
  induction q with
  | zero => simp [linearSum]
  | succ q ih =>
    simp only [linearSum,ih,Int.natCast_succ]
    rw [Int.add_mul]
    rw [Int.mul_sub, Int.mul_sub, Int.mul_sub, Int.mul_sub]
    simp only [Int.mul_add,Int.mul_one,Int.one_mul]
    omega

theorem linearSum_nonneg {d : Int} {q : Nat} (h : (q : Int) < d) :
  0 ≤ linearSum d q := by
  rw [linearSum_formula]
  exact Int.mul_nonneg (by omega) (by omega)

-- C(q) is the gap crossing count in the deleted circular diagram.
-- Its increments are its surviving outdegree minus indegree. This
-- proves the prefix comparison used by the cut argument.
theorem gap_prefix {d : Int} (C : Nat → Int) (q : Nat)
    (h : ∀ i < q, d-2*((i+1 : Nat) : Int) ≤ C (i+1)-C i) :
    C 0 + linearSum d q ≤ C q := by
  induction q with
  | zero => simp [linearSum]
  | succ q ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hs := h q (by omega)
    simp only [linearSum]
    omega

-- The exact one-vertex recurrence. C is a cut sequence for the
-- deleted graph; q is a minimizer. Two possible cuts in the full
-- graph suffice: extending q, or extending the cut just before v.
theorem cut_recurrence {N a b : Int} {q : Nat}
    (C : Nat → Int) (ha : a ≤ N) (hb : 0 ≤ b) (hq : (q : Int) ≤ N)
    (hprefix : ∀ i < q, (q : Int) < a-b →
      a-b-2*((i+1 : Nat) : Int) ≤ C (i+1)-C i) :
    C q + incident N a b q ≤ C q + b ∨ C 0 + b ≤ C q+b := by
  by_cases h : incident N a b q ≤ b
  · exact Or.inl (by omega)
  · have hd : (q : Int) < a-b := expensive_gap ha hb hq (by omega)
    have hp := gap_prefix C q (fun i hi => hprefix i hi hd)
    have hs := linearSum_nonneg hd
    exact Or.inr (by omega)

-- Abstract induction on the literal first vertex of any ranking.
-- A concrete circular diagram gives B=min gap cost and one-step
-- cut recurrence B(G) ≤ indeg(v)+B(G-v). Every order splits into
-- its first vertex and the order on the deletion.
theorem feedback_induction (G : Nat → Type) (O : (n : Nat) → G n → Type)
    (B : (n : Nat) → G n → Nat)
    (cost : (n : Nat) → (g : G n) → O n g → Nat)
    (del : (n : Nat) → (g : G (n+1)) → O (n+1) g → G n)
    (tail : (n : Nat) → (g : G (n+1)) → (o : O (n+1) g) → O n (del n g o))
    (incoming : (n : Nat) → (g : G (n+1)) → O (n+1) g → Nat)
    (base : ∀ g o, B 0 g ≤ cost 0 g o)
    (stepB : ∀ n g o, B (n+1) g ≤ incoming n g o + B n (del n g o))
    (stepcost : ∀ n g o, cost (n+1) g o = incoming n g o + cost n (del n g o) (tail n g o)) :
    ∀ n g o, B n g ≤ cost n g o := by
  intro n
  induction n with
  | zero => exact base
  | succ n ih =>
    intro g o
    rw [stepcost]
    exact Nat.le_trans (stepB n g o) (Nat.add_le_add_left (ih (del n g o) (tail n g o)) _)

#print axioms triangle_degree
#print axioms triangle_coefficients
#print axioms literal_negative
#print axioms expensive_gap
#print axioms linearSum_formula
#print axioms cut_recurrence
#print axioms feedback_induction

end StrictCut2
