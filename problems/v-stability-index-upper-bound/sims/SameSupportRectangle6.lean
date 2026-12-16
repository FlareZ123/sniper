import Std

namespace SameSupportRectangle6

-- The actual transfer slope inequality, including zero row weights.
theorem transfer_envelope (A B X Y u v : Int)
    (hY : 0 < Y) (hB : Y <= B) (hu : 0 <= u)
    (hs : Y*A <= X*B) (hd : X*u <= Y*v) :
    0 <= (X-A)*u+(B-Y)*v := by
  have h1 := Int.mul_nonneg (show 0 <= X*B-Y*A by omega) hu
  have h2 := Int.mul_nonneg (show 0 <= B-Y by omega) (show 0 <= Y*v-X*u by omega)
  have he : Y*((X-A)*u+(B-Y)*v) = (X*B-Y*A)*u+(B-Y)*(Y*v-X*u) := by
    simp only [Int.mul_add, Int.mul_sub, Int.mul_left_comm, Int.mul_comm]
    omega
  have hp : 0 <= Y*((X-A)*u+(B-Y)*v) := by rw [he]; omega
  by_cases hn : 0 <= (X-A)*u+(B-Y)*v
  · exact hn
  · have hn' : (X-A)*u+(B-Y)*v < 0 := by omega
    have hneg := Int.mul_neg_of_pos_of_neg hY hn'
    omega

-- At the source blocked row the transferred signed exponent decreases strictly.
theorem source_drop (A B X Y u v : Int)
    (hB : 0 < B) (hY : 0 < Y) (hu : 0 <= u)
    (hs : Y*A <= X*B) (hw : B*v < A*u) :
    Y*v < X*u := by
  have h1 := Int.mul_nonneg (show 0 <= X*B-Y*A by omega) hu
  have h2 := Int.mul_pos hY (show 0 < A*u-B*v by omega)
  have he : B*(X*u-Y*v) = (X*B-Y*A)*u+Y*(A*u-B*v) := by
    simp only [Int.mul_sub, Int.mul_left_comm, Int.mul_comm]
    omega
  have hp : 0 < B*(X*u-Y*v) := by rw [he]; omega
  by_cases hn : Y*v < X*u
  · exact hn
  · have hn' : X*u-Y*v <= 0 := by omega
    have hnp := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 <= B by omega) hn'
    omega

-- With a strictly fitting gap, one direction is always available.
theorem one_fitting_gap (A B X Y : Int) (hA : 0 < A) (hB : 0 < B)
    (hX : 0 < X) (hY : 0 < Y) (hfit : X <= A \/ Y <= B) :
    (Y <= B /\ Y*A <= X*B) \/ (X <= A /\ X*B <= Y*A) := by
  by_cases hx : X <= A
  · by_cases hy : Y <= B
    · by_cases hs : Y*A <= X*B
      · exact Or.inl ⟨hy,hs⟩
      · exact Or.inr ⟨hx,by omega⟩
    · have h1 := Int.mul_le_mul_of_nonneg_right hx (show 0 <= B by omega)
      have h2 := Int.mul_lt_mul_of_pos_right (show B < Y by omega) hA
      have hc : A*B=B*A := Int.mul_comm _ _
      exact Or.inr ⟨hx,by omega⟩
  · have hy : Y <= B := hfit.resolve_left hx
    have h1 := Int.mul_le_mul_of_nonneg_right hy (show 0 <= A by omega)
    have h2 := Int.mul_lt_mul_of_pos_right (show A < X by omega) hB
    rw [Int.mul_comm B A] at h1
    exact Or.inl ⟨hy,by omega⟩

-- If the transfer fills the opposite extreme exactly, either it is the
-- identical opposite witness or its count is strictly shorter.
theorem recycle_equal_gap (S T s t X Y : Int)
    (_hA : s < S) (hB : t < T) (hY : Y=T-t)
    (hs : (T-t)*X >= (S-s)*Y) :
    S-X<=s /\ ((S-X=s /\ t+Y=T) \/ (S-X+(t+Y)<s+T)) := by
  have hpos : 0 < T-t := by omega
  have hx : S-s <= X := by
    by_cases hn : S-s <= X
    · exact hn
    · have hlt := Int.mul_lt_mul_of_pos_left (show X < S-s by omega) hpos
      rw [hY, Int.mul_comm (S-s) (T-t)] at hs
      omega
  omega

-- Block gaps with a strict block trim give a strictly fitting count gap.
theorem strict_block_fit (P I i e e0 : Int)
    (hp : 0 < P) (hi : i < I) (he : 0 <= e) (he0 : e0 < P) :
    P*i < P*I+e-e0 := by
  have h := Int.mul_le_mul_of_nonneg_left (show i+1<=I by omega) (show 0<=P by omega)
  rw [Int.mul_add,Int.mul_one] at h
  omega

-- A unit count overrun may be exchanged for one unit of the other maximum.
theorem unit_overrun (S T s t X Y : Int)
    (hX : X=S-s+1) (hY : T-t<Y) (hY0 : Y<=T) :
    s+X=S+1 /\ 0<=T-Y /\ T-Y<=t-1 /\ (S+1)+(T-1)=S+T := by omega

theorem unit_remainder (P e e0 : Int)
    (he : e=P-2) (he0 : e0<P) (h : e<e0) :
    e0-e=1 /\ e+1=P-1 := by omega

-- Exact surplus over the unsigned cyclic bound.
theorem surplus_identity (P Q a b g e f : Int) :
    P*a+e+Q*b+f-(g*P+Q-2) =
      Q*(a+b-g+1)-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f) := by
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_one]
  rw [Int.mul_comm P g, Int.mul_comm Q g]
  omega

theorem residue_deficit_bound (P Q a g e f D : Int)
    (hPQ : Q<=P) (ha : a<=g-1) (he : e<=P-3) (hf : f<=Q-3)
    (hD : D=Q-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f)) : D<=Q-4 := by
  have h := Int.mul_nonneg (show 0<=P-Q by omega) (show 0<=g-1-a by omega)
  omega

theorem blocker_strip_bound (P Q a g e f e0 f0 n D : Int)
    (hPQ : Q<=P) (ha : a<=g-1) (he : e<=e0) (hf : f<=f0)
    (hstrip : n-2 <= (P-1-e0)+(Q-1-f0))
    (hD : D=Q-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f)) : D<=Q-n+2 := by
  have h := Int.mul_nonneg (show 0<=P-Q by omega) (show 0<=g-1-a by omega)
  omega

theorem blocker_threshold (k R Q n S T : Int)
    (h : k+2*n<=S+T+1) (hD : S+T<=R+max 0 (Q-n+2)) :
    k<R+max 0 (Q-n+2)+2-2*n := by omega

theorem full_support_threshold (Q n : Int) (hn : 3<=n) :
    max 0 (Q-n+2)+2-2*n <= max 0 (Q-5) := by omega

#print axioms transfer_envelope
#print axioms source_drop
#print axioms one_fitting_gap
#print axioms recycle_equal_gap
#print axioms strict_block_fit
#print axioms unit_overrun
#print axioms unit_remainder
#print axioms surplus_identity
#print axioms residue_deficit_bound
#print axioms blocker_strip_bound
#print axioms blocker_threshold
#print axioms full_support_threshold

end SameSupportRectangle6
