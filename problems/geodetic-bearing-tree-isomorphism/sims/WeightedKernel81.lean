import Std

namespace WeightedKernel81

-- A strict midpoint tie exists exactly when the two exit expressions have
-- the same parity. This is the scalar interface for geodetic segments.
theorem midpoint_tie (l p q : Int) (hl : 0 < l)
    (h1 : p - q < l) (h2 : q - p < l) (he : (l + q - p) % 2 = 0) :
    ∃ t : Int, 0 < t ∧ t < l ∧ p + t = q + l - t := by
  refine ⟨(l+q-p)/2, ?_, ?_, ?_⟩ <;> omega

-- Distinct half-integer switch thresholds strictly inside a segment have
-- an integer point strictly between them.
theorem switch_separation (l x y : Int) (hx : 0 < x ∧ x < 2*l)
    (hy : 0 < y ∧ y < 2*l) (ox : x % 2 = 1) (oy : y % 2 = 1)
    (hne : x ≠ y) :
    ∃ t : Int, 0 < t ∧ t < l ∧
      ((x < 2*t ∧ 2*t < y) ∨ (y < 2*t ∧ 2*t < x)) := by
  by_cases h : x < y
  · refine ⟨(x+1)/2, ?_, ?_, Or.inl ⟨?_, ?_⟩⟩ <;> omega
  · refine ⟨(y+1)/2, ?_, ?_, Or.inr ⟨?_, ?_⟩⟩ <;> omega

-- Triangle parities make the two cross-endpoint expressions have equal
-- parity relative to the opposite segment.
theorem cross_parity (a b c d e f : Int)
    (h1 : (a+c+e)%2=1) (h2 : (b+e+f)%2=1) :
    (a+c-b-f)%2=0 := by omega

-- Labels a=01,b=02,c=03,d=12,e=13,f=23. Equal opposite sums, strict
-- triangle inequalities and the relevant odd triangles force the additive
-- length model with nonnegative integral vertex weights.
theorem additive_lengths (a b c d e f : Int)
    (h1 : a+f=b+e) (h2 : a+f=c+d)
    (t0 : a+b>d) (t1 : a+d>b) (t2 : b+d>a) (t3 : c+e>a)
    (p0 : (a+b+d)%2=1) (p1 : (a+c+e)%2=1) :
    ∃ s0 s1 s2 s3 : Int,
      0≤s0 ∧ 0≤s1 ∧ 0≤s2 ∧ 0≤s3 ∧
      a=1+s0+s1 ∧ b=1+s0+s2 ∧ c=1+s0+s3 ∧
      d=1+s1+s2 ∧ e=1+s1+s3 ∧ f=1+s2+s3 := by
  refine ⟨(a+b-d-1)/2,(a+d-b-1)/2,(b+d-a-1)/2,(c+e-a-1)/2,?_⟩
  omega

-- In the additive model, opposite-segment endpoint minimization separates
-- into two independent comparisons and has exactly one minimizer.
theorem independent_minima (a b c d : Int) (hab : a<b) (hcd : c<d) :
    a+c<a+d ∧ a+c<b+c ∧ a+c<b+d := by omega

theorem odd_halves (p q : Int) (h : (p+q)%2=1) : p≠q := by omega

-- Number of subdivisions and cyclomatic rank for the additive tetrahedron.
theorem tetra_order (s0 s1 s2 s3 : Nat) :
    4+(s0+s1)+(s0+s2)+(s0+s3)+(s1+s2)+(s1+s3)+(s2+s3)
      = 4+3*(s0+s1+s2+s3) := by omega

theorem small_tetra_weights (a b c d : Nat) (hab : a≤b) (hbc : b≤c)
    (hcd : c≤d) (hn : 4+3*(a+b+c+d)≤13) (hp : a+b+c+d>0) :
    (a,b,c,d)=(0,0,0,1) ∨ (a,b,c,d)=(0,0,0,2) ∨
    (a,b,c,d)=(0,0,1,1) ∨ (a,b,c,d)=(0,0,0,3) ∨
    (a,b,c,d)=(0,0,1,2) ∨ (a,b,c,d)=(0,1,1,1) := by
  have ha : a=0 := by omega
  have hb : b=0 ∨ b=1 := by omega
  have hc : c=0 ∨ c=1 := by omega
  have hd : d=1 ∨ d=2 ∨ d=3 := by omega
  rcases hb with hb|hb <;> rcases hc with hc|hc <;> rcases hd with hd|hd|hd <;>
    subst a <;> subst b <;> subst c <;> subst d <;> first | decide | omega

-- Subcubic noncycle blocks have beta=(number of cubic kernel vertices)/2+1.
theorem rank_two_impossible (k e beta : Nat) (h : 2*e=3*k)
    (hr : beta+k=e+1) (hk : k≥4) : beta≥3 := by omega

theorem long_cactus_budget (beta extra n : Nat) (hbeta : 4≤beta)
    (hlong : extra≥2) (hn : 3*beta+extra≤n) : n≥14 := by omega

theorem two_noncycle_blocks_budget (a b n : Nat) (ha : a≥7)
    (hb : b≥7) (h : a+b≤n) : n≥14 := by omega

#print axioms midpoint_tie
#print axioms switch_separation
#print axioms cross_parity
#print axioms additive_lengths
#print axioms independent_minima
#print axioms odd_halves
#print axioms tetra_order
#print axioms small_tetra_weights
#print axioms rank_two_impossible
#print axioms long_cactus_budget
#print axioms two_noncycle_blocks_budget
end WeightedKernel81
