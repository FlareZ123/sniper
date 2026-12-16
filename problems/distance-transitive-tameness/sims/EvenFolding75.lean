import Std

namespace EvenFolding75

theorem saturation (r u v a b e : Nat)
    (hr : 0 < r) (h : v < u) (ha : a <= r)
    (hrows : e + a = r*u) (hcols : e + b <= r*v) :
    v+1=u ∧ a=r ∧ b=0 ∧ e=r*v := by
  have h1 : r * (v+1) <= r*u := Nat.mul_le_mul_left r (by omega)
  simp [Nat.mul_add] at h1
  have h2 : r*u <= r*v+r := by omega
  have h3 : r*u = r*(v+1) := by simpa [Nat.mul_add] using (show r*u=r*v+r by omega)
  have heq : u=v+1 := Nat.eq_of_mul_eq_mul_left hr h3
  omega

theorem free_lines_bound (r u q f : Nat)
    (hr : 2 <= r) (hq : 1 <= q) (hu : r*q <= u)
    (hf : f+1 < r) (hcap : u <= f*q+1) : False := by
  have hm := Nat.mul_le_mul_right q (show f+2<=r by omega)
  simp [Nat.add_mul] at hm
  omega

theorem boundary_free_lines (r u q f : Nat)
    (hr : 2 <= r) (hq : 1 <= q) (hu : r*q <= u)
    (hf : f+1 = r) (hcap : u <= f*q+1) : u=r ∧ q=1 := by
  have hm : r*q = f*q+q := by rw [←hf, Nat.add_mul, Nat.one_mul]
  have hq1 : q=1 := by omega
  subst q
  simp at hu hcap
  omega

theorem boundary_contradiction (r l m u t : Nat)
    (hr : 2 <= r) (hl : l+1=2*r) (hm : m+r=2*l)
    (hu : u=r) (ht : t=r) (h : u+t=m+1) : False := by omega

theorem negative_evaluation (s r t : Int) (hr : 0<r) (ht : 1<t) :
    t*t+(s-1-r)*t+r-t*(t+s-1) < 0 := by
  have h : r*(1-t)<0 := Int.mul_neg_of_pos_of_neg hr (by omega)
  calc
    _ = r*(1-t) := by
      simp only [Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_neg, Int.mul_one, Int.mul_comm]
      omega
    _ < 0 := h

#print axioms saturation
#print axioms free_lines_bound
#print axioms boundary_free_lines
#print axioms boundary_contradiction
#print axioms negative_evaluation
end EvenFolding75
