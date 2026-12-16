import Std

namespace ThirdBandRank131

-- The D=3 outside-coset count at quotient order five.
theorem five_coset_interior (p r : Int) (_hp : 5 <= p) (_hr : 1 <= r)
    (hr' : r <= p-2) : (3*p+r+1)/5+(r+1)/5 < p := by omega

theorem five_coset_endpoint (p : Int) (_hp : 5 <= p) :
    (4*p+1)/5+(p+1)/5 <= p := by omega

theorem five_singular (p : Nat) (hp : Not (p%5 = 0)) :
    p%5=4 \/ (2*p)%5=4 \/ (3*p)%5=4 \/ (4*p)%5=4 := by
  have h : p%5=1 \/ p%5=2 \/ p%5=3 \/ p%5=4 := by omega
  rcases h with h | h | h | h <;> omega

theorem five_coset_inside (p r : Int) (_hp : 5 <= p) (_hr : 1 <= r)
    (hr' : r <= p) (hp' : Not (p%5 = 0)) :
    (3*p+r)/5+r/5 < p := by
  have h1 : (3*p+r)/5 <= (4*p)/5 := by omega
  have h2 : r/5 <= p/5 := by omega
  have h3 : (4*p)/5+p/5 < p := by
    have h : p%5=1 \/ p%5=2 \/ p%5=3 \/ p%5=4 := by omega
    rcases h with h | h | h | h <;> omega
  omega

theorem no_penultimate (p : Int) (h : Not (p%3 = 0)) : Not ((4*p-1)%3 = 2) := by omega

theorem large_quotient_margin (p : Int) (h : 11 <= p) : 5*p+14 < 7*p := by omega

-- The exact endpoint elimination used in the affine certificate; no
-- primality assumption, and the length of the target progression is 3,4,5.
theorem endpoint3 (p r T A B e0 e1 DS : Int)
    (h0 : A=3*(3*p+r)-3*T-3*p+e0-DS)
    (h1 : B=3*T+3*p+e1-DS) :
    3*r=A+B-9*p-e0-e1+2*DS /\ 3*T=B-3*p-e1+DS := by omega

theorem endpoint4 (p r T A B e0 e1 DS : Int)
    (h0 : A=4*(3*p+r)-4*T-6*p+e0-DS)
    (h1 : B=4*T+6*p+e1-DS) :
    4*r=A+B-12*p-e0-e1+2*DS /\ 4*T=B-6*p-e1+DS := by omega

theorem endpoint5 (p r T A B e0 e1 DS : Int)
    (h0 : A=5*(3*p+r)-5*T-10*p+e0-DS)
    (h1 : B=5*T+10*p+e1-DS) :
    5*r=A+B-15*p-e0-e1+2*DS /\ 5*T=B-10*p-e1+DS := by omega

#print axioms five_coset_interior
#print axioms five_coset_endpoint
#print axioms five_singular
#print axioms five_coset_inside
#print axioms no_penultimate
#print axioms large_quotient_margin
#print axioms endpoint3
#print axioms endpoint4
#print axioms endpoint5
end ThirdBandRank131
