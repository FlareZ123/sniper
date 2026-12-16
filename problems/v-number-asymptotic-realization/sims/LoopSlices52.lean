import Std
namespace LoopSlices52

theorem sharp_loop_count (d ell : Nat)
    (h : ∀ s : Nat, 1 ≤ s → s ≤ ell → s ≤ d+1+2*(s/3)) :
    ell ≤ 3*d+1 := by
  by_cases hn : ell ≤ 3*d+1
  · exact hn
  · have hs : 3*d+2 ≤ ell := by omega
    have hh := h (3*d+2) (by omega) hs
    omega

theorem slice_gap (d m s v b : Int)
    (hr : m-1+s ≤ d) (hb : b ≤ m-1+v) : b-d ≤ v-s := by omega

theorem low_intercept (d m s v b : Int)
    (hd : d≤2) (hm : 2≤m) (_hs : 0≤s)
    (hr : m-1+s≤d) (hv : s≤1 → v≤s) (hb : b≤m-1+v) : b≤d := by
  have hh : s≤1 := by omega
  have hvv := hv hh
  omega

theorem low_looped (d m s v b : Int)
    (hd : d≤1) (hm : 1≤m) (_hs : 0≤s)
    (hr : m-1+s≤d) (hv : s≤1 → v≤s) (hb : b≤m-1+v) : b≤d := by
  have hh : s≤1 := by omega
  have hvv := hv hh
  omega

theorem universal_loop_small (a q : Nat) (hq : q≤a) :
    a ≤ 2*(a-q)+(2*q-a) := by omega

theorem universal_loop_large (k a q : Nat) (hq : q≤k) :
    2*k-a ≤ 2*(k-q)+(2*q-a) := by omega

theorem forest_budget (ell comp weight t b d : Nat)
    (hcomp : comp≤ell) (ht : t=ell-comp+1)
    (hdeg : b+t≤2*ell-comp+weight)
    (hell : ell≤d+1) (hw : weight≤4*d) : b≤5*d := by omega

theorem tree_budget (ell comp weight t b d : Nat)
    (hcomp : comp≤ell) (ht : t=ell-comp+1)
    (hdeg : b+t≤2*ell-comp+weight)
    (hell : ell≤d+1) (hw : weight≤d) : b≤2*d := by omega

theorem improved_global_budget (D c r w halfM b : Nat)
    (hD : 1≤D) (hc : c+2≤8*D) (hr : r+w+2≤4*D)
    (hm : 2*halfM≤r+4)
    (hb : b+1≤c*halfM+r*D+w) : b+3≤20*D*D+2*D := by
  have hh : halfM≤2*D+1 := by omega
  have h1 := Nat.mul_le_mul hc hh
  rw [Nat.add_mul] at h1
  have h2 : w≤w*D := by simpa using Nat.mul_le_mul_left w hD
  have h3 := Nat.mul_le_mul_right D hr
  rw [Nat.add_mul, Nat.add_mul] at h3
  have h4 : 8*D*(2*D+1)=16*D*D+8*D := by
    rw [Nat.mul_add, Nat.mul_one]
    have he : 8*D*(2*D)=(8*2)*D*D := by ac_rfl
    rw [he]
  have hc' : c≤8*D-2 := by omega
  have h5 := Nat.mul_le_mul hc' hh
  have h6 : (8*D-2)*(2*D+1)+2*(2*D+1)=8*D*(2*D+1) := by
    rw [← Nat.add_mul]
    congr 1 <;> omega
  have h7 : 2*(2*D+1)=4*D+2 := by omega
  have h8 : 16*D*D+4*D*D=20*D*D := by rw [← Nat.add_mul,← Nat.add_mul]
  omega

#print axioms sharp_loop_count
#print axioms slice_gap
#print axioms low_intercept
#print axioms low_looped
#print axioms universal_loop_small
#print axioms universal_loop_large
#print axioms forest_budget
#print axioms tree_budget
#print axioms improved_global_budget
end LoopSlices52
