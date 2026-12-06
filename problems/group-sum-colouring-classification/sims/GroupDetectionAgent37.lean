import Std

namespace GroupDetectionAgent37

-- The arithmetic consequence of two opposite imbalanced connected blocks.
theorem block_lower (D j x y e : Nat) (hD : 3 ≤ D)
    (hxy : y = x + j) (hconn : x + y ≤ e + 1) (hdeg : e ≤ D*x) :
    j ≤ (D-2)*x + 1 := by
  have h : D = (D-2)+2 := by omega
  calc
    j ≤ D*x+1-(2*x) := by omega
    _ = (D-2)*x+1 := by rw [h] at *; simp [Nat.add_mul]; omega

-- For an unbalanced bipartite graph of minimum degree two, the degree
-- capacity forces two copies of the part imbalance into excess capacity.
theorem degree_two_lower (D j x y e : Nat) (hD : 3 ≤ D)
    (hxy : y = x + j) (hmin : 2*y ≤ e) (hmax : e ≤ D*x) :
    2*j ≤ (D-2)*x := by
  have h : D = (D-2)+2 := by omega
  rw [h, Nat.add_mul] at hmax
  omega

-- Complete bipartite K_{2,j+2} transfer coefficient cannot vanish.
theorem complete_two_nonzero (h m : Nat) (hm : 1 ≤ m) :
    2*m*h + 1 ≠ 2^m := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k+1 := ⟨m-1, by omega⟩
  rw [Nat.pow_succ, Nat.mul_assoc]
  omega

-- Normalized D=6 polynomial. Certificates use integer identities rather
-- than any approximate root computations.
def q6 (j h : Int) := 2*h^2 - 9*h*j - 46*h + 84*j - 35

-- The exact decomposition at h=j² and j=7+t.
theorem q6_base (t : Int) :
    q6 (7+t) ((7+t)^2) = 2*t^4 + 47*t^3 + 353*t^2 + 861*t + 14 := by
  grind [q6]

-- Monotonicity expansion from h=j².
theorem q6_increment (j u : Int) :
    q6 j (j^2+u) = q6 j (j^2) + u*(4*j^2-9*j-46) + 2*u^2 := by
  grind [q6]

theorem q6_slope (t : Int) :
    4*(7+t)^2-9*(7+t)-46 = 4*t^2+47*t+87 := by
  grind

theorem q6_positive (j h : Int) (hj : 7 ≤ j) (hh : j^2 ≤ h) : 0 < q6 j h := by
  let t := j-7
  have ht : 0 ≤ t := by omega
  have hbase := q6_base t
  have heq : j = 7+t := by omega
  have hbasepos : 0 < q6 j (j^2) := by
    rw [heq, hbase]
    have h2 := Int.pow_nonneg (m:=2) ht
    have h3 := Int.pow_nonneg (m:=3) ht
    have h4 := Int.pow_nonneg (m:=4) ht
    omega
  have hslope := q6_slope t
  have hslopepos : 0 ≤ 4*j^2-9*j-46 := by
    rw [heq, hslope]
    have h2 := Int.pow_nonneg (m:=2) ht
    omega
  let u := h-j^2
  have hu : 0 ≤ u := by omega
  have hheq : h = j^2+u := by omega
  have hmul := Int.mul_nonneg hu hslopepos
  have hu2 := Int.pow_nonneg (m:=2) hu
  rw [hheq, q6_increment]
  omega

theorem q6_j5_nonzero (h k : Int) (hk : 1 ≤ k) (hh : h = 25*k) : q6 5 h ≠ 0 := by
  by_cases hk1 : k = 1
  · subst k; subst h; decide
  · have hh50 : 50 ≤ h := by omega
    let t := h-50
    have ht : 0 ≤ t := by omega
    have heq : h = 50+t := by omega
    have hp : q6 5 (50+t) = 2*t^2+109*t+835 := by grind [q6]
    rw [heq, hp]
    have h2 := Int.pow_nonneg (m:=2) ht
    omega

theorem q5_j5_positive (h : Int) (hh : 25 ≤ h) : 0 < 26*h^2-297*h+783 := by
  let t := h-25
  have ht : 0 ≤ t := by omega
  have heq : h = 25+t := by omega
  have hp : 26*(25+t)^2-297*(25+t)+783 = 26*t^2+1003*t+9608 := by grind
  rw [heq, hp]
  have h2 := Int.pow_nonneg (m:=2) ht
  omega

#print axioms block_lower
#print axioms degree_two_lower
#print axioms complete_two_nonzero
#print axioms q6_positive
#print axioms q6_j5_nonzero
#print axioms q5_j5_positive

end GroupDetectionAgent37
