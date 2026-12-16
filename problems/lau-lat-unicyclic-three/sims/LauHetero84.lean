import LauUnion84

namespace LauHetero84
open LauUnion84

/-- K is the sum of the per-hub leaf counts k_i across r components,
    M=6(K+r). The two lower-weight hubs in each triangle supply these
    aggregate inequalities even when k_i are unequal. -/
theorem heterogeneous_impossible (K r S : Int) (hr : r>0) (hK : K>r)
    (hpoly : 0 < 2*K*K-2*K*r-9*r*r+K+r)
    (hpair : (2*K+5*r)*(2*K+5*r+1)+r*(r+1) ≤ 2*r*S)
    (hleaf : 2*(K-r)*S + (5*r)*(5*r+1)+r*(r+1)+(2*K)*(2*K+1)
      ≤ 2*(2*K)*(6*(K+r)+1)) : False := by
  have p := Int.mul_le_mul_of_nonneg_left hpair (show 0≤K-r by omega)
  have q := Int.mul_le_mul_of_nonneg_left hleaf (show 0≤r by omega)
  have h : 2*K*(2*K*K-2*K*r-9*r*r+K+r) ≤ 0 := by grind
  have hn := Int.mul_pos (show 0<2*K by omega) hpoly
  omega

theorem polynomial_positive_average_three (K r : Int) (hr : r>0) (hk : K≥3*r) :
    0 < 2*K*K-2*K*r-9*r*r+K+r := by
  have hd : 0≤K-3*r := by omega
  have h1 := Int.mul_nonneg hd hd
  have h2 := Int.mul_nonneg hd (show 0≤r by omega)
  have h3 := Int.mul_pos hr hr
  grind

/-- The gap is sufficient to separate all hub-weight intervals for
    neighboring leaf-count scales. M is the global label maximum. -/
theorem separate_hub_intervals (x y Z M : Int) (hx : x≥3) (hy : y≥0)
    (hZ : Z>0) (hcap : M≤7*Z) (hscale : y*y=32*x*Z)
    (U V : Int) (hu : U ≤ (x+3)*M) (hv : (y+3)*(y+4)≤2*V) : U<V := by
  have h1 := Int.mul_le_mul_of_nonneg_left hcap (show 0≤x+3 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show x+3≤2*x by omega) (show 0≤7*Z by omega)
  have h3 := Int.mul_pos (show 0<x by omega) hZ
  grind

theorem separate_leaf_interval (y Z M L V : Int) (hy : y≥0) (hZ : Z>0)
    (hcap : M≤7*Z) (hscale : y*y=32*Z)
    (hl : L≤2*M) (hv : (y+3)*(y+4)≤2*V) : L<V := by grind

#print axioms heterogeneous_impossible
#print axioms polynomial_positive_average_three
#print axioms separate_hub_intervals
#print axioms separate_leaf_interval
end LauHetero84

namespace LauHetero84
open LauUnion84

theorem no_three_heterogeneous_lists (K r S : Nat) (hr : r>0) (hK : K>r)
    (hpoly : 0 < 2*(K:Int)*K-2*(K:Int)*r-9*(r:Int)*r+K+r)
    (D R B L : List Nat)
    (hD : D.Nodup) (hR : R.Nodup) (hB : B.Nodup) (hL : L.Nodup)
    (pD : ∀ x ∈ D, 1 ≤ x) (pR : ∀ x ∈ R, 1 ≤ x) (pB : ∀ x ∈ B, 1 ≤ x)
    (uL : ∀ x ∈ L, x ≤ 6*(K+r))
    (lD : D.length = 2*K+5*r) (lR : R.length = r)
    (lB : B.length = 5*r) (lL : L.length = 2*K)
    (sD : D.sum+R.sum=r*S)
    (sL : (K-r)*S+B.sum+R.sum≤L.sum) : False := by
  have h1 := distinct_twice_lower D hD pD
  have h2 := distinct_twice_lower R hR pR
  have h3 := distinct_twice_lower B hB pB
  have h4 := distinct_twice_upper L (6*(K+r)) hL uL
  rw [lD] at h1
  rw [lR] at h2
  rw [lB] at h3
  rw [lL] at h4
  have p : (2*K+5*r)*(2*K+5*r+1)+r*(r+1) ≤ 2*r*S := by grind
  have q : 2*(K-r)*S + (5*r)*(5*r+1)+r*(r+1)+(2*K)*(2*K+1)
      ≤ 2*(2*K)*(6*(K+r)+1) := by grind
  apply heterogeneous_impossible (Int.ofNat K) (Int.ofNat r) (Int.ofNat S)
  · exact Int.ofNat_lt.mpr hr
  · exact Int.ofNat_lt.mpr hK
  · exact hpoly
  · have z := Int.ofNat_le.mpr p
    simpa [Int.natCast_add, Int.natCast_mul] using z
  · have hs : ((K-r : Nat) : Int) = (K:Int)-r := by omega
    have z := Int.ofNat_le.mpr q
    simpa [Int.natCast_add, Int.natCast_mul, hs] using z

#print axioms no_three_heterogeneous_lists
end LauHetero84
