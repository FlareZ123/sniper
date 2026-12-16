import Std.Tactic

/- Scalar obligations for the finite-group dense restricted-product theorem.
   No native_decide, bv_decide, or extra axioms. The group-theoretic and
   counting steps are proved analytically in the accompanying manuscript. -/
namespace FiniteGroupDirector
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

/-- Weighted complete-bipartite occupation inequality. -/
theorem weightedCap (q d x y : Nat)
    (hx : x ≤ d*(q+1)) (hy : y ≤ q+1)
    (hc : 0 < x → 0 < y → x ≤ d ∧ y ≤ q) :
    x+d*y ≤ d*(q+1) := by
  by_cases hx0 : x=0
  · simp [hx0]
    exact Nat.mul_le_mul_left d hy
  by_cases hy0 : y=0
  · simpa [hy0] using hx
  obtain ⟨hxd,hyq⟩ := hc (by omega) (by omega)
  have h := Nat.mul_le_mul_left d hyq
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- The expected left-translation defect is at least a third of the smaller side,
    even when the degree-cap orientation makes A the larger side. -/
theorem meanDefect (a b e N : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (_he : 0 ≤ e) (hhalf : 2*e ≤ a)
    (hN : N = a+b-e) :
    a*N ≤ 3*a*(N-a) ∧ a*N ≤ 3*b*(N-b) := by
  have h1 : 0 ≤ a*(2*b-a-2*e) := Int.mul_nonneg ha (by omega)
  have h2 : 0 ≤ (b-a)*(a-e) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ b*(a-2*e) := Int.mul_nonneg (by omega) (by omega)
  have eq1 : 3*a*(N-a)-a*N = a*(2*b-a-2*e) := by
    rw [hN]
    grind
  have eq2 : 3*b*(N-b)-a*N = (b-a)*(a-e)+b*(a-2*e) := by
    rw [hN]
    grind
  constructor <;> omega

/-- Four fifths of the labels suffice for induction through an index-two subgroup. -/
theorem inductionFactor (q : Nat) (hq : 1 ≤ q) :
    5^(2*q+1) ≤ 4^(2*q+1)*2^q := by
  have h : ∀ j : Nat, 5*25^(j+1) ≤ 4*32^(j+1) := by
    intro j
    induction j with
    | zero => decide
    | succ j ih =>
      rw [show j.succ+1=(j+1)+1 by omega, Nat.pow_succ, Nat.pow_succ]
      have h25 := Nat.mul_le_mul_right 25 ih
      have h32 := Nat.mul_le_mul_right (4*32^(j+1)) (show 25 ≤ 32 by decide)
      calc
        5 * (25 ^ (j+1) * 25) = (5 * 25^(j+1))*25 := by rw [Nat.mul_assoc]
        _ ≤ (4*32^(j+1))*25 := h25
        _ = 25*(4*32^(j+1)) := Nat.mul_comm _ _
        _ ≤ 32*(4*32^(j+1)) := h32
        _ = 4*(32^(j+1)*32) := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  have h' := h (q-1)
  rw [show q-1+1=q by omega] at h'
  rw [Nat.pow_add,Nat.pow_add,Nat.pow_mul,Nat.pow_mul]
  change 25^q*5 ≤ (16^q*4)*2^q
  calc
    25^q*5 = 5*25^q := Nat.mul_comm _ _
    _ ≤ 4*32^q := h'
    _ = (16^q*4)*2^q := by
      rw [show (32:Nat)=16*2 by decide,Nat.mul_pow]
      simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]

/-- The actual strong-induction scalar step. -/
theorem subgroupLift (q k t K h N : Nat) (hq : 1 ≤ q)
    (ht : 4*k ≤ 5*t) (hh : 2*h ≤ N)
    (ih : t^(2*q+1) ≤ K*h^q) : k^(2*q+1) ≤ K*N^q := by
  let e := 2*q+1
  have hp := Nat.pow_le_pow_left ht e
  rw [Nat.mul_pow,Nat.mul_pow] at hp
  have hp2 := Nat.mul_le_mul_left (5^e) ih
  have hf : 5^e ≤ 4^e*2^q := inductionFactor q hq
  have hb := Nat.mul_le_mul_right (K*h^q) hf
  have hn := Nat.pow_le_pow_left hh q
  rw [Nat.mul_pow] at hn
  have bound : 4^e * k^e ≤ 4^e * (K*N^q) := calc
    4^e*k^e ≤ 5^e*t^e := hp
    _ ≤ 5^e*(K*h^q) := hp2
    _ ≤ (4^e*2^q)*(K*h^q) := hb
    _ = (4^e*K)*(2^q*h^q) := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    _ ≤ (4^e*K)*N^q := Nat.mul_le_mul_left _ hn
    _ = 4^e*(K*N^q) := by rw [Nat.mul_assoc]
  exact Nat.le_of_mul_le_mul_left bound (Nat.pow_pos (by decide))

/-- Geodesic balls at indices 0,3,6,... are disjoint. This checks the packing arithmetic. -/
theorem packing (M L N : Nat) (hL : 0 < L)
    (hp : (M/3+1)*L ≤ N) : M*L < 3*N := by
  have hm : M < 3*(M/3+1) := by omega
  calc
    M*L < (3*(M/3+1))*L := Nat.mul_lt_mul_of_pos_right hm hL
    _ = 3*((M/3+1)*L) := by rw [Nat.mul_assoc]
    _ ≤ 3*N := Nat.mul_le_mul_left 3 hp

/-- The generated-group scalar bound, with an integer (deliberately loose) constant. -/
theorem generatedBound (q k t L N d C : Nat)
    (ht : 4*k ≤ 5*t) (hd : t^(q+1) ≤ C*L^q)
    (hm : k*L ≤ 90*d*N) :
    k^(2*q+1) ≤ (5^(q+1)*C*(90*d)^q)*N^q := by
  have ht' : k ≤ 5*t := by omega
  have hp := Nat.pow_le_pow_left ht' (q+1)
  rw [Nat.mul_pow] at hp
  have h1 : k^(q+1) ≤ 5^(q+1)*(C*L^q) :=
    Nat.le_trans hp (Nat.mul_le_mul_left _ hd)
  have h2 := Nat.mul_le_mul_right (k^q) h1
  have h3 := Nat.pow_le_pow_left hm q
  rw [Nat.mul_pow] at h3
  rw [Nat.mul_pow] at h3
  calc
    k^(2*q+1) = k^(q+1)*k^q := by rw [← Nat.pow_add]; congr 1; omega
    _ ≤ (5^(q+1)*(C*L^q))*k^q := h2
    _ = (5^(q+1)*C)*(k^q*L^q) := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    _ ≤ (5^(q+1)*C)*((90*d)^q*N^q) := Nat.mul_le_mul_left _ h3
    _ = (5^(q+1)*C*(90*d)^q)*N^q := by simp [Nat.mul_assoc]

/-- Matching-specific sharper scalar bound in the generated case. -/
theorem matchingBound (k t L N : Nat) (ht : 4*k ≤ 5*t)
    (hs : 3*t^2 ≤ 4*L) (hm : k*L ≤ 90*N) : 2*k^3 ≤ 375*N := by
  have h1 := Nat.pow_le_pow_left ht 2
  rw [Nat.mul_pow,Nat.mul_pow] at h1
  change 16*k^2 ≤ 25*t^2 at h1
  have h2 : 48*k^2 ≤ 100*L := by omega
  have h3 := Nat.mul_le_mul_right k h2
  have h4 : 48*k^3 ≤ 100*(k*L) := by
    calc
      48*k^3 = (48*k^2)*k := by rw [show k^3=k^2*k by rfl,Nat.mul_assoc]
      _ ≤ (100*L)*k := h3
      _ = 100*(k*L) := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  omega

/-- For Sidon difference sets, 4(t(t-1)+1) ≥ 3t². -/
theorem sidonSize (t L : Int) (hL : L=t*t-t+1) : 3*t*t ≤ 4*L := by
  have h := Int.mul_nonneg (a:=t-2) (b:=t-2)
  by_cases ht : 0 ≤ t-2
  · have hh := h ht ht
    grind
  · have hh := Int.mul_nonneg (a:=2-t) (b:=2-t) (by omega) (by omega)
    grind

#print axioms weightedCap
#print axioms meanDefect
#print axioms inductionFactor
#print axioms subgroupLift
#print axioms packing
#print axioms generatedBound
#print axioms matchingBound
#print axioms sidonSize
end FiniteGroupDirector
