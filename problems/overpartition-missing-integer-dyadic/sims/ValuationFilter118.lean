import Std
namespace ValuationFilter118

-- The congruence a*b=-u^2 (mod M), with u a unit, makes the
-- selector a=+/-u invariant under swapping the factors.
theorem swap_pos (a b u M t r i w : Int)
    (hp : a*b+u*u=M*t) (ha : a=u+M*r) (hu : i*u+M*w=1) :
    ∃ z, b+u=M*z := by
  refine ⟨i*(t-r*b)+w*(b+u), ?_⟩
  have he : u*(b+u)=M*(t-r*b) := by grind
  calc
    b+u = (i*u+M*w)*(b+u) := by rw [hu]; omega
    _ = i*(u*(b+u))+M*(w*(b+u)) := by grind
    _ = M*(i*(t-r*b)+w*(b+u)) := by rw [he]; grind

theorem swap_neg (a b u M t r i w : Int)
    (hp : a*b+u*u=M*t) (ha : a= -u+M*r) (hu : i*u+M*w=1) :
    ∃ z, b-u=M*z := by
  refine ⟨i*(r*b-t)+w*(b-u), ?_⟩
  have he : u*(b-u)=M*(r*b-t) := by grind
  calc
    b-u = (i*u+M*w)*(b-u) := by rw [hu]; omega
    _ = i*(u*(b-u))+M*(w*(b-u)) := by grind
    _ = M*(i*(r*b-t)+w*(b-u)) := by rw [he]; grind

-- The negative sign of the selector on the G-chart is impossible:
-- 2a+u is 2 mod 4, while M is a multiple of 4.
theorem no_negative_chart (a u M A U V r : Int)
    (ha : a=2*A+1) (hu : u=4*U) (hM : M=4*V) :
    2*a+u ≠ M*r := by
  intro h
  have he : M*r=4*(V*r) := by grind
  omega

theorem chart_selector (a u M A U V : Int)
    (ha : a=2*A+1) (hu : u=4*U) (hM : M=4*V) :
    ((∃ r, a-(a+u)=M*r) ∨ (∃ r, a+(a+u)=M*r)) ↔
    (∃ r, u=M*r) := by
  constructor
  · intro h
    rcases h with ⟨r, hr⟩ | ⟨r, hr⟩
    · refine ⟨-r, ?_⟩; grind
    · exact False.elim (no_negative_chart a u M A U V r ha hu hM (by omega))
  · intro h
    obtain ⟨r, hr⟩ := h
    exact Or.inl ⟨-r, by grind⟩

-- If a is a unit modulo D, divisibility of a*b by D is precisely
-- divisibility of b. Used with D=2^(2j), a odd.
theorem scale_divisibility (a b D M v i w : Int)
    (hp : a*b=D*(M-v*v)) (ha : i*a+D*w=1) :
    ∃ z, b=D*z ∧ a*z=M-v*v := by
  let z := i*(M-v*v)+w*b
  have hb : b=D*z := by
    dsimp [z]
    calc
      b = (i*a+D*w)*b := by rw [ha]; omega
      _ = i*(a*b)+D*(w*b) := by grind
      _ = D*(i*(M-v*v)+w*b) := by rw [hp]; grind
  refine ⟨z,hb,?_⟩
  dsimp [z]
  calc
    a*(i*(M-v*v)+w*b) = i*a*(M-v*v)+w*(a*b) := by grind
    _ = (i*a+D*w)*(M-v*v) := by rw [hp]; grind
    _ = M-v*v := by rw [ha]; omega

-- Odd v cannot equal the even boundary A*z.
theorem no_boundary (v A z V B : Int) (hv : v=2*V+1) (hA : A=2*B) :
    v ≠ A*z := by
  intro h
  have he : A*z=2*(B*z) := by grind
  omega

-- Complete periods of length 2z remove an even number of roots
-- if either the number of roots or the number of periods is even.
theorem even_periods (r s : Int) (h : (∃ x, r=2*x) ∨ (∃ y, s=2*y)) :
    ∃ z, r*s=2*z := by
  rcases h with ⟨x,hx⟩ | ⟨y,hy⟩
  · exact ⟨x*s, by grind⟩
  · exact ⟨r*y, by grind⟩

-- A finite list of adjacent potential differences telescopes.
def diffs (f : Nat → Int) (a : Nat) : Nat → Int
  | 0 => 0
  | k+1 => f (a+k+1)-f (a+k)+diffs f a k

theorem diffs_telescope (f : Nat → Int) (a k : Nat) :
    diffs f a k=f (a+k)-f a := by
  induction k with
  | zero => simp [diffs]
  | succ k ih =>
    simp only [diffs,ih]
    have he : a+(k+1)=a+k+1 := by omega
    rw [he]
    omega

-- Once n<=4j-2, every positive odd z lies above the threshold.
theorem cutoff_trivial (v X A z : Int) (hv : v<X) (hX : X<=A)
    (hA : 0<=A) (hz : 1<=z) : v<A*z := by
  have hm := Int.mul_le_mul_of_nonneg_left hz hA
  omega

#print axioms swap_pos
#print axioms swap_neg
#print axioms no_negative_chart
#print axioms chart_selector
#print axioms scale_divisibility
#print axioms no_boundary
#print axioms even_periods
#print axioms diffs_telescope
#print axioms cutoff_trivial
end ValuationFilter118
