import Std

/- Arithmetic cores of Agent 1's rank-seven / length-eleven proof.
   Tensor support, Grassmann clique, matrix-space range, and algebra bridges
   are proved analytically in the accompanying manuscript. -/
namespace RankSevenEleven

-- At d >= 11 a one-dimensional active suffix cannot survive a stop
-- whose range dimension is at most four.
theorem lineStop (d l e c t : Nat)
    (hd : 11 <= d) (hl : l <= 4) (he : e + l = d)
    (ht : 1 <= t) (hc : c <= 7) (hct : c = e*t)
    (hQ : d - t <= (7-c)*6) : False := by
  have h7 : 7 <= e := by omega
  have hprod : e <= e*t := by
    calc
      e = e*1 := by simp
      _ <= e*t := Nat.mul_le_mul_left e ht
  have hce : c = 7 := by omega
  have he7 : e = 7 := by omega
  subst c
  subst e
  omega

-- A full active plane and small initial range can only have c=5,t=1,d=11.
theorem planeStop (d l e c t : Nat)
    (hd : 11 <= d) (hl : l <= 2) (he : e+l=d)
    (hc : c <= 7) (ht : 1 <= t) (htc : t <= c)
    (hG : e <= 2*(c-t+1)) (hQ : d-t <= (7-c)*5) :
    d=11 ∧ c=5 ∧ t=1 ∧ l+t <= 3 := by omega

-- A rank-deficient active 3-plane: the auxiliary rank-two compression
-- supplies c >= e-1, which cannot hold.
theorem deficientThree (d l e c : Nat)
    (hd : 11 <= d) (hl : l <= 1) (he : e+l=d)
    (hc : c <= 7) (hH : e-1 <= c) : False := by omega

-- Full active 3-plane at the last stop: only one last-marker direction.
theorem threeStop (d l e c t : Nat)
    (hd : 11 <= d) (hl : l <= 1) (he : e+l=d)
    (hc : c <= 7) (ht : 1 <= t) (htc : t <= c)
    (hG : e <= 3*(c-t+1)) (hQ : d-t <= (7-c)*4) :
    c=4 ∧ t=1 ∧ l+t <= 2 := by omega

-- A rank-six generic hyperplane equality, then a rank-five star.
theorem hyperplaneEquality (d a b j : Nat)
    (hd : 11 <= d) (ha : a <= 6) (hb : b <= 6)
    (hj : 1 <= j) (h : d+j=a+b) :
    d=11 ∧ a=6 ∧ b=6 ∧ j=1 := by omega

theorem starLastMarker (d j : Nat) (hd : 11 <= d)
    (h : d+2*j <= 15) : 1+j <= 3 := by omega

-- For at least seven window-end constraints each marked position covers
-- at most two edges, so three marker letters cannot suffice.
theorem markerCapacity (edges markers l t : Nat)
    (he : 7 <= edges) (hcover : edges <= 2*markers)
    (hind : markers <= l+t) (hsmall : l+t <= 3) : False := by omega

-- Explicit disjoint pairs for the first seven windows, indexed from zero.
theorem matchingK2 :
    ([0,2,1,3,4,6,5,7] : List Nat).Nodup := by decide

theorem matchingK3 :
    ([0,3,1,4,2,5,6,9] : List Nat).Nodup := by decide

theorem matchingKge4 (k : Nat) (hk : 4 <= k) :
    ([0,k,1,k+1,2,k+2,3,k+3] : List Nat).Nodup := by
  simp [List.nodup_cons]
  omega

-- A nonzero exterior witness has n distinct basis letters. Four marked
-- slots in a three-dimensional coordinate subspace cannot be distinct.
theorem fourMarkers (a b c d : Nat)
    (ha : a < 3) (hb : b < 3) (hc : c < 3) (hd : d < 3)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : False := by omega

-- The grade profile at cutoff eleven, and the budget bounding end ranks.
theorem cutoffEleven (w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 : Nat)
    (h1 : 11 <= w1) (h2 : 8 <= w2) (h3 : 8 <= w3)
    (h4 : 8 <= w4) (h5 : 7 <= w5) (h6 : 6 <= w6)
    (h7 : 5 <= w7) (h8 : 4 <= w8) (h9 : 4 <= w9)
    (h10 : 4 <= w10) (h11 : 1 <= w11) :
    66 <= w1+w2+w3+w4+w5+w6+w7+w8+w9+w10+w11 := by omega

theorem endBudget (w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 : Nat)
    (h1 : 11 <= w1) (h2 : 8 <= w2) (h3 : 8 <= w3)
    (h4 : 8 <= w4) (h5 : 7 <= w5) (h6 : 6 <= w6)
    (h7 : 5 <= w7) (h8 : 4 <= w8) (h9 : 3 <= w9)
    (h11 : 1 <= w11)
    (hD : w1+w2+w3+w4+w5+w6+w7+w8+w9+w10+w11 <= 65) :
    w10 <= 4 := by omega

end RankSevenEleven
#print axioms RankSevenEleven.lineStop
#print axioms RankSevenEleven.planeStop
#print axioms RankSevenEleven.deficientThree
#print axioms RankSevenEleven.threeStop
#print axioms RankSevenEleven.hyperplaneEquality
#print axioms RankSevenEleven.starLastMarker
#print axioms RankSevenEleven.markerCapacity
#print axioms RankSevenEleven.matchingK2
#print axioms RankSevenEleven.matchingK3
#print axioms RankSevenEleven.matchingKge4
#print axioms RankSevenEleven.fourMarkers
#print axioms RankSevenEleven.cutoffEleven
#print axioms RankSevenEleven.endBudget
