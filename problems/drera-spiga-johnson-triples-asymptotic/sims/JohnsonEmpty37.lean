import Std
namespace JohnsonEmpty37

-- A0/A1: without/with an AAA edge.  B10/B11: without/with a B1-B1 pair.
-- C is B0.  eA,eB count A/B1 incidences in non-AAA edges of size >= 3.
-- D is the sum of all nonnegative vertex and nonempty-edge charge deficits.
theorem empty_deficit (a0 a1 b10 b11 c eA eB D l : Nat)
    (hl : l=a0+a1+b10+b11+c)
    (ha : a1 ≤ b10+eA)
    (hb : b11 ≤ 2*a0)
    (hc : b11 ≤ c+eB)
    (hd : a0+2*b10+c+eA+eB ≤ D) : 3*l ≤ 5*D := by omega

theorem empty_bound (a0 a1 b10 b11 c eA eB D l m : Nat)
    (hl : l=a0+a1+b10+b11+c)
    (ha : a1 ≤ b10+eA)
    (hb : b11 ≤ 2*a0)
    (hc : b11 ≤ c+eB)
    (hd : a0+2*b10+c+eA+eB ≤ D)
    (hcharge : 24*(m-1)+D=39*l) : 5*(m-1) ≤ 8*l := by
  have h := empty_deficit a0 a1 b10 b11 c eA eB D l hl ha hb hc hd
  omega

-- Pointwise charge slack for large non-AAA edges.  The integer variables
-- a,b,c count A, B1, B0 vertices in the edge. For size three the forbidden
-- AAB1 type is excluded explicitly, as is AAA.
theorem large_edge_slack (a b c : Nat)
    (hsize : 3 ≤ a+b+c) (hAAA : a+b+c=3 → a≤2)
    (hAAB : a=2 → b=1 → c=0 → False) :
    24+a+b ≤ 7*a+10*b+12*c := by
  by_cases ha : a=2
  · by_cases hb : b=1
    · have hc : c≠0 := fun h => hAAB ha hb h
      omega
    · omega
  · omega

theorem global_bound_from_empty (m l : Nat) (hm : 36 ≤ m)
    (h : 5*(m-1) ≤ 8*l) : 24*m ≤ 39*l+10 := by omega

theorem equality_counts (a : Nat) : 5*((8*a+1)-1)=8*(5*a) := by omega

#print axioms empty_deficit
#print axioms empty_bound
#print axioms large_edge_slack
#print axioms global_bound_from_empty
#print axioms equality_counts
end JohnsonEmpty37
