import Std
namespace ConductanceOrder76

-- A connected set of s degree-four vertices has internal edge count >= s-1.
-- At s=9 its robust margin is nonnegative, with imbalance at least three.
theorem nine_low (m a : Int) (hm : 39<=m) (ha : 8<=a) :
    0<a ∧ 0<m-36+a ∧ 3<=m-36 ∧ 0<=5*a-2*(36-2*a) := by omega

-- A degree-d vertex plus 2d connected degree-four neighbours has volume 9d.
theorem high_tree_margin (m d a : Int) (hd : 0<d) (hm : 9*d+3<=m) (ha : 2*d<=a) :
    0<a ∧ 0<m-9*d+a ∧ 3<=m-9*d ∧ 0<=9*a-2*(9*d) := by omega

-- If the union of attached low components has total size S, component count c,
-- and cross-edge count r, its internal edge count is S-c+r.
theorem high_union_margin (m d S c r : Int) (hd : 0<d) (hm : 9*d+3<=m)
    (hS : 0<S) (hSmax : S<=2*d-1) (hr : c<=r) (hrobfree : 9*(S-c+r)-2*(4*S+d)<0) :
    S+9*(r-c)<=2*d-1 ∧ S+8*(r-c)<=2*d-1 ∧ 4*S+d<=m-3 := by omega

-- For a high vertex with degree d and 9d+3>m>=183, the crude weight 8d
-- is bounded by the small-degree baseline plus 8 times degree excess over five.
theorem large_degree_weight (m d : Int) (hm : 183<=m) (hd : m<9*d+3) :
    8*d<=2*d-1+8*(d-5) := by omega

-- Integer convex lower envelope for the low-component square sum.
theorem square_lower (s : Int) : 5*s-6<=s*s := by
  by_cases h : s<=2
  · have hh := Int.mul_nonneg (show 0<=2-s by omega) (show 0<=3-s by omega)
    grind
  · have hh := Int.mul_nonneg (show 0<=s-2 by omega) (show 0<=s-3 by omega)
    grind

-- A second integer lower envelope, tight for component sizes one and two.
theorem square_lower_small (s : Int) : 3*s-2<=s*s := by
  by_cases h : s<=1
  · have hh := Int.mul_nonneg (show 0<=1-s by omega) (show 0<=2-s by omega)
    grind
  · have hh := Int.mul_nonneg (show 0<=s-1 by omega) (show 0<=s-2 by omega)
    grind

theorem order_ratio_sharp (m n L C Q D H W : Int)
    (hH : H=n-L) (hD : D=2*m-4*L) (hdeg : 5*H<=D)
    (hcross : 2*L+2*C<=D) (hQ : 3*L-2*C<=Q)
    (hW : W=2*Q+2*L) (hweighted : W<=10*D-41*H) : 68*n<=31*m := by omega

-- Scale-free weighted incidence bound, valid for m>=183.
theorem order_ratio (m n L C Q D H W : Int)
    (hH : H=n-L) (hD : D=2*m-4*L) (hdeg : 5*H<=D)
    (hcross : 2*L+2*C<=D) (hQ : 5*L-6*C<=Q)
    (hW : W=2*Q+2*L) (hweighted : W<=10*D-41*H) : 46*n<=21*m := by omega

-- Sum over low components: L vertices, C components, Q=sum of squares.
-- D=2m-4L is total high degree, and H=n-L high vertices.
-- W=2Q+2L is weighted cross incidence. W<=10D-41H follows by summing
-- the per-high-vertex estimates above. All inequalities are integral.
theorem order_cutoff (m n L C Q D H W : Int)
    (hm : m<=229) (hmin : 4*n<=2*m)
    (hH : H=n-L) (hD : D=2*m-4*L) (hdeg : 5*H<=D)
    (hC : L<=8*C) (hcross : 2*L+2*C<=D)
    (hQ : 5*L-6*C<=Q) (hW : W=2*Q+2*L)
    (hweighted : 210<=m → W<=10*D-41*H) : n<=104 := by
  by_cases hn : n<=104
  · exact hn
  · have hmlo : 210<=m := by omega
    have hw := hweighted hmlo
    omega

#print axioms nine_low
#print axioms high_tree_margin
#print axioms high_union_margin
#print axioms large_degree_weight
#print axioms square_lower
#print axioms square_lower_small
#print axioms order_ratio_sharp
#print axioms order_ratio
#print axioms order_cutoff
end ConductanceOrder76
