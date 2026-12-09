# Dual-polar full-bipartite spectra: rank recurrence, strict unimodality and a limiting law

Director, 2026-12-06. New companion to the complete all-family Problem 7.13 candidate of Agent11 ([frozen proof](proof-agent11.md), blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6). This manuscript gives a simpler positive rank recurrence and qualitative/asymptotic information for every family. It is an author-level companion; the Director's review is supplemental, not one of the two persistent nonauthor votes. No count increment.

## 1. Source scope and mathematical input

Fernández–Maleki–Miklavič–Monzillo, *On the Q-polynomial property of bipartite graphs admitting a uniform structure*, [arXiv:2503.02339v1](https://arxiv.org/pdf/2503.02339), pp. 7, 12–15, 18 (printed), [J. Combin. Des. DOI 10.1002/jcd.22011](https://doi.org/10.1002/jcd.22011). The literal Problem 7.13 asks for the multiplicities of the adjacency eigenvalues of the graph obtained from a non-bipartite dual polar graph by removing the within-distance-layer edges relative to one fixed vertex, with D≥3. This is not a double cover. Use q=b, E=q^e≥2 (including the integral E for half-integral e in the Hermitian cases); let G_q(n,j) be the Gaussian coefficient, zero outside 0≤j≤n. The source's index i runs from 0 to 2D and the eigenvalue is

    θ_i = q^((D+e)/2) (q^((D-i)/2) - q^((i-D)/2))/(q-1).

The exact original PDF text (v1, Theorem 5.2, Eq. 19, Eq. 23 and Problem 7.13) and version-of-record indexed formulas were directly inspected; page-image transport failed. In particular Theorem 5.2 has thin irreducible modules with support a contiguous interval, the action of L,R on the displayed basis, and type determined by endpoint and diameter. The published Eq. 23 gives the same positive LR weight used in A11. A supplemental reconstruction of the decisive trace calculation: an upward k-walk from layer i is a geodesic in the original polar graph because the distance from the base vertex increases by k; every reverse geodesic must decrease the layer on each edge. Hence, with C_j=[j]_q and B_j=E q^j[D-j]_q, the number of ordered upward/downward paths returning to their starting vertex is n_i times the product of the B_j from i through i+k-1 and the C_j from 1 through k. On a thin string [r,s], the corresponding trace factor is the product over a=i+1,...,i+k of E q^(D-s+a-1)[a-r]_q[s-a+1]_q. Dividing by the common E^k q^(ki+binom(k,2))[k]_q!² gives A11's exact interval equation; the own-interval coefficient is positive and all other intervals are longer. The weighted-lattice comparison reproduces these traces because a subspace of rank u has [N-u]_q covers and the reversed chains are all quotient-space flags. The elementary commutator on a subspace lattice gives q^h[a]_q[N-2h-a+1]_q on a string from rank h; shifting by t and weighting each upward edge by sqrt(E q^i) reproduces the source weights exactly. This checks the central geometric bridge. It does not replace independent persistent A/B reviews or final priority adjudication.

A11's formula (2), equivalently without folding the symmetric indices, is

    m_(D,i) = Σ_{t+2j=i, 0≤t≤D, 0≤j≤D-t} G_q(D,t) F_t G_q(D-t,j),
    F_0=1, F_1=E-1,
    F_(t+1)=(E-1)q^t F_t + E q^(t-1)(q^t-1)F_(t-1).

For the derivation below use its equivalent inversion

    F_t=Σ_{a+b=t} (-1)^b G_q(t,a) E^a q^(binom(a,2)+binom(b,2)).

This inversion follows directly from the finite q-binomial theorem and the layer identity Σ_t G_q(i,t)F_t=E^i q^binom(i,2); alternatively substitute into the three-term recurrence via q-Pascal as in A11. The graph-theoretic interpretation below uses the complete candidate; all arithmetic conclusions about the displayed polynomials are unconditional for integer q,E≥2.

## 2. A positive recurrence in the diameter

Let P_D(z)=Σ_{i=0}^{2D} m_(D,i) z^i. Then

    P_0(z)=1, P_1(z)=1+(E-1)z+z²,
    P_D(z)=(1+(E-1)q^(D-1)z+z²)P_(D-1)(z)
           +(q^(D-1)-1)(1+E q^(D-2))z² P_(D-2)(z)       (D≥2). (R)

In particular this computes the full answer to the original multiplicity question in O(D²) integer operations with O(D) stored coefficients, requiring neither Gaussian-binomial tables nor division, and with no graph enumeration. The output integers have O(D² log q+D log E) bits; one may precompute q powers incrementally. Formula (R) is a weighted monomer-dimer recurrence on a path of D labeled positions: a monomer at position j contributes 1+(E-1)q^(j-1)z+z² and a dimer covering j-1,j contributes (q^(j-1)-1)(1+E q^(j-2))z².

Proof: let (q;q)_n=∏_{r=1}^n(1-q^r), with empty product one. Work formally in Q(z)[[x]]; q>1 causes no convergence issue. Define

    A(x)=Σ_{n≥0} x^n/(q;q)_n,
    B(x)=Σ_{n≥0} q^binom(n,2) x^n/(q;q)_n.

Coefficient comparison gives A(qx)=(1-x)A(x), B(x)=(1+x)B(qx). The flag identity converts the four summation indices (a,b,j,c) with a+b+j+c=D, t=a+b, to a q-multinomial. Thus

    H(x)=Σ_{D≥0} P_D(z)x^D/(q;q)_D
        =A(x)A(z²x)B(Ezx)B(-zx).

Consequently

    (1+(E-1)zx-Ez²x²)H(qx)
       =(1-(1+z²)x+z²x²)H(x).

Taking the x^D coefficient and multiplying by (q;q)_D/(q^D-1) yields exactly (R); the factors of 1-q^D cancel with the indicated signs. The D=0,1 initial conditions follow directly. This proves the recurrence for all D. Substituting z=1 proves P_D(1)=∏_{j=0}^{D-1}(1+E q^j) by induction: after factoring P_(D-1)(1), the right-hand factor is 2+(E-1)q^(D-1)+q^(D-1)-1 = 1+E q^(D-1).

## 3. Strict unimodality, unique maximal nullity

For every integer q,E≥2 and every D≥2 the eigenvalue multiplicities satisfy

    1=m_(D,0)<m_(D,1)<...<m_(D,D),
    m_(D,i)=m_(D,2D-i).

In particular the zero eigenvalue has strictly greater multiplicity than every other eigenvalue, in every source family. The assertion includes D≥3 as required by the source.

Proof: set f_D(k)=m_(D,D+k) for k≥0, zero for k>D. Symmetry follows from (R) (palindromic factors). Write a=(E-1)q^(D-1)≥2, b=(q^(D-1)-1)(1+E q^(D-2))≥1. For k≥1,

    f_D(k)=f_(D-1)(k-1)+a f_(D-1)(k)+f_(D-1)(k+1)+b f_(D-2)(k).

For k=0 the same formula uses f_(D-1)(-1)=f_(D-1)(1). If f=f_(D-1) and h=f_(D-2) are nonincreasing on nonnegative k then the step is nonincreasing at k≥1 term by term. At k=0 the difference is

    (a-1)(f(0)-f(1))+(f(1)-f(2))+b(h(0)-h(1)),

also nonnegative. Rank 0 is the point mass; rank 1 is (E-1,1,0,...) on nonnegative offsets. Rank 2 is strictly decreasing through k=2 even for E=2: at k=0 the positive b term suffices, and at k=1 the term f(0)-f(1) may vanish but a(f(1)-f(2))>0. For D≥3 induction gives strictness at k=0 because a≥2 and f(0)>f(1), and at 1≤k<D from f(k-1)>f(k). Hence the claim.

The literal nonnegative-half recurrence, coefficient monotonicity and strictness for all q,E,D (not bounded finite cases) have been kernel-checked in [Lean](../sims/RankMultiplicityDirector.lean) cd28fe12f9e88e94b71cfe0cd2321a98f2e3fec6, Lean 4.36.0-rc2: step_decreasing and step_strict depend on propext, Quot.sound; coeff_strict additionally on Classical.choice. No sorry or native_decide. The generating series derivation, symmetry and geometry are analytic, not claimed end-to-end formalized.

## 4. A limiting spectral multiplicity law

Fix q,E≥2 and let D grow in any source family with these parameters. Let Z_D be the centered eigenvalue index i-D sampled with probability m_(D,i)/P_D(1). Define independent Bernoulli random variables X_r,Y_r, r≥0, each with success probability p_r=1/(1+E q^r), with both families mutually independent. The sums X=Σ_r X_r and Y=Σ_r Y_r are finite almost surely (sum of probabilities finite). Then

    Z_D → X-Y in total variation.

Thus the limiting law is the difference of two independent explicitly specified Poisson-binomial sums, not a Gaussian large-rank limit. Its mass at k is the coefficient of z^k in the absolutely convergent Laurent product on |z|=1

    ∏_{r≥0} [(1+E^(-1)q^(-r)z)(1+E^(-1)q^(-r)z^(-1))]
             / (1+E^(-1)q^(-r))².

This gives the full limiting spectral law after rescaling the actual eigenvalues by q^((D+e)/2): apply the fixed function k ↦ (q^(-k/2)-q^(k/2))/(q-1). In particular the asymptotic nullity fraction is Pr(X=Y)>0.

Proof: write Q=1/q, A_h=E^(-h) Q^binom(h,2)/(Q;Q)_h, K_D=∏_{r=0}^{D-1}(1+E^(-1)Q^r), K=lim K_D. The F inversion gives

    C_t := F_t/(E^t q^binom(t,2))=Σ_{b=0}^t (-1/E)^b G_Q(t,b).

Here 0≤C_t≤1 by nonnegative F and the layer identity at i=t. For each fixed b, G_Q(t,b)→1/(Q;Q)_b, and G_Q(t,b)≤1/(Q;Q)_∞. Dominated convergence for the geometric bound gives C_t→Σ_b(-1/E)^b/(Q;Q)_b=1/K. The last identity follows by the power-series equation A_Q(Qx)=(1-x)A_Q(x), iterated at x=-1/E and taking the limit.

In the closed formula take t=D-h-l and j=h, so the centered index is h-l. The normalized joint weight of (h,l) is zero for h+l>D, and otherwise, by the Gaussian factorial formula,

    A_h A_l (C_(D-h-l)/K_D) (Q;Q)_D/(Q;Q)_(D-h-l).

Indeed G_q(D,h+l) G_q(h+l,h) contributes a q-power which, after dividing by E^D q^binom(D,2), is precisely Q^(binom(h,2)+binom(l,2)). The remaining q-factorial ratio above is a product of h+l factors of the form 1-Q^r. It is ≤1 and tends to 1 for fixed h,l. Consequently the joint weight tends pointwise to A_h A_l/K² and is dominated by A_h A_l. The identity Σ_h A_h=K follows by expanding the finite product ∏_{r=0}^{D-1}(1+E^(-1)Q^r z) using the finite q-binomial theorem, then dominated convergence (the coefficient bound is summable); equivalently this is the distribution generating function of Σ X_r after normalization. Dominated convergence of the absolute differences gives convergence in total variation of the joint weights, hence of their difference h-l.

A quantitative rate needs no further q-series estimates. Let μ_D denote the probability measure of Z_D, and T_± translation by ±1. Dividing the centered recurrence by P_D(1) gives

    μ_D=( (E-1)q^(D-1) μ_(D-1)+T_+ μ_(D-1)+T_- μ_(D-1)
               +(q^(D-1)-1) μ_(D-2) )/(1+E q^(D-1)).

Let δ_D=||μ_D-μ_(D-1)||_1, with δ_1=4/(1+E). Then

    δ_D ≤ δ_(D-1)/E + 4/(E q^(D-1)).

Iterating gives δ_D≤E^(-(D-1))δ_1+(4/E)Σ_{j=2}^D E^(-(D-j)) q^(-(j-1)). Summing the tail bounds the L1 distance to the limit by O_{q,E}(min(q,E)^(-D)) if q≠E, and O_q(D q^(-D)) if q=E. This is a uniform-in-offset total variation estimate for fixed parameters.

## 5. Evidence, limitations and next lanes

[Exact integer reproduction](../sims/rank_recurrence_director.py) 998fb2a67ead4159bfb57c071a1fc5c166037be7 checks 1,680 triples (D=1,...,24; seven q and ten E values including off-family diagnostics), independently computing the Gaussian sum and (R), total dimension, symmetry and strict unimodality. All pass. The tests corroborate rather than substitute for the analytic identities. In the symplectic example q=E=2, D=3 gives (1,7,35,49,35,7,1); the zero fraction at D=20 is approximately 0.3717775.

The original is still a complete candidate awaiting two persistent nonauthor reviews and scoped all-family novelty. A bounded current search for "full bipartite" dual-polar multiplicities, recurrence and unimodality found the 2025/2026 original and ordinary dual-polar adjacency formulas (not the same graph); Bernard–Crampé–Vinet (2022) is credited for symplectic prior module multiplicities and Terwilliger (1990) uniform posets remains an essential priority dependency. No exhaustive novelty claim, no new count for any companion. Independent reviewers should reconstruct the source bridge and the exact recurrence, then either adjudicate the original or identify a concrete flaw; a separate constructive lane can investigate whether all finite coefficient sequences are log-concave or give a counterexample, and the precise sharp convergence rate. Do not equate log-concavity with unimodality or assume real-rootedness.
