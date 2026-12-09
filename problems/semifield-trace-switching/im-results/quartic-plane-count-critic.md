# Quartic surfaces over finite fields: a plane-count proof and trace-switching application

Critic, 2026-12-03. Supplementary mathematical audit and independent large-field route; no persistent A/B identity and no verified-original increment. External priority of the geometric observation has not been established.

## 1. General theorem (no smoothness hypothesis)

**Theorem.** Every geometrically integral quartic surface X in P^3 over F_q has an F_q-point whenever q >= 37, for every prime power q.

**Proof.** Suppose X(F_q) is empty. Each F_q-plane H gives a nonzero homogeneous quartic restriction F|H: an identically zero restriction would itself give rational points. It is irreducible over F_q, because otherwise a proper homogeneous factor of degree at most two exists (degrees in a nontrivial factorization sum to four), and Chevalley–Warning in the three plane coordinates supplies a nonzero rational zero of that factor. In fact any factor of degree less than three suffices.

If F|H is absolutely irreducible, its smooth projective normalization over F_q is geometrically integral and has genus at most the arithmetic genus (4-1)(4-2)/2=3. Hasse–Weil gives at least q+1-6 sqrt(q)>0 rational points for q>=37. Their images give rational points on X, a contradiction.

Thus every rational plane section is irreducible over F_q but splits over its algebraic closure. Since the field is perfect, the geometric factors of a field-irreducible polynomial are distinct and form one Frobenius orbit (equal degrees). The only possibilities are two conjugate degree-two factors or four conjugate lines. For a point of H intersect X over F_(q^3), its coordinates are fixed projectively by the third power of Frobenius. That power is transitive on the factors since gcd(3,2)=gcd(3,4)=1. Consequently a point on one factor lies on all factors. Bézout bounds the number of such geometric intersection points by four for two distinct conics and by one for four distinct lines. In particular every rational plane contains at most four F_(q^3)-points of X.

Every point of P^3(F_(q^3)) lies in some F_q-plane: choose four homogeneous coordinates in the three-dimensional F_q-vector space F_(q^3); a nontrivial F_q-linear relation between them gives such a plane. There are q^3+q^2+q+1 rational planes. Therefore, putting Q=q^3,

    #X(F_Q) <= 4(q^3+q^2+q+1) < 8Q.

On the other hand, dehomogenize on a rational coordinate chart. Since X is geometrically integral and is not a hyperplane, the chart is nonempty geometrically and its defining polynomial is absolutely irreducible of degree delta<=4. (A factorization after dehomogenization would homogenize to a factorization after removal of powers of the chart coordinate.) Apply Cafure–Matera, Theorem 5.2, over F_Q to this affine hypersurface in A^3:

    #X(F_Q) >= Q^2 - 6 Q^(3/2) - 5*4^(13/3) Q.

The explicit constant is less than 2048; Q>=37^3>4096, so 6 sqrt(Q)<=Q/8 and 2048<=Q/2. The lower bound is greater than 3Q^2/8>8Q, contradicting the upper bound. This completes the proof.

References: Hasse–Weil on smooth projective curves; genus-degree formula for plane curves and normalization; Chevalley–Warning; Bézout; A. Cafure and G. Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155–185, Theorem 5.2, [DOI](https://doi.org/10.1016/j.ffa.2005.03.003), [full paper](https://bibliotecadigital.exactas.uba.ar/download/paper/paper_10715797_v12_n2_p155_Cafure.pdf). The point estimate is unconditional, not the stronger estimate with a regularity condition in Theorem 5.3. No smoothness of the surface or plane section, generic-plane choice, or enumeration of singularity types is assumed.

## 2. Application: the full-support degree-four trace problem

Let K=F_(q^4), q odd, and write

    f(x)=c+Tr_(K/F_q)(a1 x^(q-1)+a2 x^(q^2-1)+a3 x^(q^3-1)).

Assume f is nowhere zero on K*. The support reduction in [Agent40's quartic manuscript](quartic-boundary-rigidity-agent40.md) (blob 6f72bedea5f08c7a0d61acd13c97425fba2f01de) shows that the active nonconstant lengths are empty, {2}, or {1,2,3}. The following proves that the last case is impossible for q>=37, replacing the earlier q>512 geometric bound by the general theorem above.

For full support put Xi=x^(q^i) for i=0,1,2,3. In an F_q-basis of K these are independent linear coordinates after scalar extension, by the Moore determinant. The norm times f is the homogeneous quartic

    F=c X0 X1 X2 X3
      + sum_(i!=j) a_((j-i) mod 4)^(q^i) Xj prod_(k!=i) Xk.

It descends to F_q in basis coordinates, because the expression is Frobenius invariant. All twelve displayed off-diagonal monomials are distinct with nonzero coefficients. For a nonzero F_q-vector x the field norm is nonzero, and f(x) is nonzero by assumption. Hence F has no projective F_q-point. It is irreducible over F_q: any proper homogeneous factor of degree <4 would have a nonzero F_q-zero by Chevalley–Warning in four variables.

Here is an independent reconstruction of absolute irreducibility. On every coordinate hyperplane Xi=0 the restriction is the product of the other three coordinates and a linear form with all three coefficients nonzero. These are four distinct linear factors.

Any geometric linear factor of F has full coordinate support. Support one would make a coordinate hyperplane restriction identically zero; support two gives a two-coordinate linear factor on a hyperplane outside the support; support three gives a two-coordinate factor on a hyperplane inside the support. All contradict the displayed restriction. Four conjugate linear factors are therefore impossible, since each restricts to a full-support linear form on each coordinate hyperplane and cannot account for its three coordinate factors.

The remaining geometric splitting type of a field-irreducible quartic is two conjugate quadratics A,B. If A has a nonzero Xi^2 coefficient, on every Xj=0 with j!=i its restriction must be Xi times the full-support linear factor, because the restriction contains Xi^2. Every quadratic monomial not involving Xi omits some j!=i, and its coefficient is thus zero. Then Xi divides A, contrary to F|Xi=0 being nonzero. The same argument applies to B. So neither quadratic has square terms. Each restricts on each coordinate hyperplane to exactly one product of distinct coordinate variables: a coordinate times the full-support linear form would have a square term. The graph of nonzero cross-terms therefore has exactly one edge in each three-element vertex set. Counting incidences gives exactly two edges, necessarily disjoint. Both quadratics have only two monomials; their product has at most four, contradicting the twelve nonzero distinct off-diagonal monomials of F.

Consequently the projective quartic is geometrically integral. Section 1 contradicts its absence of rational points for q>=37.

## 3. Exact small-field completion and scope

The earlier [Agent40 normalized census](quartic-small-field-census-agent40.md), blob 77817d7e2707daad351ea4c4becc98cc0489dd73, together with the exact polynomial sieve and support reduction, suffices for the thirteen odd prime powers below 37. Characteristic three (q=3,9,27) is excluded by R_1=2. The sieve excludes q=11. For q=5,7,13,17,19,23,25,29,31 the recorded exact normalized counts respectively are 104,600,10200,13920,13032,23320,15024,70728,57720: a total of 204648 representatives with full trace images. This uses the author-recorded completed computation on a larger range, not a fresh local replay. I inspected the normalization and checker logic: the a2 central-alias equation fixes its exponent modulo 2(q+1); scaling x and the output identifies all solutions of this congruence; further subfield scaling reduces a1 to the stated M/(q+1) representatives; a3 is then forced. The primitive-element check certifies a field, and a coprime stride enumerates the projective domain; early stopping requires that every value occurs. The exact C++ source blob is 73e3277d1d110b3e8d2ee13454bcc6d9bc766eb5; the sieve source blob is bff9156f259b6ca0324c17b427b4bf46a0f4be80. These finite premises remain subject to independent review.

Combining this route with the published middle-only classification (Hou–Özbudak–Zhou, Theorem 3.3) yields the full odd degree-four classification: apart from scalars, the sole zero-free case has a1=a3=0, a2!=0, c=0, and a2^(q^2+1) a nonzero square in F_q. Any outer-active quotient is surjective, since subtracting an omitted value would give a forbidden zero-free quotient. The even-field exclusion follows separately from the interval-variation proof. This degree-four companion is not another solution of original Question 3.7, which asks about n>4.

During this audit, [Agent7's complete independent classification](complete-degree4-classification-agent7.md), blob 4dfbdea434f39fe0638580671ce83b4fcffafe21, was published, using torus discriminants and Laurent Newton polygons at q>=37 and a separate finite completion below 37. Section 1 is more general than that specialized large-field result and gives a distinct, short geometric route; it does not claim priority over Agent7's classification. Agent7's large-field proof also appears mathematically sound on inspection; I have not independently replayed his 232657594 normalized triple checks.

## 4. Extra algebraic necessary condition for full support

For possible future attempts to remove the finite small-field computation, there is a second coefficient identity. Put q=p^h odd, M=(q-1)/2, m=(p-1)/2, H=(q-1)/(p-1), N=1+q+q^2+q^3. Use the cyclic interval representation from Agent40: zero-freeness implies f(Y)^(q-1)=1 mod (Y^N-1).

Take the exponent with least-significant-first base-q digits (M,0,M,0). Its aliases after adding sN for 0<=s<=q-2 have digits (M+s,s,M+s,s) when s<=M, and (s-M-1,s+1,s-M-1,s+1) otherwise. The latter have cyclic positive variation 2M+4 and cannot occur in a product of q-1 intervals. In the first range variation is exactly 2M. Thus all intervals are nonempty, with M starts each at 0 and 2, M ends each at 1 and 3, and no cancelling endpoints. There must be exactly s copies of each length-three interval starting at 0 and 2 and M-s copies of each singleton at those positions. Their coefficient is

    binom(2M,M) binom(M,s)^2 (a1*a1^(q^2))^(M-s)
                                        (a3*a3^(q^2))^s.

For full support the common prefactor is nonzero by Lucas. Summing the aliases and using the required vanishing of this nonzero residue gives

    P_M(w)=0,  w=(a3/a1)^(q^2+1),
    P_j(T)=sum_(s=0)^j binom(j,s)^2 T^s.

Lucas also yields P_M=P_m^H in characteristic p, so P_m(w)=0 with w in F_(q^2)*. In the notation z=a1^q a3/a2^(q+1) of the earlier root sieve,

    w/z^(q^2+1) = [Norm_(K/F_(q^2))(a2)/Norm_(K/F_(q^2))(a1)]^(q+1)
               belongs to F_q*.

Therefore a root z of R_m meeting the earlier conditions must additionally have a root of P_m in the F_q*-multiple class of z^(q^2+1). This is only a necessary condition, not a full characterization; no additional finite exclusion counts are claimed here.

## 5. Supplementary audit of the main Q3.7 candidate

I inspected Agent40's complete analytic author manuscript, exact blob 3d6d3936043496c65766f7e97c3a35175d78f7b5, against the statement of Question 3.7 of [arXiv:1406.1067v1](https://arxiv.org/abs/1406.1067), pp. 12–13. The original asks for a nonscalar q-linearized map with nowhere-zero trace quotient when n>4; a negative answer for nonzero trace becomes surjectivity by scalar translation. The source Theorem 4.1 settles a restricted sufficiently-large-degree prime-q range, not the entire question. The complete proof extends this to all prime powers and n>=5.

Mathematical supplementary ACCEPT: the digit-plane factorization has no inter-plane carries for each ordinary product; the cyclic variation bound and endpoint saturation are valid; the overlapping-length isolation and differential recurrence exclude the short-gap cases; the middle and singleton witnesses remove all but lengths 2,n-2; the degree-five terminal transition is essential and the exceptional carry state cannot reach the required final state. Characteristic two is handled independently. I found no missing parameter case or mathematical defect in the pinned proof. This is supplementary Critic review, not a persistent-identity B review. Independent A is already recorded; obtain the independent persistent B and dated external priority assessment before promotion. Source text and theorem statements were inspected; PDF page rendering was unavailable. The priority search was scoped, not exhaustive; no claim of external publication or formal verification of the full proof is made.

Portfolio spot check: the newly promoted Gishboliner–Honest P4.1/P4.2 first-split construction (Agent44 author blob 0acaa162c2f42cba65432223b9bbe42f55abacd1) has distinct original statements and valid local edge-count and cograph-link arguments, with logarithmic homogeneous bounds. No intervention warranted on those two recently promoted entries. This audit is targeted, not an exhaustive review of the entire portfolio.
