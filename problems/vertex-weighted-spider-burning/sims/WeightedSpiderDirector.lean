import Std

/-! Universal arithmetic obligations for Agent46's repeated-radius spider cover.
The variables W,R,s are the Euclidean budget decomposition B=W*R+s, 1<=s<=W;
C is the sum of all capacities, J=B-W*d for a deficient-tail radius d-1.
This verifies the slot-count argument, not the whole graph-theoretic induction.
-/
namespace WeightedSpiderDirector

def B (W R s : Int) : Int := W*R+s
def C (W R s : Int) : Int := W*R^2+s*(2*R+1)
def J (W R s d : Int) : Int := B W R s-W*d

theorem cap_envelope_identity (W R s : Int) :
    B W R s*(R+1)-C W R s=R*(W-s) := by
  unfold B C
  grind

theorem cap_square_identity (W R s : Int) :
    W*C W R s-(B W R s)^2=s*(W-s) := by
  unfold B C
  grind

theorem cap_envelope (W R s : Int) (hR : 0 ≤ R) (hs : s ≤ W) :
    C W R s ≤ B W R s*(R+1) := by
  have he := cap_envelope_identity W R s
  have hp := Int.mul_nonneg hR (show 0 ≤ W-s by omega)
  omega

theorem cap_square (W R s : Int) (hs : 0 ≤ s) (hWs : s ≤ W) :
    (B W R s)^2 ≤ W*C W R s := by
  have he := cap_square_identity W R s
  have hp := Int.mul_nonneg hs (show 0 ≤ W-s by omega)
  omega

theorem tail_slots (W R s t : Int) (hR : 0 ≤ R) (hs : s ≤ W)
    (ht : 1+t*(R+1) ≤ C W R s) :
    t ≤ B W R s-1 := by
  have hc := cap_envelope W R s hR hs
  by_cases hn : t ≤ B W R s-1
  · exact hn
  · have hm := Int.mul_le_mul_of_nonneg_right
      (show B W R s ≤ t by omega) (show 0 ≤ R+1 by omega)
    omega

-- radius r_j=floor((B-1-j)/W), d=r_j+1 gives the first possible index.
theorem radius_index (b W j : Int) (hW : 0 < W) :
    b-W*((b-1-j)/W+1) ≤ j := by
  have h := (Int.ediv_lt_iff_lt_mul hW).mp
    (show (b-1-j)/W < (b-1-j)/W+1 by omega)
  rw [Int.mul_comm] at h
  omega

theorem J_lower (W R s d : Int) (hW : 0 ≤ W) (hs : 0 ≤ s)
    (hd : d ≤ R) : 0 ≤ J W R s d := by
  have h := Int.mul_le_mul_of_nonneg_left hd hW
  unfold J B
  omega

theorem first_expansion (W R s d : Int) :
    J W R s d*(R+2*d)-C W R s=(R-2*d)*(W*d-s)-s := by
  unfold J B C
  grind

theorem second_expansion (W R s d : Int) :
    J W R s d*(R+2*d+1)-C W R s=
      (R-2*d)*(W*d-s)+W*(R-d) := by
  unfold J B C
  grind

-- Any tail of length >= assigned path capacity + 2 contradicts n<=C.
theorem oversize_impossible (W R s d j ell n : Int)
    (hW : 1 ≤ W) (hs : 1 ≤ s) (hWs : s ≤ W)
    (hd : 1 ≤ d) (hell : 2*d+1 ≤ ell) (hR : ell ≤ R)
    (hj : J W R s d ≤ j) (hn : 1+j*(R+ell) ≤ n)
    (hC : n ≤ C W R s) : False := by
  have hWd := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ W by omega)
  have hJ := J_lower W R s d (by omega) (by omega) (by omega)
  have hp := Int.mul_le_mul_of_nonneg_right hj (show 0 ≤ R+ell by omega)
  have hq := Int.mul_le_mul_of_nonneg_left
    (show R+2*d+1 ≤ R+ell by omega) hJ
  have h1 := Int.mul_nonneg (show 0 ≤ R-2*d by omega)
    (show 0 ≤ W*d-s by simpa using (show s ≤ W*d by omega))
  have h2 := Int.mul_nonneg (show 0 ≤ W by omega) (show 0 ≤ R-d by omega)
  have he := second_expansion W R s d
  omega

-- First deficient index j0=J+e, number of later tails a.
theorem deficit_bound (W R s d e a n : Int)
    (hn : 1+(J W R s d+e)*(R+2*d)+a*(R+1) ≤ n)
    (hC : n ≤ C W R s) :
    e*(R+2*d)+a*(R+1) ≤ s-1-(R-2*d)*(W*d-s) := by
  have he := first_expansion W R s d
  have hsum : (J W R s d+e)*(R+2*d)=
      J W R s d*(R+2*d)+e*(R+2*d) := by grind
  omega

theorem extra_slots_general (W R s d e a h n : Int)
    (hW : 2 ≤ W) (_hs : 1 ≤ s) (hWs : s ≤ W)
    (hd : 1 ≤ d) (hR : 2*d ≤ R)
    (he : 0 ≤ e) (ha : 0 ≤ a) (hh : h ≤ a+1)
    (hn : 1+(J W R s d+e)*(R+2*d)+a*(R+1) ≤ n)
    (hC : n ≤ C W R s) :
    J W R s d+e+a+h ≤ B W R s-1 := by
  have hWd := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ W by omega)
  have hP := Int.mul_nonneg (show 0 ≤ R-2*d by omega)
    (show 0 ≤ W*d-s by simpa using (show s ≤ W*d by omega))
  have hbound := deficit_bound W R s d e a n hn hC
  have hA := Int.mul_le_mul_of_nonneg_left
    (show R+1 ≤ R+2*d by omega) he
  have hB := Int.mul_le_mul_of_nonneg_left
    (show 0 ≤ R+2*d by omega) he
  have hsum : (e+2*a)*(R+1)=e*(R+1)+2*(a*(R+1)) := by grind
  have h1 : (e+2*a)*(R+1) ≤ 2*(W-1) := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right
    (show 3 ≤ R+1 by omega) (show 0 ≤ e+2*a by omega)
  have h3 : 3*(e+2*a) ≤ 2*(W-1) := by
    rw [Int.mul_comm (R+1) (e+2*a)] at h2
    omega
  have h4 : e+2*a ≤ W-2 := by omega
  unfold J
  omega

-- In W=1, the first-deficit inequality forces e=a=0.
theorem extra_slots_W1 (R d e a h n : Int)
    (hd : 1 ≤ d) (hR : 2*d ≤ R)
    (he : 0 ≤ e) (ha : 0 ≤ a) (hh : h ≤ a+1)
    (hn : 1+(J 1 R 1 d+e)*(R+2*d)+a*(R+1) ≤ n)
    (hC : n ≤ C 1 R 1) :
    e=0 ∧ a=0 ∧
    (d≥2 → J 1 R 1 d+e+a+h ≤ B 1 R 1-1) := by
  have hP := Int.mul_nonneg (show 0 ≤ R-2*d by omega)
    (show 0 ≤ 1*d-1 by omega)
  have hbound := deficit_bound 1 R 1 d e a n hn hC
  have he' := Int.mul_le_mul_of_nonneg_left
    (show 1 ≤ R+2*d by omega) he
  have ha' := Int.mul_le_mul_of_nonneg_left
    (show 1 ≤ R+1 by omega) ha
  have h0 : e=0 ∧ a=0 := by omega
  refine ⟨h0.1,h0.2,?_⟩
  intro hd2
  unfold J B
  omega

-- In the remaining W=1,d=1 case, the cost of the R arms exactly
-- equals the entire capacity, forcing no other arm or extra vertex.
theorem W1_exception_identity (R : Int) :
    1+R*(R+2)=C 1 R 1 := by
  unfold C
  grind


-- Literal sum of capacities over the B available radius slots.
def capacity (W : Nat) : Nat → Nat
  | 0 => 0
  | b+1 => capacity W b + (2*(b/W)+1)

theorem capacity_block (W R s : Nat) (hW : 0 < W) (hs : s ≤ W) :
    capacity W (W*R+s) = capacity W (W*R) + s*(2*R+1) := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hlt : s < W := by omega
    have hdiv : (W*R+s)/W = R := by
      rw [Nat.mul_add_div hW, Nat.div_eq_of_lt hlt, Nat.add_zero]
    rw [show W*R+(s+1) = (W*R+s)+1 by omega, capacity, ih (by omega), hdiv]
    grind

theorem capacity_full_blocks (W R : Nat) (hW : 0 < W) :
    capacity W (W*R) = W*R^2 := by
  induction R with
  | zero => simp [capacity]
  | succ R ih =>
    rw [show W*(R+1)=W*R+W by grind, capacity_block W R W hW (by omega), ih]
    grind

theorem literal_capacity_formula (W R s : Nat) (hW : 0 < W) (hs : s ≤ W) :
    capacity W (W*R+s) = W*R^2+s*(2*R+1) := by
  rw [capacity_block W R s hW hs, capacity_full_blocks W R hW]

#print axioms literal_capacity_formula

#print axioms oversize_impossible
#print axioms extra_slots_general
#print axioms extra_slots_W1
#print axioms cap_square
end WeightedSpiderDirector
