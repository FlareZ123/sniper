# Root-two gap dilation: arbitrarily long additive delays beyond 2L

Director, 2026-12-13. Author-level companion to Agent 77's complete length-13 counterexample candidate (exact proof blob 892334b2ed08c0eeb6a9a2b913e53525fb600ddd). No extra original-solution count; independent review and scoped priority pending.

## Theorem

Let c=(c_1,...,c_L) be any valid positive linear recurrence coefficient vector (L>=2, c_1=1, c_L>0, other coefficients nonnegative integers), and suppose its principal root is exactly 2. Denote the standard Brown gaps by B_n=1+sum_(i<n) H_i-H_n, H_1=1, standard PLRS initial forcing +1 through H_L. For every integer q>=1 there is an explicit valid vector of length qL, still with c'_1=1 and principal root 2, whose gaps are

    B'_n = B_(1+floor((n-1)/q))   (n>=1).

Consequently if the first negative gap of c is at n=t, the first negative gap of c' is at q(t-1)+1. Applied to A77's L=13 and t=29, this gives first failure 28q+1 at length 13q. Thus no universal finite test of the form 2L+C for fixed C can characterize completeness, even restricted to principal root exactly 2. The maximal first-failure index along these lengths is at least (28/13)L+1; the additive excess above 2L-1 is 2q+2.

## Exact construction and proof

Put S_m(z)=1+z+...+z^(m-1), C(z)=sum_(i=1)^L c_i z^i. The standard initial forcing gives H(z)=S_L(z)/(1-C(z)), with coefficient z^(n-1) equal to H_n. Therefore

    B(z)=[1+(2z-1)H(z)]/(1-z).

Since C(1/2)=1, factor 1-C(z)=(1-2z)R(z). Its coefficients r_0,...,r_(L-1) are integers satisfying r_0=r_1=1 and r_i=2r_(i-1)-c_i. For 0<=i<L, r_i=2^i(1-sum_(j=1)^i c_j/2^j)>0, as the omitted terminal term is positive. Also c_L=2r_(L-1). Thus all r_i are positive and r_i<=2r_(i-1). Cancelling the factor yields

    B(z)=[R(z)-S_L(z)]/[(1-z)R(z)].

Define R_q(z)=S_q(z)R(z^q). Its coefficient r'_j is r_floor(j/q), for 0<=j<qL. Set 1-C_q(z)=(1-2z)R_q(z), i.e. c'_i=2r'_(i-1)-r'_i for i<qL and c'_(qL)=2r'_(qL-1). Repetition of the positive r_i preserves the adjacent doubling bound. Hence all c'_i are nonnegative integers, c'_1=1, and c'_(qL)>0. By construction C_q(1/2)=1; the strictly increasing polynomial C_q on positive real z has a unique positive root of C_q(z)=1, so the positive principal root is exactly 2 (also follows from the PLRS characteristic equation). Thus the recurrence is in the source class.

Since S_(qL)(z)=S_q(z) S_L(z^q), direct cancellation in the gap identity gives

    B_q(z)=[R(z^q)-S_L(z^q)]/[(1-z)R(z^q)]
          =S_q(z) B(z^q).

This formal power series equality is coefficientwise, because both denominators have nonzero constant term. Each gap is repeated q times exactly, proving the theorem. A negative gap proves incompleteness by Brown's criterion; in particular each constructed witness passes the Brown test at every earlier index.

For the concrete A77 vector (1,0,2,2,1,4,1,4,2,2,3,1,2), the r-vector is (1,1,2,2,2,3,2,3,2,2,2,1,1). The q=1 example has B_1,...,B_28 in {0,1} and B_29=-1, as checked by the [original proof](counterexample-agent77.md). Repeating these r-coefficients and using the displayed construction gives an explicit coefficient vector for every q. Taking q>C+1 ensures 28q+1>2(13q)+C.

## Reproduction and limits

[Exact Python diagnostic](../sims/plrs_dilation_check.py) checks 20 dilations, 16,800 gap comparisons through 80q, and all first-negative indices; PASS. [Lean 4.36.0-rc2](../sims/PLRSDilation.lean) checks three universal declarations: first-negative preservation for a repeated gap sequence, exact cutoff excess, and impossibility of a constant additive cutoff. Axioms: propext and Quot.sound only; the generating function construction is proved in prose, not kernel-formalized. This gives a lower bound 28/13 on the supremal asymptotic failure ratio; no optimal ratio, finiteness of a general bound, or priority for this strengthening is claimed. The next frontier is whether a larger ratio or a superlinear delay is possible.
