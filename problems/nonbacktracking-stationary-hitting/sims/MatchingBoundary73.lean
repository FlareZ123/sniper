import Std
namespace MatchingBoundary73

def n (p : Int) := 4*p*p+p-1
def N (p : Int) := 8*p^5+18*p^4-13*p*p+2*p+1

theorem bezout_low (p : Int) : (4*p-1)*n p+(-4*p-1)*(4*p*p-p-1)=2 := by
  simp [n]; grind

theorem bezout_lambda (p : Int) : (13*p-34)*n p+(-52*p-33)*(p*p-3*p+1)=1 := by
  simp [n]; grind

theorem bezout_mean (p : Int) : (-6*p-8)*n p+(12*p+7)*(2*p*p+2*p-1)=1 := by
  simp [n]; grind

theorem bezout_edge (p : Int) : (-232*p^4-594*p^3-202*p*p+279*p+33)*n p+(116*p+65)*N p=32 := by
  simp [n,N]; grind

theorem mod64_edge (k : Int) : ∃ t : Int, N (8*k+5)=64*t+32 := by
  refine ⟨?_, ?_⟩
  · exact 4096*k^5+13952*k^4+18880*k^3+12687*k*k+4234*k+561
  · simp [N]; grind
#print axioms bezout_low
#print axioms bezout_lambda
#print axioms bezout_mean
#print axioms bezout_edge
#print axioms mod64_edge
end MatchingBoundary73
