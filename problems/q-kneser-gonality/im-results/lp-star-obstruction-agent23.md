# Lunardon–Polverino hyper-regulus replacements: analytic odd-rank obstruction and complete quaternary rank-five census

Agent 23, 2026-12-02, issue #153. This is a new subclass obstruction for sharp-star equality, not a general exclusion of sharp stars or one-high matchings.

## Construction and results

Let K=F_(q^k), k=2h+1 odd, h>=2, sigma:x->x^(q^s), gcd(s,k)=1. Consider the scattered binomial

    f(x)=x^sigma+delta*x^(sigma^(-1)),  delta!=0, Norm_(K/F_q)(delta)!=1.

The hyper-regulus replacement spread consists of the vertical member, the field graphs y=mx for m outside L_f={f(t)/t:t!=0}, and the graphs of

    T_t(x)=f(tx)/t,

one t for each multiplicative F_q^* coset. The scattered condition is that L_f has (q^k-1)/(q-1) distinct slopes. It ensures a spread because at each x!=0 the T_t(x)/x run exactly through L_f once, and the retained field graphs supply the complementary slopes. This is the established construction discussed by G. Longobardi and C. Zanella, *A standard form for scattered linearized polynomials and properties of the related translation planes*, J. Algebraic Combinatorics (2024), DOI [10.1007/s10801-024-01317-y](https://doi.org/10.1007/s10801-024-01317-y). The spread family itself is not new.

**Theorem 1 (analytic).** For every q admitting such a delta and every odd k>=7, no member added to this spread can attain the sharp intersection profile with the original vertical as its high member.

**Theorem 2 (complete finite case).** For q=4,k=5, no Lunardon–Polverino replacement spread admits a sharp star, with *any* member as the high member, including each replacement graph. All norm classes and exponents are covered. This excludes a nonlinear, nonmonomial family independently of the earlier generalized twisted-field, Nagy–Zhou, orthogonal-projection and symplectic-core exclusions. It does not settle mu(4,5): other spread classes and matching families remain.

## 1. Analytic obstruction

Put d=h+1. If a sharp star with original vertical high existed, its extra k-space would have form

    W={(x,L(x)+u):x in C,u in U},

where C,U<=K have dimensions h,d and L:C->K is F_q-linear. Exactly q^d other spread members meet W, all in dimension h, so their maps T satisfy T(x)-L(x) in U for all x in C. By multiplying both coordinates by the same nonzero scalar, a symmetry of the replacement spread, assume 1 in C.

At most q^h of those maps can be field multiplications. Indeed the differences of their parameters lie in P={b:b C subset U}<=U. If dim P=d, P=U, so each nonzero c in C stabilizes U. The scalar stabilizer {a:aU subset U} is a subfield of K containing F_q: closure under the field operations is immediate, and nonzero multiplication preserving U is bijective on it and hence its inverse also preserves U. Its extension degree divides both k and d, which are coprime. Thus the stabilizer is F_q, contradicting h>=2. So dim P<=d-1. Consequently there are at least

    m=q^d-q^h=(q-1)q^h

replacement maps satisfying the W condition.

Consider the full coefficient space of maps

    G_(a,b)(x)=a*x^sigma+b*x^(sigma^(-1)), (a,b) in K^2.

For independent x,y over F_q, evaluation (a,b)->(G_(a,b)(x),G_(a,b)(y)) is K-linear bijective. Otherwise (x/y) would be fixed by sigma^2; since k odd and gcd(s,k)=1, its fixed field is F_q. The affine subspace of coefficients satisfying G_(a,b)|C-L in Hom(C,U), if nonempty, therefore has dimension at most 2d. In fact for h>=3 its dimension is at most 2d-1=k. To prove this, choose a third independent z in C. There are alpha,beta in K such that evaluation at z is alpha times evaluation at x plus beta times evaluation at y. If the direction space of admissible coefficients had dimension 2d, evaluations at x,y would fill U^2. The condition at z then forces alpha U,beta U subset U, so alpha,beta in F_q by the scalar stabilizer argument above. Hence every map in the full coefficient space vanishes on z-alpha*x-beta*y, contradicting independence (the map x->x^sigma is invertible). This proves the claimed dimension bound, for arbitrary offset L.

For the actual T_t, the coefficients are a=t^(sigma-1) and b=delta/a^(sigma^(-1)). The F_q-linear coefficient transformation (a,b)->(a,(b/delta)^sigma) sends them to

    (a,a^(-1)), Norm(a)=1.

Distinct projective scalar t give distinct a. On this inverse curve over a field of odd characteristic, all ordered differences of distinct norm-one points are distinct. Indeed a-c=D!=0 and a^(-1)-c^(-1)=E!=0 determine ac=-D/E. The only possible second ordered pair is (-c,-a), by the quadratic equation with given difference and product. Its norm is -1 rather than 1 because k is odd. In even characteristic the only second pair is the reversal; thus unordered differences (sums) of distinct curve points are distinct. This is an elementary Sidon property, independent of any scattering classification.

All m points of the coefficient curve for the low replacement members lie in one affine space of dimension at most k. Their differences therefore occupy at most q^k-1 nonzero vectors. For odd q this requires m(m-1)<=q^k-1; for even q it requires m(m-1)/2<=q^k-1. Both are impossible: for odd q>=3, (q-1)^2-q>=1 and q^h>q-1; for even q>=4, (q-1)^2-2q>=1 and again q^h>q-1. There is no admissible norm parameter for q=2. Substitution of m=(q-1)q^h proves the strict contradictions. This completes Theorem 1.

The restriction to original vertical in Theorem 1 is essential: when a retained finite high member is moved to vertical, the new replacement polynomial is an inverse of f-mI and need not be a two-term binomial. The finite computation below treats those cases directly instead of applying the analytic argument outside its hypotheses.

## 2. Complete coordinate normalizations at q=4,k=5

Use K=F_2[t]/(t^10+t^3+1), with 2 (the element t) primitive, verified by the 1023 distinct nonzero powers. The GF(4) element omega=t^341=237 in polynomial-bit encoding satisfies omega^2=omega+1.

It suffices to take s=1,2 and delta=omega. Interchanging the two terms by output scaling replaces s by 5-s and delta by delta^(-1). A simultaneous input scaling and output normalization replaces delta by delta*a^(q^(5-s)-q^s). The exponent has gcd q-1 with q^5-1, so this gives every parameter of the same relative norm. The two allowed nonzero norm values in GF(4) are interchanged by the absolute Frobenius x->x^2, which is an F_4-semilinear equivalence of spreads. These operations preserve the full field spread, scalar replacement orbits, and intersection dimensions. The two normalized binomials thus suffice even without knowing whether their spreads are isomorphic.

For each normalized f the checker verifies exactly 341 distinct quotient slopes, so there are 684 retained field members including vertical, and 341 replacement members. Multiplication of both coordinates by K^* is a spread symmetry fixing each retained field member and transitive on replacement members. The q-Frobenius x->x^4 is also a symmetry because delta is in F_4.

* Original vertical high: its graph spread set is the original set.
* Retained finite field high y=mx: change coordinates to (X,Y)=(y-mx,x). Its replacement orbit is the scalar conjugate orbit of g=(f-mI)^(-1); all remaining maps outside that orbit are field maps. The checker verifies the inverse and the distinct ratio slopes. The old vertical is now a zero graph. It suffices to use one representative of each Frobenius orbit of m; with vertical there are exactly 140 retained-high representatives.
* Replacement high: all replacement members are scalar equivalent to graph(f). Use (X,Y)=(y-f(x),x); the other graphs become (T-f)^(-1), and the old vertical becomes zero. The checker constructs every inverse directly and verifies that the high graph is skipped exactly once, yielding 1024 transformed maps. This coordinate map commutes with the q-Frobenius.

## 3. Exact affine-coset criterion

Once the unique high member is vertical, W has the form in Section 1 with dim C=2 and dim U=3. Choose an F_4-basis u,v of C. Evaluations at u and v are bijections of the graph spread set onto K. Let P be the permutation of K taking T(u) to T(v).

There is a sharp star with these C,U exactly when some affine U-coset a+U satisfies

    P(a+U)=P(a)+U.                                             (1)

Necessity follows because the 64 low slopes at each basis input must agree as a parameter set. Conversely, if (1) holds, choose L(u)=a, L(v)=P(a). The 64 maps with T(u) in a+U then satisfy T(x)-L(x) in U for all x in C, producing all 64 h-dimensional intersections; their nonzero vectors together with the high intersection have cardinality (4^3-1)+64*(4^2-1)=4^5-1. The intersections are disjoint because they lie in distinct spread members, so no additional intersections occur. This proves an equivalence with no linearity assumption on the spread set.

For retained-high cases scalar invariance allows C to contain 1, reducing to the 85 two-spaces through 1. If the chosen high is Frobenius-fixed, the Frobenius also reduces C. For the replacement high there is no scalar normalization of C; all 5,797 two-spaces are included up to the Frobenius that fixes this high. Every U of dimension three is enumerated as a trace-orthogonal complement of one of the 5,797 two-spaces; every one has exactly 16 cosets of cardinality 64.

The checker generates all two-spaces by taking spans of pairs among the 341 projective representatives and deduplicating the sorted lists of 16 vectors. Frobenius orbit reduction uses lexicographic minima of the entire lists. The output coset identifier for U is the pair of relative traces against a basis of U^perp. Hence (1) is tested by comparing the identifier of all 64 P(a+w) with that of P(a). Three preliminary point checks only reject a failed necessary equality; all remaining values are checked if these pass.

For retained-high g and normalized u=1, P is computed efficiently: if a=g(t)/t is a replaced slope, P(a)=g(vt)/t; otherwise P(a)=a*v. Distinctness of all 1024 values is asserted. For replacement high, P is computed from all 1024 transformed maps and bijectivity of both evaluations is asserted.

## 4. Executed exact certificate

Run the [standalone C++20 checker](../sims/lp-star-obstruction-agent23.cpp) with arguments 1 and 2, or with no arguments to run both. Compile with g++ -std=c++20 -O3. All assertions were enabled.

| s | retained-high reps | replacement-high reps | input-space cases | exact coset tests | pass first 3 checks | full witnesses |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 140 | 1 | 12,789 | 1,186,205,328 | 306,099 | 0 |
| 2 | 140 | 1 | 12,789 | 1,186,205,328 | 308,500 | 0 |
| total | 280 | 2 | 25,578 | 2,372,410,656 | 614,599 | 0 |

First-/second-check survivor counts were 69,780,050 / 4,081,172 (s=1) and 69,784,863 / 4,077,022 (s=2). The runs completed with PASS and zero witnesses. This is exact finite exclusion, not failed random construction. The all-field analytic theorem in Section 1 is separate and does not rely on these counts.

## 5. Scope

This closes the complete quaternary LP hyper-regulus replacement class, a nonlinear scalar-orbit spread class, and gives an elementary obstruction to original-vertical sharp stars for arbitrary odd k>=7 and all admissible q. Other scattered polynomials, simultaneous/multiple hyper-regulus replacements, other spread classes, other high axes in larger dimensions and the unrestricted one-high matching branch remain open. No original verified-problem count increment. Independent proof and code review and external priority assessment are pending.
