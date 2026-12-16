import Std

namespace TaggedScalarThreshold39

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n+n

theorem tri_ge_pred (n : Nat) : n≤tri n+1 := by
  cases n with
  | zero => simp [tri]
  | succ n => simp [tri]

theorem tri_ge_one {n : Nat} (h : 2≤n) : 1≤tri n := by
  have ht := tri_ge_pred n
  omega

theorem tri_ge_self {n : Nat} (h : 3≤n) : n≤tri n := by
  cases n with
  | zero => omega
  | succ n =>
    have ht := tri_ge_one (n:=n) (by omega)
    simp [tri]
    omega

theorem invariant_split_strict (j w0 : Nat) (hj : 3≤j) (hw : 0<w0) (hlt : w0<j) :
    w0+1≤w0*(j-w0)+tri w0 := by
  by_cases h : w0=1
  · subst w0
    simp [tri]
    omega
  · have ht := tri_ge_one (n:=w0) (by omega)
    have hm := Nat.mul_le_mul_left w0 (by omega : 1≤j-w0)
    simp only [Nat.mul_one] at hm
    omega

theorem invariant_all_strict (j : Nat) (hj : 3≤j) : j≤tri j := tri_ge_self hj

theorem full_c_threshold (c b : Nat) (h : c+1≤b) : min c (b-1)=c := by omega
theorem partial_threshold (c b : Nat) (h : b≤c) : min c (b-1)=b-1 := by omega

theorem radical_residue (n w q v s : Int)
    (h : q+w≤n*(w-v-1)+s) : n*(v+1)-s≤n*w-w-q := by
  simp [Int.mul_sub,Int.mul_add] at h ⊢
  omega

theorem free_rows_strict (j l : Nat) (hj : 3≤j) (hl : l=1 ∨ l=2) :
    tri l < l*(j-l)+tri l := by
  have hm := Nat.mul_pos (by omega : 0<l) (by omega : 0<j-l)
  omega

theorem binary_three_bands (r L s : Nat) (hr : r=8*L+s) (hs : s<8) (hL : 3≤L) :
    min r (r-L+2)=r-L+2 ∧ min r (r-L+3)=r-L+3 := by omega
theorem binary_three_plateau (r L : Nat) (hL : L≤2) : min r (r-L+2)=r := by omega

#print axioms invariant_split_strict
#print axioms invariant_all_strict
#print axioms full_c_threshold
#print axioms partial_threshold
#print axioms radical_residue
#print axioms free_rows_strict
#print axioms binary_three_bands
#print axioms binary_three_plateau

end TaggedScalarThreshold39
