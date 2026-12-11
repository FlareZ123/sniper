import Std

namespace DeckBound39

-- The total number of units required for a reserved bundle and residual fill.
theorem reserve (k b m : Nat) (hk : 1 <= k) (hm : k * (b-1) <= m) :
    (k-1) * (b-1) + (b-1) <= m := by
  cases k with
  | zero => omega
  | succ k => simpa [Nat.succ_mul, Nat.succ_sub_one] using hm

-- Greedy failure with a remaining item w and at least (k-1)(B-1) units.
theorem greedy (k b w : Nat) (hk : 1 <= k) (hw : 1 <= w) (hwb : w <= b) :
    k * (w-1) < w + (k-1) * (b-1) := by
  have h : (k-1) * (w-1) <= (k-1) * (b-1) := Nat.mul_le_mul_left _ (by omega)
  cases k with
  | zero => omega
  | succ k => simp only [Nat.succ_mul, Nat.succ_sub_one] at *; omega

-- Positive common-unit case: surplus outside the first B opposite units.
theorem common_surplus (k b m s : Int) (hk : 2 <= k) (hb : 3 <= b)
    (hs : s < b) (hm : k * (b-1) <= m) : s <= 2*(m-b) := by
  have h := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= b-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one] at h hm
  omega

-- The pair-mass requirement for a base step d <= B-1 (h=1).
theorem small_base (k b d t m n : Int) (hk : 2 <= k) (hd : d <= b-1)
    (hm : k*(b-1) <= m) (hn : m+t <= n) :
    (k-2)*d + b+d-1+t <= n := by
  have h := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= b-1-d by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h hm ⊢
  omega

-- s=0; use a base bundle strictly shorter than B, with its omitted
-- summand at least the mean of the B cheapest opposite-unit weights.
-- Here t=scaled sum A_B, a=sum A_c, S=all opposite-unit source mass.
theorem no_common_short (k b t a S W m n : Int)
    (hk : 2 <= k) (hb : 1 <= b) (ht : t <= b*b) (hW : 0 <= W)
    (hm : k*(b-1) <= m) (hn : n = m+S+W)
    (hS : b*S >= (k*(b-1))*t) (hA : t <= b*(t-a)) :
    b*((k-1)*(a-1)+b-1+t) <= b*n := by
  have h1 := Int.mul_le_mul_of_nonneg_left hm (show 0 <= b by omega)
  have h2 := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= b*(t-a)-t by omega)
  have h3 := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= b*b by exact Int.mul_nonneg (by omega) (by omega))
  have h4 := Int.mul_nonneg (show 0 <= b by omega) hW
  have h5 := congrArg (fun z : Int => b*z) hn
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at *
  simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] at *
  have h6 : b*(b*2) = 2*(b*b) := by ac_rfl
  rw [h6] at h3
  omega

-- All opposite units have weight B and additional mass W; use the
-- smaller-threshold bound W for all non-base moves.
theorem pure_cross_mass (k b d W n : Int)
    (hd : d = b*b-1) (hn : k*d+W <= n) :
    (k-2)*d + W+d-1 + b*b <= n := by
  simp only [Int.sub_mul] at *
  omega

-- With a nonempty common-unit intersection, the special comparison
-- bundle for an edge from 1 to B-1 consumes only B-1 source units.
theorem alternate_units (b : Nat) (hb : 3 <= b) : 1 + (b-2) = b-1 := by omega

theorem alternate_gcd (a b : Int) : (a+b-3) - (a-1) = b-2 := by omega

-- Parity-boundary detour: the first move joins two odd coordinates;
-- the intermediate donor/recipient are even and the second move does too.
theorem parity_detour (p q r g : Int) (hp : p % 2 = 0) (hq : q % 2 = 1)
    (hr : r % 2 = 1) (hg : g % 2 = 1) :
    (q-g)%2 = 0 ∧ (r+g)%2 = 0 ∧ (p+g)%2 = 1 ∧ (r+g-g)%2 = 1 := by omega

theorem pair_repair_two (M : Nat) (hM : 6 <= M) :
    2 <= M-2 ∧ 4 <= M-2 ∧ 1 <= M-4 := by omega

theorem pair_repair_three (M : Nat) (hM : 7 <= M) :
    4 <= M-3 ∧ 2 <= M-5 ∧ 1 <= M-5 ∧ 4 <= M-2 := by omega

#print axioms reserve
#print axioms greedy
#print axioms common_surplus
#print axioms small_base
#print axioms no_common_short
#print axioms pure_cross_mass
#print axioms alternate_units
#print axioms alternate_gcd
#print axioms parity_detour
#print axioms pair_repair_two
#print axioms pair_repair_three

end DeckBound39
