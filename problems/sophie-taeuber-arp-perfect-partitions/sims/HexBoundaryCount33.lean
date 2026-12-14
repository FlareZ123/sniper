import Std
import Std.Tactic

namespace HexBoundaryCount33

theorem disconnected_budget (V E F B T c : Int)
    (hEuler : V-E+F=1+c) (hTurns : 4*(V-B)<=T) :
    4*E-4*F-T<=4*B-4*(1+c) := by omega

theorem boundary_nonempty (V E F B T c : Int)
    (hEuler : V-E+F=1+c) (hTurns : 4*(V-B)<=T)
    (hc : 1<=c) (hdef : 0<=4*E-4*F-T) : 2<=B := by omega

theorem big_face_cost (d t : Int) (hd : 5<=d) (ht : t<=d) :
    d<=5*(2*d-4-t) := by omega

theorem exterior_small_cost (d B : Int) (hd : d<=4) (hB : 2<=B) :
    d<=2*B := by omega

def rowsum (f : Int → Int) (a : Int) : Nat → Int
  | 0 => 0
  | k+1 => rowsum f a k + f (a+Int.ofNat k)

theorem strip_telescope (N : Int → Int) (a : Int) (k : Nat) :
    rowsum (fun s => N s - N (s-2)) a k =
      N (a+Int.ofNat k-1)+N (a+Int.ofNat k-2)-N (a-1)-N (a-2) := by
  induction k with
  | zero => simp [rowsum] <;> omega
  | succ k ih =>
    rw [rowsum, ih]
    have h1 : a+Int.ofNat (k+1)-1=a+Int.ofNat k := by simp <;> omega
    have h2 : a+Int.ofNat (k+1)-2=a+Int.ofNat k-1 := by simp <;> omega
    rw [h1,h2]
    omega

theorem doubling_budget (K L n0 n1 : Int)
    (hK : 0<K) (hn : 0<=n0) (hL : 4*K<=L)
    (h : L*n0<=2*K*(n1-n0)) : 2*n0<=n1 := by
  by_cases hbad : 2*n0<=n1
  · exact hbad
  · exfalso
    have h1 : 4*K*n0<=L*n0 := Int.mul_le_mul_of_nonneg_right hL hn
    have h2 : 2*K*(n1-n0)<2*K*n0 :=
      Int.mul_lt_mul_of_pos_left (by omega) (by omega)
    have h3 : 2*K*n0<=4*K*n0 :=
      Int.mul_le_mul_of_nonneg_right (by omega) hn
    omega

theorem iterated_growth (N : Nat → Nat) (h0 : 1<=N 0)
    (h : ∀ i, 2*N i<=N (i+1)) (k : Nat) : 2^k<=N k := by
  induction k with
  | zero => simpa using h0
  | succ k ih =>
    rw [Nat.pow_succ]
    have h1 := h k
    omega

end HexBoundaryCount33
#print axioms HexBoundaryCount33.disconnected_budget
#print axioms HexBoundaryCount33.boundary_nonempty
#print axioms HexBoundaryCount33.big_face_cost
#print axioms HexBoundaryCount33.exterior_small_cost
#print axioms HexBoundaryCount33.strip_telescope
#print axioms HexBoundaryCount33.doubling_budget
#print axioms HexBoundaryCount33.iterated_growth
