import Std

namespace VirtualStaircase3

-- All numbers are signed integers; the cap may be negative at a pure carry.
def cap (d z r : Int) : Int := (z-r+d-1)/d

theorem cap_shift (d z r e : Int) (hd : 0 < d) :
    cap d (z+d*e) r = cap d z r + e := by
  unfold cap
  rw [show z+d*e-r+d-1 = (z-r+d-1)+e*d by rw [Int.mul_comm d e]; omega]
  exact Int.add_mul_ediv_right _ _ (by omega)

theorem hit_drop (d z z' r c : Int) (hd : 0 < d)
    (hh : z-r = d*c+1) (hlt : z' < z) : cap d z' r <= c := by
  unfold cap
  apply (Int.ediv_le_iff_le_mul hd).2
  rw [Int.mul_comm c d]
  omega

theorem exclusive_cap (Q m t eta : Int) (hQ : 0 < Q) (hm : 0 < m) :
    cap (Q*m) (t*m) (eta*m-1) = (t+Q-eta)/Q := by
  unfold cap
  rw [show t*m-(eta*m-1)+Q*m-1 = (t+Q-eta)*m by rw [Int.sub_mul, Int.add_mul]; omega]
  rw [Int.mul_comm (t+Q-eta) m, Int.mul_comm Q m]
  exact Int.mul_ediv_mul_of_pos _ _ hm

theorem triangle_rectangle (g P Q b S T : Int)
    (hPQ : Q <= P) (hQ : 0 <= Q) (hb : 0 <= b)
    (hS : S <= P*(g-b)-1) (hT : T <= Q*(b+1)-1) :
    S+T <= g*P+Q-2 := by
  have h := Int.mul_nonneg (show 0 <= P-Q by omega) hb
  rw [Int.sub_mul] at h
  rw [Int.mul_sub] at hS
  rw [Int.mul_add, Int.mul_one] at hT
  rw [Int.mul_comm g P]
  omega

theorem shift_rectangle (g P Q b s t : Int)
    (hs : s <= P*(g-b-1)-1) (ht : t <= Q*(b+2)-1) :
    s+P <= P*(g-b)-1 ∧ t-Q <= Q*(b+1)-1 := by
  rw [Int.mul_sub, Int.mul_sub, Int.mul_one] at hs
  rw [Int.mul_add] at ht
  rw [Int.mul_sub, Int.mul_add, Int.mul_one]
  rw [show Q*2 = Q+Q by omega] at ht
  constructor <;> omega

theorem cross_meet (P S t s' : Int) (hP : P <= S) (hS : S < s') :
    0 <= S-P ∧ S-P < s'-P ∧ (S-P)+(t+P) < (s'-P)+(t+P) := by omega

theorem cap_envelope_bound (S T gamma k Q0 p sigma : Int)
    (hK : k=Q0+gamma+1) (hEnv : Q0<=S+T-gamma-p-sigma)
    (hSave : 1<=p+sigma) : k<=S+T := by omega

theorem blocker_envelope_bound (S T gamma k Q0 n m R : Int)
    (hK : k=Q0+gamma+1) (hEnv : Q0+n-1<=S+T-gamma-m)
    (hn : 2<=n) (hm : 1<=m) (hR : S+T<=R) : k<R := by omega

theorem cap_step (s s' t' G E M p : Int)
    :
    (s'+t'-G-p)-(s+t'-G+E-M) <= s'-s-(p+E-M) := by omega

end VirtualStaircase3

#print axioms VirtualStaircase3.cap_shift
#print axioms VirtualStaircase3.hit_drop
#print axioms VirtualStaircase3.exclusive_cap
#print axioms VirtualStaircase3.triangle_rectangle
#print axioms VirtualStaircase3.shift_rectangle
#print axioms VirtualStaircase3.cross_meet
#print axioms VirtualStaircase3.cap_envelope_bound
#print axioms VirtualStaircase3.blocker_envelope_bound
#print axioms VirtualStaircase3.cap_step
