import Std

namespace SimisBlock25

def Cuts (a b d e m n k : Nat) : Prop :=
  k ≤ b+d ∧ k ≤ a+e ∧ k ≤ a+b+m ∧ k ≤ d+e+n

theorem cuts_mono (a b d e m n a' b' d' e' m' n' k : Nat)
    (ha : a ≤ a') (hb : b ≤ b') (hd : d ≤ d') (he : e ≤ e')
    (hm : m ≤ m') (hn : n ≤ n') (h : Cuts a b d e m n k) :
    Cuts a' b' d' e' m' n' k := by
  unfold Cuts at *; omega

-- All six coefficient-power membership predicates are recoverable from
-- these cuts, even with arbitrary overlap between M and N.
theorem recover_A (a d m n k : Nat) (hd : k ≤ d) :
    Cuts a 0 d 0 m n k ↔ k ≤ a := by unfold Cuts; omega
theorem recover_D (a d m n k : Nat) (ha : k ≤ a) :
    Cuts a 0 d 0 m n k ↔ k ≤ d := by unfold Cuts; omega
theorem recover_B (b e m n k : Nat) (he : k ≤ e) :
    Cuts 0 b 0 e m n k ↔ k ≤ b := by unfold Cuts; omega
theorem recover_E (b e m n k : Nat) (hb : k ≤ b) :
    Cuts 0 b 0 e m n k ↔ k ≤ e := by unfold Cuts; omega
theorem recover_M (d e m n k : Nat) (hd : k ≤ d) (he : k ≤ e) :
    Cuts 0 0 d e m n k ↔ k ≤ m := by unfold Cuts; omega
theorem recover_N (a b m n k : Nat) (ha : k ≤ a) (hb : k ≤ b) :
    Cuts a b 0 0 m n k ↔ k ≤ n := by unfold Cuts; omega

-- Tests isolating each sum in the intersection of ordinary powers.
theorem isolate_BD (a b d e m n k : Nat) (ha : k ≤ a) (he : k ≤ e) :
    Cuts a b d e m n k ↔ k ≤ b+d := by unfold Cuts; omega
theorem isolate_AE (a b d e m n k : Nat) (hb : k ≤ b) (hd : k ≤ d) :
    Cuts a b d e m n k ↔ k ≤ a+e := by unfold Cuts; omega
theorem isolate_ABM (a b d e m n k : Nat) (hd : k ≤ d) (he : k ≤ e) :
    Cuts a b d e m n k ↔ k ≤ a+b+m := by unfold Cuts; omega
theorem isolate_DEN (a b d e m n k : Nat) (ha : k ≤ a) (hb : k ≤ b) :
    Cuts a b d e m n k ↔ k ≤ d+e+n := by unfold Cuts; omega

-- For any positive nonintegral rational gauge value with fractional part
-- r/d, some positive integer multiple has fractional part at least 1/2.
-- No coprimality assumption is needed: choose n=floor((d-1)/r).
theorem large_fraction (r d : Nat) (hr : 0 < r) (hrd : r < d) :
    ∃ n : Nat, 0 < n ∧ n*r < d ∧ d ≤ 2*(n*r) := by
  let n := (d-1)/r
  have hn : 0 < n := by
    apply Nat.div_pos (by omega) hr
  have hnr : n*r ≤ d-1 := Nat.div_mul_le_self _ _
  have hadd : (d-1)%r + n*r = d-1 := by
    simpa [n,Nat.mul_comm] using Nat.mod_add_div (d-1) r
  have hmod : (d-1)%r < r := Nat.mod_lt _ hr
  have hge : r ≤ n*r := by
    calc
      r = 1*r := by simp
      _ ≤ n*r := Nat.mul_le_mul_right _ (by omega)
  exact ⟨n,hn,by omega,by omega⟩

#print axioms cuts_mono
#print axioms recover_A
#print axioms recover_D
#print axioms recover_B
#print axioms recover_E
#print axioms recover_M
#print axioms recover_N
#print axioms isolate_BD
#print axioms isolate_AE
#print axioms isolate_ABM
#print axioms isolate_DEN
#print axioms large_fraction
end SimisBlock25
