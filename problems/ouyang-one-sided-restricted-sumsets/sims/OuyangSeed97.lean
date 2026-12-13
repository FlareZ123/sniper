import Std

namespace OuyangSeed97

theorem shrink_primary (p m n k : Nat) (h : m + 2*n <= p)
    (hk : k < n) : m + 2*(n-k) <= p := by omega

theorem shrink_dual (p m n c k : Nat)
    (h : m+n+c = p+4) (hk : k < n) :
    c + 2*(n-k) <= p ↔ n+4 <= m+2*k := by omega

theorem second_anchor_count (m n d h bad : Nat)
    (hb : bad*(d+1) <= n) (hm : h+n/(d+1) < m) : h < m-bad := by
  have hdiv := (Nat.le_div_iff_mul_le (by omega : 0 < d+1)).mpr hb
  omega

def choose2 (x : Int) : Int := x*(x-1)/2

theorem choose2_increment_twice (x : Int) :
    (x+1)*x - x*(x-1) = 2*x := by grind

theorem moment_det (m n : Int) :
    (m-2)*(n-2)-(m-1)*(n-1) = -(m+n-3) := by grind

theorem reflection_cross (m n : Int) :
    2*(m-2)*(m-1)+3*(m-1)*(n-1)+(n-2)*(n-1) =
      (2*m+n-3)*(m+n-3) := by grind

theorem reflection_square (m n : Int) :
    4*(m-2)*(m-1)+4*(m-1)*(n-1)+(n-2)*(n-1) =
      (2*m+n-4)*(2*m+n-4)+n-2 := by grind

theorem gap_two (p m n c : Nat)
    (hd : c=m+2) (hs : m+n+c=p+4) (hp : m+2*n<=p)
    (hcap : m+1<=n+2) : p=3*n := by omega

#print axioms shrink_primary
#print axioms shrink_dual
#print axioms second_anchor_count
#print axioms choose2_increment_twice
#print axioms moment_det
#print axioms reflection_cross
#print axioms reflection_square
#print axioms gap_two
end OuyangSeed97
