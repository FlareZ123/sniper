import Std

namespace RankThree139

/-- A path is specified by its starting vertex and subsequent vertices. -/
def cost (w : Nat → Nat → Int) : Nat → List Nat → Int
  | _, [] => 0
  | u, v :: vs => w u v + cost w v vs

def endpoint : Nat → List Nat → Nat
  | u, [] => u
  | _, v :: vs => endpoint v vs

def reduced (w : Nat → Nat → Int) (d : Nat → Int) (u v : Nat) : Int :=
  w u v + d u - d v

theorem reduced_cost_nonnegative (w : Nat → Nat → Int) (d : Nat → Int)
    (u v : Nat) (h : d v ≤ d u + w u v) : 0 ≤ reduced w d u v := by
  unfold reduced
  omega

theorem telescope (w : Nat → Nat → Int) (d : Nat → Int) (u : Nat) (vs : List Nat) :
    cost (reduced w d) u vs = cost w u vs + d u - d (endpoint u vs) := by
  induction vs generalizing u with
  | nil => simp [cost, endpoint]
  | cons v vs ih =>
    simp only [cost, endpoint, reduced, ih]
    omega

theorem path_nonnegative (w : Nat → Nat → Int) (u : Nat) (vs : List Nat)
    (h : ∀ a b, 0 ≤ w a b) : 0 ≤ cost w u vs := by
  induction vs generalizing u with
  | nil => simp [cost]
  | cons v vs ih =>
    have h1 := h u v
    have h2 := ih v
    simp only [cost]
    omega

theorem boundary_minimum_nonnegative (w : Nat → Nat → Int) (u v : Nat)
    (r d : Int) (minpath : List Nat) (hend : endpoint u minpath = v)
    (hmin : cost w u minpath = d)
    (hall : ∀ p : List Nat, endpoint u p = v → 0 ≤ r + cost w u p) :
    0 ≤ r + d := by
  have h := hall minpath hend
  omega

theorem decomposition (w : Nat → Nat → Int) (d : Nat → Int) (u : Nat)
    (vs : List Nat) (r : Int) (hstart : d u = 0) :
    r + cost w u vs = (r + d (endpoint u vs)) + cost (reduced w d) u vs := by
  rw [telescope, hstart]
  omega

/-- A finite family of lower and upper constraints has a feasible shear
    once every lower bound is at most every upper bound. We use an explicit
    candidate maximal lower bound rather than assuming a dense coefficient ring. -/
theorem shear_nonnegative (a b : Int) (t : Int)
    (ha : a = 0 ∨ a = 1) (hd : b = 0 ∨ b = 1) (c : Int)
    (hEq : a = b → 0 ≤ c)
    (hUp : a = 0 → b = 1 → t ≤ c)
    (hDown : a = 1 → b = 0 → -c ≤ t) :
    0 ≤ c + t * (a-b) := by
  rcases ha with ha | ha <;> rcases hd with hd | hd <;> subst a <;> subst b
  · simpa using hEq rfl
  · have h := hUp rfl rfl
    simp
    omega
  · have h := hDown rfl rfl
    simp
    omega
  · simpa using hEq rfl

/-- A bounded-below quadratic in one count with nonnegative mixed
    contributions cannot decrease after a sufficiently large threshold. -/
theorem monotone_after_threshold (q l mix n : Int)
    (hq : 0 ≤ q) (hm : 0 ≤ mix) (hn : 0 ≤ q*(2*n+1)+l) :
    q*n*n + l*n + mix*n ≤ q*(n+1)*(n+1) + l*(n+1) + mix*(n+1) := by
  have h1 : q*(n+1)*(n+1) = q*n*n + q*n + q*n + q := by
    simp [Int.mul_add, Int.add_mul, Int.mul_one]
    omega
  have h2 : q*(2*n+1) = q*n + q*n + q := by
    rw [show (2:Int)*n = n+n by omega, Int.mul_add, Int.mul_add, Int.mul_one]
  have h3 : l*(n+1) = l*n+l := by simp [Int.mul_add]
  have h4 : mix*(n+1) = mix*n+mix := by simp [Int.mul_add]
  rw [h2] at hn
  rw [h1,h3,h4]
  omega

#print axioms reduced_cost_nonnegative
#print axioms telescope
#print axioms path_nonnegative
#print axioms boundary_minimum_nonnegative
#print axioms decomposition
#print axioms shear_nonnegative
#print axioms monotone_after_threshold

end RankThree139
