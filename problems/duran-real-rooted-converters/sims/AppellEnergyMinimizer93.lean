import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
open Lean.Grind Std
namespace AppellEnergyMinimizer93
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Removing the real mean minimizes squared complex-root energy. This is
-- the scalar identity used when the background is recentered separately.
theorem centered_pair_split (N n u a c S0 S : R)
    (hN : N = n+2) (ha : N*a = 2*u)
    (hS : S = S0+n*a^2+2*(c-2*u*a+a^2)) :
    N*S = N*S0+2*N*c-4*u^2 := by
  have h := congrArg (fun z : R => z*a) ha
  grind

-- At a zero of the first transfer row, the ratio of the L and P rows is
-- the corresponding ratio of determinants; no division by a basis value.
theorem transfer_ratio (A B C D E F h k : R)
    (hz : A*h+B*k=0) :
    (A*D-B*C)*(E*h+F*k)=(A*F-B*E)*(C*h+D*k) := by
  have hh := congrArg (fun z : R => z*(D*E-C*F)) hz
  grind

theorem transfer_nonzero (A B C D h k : R)
    (hdet : A*D-B*C ≠ 0) (hn : h ≠ 0 \/ k ≠ 0)
    (h1 : A*h+B*k=0) : C*h+D*k ≠ 0 := by
  intro h2
  have h3 := congrArg (fun z : R => z*D) h1
  have h4 := congrArg (fun z : R => z*B) h2
  have h5 := congrArg (fun z : R => z*C) h1
  have h6 := congrArg (fun z : R => z*A) h2
  have hh : (A*D-B*C)*h=0 := by grind
  have hk : (A*D-B*C)*k=0 := by grind
  grind

theorem edge_budget (N m S S0 delta a lam K : R)
    (hS0 : 0 <= S0)
    (hK : 2*K <= N) (hd : -K*S0 <= N*delta)
    (hs : N*S = N*S0 + 2*N*(m+delta)-a^2)
    (hB : N*S <= 2*N*m-lam^2) : lam^2 <= a^2 := by
  have h := OrderedRing.mul_le_mul_of_nonneg_right hK hS0
  grind

-- Energy cost of the background dominates the possible O(S0/N) decrease
-- in the pair contribution once N is larger than the transfer constant.
theorem remove_background (N S S0 Sp K : R)
    (hN : 0 < N) (hK : K < N) (hS0 : 0 < S0)
    (hcompare : N*(Sp-S+S0) <= K*S0) : Sp < S := by
  have h := OrderedRing.mul_lt_mul_of_pos_right hK hS0
  by_cases hn : Sp < S
  · exact hn
  · have hh := OrderedRing.mul_nonneg (show 0 <= Sp-S by grind) (show 0 <= N by grind)
    grind

-- Solving the value and derivative equations at a double zero.
theorem collision_parameters (x a g gp ell ellp delta t : R)
    (hg : gp ≠ 0) (ht : gp*t=g-ellp)
    (hvalue : (x-a)*g+delta-ell=0)
    (hderiv : g+(x-a)*gp-ellp=0) :
    a=x+t ∧ delta=ell+g*t := by
  have h : gp*(x-a+t)=0 := by grind
  grind

theorem collision_converse (x g gp ell ellp t : R)
    (ht : gp*t=g-ellp) :
    (x-(x+t))*g+(ell+g*t)-ell=0 ∧
    g+(x-(x+t))*gp-ellp=0 := by grind

-- Exact Riccati equation for H_m/H_(m-1), in denominator-cleared form.
theorem hermite_riccati (m x P Q g gp : R) (hq : Q ≠ 0)
    (h : P=g*Q) (hd : Q^2*gp=m*Q^2-P*(x*Q-P)) :
    gp=m-x*g+g^2 := by
  have hh : Q^2*(gp-m+x*g-g^2)=0 := by grind
  grind

-- If t=g/g', differentiating 2(m+g*t)-(x+t)^2/N gives this
-- exact stationarity factorization after multiplication by N.
theorem energy_derivative (N x g gp t tp : R)
    (ht : gp*t=g) :
    2*N*(gp*t+g*tp)-2*(x+t)*(1+tp)=2*(1+tp)*(N*g-x-t) := by
  have hh := congrArg (fun z : R => 2*N*z) ht
  grind

-- Pure pair comparison remains feasible near the upper Hermite edge.
theorem pair_feasible (N a c lam : R)
    (hc : N-1 <= c) (hl : lam^2 <= 4*(N-2))
    (ha : a^2 <= lam^2+1) : a^2 < 4*c := by grind

-- Explicit loss from a positive background, using the collision-energy
-- lower bound 2(N-2)(N-1)/N and an O(S0/N) curvature correction.
theorem background_budget (N m S S0 delta a K : R)
    (hN : 2 <= N) (hK : 0 <= K) (hS0 : 0 <= S0)
    (hd : -K*S0 <= N*delta) (ha : a^2 <= 4*(m+delta))
    (hs : N*S=N*S0+2*N*(m+delta)-a^2) :
    2*(N-2)*m+(N-2*K)*S0 <= N*S := by
  have hpos : 0 <= N := by grind
  have hnd := OrderedRing.mul_le_mul_of_nonneg_right hd (show 0 <= N-2 by grind)
  have hKS := OrderedRing.mul_nonneg hK hS0
  have haux : 0 <= N*(N*S-2*(N-2)*m-(N-2*K)*S0) := by
    have hh := OrderedRing.mul_le_mul_of_nonneg_right ha hpos
    have he := congrArg (fun z : R => N*z) hs
    grind
  by_cases hn : 2*(N-2)*m+(N-2*K)*S0 <= N*S
  · exact hn
  · have hneg := OrderedRing.mul_pos (show 0 < N by grind)
      (show 0 < 2*(N-2)*m+(N-2*K)*S0-N*S by grind)
    grind

#print axioms centered_pair_split
#print axioms transfer_ratio
#print axioms transfer_nonzero
#print axioms edge_budget
#print axioms remove_background
#print axioms collision_parameters
#print axioms collision_converse
#print axioms hermite_riccati
#print axioms energy_derivative
#print axioms pair_feasible
#print axioms background_budget
end AppellEnergyMinimizer93
