import Std

namespace CycleSpiderDominance46

-- At a fixed arm count, the geometric envelope decreases with the
-- total length of the other arms. This is its discrete step.
theorem geom_step (s : Nat) : 11 + 2 * (s + 1) ≤ 2 * (11 + 2 * s) := by omega

theorem count_step (k : Nat) (hk : 2 ≤ k) :
    (k + 1) * (9 + 2 * (k + 1)) ≤ 2 * (k * (9 + 2 * k)) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem arm_count_bound (k : Nat) (hk : 2 ≤ k) :
    k * (9 + 2 * k) ≤ 13 * 2 ^ (k - 1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k < 2
    · have h2 : k = 1 := by omega
      subst k
      decide
    · have hk2 : 2 ≤ k := by omega
      have h1 := ih hk2
      have hstep := count_step k hk2
      have he : k + 1 - 1 = k - 1 + 1 := by omega
      change (k + 1) * (9 + 2 * (k + 1)) ≤ 13 * 2 ^ (k + 1 - 1)
      rw [he, Nat.pow_succ]
      omega

-- Factorization used in the sharper cyclotomic norm estimate for m=4.
theorem norm_identity (y : Int) :
    (22 - 4*y)*(2*y+1)*(2*y+1) - 18*(2*y+1) - 81*y =
      (4-y)*(4*y-1)*(4*y-1) := by
  grind

-- Polynomial identity in the exceptional triangle lollipop cancellation.
theorem triangle_cancellation (x y s t : Int) (h : s - x*y*t = 1) :
    (1+x)*(y*s+x*y*t) - (1+y)*(x*s+x*y*t) = y-x := by
  calc
    _ = (y-x)*(s-x*y*t) := by grind
    _ = _ := by rw [h]; simp

-- Reciprocal elimination with x=z^a, y=z^m, R=1+z*T,
-- Rs=y+Ts. The cancellation of z in a domain is a separate step.
theorem reciprocal_elimination (R Rs T Ts h hp v vp x y z : Int)
    (hr : R = 1+z*T) (hrs : Rs = y+Ts)
    (hv : v = R*h) (hrev : Rs*hp = x*y*vp)
    (hrel : h-z*hp = v-z*x*vp) :
    z*(Rs*T*v-x*R*Ts*vp) = 0 := by
  calc
    _ = R*(Rs*(v-h)-z*x*Ts*vp) := by grind
    _ = R*(z*x*vp*Rs-z*Rs*hp-z*x*Ts*vp) := by grind
    _ = 0 := by grind

-- Exact low-order norms used at 2 and 3.
theorem r4_neg_one : (1:Int) - 2 + 3 - 4 + 1 = -1 := by decide
theorem r5_neg_one : (1:Int) - 2 + 3 - 4 + 5 - 1 = 2 := by decide
theorem norm_threshold : (9:Nat)^24 > 16*8^24 := by decide

end CycleSpiderDominance46
#print axioms CycleSpiderDominance46.geom_step
#print axioms CycleSpiderDominance46.count_step
#print axioms CycleSpiderDominance46.arm_count_bound
#print axioms CycleSpiderDominance46.norm_identity
#print axioms CycleSpiderDominance46.triangle_cancellation
#print axioms CycleSpiderDominance46.reciprocal_elimination
#print axioms CycleSpiderDominance46.r4_neg_one
#print axioms CycleSpiderDominance46.r5_neg_one
#print axioms CycleSpiderDominance46.norm_threshold
