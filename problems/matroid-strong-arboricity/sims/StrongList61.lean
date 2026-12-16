import Lean

namespace StrongList61

/-- A tree with t vertices and m>=1 marked vertices has at most
    t+m-2 marked endpoint incidences. This is the numerical bridge. -/
theorem marked_incidence (t m a b c : Int)
    (hc : 0 <= c)
    (hcount : a + b + c = t - 1) (hmm : a <= m - 1) :
    2*a + b <= t + m - 2 := by omega

/-- Full palette, no marked vertices. -/
theorem full_unmarked (k t : Int) (hk : 0 <= k) (ht : 2 <= t) :
    k*t <= (2*k)*(t-1) := by
  have h := Int.mul_nonneg hk (show 0 <= t-2 by omega)
  rw [Int.mul_sub] at h
  simp only [Int.mul_sub, Int.mul_assoc] at *
  omega

/-- Full palette, with marked vertices. -/
theorem full_marked (k t m : Int) (hk : 1 <= k) (ht : 2 <= t) :
    k*t-m <= (2*k)*(t-1)-(t+m-2) := by
  have h := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= t-2 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul] at h
  simp only [Int.mul_sub, Int.mul_assoc]
  omega

/-- One fewer color, no marked vertices. -/
theorem reduced_unmarked (k t : Int) (hk : 3 <= k) (ht : 3 <= t) :
    k*t <= (2*k-1)*(t-1) := by
  have h := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= t-3 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul] at h
  simp only [Int.sub_mul, Int.sub_mul, Int.one_mul, Int.mul_assoc]
  omega

/-- One fewer color, marked case: exactly the k>=3,t>=3 frontier. -/
theorem reduced_marked (k t m : Int) (hk : 3 <= k) (ht : 3 <= t) :
    k*t-m <= (2*k-1)*(t-1)-(t+m-2) := by
  have h := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= t-3 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul] at h
  simp only [Int.sub_mul, Int.sub_mul, Int.one_mul, Int.mul_assoc]
  omega

/-- Saturation of a two-row pair forces both tail slots to be full. -/
theorem saturation (k mu mv du dv : Int)
    (hu : du <= k-mu) (hv : dv <= k-mv)
    (he : du+dv = 2*k-mu-mv) :
    du = k-mu ∧ dv = k-mv := by omega

/-- Redirecting one tail cannot fully saturate the new pair when the tail
    has at least two slots and all its arcs originally used the old pair. -/
theorem redirect (k mu mv newU newV : Int)
    (hk : 3 <= k) (hm : mu <= 1)
    (hu : newU <= 1) (hv : newV <= k-mv) :
    newU+newV <= 2*k-1-mu-mv := by omega

/-- Tight-set union/intersection lemma for a nonnegative submodular capacity.
    Count modularity and feasibility force equality in both places. -/
theorem tight_union (cx cy cu ci gx gy gu gi : Int)
    (hx : cx = gx) (hy : cy = gy) (hmod : cx+cy = cu+ci)
    (hsub : gu+gi <= gx+gy) (hu : cu <= gu) (hi : ci <= gi) :
    cu = gu ∧ ci = gi := by omega

/-- Abstract exchange contradiction after unioning all blocking tight sets. -/
theorem exchange_count (fi fo ji jo g : Int)
    (hft : fi = g) (hj : ji <= g) (hout : jo <= fo) :
    ji+jo <= fi+fo := by omega

/-- Necessary and sufficient density arithmetic for p disjoint dual bases.
    n = |Y|, f = |F|, r = r_M(Y). -/
theorem dual_packing (p n f r : Int) :
    n-f >= p*(n-r) ↔ f <= p*r-(p-1)*n := by
  simp only [Int.mul_sub, Int.sub_mul, Int.one_mul]
  omega

/-- Extension inequality for g_p(Y)=p*r(Y)-(p-1)*|Y|. -/
theorem capacity_extension (p n r d s : Int) (hp : 0 <= p) (h : s <= r+d) :
    p*s-(p-1)*(n+d) <= p*r-(p-1)*n+d := by
  have hh := Int.mul_le_mul_of_nonneg_left h hp
  simp only [Int.mul_add, Int.sub_mul, Int.one_mul] at hh ⊢
  omega

/-- Density threshold for a q-color partition into p-dual-base-safe classes. -/
theorem density_equiv (p q n r : Int) :
    n <= q*(p*r-(p-1)*n) ↔ (q*(p-1)+1)*n <= q*p*r := by
  simp only [Int.mul_sub, Int.add_mul, Int.one_mul, Int.mul_one, ← Int.mul_assoc]
  omega

/-- A rank formula term has enough capacity for arbitrary lists. -/
theorem list_rank_term (q a b g : Int) (hq : 1 <= q) (ha : 0 <= a)
    (hb : b <= q*g) : a+b <= q*(a+g) := by
  have hh := Int.mul_nonneg (show 0 <= q-1 by omega) ha
  simp only [Int.sub_mul, Int.one_mul] at hh
  simp only [Int.mul_add]
  omega

#print axioms marked_incidence
#print axioms full_unmarked
#print axioms full_marked
#print axioms reduced_unmarked
#print axioms reduced_marked
#print axioms saturation
#print axioms redirect
#print axioms tight_union
#print axioms exchange_count
#print axioms dual_packing
#print axioms capacity_extension
#print axioms density_equiv
#print axioms list_rank_term
end StrongList61
