import Std

namespace TaggedRankBudget39

def tri : Nat → Nat
  | 0 => 0
  | l+1 => tri l + l

theorem tri_ge_pred (l : Nat) : l ≤ tri l + 1 := by
  cases l with
  | zero => simp [tri]
  | succ k => simp [tri]

theorem floor_budget (n w l h q : Nat) (hn : 0 < n)
    (hc : (w-l-h)*(n-1) ≤ q) :
    w ≤ (q+w)/n + h + tri l + 1 := by
  by_cases hw : w ≤ l+h
  · have ht := tri_ge_pred l
    have hz : 0 ≤ (q+w)/n := Nat.zero_le _
    omega
  · let m := w-l-h
    have hm : m+l+h=w := by dsimp [m]; omega
    have hh : m*(n-1) ≤ q := hc
    have he : n-1+1=n := by omega
    have hmul := congrArg (fun x => m*x) he
    rw [Nat.mul_add, Nat.mul_one] at hmul
    have hbound : m*n ≤ q+w := by omega
    have hf : m ≤ (q+w)/n := (Nat.le_div_iff_mul_le hn).2 hbound
    have ht := tri_ge_pred l
    omega

theorem invariant_lifts_nonempty (w0 w1 j : Nat) (hw : w0+w1 ≤ j)
    (h1 : 0 < w1) : w0 ≤ w0*(j-w0)+tri w0 := by
  have h : 1 ≤ j-w0 := by omega
  have hm := Nat.mul_le_mul_left w0 h
  simp at hm
  omega

theorem invariant_lifts_all (w0 j : Nat) : w0 ≤ w0*(j-w0)+tri w0+1 := by
  have h := tri_ge_pred w0
  omega

theorem orbit_budget (r L w b delta v : Int)
    (h : w ≤ L-delta+v+1) : r-L+b-1 ≤ r-w-delta+b+v := by omega

theorem nonfaithful_budget (r t z u w a : Nat)
    (ht : t=u+w) (hz : u≤z) (hw : w≤a) (hr : t≤r) :
    r ≤ r-t+z+a := by omega

theorem plateau (r L b : Nat) (h : L+1 ≤ b) : min r (r-L+b-1)=r := by omega

theorem top_exact (r L b : Nat) (hr : L≤r) (hb : b≤L) (hb1 : 0<b) :
    min r (r-L+b-1)=r-L+b-1 := by omega

theorem one_unit_gap (r L b : Nat) :
    min r (r-L+b) ≤ min r (r-L+b-1)+1 := by omega

#print axioms floor_budget
#print axioms invariant_lifts_nonempty
#print axioms invariant_lifts_all
#print axioms orbit_budget
#print axioms nonfaithful_budget
#print axioms plateau
#print axioms top_exact
#print axioms one_unit_gap

end TaggedRankBudget39
