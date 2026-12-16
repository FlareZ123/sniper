import Std

namespace UniDom

-- The degree-counting lemma is supplied as a hypothesis; this theorem
-- checks the integer arithmetic behind the general near-critical algorithm.
theorem general_no_large_packing
    (n f s T K D : Int)
    (hn : (T - K - 1)*(T - K - 1) < n)
    (ht : 6 <= T) (hk : 1 <= K)
    (_hs : 0 <= s) (hsf : s <= f)
    (_hd : 1 <= D) (hD : D <= T - 2)
    (hf : f <= T - 1)
    (hc : n <= D * (f - s) + s) : s < 2*K := by
  by_cases h : s < 2*K
  · exact h
  · exfalso
    have hlarge : 2*K <= s := by omega
    have h1 : D * (f - s) <= (T - 2) * (f - s) :=
      Int.mul_le_mul_of_nonneg_right hD (by omega)
    have h2 : (T - 2) * (f - s) <= (T - 2) * (T - 1 - s) :=
      Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    have h3 : 0 <= (T - 3) * (s - 2*K) :=
      Int.mul_nonneg (by omega) (by omega)
    have h4 : 0 <= (K - 2)*(K - 2) := by
      by_cases hsign : 0 <= K - 2
      · exact Int.mul_nonneg hsign hsign
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have heq : (T - K - 1)*(T - K - 1) - ((T - 2)*(T - 1 - s)+s) =
        (T - 3)*(s - 2*K)+(K - 2)*(K - 2)+T-5 := by grind
    omega

private theorem square_nonneg (x : Int) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- Large maximum degree on either side is forced in a NO-instance.
theorem bipartite_degree_large
    (n T K b : Int) (hk : 0 <= K) (ht : 16*(K+1) <= T)
    (hn : (T-K-1)*(T-K-1) < 2*n)
    (hc : 4*n <= 4*(b*(T-b))+T*T) : T < 4*b := by
  by_cases h : T < 4*b
  · exact h
  · exfalso
    have h1 : 0 <= (T-4*b)*(3*T-4*b) :=
      Int.mul_nonneg (by omega) (by omega)
    have he1 : (T-4*b)*(3*T-4*b) = 3*(T*T)-16*(b*(T-b)) := by grind
    have h2 : 0 <= (16*(T-K-1)-15*T)*(16*(T-K-1)+15*T) :=
      Int.mul_nonneg (by omega) (by omega)
    have he2 : (16*(T-K-1)-15*T)*(16*(T-K-1)+15*T) =
        256*((T-K-1)*(T-K-1))-225*(T*T) := by grind
    have h3 : 0 <= T*T := square_nonneg T
    omega

-- The enhanced two-side count includes the penalty for extra centers.
theorem bipartite_no_large_side
    (n f T K a b s : Int) (hk : 0 <= K)
    (ht : 16*(K+1) <= T) (ht2 : 32 <= T)
    (hn : (T-K-1)*(T-K-1) < 2*n)
    (hf0 : 1 <= f) (hf : f <= T-1) (hb : T < 4*b)
    (hc : n <= 2+(b-1)*(f-b)+(a-1)*(f-a)-(b-2)*s) :
    s < 8*(K+1) := by
  by_cases h : s < 8*(K+1)
  · exact h
  · exfalso
    have h1 := square_nonneg (2*b-f-1)
    have h2 := square_nonneg (2*a-f-1)
    have he1 : (2*b-f-1)*(2*b-f-1) = (f-1)*(f-1)-4*((b-1)*(f-b)) := by grind
    have he2 : (2*a-f-1)*(2*a-f-1) = (f-1)*(f-1)-4*((a-1)*(f-a)) := by grind
    have h3 : 0 <= (T-2-(f-1))*(T-2+(f-1)) := Int.mul_nonneg (by omega) (by omega)
    have he3 : (T-2-(f-1))*(T-2+(f-1)) = (T-2)*(T-2)-(f-1)*(f-1) := by grind
    have h4 : 0 <= (b-2)*(s-8*(K+1)) := Int.mul_nonneg (by omega) (by omega)
    have he4 : (b-2)*(s-8*(K+1)) = (b-2)*s-8*((b-2)*(K+1)) := by grind
    have h5 : 0 <= (8*(b-2)-T)*(K+1) := Int.mul_nonneg (by omega) (by omega)
    have he5 : (8*(b-2)-T)*(K+1) = 8*((b-2)*(K+1))-T*(K+1) := by grind
    have h6 := square_nonneg (K+1)
    have he6 : (T-K-1)*(T-K-1) - (4+(T-2)*(T-2)-2*(T*(K+1))) = (K+1)*(K+1)+4*T-8 := by grind
    omega

#print axioms general_no_large_packing
#print axioms bipartite_degree_large
#print axioms bipartite_no_large_side

end UniDom
