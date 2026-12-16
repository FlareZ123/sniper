import Std
namespace OrbitSplit112
set_option exponentiation.threshold 300

-- Adjacent-pair accounting: S positive-even touched pairs and J long events.
theorem active_short (S J short : Nat) (hs : S≤short+J) : S-J≤short := by omega

theorem high_part (R k J S short : Nat) (hk : k=R/4) (hS : k<S)
    (hJ : J=0) (hs : S≤short+J) : R<4*short := by omega

theorem sparse_long (R k J S short : Nat) (hk : k=R/4) (hS : k<S)
    (hJ : 8*J≤R) (hs : S≤short+J) : R<8*short := by omega

-- ((2/3) * 3^(1/4))^8 = 256/729 < 4/11 < exp(-1).
theorem chernoff_constant : 256*11 < 729*4 := by decide

-- Exact dyadic base at t=2^38, log(t)<27. Analytic monotonicity handles t larger.
theorem chain_base : (50*27:Nat)^18 ≤ 2^190 := by decide
theorem projection_base : (270:Nat)^32 ≤ 2^259 := by decide
theorem exterior_base : 8*(27+2) ≤ (2:Nat)^19 := by decide
theorem wide_base : 9*27 ≤ (2:Nat)^19 := by decide
theorem small_e_base : 12*577^2 ≤ (2:Nat)^38 := by decide

theorem cluster_exponent (b e : Nat) (hb : 9*e≤4*b) :
    9*(b-e/2)≥7*b := by omega

theorem projection_deficit (e : Nat) (he : 256≤e) :
    128*((e+1)/2-2)≥63*e := by omega

theorem residual_split (b e : Nat) (hb : 4*b<9*e) (he : e≤256) : b+1≤577 := by omega

theorem chain_exterior_count (e H J v low : Nat) (h : e≤2*H+2*J+v+low) :
    e-(2*H+2*J+v)≤low := by omega

#print axioms active_short
#print axioms high_part
#print axioms sparse_long
#print axioms chernoff_constant
#print axioms chain_base
#print axioms projection_base
#print axioms exterior_base
#print axioms wide_base
#print axioms small_e_base
#print axioms cluster_exponent
#print axioms projection_deficit
#print axioms residual_split
#print axioms chain_exterior_count
end OrbitSplit112
