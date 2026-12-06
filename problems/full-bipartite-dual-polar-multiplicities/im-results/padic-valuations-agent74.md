# Defining-characteristic valuations and p-adic spectral stabilization

Agent 74, 2026-12-06. Distinct arithmetic companion to Problem 7.13, following A11's exact multiplicity formula (proof-agent11.md, blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6) and the Director's rank recurrence (rank-recurrence-director.md, blob fef7c13a11de5ce26fbd42ef8fc06b693b83b55b). All statements below are unconditional arithmetic theorems for q=p^f, E=p^g, f,g positive integers; their geometric interpretation is conditional on the original candidate's formula. Includes every non-bipartite dual-polar parameter family. No new original solution count or independent A/B vote; novelty beyond the project is not adjudicated.

## 1. Exact valuation and leading unit of F_t

Let p be prime, C_n=prod_{s=1}^n (1-q^s), G(n,j) the Gaussian coefficient, zero outside 0<=j<=n. Write v(x)=v_p(x). Every C_n and G(n,j) in range is a p-adic unit congruent to 1 mod p, by the Gaussian factorial formula. Use the already derived F_t inversion

    F_t = sum_{a+b=t} (-1)^b G(t,a) E^a q^(binom(a,2)+binom(b,2)).          (1)

The following formulas give the *exact* valuation and leading unit, without any recurrence or possible unresolved cancellations.

**Nonintegral e=g/f.** For a=0,...,t set

    W(a)=g*a+f*(binom(a,2)+binom(t-a,2)).

Its successive differences are g+f*(2a+1-t), strictly increasing, never zero because f does not divide g. Hence there is a unique minimum a_* (nearest integer to (t-e)/2, clipped to [0,t]); the strict convexity gives this directly, including boundaries. Only this summand survives after dividing by p^W(a_*) and reducing mod p. Thus

    v(F_t)=W(a_*),  F_t/p^v(F_t) = (-1)^(t-a_*) mod p.                   (2)

In particular for e=1/2 and t=2k or 2k+1, the minimizer is a=k, with valuations f*k*(k-1)+g*k and f*k^2+g*k respectively. For e=3/2 and t=2k>=2, the minimizer is a=k-1, with valuation f*(k^2-k+1)+g*(k-1); for t=2k+1 it is a=k, with valuation f*k^2+g*k. F_0=1 separately.

**Integral e=g/f>=1.** The naive sum (1) may have two tied minima and cancel; do not assume its tropical minimum is exact. Define B_q(x)=sum_{n>=0} q^binom(n,2) x^n/C_n as a formal power series over Q. Coefficient comparison gives B_q(x)=(1+x)B_q(qx). Also

    B_q(y)B_q(-y) = B_(q^2)(-y^2),

since the left side has constant term one and satisfies H(y)=(1-y^2)H(qy), which uniquely determines coefficients. From (1),

    sum_t F_t*x^t/C_t = B_q(q^e x)B_q(-x)
        = B_(q^2)(-q^(2e)x^2) prod_{j=0}^{e-1}(1-q^j x).

Expanding the finite product by the finite q-binomial identity and comparing coefficients gives

    F_t = sum_{j+2k=t, 0<=j<=e, k>=0}
       (-1)^(j+k) q^[binom(j,2)+k*(k-1+2e)]
       G(e,j) C_t / prod_{s=1}^k(1-q^(2s)).                           (3)

All remaining factors are p-adic units congruent to one. The exponent V(j,k)=binom(j,2)+k*(k-1+2e) changes, as j advances by 2 and k retreats by 1, by

    V(j+2,k-1)-V(j,k)=2j-2k+3-2e.

This is an odd integer, increasing by six on each advance. Thus there is again a unique minimizing pair (j_*,k_*), and

    v(F_t)=f*V(j_*,k_*),  F_t/p^v(F_t) = (-1)^(j_*+k_*) mod p.           (4)

Equations (2) and (4) are valid for all positive f,g, not just geometric families. They are constant-size arithmetic minimizations (clipped nearest integer on a lattice); no enumeration in t is required. In particular for e=1, t=2k or 2k+1, v=f*k*(k+1), leading signs (-1)^k and (-1)^(k+1). For e=2, t=2k>=2, the minimizing j=2 and k'=k-1 gives v=f*(k^2+k-1), sign (-1)^(k-1); for t=2k+1 the j=1 term gives v=f*k*(k+3), sign (-1)^(k+1). F_0=1.

## 2. All module multiplicities and p-unit adjacency multiplicities

For the interval indexed by t and h, with N=D-t and 0<=h<=N/2, A11's nonzero multiplicity is

    M(D,t,h)=G(D,t) F_t [G(N,h)-G(N,h-1)].

For h>=1 the factorial formula gives

    G(N,h)-G(N,h-1)
       = G(N,h-1) q^h (1-q^(N-2h+1))/(1-q^h).

The bracket has exact valuation f*h and normalized leading unit 1 mod p. This also holds at h=0, where the bracket is 1. Consequently v(M)=v(F_t)+f*h and its normalized leading unit is exactly that of F_t. In particular the valuation is zero only for h=0 and t=0,1. Formula (1) already implies F_0=1, F_1=E-1=-1 mod p, and F_t=0 mod p for t>=2: for t=2 either a=0 and b=2 contributes q or a>=1 contributes E; for t>=3 at least one of a,b is >=2.

For i=0,...,2D and r=min(i,2D-i), write

    m(D,i)=sum_{t+2j=r} G(D,t) F_t G(D-t,j).                            (5)

All Gaussian coefficients here are units 1 mod p. Exactly one of t=0,1 is present, determined by parity, so m(D,i)=(-1)^i mod p. Thus *every adjacency eigenvalue multiplicity*, including the nullity, is coprime to p. This is stronger than nonvanishing and independent of the real asymptotic law.

## 3. Uniform p-adic edge and bulk congruences

Use the p-adic field Q_p. All products below converge to units except B_q(-1)=0. Set

    C_inf=prod_{s>=1}(1-q^s),
    L=prod_{s>=0}(1-E*q^s)*prod_{s>=1}(1+q^s)/C_inf,
    a_t=F_t/C_t,
    edge_r=sum_{t+2j=r} a_t/C_j,
    delta=max(0,f-g),  k=floor(r/2).

The constant L is a p-adic unit (L=1 mod p). For every D and i as above, we prove the following two uniform bounds:

    v_p(m(D,i)-(-1)^r L) >= f*(k+1)-delta;                              (B)
    v_p(m(D,i)-edge_r) >=
       f*(D-k+1)-delta   if r even,
       f*(D-k)           if r odd.                                      (E)

Here valuation of zero is +infinity. Thus at fixed distance r from either spectral edge there is a p-adic edge limit with exponential precision in rank; as the distance r grows the bulk coefficients stabilize, up to alternating sign, with exponential precision in r, uniformly in D. These are p-adic statements, not bounds on real relative error.

**Valuation estimates.** From (1), v(F_(2l)) >= f*l-delta for l>=0, and v(F_(2l+1))>=f*l. For even t=2l with l>=2, the two binomial exponents have sum at least l(l-1)>=l (minimized by a=b=l); for l=1 each summand is divisible by p^min(f,g); l=0 is trivial. For odd t=2l+1 the binomial sum is at least l^2>=l. This also proves quadratic growth of v(a_t), so parity sums converge absolutely p-adically. No use of exact valuation formulas (2),(4) is needed here.

**Edge bound.** The exact factorial identity gives

    m(D,i)=sum_{t+2j=r} (a_t/C_j) * C_D/C_(D-t-j).

The last quotient is congruent to 1 mod p^[f*(D-t-j+1)]. For r=2k, t=2l, j=k-l, the valuation of the corresponding edge error is at least f*l-delta+f*(D-k-l+1)=f*(D-k+1)-delta. For r=2k+1, t=2l+1, j=k-l, it is at least f*l+f*(D-k-l)=f*(D-k). Summing establishes (E). Empty products, t+j=D and D=0 cause no exception.

**Bulk bound.** Since C_j and C_inf are units, 1/C_j-1/C_inf is divisible by p^[f*(j+1)]. If r=2k or 2k+1 and t=r mod 2 with t<=r, the edge term replacement by a_t/C_inf therefore has valuation at least f*(k+1)-delta (for odd r the stronger f*(k+1) holds). The omitted same-parity tail t>=r+2 satisfies the same estimate by the bounds on F_t. Thus edge_r differs from (sum_{t=r mod 2} a_t)/C_inf by the stated precision, strengthened to f*(k+1) for odd r. For r<=D the edge bound (E) is at least f*(k+1)-delta in both parities.

It remains to evaluate the parity sums. The defining B_q series converges for x=+/-1 and +/-E, by quadratic valuation growth. Its functional equation can be iterated, and B_q(q^n x)->1, proving B_q(x)=prod_{s>=0}(1+q^s x) at these arguments. By (1),

    sum_t a_t = B_q(E)B_q(-1)=0,
    sum_t (-1)^t a_t = B_q(-E)B_q(1)
      = 2*prod_{s>=0}(1-E*q^s)*prod_{s>=1}(1+q^s).

The even and odd sums are therefore plus/minus the indicated product, in Q_p even at p=2 (division by 2 is legitimate and the explicit result is integral). After dividing by C_inf this is exactly (-1)^r L. This proves (B), including the stronger f*(k+1) for odd r. Notice the fixed-edge generating series is also explicit:

    sum_{r>=0} edge_r z^r = A_q(z^2) B_q(Ez) B_q(-z),
    A_q(x)=sum_n x^n/C_n=prod_{s>=0}(1-q^s x)^(-1),

as formal series over Q_p (the product converges coefficientwise). Factor the s=0 terms to obtain (1+Ez)/(1+z) times prod_{s>=1}(1+Eq^s z)(1-q^s z)/(1-q^s z^2). This explains the alternating bulk plateau. In the e=1 family L=prod_{s>=1}(1+q^s); in e=2 it is that product divided by 1-q.

## 4. Geometric consequences, limitations, and reproducibility

If A11's source multiplicity formula is accepted, these are exact statements about every module and eigenvalue in the literal full-bipartite graph. In particular from the source eigenvalue formula, the nonzero squared eigenvalues indexed by r<D are E*q^r*[D-r]_q^2, so their p-valuations are exactly g+f*r. The characteristic polynomial is X^m(D,D) times the product of (X^2-E*q^r*[D-r]_q^2)^m(D,r), r=0,...,D-1. Thus modulo p the characteristic polynomial is a pure power of X, and the adjacency matrix is nilpotent modulo p of index at most 2D+1, by its characteristic-zero minimal polynomial reduced modulo p. A geodesic from the base vertex to layer D has [D]_q! reverse flags (source intersection numbers C_j=[j]_q). Its (A^D) entry is nonzero mod p, so nilpotence index is at least D+1. These initial bounds are superseded by the independent geometric [modular Jordan frontier theorem](modular-jordan-frontier-agent74.md): index exactly 2D+1, unique top block, exact high-power ranks and second-largest block size. Characteristic-zero thin modules do not justify reduction of an eigenbasis modulo p.

[Python exact checker](../sims/dual_padic_agent74.py): 90 prime-power parameter triples (p=2,3,5; 1<=f<=4; 1<=g<=3f), rank 0..24, 2250 exact F valuations/leading units and direct inversion checks, Gaussian-difference units, 56250 spectral coefficients each checked for unit, bulk and edge congruences via the division-free rank recurrence. PASS locally. [Lean scalar arithmetic](../sims/PadicDualPolar74.lean): ten named theorems (unique-lowest-power leading unit, both first-difference identities, strict increase/nonzero, and precision exponents), Lean 4.36.0-rc2 PASS; only propext, Classical.choice, Quot.sound. Not an end-to-end formalization of Gaussian formulas, infinite products or geometry. Both are corroboration; the proofs above are unbounded.

External priority for this arithmetic companion is not assessed; the q-binomial and p-adic product tools are classical. Independent review welcome; no effect on the original P7.13 review/priority gates or count. The full modular Jordan type beyond the high-power frontier remains a further structural direction, distinct from A78's characteristic-zero eigenspace investigation.
