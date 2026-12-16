import Std

/- Integer core of the all-leaf residue parent charge.  The graph-to-face,
   cyclotomic valuation and distinct-parent selection steps are analytic. -/
namespace ForestLeafParent57

/-- `t` is the numerator of C=t/(g*v), `a=r*g*v`,
    `delta` is the unmarked excess, `N` the number of unmarked positive
    blocks, `K` the scaled non-sink mass budget, `P` a lower bound on
    internal mass consumed by marked blocks. -/
theorem parentCharge (t a L delta N K P : Int)
    (hta : a <= t) (hdelta : delta <= L-1)
    (hbudget : t*N - (t-a)*delta + P <= K) :
    t*N + P <= K + (t-a)*(L-1) := by
  have h := Int.mul_le_mul_of_nonneg_left hdelta (show 0 <= t-a by omega)
  omega

/-- Cleared arithmetic grid: K=(U-1)*(g*v-d)+(g*v-d),
    t=(r*(L-1)-1)*(g*v)+d, a=r*(g*v), hence K+(t-a)*(L-1)
    equals t*(A+L-2), where A=(U-1)*(g*v-d)/t. -/
theorem gridCharge (t a L K A z : Int)
    (hK : K = t*A + z) (hz : z = a*(L-1)-t) :
    K+(t-a)*(L-1) = t*(A+L-2) := by
  rw [hK,hz]
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.mul_one]
  omega

/-- Removing the singleton leaves that also occur as residue denominators. -/
theorem singletonDiscount (t A L N k D cut P : Int)
    (ht : 0 <= t)
    (hcharge : t*N+P <= t*(A+L-2))
    (hdiscount : D <= N+k-1-cut) :
    t*(D-A-L+3+cut) + P <= t*k := by
  have h := Int.mul_le_mul_of_nonneg_left hdiscount ht
  simp only [Int.mul_sub, Int.mul_add, Int.mul_one] at hcharge h ⊢
  omega

/-- A positive parent mass forces a full integer step of discount. -/
theorem nonzeroParentStep (t A L k D cut P : Int)
    (ht : 0 < t) (hk : 0 <= k) (hkmax : k <= L-1)
    (hL : 3 <= L) (hP : 0 <= P) (hpos : 0 < k -> 0 < P)
    (hcharge : t*(D-A-L+3+cut)+P <= t*k) :
    D <= A+2*L-5-cut := by
  by_cases hn : D <= A+2*L-5-cut
  · exact hn
  · exfalso
    have hlarge : L-1 <= D-A-L+3+cut := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hlarge (show 0 <= t by omega)
    have hmul2 := Int.mul_le_mul_of_nonneg_left hkmax (show 0 <= t by omega)
    have hP0 : P=0 := by omega
    have hk0 : k=0 := by
      by_cases hne : k=0
      · exact hne
      · have hp := hpos (show 0 < k by omega)
        omega
    have h1 : 0 < D-A-L+3+cut := by omega
    have h2 := Int.mul_pos ht h1
    rw [hk0] at hcharge
    simp only [Int.mul_zero] at hcharge
    omega

/-- In the three-leaf case A_int=(1-sigma)*A and A-A_int>=1. -/
theorem threeLeafScale (A Aint D cut : Int)
    (hgap : 1 <= A-Aint) (hcut : 0 <= cut)
    (hd : D <= Aint+1-cut) : D <= A := by omega

/-- If the parent-weight sum is at least k moduli, it cannot pay
    any additional pole surplus. -/
theorem heavyParentStep (t A L k D cut P : Int)
    (ht : 0 < t) (hP : t*k <= P)
    (hcharge : t*(D-A-L+3+cut)+P <= t*k) :
    D <= A+L-3-cut := by
  by_cases hn : D <= A+L-3-cut
  · exact hn
  · have hm := Int.mul_pos ht (show 0 < D-A-L+3+cut by omega)
    omega

/-- The strict ratio C>B improves the primitive valuation lower bound.
    Integer-cleared form: t*V <= gv*u and t=B*gv+d. -/
theorem rankPower (t gv B d V u : Int)
    (hg : 0 < gv) (hd : 0 < d) (hV : 0 < V)
    (ht : t=B*gv+d) (h : t*V <= gv*u) : B*V+1 <= u := by
  by_cases hn : B*V+1 <= u
  · exact hn
  · have hu : u <= B*V := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hu (show 0 <= gv by omega)
    have hp := Int.mul_pos hd hV
    rw [ht,Int.add_mul,Int.mul_comm B gv,Int.mul_assoc] at h
    omega

#print axioms parentCharge
#print axioms gridCharge
#print axioms singletonDiscount
#print axioms nonzeroParentStep
#print axioms threeLeafScale
#print axioms heavyParentStep
#print axioms rankPower
end ForestLeafParent57
