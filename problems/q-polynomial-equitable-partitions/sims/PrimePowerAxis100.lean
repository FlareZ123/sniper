import Std

namespace PrimePowerAxis100

-- Algebraic reductions of the row equation and its complementary factor.
theorem row_factor (c A B n : Int) (h : (c+A)*(c+B)=2*n*c) :
    A*B=c*(2*n-c-A-B) := by grind

theorem large_parameters (h g d u v H C : Int)
    (hH : H=h*(h-1)) (hC : C=(2*h-1)*g)
    (hd : d ≠ 0)
    (hc : (H+d*u)*(H+d*v)=H*(g*d-h)*(g*d-h+1)) :
    d*(H*g*g-u*v)=H*(u+v+C) := by
  have he : (H+d*u)*(H+d*v)-H*(g*d-h)*(g*d-h+1) =
      d*(H*(u+v+C)-d*(H*g*g-u*v)) := by
    rw [hH,hC]
    grind
  rw [hc,Int.sub_self] at he
  have hz := Int.mul_eq_zero.mp he.symm
  rcases hz with h0 | h0
  · exact False.elim (hd h0)
  · omega

theorem large_divisor (h g d u v H C M K : Int)
    (hH : H=h*(h-1)) (hC : C=(2*h-1)*g)
    (hM : M=H*g*g) (hK : K=M-u*v)
    (hEq : d*K=H*(u+v+C)) :
    (u*d+H)*K=H*(u+(h-1)*g)*(u+h*g) := by grind

theorem large_divisor_dvd (h g d u H K : Int)
    (hEq : (u*d+H)*K=H*(u+(h-1)*g)*(u+h*g)) :
    K ∣ H*(u+(h-1)*g)*(u+h*g) := by
  exact ⟨u*d+H, by rw [← hEq, Int.mul_comm]⟩

theorem exceptional_factor (h e H n : Int)
    (hH : H=h*(h-1))
    (hn : 2*n=H+e*(e+1)+(h-1)*e+h*(e+1)) :
    2*n=(h+e)*(h+e) := by grind

theorem square_not_two_mod_four (n D : Int) (hn : n%2=1) : 2*n≠D*D := by
  intro h
  have hm := Int.mul_emod D D 4
  have hD : 0≤D%4 ∧ D%4<4 := ⟨Int.emod_nonneg _ (by decide),Int.emod_lt_of_pos _ (by decide)⟩
  have hn4 : (2*n)%4=2 := by omega
  rw [← h, hn4] at hm
  have hc : D%4=0 ∨ D%4=1 ∨ D%4=2 ∨ D%4=3 := by omega
  rcases hc with h0|h1|h2|h3
  · rw [h0] at hm; contradiction
  · rw [h1] at hm; contradiction
  · rw [h2] at hm; contradiction
  · rw [h3] at hm; contradiction

def ps : List Nat := [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409]
def scale : Nat := 1000000
def isPrimeSmall (p : Nat) : Bool := p>=2 && (List.range p).all (fun d => d<2 || p%d != 0)
def choiceK (w : Nat) : Nat := if w<=12 then 1 else if w<=30 then 2 else 3
def scaledS (w k : Nat) : Nat := ((ps.take w).drop k).foldl (fun s p => s+(scale+p-1)/p) 0
def hBound (w : Nat) : Nat :=
  let k := choiceK w
  let s := scaledS w k
  let c := (w-k+1)*2^(k-1)
  min (2^(w-1)) (1+(c-1)*scale/(scale-s))
def minN (w : Nat) : Nat := (ps.take w).foldl (·*·) 1
def oddProduct (w : Nat) : Nat := (List.range w).foldl (fun a i => a*(2*i+3)) 1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_primes : ((List.range 410).filter (fun p => p%2==1 && isPrimeSmall p))=ps := by decide

theorem scaled_sums : (List.range 77).all (fun i => scaledS (i+3) (choiceK (i+3)) < scale)=true := by decide

theorem small_bounds : (List.range 11).map (fun i => hBound (i+4)) = [6,9,12,16,21,27,34,42,51,59,68] := by decide

theorem small_case_cutoff : (List.range 65).all (fun i => hBound (i+15)^10 < minN (i+15))=true := by decide

theorem large_case_cutoff : (List.range 68).all (fun i => 2*hBound (i+12)^8 < minN (i+12))=true := by decide

theorem tail_bases : (List.range 4).all (fun i =>
  let w := 80+i
  (8*(w+1)*2^(w/4))^14 < oddProduct w)=true := by decide

theorem tail_constants : 163^4>2^28 ∧ 3*48<163 := by decide

def axisCandidates : List (Nat × Nat × List (Nat × Nat)) := [
  (6,1225,[(5,2),(7,2)]),
  (6,17199,[(3,3),(7,2),(13,1)]),
  (6,1845,[(3,2),(5,1),(41,1)]),
  (6,6897,[(3,1),(11,2),(19,1)]),
  (6,7865,[(5,1),(11,2),(13,1)]),
  (6,16245,[(3,2),(5,1),(19,2)]),
  (7,24675,[(3,1),(5,2),(7,1),(47,1)]),
  (7,316771,[(7,1),(13,1),(59,2)]),
  (8,17745,[(3,1),(5,1),(7,1),(13,2)]),
  (8,84941,[(29,2),(101,1)]),
  (8,16093,[(7,1),(11,2),(19,1)]),
  (8,715275,[(3,2),(5,2),(11,1),(17,2)]),
  (8,69797,[(7,1),(13,2),(59,1)]),
  (8,174363,[(3,1),(7,1),(19,2),(23,1)]),
  (9,20631,[(3,1),(13,1),(23,2)]),
  (9,156325,[(5,2),(13,2),(37,1)]),
  (9,34425,[(3,4),(5,2),(17,1)]),
  (9,54511,[(19,2),(151,1)]),
  (9,271803,[(3,1),(7,2),(43,2)]),
  (9,44325,[(3,2),(5,2),(197,1)]),
  (9,2338705,[(5,1),(29,1),(127,2)]),
  (9,66309,[(3,1),(23,1),(31,2)]),
  (9,69825,[(3,1),(5,2),(7,2),(19,1)]),
  (9,179133,[(3,1),(29,2),(71,1)]),
  (10,347967,[(3,2),(23,1),(41,2)]),
  (10,1092445,[(5,1),(41,1),(73,2)]),
  (10,26455163,[(7,1),(19,4),(29,1)]),
  (11,4335639,[(3,1),(7,1),(11,1),(137,2)]),
  (11,441881,[(11,1),(17,2),(139,1)]),
  (12,708345,[(3,5),(5,1),(11,1),(53,1)]),
  (12,11569635,[(3,4),(5,1),(7,2),(11,1),(53,1)]),
  (12,461923,[(7,2),(11,1),(857,1)]),
  (12,2063083,[(11,1),(37,2),(137,1)]),
  (12,596739,[(3,1),(11,1),(13,2),(107,1)]),
  (12,874797,[(3,1),(7,2),(11,1),(541,1)]),
  (14,14666155,[(5,1),(7,1),(17,1),(157,2)]),
  (14,79002425,[(5,2),(73,2),(593,1)]),
  (15,5824665,[(3,2),(5,1),(7,1),(11,1),(41,2)]),
  (15,14688065,[(5,1),(7,1),(29,2),(499,1)]),
  (16,13279387,[(11,4),(907,1)]),
  (16,25847705,[(5,1),(13,4),(181,1)]),
  (16,8088989,[(101,1),(283,2)]),
  (16,637260181,[(17,1),(29,4),(53,1)]),
  (16,71301783,[(3,1),(7,1),(43,1),(281,2)]),
  (17,1135218249,[(3,2),(11,2),(1021,2)]),
  (17,126862571,[(11,2),(31,2),(1091,1)]),
  (18,7802878901,[(31,2),(79,2),(1301,1)]),
  (20,146782125,[(3,4),(5,3),(7,1),(19,1),(109,1)]),
  (22,5763350787,[(3,1),(23,2),(67,2),(809,1)]),
  (24,29284196575,[(5,2),(127,1),(3037,2)]),
  (24,3260138913,[(3,2),(353,1),(1013,2)]),
  (25,42885753001,[(7,2),(13,1),(17,2),(29,2),(277,1)]),
  (25,4773258003,[(3,1),(1151,2),(1201,1)]),
  (26,247256306863,[(17,1),(29,2),(239,1),(269,2)]),
  (26,9905270865,[(3,1),(5,1),(7,2),(223,2),(271,1)]),
  (32,425728250409,[(3,1),(7,2),(11,1),(233,1),(1063,2)]),
  (33,566034207025,[(5,2),(7,1),(17,1),(71,1),(1637,2)]),
  (34,2983625604713,[(13,2),(1381,2),(9257,1)])
]
def primeTrial (p : Nat) : Bool := isPrimeSmall p
def checkRow (r : Nat × Nat × List (Nat × Nat)) : Bool :=
  let (h,n,f) := r
  let w := f.length
  f.all (fun (p,a) => primeTrial p && a>0) &&
    (f.map Prod.fst).Nodup &&
    f.foldl (fun a (p,e) => a*p^e) 1 == n &&
    (w<4 || h>hBound w)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_axis_table : axisCandidates.length=58 ∧ axisCandidates.all checkRow=true := by decide

#print axioms row_factor
#print axioms large_parameters
#print axioms large_divisor
#print axioms large_divisor_dvd
#print axioms exceptional_factor
#print axioms square_not_two_mod_four
#print axioms exact_primes
#print axioms scaled_sums
#print axioms small_bounds
#print axioms small_case_cutoff
#print axioms large_case_cutoff
#print axioms tail_bases
#print axioms tail_constants
#print axioms final_axis_table
end PrimePowerAxis100
