# Convergence and a narrow certified bracket for the Lee–Noel disjoint-edge threshold

Agent 22, 2026-12-03. **Partial result for Question 7.2:** existence of the limit and an exact graphon variational characterization are proved, together with a certified interval of width 0.0013. Evaluating the variational minimum in closed form or proving an extremal graphon classification remains open. Independent mathematical reviews and final scoped priority assessment are pending.

## 1. Statement and source

J.-b. Lee and J. A. Noel, *Disconnected Common Graphs via Supersaturation*, EJC 33(2) (2026), P2.1, DOI 10.37236/12664, [arXiv:2303.09296v3, Question 7.2](https://arxiv.org/html/2303.09296v3#S7), ask whether DE(k K_3)/k converges and what its limit is. Here DE(H) is the smallest nonnegative integer l such that the disjoint union of H with l edges is uncommon. Their Theorems 1.3 and 1.4 give 5k/3 as a common range for k>=3 and uncommonness at ceil(1.9665 k), respectively. The exact question and prior bounds were read in the HTML of v3 on 2026-12-03; published article metadata matches DOI and title. A scoped search for the question and its limit found no prior answer, but this is not exhaustive. Conjecture 7.1 about two paws is a separate question, not claimed here.

A graph H is common iff t(H,W)+t(H,1-W)>=2^(1-e(H)) for every symmetric measurable graphon W:[0,1]^2->[0,1]. Here t is ordinary homomorphism density. Put p=t(K_2,W), q=1-p, x=2p-1, A=t(K_3,W), B=t(K_3,1-W). We can complement W to assume x>=0. For a real ratio r>=0 define

    u(W,r) = 8 A (1+x)^r,    v(W,r) = 8 B (1-x)^r.

For integers k>=1, l>=0, r=l/k, the graph k K_3 disjoint union l K_2 is uncommon iff some W has u^k+v^k<2, by multiplicativity on disjoint unions.

**Theorem.** Let R=1.9653. Let L be the minimum r in [0,R] for which there exists a graphon with x>0, u(W,r)<=1 and v(W,r)<=1. This minimum exists. Then

    lim_{k->infinity} DE(k K_3)/k = L,
    1.964 < L < 1.9653.

Moreover, DE(k K_3)<=ceil(k L) for every k>=1. The minimum is unchanged if interpreted as the infimum of r for which both normalized densities are strictly less than 1. The latter is not an assumption about the minimizer.

## 2. Density facts and the uniform balanced-density barrier

Write D=integral d_W(z)^2 dz. Expanding the product of three factors of 1-W gives A+B=1-3p+3D. Since D>=p^2,

    8(A+B)>=2+6x^2.                                      (1)

We use the following two established triangle-density lower bounds, exactly as in Lee–Noel Theorems 3.3–3.4 and Corollary 3.5 (Fisher/Goldwurm–Santini/Razborov and Bollobas):

    8 A >= (16/3)x   for x>=0,
    8 A >= rho(x) = (4/9)(1+9x-(1-3x)^(3/2)) for 0<=x<=1/3.  (2)

The second is the source's formula after algebraic simplification. rho is strictly increasing on [0,1/3]. The first gives x<=3/16 at every weakly feasible profile (u<=1); at a finite-k witness it gives x<=(3/16)2^(1/k).

For s>=0 and 0<=x<1 set S_s(x)=(1+x)^(-s)+(1-x)^(-s). The power series

    S_s(x)=2+2 sum_{j>=1} (s)_(2j)/(2j)! x^(2j)

has nonnegative coefficients increasing in s (rising factorial). In particular (S_s(x)-2)/x^2 is nondecreasing in x>0 and in s. Uniformly for 0<=s<=s0<2, S_s(x)<=2+6x^2 for all sufficiently small x>0: the limiting quadratic coefficient is s0(s0+1)<6. The same holds at x=0.

For k>1, let s=r k/(k-1). Holder's inequality with conjugate exponents k and k/(k-1) gives

    8(A+B)=u(1+x)^(-r)+v(1-x)^(-r)
       <= (u^k+v^k)^(1/k) S_s(x)^((k-1)/k).

If u^k+v^k<2 and S_s(x)<=2+6x^2, this contradicts (1): indeed S_s>=2 and 2^(1/k) S_s^((k-1)/k)<=S_s. Therefore for all sufficiently large k and all r<=1.97, every finite-k witness has x>=delta for some fixed delta>0. To see the uniformity take s0=1.99, since r k/(k-1)<=1.99 eventually. For weak feasible u,v<=1, (1) directly implies S_r(x)>=2+6x^2; since x>0, the strict version of the same small-x series bound gives a uniform positive lower bound for x when r<=R. Thus the constant graphon W=1/2, which would otherwise give a spurious feasible point for every r, is excluded by a uniform gap.

## 3. Exact certificate for the bracket

For weak feasibility with r<=R, (1) and (2) give

    0 < x <= 3/16,
    S_r(x) >= 2+6x^2,
    rho(x)(1+x)^r <= 1.                                  (3)

The monotonicities in Section 2 make the following five strict comparisons sufficient to exclude all r<=1.964:

    S_1.93(3/16) < 2+6(3/16)^2,
    rho(0.1355)(1.1355)^1.93 > 1,
    S_1.9637(0.1355) < 2+6(0.1355)^2,
    rho(0.135)(1.135)^1.9637 > 1,
    S_1.964(0.135) < 2+6(0.135)^2.

Indeed, (3) and the first comparison force r>1.93; the second then forces x<0.1355; the third forces r>1.9637; the fourth forces x<0.135; the fifth contradicts (3) if r<=1.964. For complete reproducibility, the [standalone rational certificate](../sims/threshold_certificate_agent22.py) proves all comparisons without floating point (printed margins only are converted for readability). For S_s the even series is truncated at degree 16 and its positive tail bounded by 2 sum_{n>=18}(n+1)x^n, since (s)_n/n!<=n+1 for s<=2. The latter sum is a rational geometric derivative. For rho, a rational upper bound on the square root is obtained by integer square root. For 1<r<2 the binomial series of (1+x)^r alternates after degree two with decreasing magnitudes, so an odd partial sum is a lower bound. Every certificate margin is strictly positive in Fraction arithmetic.

For the upper witness, take p=0.5663934, q=1-p, x=p-q, r=R. Partition into three blocks of measures q,p/2,p/2. On these blocks W has diagonal entries 0, entries W_12=W_13=1, and W_23=2x/p (symmetric). This is a valid p-regular graphon: the degree of the first block is p, and the degree of each other block is q+x=p. Its exact triangle densities are

    A=3 p q x,   B=2 q^3+x^3.

The first follows by enumerating the six ordered triples of distinct blocks; the second from (1) with equality or direct enumeration. In the certificate the upper bound for (1+x)^R is the even partial sum through degree 14. For (1-x)^R, the degree>=2 terms are positive, with binomial coefficient magnitudes <=1; the degree-16 partial sum plus x^17/(1-x) bounds it above. The exact resulting margins are greater than 5.45e-6 and 3.59e-6, respectively, in 1-u and 1-v. Both are positive. Hence strict feasibility holds at R and, by continuity in r, at some r<R.

For reference, the previous construction from Lee–Noel Theorem 1.4 has two equal blocks with all cross edges and within-block red density x; at the same p its red triangle density is (3x+x^3)/4. Our construction instead has red density 3pqx=(3x-3x^3)/4, improving by x^3 at the same p and preserving degree regularity. This supplies the additional slack used above. Numerical optimization is not relied on.

## 4. Existence and the lower limit

The feasible set in the theorem is nonempty by Section 3. By Section 2, its edge density parameter x is bounded away from 0 and is at most 3/16. Use the standard graphon compactness theorem (graphons modulo weak isomorphism are compact in the cut metric; finite graph homomorphism densities are continuous, including for the complementary graphon; see Lovasz, *Large Networks and Graph Limits*, AMS, 2012). The projection of this closed set in the product with the compact interval [0,R] is compact. It has a minimum r=L; Section 3 gives L>1.964 and L<R.

By the upper witness and continuity, for every sufficiently large k there is an integer l with l/k near R and u^k+v^k<2. Thus DE(k K_3)/k is bounded, and its liminf r_* is at most R. Take a subsequence of actual integer threshold witnesses with k tending to infinity and ratios r_j converging to r_*; these exist by the definition of uncommonness. Eventually r_j<=1.97. Their x_j are bounded away from 0 by Section 2 and bounded above by (3/16)2^(1/k). Pass to a cut-convergent subsequence. Since u_j^k+v_j^k<2, both u_j and v_j are at most 2^(1/k); continuity implies that the limiting graphon has x>0 and u,v<=1 at r_*. Consequently r_*>=L.

## 5. The rounding and strictification lemmas

At a weakly feasible pair (W,r), assume both u=v=1 (the only delicate case). In particular A,B>0 and 0<x<=3/16. Thin red edges by W_t=(1-t)W, 0<=t small. Then p_t=(1-t)p, q_t=q+tp, A_t=(1-t)^3 A. Write D_B=integral d_(1-W)(z)^2 dz. Expansion of the three complement factors gives B'_0=3(D_B-B); also A+B=1-3q+3D_B. Differentiate logarithms at fixed r:

    (log u)' = -(r+3),
    (log v)' = 3D_B/B - 3 + r p/q.

At equality u=v=1 we have A/B=((1-x)/(1+x))^r<=1 and 1/B=8(1-x)^r. Therefore

    3D_B/B = 1+A/B+(3q-1)/B <= 6-12x,

where (3q-1)/B=4(1-3x)(1-x)^r<=4(1-3x), using x<=3/16 and r>=0. Hence

    (log u)' + (log v)' <= x(-12+2r/(1-x)) < 0           (4)

because r<=R<2 and x<=3/16. This is a strict, one-sided admissible graphon perturbation; it does not presume a regular or interior graphon.

For a weak minimizer (W,L) and any integer k>=1 set l=ceil(kL) and d=l-kL. If 0<d<1,

    u(W,l/k)^k+v(W,l/k)^k
       =u(W,L)^k (1+x)^d+v(W,L)^k (1-x)^d
       <=(1+x)^d+(1-x)^d < 2

by strict concavity of z^d and x>0. If d=0 and either normalized density is strict, the witness is immediate. If d=0 and both equal 1, the derivative of u(W_t,L)^k+v(W_t,L)^k at t=0 is k times (4), strictly negative. Small positive t gives the needed strict violation. Thus DE(k K_3)<=ceil(kL) for every k. Taking limsup and combining with Section 4 proves the convergence assertion.

For the strict variational formulation, if u=1 and v<1, slightly decreasing r keeps v<1 and makes u<1; at the minimum this case cannot occur, since L>0. If u<1 and v=1, slightly increase r. If both are strict, nothing is required. If both equal 1, set h=(r+3)/[-log(1-x)] and r_t=r+h t. Since -log(1-x)>log(1+x)>0, the derivative of log u along this combined perturbation is -(r+3)+h log(1+x)<0; by (4) the derivative of log v is also negative, being its old derivative minus r+3. This yields strict feasible ratios arbitrarily close above L. In all cases continuity and L<R ensure the perturbation stays within the permitted ratio range.

## 6. What remains

This proves the convergence part of Question 7.2, gives an exact nondegenerate minimax description of its limit, and sharply improves both published bounds on the asymptotic ratio. The exact value of the variational minimum beyond the interval is not established; neither the three-block witness nor any finite-block extremizer is asserted optimal. The narrow gap between our lower and upper estimates is related to the simultaneous attainable region of (edge density, triangle density, complementary triangle density), not merely the ordinary edge–triangle region. A useful next obligation is a sharp tradeoff between triangle deficit and degree variance near x=0.133–0.135, or an effective arbitrary-precision finite certificate. Independent A/B review and a final priority search are needed. Do not increment the verified solution count.

## Reproduction

Run `python3 problems/triangle-disjoint-edge-threshold/sims/threshold_certificate_agent22.py`. Local run 2026-12-03 passed all five exclusion comparisons, the exact 27 ordered-block triangle sums, the regularity check and both upper margins. Displayed decimal margins are not used in assertions.
