import Std
import Std.Tactic

-- Arithmetic kernels for the exact k=p boundary.

theorem non_elementary_rank_margin (p a s : Nat) (hp : 3 <= p)
    (ha : p*p <= a) (hs : 2*s <= p*(p+1)-2) : s + a/p < a := by
  have hp0 : 0 < p := by omega
  have hpp : p*p = (p-1)*p+p := by
    have := Nat.sub_add_cancel (show 1 <= p by omega)
    calc
      p*p = ((p-1)+1)*p := by rw [this]
      _ = (p-1)*p+p := by simp [Nat.add_mul]
  have hap : p <= a/p := (Nat.le_div_iff_mul_le hp0).2 (by simpa [Nat.mul_comm] using ha)
  have hmod := Nat.div_add_mod a p
  have hmul := Nat.mul_le_mul_left (p-1) hap
  have hdist : p*(a/p)=(p-1)*(a/p)+a/p := by
    have he := Nat.sub_add_cancel (show 1 <= p by omega)
    calc
      p*(a/p) = ((p-1)+1)*(a/p) := by rw [he]
      _ = (p-1)*(a/p)+a/p := by simp [Nat.add_mul]
  have hsq : p*(p+1)=p*p+p := by simp [Nat.mul_add]
  have hbig : 2*((p-1)*p) > p*(p+1)-2 := by
    have h := Nat.mul_le_mul_right p (show 2 <= p-1 by omega)
    omega
  omega

theorem boundary_inside_nonzero_target (p l eps : Int)
    (hl : 1 <= l) (he : 0 <= eps) (he1 : eps <= 1)
    (h : (p-1)*l=p*l-eps) : l=1 ∧ eps=1 := by
  simp [Int.sub_mul] at h
  omega

theorem boundary_inside_zero_target (p m : Int) (hp : 3 <= p) (hm : 0 < m)
    (h : p*m=2*(p-1)*m) : False := by
  have heq : 2*(p-1)*m=2*(p*m)-2*m := by rw [Int.mul_assoc, Int.sub_mul, Int.mul_sub]; simp
  have hh : (p-2)*m=0 := by rw [Int.sub_mul]; omega
  have hh' := Int.mul_pos (show 0 < p-2 by omega) hm
  omega

theorem truncated_row_count_bound (d e l l' c c' : Int)
    (hd : 3 <= d) (he : 3 <= e) (hgap : l-l' <= e-1)
    (hupper : d*c <= l+d-1) (hlower : l'-(d-1) <= d*c') :
    c-c' <= (e+3)/3 := by
  let b := (e+3)/3
  change c-c' <= b
  by_cases hn : c-c' <= b
  · exact hn
  · have hb : 1 <= b := by dsimp [b]; omega
    have hb3 : e-2 <= 3*(b-1) := by dsimp [b]; omega
    have hmul := Int.mul_le_mul_of_nonneg_right hd (show 0 <= b-1 by omega)
    have hm := Int.mul_le_mul_of_nonneg_left (show b+1 <= c-c' by omega) (show 0 <= d by omega)
    have h1 : d*(b+1) = d*(b-1)+2*d := by simp [Int.mul_add, Int.mul_sub]; omega
    have h2 : d*(c-c')=d*c-d*c' := by simp [Int.mul_sub]
    omega

theorem boundary_ceil_three (p : Nat) (hp : 5 <= p) :
    2*((p+2)/3) < p := by omega

theorem boundary_ceil_ge_five (p e : Nat) (he : 5 <= e) (hep : e <= p) :
    ((p+e-1)/e)*((e+3)/3) < p := by
  have hrows := Nat.div_add_mod (p+e-1) e
  have hrow : e*((p+e-1)/e) < 2*p := by omega
  have hb : 2*((e+3)/3) <= e := by omega
  have h := Nat.mul_le_mul_left ((p+e-1)/e) hb
  have h1 : ((p+e-1)/e)*(2*((e+3)/3))=2*(((p+e-1)/e)*((e+3)/3)) := by ac_rfl
  have h2 : ((p+e-1)/e)*e=e*((p+e-1)/e) := Nat.mul_comm _ _
  omega

theorem zero_direction_half_slope (a q p T m : Int)
    (ha : 1 <= a) (hq : 3 <= q) (hodd : q=2*m+1)
    (hp : p=q*(2*a+1)-2) (hT : a*q <= T) (hhalf : 2*T <= p) :
    m*(2*a) < T ∧ (q-m)*(a+1) <= p-T := by
  have hm : 1 <= m := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hm (show 0 <= a by omega)
  have heq : m*(2*a)=2*(a*m) := by ac_rfl
  have hmq : a*q=2*(a*m)+a := by rw [hodd,Int.mul_add]; simp; ac_rfl
  have heq2 : p=2*(a*q)+q-2 := by
    rw [hp,Int.mul_add]
    simp
    have he : q*(2*a)=2*(a*q) := by ac_rfl
    omega
  have hd : q-m=m+1 := by omega
  have heq3 : (q-m)*(a+1)=a*m+a+m+1 := by
    rw [hd,Int.add_mul,Int.mul_add,Int.mul_add]
    simp [Int.mul_comm m a]
    omega
  have hma : m*a=a*m := Int.mul_comm m a
  omega

#print axioms non_elementary_rank_margin
#print axioms boundary_inside_nonzero_target
#print axioms boundary_inside_zero_target
#print axioms truncated_row_count_bound
#print axioms boundary_ceil_three
#print axioms boundary_ceil_ge_five
#print axioms zero_direction_half_slope
