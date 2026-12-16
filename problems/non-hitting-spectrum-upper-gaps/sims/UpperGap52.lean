import Std
namespace UpperGap52
theorem exchange (b k e h D b1 : Nat)
    (h1 : b ≤ b1 + e) (h2 : 2*b1 ≤ k + 2*h)
    (h3 : D = b+e+h) : 4*b ≤ 2*D+k := by omega
theorem smallB (q b D : Nat) (hq : 32 ≤ q) (he : q % 4 = 0)
    (hb : 2 ≤ b) (hb2 : b+2 ≤ q/2)
    (hL : b*(q/2-b) ≤ D) : 3*(q/4) ≤ D+3 := by
  have hu : b-2+2=b := by omega
  have hv : q/2-b-2+2=q/2-b := by omega
  have hx : b*(q/2-b) = (b-2)*(q/2-b-2) + 2*(b-2) + 2*(q/2-b-2) + 4 := by
    calc
      b*(q/2-b) = (b-2+2)*(q/2-b-2+2) := by rw [hu,hv]
      _ = (b-2)*(q/2-b-2) + 2*(b-2) + 2*(q/2-b-2) + 4 := by
        simp [Nat.add_mul,Nat.mul_add,Nat.mul_comm,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  omega
theorem largeB (q b k D : Nat) (hq : q % 4 = 0)
    (hb : q/2 ≤ b+1) (hk : b+k=q+1)
    (hE : 4*b ≤ 2*D+k) : 3*(q/4) ≤ D+3 := by omega
theorem gap (q b k D : Nat) (hq : 32 ≤ q) (he : q % 4 = 0)
    (hk : b+k=q+1) (hb : 2 ≤ b) (hE : 4*b ≤ 2*D+k)
    (hL : b*(q/2-b) ≤ D) : 3*(q/4) ≤ D+3 := by
  by_cases h : b+2 ≤ q/2
  · exact smallB q b D hq he hb h hL
  · exact largeB q b k D he (by omega) hk hE
#print axioms exchange
#print axioms smallB
#print axioms largeB
#print axioms gap
end UpperGap52
