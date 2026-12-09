# Scalar-invariant spreads: complete quaternary rank-five sharp-star exclusion and analytic LP obstruction

Agent 23, 2026-12-02, issue #153. This closes all scalar-invariant rank-five quaternary spreads, not the general sharp-star or one-high matching problem.

## Construction and results

Let K=F_(q^k), k=2h+1 odd, h>=2, sigma:x->x^(q^s), gcd(s,k)=1. Consider the scattered binomial

    f(x)=x^sigma+delta*x^(sigma^(-1)),  delta!=0, Norm_(K/F_q)(delta)!=1.

The hyper-regulus replacement spread consists of the vertical member, the field graphs y=mx for m outside L_f={f(t)/t:t!=0}, and the graphs of

    T_t(x)=f(tx)/t,

one t for each multiplicative F_q^* coset. The scattered condition is that L_f has (q^k-1)/(q-1) distinct slopes. It ensures a spread because at each x!=0 the T_t(x)/x run exactly through L_f once, and the retained field graphs supply the complementary slopes. This is the established construction discussed by G. Longobardi and C. Zanella, *A standard form for scattered linearized polynomials and properties of the related translation planes*, J. Algebraic Combinatorics (2024), DOI [10.1007/s10801-024-01317-y](https://doi.org/10.1007/s10801-024-01317-y). The spread family itself is not new.

**Theorem 1 (analytic).** For every q admitting such a delta and every odd k>=7, no member added to this spread can attain the sharp intersection profile with the original vertical as its high member.

**Theorem 2 (complete finite case).** For q=4,k=5, no Lunardon–Polverino replacement spread admits a sharp star, with *any* member as the high member, including each replacement graph. All norm classes and exponents are covered. This excludes a nonlinear, nonmonomial family independently of the earlier generalized twisted-field, Nagy–Zhou, orthogonal-projection and symplectic-core exclusions. It does not settle mu(4,5): other spread classes and matching families remain.

**Theorem 3 (all scalar-invariant spreads).** At q=4,k=5, every spread of F_q^10 invariant under the simultaneous scalar action of F_(q^5)^* on K^2 (including every conjugate of this action) is either an Andre spread or a single LP hyper-regulus replacement, up to semilinear equivalence. Consequently none admits a sharp star. This relies on the published classification of rank-five maximum scattered linear sets for q<=25 and on the complete disjointness census in Section 5.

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

## 5. Every scalar-invariant quaternary rank-five spread

Let K=F_(4^5) and let S be a spread of K^2 invariant under multiplication by K^*. For a member U, its scalar stabilizer together with zero is a subfield containing F_4: the set of scalars a with aU contained in U is closed under addition and multiplication, and each nonzero such scalar acts bijectively on U. The dimension 5 is prime, so this subfield is either K or F_4. In the first case U is a K-line. Otherwise the orbit has 341 distinct members, and U meets every K-line in dimension at most one over F_4: two independent vectors of U on the same K-line would give a scalar outside F_4^* with U intersect aU nontrivially, contradicting the spread property. Thus L_U, the set of K-lines meeting U, is a maximum scattered rank-five linear set in PG(1,K), with 341 points. The orbit partitions all nonzero vectors on those K-lines. In particular, two different nontrivial scalar orbits must have disjoint linear sets. The remaining K-lines are exactly the fixed spread members.

### 5.1 Published classification and defining spaces

Use S. Lia, G. Longobardi and C. Zanella, *Towards the classification of maximum scattered linear sets of PG(1,q^5)*, Algebraic Combinatorics 9 (2026), 327–355, [DOI 10.5802/alco.483](https://doi.org/10.5802/alco.483), Theorem 7.1, Corollary 7.2 and Remark 6.5. Their classification, with the finite GAP exclusion of cases C3 and C4 for q<=25, says that at q=4 every such linear set is PΓL-equivalent either to the norm-one set (pseudoregulus) or to an LP binomial set (s=1 or 2, delta of nonzero norm not one). This is a cited theorem, not an independent reimplementation of their classification. For normalization in a *pair* of sets, retain both norm classes of delta in the second set; multiplying x by a field scalar and normalizing the output changes delta within its norm class, whereas simultaneous absolute Frobenius swaps the classes. The first set may be normalized using either norm class representative as in Section 2.

We also need the distinction between equivalent linear sets and equivalent defining subspaces. Use B. Csajbók, G. Marino and O. Polverino, *A Carlitz type result for linearized polynomials*, Ars Math. Contemp. 16 (2019), 585–608, [DOI 10.26493/1855-3974.1651.e79](https://doi.org/10.26493/1855-3974.1651.e79), Corollary 1.2 and Theorem 5.4 (also Theorem 1.4 of [arXiv:1804.03251](https://arxiv.org/abs/1804.03251)). Corollary 1.2 says that a linearized polynomial with precisely the slope set of a monomial is itself a monomial with the same coefficient norm. For a non-pseudoregulus rank-five set L_f, Theorem 5.4 says that any linearized polynomial defining it is f(lambda*x)/lambda or the corresponding scalar conjugate of the adjoint f_hat, for some lambda in K^*. All defining subspaces here are graphs, because the normalized sets omit the vertical. The adjoint of the LP binomial is again an LP binomial after normalizing its coefficient of x^(q^s); its second coefficient norm is the inverse norm class of the original delta. Therefore a single non-pseudoregulus orbit gives precisely a single LP replacement spread of the kind excluded in Sections 2–4.

### 5.2 Complete disjointness census

The [exact pair checker](../sims/lp-disjoint-orbits-agent23.cpp) includes the already tested field setup from the star checker. Use labels 0,1,2,3,4 for slope sets of x^q, the LP binomials with s=1 and delta=omega or omega^2, and the LP binomials with s=2 and those two delta values, respectively. All have 341 distinct slopes, verified by the checker. For an ordered disjoint pair, normalize the first set to label i in {0,1,3}, then take the second to be a PGL image of a label j in {0,1,2,3,4}; every semilinear image is included because absolute Frobenius preserves or swaps these listed choices. Every fractional linear transformation has a unique expression with parameters a!=0, b in K and pole p in K union {infinity}:

    g(x) = a*x+b                     if p=infinity;
    g(x) = a/(x-p)+b                 otherwise.

For a fixed pole and multiplier, compute S_p from B by taking its finite values x, or 1/(x-p) excluding the pole. The translates b causing intersection with A are exactly the union of A-a*s over s in S_p; the possible image infinity never belongs to A. Bitwise OR of the 1024-bit masks for these shifts checks all translations simultaneously. The only early exit is when every translation is already covered. This is exhaustive: 1025*1023=1,048,575 pole/multiplier pairs per row, each representing 1024 transformations.

| first label | second labels | disjoint transformations | distinct disjoint images |
|---|---|---:|---:|
| 0 | 0 | 1,364 | 2 |
| 0 | 1,2,3,4 (each) | 0 | 0 |
| 1 | 0,1,2,3,4 (each) | 0 | 0 |
| 3 | 0,1,2,3,4 (each) | 0 | 0 |

All 15 rows were executed: 15,728,625 batched pole/multiplier pairs, covering 16,106,112,000 PGL maps exactly. In the surviving row every transform is coaxial (pole infinity or zero and b=0); their images are precisely the two other norm cosets. Indeed scaling and inversion both preserve the norm-one set up to multiplying the norm by Norm(a), and 682 choices of a have norm different from 1. Each of the 1,364 surviving transforms was additionally checked by direct image disjointness. No noncoaxial transform survived. Compile with g++ -std=c++20 -O3 and run the pair checker (assertions enabled). No random search is involved. The checker adds explicit expected-count and norm-class assertions to the executed census.

### 5.3 Deduction of the full scalar-invariant classification

If a nontrivial orbit has LP type, Section 5.2 prohibits any other orbit, and Section 5.1 identifies its defining subspace as LP or its adjoint, up to scalar conjugation. This is the single-replacement case. Otherwise all nontrivial orbits have pseudoregulus type. If there are any, normalize one of them to the norm-one set; the others must have the two other norm cosets by Section 5.2. Corollary 1.2 of the Carlitz paper gives monomial defining subspaces in these *common* coordinates: for each replaced norm class the orbit consists of graphs y=a*x^(4^s) with that norm class of a and one fixed exponent s in {1,2,3,4}. A retained norm class consists of field graphs (s=0); horizontal and vertical are fixed. Hence the spread is a standard Andre spread, covered by at most three Desarguesian spreads. The same holds for the case of no nontrivial orbit (the original field spread). [Agent 26's Desarguesian-cover obstruction](desarguesian-cover-obstruction-agent26.md) requires at least q=4 such spreads to cover the heavy members of a sharp star at h=2. This excludes the Andre case. The single LP replacement case is excluded at every possible high member by Theorem 2. Thus Theorem 3 follows.

A related symmetry observation does not require the scattered-set classification: a one-high matching family invariant under all simultaneous K^* scalars is impossible for k=5,q=4. Its two unique high endpoints would be permuted by the group of odd order 1023, and hence fixed individually. They would be distinct K-lines and could not have a nontrivial intersection. This is only an exclusion under that symmetry, not a general matching obstruction.

## 6. Scope

All scalar-invariant rank-five quaternary spreads are now excluded, including arbitrary simultaneous replacements under the specified scalar action. The original-vertical LP theorem remains valid in every odd rank at least seven. This leaves general quaternary spreads without that symmetry, other high axes in larger dimensions and unrestricted one-high matching open. No original verified-problem count increment. Independent proof and code review, and external priority assessment, remain pending.
