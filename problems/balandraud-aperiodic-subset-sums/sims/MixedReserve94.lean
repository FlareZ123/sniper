import Lean

/- Scalar verification for the full least-prime >=1000 theorem. All quantities
   are integer cardinalities or integer upper bounds (Q=k+1>sqrt(M)). -/
namespace MixedReserve94

theorem reserve_universal (Q c L h q M : Int)
    (hQ : 0 < Q) (hc : 253*Q <= 500*c) (hq : 0 < q)
    (hcap : 125*L <= 8*h) (hprod : h*q = M) (hM : M < Q*Q) :
    4*L*q < c*c := by
  have h1 := Int.mul_le_mul_of_nonneg_right hc (show 0 <= 500*c by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hc (show 0 <= 253*Q by omega)
  have e1 : (253*Q)*(500*c) = (500*c)*(253*Q) := by grind
  have e2 : (500*c)*(500*c) = 250000*(c*c) := by grind
  have e3 : (253*Q)*(253*Q) = 64009*(Q*Q) := by grind
  rw [e1,e2] at h1
  rw [e3] at h2
  have h3 := Int.mul_le_mul_of_nonneg_right hcap (show 0 <= q by omega)
  have e4 : (125*L)*q = 125*(L*q) := by grind
  have e5 : (8*h)*q = 8*(h*q) := by grind
  have e6 : 4*L*q = 4*(L*q) := by grind
  rw [e4,e5,hprod] at h3
  rw [e6]
  have hp := Int.mul_pos hQ hQ
  omega

theorem reserve_maximal (Q c L h q M : Int)
    (hQ : 0 < Q) (hc : 51*Q <= 100*c) (hq : 0 < q)
    (hcap : 125*L <= 8*h) (hprod : h*q = M) (hM : M < Q*Q) :
    4*L*q < c*c := by
  apply reserve_universal Q c L h q M hQ _ hq hcap hprod hM
  omega

theorem reserve_count_cost (Q a r : Int) (hQ : 1000 <= Q) (_ha : 0 <= a)
    (hmax : (125*a <= 8*Q ∧ 100*r <= 51*Q+100) ∨
             (500*a <= Q ∧ 100*r <= 57*Q+100)) :
    40*(a+r) <= 23*Q := by
  rcases hmax with h | h <;> omega

theorem adaptive_loss (k M m d D : Int) (hk : 1000 <= k)
    (hM : k*k <= M) (hm : m <= 2*(k+1)) (hd : 0 <= d)
    (hcost : 40*d <= 23*(k+1))
    (hfloor : 4*D <= 2*m*d-d*d+2*d+4) :
    1000*D < 498*M := by
  let Q : Int := k+1
  have hQ : 1001 <= Q := by omega
  have hm' : m <= 2*Q := hm
  have hc' : 40*d <= 23*Q := hcost
  have h1 := Int.mul_le_mul_of_nonneg_right hm' hd
  have h2 := Int.mul_nonneg (show 0 <= 23*Q-40*d by omega)
    (show 0 <= 137*Q-40*d by omega)
  have e1 : (2*Q)*d = 2*(Q*d) := by grind
  rw [e1] at h1
  have e2 : (23*Q-40*d)*(137*Q-40*d) =
      3151*(Q*Q)-6400*(Q*d)+1600*(d*d) := by grind
  rw [e2] at h2
  have e3 : 2*m*d = 2*(m*d) := by grind
  rw [e3] at hfloor
  have h3 := Int.mul_le_mul_of_nonneg_right hk (show 0 <= k by omega)
  have eqQ : Q*Q = k*k+2*k+1 := by dsimp [Q]; grind
  have hbig : 1000000 <= M := by omega
  have h4 : 1000*(Q*Q) <= 1004*M := by rw [eqQ]; omega
  have h5 : 500*Q <= M := by omega
  omega

-- Lemma 4.3 of BGGH: with t=2b-1, the quotient remainder contributes
-- at most (s-1)^2. The resulting bound is strictly greater than s-2
-- whenever 5b >= 2s^2 in the regime needed by the endpoint proof.
theorem olson_dense (s b q : Int) (hs : 10 <= s)
    (hb : 2*s*s <= 5*b) :
    (s-2)*((2*b-1)*(2*b-1+2*s+6)+q*(2*s-q-2)) < 4*(s+1)*b*b := by
  have hsq := Int.mul_le_mul_of_nonneg_right hs (show 0 <= s by omega)
  have esq : 2*s*s = 2*(s*s) := by grind
  rw [esq] at hb
  have hb' : 2*s <= b := by omega
  have hb0 : 0 <= b := by omega
  have hc : 4*(s*s) <= 5*(12*b-4*(s*s)+16) := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hc hb0
  have h2 := Int.mul_le_mul_of_nonneg_right hb' (show 0 <= s*s by exact Int.mul_nonneg (by omega) (by omega))
  have e1 : (4*(s*s))*b = 4*(b*(s*s)) := by grind
  have e2 : (5*(12*b-4*(s*s)+16))*b = 5*(b*(12*b-4*(s*s)+16)) := by grind
  have e3 : (2*s)*(s*s) = 2*(s*(s*s)) := by grind
  rw [e1,e2] at h1
  rw [e3] at h2
  have hp := Int.mul_pos (show 0 < s by omega) (show 0 < s*s by exact Int.mul_pos (by omega) (by omega))
  have h3 : 5*((s-2)*(s-1)*(s-1)) <= 5*(s*(s*s)) := by
    have e : (s-2)*(s-1)*(s-1) = s*(s*s)-4*(s*s)+5*s-2 := by grind
    rw [e]; omega
  have h4 : (s-2)*(s-1)*(s-1) < b*(12*b-4*(s*s)+16) := by omega
  -- Square nonnegativity in signed integer coordinates.
  have hq' : 0 <= (q-(s-1))*(q-(s-1)) := by
    rcases Int.le_total 0 (q-(s-1)) with hh | hh
    · exact Int.mul_nonneg hh hh
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hh hh
  have eq : (s-1)*(s-1)-q*(2*s-q-2) = (q-(s-1))*(q-(s-1)) := by grind
  have hd : (2*b-1)*(2*b-1+2*s+6)+q*(2*s-q-2) <=
      4*b*b+4*b*(s+2)+(s-1)*(s-1) := by
    have e : 4*b*b+4*b*(s+2)+(s-1)*(s-1)-
      ((2*b-1)*(2*b-1+2*s+6)+q*(2*s-q-2)) =
        2*s+5+(q-(s-1))*(q-(s-1)) := by grind
    omega
  have h5 := Int.mul_le_mul_of_nonneg_left hd (show 0 <= s-2 by omega)
  have e5 : 4*(s+1)*b*b - (s-2)*(4*b*b+4*b*(s+2)+(s-1)*(s-1)) =
      b*(12*b-4*(s*s)+16)-(s-2)*(s-1)*(s-1) := by grind
  omega

-- The complement and deletion bounds both put b above 2s^2/5.
theorem upper_extension_dense (s M C : Int) (hs : 1000 <= s)
    (hM : (s-1)*(s-1) <= M) (hdel : s*(s-1) <= 2*C)
    (hbad : 2*C <= s*(s+1)-4) :
    2*s*s <= 5*C ∧ 2*s*s <= 5*(M-C) := by
  have hsq := Int.mul_le_mul_of_nonneg_right hs (show 0 <= s by omega)
  have e1 : (s-1)*(s-1) = s*s-2*s+1 := by grind
  have e2 : s*(s-1) = s*s-s := by grind
  have e3 : s*(s+1) = s*s+s := by grind
  have e4 : 2*s*s = 2*(s*s) := by grind
  rw [e1] at hM
  rw [e2] at hdel
  rw [e3] at hbad
  rw [e4]
  omega

-- At endpoint I, three or more unpaired elements allow the skew split
-- k-2,k+1, whose two support bounds already exceed the group order.
theorem skew_I (k : Int) :
    (k-2)*(k-1)+2 + (k+1)*(k+2)-2 = 2*(k*k+2) := by grind

-- For the remaining one-singleton case, s=k-1 is odd and j=(s+1)/2.
-- Exact punctured word-ball counts, and two translated envelopes in the
-- preceding ball complement, leave at most three runs.
theorem singleton_I (s j : Int) (hj : 2*j=s+1) :
    2*(j*s)=s*(s+1) ∧
    j*(2*s+2)-1=(s+1)*(s+1)-1 ∧
    (s+1)*(s+1)+1-((j-1)*(2*s+2)-1)=(2*s+1)+3 := by
  have h := congrArg (fun x : Int => x*s) hj
  have h' := congrArg (fun x : Int => x*(s+1)) hj
  grind

theorem singleton_cyclic_sizes (s H : Int) (hs : 999 <= s)
    (hH : 2*H=(s+1)*(s+1)) :
    20*s < H ∧ 5*s-2 > 4*s+3 ∧ 8*s-3 > 4*s+3 := by
  have h := Int.mul_le_mul_of_nonneg_right hs (show 0 <= s by omega)
  have e : (s+1)*(s+1)=s*s+2*s+1 := by grind
  rw [e] at hH
  omega

-- At endpoint II odd, the small atom gives at most five runs. A proper
-- subgroup direction would have a sign-consistent interval of length n.
theorem five_run_extract (k l n h M : Int) (hk : 1000 <= k) (hn : 0 <= n)
    (hrun : 2*k+1 <= 5*l) (hhalf : l-1 <= 2*n)
    (hH : 1000*h <= M) (hM : M <= k*k+2*k+1) :
    k <= 6*n ∧ 4*h < n*n := by
  have h6 : k <= 6*n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left h6 (show 0 <= k by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right h6 (show 0 <= 6*n by omega)
  have e1 : k*(6*n) = (6*n)*k := by grind
  have e2 : (6*n)*(6*n) = 36*(n*n) := by grind
  rw [e1] at h1
  rw [e2] at h2
  have h3 := Int.mul_le_mul_of_nonneg_right hk (show 0 <= k by omega)
  exact ⟨h6, by omega⟩

theorem five_run_rectify (k M q l e : Int)
    (hk : 1000 <= k) (hM : 1000*k <= M)
    (hq : q <= 25) (hl : 0 <= l) (hlen : l <= k)
    (he : 5*e <= M) : 4*(e+q*l) < M := by
  have h := Int.mul_le_mul_of_nonneg_right hq hl
  omega

theorem fixed_run_rectify (k M q l : Int)
    (hk : 1000 <= k) (hM : 1000*k <= M)
    (hq : q <= 25) (hl : 0 <= l) (hlen : l <= 2*k+1) :
    4*q*l < M := by
  have h := Int.mul_le_mul_of_nonneg_right hq hl
  have e : 4*q*l = 4*(q*l) := by grind
  rw [e]
  omega

theorem no_wrap_progression (k M : Int) (hk : 1000 <= k)
    (hM : k*k <= M) : (k+1)*(k+2) < 2*M := by
  have h := Int.mul_le_mul_of_nonneg_right hk (show 0 <= k by omega)
  have e : (k+1)*(k+2)=k*k+3*k+2 := by grind
  rw [e]
  omega

def distanceBound (k M r : Int) : Int :=
  M-1+r*(M+1)-(k+1)*r*(r+1)

-- II: k even, baseline growth alone suffices.
theorem endpoint_II_even (n : Int) (hn : 500 <= n) :
  (2*n-1)*distanceBound (2*n) (4*n*n+2*n+1) n <
      (2*n*n+n)*(4*n*n+2*n+1-(2*n*n+n)) := by
  have he :
    (2*n-1)*distanceBound (2*n) (4*n*n+2*n+1) n -
      (2*n*n+n)*(4*n*n+2*n+1-(2*n*n+n)) = -4*n := by
    unfold distanceBound
    grind
  omega

-- II: k odd; extra two points in 2A would be impossible.
theorem endpoint_II_odd (n : Int) (hn : 500 <= n) :
  (2*n)*(distanceBound (2*n+1) (4*n*n+6*n+3) n-2*(n-1)) <
      (2*n*n+3*n+1)*(4*n*n+6*n+3-(2*n*n+3*n+1)) := by
  have he :
    (2*n)*(distanceBound (2*n+1) (4*n*n+6*n+3) n-2*(n-1)) -
      (2*n*n+3*n+1)*(4*n*n+6*n+3-(2*n*n+3*n+1)) =
        -3*(n*n)-n-2 := by
    unfold distanceBound
    grind
  have h := Int.mul_nonneg (show 0 <= n by omega) (show 0 <= n by omega)
  omega

-- III: k odd, baseline growth alone suffices.
theorem endpoint_III (n : Int) (hn : 500 <= n) :
  (2*n)*distanceBound (2*n+1) (4*n*n+8*n+3) n <
      (2*n*n+3*n+1)*(4*n*n+8*n+3-(2*n*n+3*n+1)) := by
  have he :
    (2*n)*distanceBound (2*n+1) (4*n*n+8*n+3) n -
      (2*n*n+3*n+1)*(4*n*n+8*n+3-(2*n*n+3*n+1)) =
        -(n*n)-7*n-2 := by
    unfold distanceBound
    grind
  have h := Int.mul_nonneg (show 0 <= n by omega) (show 0 <= n by omega)
  omega

theorem layers_II_odd (n j : Int) (hn : 500 <= n) (hj : j <= n) :
  4*n*n+6*n+3 >= j*(4*n+4)-1+2 ∧
  (n+1)*(4*n+4)-1 >= 4*n*n+6*n+3 := by
  have h := Int.mul_le_mul_of_nonneg_right hj (show 0 <= 4*n+4 by omega)
  have he : n*(4*n+4) = 4*(n*n)+4*n := by grind
  have he' : (n+1)*(4*n+4) = 4*(n*n)+8*n+4 := by grind
  have hm : 4*n*n = 4*(n*n) := by grind
  rw [he] at h
  rw [he',hm]
  omega

theorem layers_II_even (n : Int) (hn : 500 <= n) :
  n*(4*n+2)-1 = (4*n*n+2*n+1)-2 ∧
  (n+1)*(4*n+2)-1 >= 4*n*n+2*n+1 := by
  have he : n*(4*n+2) = 4*(n*n)+2*n := by grind
  have he' : (n+1)*(4*n+2) = 4*(n*n)+6*n+2 := by grind
  have hm : 4*n*n = 4*(n*n) := by grind
  rw [he,he',hm]
  omega

theorem layers_III (n : Int) :
  (n+1)*(4*n+4)-1 = 4*n*n+8*n+3 := by grind

#print axioms reserve_universal
#print axioms reserve_maximal
#print axioms reserve_count_cost
#print axioms adaptive_loss
#print axioms olson_dense
#print axioms upper_extension_dense
#print axioms skew_I
#print axioms singleton_I
#print axioms singleton_cyclic_sizes
#print axioms five_run_extract
#print axioms five_run_rectify
#print axioms fixed_run_rectify
#print axioms no_wrap_progression
#print axioms endpoint_II_even
#print axioms endpoint_II_odd
#print axioms endpoint_III
#print axioms layers_II_odd
#print axioms layers_II_even
#print axioms layers_III
end MixedReserve94
