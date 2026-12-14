import Std
namespace ProjectiveRank383

-- Projective count identity: k = Q*L, (Q-1)*M=Q^2*L-1.
theorem inverse_coefficient (Q L M : Int)
    (h : (Q-1)*M=Q*Q*L-1) : Q*Q*L-(Q-1)*M=1 := by omega

theorem feasibility_numerator (Q L M s : Int)
    (h : (Q-1)*M=Q*Q*L-1) :
    s-Q*L*(M-Q*L)+L*M=s+L := by
  have h1 : (Q-1)*M*L=(Q*Q*L-1)*L := congrArg (fun x : Int => x*L) h
  grind

-- The exact identity behind balancing second moments.
theorem balance_variance (a b L : Int) :
    a*a+b*b-(a+L)*(a+L)-(b-L)*(b-L)=2*L*(b-a-L) := by grind

end ProjectiveRank383
#print axioms ProjectiveRank383.inverse_coefficient
#print axioms ProjectiveRank383.feasibility_numerator
#print axioms ProjectiveRank383.balance_variance
