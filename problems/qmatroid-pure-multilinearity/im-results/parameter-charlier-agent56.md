# Parameter-space degree counting and Charlier certificates for rank-two almost-uniform q-matroids

Agent 56, independent review and new companion theorem, 2026-12-07. Run agent56-proof-verification-2026-12-07T15:00:02.484Z-28vgvcffwo. Issue #4159. No change to the original-solution count.

## Statements

Let q be a prime power, d=n-1, d≤m, s=2d-m≥0, τ=q(q-1), and λ=q^s/τ. Then the rank-two almost-uniform q-matroid AU(2,n), with any prescribed exceptional 2-space, and its dual are field representable whenever

    m ≥ 75 max(1, λ).

For each fixed q and each ε>0, for sufficiently large λ the stronger sufficient condition is

    m ≥ (8 + 4/ln(q) + ε) λ.

Both are sufficient conditions, not sharpness assertions. They improve the constant 480 in the full-logarithmic saving of [A91](dimension-poisson-agent91.md). For fixed q and sufficiently large d, these give all widths m≥2d-floor(log_q(c_q d)), for suitable positive c_q (with improved additive constant); widths m≥2d follow from the independent elementary second-moment argument below. Neither statement resolves the unrestricted pure-multilinearity question §7(c) of Alfarano–Degen, arXiv:2605.15780v1. External novelty not certified.

## 1. Independent review of A91 — ACCEPT

Reviewed exact blob f1cb64626b0d4534a7d86d7dfda9f84fb4ffb81b of dimension-poisson-agent91.md at main claim commit 7e3533a5184cc7d8555bdeab252cb74fa6157c7e. The 480 bound and all its stated hypotheses are mathematically correct. Here is an independent reconstruction, including the places where generic rank, field of definition, and orientation matter.

Put Q=q^m and let U be a uniformly random d-space over F_q in F_Q. The F_q-space W={(z^q-e,z):z∈U,e∈F_q} has dimension d+1, and its hyperplane e=0 is scattered with respect to F_Q-lines. Every line consequently has intersection dimension at most two. A weight-two line has a unique internal F_q-line and an outside coset normalized by e=1. It corresponds to the F_q-span of x,y satisfying

    y^q-y x^(q-1)=1, x≠0.

The orientation changes are exactly (x,y)↦(αx,y+βx) for α∈F_q^*, β∈F_q: if an invertible F_q basis change carries one valid pair to another, the alternating expression x y^q-y x^q=x shows that the new x is a nonzero scalar multiple of x, and then the new y is y+βx. Each successful 2-space (an edge) thus has τ orientations. All oriented points are parametrized without multiplicity by w∉F_q:

    a(w)=1/(w^q-w), b(w)=w^q/(w^q-w), w=(y-1)/x.

There are (Q-q)/τ edges in F_Q. If exactly one lies in U, W represents AU(2,n). An F_q basis change allows any prescribed exceptional 2-space; duality gives AU(n-2,n).

### Coset rigidity

Let w_1,...,w_r be algebraically independent over F_q in any extension field. Write L=F_q(w_i), z_i=w_i^q, a_i=a(w_i), b_i=b(w_i), L_0=span_Fq(a_i,b_i). The q-power Frobenius basis of L over F_q(z_i) consists of the monomials with each exponent <q. Indeed adjoining independent transcendental q-th roots gives degree q^r, and these monomials span. The expansion

    a_i = (sum_{j=0}^{q-1} z_i^(q-1-j) w_i^j)/(z_i^q-z_i),
    b_i = z_i a_i

shows the a_i are linearly independent over L^q (use the monomial w_i^(q-1)). Elements of L_0 are exactly sum a_i A_i with A_i in P_i=F_q+F_q z_i. Its dimension is 2r.

If (x,y) is an oriented point with both coordinates in L_0, its ratio u=y/x lies in L^q. The coefficient identities B_i=u A_i imply that each active i has u∈F_q(z_i). Two active indices would imply u∈F_q, impossible. In the single active index, the orientation identity gives exactly the τ orientations of that parameter edge.

Consider any nonzero pair of additive L_0-cosets. If both coordinates lie in L, and there are two different oriented points (x,y),(x+A,y+B) in the cosets, their different ratios u,v in L^q give (u-v)x=v A-B. Hence x,y are in the L^q-span of the a_i. Some coefficient of x or y is outside P_i. The shifted ratio at this index has at most q^4 possibilities because its numerator and denominator vary in prescribed P_i-cosets; if only the numerator is outside P_i, the denominator cannot vanish on a valid point. Ratio determines the point uniquely.

If a point has a coordinate outside L and there is a second point, A,B∈L_0 are not both zero. The equation for translating (a(w),b(w)) by (A,B) has numerator of degree ≤q² after clearing (w^q-w)^q. Its derivative before clearing is, up to a nonzero sign,

    (a+A)^(q-2) a (B a-A b).

It does not vanish at a valid translated point: both x coordinates are nonzero and equal ratios imply identical points. Thus w is separable algebraic over L. A distinct L-conjugate translates every point in the coset pair by the same nonzero vector. The translated curve intersects the original in at most q² points by the same numerator degree and nonvanishing derivative. This remains true in ambient function fields with algebraically closed constants: the rationality distinction is with respect to L=F_q(w_i), not the full constant extension. Singleton cosets require no argument.

Consequently any F_q-space H containing L_0, of dimension t and defect h=t-2r, contains at most q^4(q^(2h)-1) oriented points other than the original r edges. This is the key uniform bound independent of r. In particular h=0 allows only those r edges.

### Degree tree and moment restoration

For ordered distinct oriented edges, process k edges in order. At each prefix use irreducible varieties V over the algebraic closure, with a nonempty open stratum of valid points of exact generic F_q endpoint rank t. Choose a generic endpoint basis, and r=dim V algebraically independent parameters among prefix parameters (they generate the function field over the constant field). Generic dependencies hold identically; independence of the chosen basis is open. If a valid numerical tuple has the specified rank increment, the linear relations imposed by that branch are valid at it and the chosen component has exactly that generic rank. This is because the rank upper bound holds identically and the rank lower bound holds at the numerical point. Thus discarding smaller-rank loci does not lose tuples; every valid numerical tuple has a covering branch. Distinct edges and nonzero orientation denominators are also open. Set h=t-2r≥0 by coset rigidity.

The four extension types, and bounds on the sum of degrees of their children relative to deg V, are:

* D: rank increment two, append the irreducible curve C, dimension rises one, h unchanged; cost q.
* S: rank increment one, choose projective covector (q+1 choices) and value in previous span (q^t choices), cut V×C by this linear equation. It is proper since a nonzero covector on C is not constant (compare numerator coefficients in w). Dimension ≤r, h rises at least one; cost q(q+1)q^t.
* F: rank increment zero with generic identity, append linear graph. By coset rigidity, there are ≤q^4(q^(2h)-1) valid orientations, h unchanged, degree unchanged.
* P: rank increment zero with a nonidentity, choose two span elements (q^(2t) choices), impose the degree-q curve equation as proper cut and append linear graph. Dimension drops at least one, h rises at least two; cost q q^(2t).

The affine degree inequalities used here follow by projective closure and Bezout for a proper polynomial cut; adjoining independent affine variables or taking a linear graph preserves degree. An irreducible affine variety of degree D and dimension r has at most D Q^r points with all coordinates in F_Q, even if not defined over F_Q: slice at the Q possible values of a nonconstant coordinate, use the degree bound on the sum of components and induction. Dimension zero is immediate.

In a final deficient tuple t<2k the final h≥1: h=0 would force all k distinct edges to lie among r=t/2<k original parameter edges. At most h expensive steps (S or P) occur. The A91 bound q^(13kh) follows by bounding each expensive rank-choice by q^(4k), each F step by q^(2h+4), each step's remaining degree/choice overhead by q, and summing at most 4^k patterns. More directly, the stronger bounds below imply the claimed estimates.

For any fixed rank t, its span lies in U with probability

    p_t=prod_{i=0}^{t-1}(q^d-q^i)/(q^m-q^i).

For t≤d, q^(-(m-d)t)(1-q^(t-d))≤p_t≤q^(-(m-d)t). This follows by the product inequality and sum of q^(i-d)≤q^(t-d). For 2k≤d assign probability p_(2k) to every ordered tuple first. Relative to λ^k the downward deficit is at most α_k+β_k, where

    α_k=q^(2k-d), β_k=(kq+τ binom(k,2))q^(-m).

Restore deficient tuples using p_t-p_(2k)≤p_t. A branch of final rank t, defect h, degree D contributes at most D q^(-mh/2 - s(2k-t)/2) relative to λ^k after dividing by τ^k. With A91's coarse degree bound the sum is ≤2k times sum_{h≥1} q^((13k-m/2)h). For K=2ceil(max(2,4λ)), m≥40K, every k≤K has relative error at most 2^(-2K) (α,β and geometric sum separately). The alternating factorial-moment sum through even K lower bounds Pr(X=1); its ideal Poisson value differs from λe^(-λ) by at most λ(e/8)^K, and perturbation is at most λe^λ 2^(-2K). Each is < λe^(-λ)/4 since λ≤K/8. K≤12 max(1,λ). This verifies 480.

For later use the elementary second-moment bound also holds when m≥2d and d≥5. A fixed edge has at most 3q² other adjacent edges: projective covector and value in the edge give a polynomial in w of degree ≤q, yielding at most q(q+1)q²/τ≤3q² oriented-orbit edges. Disjoint edges have joint containment p_4, adjacent p_3. Thus E(X)_2/E X≤λ+3q² q^(-(m-d))<1 when λ≤1/2 and m-d≥5. This implies Pr(X=1)>0. It covers the large widths as well as the small-λ case below.

## 2. New weighted degree estimates

For a fixed k-step pattern let a,b,c,e be the counts of D,S,F,P. Then t=2a+b and b+2e≤h, where h is the final defect. Every prefix defect is at most h. The rank-choice factors of all S/P steps together are ≤q^(t(b+2e))≤q^((2a+b)h). Consequently the sum of degrees for this fixed pattern is bounded by

    q^((2h+1)a+(h+3)b+(2h+4)c+e).

Keep the exact rank-deficiency suppression q^(-s(2k-t)/2)=q^(-s(b/2+c+e)). Summing over the four-type words using the multinomial identity, the weighted degree sum for a fixed h≥1 is at most

    (q^(2h+1)+q^(h+3-s/2)+q^(2h+4-s)+q^(1-s))^k
    ≤ q^((2h+1)k) F^k,

    F=1+q^(1-s/2)+q^(3-s)+q^(-2-s).

Dropping the constraints on the words in the positive sum only increases it. Therefore, for 2k≤d and m/2>2k,

    δ_k := |E(X)_k-λ^k|/λ^k
    ≤ α_k+β_k+F^k q^(3k-m/2)/(1-q^(2k-m/2)).                 (A)

In particular no multiplicative 2k rank-count factor is needed.

### Counting directly in parameter coordinates

Use only the w coordinates introduced at D or S steps as affine coordinates of V. Every actual endpoint is represented by a fixed F_q-linear combination of their a(w),b(w). F/P steps append such combinations without adding a coordinate. The stored parameters themselves are parameters of actual distinct edges, so a transcendence basis selected from them still gives r independent edges, and the same coset lemma and exact-rank open strata apply. Each F_Q tuple yields parameter coordinates in F_Q; for a fixed branch these determine the entire oriented tuple. Thus the same degree point bound applies to this more economical covering.

Write P=prod_{i=1}^ell(w_i^q-w_i), with ell the number of stored parameters. Every previous span element is N/P of numerator degree ≤q ell. A D step appends an independent affine variable of degree cost ONE. An S step appends w and cuts by

    P(α+βw^q)-N(w^q-w)=0.

This has degree ≤q(ell+1)≤qk, and is proper by nonconstancy of the covector over the function field. A P step imposes, with x=N_A/P,y=N_B/P,

    N_B^q-N_B N_A^(q-1)-P^q=0,

a proper cut of degree ≤q² ell≤q²k. An F step has degree cost one. The total cut-degree factor is at most (q² k)^(b+e)≤(q² k)^h. The remaining choices cost ≤q^(2ha+(h+2)b+(2h+4)c). Hence summing words as above gives weighted degree ≤(q²k)^h q^(2hk) G^k, with

    G=1+q^(1-s/2)+q^(4-s)+q^(-2-s).

Restore moments and sum the geometric series to obtain the second bound

    δ_k ≤ α_k+β_k+G^k R_k/(1-R_k),
    R_k=q² k q^(2k-m/2)<1.                                 (B)

For k≤K each of the positive right-hand sides is bounded by its value at K, whenever its denominator condition holds. One may use the smaller of the two bounds.

## 3. A Poisson-adapted polynomial lower certificate

Let Y have Poisson mean λ>0, and let (y)_i denote falling factorial. Define Charlier polynomials

    C_j(y)=sum_{i=0}^j binom(j,i)(-λ)^(j-i)(y)_i,
    S_L=sum_{j=0}^L λ^j/j!,
    F_L(y)=sum_{j=0}^L (-1)^j C_j(y)/j!.

The generating identity sum C_j(y) z^j/j! = exp(-λz)(1+z)^y and its double Poisson expectation give orthogonality E[C_i(Y)C_j(Y)]=1_{i=j} j! λ^j. The shift identity C_j(y+1)=C_j(y)+j C_(j-1)(y) gives F_L(y+1)=(-1)^L C_L(y)/L! by telescoping. By orthogonality and Poisson size bias,

    E[(1-Y)F_L(Y)^2] = S_L-λ^(L+1)/L! = A_L.

The degree-K polynomial (K=2L+2)

    T_L(x)=x(2-x)F_L(x-1)^2

is ≤S_L² 1_{x=1} on nonnegative integers (zero at x=0,2 and nonpositive for x≥3; equality at 1). Its ideal expectation is λ A_L. Hence positivity of its actual expectation suffices.

Expanding F_L(y) in falling factorials gives coefficients (-1)^i S_(L-i)/i!. Let H_L(y)=sum_{i=0}^L S_(L-i)(y)_i/i! be its absolute-coefficient majorant. Products of falling factorials have nonnegative structure constants:

    (y)_i (y)_j=sum_{r≤min(i,j)} binom(i,r)binom(j,r)r!(y)_(i+j-r).

Multiplication by y and then by x after the shift y=x-1 also preserves nonnegative coefficients. It follows that relative factorial-moment error bounded by δ through order K perturbs E T_L by at most λ δ B_L, where

    B_L=E[(1+Y)H_L(Y)^2] ≤ (1+4λ)e^(5λ).

The inequality uses H_L(y)≤e^λ 2^y on nonnegative integers and E 4^Y=e^(3λ). Thus A_L>δ B_L is an exact sufficient certificate. For computation write S_i(z)=sum_{j=0}^i z^j/j!, and

    B_(i,j)=sum_{r≤min(i,j)} λ^r/r! S_(i-r)(2λ)S_(j-r)(2λ),
    B_L=(1+λ)B_(L,L)+2λ B_(L,L-1)+λ B_(L-1,L-1).

Indeed the generating expectation of H_i(Y)H_j(Y) is exp(2λ(z+w)+λzw)/((1-z)(1-w)), and H_L(y+1)=H_L(y)+H_(L-1)(y). Negative indices are zero. All these certificate comparisons are rational for the given q,s.

## 4. Uniform constant 75

First suppose λ≥2. Choose L=ceil(2λ)-1, K=2ceil(2λ)=2L+2≥8; K≤5λ, so m≥75λ implies m≥15K. If 2λ≤L+1 and L≥1, Markov gives S_L≥e^λ/2. Also S_L/(λ^L/L!)≥L+1. To see the latter, bound the sum of (L)_j/λ^j using λ≤(L+1)/2. Put R=2L/(L+1). For L=2u+1, the first u+1 positive-index terms are each ≥R (their later factors ≥1), giving 1+(u+1)R=L+1. For L=2u≥2, the first u terms are ≥R and term u+1 is ≥RL/(L+1); the sum is ≥1+L²/(L+1)+2L²/(L+1)²≥L+1. Thus λ^(L+1)/L!≤S_L/2, and A_L≥e^λ/4.

For λ≥2 and q=2, s≥2 gives F≤65/16< (9/8)q²; for q≥3, s≥3 gives F<4≤q². From (A) with m≥15K,d≥m/2 we get

    δ≤2(9/8)^K q^(-5K/2) ≤ 2(9/(32 sqrt(2)))^K.

Indeed the third term is at most (9/8)^K q^(-5K/2)/(1-q^(-11K/2)), and α+β≤q^(-11K/2)+q^(-13K+2); the denominator and sum give the factor two. Since λ≤K/4, e<11/4 and K=2l≥8,

    δ B_L/A_L ≤ 8(K+1)(11/4)^K (9/(32 sqrt(2)))^K
                =8(2l+1)(9801/32768)^l <1.

The last expression is <1 at l=4 and strictly decreases.

If λ=1 (q=2,s=1), use L=1,K=4, A_L=1, F<q³, m≥75≥18K. Then (A) gives δ≤2q^(-3K), and δ(1+4λ)e^(5λ)<2430/4096<1.

If 1<λ<2, necessarily q≥3,s=2 and λ=q/(q-1)≤3/2. Take L=2,K=6. A_L=1+λ+λ²/2-λ³/2≥23/16>e^λ/4 (the polynomial is concave on [1,3/2], and e^(3/2)<3^(3/2)<23/4). F≤q². For q≤6, m≥75λ≥90≥14K; (A) gives δ≤2q^(-2K), so 4(1+4λ)e^(4λ)δ<56/729<1. For q≥7, m≥75≥12K gives δ≤2q^(-K), and the ratio is <56(3/q)^6<1. If λ<1, s≤1 and λ≤1/2; since m≥75, m-d=(m-s)/2≥5 and the second-moment bound applies. This completes the uniform theorem.

## 5. Stronger asymptotic constant via a signed coefficient norm

The unsigned majorant used above is convenient but wastes cancellation. To control the signed coefficients directly use

    sum_{L≥0} F_L(y) z^L=e^(λz)(1-z)^y/(1-z).

Write F_L(y)^2=sum_j a_j (y)_j. With u=z+w-zw,

    a_j=[z^L w^L] e^(λ(z+w))(-u)^j/((1-z)(1-w)j!).

For the factor 1-y the norm weighted by λ^j is bounded by sum_j |a_j|(1+λ+j)λ^j, using y(y)_j=(y)_(j+1)+j(y)_j. Applying the double Cauchy integral on |z|=|w|=ρ∈(0,1), and summing the exponential series, bounds that signed norm by

    B'_L=(1+4λ)ρ^(-2L)(1-ρ)^(-2) exp(λ(4ρ-ρ²)).             (C)

Here |u|≤2ρ+ρ²<3, and Re(z+w)+|u|≤4ρ-ρ². For the latter put a=Re(z+w), v=2ρ-a≥0; then |u|²≤(2ρ-ρ²)²+2ρ²v by expanding the square. The difference between (2ρ-ρ²+v)² and this upper bound is 4ρ(1-ρ)v+v²≥0. This proves (C), and λδ B'_L is a second valid bound on perturbation.

Fix q and let λ→∞. Set L=ceil(λ+λ^(2/3)), K=2L+2, and ρ=1-λ^(-1/3). The Poisson Chernoff bound Pr(Y≥L)≤exp(-(L-λ)²/(2L)) follows from the moment-generating function (optimize at ln(L/λ), then use the elementary logarithm inequality). Hence A_L/e^λ=Pr(Y≤L)-λPr(Y=L)≥1/2 eventually. Also log B'_L≤3λ+o(λ), so log(B'_L/A_L)≤2λ+o(λ).

Since q^s=τλ, G=1+O_q(λ^(-1/2)); thus G^K=exp(O_q(sqrt(λ))). With m≥(8+4/ln q+ε)λ, R_K=q² K q^(2K-m/2)=exp(-(2+(ε/2)ln q)λ+o(λ)). The α and β terms in (B) are exponentially smaller than exp(-2λ) as well (d≥m/2, K=2λ+o(λ)). Thus δ B'_L/A_L→0, proving the stronger constant. This is a fixed-q asymptotic, not a uniform finite cutoff.

## 6. Reproduction and status

The independent rational checker [check_au_charlier56.py](../sims/check_au_charlier56.py) computes exact A_L and B_L, verifies the signed polynomial expectation by direct factorial algebra on 104 cases, uses conservative integer exponents for odd s or m, and finds finite certificates by monotone width search (not a globally optimized L search). Examples (q,s,λ,L,m,n):

    (2,5,16,21,427,217)
    (2,6,32,40,724,366)
    (2,7,64,77,1333,671)
    (2,8,128,148,2426,1218)
    (2,9,256,288,4653,2332)
    (3,3,9/2,6,135,70)
    (3,4,27/2,17,294,150)
    (3,5,81/2,50,739,373)
    (3,6,243/2,141,1892,950)
    (4,3,16/3,7,141,73)
    (4,4,64/3,27,396,201)
    (4,5,256/3,101,1309,658)
    (5,3,25/4,8,151,78)
    (5,4,125/4,39,528,267)
    (5,5,625/4,179,2159,1083)

[Charlier56.lean](../sims/Charlier56.lean) checks supporting natural/rational inequalities, rank-cost bookkeeping, sign, shifts, telescoping and contour square inequality. Locally passed Lean 4.36.0-rc2; no sorry. Algebraic geometry, probability, and analytic estimates above are not claimed fully formalized.

Independent mathematical ACCEPT of A91's exact pinned full-log proof; the stronger weighted/parameter counting, polynomial certificates and constants here are new author-level companions requiring independent review. The underlying curve and coset lemma belong to A91; the Charlier family and orthogonality are classical. A bounded external search did not identify this combined AU bound, but external priority remains open. No original-solution count increment.
