import Lean

/-! Numerical core of the cofree-arc refinement.  The geometric normalization
and positive path certificate are proved separately in the manuscript. -/
namespace CofreeArc144

structure Owner where
  free : Nat
  eligible : Nat
  arcs : Nat

def mass : List Owner → Nat
  | [] => 0
  | x :: xs => x.free + mass xs

def zeros : List Owner → Nat
  | [] => 0
  | x :: xs => (if x.free = 0 then 1 else 0) + zeros xs

def excess : List Owner → Nat
  | [] => 0
  | x :: xs => (x.free - 1) + excess xs

def eligibleExcess : List Owner → Nat
  | [] => 0
  | x :: xs => (x.eligible - 1) + eligibleExcess xs

def arcs : List Owner → Nat
  | [] => 0
  | x :: xs => x.arcs + arcs xs

-- At most one arc per unordered pair, and no triangle on three vertices.
theorem small_forest (u e : Nat) (hu : u ≤ 3)
    (h0 : u = 0 → e = 0) (h1 : u = 1 → e = 0)
    (h2 : u = 2 → e ≤ 1) (h3 : u = 3 → e ≤ 2) : e ≤ u - 1 := by
  omega

theorem mass_identity (xs : List Owner) :
    mass xs + zeros xs = xs.length + excess xs := by
  induction xs with
  | nil => simp [mass, zeros, excess]
  | cons x xs ih =>
    simp only [mass, zeros, excess, List.length_cons]
    by_cases h : x.free = 0 <;> simp [h] <;> omega

theorem eligible_bound (xs : List Owner)
    (h : ∀ x ∈ xs, x.eligible ≤ x.free) : eligibleExcess xs ≤ excess xs := by
  induction xs with
  | nil => simp [eligibleExcess, excess]
  | cons x xs ih =>
    have hx : x.eligible ≤ x.free := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [eligibleExcess, excess]
    omega

theorem arc_bound (xs : List Owner)
    (h : ∀ x ∈ xs, x.arcs ≤ x.eligible - 1) : arcs xs ≤ eligibleExcess xs := by
  induction xs with
  | nil => simp [arcs, eligibleExcess]
  | cons x xs ih =>
    have hx : x.arcs ≤ x.eligible - 1 := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [arcs, eligibleExcess]
    omega

theorem cofree_bound (xs : List Owner) (hm : mass xs = xs.length)
    (hu : ∀ x ∈ xs, x.eligible ≤ x.free)
    (ha : ∀ x ∈ xs, x.arcs ≤ x.eligible - 1) : arcs xs ≤ zeros xs := by
  have h1 := arc_bound xs ha
  have h2 := eligible_bound xs hu
  have h3 := mass_identity xs
  omega

-- g >= k - D + F - M is written without truncated subtraction.
-- At most 2D-I good arcs end at dirty vertices; the rest are cofree.
theorem refined_count (k F I D E M Z g B : Nat)
    (hg : k + F ≤ g + D + M) (hcap : g + I ≤ 2*D + B)
    (hb : B ≤ Z) (hz : Z ≤ E) (hm : M ≤ E) :
    k + F + I ≤ 3*D + 2*E := by omega

theorem precise_count (k F I D M g B C : Nat)
    (hg : k + F ≤ g + D + M) (hcap : g + I ≤ 2*D + B)
    (hb : B ≤ C) : k + F + I ≤ 3*D + M + C := by omega

#print axioms small_forest
#print axioms mass_identity
#print axioms eligible_bound
#print axioms arc_bound
#print axioms cofree_bound
#print axioms refined_count
#print axioms precise_count

end CofreeArc144
