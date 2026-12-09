import Std

/-! Arithmetic and induction cores of the all-rank normalized Frobenius
q-difference recurrence. Analytic q-series, algebraic counting, and
p-adic convergence are justified in the accompanying manuscript, not assumed
as Lean axioms. -/
namespace FrobeniusPeriodic106

-- All-rank identity, with L = d*r-1 and r*D=d*M. The left side is
-- d*L times the coefficient of m after quadratic normalization.
theorem slopeNumerator (d r L D M a j u v k : Int)
    (hL : L = d*r-1) (hD : r*D=d*M)
    (hu : u=d*a-r*j) (hk : k=D-j-d*v) :
    L*u+r*k=d*(r*(u-v)+M-a) := by
  subst k
  calc
    L*u+r*(D-j-d*v) = d*r*u-u+r*D-r*j-d*r*v := by rw [hL]; grind
    _ = d*r*u-(d*a-r*j)+d*M-r*j-d*r*v := by rw [← hu, hD]
    _ = d*(r*(u-v)+M-a) := by grind

-- Zero slope is precisely the unique maximal shift and the top degree of
-- the Euler product. All remaining monomials have slope at least 1/L.
theorem slope_nonnegative (r M a u v : Int)
    (hr : 1 ≤ r) (ha : a ≤ M) (hv : v ≤ u) :
    0 ≤ r*(u-v)+M-a := by
  have h := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ u-v)
  omega

theorem slope_zero_iff (r M a u v : Int)
    (hr : 1 ≤ r) (ha : a ≤ M) (hv : v ≤ u) :
    r*(u-v)+M-a=0 ↔ a=M ∧ v=u := by
  constructor
  · intro h
    have h1 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ u-v)
    have h2 := Int.mul_nonneg (by omega : 0 ≤ r-1) (by omega : 0 ≤ u-v)
    grind
  · rintro ⟨rfl,rfl⟩
    simp

theorem off_slope_positive (r M a u v : Int)
    (hr : 1 ≤ r) (ha : a ≤ M) (hv : v ≤ u)
    (hn : a ≠ M ∨ v ≠ u) :
    1 ≤ r*(u-v)+M-a := by
  have h0 := slope_nonnegative r M a u v hr ha hv
  have h1 := slope_zero_iff r M a u v hr ha hv
  omega

-- On the edge the offset is a whole number of periods.
theorem edge_offset (d r L D M h t j u k : Int)
    (hL : L=d*r-1) (hD : D=d+M-1) (hM : r*D=d*M)
    (ht : t=M-1-h) (hj : j=d+t) (hu : u=d*M-r*j)
    (hk : k=D-j-d*u) : u=r*h ∧ k= -L*h := by
  have hj' : j=D-h := by omega
  have hu' : u=r*h := by rw [hj'] at hu; grind
  constructor
  · exact hu'
  · rw [hj',hu'] at hk
    rw [hL]
    grind

-- Difference of the edge intercept from the h=0 term, scaled by 2*d*L.
-- This is exactly d*L*h*(h-1), so the coefficient is a Gaussian binomial
-- times (-1)^h q^(h choose 2), with no asymptotic approximation.
theorem edge_intercept (r d L M D h t j u k : Int)
    (hd : d=r+2) (hL : L=d*r-1) (hM : 2*M=r*(r+1))
    (hD : D=d+M-1) (ht : t=M-1-h) (hj : j=D-h)
    (hu : u=r*h) (hk : k= -L*h) :
    d*L*(t*(t+1)+u*(u-1)-M*(M-1))
      -r*L*(j*(j-1)-D*(D-1))+2*L*u*k+r*k*k+((2-r)*d-r)*k
      = d*L*h*(h-1) := by
  subst t j u k D L d
  grind

-- r^2/(2L) = r/(2d)+r/(2dL), with denominators cleared.
theorem quadratic_coefficient (d r L : Int) (hL : L=d*r-1) :
    d*r*r=r*L+r := by rw [hL]; grind

-- The linear correction is -(M-1)/L, not merely an unspecified O(n).
theorem linear_coefficient (d r L M : Int)
    (hd : d=r+2) (hL : L=d*r-1) (hM : 2*M=r*(r+1)) :
    (2-r)*d-r-r*L = -2*d*(M-1) := by
  subst d L
  grind

-- Positive offsets in the recurrence cannot attain the weighted global
-- minimum. If the slope and the initial margin dominate the quadratic
-- penalty, the same is true at every later index.
theorem positive_shift_penalty (m T k e delta c : Int)
    (hm : T ≤ m) (hs : 2*e*k ≤ delta)
    (hT : e*(2*T*k+k*k)<delta*T+c) :
    e*(m+k)*(m+k)-e*m*m<delta*m+c := by
  have h := Int.mul_nonneg (by omega : 0 ≤ m-T)
    (by omega : 0 ≤ delta-2*e*k)
  grind

-- Negative edge shifts strictly reduce a quadratic penalty on Nat indices.
theorem negative_shift_penalty (m n e : Int)
    (hn : 0 ≤ n) (hm : n < m) (he : 0 < e) :
    e*n*n < e*m*m := by
  have h := Int.mul_pos (by omega : 0 < m-n) (by omega : 0 < m+n)
  have h' := Int.mul_pos he h
  grind

-- A finite minimum argument, valid for any integer-scaled penalty. The
-- manuscript supplies the minimum (linear lower bound + quadratic penalty)
-- and the recurrence gives the strictly smaller successor on the tail.
theorem minimum_prefix (v penalty : Nat → Int) (T : Nat) (B : Int)
    (hmin : ∃ m, ∀ n, v m+penalty m ≤ v n+penalty n)
    (hbase : ∀ n<T, B ≤ v n) (hp : ∀ n, 0 ≤ penalty n)
    (hstep : ∀ m≥T, ∃ n, v n+penalty n < v m+penalty m) :
    ∀ n, B ≤ v n+penalty n := by
  obtain ⟨m,hm⟩ := hmin
  have hmT : m<T := by
    by_cases h : m<T
    · exact h
    · exfalso
      obtain ⟨n,hs⟩ := hstep m (by omega)
      have h := hm n
      omega
  intro n
  have h := hm n
  have hb := hbase m hmT
  have h0 := hp m
  omega

-- After factoring (1-S) from the edge polynomial, let y_t=x_t-x_(t-1).
-- The ultrametric inequality says either the error term gives the bound or
-- a previous y contributes a cost of at least h*unit. This is the complete
-- induction on t, in integer-scaled valuations.
theorem difference_bound (w : Nat → Int) (t0 : Nat) (unit K : Int)
    (hbase : ∀ t : Nat, t<t0 → (t:Int)*unit-K ≤ w t)
    (hrec : ∀ t : Nat, t≥t0 → (t:Int)*unit-K ≤ w t ∨
      ∃ h : Nat, 1 ≤ h ∧ h ≤ t ∧ w (t-h)+(h:Int)*unit ≤ w t) :
    ∀ t : Nat, (t:Int)*unit-K ≤ w t := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t<t0
    · exact hbase t h
    · rcases hrec t (by omega) with ht | ⟨h,hh,ht,hw⟩
      · exact ht
      · have hb := ih (t-h) (by omega)
        have hc : ((t-h:Nat):Int)=(t:Int)-(h:Int) := by omega
        rw [hc] at hb
        grind

-- The normalized error estimate preserves the current valuation as soon as
-- it is strictly below the Cauchy-tail threshold. The analytic proof gives
-- the usual ultrametric equality when two summands have distinct valuations.
theorem certificate_threshold (v bound err : Int)
    (hv : v < bound) (he : bound ≤ err) : v < err := by omega

theorem sign_edge (r d L h : Int) (hL : L=d*r-1) :
    (r*h+(r-1)*(-L*h))%2=h%2 := by
  subst L
  have hr : r%2=0 ∨ r%2=1 := by omega
  rcases hr with hr|hr
  · have H : r=2*(r/2) := by omega
    have E : r*h+(r-1)*(-(d*r-1)*h) = h + 2*((r-1)*h - d*(r/2)*(r-1)*h) := by grind
    rw [E]
    omega
  · have H : r=2*(r/2)+1 := by omega
    have E : r*h+(r-1)*(-(d*r-1)*h) = h + 2*((r-1)*h-d*r*(r/2)*h) := by grind
    rw [E]
    omega

#print axioms sign_edge
#print axioms slopeNumerator
#print axioms slope_nonnegative
#print axioms slope_zero_iff
#print axioms off_slope_positive
#print axioms edge_offset
#print axioms edge_intercept
#print axioms quadratic_coefficient
#print axioms linear_coefficient
#print axioms positive_shift_penalty
#print axioms negative_shift_penalty
#print axioms minimum_prefix
#print axioms difference_bound
#print axioms certificate_threshold
end FrobeniusPeriodic106
