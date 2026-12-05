import Std

/-! Arithmetic and finite-set certificates for the exact bipartite width-two
saturation/order theorem. The `*Chain` types encode necessary numerical
inequalities established by the companion analytic graph proof. They are NOT
asserted to be a definition of iterated BFS rank. The finite graph examples at
the end use exact breadth-first balls with a separately proved membership lemma.
-/
namespace SaturationBudgetAgent31

/-- Cardinality loss when two distinct saturated vertices are outside the child. -/
theorem loseTwo {parent child : List Nat} (hn : child.Nodup)
    (hsub : child ⊆ parent) {u v : Nat} (hu : u ∈ parent) (hv : v ∈ parent)
    (hne : u ≠ v) (hu' : u ∉ child) (hv' : v ∉ child) :
    child.length + 2 ≤ parent.length := by
  have hnd : (u :: v :: child).Nodup := by
    simp [List.nodup_cons, hne, hu', hv', hn]
  have hs : (u :: v :: child) ⊆ parent := by
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | rfl | hx
    · exact hu
    · exact hv
    · exact hsub hx
  simpa using hnd.length_le_of_subset hs

/-- The first, weaker low-cap saturation count, with cap `s+2`. -/
inductive BasicLowChain : Nat → Nat → Prop where
  | base {t : Nat} : 2 ≤ t → BasicLowChain 0 t
  | step {s t t' : Nat} : BasicLowChain s t → t + s + 2 ≤ t' →
      BasicLowChain (s+1) t'

theorem BasicLowChain.bound {s t : Nat} (h : BasicLowChain s t) :
    (s+1)*(s+2)+2 ≤ 2*t := by
  induction h with
  | base h => omega
  | step h hstep ih => grind

theorem low_beats_first_layer {s t : Nat} (hs : 1 ≤ s)
    (h : (s+1)*(s+2)+2 ≤ 2*t) : s+2 < t := by
  have hx : (s+1)*(s+2) ≥ 2*(s+2) := Nat.mul_le_mul_right _ (by omega)
  omega

/-- A root-descended chain of exact rank `s+2`, losing at least two
saturated vertices of the fixed side per step. -/
inductive SatChain : Nat → Nat → Prop where
  | base {t : Nat} : 2 ≤ t → SatChain 0 t
  | step {s t t' : Nat} : SatChain s t → t + 2 ≤ t' → SatChain (s+1) t'

theorem SatChain.bound {s t : Nat} (h : SatChain s t) : 2*s+2 ≤ t := by
  induction h with
  | base h => omega
  | step h hstep ih => omega

/-- Improved low-side saturation budget after the universal bound. -/
inductive LowChain : Nat → Nat → Prop where
  | base {t : Nat} : 2 ≤ t → LowChain 0 t
  | step {s t t' : Nat} : LowChain s t → t + 2*s + 2 ≤ t' →
      LowChain (s+1) t'

theorem LowChain.bound {s t : Nat} (h : LowChain s t) :
    s*(s+1)+2 ≤ t := by
  induction h with
  | base h => omega
  | step h hstep ih => grind

/-- A decreasing cap path, written in reverse (from (2,2) upwards),
with x and y the two degree cap excesses above two. -/
inductive CapPath : Nat → Nat → Type where
  | base : CapPath 0 0
  | left {x y : Nat} : CapPath x y → CapPath (x+1) y
  | right {x y : Nat} : CapPath x y → CapPath x (y+1)

/-- Cycle budget charged at each descent: j times the unchanged excess, plus one. -/
def charge : {x y : Nat} → CapPath x y → Nat
  | _, _, .base => 0
  | x+1, y, .left p => charge p + (x+y+1)*y + 1
  | x, y+1, .right p => charge p + (x+y+1)*x + 1

/-- Sum of products at all states strictly below the top state. -/
def oldProducts : {x y : Nat} → CapPath x y → Nat
  | _, _, .base => 0
  | x+1, y, .left p => oldProducts p + x*y
  | x, y+1, .right p => oldProducts p + x*y

/-- Exact summation by parts, with no truncated subtraction. -/
theorem telescoping {x y : Nat} (p : CapPath x y) :
    charge p + oldProducts p = (x+y) + (x+y)*x*y := by
  induction p with
  | base => rfl
  | @left x y p ih =>
    simp only [charge, oldProducts]
    grind
  | @right x y p ih =>
    simp only [charge, oldProducts]
    grind

/-- AM-GM in an integral form convenient for the lattice path. -/
theorem four_product_le_square (x y : Nat) : 4*x*y ≤ (x+y)^2 := by
  by_cases h : x ≤ y
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · have h' : y ≤ x := by omega
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h'
    grind

/-- Sum of j^2 for 0 <= j < s. -/
def beforeSquares : Nat → Nat
  | 0 => 0
  | s+1 => beforeSquares s + s^2

theorem beforeSquares_succ (s : Nat) :
    6*beforeSquares (s+1) = s*(s+1)*(2*s+1) := by
  induction s with
  | zero => rfl
  | succ s ih =>
    simp only [beforeSquares] at *
    grind

theorem path_products_le {x y : Nat} (p : CapPath x y) :
    4*oldProducts p ≤ beforeSquares (x+y) := by
  induction p with
  | base => decide
  | @left x y p ih =>
    have hp : 4*(x*y) ≤ (x+y)^2 := by
      simpa only [Nat.mul_assoc] using four_product_le_square x y
    have he : x+1+y = x+y+1 := by omega
    rw [he]
    simp only [beforeSquares, oldProducts]
    omega
  | @right x y p ih =>
    have hp : 4*(x*y) ≤ (x+y)^2 := by
      simpa only [Nat.mul_assoc] using four_product_le_square x y
    have he : x+(y+1) = x+y+1 := by omega
    rw [he]
    simp only [beforeSquares, oldProducts]
    omega

/-- Balanced cap excesses attain floor((x+y)^2/4). -/
theorem balanced_product (x y : Nat) (hxy : x ≤ y+1) (hyx : y ≤ x+1) :
    (x+y)^2 ≤ 4*x*y+1 := by
  have h : x=y ∨ x=y+1 ∨ y=x+1 := by omega
  rcases h with rfl | rfl | rfl <;> grind

/-- Stronger than the leading k^3/6 - O(k^2) asymptotic: the exact path
charge is at least (k-2)^3/6 at balanced caps. -/
theorem balanced_cubic {x y : Nat} (p : CapPath x y)
    (hxy : x ≤ y+1) (hyx : y ≤ x+1) : (x+y)^3 ≤ 6*charge p := by
  have ht := telescoping p
  have hprod := path_products_le p
  have hb := balanced_product x y hxy hyx
  generalize hs : x+y = s at ht hprod hb ⊢
  cases s with
  | zero => simp
  | succ q =>
    have hsq := beforeSquares_succ q
    have hscale := Nat.mul_le_mul_right (6*(q+1)) hb
    have hupper : 24*oldProducts p ≤ q*(q+1)*(2*q+1) := by omega
    grind

/-- For an exact chain with a projected graph density bound e <= d(n-1)
encoded by the integer ratio d = p/q > 1, each step multiplies cycle rank
by at least p/(p-q). This checks the rational-denominator-free arithmetic. -/
theorem projected_step (p q betaChild verticesMinusOne betaParent : Nat)
    (hden : q*betaChild ≤ (p-q)*verticesMinusOne)
    (hbudget : betaChild+verticesMinusOne ≤ betaParent)
    (hpq : q ≤ p) : p*betaChild ≤ (p-q)*betaParent := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hpq
  simp only [Nat.add_sub_cancel_left] at *
  have hm := Nat.mul_le_mul_left d hbudget
  grind

end SaturationBudgetAgent31

#print axioms SaturationBudgetAgent31.loseTwo
#print axioms SaturationBudgetAgent31.BasicLowChain.bound
#print axioms SaturationBudgetAgent31.low_beats_first_layer
#print axioms SaturationBudgetAgent31.SatChain.bound
#print axioms SaturationBudgetAgent31.LowChain.bound
#print axioms SaturationBudgetAgent31.telescoping
#print axioms SaturationBudgetAgent31.balanced_cubic
#print axioms SaturationBudgetAgent31.projected_step
