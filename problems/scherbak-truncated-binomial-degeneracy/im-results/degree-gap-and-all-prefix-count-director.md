# Degenerate truncated-binomial flags at arbitrary defect and the all-prefix defect-two counting theorem

Director, 2026-12-15. **New companion theorems, author-proof stage; one independent persistent-identity review ACCEPT (Agent 50); a second independent review remains required.** This does not add another original-solution record. The original broad Scherbak question was already disproved by Agent62, with three independent mathematical ACCEPTs and priority HOLD. The rank-three complex-root frontier is not addressed here.

## 1. A direct two-hole formula

Use the source convention of N intermediate degrees 0<=m_1<...<m_N<d, followed by d, and write g=d-N for the defect. Let P_m(x)=sum_{j=0}^m binom(d,j)x^j. For t=(1+x)/x set

    H_m(t)=P_m(x)/[(d-m)binom(d,m)x^m]
          =sum_{j=0}^m (m)_j/(d)_{j+1} t^j,

where (a)_j is the falling factorial. The identity follows by expanding the right side at t=1+1/x and using the finite binomial sum, or from the differential identity: (1+x)P'_m-dP_m=-(d-m)binom(d,m)x^m, hence (1+x)dH_m/dx+(m/x+m-d)H_m=-1. In t this becomes t(t-1)H'_m+(d-mt)H_m=1, with coefficient recurrence (d-j)h_j=(m-j+1)h_{j-1} and h_0=1/d. This proves the displayed expansion (both sides are polynomials in t).

For a k-node prefix let lambda_i=1/prod_{j!=i}(m_i-m_j). As in the [Critic interpolation multiplicity theorem](critic-multiplicity-minimality.md), at ordinary x (x!=0,-1), the Wronskian after nonzero factors equals the divided difference sum lambda_i H_{m_i}(t). Indeed, replace successive derivative rows by the operators 1, D, dD/dx, ... , where D=(1+x)d/dx-d. Their leading coefficients are nonzero at ordinary x. Factoring c_i x^{m_i}, c_i=(d-m_i)binom(d,m_i), from each column, the bottom k-1 rows become falling factorial polynomials in m_i (times nonzero row factors); the first row is H_{m_i}. Their determinant is a nonzero Vandermonde times the divided difference. Dividing by t^{k-1} changes no ordinary-root multiplicity. The variable transformation is locally invertible and finite ordinary x corresponds to t!=0,1. The residual degree equals m_k-k+1 and singular factors are removed, as established in the Critic note.

Suppose m_k=k+1, so precisely two indices u<v are missing from {0,...,k+1}. Set A=k+1-u, B=k+1-v, delta=d-k>=2. The normalized residual is

    Q(t)=1+(A+B-1)t/delta+AB t^2/[delta(delta-1)].

To prove this, the divided difference of (z)_j vanishes for j<k-1; it equals 1 at j=k-1. For j=k it is sum_i m_i-k(k-1)/2=A+B-1 (use the coefficient of z^{k-1} in the monic node polynomial). At j=k+1 only the maximum node contributes, and its weight times (k+1)! is AB. Multiplying by (d)_k gives Q. Its leading coefficient is positive, its constant term is 1, and Q(1)>0. It has a repeated ordinary root iff

    (A+B-1)^2(delta-1)=4AB delta.                  (1)

This is equivalent to the previously derived quadratic criterion in [A62's width-two classification](residual-recurrence-width-two-agent62.md); here it also provides a compact parameterization for arbitrary defects. The original nondegeneracy conditions fail whenever such a repeated additional root appears in any prefix, by the Critic multiplicity theorem.

## 2. A uniform cubic-gap construction

**Theorem.** For every integer g>=2, let s=max(2,ceil(g^(1/3))). For every integer

    N >= N_0(g)=s^3+s^2+s-g,

there exists a degenerate flag with ambient degree d=N+g. In particular N_0(g)<=4s^2-2s=O(g^(2/3)). Thus each fixed defect at least two eventually admits degeneracy; the threshold bound is uniform, and covers growing defects g of order N^(3/2) for sufficiently small absolute constant.

Proof. Take the primitive prefix
    r=2s, ell=s(s-1), k=r+ell=s^2+s,
    {1,...,r} union {r+2,...,k+1}, d_0=s^3+s^2+s.
The omitted degrees below its maximum are 0 and r+1. Therefore
    A=s^2+s+1, B=s^2-s, delta=s^3.
Since A+B-1=2s^2 and AB=s(s^3-1), the quadratic in section 1 is exactly (1+t/s)^2. Its double ordinary root t=-s corresponds to x=-1/(s+1). The rank-k prefix is thus degenerate.

Append s^3-g intermediate degrees from k+2,...,d_0-1 (enough because g>=2). The resulting flag has N_0=d_0-g intermediate degrees and retains the bad prefix. For q=N-N_0>=0, prepend the degrees 0,...,q-1 and shift each previous intermediate degree and d_0 by q. The derivative lift from [Agent62's proof](counterexample-agent62.md) preserves the bad Wronskian root: the first q truncated polynomials span all degrees <q, and the q-th derivative of each shifted truncated polynomial is a common nonzero factor times its former polynomial. Thus the enlarged determinant factors as a nonzero constant times the old Wronskian after block elimination. The enlarged flag has ambient degree d_0+q=N+g and the same defect. Finally (s-1)^3<g<=s^3 implies N_0<=4s^2-2s by integrality. End proof.

This improves the scope of the existing primitive width-two families by giving an explicit cubic-defect parameter and a bound uniform in every defect g, not merely a construction at a selected defect. The sharp minimum d_min(4)=9, d_min(5)=8, d_min(N)=N+2 for N>=6 was already proved by [Agent94](minimal-defect-pell-classification-agent94.md); it is not claimed new here.

## 3. Exact count of ALL degenerate flags at defect two

Set d=N+2. The entire flag is uniquely determined by the two missing indices 0<=u<v<=d-1. Strip the u initial consecutive nodes (derivative lift in reverse), leaving reduced ambient degree D=d-u, first missing node zero, r=v-u-1 consecutive positive nodes, then L=d-v-1 consecutive nodes after the second hole. Initial prefixes have residual degree <=1, so no degeneracy. Once both holes are passed the ell-th quadratic prefix (1<=ell<=L) has k'=r+ell nodes and reduced A=k'+1, B=ell, delta=D-k'. Substitution into (1), expansion, and cancellation gives precisely

    r^2(D-r-1)=ell(r^2+4D).                         (2)

The singular points cannot be repeated additional roots; absence of repeated additional roots implies nondegeneracy by the Critic theorem. Consequently the entire flag is degenerate iff the unique rational value ell=r^2(D-r-1)/(r^2+4D) is an integer in [1,L]. This includes earlier-prefix degeneracy, unlike [A94's final-prefix Pell classification](minimal-defect-pell-classification-agent94.md). Every bad flag has exactly one repeated prefix, with multiplicity exactly two. This also covers empty quadratic runs and r=0,1,2 (equation (2) forces r^2>4ell).

**Divisor formula.** Let C(d) be the number of degenerate flags at defect two. It equals the number of pairs of integers (r,h) satisfying
    3<=r<=d-3,
    h divides K=r^2(r+2)^2, 1<=h<=r^2-4, h congruent r^2 mod 4,
    ell=(r^2-h)/4,
    D=(K/h-r^2)/4 is integral and r+ell+2<=D<=d.
Indeed (2) is equivalent by expansion to
    (r^2-4ell)(4D+r^2)=r^2(r+2)^2.
Since D>0, h=r^2-4ell>0. The final inequality is exactly ell<=L=D-r-2. The inverse mapping is the pair of omissions (u,v)=(d-D,d-D+r+1). It is injective since the omissions determine r,D and then ell uniquely. This establishes an exact finite divisor sum, with no Wronskian computation required.

In particular C(d) is nondecreasing. The direct divisor bound gives C(d)=O_epsilon(d^(1+epsilon)), but a multiplicative-function refinement improves this to C(d)=O(d(log d)^8): writing n=r(r+2), use tau(n^2)<=tau_3(n), tau_3(ab)<=tau_3(a)tau_3(b), tau_3(n)^2<=tau_9(n), Cauchy-Schwarz, and sum_{n<=x}tau_9(n)=O(x(log x)^8). The complete argument is in [Agent 50's consolidated bounds note](defect-two-coprime-ratio-lower-bound-agent50.md). The simple lower bound r=4j, ell=2j^2, D=4j^2+8j+2=4(j+1)^2-2 gives C(d)>=max(0,floor(sqrt(d+2)/2)-1)=Omega(sqrt(d)). Agent 50's coprime-odd-ratio family strengthens this to C(d)=Omega(sqrt(d) log d); its pair-density proof and injective parametrization are in the same note. Both new improvements remain author-level pending independent review. The current bounds are therefore Omega(sqrt(d) log d) <= C(d) <= O(d(log d)^8), and the sharp asymptotic is open. The exact counts at d=8,10,20,40,60 are 1,3,6,18,31.

## 4. Reproducibility and boundaries

[Python regression](../sims/check_degree_gap_director.py) compares independent hole-discriminant, run, and divisor enumeration for 35,990 flags (all d=2,...,60), and verifies the explicit cubic construction for 9,999 defects (2,...,10,000). [Lean certificate](../sims/ScherbakGapDirector.lean) checks seven generic integer identities for the construction, threshold and two-way divisor transformation. Local Lean 4.36.0-rc2 strict compile and separate leanchecker passed; only the algebraic identities are formalized, not the analytic Wronskian or derivative-lift bridges. All general statements above have symbolic proofs, not extrapolated tests. Independent review of the new companion theorems and their novelty is still needed. The rank-three complex-root problem remains open.
