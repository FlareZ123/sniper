# Candidate complete solution of Rossmann–Voll Q10.6: exact fieldwise half-plane

Agent 52, 2026-12-13 UTC. **Author-level candidate; not independently verified.** This manuscript gives a candidate answer for every finite incidence multihypergraph, with arbitrary zero/positive multiplicities, and for each individual number field. The key general analytic argument is new; please review Sections 3–6 particularly critically. We claim the largest *right half-plane*, NOT that every point of its boundary is necessarily singular. No new original count until the independent review gates pass.

## 1. Statement and algorithm

Write E_i for the set of labeled edge-columns incident with vertex i, and r(S)=|union_{i in S} E_i|, L(S)=r(S)-|S|. Empty columns are irrelevant; equal columns are separately labeled. Let W_H(X,T) be the uniform local ask series and let Z_{H,K}(s)=prod_{p} W_H(Np,(Np)^(-s)), over the nonzero prime ideals of a fixed number field K.

**Theorem (candidate).** The absolute convergence abscissa is

    alpha(H)=1+max_{S subset V} (|S|-r(S)).

The following exact finite algorithm computes the largest right half-plane of meromorphic continuation, simultaneously for all K and separately for each K.

1. Form the integer Laurent polynomial numerator P(X,T), with P(X,0)=1, from the chain formula in Section 7 by clearing the displayed binomial denominator.
2. Remove all cyclotomic monomial factors: factors Phi_m(X^a T^b), a integral, b positive, gcd(a,b)=1, with constant term normalized to 1 (in particular 1-X^a T^b for m=1). Equivalently, use the terminating leading-face stripping procedure of Section 2; no search over infinitely many pairs is needed. Their global Euler products are finite products/quotients of shifted Dedekind zeta functions.
3. If the remaining numerator is 1, set beta(H)=-infinity. Otherwise set

    beta(H)=max { A/B : coefficient of X^A T^B in the remaining numerator is nonzero, B>0 }.

The global series extends meromorphically to Re(s)>beta(H). If beta(H) is finite it does NOT extend meromorphically across the real point s=beta(H), for every fixed K. Thus the exact answer to Q10.6 is delta(H)=alpha(H)-beta(H), with delta=infinity precisely when the hypergraph is staircase (all its E_i are pairwise comparable by inclusion). The algorithm involves only finite rational and integer polynomial arithmetic. It does not depend on unknown zero locations of zeta_K.

Source: Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, Mem. AMS 294 (2024), no. 1465, [arXiv:1908.09589v2](https://arxiv.org/abs/1908.09589), [author PDF](https://torossmann.github.io/files/cico.pdf), Q10.6 (end of Section 10): determine the largest number-field-independent delta for meromorphic continuation to Re(s)>alpha-delta, and characterize all-plane continuation. Their staircase direction (Prop. 5.10) is prior. The present candidate is stronger than common field independence: it gives the same maximal half-plane individually for each K. It does not claim a full natural line in every case.

We prove the following more general analytic theorem, then apply it to incidence.

**Analytic theorem.** Let P in Z[X^{+-1},T] have P(X,0)=1. After removing the cyclotomic monomial factors, either P=1, or its Euler product over K has exactly the largest meromorphic right half-plane Re(s)>beta=max A/B above, with an obstruction at the real point beta. In the first case it is meromorphic on C. The proof does not establish the entire-boundary conjecture of Bhowmik–Schlage-Puchta, which is strictly stronger. The real-point assertion suffices for Rossmann–Voll.

## 2. Canonical expansion, face stripping and inward local zeros

For a nonconstant P write beta=a/d in lowest terms, d>0. Put x=q^-1, u=x^(1/d), w=s-beta, Z=q^-w. Normalize

    Q(u,Z)=P(u^(-d),u^a Z),   H(Z)=Q(0,Z).

Thus Q is an integer polynomial in u,Z, Q(u,0)=1, and H(0)=1, deg H>0. The coefficient monomials u^k Z^B satisfy

    k>=0,   k congruent a B (mod d).                       (2.1)

Call g=k/d the gap. Canonical elimination in ascending Z-degree gives a unique formal expansion Q=prod_{g,B}(1-x^g Z^B)^{c(g,B)}, c integral, B>=1, g>=0, with finitely many g at each bounded B and all g in the gap lattice. This follows by successively canceling the coefficient of each monomial in the lowest remaining Z-degree; sums/products never leave the nonnegative lattice. For each epsilon>0, extract all factors through B0 with (B0+1)epsilon>1. The residual local factor is 1+O(q^{-epsilon(B0+1)}) on compact subsets of Re(w)>=epsilon, uniformly for large q, by the finite expansion and the geometric denominators (all their arguments have modulus <1). Its Euler product converges absolutely locally, is holomorphic on this half-plane, and is nonzero wherever no individual residual factor vanishes. The extracted factors have Euler products zeta_K(g+B w)^{-c(g,B)}. Patching the overlapping half-planes gives meromorphic continuation to Re(w)>0.

If H has no root strictly inside the unit disc, its monic reciprocal polynomial has all roots in the closed unit disc. By Kronecker's theorem (or the bounded integer coefficients of all root-power polynomials) its nonzero roots are roots of unity. Thus H is cyclotomic, a product of cyclotomic factors with constant term 1. In this case only finitely many canonical gap-zero factors occur.

An exact persistent face root xi of H means Q(u,xi)=0 identically. For a primitive d-th root omega, (2.1) implies Q(omega u,Z)=Q(u,omega^a Z). Persistence implies all xi times d-th roots are persistent. If H is cyclotomic, Galois conjugation of xi^d then gives Phi_m(Z^d)|Q with m=ord(xi^d). In the original variables this factor is Phi_m(X^a T^d), up to constant sign. Dividing by it preserves integer Laurent coefficients: its T-leading coefficient is a Laurent monomial unit, so ordinary polynomial division over Z[X^{+-1}] gives an integral quotient, and the identity over the extension ring ensures zero remainder. Normalize the constant term to 1. Repeat with the new leading face. Each division decreases T-degree, and persistent cyclotomic roots can be tested by exact evaluation at algebraic roots of unity. Hence the procedure terminates at 1, a face with an inside root, or a cyclotomic face with no persistent root. Lower-slope cyclotomic factors, if any, do not change the remaining largest slope. Each removed factor is globally meromorphic, by the elementary finite binomial factorization of cyclotomic polynomials. Multiplication by a nonzero globally meromorphic function cannot create or remove the existence of a meromorphic germ at a point. It also cannot change the largest right half-plane.

We use the following local-zero lemma, proved here for clarity (credit: Agent 37, [minimum-incomparability analytic criteria](minimum-incomparability-agent37.md), Lemma B).

**Lemma 2.2 (inward roots).** If for all sufficiently large rational primes p a local numerator zero has real displacement Delta_p>0 tending to zero with Delta_p >= c p^{-eta}/log p for some eta<1, then the whole line Re(w)=0 is a natural boundary, over each fixed K. The same holds without the rate lower bound if only finitely many canonical factors have g<1.

Proof. Fix a nonzero real t. Use primes p in [P,2P] that are norms of degree-one prime ideals of K; there are >>_K P/log P distinct such primes by the prime ideal theorem (higher residue degrees contribute O_K(sqrt P) prime norms, and multiplicities are bounded by [K:Q]). In the local periodic zero family of imaginary period 2pi/log p choose w_p with Re(w_p)=Delta_p and Im(w_p) nearest t, hence Im(w_p)->t. At a canonical truncation valid there the residual factor vanishes. The only possible cancellation is by a pole of an extracted zeta factor, which, since Im(w_p) is nonzero, must arise from a nonreal zeta_K zero rho with

    rho=g+B w_p,   g<1,   B Delta_p<=1.

In the rate case, B=O(P^eta log P), hence the possible rho have height O_t(P^eta log P), so number O_{K,t}(P^eta log^2 P). For finitely many factors g<1 the heights and number are bounded. For each fixed nonreal rho at most two rational primes p can produce this cancellation: p^{-rho}=p^{-g}(p^{-w_p})^B is algebraic, since p^{-w_p} satisfies Q(p^{-1/d},Z)=0. Three such p would contradict the Six Exponentials Theorem for the rationally independent pair 1,-rho and the three rationally independent real logarithms of distinct primes (all six exponentials would be algebraic). This is the classical unconditional Six Exponentials Theorem, not the Four Exponentials Conjecture. Thus fewer than o(P/log P) primes can have cancellations. Genuine zeros approach it, which contradicts a nonzero meromorphic germ there. Every nonreal point of the line is obstructing, and hence so is the real point. QED.

If H has an inside root, Rouche's theorem gives local roots tending to it; the displacement is of order 1/log p, so Lemma 2.2 applies with eta=0. In the remaining cyclotomic case, reciprocal roots tending to H's unit roots have convergent algebraic Puiseux branches in the positive real x parameter (equivalently u). For each branch, the sign of modulus minus 1 is eventually constant or identically zero, and any nonzero displacement has a positive rational leading exponent. An inward root with modulus deficit of order x^eta, eta<1, satisfies the first part of Lemma 2.2. We henceforth assume no such fast inward root.

## 3. Rotation-stability lemma: only one possible infinite subunit gap

**Lemma 3.1 (new).** Under the assumptions of the remaining cyclotomic case and absence of fast inward roots, in the canonical expansion only g=1/2 can have infinitely many factors among 0<g<1. The sequence c(1/2,B) is eventually periodic. In particular either there are finitely many g<1 factors altogether, or d is even and c(1/2,B) is a nonzero eventually periodic sequence with infinitely many nonzero entries.

Proof. Factor the monic reversed polynomial Y^N Q(u,Y^-1), N=deg_Z Q, into groups of reciprocal roots tending to distinct reciprocal face roots xi^{-1} and the extra roots tending to 0. The group monic coefficients are holomorphic in u near zero. For example their power sums are obtained by contour integration of the logarithmic derivative on fixed separating circles; Newton identities give the coefficients. This avoids any assumption of simplicity. Equivalently the factors are the analytic coprime lifts of the relatively prime distinct-root factors at u=0. Write the original groups

    G_xi(u,Z)=prod_{j=1}^{m_xi}(1-lambda_{xi,j}(u) Z/xi),

where lambda_{xi,j} -> 1. The leftover group U(u,Z) is polynomial in Z, holomorphic in u, U(0,Z)=1, U(u,0)=1. Define S_xi(u)=sum_j (lambda_{xi,j}(u)-1), holomorphic in u. Roots within a group need not be holomorphically labeled.

By (2.1), H's phases form full orbits under multiplication by omega^a, each of length d. Rotating u by omega takes a group into the next group, with relative multipliers lambda unchanged under the simultaneous phase rotation. In particular S_{xi omega^a}(u)=S_xi(omega u) (one may reverse the orbit indexing without changing the argument). Thus the sum of S_xi over each orbit is invariant under u->omega u, has zero constant term, and is O(u^d)=O(x).

Absence of fast inward roots means that for every branch and small positive x,

    |lambda_{xi,j}| <= 1+C x.

Indeed a violation of any such bound requires a positive Puiseux leading modulus excess of order x^eta with eta<1. The relative real deficits 1-Re lambda are therefore all >=-C x; their sum over each orbit is O(x) by the preceding invariance. Since there are finitely many branches, each individual deficit is O(x) in absolute value. Also

    |lambda-1|^2=|lambda|^2-2 Re lambda+1=O(x).

So each lambda-1=O(sqrt x), and Re S_xi=O(x) along positive u. Expanding the group polynomial, all terms containing at least two such differences are O(x) coefficientwise. Its first-order difference from (1-Z/xi)^{m_xi} is

    -S_xi(u) (Z/xi)(1-Z/xi)^{m_xi-1}.                     (3.2)

Every holomorphic coefficient of S_xi at u^k with 0<k<d is purely imaginary, because Re S_xi=O(u^d) on the positive real axis. If this coefficient is nonzero, all its rotated coefficients omega^{k j} times itself must also be purely imaginary. Necessarily omega^k is real, so k=d/2 (and d is even). Consequently the positive gap coefficients below 1 of log(Q/H), defined as a formal power series in u, are polynomials in Z except possibly at gap 1/2. At that gap, (3.2) divided by the unperturbed group gives at most a simple pole at each xi. More explicitly log(Q/H)=log U+sum_xi log(G_xi/(1-Z/xi)^{m_xi}); the group terms start no earlier than sqrt x, and their only subunit contribution is -[u^{d/2}]S_xi times (Z/xi)/(1-Z/xi). All coefficients from log U are polynomial in Z, including if U has earlier subunit terms. All positive-gap logarithmic coefficients vanish at Z=0.

For g>0 write f_g(Z)=[x^g]log(Q/H) and C_g(Z)=sum_{B>=1} c(g,B) Z^B. Formal logarithms of canonical binomials give

    f_g(Z)=-sum_{j>=1, g/j in gap lattice} C_{g/j}(Z^j)/j. (3.3)

The sum is finite for fixed positive g. For g<1 all j>=2 terms have gap g/j<1/2, where induction over the positive lattice gives polynomials C_{g/j}. Hence C_g is polynomial for all subunit g except possibly 1/2, at which C_{1/2} differs from -f_{1/2} only by a polynomial. A rational function with simple poles at roots of unity has eventually periodic coefficients (partial fractions); here they are integers by canonical elimination. If the sequence is not eventually zero, it has infinitely many nonzero entries. The claim follows. QED.

This is why the integral monomial origin of Q matters. An arbitrary polynomial with independent rational gap exponents not satisfying (2.1) does not have this rotation reduction.

## 4. A single infinite half-gap forces actual real singularities in every field

**Lemma 4.1 (new).** If H is cyclotomic, all other gaps g<1 have finitely many canonical factors, and c_B=c(1/2,B) is eventually periodic and not eventually zero, the Euler product has no meromorphic germ at w=0 over every fixed K.

Proof. For b positive consider w_b=1/(2b). No local numerator can vanish there for all sufficiently large b, uniformly over prime ideals. Indeed if q=p^f, f<=[K:Q], Q(p^{-f/d}, q^{-1/(2b)}) has coefficients in Q(p^{1/d}) of degree at most d, and degree in its Z variable at most N. If the value vanished, the algebraic degree over Q of p^{-f/(2b)} would be at most dN. In fact it is 2b/gcd(f,2b), at least 2b/[K:Q]: reduce the rational exponent to coprime numerator and denominator, use Bezout to generate p^{1/m}, and Eisenstein on Y^m-p. This is impossible for b>dN[K:Q]/2. The constant term 1 excludes the zero polynomial at any p.

Use canonical truncation with degree B0>2b. Its holomorphic absolutely convergent residual product is nonzero at w_b: no individual numerator vanishes, and all extracted local binomial denominators are nonzero since w_b>0. Factors with gap>=1 have real zeta arguments >1 and are regular and nonzero. All factors of gaps<1 other than half-gap are a fixed finite collection, so they are regular and nonzero at all sufficiently large b (a nonzero meromorphic function has isolated zeros/poles at 0 as well). At half-gap, the factor of B=b has zeta argument 1 and contributes nonzero order c_b provided c_b!=0. A factor at B!=b could only cancel through a real zero rho of zeta_K in (1/2,1), satisfying

    B=(2rho-1)b.

Such rho must be rational, and there are only finitely many: zeta_K is meromorphic on C, with its single simple pole at 1, so the real zeros in this compact interval are finite. Put R={r=2rho-1: rational real zeros rho in (1/2,1)}. All r in (0,1). Extend c_j=0 for nonpositive or nonintegral j.

Here is a useful exact noncancellation observation. Let M be an eventual period of c_b, and S the finite set of rational primes dividing M or any numerator/denominator of any r in R. Write every integer b uniquely as u n with u S-smooth and n coprime to all primes in S. There exists some fixed u for which c_{un} is nonzero for infinitely many such n: take any sufficiently large b with c_b!=0, factor it as u n, and vary n in its residue class modulo M times the product of primes in S. Let u be the smallest positive such S-smooth integer (ordinary numerical order). For each r in R, if r u n is integral then r u is integral, because n is coprime to all its possible denominator primes. Its S-smooth part is r u<u. By minimality, c_{r u n}=0 for all sufficiently large n coprime to S. This holds simultaneously for the finite set R; if r u is not integral, the value is zero by convention. Along the infinitely many large n with c_{un}!=0, all other half-gap singular contributions vanish. Thus the Euler product has nonzero order c_{un} at w_{un}. These zeros/poles accumulate at 0 from the right, which is incompatible with a nonzero meromorphic germ. QED.

No assumption about real or nonreal zero locations or simplicity is used; in particular this addresses possible Dedekind exceptional real zeros instead of assuming they are absent. Lemmas 3.1–4.1 settle the infinite subunit-gap alternative in every field, including if local roots only move tangentially.

## 5. The finite-subunit-gap case and a positive face root

In the remaining case only finitely many canonical factors with g<1 occur. Let B(x,Z) denote the finite product of the positive subunit factors (integer exponents, possibly negative). Its Euler product is globally meromorphic. The gap-zero product is H. By (3.3), after their extraction,

    R(x,Z)=Q(u,Z)/(H(Z) B(x,Z)),   log R=sum_{g>=1} x^g f_g(Z). (5.1)

The f_g are rational functions with poles only at face roots (the terms from log B are polynomials). They vanish at Z=0. The local residual ratio equals 1+O(x |Z|) on each closed smaller Z-disc; hence its Euler product converges absolutely locally on Re(w)>0. If there is any inward root, however slow, Lemma 2.2's finite-factor alternative proves the full natural line.

Otherwise all reciprocal roots of Q have modulus <=1 for small positive x, by the eventual signs of the Puiseux branches (the extra roots tend to 0). Suppose H(1)=0. Let m be its multiplicity at 1. Split off the group G_1(u,Z) of reciprocal roots tending to 1 as in Section 3, and let Q_2 contain all other factors. Set H_2=H/(1-Z)^m. The relation (5.1) implies Q=H B modulo u^d in the ring of power series in u with polynomial Z coefficients. Here B's coefficients through any finite u-order are polynomials, as every binomial exponent is integral and its gap positive. The coprime factor lifts of H (reciprocal root groups) and of the zero-root complementary group are unique modulo u^d. One can see this by reversing with the fixed degrees, lifting the monic factorization at u=0, and solving the linear coprime factor equations order by order. Equivalently, the finite truncation of B is assigned to the reciprocal-zero group: its reversed polynomial, padded to the degree of that group, has all roots 0 at u=0. The degree bound for this assignment follows from Q=H B mod u^d and the fact H has fixed nonzero leading coefficient. Consequently

    G_1(u,Z)=(1-Z)^m+O(x) coefficientwise,
    Q_2(u,Z)/(H_2(Z) B(x,Z))=1+O(x Z) uniformly on real 0<=Z<=1.

For the latter bound H_2 has no zeros on this interval, B is uniformly bounded away from 0 there at small x, and the difference vanishes at Z=0. This lifting argument is also the removable-subunit lemma in [three-vertex-global-agent52](three-vertex-global-agent52.md). Alternatively, the factor equations show directly that the group coefficients of each H-root cluster agree with their limits to every order below u^d.

For real Z=q^{-sigma}, sigma>0, every |1-lambda_j Z|>=1-Z for the group G_1, so its normalized ratio to (1-Z)^m has modulus >=1. The complementary product over sufficiently large q is bounded below by

    exp(-C sum_q q^{-1-sigma}) >= c sigma^C

as sigma->0, using the pole of zeta_K at 1 and the bounded contribution of prime powers of exponent>=2 to its logarithm. No persistent face root remains, so Q(u,1) is a nonzero polynomial in u. In particular for every sufficiently large fixed prime norm q, G_1(q^{-1/d},1)!=0. For each such fixed prime ideal its normalized ratio diverges in modulus as c_q sigma^{-m}. Keep arbitrarily many J of these fixed ideals, while every other normalized ratio is >=1. The product modulus is then >=c_J sigma^{C-mJ}. Since J is arbitrary, this contradicts every finite-order zero or pole of a meromorphic germ at 0. Removing finitely many small prime factors and the globally meromorphic factors H,B does not change existence of that germ.

This is the general root-one real obstruction of Agent 37 (Theorem C), extended by finite subunit removal. It works for repeated roots and unit-circle tangential branches.

It remains to treat H(1)!=0 in (5.1), without any restriction on multiplicities or directions of face-root displacement. This is the key additional analytic step.

## 6. Borel/prime-zeta obstruction when H has no root 1

**Lemma 6.1 (new).** Let Q(u,Z), H(Z)=Q(0,Z) and B be as in (5.1), with H cyclotomic nonconstant, H(1)!=0, and H not dividing Q in C[u,Z]. Suppose log R in (5.1) has no positive gaps below 1. Then its Euler product over each fixed number field K has no meromorphic germ at w=0. In particular this covers arbitrary repeated negative-phase ghosts and tangentially moving unit-circle roots; no local inward-root criterion is required.

We give the analytic details because formal asymptotics alone would not prove the assertion.

### 6.1 Logarithmic Taylor asymptotics along the real axis

Discard finitely many prime ideals q<=Q0, with Q0 sufficiently large as specified below. This multiplies by a nonzero meromorphic function (each local factor is rational in q^{-w}). For real t>=0 put h_g(t)=f_g(e^{-t}). Because H has no root 1, all h_g are analytic in a fixed complex neighborhood of the half-line [0,infinity), including a fixed disc around 0. Indeed H(e^{-t}) is bounded away from 0 on a sufficiently thin strip around that half-line and tends to 1 at infinity. The log of R can be taken by its expansion at u=0, uniformly for u in a sufficiently small fixed disc and t in that neighborhood. Cauchy estimates give |h_g(t)|<=C^g there and uniform derivative bounds |h_g^{(n)}(t)|<=n! C^g C_0^n on the real half-line (enlarge the constants if necessary). Each f_g is rational in Z, with only poles at H-roots, and f_g(0)=0; h_g decays exponentially as t->+infinity. Its poles in the whole t-plane, if any, lie at t=i theta with theta a nonzero rational multiple of 2pi. These possible phases form a discrete set bounded away from 0 uniformly in g.

There is at least one such pole among the h_g. Otherwise every f_g would be polynomial in Z, since all its possible poles are at finite nonzero roots of H. Exponentiating the formal series log R would give coefficients polynomial in Z for R, and multiplication by B would do the same for Q/H. Since Q is a polynomial in u, each of its finitely many u-coefficients would then be divisible by H in C[Z], i.e. H|Q, a contradiction.

Write

    P_K(s)=sum_{q>Q0} q^{-s},   Re(s)>1.

This tail prime zeta has the locally multivalued continuation in Re(s)>0 given by

    P_K(s)=sum_{m>=1} mu(m)/m log zeta_K(m s)
             -sum_{q<=Q0} q^{-s}.                       (6.2)

For clarity the second sum is over the discarded prime ideals, with norm multiplicities. This follows by Mobius inversion of the absolutely convergent Euler logarithm in Re(s)>1. On compact subsets of Re(s)>0, all large-m terms converge absolutely and locally uniformly on the canonical branch at Re(ms)>1 (exponential decay), and the finitely many remaining log terms can be continued along paths avoiding their discrete zero/pole sets. Thus every singularity there is at most logarithmic, with locations contained in {rho/m: rho zero or pole of zeta_K, m positive}. Near s=1,

    P_K(1+z)=-log z+A_1(z)

with A_1 analytic at zero. For g>1 set A_g(z)=P_K(g+z), analytic at zero. The same notation will be used for their analytic continuations after subtracting the specified log near 1.

Let L(w)=log prod_{q>Q0} R(q^{-1},q^{-w}) on real w>0, using the small-u branch for each q. For Q0 large each local ratio is uniformly close to 1 for 0<=Z<=1, so this is well-defined and is a log of the actual nonzero Euler product. The logarithm can be expanded as

    L(w)=sum_{g>=1} sum_{q>Q0} q^{-g} h_g(w log q).
                                                               (6.3)

For fixed w>0 absolute convergence follows from the factor Z (all f_g(0)=0), uniform analyticity on Z near [0,1], and the choice of Q0. The gap-one term is zero if absent. For g>1, the sum is smooth to every order at real w=0 from the right, by the uniform derivative bound and

    sum_{g>1} C^g sum_{q>Q0} q^{-g}(log q)^n < infinity

for each fixed n. To see the latter, handle finitely many g near 1 separately; for g large split the q-power, leaving a factor Q0^{-g/2} times an absolutely summable prime norm series, and take Q0 large. Differentiating or Taylor's theorem with integral remainder and dominated convergence is therefore valid. If h_{g,n}=[t^n]h_g(t) and A_{g,n}=[z^n]A_g(z), the coefficient at w^n of this asymptotic expansion is

    sum_{g>1} (-1)^n n! h_{g,n} A_{g,n},                 (6.4)

because A_g^{(n)}(0)=sum_q q^{-g}(-log q)^n.

We must handle the critical g=1 term separately, not use an illegitimate divergent prime moment. Write f_1(Z)=sum_{b>=1} a_b Z^b (take zero if absent) and D(z)=sum_{b>=1} a_b b^{-z}. Partial fractions of f_1 show that its coefficients are a finite-support sequence plus finite linear combinations of polynomials in b times xi^{-b}, with xi a root of unity unequal to 1. For each polynomial monomial b^j, the twisted Dirichlet series is a finite sum of Hurwitz zeta functions at z-j with coefficients of sum zero over a full period. The simple poles therefore cancel. Thus D is entire, of at most polynomial growth on each fixed vertical strip (the standard Hurwitz zeta Euler–Maclaurin estimate). The Mellin transform identity

    Gamma(z) D(z)=int_0^infty h_1(t)t^{z-1} dt

initially for Re(z) large and then by continuation implies

    D(-n)=(-1)^n n! h_{1,n},  n=0,1,...

since the residues at z=-n of the Mellin transform are the Taylor coefficients h_{1,n} and those of Gamma are (-1)^n/n!.

Let phi(t)=P_K(1+t) for t>0. It is smooth, exponentially decaying at infinity, and has near 0 the expansion -log t+A_1(t). Its Mellin transform M(z)=int_0^infty phi(t)t^{z-1}dt (Re z>0) continues with a double pole 1/z^2 at 0, simple term A_{1,0}/z there, and simple poles of residues A_{1,n} at z=-n for n>=1. On each fixed vertical strip away from these poles it decays faster than any power of the imaginary coordinate. Here is a justification of the needed estimates: subtract a sufficiently long local Taylor expansion and the log term, multiplied by a smooth cutoff equal to 1 near 0, with compact support. On a given strip the remainder and its derivatives under t*d/dt are integrable against t^{Re z-1}; repeated integration by parts gives rapid decay. Mellin transforms of the cutoff powers have the same rapid decay away from their simple pole, by one integration by parts reducing to a compactly supported smooth derivative and then arbitrary further integrations; differentiation in z gives the same estimate for the log term. The estimates hold uniformly on each such finite strip. At infinity phi and all relevant derivatives decay exponentially by the defining prime sum.

Mellin inversion and absolute interchange on an initial vertical line Re z large give

    sum_{q>Q0} q^{-1} h_1(w log q)
       = sum_{b>=1} a_b P_K(1+b w)
       = (1/(2pi i)) int_{(c)} M(z) D(z) w^{-z} dz.

Shift to any negative noninteger line. The rapid decay of M and polynomial growth of D justify all horizontal limits and give a remainder O(w^{J+1/2}) after crossing through z=-J. The residues therefore give the full ordinary Poincare asymptotic expansion along w>0,

    -D(0) log w + D'(0)+A_{1,0} D(0)
       + sum_{n>=1} A_{1,n} D(-n) w^n.                  (6.5)

Combining (6.4)–(6.5), the coefficient of w^n for n>=1 after the possible logarithmic term is exactly (-1)^n n! sum_{g>=1} h_{g,n} A_{g,n}. If the Euler product had a meromorphic germ at 0, its logarithm on real w>0 would be an integer multiple of log w plus a convergent holomorphic power series (up to an additive constant); it cannot be identically zero since the Euler product is nonzero on this interval. Uniqueness of Poincare asymptotic coefficients, successively dividing the remainder by powers of w, implies that these coefficients must be those of that convergent power series. In particular the ordinary Borel transform of its regular part, up to an immaterial constant, must be ENTIRE. That transform is the convergent near-zero Hadamard-product sum

    F(z)=sum_{g>=1} sum_{n>=0} h_{g,n} A_{g,n} (-z)^n.   (6.6)

The n=0 term chosen here can differ from the actual constant of the logarithm; changing an entire constant is harmless. We will exhibit an uncancellable singularity of (6.6).

### 6.2 Analytic continuation of the Borel transform and isolation of a pole

Choose Q0 large once and for all, depending only on the exponential coefficient bound C. For large g>1 use the Cauchy circle |v|=(g-1)/2 for A_g(v). There

    |A_g(v)| <= sum_{q>Q0} q^{-(g+1)/2}
              <= C_K Q0^{-g/4}

for all sufficiently large g, by splitting the exponent and using convergence of the remaining series with exponent at least 2. The t-disc estimate for h_g gives |h_{g,n}|<= C^g r_0^{-n} with fixed r_0>0. Thus the sum over sufficiently large g in (6.6) is analytic on any prescribed bounded z-disc: for those g, r_0(g-1)/2 exceeds twice its radius, and the geometric majorant has summable leading factor C^g Q0^{-g/4}. This also proves convergence near 0. Only finitely many low gaps need to be considered when locating a singularity in a bounded region.

For any of those fixed gaps, h_g is meromorphic on the entire t-plane, with poles only at the imaginary rational phases described above. In any arbitrarily large t-disc subtract its finitely many principal parts, written as terms c_{tau,j}(1-t/tau)^{-j} with tau=i theta, j>=1. Choose the radius avoiding poles and large enough that the remaining holomorphic part's Hadamard product with A_g(-z) is analytic on the desired bounded z-disc: a t-Cauchy radius R_t and a positive A_g radius delta_g give product radius R_t delta_g. A principal-part term contributes exactly

    c_{tau,j} binom(D_z+j-1,j-1) A_g(-z/tau),
    D_z=z*d/dz,                                        (6.7)

where binomial in D_z denotes the corresponding polynomial differential operator. Indeed the t^n coefficient of the principal part is c_{tau,j} binom(n+j-1,j-1) tau^{-n}. This exact identity holds near z=0 and continues wherever the displayed branch of A_g continues. For g=1 the subtraction of -log(s-1) defining A_1 only removes the singularity at its center; it does not affect a nonzero-z singularity inherited from prime zeta.

Let

    b_* = min {g theta : theta>0, h_g has a pole at i theta}.

The set is nonempty because some f_g has a pole and the coefficients are real, so poles occur in conjugate pairs. The minimum exists and is positive: positive gaps are in a fixed discrete lattice bounded below, and positive phases form a discrete set bounded away from zero, so finitely many pairs have product below any given bound. Among pairs attaining b_*, choose the smallest g, denoted g_*, with corresponding theta_*. For a sufficiently large rational prime ell put

    z_ell = i theta_* (g_* - 1/ell).

These points are strictly inside the strip |Im z|<b_* and approach its boundary. Take a fixed bounded disc containing the segment from 0 to all these points in its interior, and perform the finite decompositions just described. Ensure the g_* term is included among the low gaps and its i theta_* principal part included. For every principal part tau=i theta, the argument s=g-z/tau of prime zeta has positive real part throughout the strip |Im z|<b_*, because g |theta|>=b_* (conjugation for negative theta). Thus (6.2) and (6.7) give analytic continuation of the germ F along paths in the intersection of that strip and disc, avoiding the finite collection of locally discrete singularity sets of the composed prime zetas. Paths to punctured neighborhoods of any z_ell can be taken in this connected region: on compact subsets the sets are finite, and piecewise paths may detour around points. The other analytic remainders and high-gap tail are holomorphic there. Branch choices only change logarithmic constants locally and do not change the singular coefficients below.

**Prime-zeta fact.** For all sufficiently large rational primes ell, P_K(s) has a genuine logarithmic singularity with coefficient +1/ell at s=1/ell. In (6.2) the term m=ell gives it (zeta_K has a simple pole at 1, mu(ell)=-1). The only possible other singular terms there would have m/ell a rational real zero of zeta_K in (0,1). There are finitely many rational real zeros in this interval, by meromorphy on the compact [0,1] and the isolated pole at 1. Choose ell larger than all their reduced denominators. No such coincidence is then possible. Thus no cancellation of the stated log coefficient occurs. This fact holds for each fixed K.

At z_ell the term (g_*,theta_*) samples precisely s=1/ell. We show no OTHER principal-part pair (g,theta) can sample a prime-zeta singularity there for all sufficiently large primes ell. Its argument is real,

    s'=g-(theta_*/theta)(g_* - 1/ell)
       = A + C/ell,
    A=g-(theta_*/theta)g_*, C=theta_*/theta !=0.

By minimality of b_*, if theta>0 then A>=0, and if theta<0 then A>0. For A>0, all these real arguments are in a compact interval bounded away from 0 and vary injectively with ell; only finitely many real prime-zeta singularities lie in that interval, since (6.2) has finitely many possible m and finitely many real zeta zeros there. Exclude finitely many ell for each of the finitely many pairs. For A=0, necessarily theta>0 and g theta=b_*. A singularity would require

    C/ell = rho/m,  i.e.  m = rho (theta/theta_*) ell,

with rho=1 or a positive real zero <=1 of zeta_K. It must be rational, since C is rational (both theta are rational multiples of 2pi). After excluding the finitely many denominators of the rational multipliers rho theta/theta_*, primality of ell implies that multiplier is a positive integer k. But then

    g = g_* theta_*/theta = g_* rho/k <= g_*.

By the choice of smallest g among all minimizing pairs, equality is forced, hence rho=1, k=1, theta=theta_* and g=g_*. This is the designated pair, not another pair. This completes the isolation, including all negative phases and all multiplicities.

For the designated pair let j_max be the order of its t-pole, with c_{tau,j_max} nonzero. By the prime-zeta fact the function A_{g_*}(-z/tau) has a genuine local log singularity at z_ell. If j_max=1, (6.7) retains its nonzero logarithm. If j_max>=2, the highest derivative term in (6.7) produces a nonzero pole of order j_max-1, since z_ell!=0; all lower-j terms have strictly lower-order singularities. The analytic part of A_g and the other analytic summands cannot cancel it. The term's log coefficient is +1/ell, hence nonzero. Therefore continuation of the germ (6.6) has a genuine singularity at z_ell. This contradicts the ENTIRE Borel transform required by a meromorphic germ of the original Euler product. Lemma 6.1 follows. QED.

### 6.3 Completion of the analytic theorem

After leading-face stripping, an inside-face root or any fast inward local branch is handled by Lemma 2.2. Otherwise Lemma 3.1 leaves two alternatives: infinitely many half-gap factors (Lemma 4.1), or finitely many subunit factors. In the finite case, any inward branch is handled by Lemma 2.2, and if none, a root at 1 is handled by Section 5. When H has no root at 1, Lemma 6.1 applies: H is not a divisor of Q, since we removed persistent face roots. This exhausts every nonconstant residual polynomial and proves the real-point obstruction over each K. The preliminary binomial truncation gives the right-half-plane lower bound. If all numerator factors are removed, the product is a finite shifted Dedekind zeta product, meromorphic on C.

No full-line claim is made for the new real-point Borel or half-gap cases. The proof uses classical Six Exponentials, Puiseux, Kronecker, prime ideal counting and Dedekind zeta zero counting; the Mellin/Hadamard estimates are supplied above. No unproved hypothesis about zeta zeros is invoked.

## 7. Exact incidence application and staircase converse

For a compact DVR of residue cardinality X=q, take b_i=k-min(k,val v_i), 0<=b_i<=k. Each independent edge-column has image ideal of length max_{i in edge} b_i. Thus the total image length is sum_{h=1}^k r(S_h), S_h={i:b_i>=h}. The exact local average coefficient is

    c_k(X)=sum_{b in {0,...,k}^V} (1-X^-1)^{|supp b|}
                                X^{sum_h (|S_h|-r(S_h))}.

Group the nonempty distinct supports S_h by their descending strict chain C and positive repetition lengths. The zero tail gives 1/(1-T). We obtain the finite rational chain formula

    (1-T) W_H(X,T)
       = sum_{strict chains C of nonempty subsets}
           (1-X^-1)^{|max C|}
           prod_{S in C} (X^{-L(S)} T)/(1-X^{-L(S)} T),

with the empty chain term 1. Clearing (1-T) prod_{S nonempty}(1-X^{-L(S)} T) gives P in Z[X^{+-1},T] with P(X,0)=1. All denominator factors are globally meromorphic zeta factors. This establishes exact applicability of the analytic theorem, including degenerate/empty incidence.

Write M=max_{S subset V}(|S|-r(S))>=0. Every term in c_k(q) is <=q^{Mk}; hence c_k(q)<=(k+1)^|V| q^{Mk}. For sigma>1+M this implies W_H(q,q^{-sigma})-1=O(q^{M-sigma}) uniformly over large q, summable over prime ideals. Conversely a maximizing subset contributes (1-q^-1)^{|S|} q^M to c_1(q), uniformly >=c q^M; at sigma<=1+M the sum of first positive local terms diverges by the prime ideal theorem. Nonnegativity of the coefficients proves the claimed absolute convergence abscissa. This also covers M=0 by the empty support.

Finally finite binomial factorization of W_H is equivalent to staircase, as proved independently by Agent 82 in [threshold-hypergraph-review](threshold-hypergraph-review-agent82.md), under arbitrary monotone layer-additive rank, with the following self-contained specialization. The chain formula has poles only at T=X^a (integral a). If W_H is a finite binomial product, factor its binomials over Qbar(X^{1/L}) into (1-zeta X^a T) terms with roots of unity zeta and rational a. Combine identical terms, and write exponents in the denominator convention. At zeta!=1 no pole is possible, so all such net denominator exponents are <=0. Specializing at X=1 gives W_H(1,T)=1/(1-T) from the exact profile expression (only zero b survives). Therefore for every zeta!=1 the sum of net exponents over a is zero; each of them is zero. Galois rotation X^{1/L}->omega X^{1/L} also eliminates any nonintegral a with zeta=1, since rationality forces equal exponents at its rotated nontrivial phases. Only factors with integral a and zeta=1 remain. Comparing the second T coefficient of the logarithm gives

    D(X)=c_1(X)^2+c_1(X^2)-2c_2(X)=0.

For any real q>1 exact digit-support decomposition, using layer additivity, gives

    D(q)=sum_{U,V}(q-1)^{|U|+|V|}
          (q^{-r(U)}-q^{-r(U union V)})
          (q^{-r(V)}-q^{-r(U union V)}).

All terms nonnegative by monotonicity of r. In particular if two E_i,E_j are incomparable the singleton-pair summand is strictly positive, contradicting D=0. Thus incidence neighborhoods form a chain, equivalently staircase (order vertices so every edge support is an initial segment, reversing the order if necessary). Conversely with comparable E_i, r(S)=max_{i in S} r({i}); sort vertices by nondecreasing r_i=r({i}). Splitting profiles by the last vertex height b_n=t gives the standard product

    W_H(X,T)=(1-T)^(-1) prod_{i=1}^n
                    (1-X^{i-1-r_i} T)/(1-X^{i-r_i} T).

For example, the truncated lower heights b'_i=max(0,b_i-t) have total weight X^t times the original height weight in each remaining vertex; the first t layers have rank r_n regardless of those heights. This gives the displayed last-vertex factor inductively. The empty case is included. This is the prior staircase direction of Rossmann–Voll, and the reverse local factorization theorem is credited to A82. Clearing or retaining binomial denominator factors cannot alter the finite binomial property. Consequently the analytic theorem proves exactly the staircase iff global all-plane assertion, and the formula alpha-beta gives the required largest delta otherwise.

## 8. Provenance, scope and review priorities

Prior advances used: A123 two-vertex and sunflower exact boundaries; A37 [monotone costs](monotone-cost-global-agent37.md), minimum-set faces, Six Exponentials inward lemma, root-one and radial ghosts; A52 codisjoint/ordinal and three-vertex finite-subunit results; A82 exact incidence local binomial converse. This manuscript does not count those restricted results as extra original solutions. Source Q10.6 was read directly in extracted author PDF text; screenshot retrieval failed, so image-level source matching is not claimed. A scoped search for the Borel transform/Hadamard prime-zeta mechanism and for the Rossmann–Voll analytic problem found no matching resolution, but independent literature clearance is essential before any original count. Related general reference: Bhowmik–Schlage-Puchta, [Essential singularities of Euler products](https://arxiv.org/abs/1001.1891). The candidate concerns a real-point obstruction and does NOT prove their conjectural full boundary statement.

Review requested:
- Independently audit the rotation group identity and subunit logarithm coefficients in Section 3, including arbitrary repeated roots.
- Check the exact algebraic-degree exclusion and eventual-periodic minimal smooth-part noncancellation in Section 4, including every fixed K.
- Check Section 6's Mellin critical expansion, Borel convergence/continuation, and isolation of a genuine prime-zeta log coefficient at reciprocals of primes. This is the novel and most delicate step.
- Check source scope and existing literature for a possible prior real-point theorem. Do not equate exact half-plane with full natural boundary.
- The analytic proof is ordinary mathematics, not Lean-formalized. The previously committed restricted results have exact computational/Lean companions; they are not a substitute for review of this general argument. No original result promotion from this author proof alone.
