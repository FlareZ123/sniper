import Lean
open Lean.Grind
set_option maxHeartbeats 0
namespace SingleChord21
variable {R : Type} [CommRing R]

theorem pairParityProduct (e a b d t : R) (h : e*d*t=0) :
    (e*d*b)*t=0 /\ (e*a*b)*d*t=0 := by grind

theorem virtualGood (b a d y w : R) (ha : a=2*y+w)
    (h : b*w=0) : b*a*d=2*(b*y*d) := by grind

variable {K : Type} [Field K]
theorem disjointChords (r s : K) (h2 : Not ((2 : K)=0))
    (h1 : s-1=0) (h0 : r-1=0) : Not (r+s=0) := by grind

theorem affineBudget (p m mu nu n : Nat)
    (hp : 5 <= p) (hm : p <= m) (hmu : 1 <= mu) (hmu' : mu < p)
    (hnu : nu <= mu) (hn : 2*m-1 <= n) :
    2*(p-mu) <= n-mu /\ p-mu <= n-mu-nu /\
    mu+2*(p-mu)+(m+1-p) <= 2*m+1 := by omega

theorem boundaryBudget (p m mu nu n : Nat)
    (hp : 5 <= p) (hm : m=p-1) (hmu : 2 <= mu) (hmu' : mu < p)
    (hnu : nu <= p-2) (hn : 2*p-2 <= n) :
    2*(p-mu) <= n-mu /\ p-mu <= n-mu-nu /\
    mu+2*(p-mu)+(m+1-p) <= 2*m+1 := by omega

theorem boundaryDouble (p mu nu n : Nat)
    (hp : 5 <= p) (hmu : mu <= p-1) (hnu : nu <= mu)
    (hnu' : p-1 <= nu) (hn : n=2*p-2) :
    mu=p-1 /\ nu=p-1 /\ mu+nu=n := by omega

#print axioms pairParityProduct
#print axioms virtualGood
#print axioms disjointChords
#print axioms affineBudget
#print axioms boundaryBudget
#print axioms boundaryDouble
end SingleChord21
