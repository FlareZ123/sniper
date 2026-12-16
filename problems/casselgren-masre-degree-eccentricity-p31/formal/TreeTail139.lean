import Lean

/-! Algebraic core of the branching-prefix and path-tail optimization.
The graph transformations and real-power calculus are proved separately in
 the manuscript. These lemmas are universal, not bounded enumeration. -/
namespace TreeTail139

def increment (f : Nat → Int) (i : Nat) : Int := f (i+1)-f i

/-- Increasing increments give the arbitrary-width discrete convex inequality. -/
theorem convex_interval (f : Nat → Int) (a b k : Nat) (hab : a ≤ b)
    (hc : ∀ i j : Nat, i ≤ j → increment f i ≤ increment f j) :
    f (a+k)-f a ≤ f (b+k)-f b := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := hc (a+k) (b+k) (by omega)
    unfold increment at h
    change f (a+k+1)-f a ≤ f (b+k+1)-f b
    omega

/-- Translation of a discretely convex sequence is a Monge matrix. -/
theorem convex_monge (f : Nat → Int) (u d e : Nat)
    (hc : ∀ i j : Nat, i ≤ j → increment f i ≤ increment f j) :
    f (u+d)+f (u+e) ≤ f u+f (u+d+e) := by
  have h := convex_interval f u (u+e) d (by omega) hc
  rw [Nat.add_right_comm u e d] at h
  omega

/-- The selected leftmost minimizing columns of a Monge matrix are monotone. -/
theorem monge_leftmost (A : Nat → Nat → Int) (r₁ r₂ c₁ c₂ : Nat)
    (hr : r₁ < r₂)
    (hmonge : ∀ r s c d, r<s → c<d → A r c+A s d ≤ A r d+A s c)
    (_hmin₁ : ∀ c, A r₁ c₁ ≤ A r₁ c)
    (hmin₂ : ∀ c, A r₂ c₂ ≤ A r₂ c)
    (hleft : ∀ c, c<c₁ → A r₁ c₁ < A r₁ c) : c₁ ≤ c₂ := by
  by_cases h : c₁ ≤ c₂
  · exact h
  · have hlt : c₂<c₁ := by omega
    have ha := hmonge r₁ r₂ c₂ c₁ hr hlt
    have hb := hmin₂ c₁
    have hc := hleft c₂ hlt
    omega

/-- Two positive lengths on the decreasing-increment side cannot minimize. -/
theorem short_exchange (f : Nat → Int) (p x y : Nat)
    (hx : 0<x) (hxy : x≤y) (hy : y≤p)
    (hdec : ∀ i j, i<j → j≤p → increment f j < increment f i) :
    f (x-1)+f (y+1) < f x+f y := by
  have h := hdec (x-1) y (by omega) hy
  have hx' : x-1+1=x := by omega
  unfold increment at h
  rw [hx'] at h
  omega

/-- Positive lengths on the increasing-increment side must be balanced. -/
theorem long_exchange (f : Nat → Int) (p x y : Nat)
    (hx : p+1≤x) (hxy : x+2≤y)
    (hinc : ∀ i j, p+1≤i → i<j → increment f i < increment f j) :
    f (x+1)+f (y-1) < f x+f y := by
  have h := hinc x (y-1) hx (by omega)
  have hy : y-1+1=y := by omega
  unfold increment at h
  rw [hy] at h
  omega

/-- A local optimum cannot have two short positive lengths in either order. -/
theorem no_two_short (f : Nat → Int) (p H x y : Nat)
    (hp : p < H) (hx : 0<x) (hy : 0<y) (hxp : x≤p) (hyp : y≤p)
    (hdec : ∀ i j, i<j → j≤p → increment f j < increment f i)
    (hopt : ∀ u v, u≤H → v≤H → u+v=x+y → f x+f y≤f u+f v) : False := by
  by_cases h : x≤y
  · have hs := short_exchange f p x y hx h hyp hdec
    have ho := hopt (x-1) (y+1) (by omega) (by omega) (by omega)
    omega
  · have hs := short_exchange f p y x hy (by omega) hxp hdec
    have ho := hopt (x+1) (y-1) (by omega) (by omega) (by omega)
    omega

/-- Long coordinates of any local optimum differ by at most one. -/
theorem long_near_equal (f : Nat → Int) (p H x y : Nat)
    (hx : p+1≤x) (hy : p+1≤y) (hxh : x≤H) (hyh : y≤H)
    (hinc : ∀ i j, p+1≤i → i<j → increment f i < increment f j)
    (hopt : ∀ u v, u≤H → v≤H → u+v=x+y → f x+f y≤f u+f v) :
    x≤y+1 ∧ y≤x+1 := by
  constructor
  · by_cases h : x≤y+1
    · exact h
    · have hs := long_exchange f p y x hy (by omega) hinc
      have ho := hopt (x-1) (y+1) (by omega) (by omega) (by omega)
      omega
  · by_cases h : y≤x+1
    · exact h
    · have hs := long_exchange f p x y hx (by omega) hinc
      have ho := hopt (x+1) (y-1) (by omega) (by omega) (by omega)
      omega

/-- Sum of the first n depth-shift gains. -/
def gains (h : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => gains h n + h n

/-- If each step loses less than the degree-two fraction of its gain,
    transferring the entire nonempty path strictly improves the index.
    M and W are common-denominator leaf and degree-two weights. -/
theorem path_gain (h : Nat → Int) (M W : Int) (n : Nat)
    (hs : ∀ j, j<n → M*h (j+1) > (M-W)*h j) :
    M*h n+W*gains h n ≥ M*h 0 ∧
      (0<n → M*h n+W*gains h n > M*h 0) := by
  induction n with
  | zero => simp [gains]
  | succ n ih =>
    have hi := (ih (fun j hj => hs j (by omega))).1
    have ht := hs n (by omega)
    have he : (M-W)*h n + W*(gains h n+h n) = M*h n+W*gains h n := by grind
    change M*h (n+1)+W*(gains h n+h n) ≥ M*h 0 ∧
      (0<n+1 → M*h (n+1)+W*(gains h n+h n)>M*h 0)
    have ht' : M*h (n+1)+W*(gains h n+h n) > (M-W)*h n+W*(gains h n+h n) := by omega
    rw [he] at ht'
    omega

/-- Every doubling branching layer costs a factor two in width. -/
theorem width_doubling (k : Nat → Nat) (n : Nat)
    (h₀ : 1≤k 0) (hd : ∀ i, i<n → 2*k i ≤ k (i+1)) : 2^n≤k n := by
  induction n with
  | zero => simpa using h₀
  | succ n ih =>
    have h := ih (fun i hi => hd i (by omega))
    have h' := hd n (by omega)
    rw [Nat.pow_succ]
    omega

/-- Unconstrained center proxy: a root or root edge gives eccentricity upper
    bounds even when it does not remain the true center. -/
theorem rooted_ecc_bound (t u R p dist : Nat)
    (hu : u≤R) (hd : dist≤t+u+p) : dist≤(R+p)+t := by omega

/-- Adjacent negative-power degree differences use this universal square. -/
theorem quarter_bound (z M : Int) : 4*z*(M-z)≤M*M := by
  have h : 0≤(2*z-M)*(2*z-M) := by
    by_cases hz : 0≤2*z-M
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

/-- Weighted high-degree count in the width recurrence. -/
def highConvolution (h : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 2 * highConvolution h n + h n

/-- The excess over binary branching comes only from the weighted high-degree counts. -/
theorem width_excess (k h : Nat → Nat) (c n : Nat)
    (hr : ∀ i, i<n → k (i+1) ≤ 2*k i+c*h i) :
    k n ≤ 2^n*k 0+c*highConvolution h n := by
  induction n with
  | zero => simp [highConvolution]
  | succ n ih =>
    have hb := ih (fun i hi => hr i (by omega))
    have hd := hr n (by omega)
    have hb2 := Nat.mul_le_mul_left 2 hb
    have he : 2*(2^n*k 0+c*highConvolution h n)+c*h n =
        2^(n+1)*k 0+c*highConvolution h (n+1) := by
      simp only [Nat.pow_succ, highConvolution]
      grind
    rw [← he]
    omega

/-- Exact numerator of the strict minimum of A*z+B/z at B=A*l*l. -/
theorem leaf_optimum_gap (A z l : Int) :
    A*z*z+A*l*l-2*A*z*l = A*(z-l)*(z-l) := by grind

#print axioms convex_interval
#print axioms convex_monge
#print axioms monge_leftmost
#print axioms short_exchange
#print axioms long_exchange
#print axioms no_two_short
#print axioms long_near_equal
#print axioms path_gain
#print axioms width_doubling
#print axioms rooted_ecc_bound
#print axioms quarter_bound
#print axioms width_excess
#print axioms leaf_optimum_gap
end TreeTail139
