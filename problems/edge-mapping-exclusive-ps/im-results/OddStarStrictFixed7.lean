import Std.Tactic

namespace OddStarStrictFixed7

theorem neighborhood (d b s : Nat) (h : s <= (d+1)*b)
    (hb : b <= 320) : s <= (d+1)*320 := by
  exact Nat.le_trans h (Nat.mul_le_mul_left (d+1) hb)

theorem outside_count (lam bad goodDin excess goodCount : Nat)
    (hd : goodDin <= 4*bad) (he : excess <= 170*lam)
    (hc : goodCount <= goodDin+excess) : goodCount <= 170*lam+4*bad := by omega

theorem deficit_bound (D lam bad goodCount K : Nat)
    (hc : goodCount <= 170*lam+4*bad)
    (hk : K <= 2*goodCount+D*bad) : K <= 340*lam+(D+8)*bad := by
  have h := Nat.mul_le_mul_left 2 hc
  rw [Nat.mul_add] at h
  simp only [← Nat.mul_assoc] at h
  rw [Nat.add_mul]
  omega

theorem multiply_cover (D lam bad K : Nat)
    (hb : bad <= (320*(D+1)^3)*lam)
    (hk : K <= 340*lam+(D+8)*bad) :
    K <= (340+320*(D+8)*(D+1)^3)*lam := by
  have h := Nat.mul_le_mul_left (D+8) hb
  calc
    K <= 340*lam+(D+8)*bad := hk
    _ <= 340*lam+(D+8)*(320*(D+1)^3*lam) := Nat.add_le_add_left h _
    _ = (340+320*(D+8)*(D+1)^3)*lam := by
      rw [Nat.add_mul 340 (320*(D+8)*(D+1)^3) lam]
      ac_rfl

theorem ledger (C K n lam : Nat)
    (hl : lam+12*n = 27*K) (hk : K <= C*lam) :
    12*C*n+K <= 27*C*K := by
  have he := congrArg (fun x : Nat => C*x) hl
  simp only [Nat.mul_add] at he
  have e1 : C*(12*n)=12*C*n := by simp [Nat.mul_comm,Nat.mul_left_comm]
  have e2 : C*(27*K)=27*C*K := by simp [Nat.mul_comm,Nat.mul_left_comm]
  rw [e1,e2] at he
  omega

theorem strict_edges (C K n m D : Nat) (hc : 1 <= C)
    (hk : K+2*m=D*n) (hg : 12*C*n+K <= 27*C*K) :
    (27*C-1)*(2*m)+12*C*n <= (27*C-1)*(D*n) := by
  have hC : 27*C= (27*C-1)+1 := by omega
  have e : 27*C*K = (27*C-1)*K+K := by
    calc
      27*C*K = ((27*C-1)+1)*K := congrArg (fun x : Nat => x*K) hC
      _ = (27*C-1)*K+K := by simp [Nat.add_mul]
  rw [e] at hg
  have hG : 12*C*n <= (27*C-1)*K := by omega
  calc
    (27*C-1)*(2*m)+12*C*n <= (27*C-1)*(2*m)+(27*C-1)*K := Nat.add_le_add_left hG _
    _ = (27*C-1)*(K+2*m) := by simp [Nat.mul_add,Nat.add_comm]
    _ = (27*C-1)*(D*n) := by rw [hk]

end OddStarStrictFixed7

#print axioms OddStarStrictFixed7.neighborhood
#print axioms OddStarStrictFixed7.outside_count
#print axioms OddStarStrictFixed7.deficit_bound
#print axioms OddStarStrictFixed7.multiply_cover
#print axioms OddStarStrictFixed7.ledger
#print axioms OddStarStrictFixed7.strict_edges
