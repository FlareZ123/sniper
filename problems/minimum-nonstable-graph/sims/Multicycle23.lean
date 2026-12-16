import Lean

/-! Finite algebraic identities for the independent suppressed-kernel proof.
    These do not assert that the C++ traversal or a complex-root theorem is
    kernel checked. The coefficient arithmetic uses natural and integer rings. -/
namespace Multicycle23

-- A finite polynomial evaluated in Nat suffices for the multiplicative identities.
structure Pair where
  a : Nat
  b : Nat
  deriving DecidableEq

def Pair.mul (p q : Pair) : Pair := ⟨p.a*q.a, p.b*q.b⟩
def Pair.total (p : Pair) : Nat := p.a+p.b

def child (p q : Pair) : Pair := ⟨p.a*q.total, p.b*q.a⟩

theorem child_formula (a b c d : Nat) :
    child ⟨a,b⟩ ⟨c,d⟩ = ⟨a*c+a*d,b*c⟩ := by
  simp [child, Pair.total, Nat.mul_add]

theorem child_comm (p q r : Pair) : child (child p q) r = child (child p r) q := by
  cases p; cases q; cases r
  simp [child, Pair.total, Nat.mul_left_comm, Nat.mul_comm]

theorem group_mul_assoc (p q r : Pair) : (p.mul q).mul r = p.mul (q.mul r) := by
  cases p; cases q; cases r
  simp [Pair.mul, Nat.mul_assoc]

structure Mat where
  m00 : Nat
  m01 : Nat
  m10 : Nat
  m11 : Nat
  deriving DecidableEq

def direct : Mat := ⟨1,1,1,0⟩
def append (m : Mat) (p : Pair) : Mat :=
  ⟨m.m00*p.a+m.m01*p.b,m.m00*p.a,m.m10*p.a+m.m11*p.b,m.m10*p.a⟩
def tr (m : Mat) : Mat := ⟨m.m00,m.m10,m.m01,m.m11⟩
def par (m n : Mat) : Mat := ⟨m.m00*n.m00,m.m01*n.m01,m.m10*n.m10,m.m11*n.m11⟩
def loopWeight (m : Mat) : Pair := ⟨m.m00,m.m11⟩

theorem one_internal_site (a b : Nat) : append direct ⟨a,b⟩ = ⟨a+b,a,a,a⟩ := by
  simp [append, direct]

theorem two_internal_sites (a b c d : Nat) :
    append (append direct ⟨a,b⟩) ⟨c,d⟩ =
      ⟨a*c+b*c+a*d,a*c+b*c,a*c+a*d,a*c⟩ := by
  simp [append, direct, Nat.add_mul]

theorem reverse_two_sites (p q : Pair) :
    tr (append (append direct p) q) = append (append direct q) p := by
  cases p; cases q
  simp [append, direct, tr, Nat.mul_add, Nat.mul_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem transpose_parallel (m n : Mat) : tr (par m n) = par (tr m) (tr n) := by rfl

theorem parallel_associative (m n o : Mat) : par (par m n) o = par m (par n o) := by
  cases m; cases n; cases o
  simp [par, Nat.mul_assoc]

theorem loops_parallel (m n : Mat) : loopWeight (par m n) = (loopWeight m).mul (loopWeight n) := by rfl

theorem double_direct_impossible (a b : Nat) :
    par direct (append direct ⟨a,b⟩) = ⟨a+b,a,a,0⟩ := by simp [par, direct, append]

-- The degree cap follows from 3b <= 2e, e = b+r-1.
theorem branch_bound (b e r : Nat) (hr : 2 ≤ r) (he : e+1=b+r) (hd : 3*b ≤ 2*e) :
    b ≤ 2*(r-1) := by omega

-- Minimal simple expansion is b+2L+sum(max(0,kij-1)); local operations
-- change the components by the following exact nonnegative amounts.
def excess (k : Nat) : Nat := k-1

theorem subdivide_single (b l s : Nat) : b+2*l+s ≤ (b+1)+2*l+s := by omega

theorem subdivide_parallel (b l s k : Nat) (hk : 2 ≤ k) :
    b+2*l+s+excess k = (b+1)+2*l+s+excess (k-1) := by
  simp [excess]; omega

theorem subdivide_loop (b l s : Nat) (hl : 1 ≤ l) :
    b+2*l+s = (b+1)+2*(l-1)+s+excess 2 := by
  simp [excess]; omega

theorem add_parallel_monotone (k : Nat) : excess k ≤ excess (k+1) := by simp [excess]

theorem add_pendant_loop (b l s : Nat) : b+2*l+s+3 = (b+1)+2*(l+1)+s := by omega

-- Integer dyadic interval bounds. The algebra of normalization, quotient
-- and product is recorded separately from the analytic Schur theorem.
structure ZInterval where
  lo : Int
  hi : Int

def contains (x : Int) (a : ZInterval) : Prop := a.lo ≤ x ∧ x ≤ a.hi

def difference (a b : ZInterval) : ZInterval := ⟨a.lo-b.hi,a.hi-b.lo⟩

theorem sub_enclosure (a b : ZInterval) (x y : Int)
    (hx : contains x a) (hy : contains y b) : contains (x-y) (difference a b) := by
  simp [contains, difference] at *; omega

-- A strict interval bound on absolute values is sound if each interval is
-- entirely contained in one sign half-line or a symmetric box.
theorem abs_positive_separation (a b L H : Int)
    (ha : L ≤ a) (hb1 : -H ≤ b) (hb2 : b ≤ H) (h : H < L) :
    b < a ∧ -b < a := by omega

theorem abs_negative_separation (a b L H : Int)
    (ha : a ≤ -L) (hb1 : -H ≤ b) (hb2 : b ≤ H) (h : H < L) :
    b < -a ∧ -b < -a := by omega

theorem floor2_bound (x : Int) : 2*(x/2) ≤ x ∧ x < 2*(x/2+1) := by omega

theorem ceil2_bound (x : Int) : x ≤ 2*(-((-x)/2)) ∧ 2*(-((-x)/2)-1) < x := by omega

-- Cayley and Schur polynomial coefficient recombination: when a row is
-- split into a forward and a reversed term, the numerator equals a times
-- the normalized recurrence after clearing denominators.
theorem schur_cross_identity (a b c d : Int) :
    a*c-b*d = a*c+(-b)*d := by simp [Int.sub_eq_add_neg, Int.neg_mul]

theorem schur_common_scale (s a b c d : Int) :
    (s*a)*(s*c)-(s*b)*(s*d) = s*s*(a*c-b*d) := by
  rw [Int.mul_sub]; congr 1 <;> ac_rfl

-- A finite product partition may be grouped by its first bit; prove the
-- distributive two-case identity used by the endpoint sum induction.
theorem two_case_partition (a b c d : Nat) :
    a*(c+d)+b*(c+d) = (a+b)*c+(a+b)*d := by
  simp [Nat.mul_add, Nat.add_mul, Nat.add_assoc, Nat.add_left_comm]

end Multicycle23
