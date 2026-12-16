import Std.Tactic

namespace StrictSeedMixedBipartite73

-- All quantities are integer-valued counts. H1 bounds were multiplied by two.
theorem mixed_no_small_single
    (R0 R1 m0 m1 C D : Int)
    (h0 : 0 <= R0) (_h1 : 0 <= R1) (_hm0 : 0 <= m0) (_hm1 : 0 <= m1)
    (hm : m0 + m1 = 1) (hR0 : 2*m0 <= R0) (hR1 : 2*m1 <= R1)
    (hC : 2*R0 + R1 <= C) (hD : 0 <= D)
    (hrank : 2*C + D <= 2*(R0-m0)) : False := by
  omega

-- The leaf charge gives C+Z >= 2*m*c. We retain mc as a separate
-- exact count so that the final contradiction is linear.
theorem mixed_no_small_many
    (R0 R1 m0 C D Z c mc : Int)
    (hR1 : 0 <= R1) (hm0 : 0 <= m0) (hc : 1 <= c)
    (hC : 2*R0 + R1 <= C) (hD : Z <= D)
    (hleaf : 2*mc <= C+Z)
    (hrank : 2*C+D <= 2*(R0-m0)+2*(mc-c)) : False := by
  omega

-- For each marked color, twice the extra cycle rank dominates its
-- total A--B incidence charge. When k=1 all B vertices seeing q are marked.
theorem marked_charge (k b M : Nat) (hk : 1 <= k)
    (hM : k = 1 -> M = b) : k*b <= 2*((k-1)*b)+M := by
  by_cases h : k = 1
  · simp [h, hM h]
  · have h2 : 2 <= k := by omega
    have hb : k <= 2*(k-1) := by omega
    have hh := Nat.mul_le_mul_right b hb
    rw [Nat.mul_assoc] at hh
    omega

-- Both mixed-side cases with one small vertex give the same inequality.
theorem mixed_one_small
    (R0 R1 m0 m1 C J M : Int)
    (hm0 : 0 <= m0) (_hm1 : 0 <= m1) (hm : 1 <= m0+m1)
    (hR0 : 2*m0 <= R0) (hR1 : 2*m1 <= R1)
    (hM : 0 <= M) (hC : 2*R0 + R1 <= C+J)
    (hrank : C+J+M <= R0+m1) : False := by
  omega

theorem pure_single_small (M H sumRank : Int)
    (h : H <= M-1) (hs : M <= sumRank) (hi : sumRank <= H) : False := by
  omega

theorem pure_forest (M c H sumRank : Int)
    (hc : 1 <= c) (h : H <= M-c) (hs : M <= sumRank) (hi : sumRank <= H) : False := by
  omega

#print axioms mixed_no_small_single
#print axioms mixed_no_small_many
#print axioms marked_charge
#print axioms mixed_one_small
#print axioms pure_single_small
#print axioms pure_forest

end StrictSeedMixedBipartite73
