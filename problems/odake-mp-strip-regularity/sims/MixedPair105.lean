import Std

def energy (n delta : Rat) : Rat := n*(n+1-2*delta)

theorem mixed_energy (d e delta : Rat) :
    energy e (-delta) - energy d delta + 2*delta = (d+e+1)*(e-d+2*delta) := by
  unfold energy
  grind

theorem shifted_coefficient_sum (a aStar b bStar : Rat) :
    (-(aStar)*(b-1) - a*(bStar-1)) - (-(a-1)*bStar -(aStar-1)*b)
      = a+aStar-b-bStar := by grind

theorem cross_not_same_resonance (d e k T : Int) (hd : d>=0) (he : e>=0) (hk : k>=0)
    (hc : T=d-e) : T ≠ d+k+1 ∧ -T ≠ e+k+1 := by omega

theorem cross_reflected_gap (d e k T : Int) (hT : T=d+k+1) : e-k+T=d+e+1 := by omega

theorem positive_winding_window (d e D : Rat) (hd : 0<=d) (h : e-d+D>0) : -D<e+1 := by grind

theorem negative_winding_window (d e D : Rat) (he : 0<=e) (h : e-d+D<0) : D<d+1 := by grind

theorem reflection_positive (d e k D : Int) (hd : 0<=d) (he : 0<=e) (hD : D=d+k+1) :
    e-k+D>0 := by omega

theorem zero_index_cases (rp rq : Nat) (hq : rq<=1) (h : rq=rp+1) : rp=0 ∧ rq=1 := by omega

#print axioms mixed_energy
#print axioms shifted_coefficient_sum
#print axioms cross_not_same_resonance
#print axioms cross_reflected_gap
#print axioms positive_winding_window
#print axioms negative_winding_window
#print axioms reflection_positive
#print axioms zero_index_cases
