# Complete consecutive-gap endpoint closure by parity clusters and exact radical exclusion

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem toward Lee--Maglione--Voll Conjecture 5.3. Extends [aligned-competitor closure](endpoint-aligned-competitor-agent74.md), blob 20e6eb6a15672b345b69cf2ada1df6ef1651997d, using [paired transfer](endpoint-reverse-singleton-agent74.md), blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, the original [symmetric transfer](two-source-single-edge-outer-agent74.md), blob 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7, and [A53 hull theorem](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. The finite computations below are exact and exhaustive over the indicated rational parameter cells, not a bounded-mass experiment. No independent review, external priority, or original-problem count asserted.

**Theorem.** On a positively integer-weighted rank-two four-run path minus^L plus^1 minus^Q plus^R, assume S=D<T, min(L,R)=2, L,R>=2, Q>=2 and E=T-S<=H=u_L+v_R. The rank-one boundary factor does not vanish at any prime-power field specialization. In particular the entire residual binary Q=2, E=H consecutive-gap family left by the aligned-competitor theorem is closed, with arbitrary positive integer masses and both choices of longer arm. Reflection handles T=D<S. The separate E>H, S<=v, short-tied-arm regime and the larger-arm/Q=1 regimes are not claimed solved.

## 1. Reduction and digit visibility

The earlier first-gap, digit-gap, late-competitor and aligned-competitor theorems reduce the stated regime to q=2^f, Q=2 and

    E=H=r*g, r=max(L,R)>=2,
    {U,V}={1+y, 1+y+...+y^(r-1)}, y=x^g,
    B=B_2<=2H+g, M/f>H.

Here x=q^(1/M), a=a_1, b=b_1, S=a+b, a_i=a+u_i, b_j=b+v_j, u=u_L<b, b+v_R<B_1<B, M=S+B+c with c>0. Thus H<B_1<B<S, S+H=B_1+B. We retain N from the exact paired transfer and put F=UV-1+x^H=2*sum_(j=1..r)x^(jg), G=N+F. The earlier exact window shows that G is an integral convergent series of order strictly above H+g, and order at least min(H+B_1,S+g)>=S-g.

Suppose N(x)=0. If G has no odd coefficient, the term -2*x^g is a unique least valuation in N, contradiction. Otherwise let h be the first odd coefficient of G. Normalize the 2-adic valuation by nu(x)=1. Comparing the least valuation g+M/f of F with h (all even terms of G have larger valuation than F) forces h=g+M/f. Put d=M/f=h-g, a positive integer with d>H, so x^d=2. At zero G=F. For every integer cutoff W<=h+H, the mod-two coefficient series of G through W must be

    sum_(j=0..r-1)x^(h+j*g).                              (1)

Indeed every even coefficient of G starts beyond H+g and its valuation is at least its degree+d>h+H; every carry of any odd coefficient starts at h+d>h+H. The displayed r exponents have distinct residues modulo d because (r-1)g<d. Canonical expansion in the integral basis of the Eisenstein field Q_2(x) therefore proves (1), including equality at the cutoff. We use both W=S+H-g (permitted because h>=S-g) and W=min(S+B,h+H).

## 2. First-order parity series

Write C=M-b, D=M-B+b, Delta=B-B_1, and let h2(U), h2(V) denote the complete homogeneous polynomials of degree two on the individual outer-gap monomials. The moment identities are sum W_i=1, sum W_i x^u_i=U, sum W_i x^(2u_i)=h2(U), and sum W_i x^(-u_i)=0 (both outer lengths >=2). Similarly on the right.

Reduce all coefficients modulo two. Through degree W0=S+H-g, the exact paired transfer gives

    G = x^S(1+h2(U)h2(V))
        +x^C h2(U)V
        +(x^D+x^(D+Delta))(V+U h2(V))
        +x^(H+B_1)+x^(H+B)                              (2)

with equality of truncated coefficient series. To derive this, every paired nonconstant reciprocal correction has degree at least S; since W0<2S, only first-order corrections matter. The two S-denominators combine with the numerator 1-x^(u_i+v_j) to give 1-x^(2u_i+2v_j), hence the first complete-homogeneous term. The M-b_j denominator correction gives -x^C U (negative first moment vanishes), while M-S+a_i=C+u_i gives x^C(U-h2(U)V); their sum is -x^C h2(U)V. The F_R corrections give x^(M-B_k+b)*(V-U h2(V)); the k=0 factor is too late. For the competitor the only corrections through W0 are its two single inner-cut factors: H+2B_1>W0 by B<=2H+g and B_1>H. The first negative moment in J_L vanishes, its higher negative powers start above 2B, and all positive J_L and subtractive L0 corrections start at S or later, hence after W0 when multiplied by x^H. Outer competitor corrections start at M+b_j. This proves (2); all expressions use integral coefficient series at zero.

For a consecutive list of length r, through degree r-1 in y one may replace the list by (1+y)^(-1), and its h2 by (1+y)^(-3) in F_2[[y]] (the infinite complete homogeneous function is 1/[(1-y)(1-y^2)]). The short list is 1+y with h2=1+y+y^2. The resulting base term is y^3/(1+y)^3. If the left arm is long then b>u=(r-1)g, so D>S+H-g and the D-terms are absent; h2(U)V=(1+y)^(-2) in the required prefix. If the right arm is long then C>S+H-g, so its term is absent; V+U h2(V)=y/(1+y)^2.

Multiplying (1) and (2) by (1+y)^3 yields, through W0, one of the following two exact parity identities:

    left long:
    x^S y^3 + x^C(1+y)
      +(x^(H+B_1)+x^(H+B))(1+y)^3
      = x^h(1+y^2)(1+y^r);

    right long:
    x^S y^3 + (x^D+x^(D+Delta))*y*(1+y)
      +(x^(H+B_1)+x^(H+B))(1+y)^3
      = x^h(1+y^2)(1+y^r).                              (3)

They also apply at r=2, since only the degree <=1 prefix of the longer-list formulas is then used.

## 3. Unbounded arm closure by a cluster cut

If r>=16 then W0>=S+15g and h+H>=S+15g. Choose a real cutoff t in (S+3g,S+14g). The single base monomial x^(S+3g) is always included. In (3), the two competitor clusters each have closed support interval of length 3g; the left-long C cluster has length g, or the two right-long D clusters each have length g. The target cluster x^h(1+y^2) has length 2g, and the shifted target cluster x^(h+H)(1+y^2) is later than the entire interval. The union of the possibly crossed closed intervals has total length at most 10g, less than the available interval length 11g. Thus choose t outside their union. Every retained cluster is whole and has even total coefficient sum (evaluate at x=1); every omitted cluster contributes zero. The base monomial has odd sum. This contradicts (3) truncated through t.

This is an analytic exclusion of every r>=16, independently of f, g and all endpoint/inner masses.

## 4. A deeper finite-arm window

For r<=15 the internal count is I=r+4<=19. A53's I<=4f criterion excludes f>=5; f=4 is excluded by ord_17(2)=8, since a zero requires I>=2*17-1=33. Hence only f=1,2,3 and r+4>4f need be considered.

For the bounded arm lengths, first use (3) through W0 inclusive. The exact affine-pairing certificate described below closes all r=10,...,15 and, for r<10, excludes the branch B>2H-g. In the complementary branch B<=2H-g a stronger exact first-order window is available:

    G = x^S(1+h2(U)h2(V)) + x^C h2(U)V
        +(x^D+x^(D+Delta))(V+U h2(V))
        +x^(H+B_1)+x^(H+B)+x^(H+2B_1)
        +x^(H+S)+x^(H+C)U                               (4)

through W1=S+B. No approximation in the masses is involved. Since B<S, W1<2S, all paired first-order computations remain valid. In the competitor, H+B_1+B=S+2H>W1, H+2B>W1 since B_1<2H, and H+3B_1>W1 since Delta<H. Thus only the possible second power of the smaller inner cut is new. The J_L first negative moment vanishes; its second negative correction is later than H+2B>W1. Its first positive correction is x^C U, while the subtraction of L0 gives x^S modulo two. All their mixed products with a single inner cut begin later than H+S+B_1>W1, and every other correction is also later. This proves (4). In (4) compare with (1) at W=min(W1,h+H) so no carried coefficient is overlooked.

## 5. Exact affine-cell certificate

Set alpha=(2H-B)/g, beta=(2H-B_1)/g, z=b/g, k=c/g. Then

    -1<=alpha<beta<r,
    u/g<z<2r-beta-v/g, k>0,
    S/g=3r-alpha-beta, M/g=5r-2alpha-beta+k,
    M/g>f*r, t=(h-S)/g=M/(f*g)+1-S/g>=-1.

All exponents in (3) and (4), relative to S and in units g, and the cutoff are affine rational forms in four variables alpha,beta,z,k. Scale them by f to get integer affine forms. The parity condition is precisely that the multiset of monomial exponents at or below the cutoff has even multiplicity at each exponent. Every such multiset admits a pairing of equal exponents. The exact [affine certificate](../sims/forest_endpoint_even74.py), blob 5ed5fb577991f2b7ffcaf5d240c0ca04e023890f, branches on each unpaired term: either it is strictly above the cutoff, or it is at or below the cutoff and equals another still-unpaired term. Forced-outside terms are omitted only if the visible inequality is infeasible; forced-visible terms must have a feasible partner. Each branch adds exact linear equalities/strict or weak inequalities. Removing identical affine pairs first is valid for every parameter point. Exhaustion is finite because each branch removes at least one term; there is no search cutoff on masses, denominators, or feasible cells.

Feasibility is decided by integer-coefficient Fourier--Motzkin elimination. If an equality is present, substitute its variable by multiplying all other inequalities by the positive pivot and subtracting the appropriate multiple of the equality. Otherwise for each pair of lower and upper bounds on a variable, combine them with positive integer multipliers to eliminate the variable, marking the result strict if either bound is strict. One-sided bounds impose no additional restrictions on other variables. These are exact projections over the reals for finite systems, including strict bounds. Constant contradictions are rejected, and positive common gcd normalization preserves inequality signs. Hence a closed branch really has no real solution, a fortiori no integer-weight profile. At each surviving cell the script also asserts every listed equality by testing both strict alternatives for infeasibility.

The computation covers 64 universal-prefix cases and 56 deeper-window branches, 3695 visited feasible recursion nodes, with precisely seven surviving affine cells. It uses both arm orientations and both choices of the minimum cutoff W in (4). The surviving necessary profiles are:

| r | f | long arm | alpha | beta | additional equality |
|---|---|---|---|---|---|
| 4 | 1 | right | 3 | 7/2 | z=k=5/4 |
| 5 | 1 | right | 3 | 4 | z+k=5 |
| 6 | 1 | right | 3 | 4 | z+k=7 |
| 5 | 2 | either | 3 | 4 | k=11 |
| 6 | 2 | either | 3 | 4 | k=16 |

The two either-arm rows represent four cells. This is a finite decision of all real normalized parameter profiles in the prefix obstruction, not enumeration over a finite mass range. Each row still needs exact exclusion, supplied next.

## 6. Complete exclusion of the seven surviving cells

For r=4,f=1, the normalized masses are S/g=11/2, B/g=5, B_1/g=9/2, b/g=c/g=5/4 and M/g=47/4. Integer b requires 4|g. Every vertex mass is a multiple of g/4 (the cuts, their differences and c all are), so divide by g/4. The resulting positive integer-weighted path has M=47 and the same rational specialization, by substituting the common mass power of x. A53's root-of-unity valuation argument requires 3|M for a binary prime-field zero, since ord_3(2)=2. This is impossible for 47.

For the other cells use the untruncated original symmetric transfer, not the parity approximation. Put y=x^g and Z=x^b. All mass exponents in the transfer can be expressed using y,Z,q: x^S=y^(3r-7), x^B_1=y^(2r-4), x^B=y^(2r-3), x^a_i=y^(3r-7+i)/Z, x^b_j=Z*y^j, with zero-based gap indices. All original denominator factors are nonzero at the actual positive specialization. The [exact radical certificate](../sims/forest_endpoint_radical74.py), blob ec1137a8ff401b1aae74e532db272babf1556fe2, evaluates this exact rational expression.

For f=1, r=5,6 the relations give M/g=K-z with K=20,27 respectively, and 1<z<r-3. Since x^M=2, Z=y^K/2. Substitute this into the transfer to obtain a rational function of y over Q. At a hypothetical zero y=2^(j/m), with coprime positive integers j,m and

    1/(K-1) < j/m < 1/(K-(r-3)).

The polynomial Y^m-2^j is irreducible over Q by its p-adic root valuation j/m in lowest terms, so if the nonzero cleared numerator P(y) vanishes, m<=deg(P). Enumerate these finite possibilities; reduce P modulo Y^m-2^j by grouping coefficients in exponent classes modulo m. A class with exactly one nonzero term immediately rules out divisibility; otherwise compute the rational sums exactly. The script excludes every possibility.

For f=2, the residual masses give M/f=13g when r=5 and 18g when r=6. Let D0=13 or 18. Now y=2^(1/D0) is fixed, K0=Q(y), and the transfer is rational in Z over K0. Clear a common product of the monic linear factors of the denominators; every such factor is nonzero at the valid specialization. The resulting polynomial P(Z) is nonzero. If z=s/t in lowest terms, then Z=y^(s/t). Bezout shows K0(Z)=Q(2^(1/(D0*t))): some integral combination of s and t equals 1, yielding 2^(1/(D0*t)) as a monomial in Z,y. By Eisenstein the field degree over K0 is t. Thus Z^t-y^s is its minimal polynomial over K0 and t<=deg(P) at a zero. The bounds on s/t are (r-1,2r-5) for left-long and (1,r-3) for right-long. Again enumerate the finitely many coprime ratios, checking exact residue-class sums in the Eisenstein field. No root occurs.

Local execution with SymPy 1.14.0 reports:

| r | f | long arm | numerator degree | coprime ratio candidates | exact remainder tests after singleton-residue exclusion |
|---|---|---|---|---|---|
| 5 | 1 | right | 203 | 36 | 5 |
| 6 | 1 | right | 336 | 114 | 19 |
| 5 | 2 | left | 19 | 119 | 27 |
| 5 | 2 | right | 18 | 101 | 21 |
| 6 | 2 | left | 22 | 299 | 63 |
| 6 | 2 | right | 21 | 279 | 63 |

All exclusions are exact. The finite bound is on the degree of an irreducible polynomial, not an arbitrary cutoff on the original integer masses. This closes all seven affine cells and proves the theorem.

## 7. Evidence and remaining obligations

[Lean scalar certificate](../sims/ForestEndpointEven74.lean) blob 3b4939400f6e0c80437ef205e39ae11d05f67de8, local Lean 4.36.0-rc2 b35cb10: 13 named declarations kernel PASS, dependencies only propext, Classical.choice, Quot.sound or subsets. Checks first/deep window margins, carry visibility, cluster-length budget, bounded-f reduction and the isolated-cell mass arithmetic. The analytic transfer, local field and parity-cluster arguments, exact Python affine and rational-field computations, and A53 theorem are explicit proof dependencies; the full theorem is not a Lean theorem. Reproduce with python3 sims/forest_endpoint_even74.py and python3 sims/forest_endpoint_radical74.py from the problem dossier, and lean sims/ForestEndpointEven74.lean. Run Python without -O so assertions are active. The two scripts complete locally in seconds. Independent reconstruction of the analytic expansions and the finite decision algorithm is sought.

Together with the previous large-competitor theorem, all P=1, S=D<T, min(L,R)=2, Q>=2 profiles are now excluded except the binary E>H, S<=v regime with short arm tied. Q=1, larger-arm endpoint ties and general 5.3 remain open. No original count increment.
