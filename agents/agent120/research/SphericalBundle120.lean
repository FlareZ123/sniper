import Std
set_option autoImplicit false

namespace SphericalBundle120

/-- Cell-count split in the symmetric box construction. If H=(d+1)q+r
    is half the required count, allocate q+1 cells to d positive faces
    and q+r-d to the remaining positive face. -/
theorem symmetric_face_counts (d q r : Nat) (hq : d < q) (hr : r ≤ d) :
    0 < q + r - d ∧
    q + r - d ≤ q + 1 ∧
    (q + r - d) + d * (q + 1) = (d + 1) * q + r := by
  constructor
  · omega
  constructor
  · omega
  · simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    omega

/-- A list of weights at least u has total weight at least u times
    its length. -/
theorem sum_lower (u : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, u ≤ x) : xs.length * u ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : u ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, u ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- If all preceding levels in a dyadic band have weight >=u,
    the last has weight <2u, and the shell bound is c*w, then
    the preceding count is <2c; the whole band has at most 2c levels.
    This is an exact integer consequence of the actual cumulative shell
    inequality; it does not assume a geometric ratio between successive
    individual levels. -/
theorem dyadic_band_occupancy (u c w : Nat) (prior : List Nat)
    (_hu : 0 < u) (hc : 0 < c)
    (hlower : ∀ x ∈ prior, u ≤ x)
    (hupper : w < 2*u) (hshell : prior.sum ≤ c*w) :
    prior.length + 1 ≤ 2*c := by
  have hh : c*w < c*(2*u) := Nat.mul_lt_mul_of_pos_left hupper hc
  have h := sum_lower u prior hlower
  have hprod : prior.length*u < (2*c)*u := by
    calc
      prior.length*u ≤ prior.sum := h
      _ ≤ c*w := hshell
      _ < c*(2*u) := hh
      _ = (2*c)*u := by ac_rfl
  have hlen : prior.length < 2*c := Nat.lt_of_mul_lt_mul_right hprod
  omega

/-- Summing h dyadic subband occupancies gives <=2*c*h. -/
theorem grouped_band_occupancy (c : Nat) (counts : List Nat)
    (h : ∀ x ∈ counts, x ≤ 2*c) :
    counts.sum ≤ (2*c)*counts.length := by
  induction counts with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 2*c := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.mul_one]
    omega

def cells (A B M r : Nat) : Nat := A * B * M^(r+1)

theorem weight_capacity (A B M r w : Nat) (hw : w ≤ M^(r+1)) :
    A*B*w ≤ cells A B M r := by
  exact Nat.mul_le_mul_left (A*B) hw

/-- Integer-scale geometric bands: skipping empty bands only increases
    the available number of cells by at least the factor M. -/
theorem cells_growth (A B M s r : Nat) (hm : 1 ≤ M) (hs : s < r) :
    cells A B M s * M ≤ cells A B M r := by
  have he : s+2 ≤ r+1 := by omega
  have hp : M^(s+2) ≤ M^(r+1) := Nat.pow_le_pow_right (by omega) he
  unfold cells
  calc
    A*B*M^(s+1)*M = A*B*M^(s+2) := by
      rw [Nat.pow_succ M (s+1), Nat.mul_assoc]
    _ ≤ A*B*M^(r+1) := Nat.mul_le_mul_left (A*B) hp

/-- The prior level has at most 2 B K_s points. If D is an integer
    upper bound on the inverse-dth-power normalized separation constant,
    then a growth factor M >= 2 A D B absorbs the prescribed set. -/
theorem transfer_capacity (A B D M s r N : Nat)
    (hm : 1 ≤ M) (hs : s < r) (hratio : 2*A*D*B ≤ M)
    (hN : N ≤ 2*B*cells A B M s) :
    A*D*N ≤ cells A B M r := by
  calc
    A*D*N ≤ A*D*(2*B*cells A B M s) :=
      Nat.mul_le_mul_left (A*D) hN
    _ = cells A B M s * (2*A*D*B) := by ac_rfl
    _ ≤ cells A B M s * M := Nat.mul_le_mul_left _ hratio
    _ ≤ cells A B M r := cells_growth A B M s r hm hs

/-- At every level of band r, w=t^d >= M^r. The exact cardinality
    bound is 2*A*B^2*M*w, independent of the number of bands. -/
theorem level_cardinality (A B M r w N : Nat)
    (hw : M^r ≤ w) (hN : N ≤ 2*B*cells A B M r) :
    N ≤ 2*A*B^2*M*w := by
  calc
    N ≤ 2*B*cells A B M r := hN
    _ = 2*A*B^2*M*M^r := by
      unfold cells
      rw [Nat.pow_succ M r, Nat.pow_succ B 1, Nat.pow_one]
      ac_rfl
    _ ≤ 2*A*B^2*M*w := Nat.mul_le_mul_left _ hw


/-- The exponential band ratio eventually dominates its linear occupancy
    bound. The elementary quadratic bound suffices for existence. -/
theorem power_two_square (k : Nat) : (k+4)*(k+4) ≤ 2^(k+4) := by
  induction k with
  | zero => decide
  | succ k ih =>
    let n := k+4
    have hn : 4 ≤ n := by omega
    have hn4 : 4*n ≤ n*n := Nat.mul_le_mul_right n hn
    have hstep : (n+1)*(n+1) ≤ 2*(n*n) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega
    calc
      (k+1+4)*(k+1+4) = (n+1)*(n+1) := by simp [n, Nat.add_comm, Nat.add_left_comm]
      _ ≤ 2*(n*n) := hstep
      _ ≤ 2*2^n := Nat.mul_le_mul_left 2 ih
      _ = 2^(k+1+4) := by
        change 2*2^n = 2^(n+1)
        rw [Nat.pow_succ 2 n, Nat.mul_comm 2 (2^n)]

theorem band_ratio_exists (A D c : Nat) :
    ∃ h : Nat, 0 < h ∧ 2*A*D*(2*c*h) ≤ 2^h := by
  let a := 4*A*D*c
  refine ⟨a+4, by omega, ?_⟩
  calc
    2*A*D*(2*c*(a+4)) = (2*2)*A*D*c*(a+4) := by ac_rfl
    _ = a*(a+4) := by rfl
    _ ≤ (a+4)*(a+4) := Nat.mul_le_mul_right _ (by omega)
    _ ≤ 2^(a+4) := power_two_square a

end SphericalBundle120

#print axioms SphericalBundle120.symmetric_face_counts
#print axioms SphericalBundle120.dyadic_band_occupancy
#print axioms SphericalBundle120.grouped_band_occupancy
#print axioms SphericalBundle120.cells_growth
#print axioms SphericalBundle120.transfer_capacity
#print axioms SphericalBundle120.level_cardinality
#print axioms SphericalBundle120.band_ratio_exists
