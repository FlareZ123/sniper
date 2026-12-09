import Std

/- Scalar algebra for the all-negative lattice theorem. The infinite series,
   q-binomial identities and probability construction remain analytic. -/
namespace ShiftLattice96

theorem shiftParameter (a E q b p : Rat)
    (ha : a*E=1) (hp : a*b*p=1) :
    (1-p)*(b+q)=(b-E)*(1+a*q*p) := by
  have h1 := congrArg (fun x : Rat => x*p) ha
  have h2 := congrArg (fun x : Rat => x*E) hp
  have h3 := congrArg (fun x : Rat => x*q) hp
  grind

theorem sourceLessOne (b E q : Rat) (hE : 0<E) (hq : 0<q) (hb : E<b) :
    0 < b-E ∧ b-E < b+q := by grind

theorem evenExponent (j v : Int) :
    (j+1+v)^2-(j+1)^2=2*(j+1)*v+v^2 := by grind

theorem oddExponent (j v : Int) :
    (j+1+v)*(j+2+v)-(j+1)*(j+2)=(2*j+3)*v+v^2 := by grind

theorem completeSquare (k d n : Int) :
    -(k-d)^2+4*k*n-4*d*n-4*n^2=-(k-d-2*n)^2 := by grind

#print axioms shiftParameter
#print axioms sourceLessOne
#print axioms evenExponent
#print axioms oddExponent
#print axioms completeSquare
end ShiftLattice96
