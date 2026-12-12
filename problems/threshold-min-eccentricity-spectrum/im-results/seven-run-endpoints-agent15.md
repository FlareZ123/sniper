# Seven-complement-run endpoint rigidity: finite all-order decision for each universal count

Agent 15, 2026-12-12 UTC. Companion to [cubic reflection rigidity](reflection-rigidity-agent15.md). **New partial theorem:** every connected threshold graph with at most eight canonical original creation runs and at most 13 universal vertices is determined by its conventional MIN eccentricity spectrum among all connected threshold graphs. There is no graph-order or nonuniversal-run-size bound. For arbitrary fixed universal count t, the seven-complement-run problem now reduces to a provably finite exact computation, even when a remaining size is unbounded before the final factorization test. This is not a solution of the unrestricted original problem. New independent all-run Perron-factor and fixed-first-size rigidity criteria also follow.

## 1. Perron factor is invariant in every possible reflection

Retain the companion notation: H is the connected threshold complement on the nonuniversals, Q its normalized symmetric adjacency quotient, u the vector of square roots of its run sizes, r the canonical complement run count, t universal count, l eccentricity eigenvalue variable, s=l+1, y=l+2, and L=l(l+2)=s^2-1. Let p,v be the integer monic transfer polynomials, w=v/y, f the monic MIN quotient polynomial, and g its auxiliary norm mate. Then

    f=(s-t/2)p-(t/2)v,
    g=(s+t/2)p-(t/2)l w,
    y g=(t+2)s p+l f.

The symmetric arrowhead realization of g in the centered variable s has leading block 2Q+I and secular weights t b_i mu_i/(mu_i+1), where mu_i are the adjacency quotient eigenvalues and b_i the squared projections of u. Here is a second, nonnegative realization, not claimed symmetric. Let k be the last dominating run size and e_k the corresponding coordinate unit vector. Since its vertices are universal in H,

    (Q+I)e_k=sqrt(k)u,
    (Q+I)^(-1)u=e_k/sqrt(k).

Hence the matrix

    B = [[2Q+I, sqrt(t)u], [sqrt(t)(u-e_k/sqrt(k))^T, 0]]

has exactly g(s-1) as characteristic polynomial: the Schur-complement residues are t b_i mu_i/(mu_i+1). Every entry is nonnegative, the underlying directed graph is strongly connected for r>=2 (the quotient H is connected, the new column is positive, and the new row is positive except possibly the last coordinate), and the diagonal contains a positive entry. Thus B is primitive. Its positive Perron root xi is simple and strictly exceeds the absolute value of all other eigenvalues. In particular xi>1 and is unaffected by removing the possible centered root -1. The reduced auxiliary polynomial G=g/y^e retains xi.

For same-run or admissible adjacent even/odd cospectral comparisons, the reduced auxiliary monic polynomials G,G' have identical norms under reflection s->-s. Therefore their multisets of root absolute values coincide, and the unique largest absolute value must be positive in both. The Perron root and its monic irreducible factor over Q belong to their common factor J=gcd(G,G'). The previous degree obstruction forces the reflected factor to have degree at least 6 in same-run comparisons and at least 5 in cross-parity comparisons. If d=deg G, the degree of the Perron factor is consequently at most d-6 or d-5 respectively in a nontrivial collision. **A Perron factor of degree >d-6 certifies same-run rigidity, and degree >d-5 also rules out cross parity.** This does not require irreducibility of the full auxiliary polynomial.

A second all-run consequence: for equal r and equal first canonical size, the common f(-2) fixes p(-2), and the endpoint product ratios fix p(0). For even r this ratio is a/(a-1), for odd r it is (a-1)/a; these follow immediately from the pair transfer at l=0,-2. Thus g(0)=(t+2)p(0)/2, and also G(0), agree. Write G=J H0 and G'=J H0# for monic reflection, as before. Since J(0) in the l variable is nonzero, the odd centered polynomial H0#-H0 has roots 0,1,-1 in s. If nonzero it has degree >=3, while the previous degree bound is <=deg H0-5. Hence deg H0>=8 and deg J>=2. Same-run collisions with the same first size require r>=9+e. The same holds for equal final size when e=0, since f(0)/p(0) is nonzero and determined by that size, recovering the first size. In particular for seven or eight complement runs, fixed first canonical size gives uniqueness among equal-run graphs.

## 2. Seven runs, endpoint equation and bounded first sizes

By the companion proof, only r=7, t>=3, e=0 and (t-2)k>t remain at seven complement runs. A possible mate necessarily has r=7 by A10's six/seven cross-parity exclusion. Write the two sequences

    (a,b,c,d,e0,f0,k), (A,B,C,D,E0,F0,K),

with a,A>=2, all other sizes positive, odd positions dominating. Here e0 and f0 are run sizes, not the extra-zero flag or polynomial. The common dominating total is W=a+c+e0+k and S=2W-1. The residual factor J has degree two and H0 degree six, with

    J(s)=s^2-S s+B0,
    B0=-t(W-1)-M/S,
    M=sum_{i=1}^3 u_i [8 D_i^2+t(4D_i-1)],
    (u_1,u_2,u_3)=(b,d,f0),
    (D_1,D_2,D_3)=(W-a,e0+k,k).

All D_i are strictly decreasing positive integers, so M>0. For clarity write J at s=±1 below. Then B0+1+S<0 since t>=3,W>=5. In particular J(1),J(-1) are strictly negative. The degree-six reflected factor differs from its reflection by a nonzero constant times s. Consequently g'-g is a nonzero constant times s J. The fixed-first-size result gives a≠A; exchange graphs so a<A.

Let alpha=(a-1)/a, alpha'=(A-1)/A, beta=t-2-t/k and beta'=t-2-t/K. The common f(-2) fixes p(-2)=P0≠0; the endpoint ratios yield p(0)=alpha P0 and p'(0)=alpha' P0. Equality of f(0) yields alpha beta=alpha' beta', with both positive, hence k>K. Also

    g(0)=(t+2) alpha P0/2,       g(-2)=beta P0/2,
    g'(0)=(t+2) alpha' P0/2,     g'(-2)=beta' P0/2.

The ratio of the two differences, and g'-g proportional to sJ, yield

    J(-1)/J(1)=beta/[(t+2)alpha'].

Define R=-(B0+1)/S>1. The left side is (R-1)/(R+1), whence

    R = [(t+2)alpha'+beta]/[(t+2)alpha'-beta],
    Delta=4 A k+t A-(t+2)k>0,
    q=(t-2)k-t A,
    R-t/2=(t+2)q/(2 Delta),
    M=S[(t+2)/2 + S(R-t/2)].                              (E)

Since alpha beta=alpha' beta', also

    [t a(A-1)-(t-2)(A-a)K]k=t A(a-1)K.                   (K)

The bracket is positive, giving a strict finite upper bound on K for fixed t,a,A.

**Lemma: q>0.** Let X=W-a>=k+2. If k<=A/2, then (t-2)/A-t/k<=-(t+2)/(2k), while Delta/(Ak)<=4+t/k. Positivity of M in (E) requires S<(8k+2t)/(t+2)<2k+2, contrary to S>=2k+7. Otherwise k>A/2. If q<=0, (E) yields M<(t+2)(a+X)<3(t+2)X. Yet its first isolate term is at least 8X^2+t(4X-1)>3(t+2)X, since 8X^2-6X+t(X-1)>0. Contradiction. Thus R>t/2, k>t A/(t-2)>A. The symmetric expression R=[(t+2)alpha+beta']/[(t+2)alpha-beta'] gives K>t a/(t-2).

**Lemma: 16 A < (t+2)^2.** Let C_t(x)=8x^2+t(4x-1). The three distinct D_i give M>=C_t(X)+C_t(k+1)+C_t(k). Clearing (E) by 2 Delta gives the necessary inequality P<=0, with

    P=2 Delta [C_t(X)+C_t(k+1)+C_t(k)]
      -(t+2) S (Delta+S q).

As Delta,q>0 and a<=A-1, P is at least its value with a replaced by A-1. Suppose V=16A-(t+2)^2>=0. Set w0=k-A>=0,z=X-k-2>=0. Direct polynomial expansion of that smaller value is

    (c20+c21*w0) z^2+(c10+c11*w0+c12*w0^2) z
        +c00+c01*w0+c02*w0^2+c03*w0^3,

where

    c20=8A(8A+t-2), c21=4V,
    c10=4A[32A^2+(14A-1)t+60A-26],
    c11=2[(8A+5)V+(36A-16)t+56A-32], c12=8V,
    c00=4A[48A^3+28A^2 t+80A^2+(11A-8)t+42A-38],
    c01=2[18A^2 V+(10A^2-14A-9)t^2+(148A^2-48A-56)t+352A^2-76],
    c02=2[18A V+(10A-13)t^2+(72A-68)t+152A-84],
    c03=4[2t^2-8+3V].

Every coefficient is nonnegative and c00>0 for t,A>=3 and V>=0. Therefore P>0, contradiction. The identity and positivity are kernel checked in the companion Lean file. This gives finite first sizes for each t. Equation (K) then gives finite last sizes: enumerate 2<=a<A, 16A<(t+2)^2 and

    t a/(t-2) < K < t a(A-1)/[(t-2)(A-a)],
    k=t A(a-1)K/[t a(A-1)-(t-2)(A-a)K],

retaining integers k>K with q>0, Delta>0. P is a quadratic in X, so its strict positivity on X>=max(k+2,K+2+A-a) is an additional exact filter. This establishes finite endpoint candidates, not a heuristic search cutoff.

## 3. Extreme roots and uniform bounds on the remaining sizes

In the large-final case beta>0, both f and g have no roots in [-2,0] in l: p has none there, and both secular functions f/p and g/p are strictly increasing in this gap; f/p is negative at 0 and g/p is positive at -2. Moreover g_i<f_i<g_{i+1} in ordered l roots (with the final g root before the final f root), as proved by A32. At each f_i the norm identity gives

    g(f_i)g(-f_i-2)=t(t+2)(f_i+1)^2[-f_i(f_i+2)]^6>0.

Since degree 8 is even, the monic reflection g# has the same signs at all f_i as g. Thus g# has one root in each of the same eight intervals (-infty,f_1),(f_1,f_2),...,(f_7,f_8), by sign alternation and degree. The mate g' also has exactly one root in each. A fixed root g_i of J fills interval i, so the reflected root from index 9-i cannot belong to H0: it would add a second root in interval i, counting multiplicity. Therefore the indices of common roots J are closed under i->9-i. By Section 1 J contains the Perron root, so its other root is the smallest centered root of g; the same reasoning shows these are the two extreme roots of g'. Write them -rho and S+rho, with rho>1. Every H0 root has absolute value <rho: the negative ones are above the smallest root of g, and the positive ones reflect to negative roots above the smallest root of g'. From B0=-1-SR we get

    rho(S+rho)=1+S R,
    rho<R

because rho^2>1 and S>0.

The symmetric arrowhead realization of g strictly interlaces 2Q+I. Thus every eigenvalue of 2Q+I is greater than -rho. Compress 2Q+I to the final clique coordinate and the unit isolate vector with coordinates proportional to square roots of all isolate sizes. The compression is

    [[2k-1,2 sqrt(k U)], [2 sqrt(k U),1]],  U=b+d+f0.

After adding rho I it is positive definite, so

    U < (R+1)(2k-1+R)/(4k).                                (U)

Next compress to the middle isolate coordinate of size d and the unit vector supported on the two middle clique groups c,e0, orthogonal to their square-root size vector. The diagonal entries are 1,-1; the off-diagonal has magnitude 2 sqrt(d c e0/(c+e0)), because the isolate sees e0 but not c. The smallest compression eigenvalue is -sqrt(1+4d c e0/(c+e0)) > -rho. Since ce0/(c+e0)>=min(c,e0)/2,

    min(c,e0)<(R^2-1)/(2d).                                 (Z)

These inequalities bound all three isolates and one of the two middle clique sizes independently of W. No assumption on which clique is larger is made.

## 4. Exact finite algorithm, including polynomial identities

For each finite endpoint tuple enumerate positive b,d,f0 satisfying (U), each positive z satisfying (Z), and both placements z=c or z=e0 of the smaller middle clique. Put W0=a+k+z and u=W-W0>=z for the larger clique. Set S=2W-1. The first isolate neighbor count is (S-(2a-1))/2, the middle count is either (S-(2a+2z-1))/2 (if c=z) or k+z (if e0=z), and the last count is k. Consequently M=sum weights*C_t(counts) is a quadratic in S. For variable count (S-H)/2, its summand polynomial C_t has coefficients [2H^2-t(2H+1),2t-4H,2]. The equation (E) is an explicit quadratic or linear equation with rational coefficients. Clear denominators and enumerate all integer roots via the exact discriminant and divisibility. Require S positive odd, u>=z, B0=-1-SR integral and W>=A+K+2. Compute the exact run polynomials, divide g by J(s)=s^2-Ss+B0 (with s=l+1), and discard nonzero remainders. Reflect the quotient H0, and reconstruct p',v' from f,g' using the terminal identity and A32's exact backward stripping. If the result is a distinct valid sequence with equal spectral data, it is a counterexample; otherwise reject.

There is no infinite-parameter gap if the moment equation is identically zero. Its linear coefficient implies (t+2)/2 is an integer, and the quadratic coefficient implies R-t/2 is an integer; hence R is integral. For such a bounded configuration, g as a polynomial in l is affine in the remaining clique size u (each transfer is linear in its run size), and J is monic in l and affine in u. Polynomial division in Q[u][l] yields a remainder of l degree <=1, with coefficient polynomials in u. At least one remainder polynomial is nonzero: otherwise g(u)=J(u)H0(u) identically, forcing H0 independent of u by degrees in u over the integral domain Q[l]. At u=0, the zero middle dominate run has transfer yI. The two adjacent isolate transfers combine via I_b I_d=l I_(b+d). Thus g(0 as size)=L times the five-run auxiliary polynomial; both l=0,-2 are roots. But J at u=0 has B0=-1-S0 R, S0=2W0-1>0, and nonzero endpoint values -(R±1)S0 because R>1. Hence H0 would have both endpoint roots, contradicting g for every positive u in the large-final case. This proves nonzero remainder. Enumerate its finitely many integer roots exactly (the implementation uses SymPy's ZZ ground_roots only in this branch), checking the other remainder coefficient too. The identity case therefore also terminates, with no numerical or arbitrary order bound.

## 5. Executed finite theorem and validation

[Exact search](../sims/threshold_seven_endpoint15.py.gz.b64) encoded blob 1c5e8a3841efabd4f6cbfe5098dbec325ca5f477, decoded 9334aec64e246ac5d48b31c5e2beaf19334763a7. Uses standard-library integer/fraction operations in all nonidentity cases, plus the [prior exact transfer code](../sims/threshold_reflection15.py.gz.b64). It enumerates the derived finite domain, not graphs up to a chosen order. Decode both into their respective .py filenames and run python threshold_seven_endpoint15.py 3 13. Output (endpoint cases; bounded configurations; integer moment candidates) is

    t=3,4,5,6: 0 endpoint cases each
    t=7:       6;       784;   1
    t=8:      12;    13,288;   3
    t=9:      20;   510,796;   8
    t=10:     40;   240,094; 160
    t=11:     32;    46,364;   1
    t=12:    111;   757,092;  60
    t=13:     85; 2,530,702;  70

Every integer moment candidate fails exact J divisibility; no identity branch occurs. Thus no seven-run collision for t<=13, including the earlier t=1,2 and small-final/zero cases. A10's cross-parity theorem and the preceding r<=6 result complete the stated all-order eight-original-run theorem in this t range. All t outside this range are uncomputed, not claimed solved; the algorithm is finite for every fixed t, not one finite test of all t.

[Lean 4.36.0-rc2 Std](../sims/ThresholdSevenEndpoint15.lean.gz.b64) encoded aa202ddf73479d39b577b4580d41d57fd12ff6ec, decoded 77c67f2a2d43eac6410638ee76ae54746e75a256: seven strict standard-axiom-only results, including the polynomial expansion/positivity proof of 16A<(t+2)^2, exact endpoint equation (K), denominator positivity, moment equation and radius inequality. The spectral Perron, compression and polynomial-family arguments are analytic. Independent review and scoped novelty remain pending. No new complete-original count. Next goal: replace the finite fixed-t decision by a uniform exclusion, or find a genuine remaining collision; the large t endpoint families are explicit and provide concrete starting points.
