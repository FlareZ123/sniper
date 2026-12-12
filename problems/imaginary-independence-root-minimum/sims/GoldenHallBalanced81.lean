import Std
namespace HallBalanced81

theorem heavy_expand (k s e d : Nat) (h : e+s*d ≤ k*(k+1)/2+s*(k+1)+s*s) :
  2*(k*(k+1)/2+s*(k+1)+s*s-(e+s*d)) =
  2*(k*(k+1)/2)+2*s*(k+1)+2*s*s-2*e-2*s*d := by
  have h1 : 2*(e+s*d) ≤ 2*(k*(k+1)/2+s*(k+1)+s*s) := Nat.mul_le_mul_left 2 h
  have h2 : 2*(e+s*d)=2*e+2*s*d := by grind
  have h3 : 2*(k*(k+1)/2+s*(k+1)+s*s)=2*(k*(k+1)/2)+2*s*(k+1)+2*s*s := by grind
  rw [Nat.mul_sub_left_distrib,h2,h3]
  omega

theorem two_block_transfer (a b c : Nat) (h : c ≤ 1) :
  a*a+b*b+c*a*b ≤ (a+b)*(a+b) := by
  have hm := Nat.mul_le_mul_right (a*b) h
  have he : c*(a*b)=c*a*b := by grind
  rw [he] at hm
  have hs : (a+b)*(a+b)=a*a+b*b+2*a*b := by grind
  rw [hs]
  have he2 : 2*a*b = 2*(a*b) := by grind
  rw [he2]
  omega

theorem cover_cost (n k s d : Nat) (hk : k+s=n) (hd : d<k) :
  n+(s+1)+(k-1-d)=2*n-d := by omega

theorem tree_component (e : Nat) (h : 2≤e) : 4≤e+2 := by omega

theorem single_edge_product_aux (m : Nat) : 2*2^(m+2) ≤ 3^(m+2) := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [show m+1+2=m+2+1 by omega]
    calc
      2 * 2^(m+2+1) = (2 * 2^(m+2))*2 := by rw [Nat.pow_succ]; grind
      _ ≤ 3^(m+2)*2 := Nat.mul_le_mul_right 2 ih
      _ ≤ 3^(m+2)*3 := Nat.mul_le_mul_left _ (by decide)
      _ = 3^(m+2+1) := (Nat.pow_succ 3 (m+2)).symm

theorem single_edge_product (d : Nat) (h : 2≤d) : 2*2^d ≤ 3^d := by
  have hm : d = d-2+2 := by omega
  conv => lhs; rw [hm]
  conv => rhs; rw [hm]
  exact single_edge_product_aux (d-2)

#print axioms heavy_expand
#print axioms two_block_transfer
#print axioms cover_cost
#print axioms tree_component
#print axioms single_edge_product
end HallBalanced81
