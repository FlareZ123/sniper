import Std.Tactic

theorem weight_threshold (j p i : Int) (hj : 2 <= j) (hi : 0 <= i)
    (hij : i <= j-1) (hp : j*(j-1) <= p) :
    j*(p-1) < (j+1)*(p-i) := by
  have h := Int.mul_nonneg (show 0 <= j+1 by omega) (show 0 <= j-1-i by omega)
  grind

theorem two_cluster_conductor_weight (j p a i : Int) (hj : 2 <= j)
    (ha : 1 <= a) (haj : a <= j-1) (hi : 0 <= i) (hia : i <= a-1)
    (hp : j*(j-1) <= p) : (j-1)*a < p-i := by
  have h := Int.mul_nonneg (show 0 <= j by omega) (show 0 <= j-1-a by omega)
  grind

theorem remainder_product_bound (j m : Int) (hm : 1 <= m) (hmj : m <= j-1) :
    j-1 <= m*(j-m) := by
  have h := Int.mul_nonneg (show 0 <= m-1 by omega) (show 0 <= j-m-1 by omega)
  grind

theorem two_cluster_deficit (p a b : Int) :
    (a+b)*p-(a*p+b*p-a*b)=a*b := by grind

theorem adjacent_degree_separation (j p : Int) (hj : 3 <= j)
    (hp : j*(j-1) <= p) : 4*p > (j+1)*(j+1) := by
  have h := Int.mul_nonneg (show 0 <= j-3 by omega) (show 0 <= 3*j+3 by omega)
  grind

theorem bent_exponent_range (j p q : Int) (hj : 4 <= j) (hp : j <= p)
    (hq : 2 <= q) (hqj : q <= j-2) : 0 <= p+q-j ∧ p+q-j <= p-2 := by omega

theorem bent_rank (j q : Int) (hj : 4 <= j) (hq : 2 <= q)
    (hqj : q <= j-2) :
    1 <= j-q-1 ∧ (j-q-1)+(j-3)+1 = 2*j-q-3 := by omega

theorem bent_interpolation (j delta : Int) (hj : 4 <= j)
    (hlo : j-1 <= delta) (hhi : delta <= 2*j-5) :
    ∃ q : Int, 2 <= q ∧ q <= j-2 ∧ delta=2*j-q-3 := by
  exact ⟨2*j-3-delta, by omega, by omega, by omega⟩

#print axioms weight_threshold
#print axioms two_cluster_conductor_weight
#print axioms remainder_product_bound
#print axioms two_cluster_deficit
#print axioms adjacent_degree_separation
#print axioms bent_exponent_range
#print axioms bent_rank
#print axioms bent_interpolation
