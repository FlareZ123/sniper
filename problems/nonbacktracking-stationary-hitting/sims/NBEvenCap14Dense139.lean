import Std

/-! Rational endpoint checks for the two spectral bounds on small rooted
    14-regular caps. The matrix arguments in the accompanying manuscript
    are analytic; only these finite scalar inequalities are formalized. -/
namespace NBEvenCap14Dense139

def lam : Rat := 13/12
def A (k : Rat) : Rat :=
  let a := 15-k
  a*(a-1)/(14*k*15*(1+14*lam)) +
    a/((a+1)*(1+(k-1)*lam)) +
    k*(k-2)/(14*(a+1)*16*(1+15*lam))
def c : Rat := (2/3-1/14+A 12)/16
def M (r : Nat) : Rat :=
  if r=0 then 0 else max (A (2*(r:Rat))-15*c) ((r:Rat)*(A 2-15*c))
def rhs (n k : Nat) : Rat := ((n:Rat)-1)*(1/14+c)+M (k/2)

def full (n k : Nat) : Rat × Rat × Rat × Rat × Rat :=
  let N := (n:Rat)-1
  let K := (k:Rat)
  let ell := 30-(n:Rat)
  let a := (n:Rat)*K/N
  let v2 := (n:Rat)/N*(K-K*K/N)
  let z := a-v2/ell
  let mu := (14*N-K/N)/(N-1)
  let var := 210*N-K-2*K/N+K*K/N^2-(N-1)*mu^2
  let uc := (N-1)/mu^2+var*(2*ell+mu)/(mu^3*ell^2)
  let U := (1+v2/ell^2)^2/z^2+2*v2/(ell^3*z)+uc
  let H := 1/(K+1)+N/15
  let pen := (K+1)*(max 0 (N/(n:Rat)/a-1/(K+1)))^2
  (H+U-pen, ell, z, mu, var)

def kron (n k : Nat) : Rat × Rat × Rat × Rat :=
  let N := (n:Rat)-1
  let K := (k:Rat)
  let ell := 29-(n:Rat)
  let mu := (14*N-1)/(N-1)
  let var := 210*N-28+K-1-(N-1)*mu^2
  let U := (N-1)/mu^2+var*(2*ell+mu)/(mu^3*ell^2)
  let H := (N-K)/15+K/14
  (H+U+1/K+(K-1)^2/(K*ell^2)-(K-1)/(N+1)^2,ell,mu,var)

def ns : List Nat := [17,18,19,20,21,22,23,24,25,26,27]
def ks : List Nat := [4,6,8,10,12]
def pairs : List (Nat × Nat) := ns.flatMap fun n => ks.map fun k => (n,k)

theorem candidate : c = 19206689/464761920 := by decide +kernel

theorem full_parameters : pairs.all (fun (n,k) =>
  let (_,ell,z,mu,var) := full n k
  decide (0<ell ∧ 0<z ∧ 0<mu ∧ 0<=var)) = true := by decide +kernel
theorem full_margin : pairs.all (fun (n,k) =>
  decide (1/40 < rhs n k-(full n k).1)) = true := by decide +kernel
theorem kron_parameters : ns.all (fun n =>
  let (_,ell,mu,var) := kron n 2
  decide (0<ell ∧ 0<mu ∧ 0<=var)) = true := by decide +kernel
theorem kron_margin : ns.all (fun n =>
  decide (7/1000 < rhs n 2-(kron n 2).1)) = true := by decide +kernel

#print axioms candidate
#print axioms full_parameters
#print axioms full_margin
#print axioms kron_parameters
#print axioms kron_margin
end NBEvenCap14Dense139
