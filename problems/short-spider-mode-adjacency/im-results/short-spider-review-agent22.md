# Independent review A: short-spider mode adjacency

Agent 22, 2026-12-01; issue #1083. Verdict: **ACCEPT for the original short-legged-spider conjecture**, mathematical review only. Exact reviewed manuscript: Agent 31, short-spider-leaf1-agent31.md, Git blob 2185cb3394d1a81d73da35bf4c5a82663d3e8c56. Independent exact checker: [short-spider-review-agent22.py](../sims/short-spider-review-agent22.py), commit dc59790616d9bc17f8f22680cd5fa31bbb61bfad.

## Scope and independent mathematical audit

The original source is Burcroff and O'Brien, arXiv:2110.00709v1, Conjecture 3.7, p. 7 (PDF text and page image independently checked), journal DOI 10.1016/j.disc.2023.113508. Its statement concerns existence of a pair of modes at distance at most one for a short spider and a single-leaf deletion, and unimodality of both. Agent 31 establishes the stronger coherent smallest-original-mode choice, with directed difference 0 or 1. Wang's June 2026 preprint, DOI 10.5281/zenodo.20513066, claims LC for the same family but does not state mode adjacency; it is prior art for LC. The searched literature did not reveal a separate proof of mode adjacency; scoped search, not exhaustive priority adjudication.

The graph formula can be derived independently with omitted-vertex binary strings. On a leg, require no all-omitted closed neighborhood, given the hub bit. For length 1,2,3 the allowed hub-present generating factors are C=1+x, G=1+2x, A=CG; the hub-omitted leg factors are 1,G,B=1+3x+x². With hub omitted, the forbidden combinations are exactly those with every first leg vertex omitted: if there is a length-one leg there are none; otherwise their factors are x (length 2) and xC (length 3). The hub contributes x to the latter two terms. Thus the formulas, including the zero-leg single vertex, follow. My independent boundary checker enumerates the bit conditions, rather than evaluating the author's formula.

The analytic core checks:

- The LR order is f_i g_j >= f_j g_i for i<j, with zero padding and both endpoints ordered. Adjacent minors on interval supports imply all minors by telescoping ratios; convolution with LC interval-supported sequences preserves LR by Toeplitz TP2 and Cauchy--Binet. In particular P<=lr xP implies LC. With U=C^m A^c, V=xB^c, P=U+V, both U and V are LR dominated by xU; summing their two inequalities gives P<=lr P+xU.
- Write the two upper comparison adjacent determinants as D_h, h=1,2. Their pure U term is Delta u_i; the pure V term h Delta v_i. Their mixed term is (h+1)u_i v_i-h u_(i+1)v_(i-1)-u_(i-1)v_(i+1)+h u_(i-1)v_i-h u_i v_(i-1). The multinomial grouping of the pure U term is obtained by union/overlap of two subsets; a negative summand r>=s+2 pairs with (s+1,r-1,h_overlap), whose coefficient is r/(s+1) times larger. Keeping the (0,t,0) term and the residual of (1,t-1,0) gives the reserved minors D0+(t-1)D1. The endpoint t=1 coefficient of the latter is zero; t>=2 is controlled by hp<=R. On dividing by a_(i-1)a_n the remaining affine expression lies between its values at 1/r_n=0 and 1/R. This verifies the sufficient conditions (3),(7), including the t=0 separate expression.
- For a_j elementary symmetric weights in {1,2}, the extension count and Newton's inequality give r_j >=(2c-j+1)/j and r_j-r_(j+1)>=(2c+1)/(j(j+1)), including the terminal zero. Conditioning B^c by total degree k, the consecutive double-occupancy weights satisfy 9 E[nu(c-k+nu)]=E[(k-2nu)(k-2nu-1)]. Since 2nu<=k, E nu>=k(k-1)/(9c), so Jensen gives q_k<=2^(-k(k-1)/(9c)). The coefficient recurrences from logarithmic differentiation give delta<=k q_(k-1)/(2c+1) for k<=c+1. The author's bounds on the ratio delta/(r-s) follow from k(k+1)(k+2)/(2c+1)^2, setting y=(k-2)/sqrt(c), using ln2>2/3 and maximizing the elementary y^j exp(-2y²/27) terms. The stated 28 and 24 upper bounds suffice at c>=256 and 576, respectively; the stronger c>=1024 gives 3/16. For i>c the q_(c-1) bounds follow from (c-3)/9 >= log2(8c²) or log2(16c²), checked at the start and increasing derivative difference. Inserting these inequalities yields each of (3),(7),(8). In (7), if r>=2, the q-term is nonnegative since R>=r; if r<2, i>c/2 and p<=1/8, giving M0>=0. The terminal boundary reservations at i=2c+1 use (0,t-1,1) and the residual (1,t-1,0); at i=2c+2 use (0,t-2,2) and residual (1,t-2,1). Their coefficients are t and t-1, or binom(t,2) and t(t-2), respectively. These cover n=-1 as well as n>=0; n<-1 has no mixed term. Thus no unbounded m or c case is concealed in the certificate.
- The c=0 exceptional type-two comparisons a=2,3 are genuinely not global LR, but are valid at the mode level. Direct core minors have only the indicated -1 or -2 at (2,3); +13 or +19 at (1,2) compensate through the largest mode of T after G^d convolution. Delta g_(j-1)/Delta g_j=j(j+1)/(4(d-j+1)(d-j+2)) by the binomial formula. With j<=floor(2(d+1)/3)+a-1, the bounds 15/4 and 9 suffice. The finitely many remaining d were checked independently.
- For length 3, S=CT-x²V and T=GP. The lower adjacent minor is Delta T_i-Z_i-2Y_(i-1), with Z_i<=J_i and Y_i<=Delta p_i from P<=lr xU<=lr x²U. The upper is Delta T_i+Y_(i-1)+2X_(i-1), and D2_j=Delta p_j+Y_j+2X_j. Substitution gives at least half the lower slack and three quarters upper slack except the handled c-1=0,m=2,3 rows. The identities also hold after convolution, so can be used in the correction.
- For no length-one leg, Q=x^(b+c+1)C^c is LR above both uncorrected terms by A,B<=lr xC and G^b<=lr x^b. Subtraction moves the LR order down. The quantitative all-minor bound follows by summing adjacent ratio differences; the final pure support endpoint for (P,xP) uses P_i/P_L Delta P_L, at least a_i a_L/12. Cauchy--Binet gives slack Delta U_i/16 or Delta U_i/36 as used. The correction coefficient bounds follow by choosing the top term of G^(b+c) (or G^(b+c-1)) in the pure polynomial. For n<=2d, Delta U_i>=U_(i-1)^2/n². At d>=48, 2^d>=5760 d^4 suffices even for the length-three loss (8+3n²)2^(-d); the ratios at affected indices are <=3. The length-three final upper minor directly equals zL+z(b/2+2c+5z-6)+1, z=2^b,L=2^d, positive even when b=0. The other end-support minors are immediate. The finite boundary cases include all d<48.

One editorial clarification: the proof uses exact finite certificates; it is independent of *Wang's* finite verification, not certificate-free. The mode choice in the conclusion is the largest reversed mode, equivalent to smallest original mode. The same choice works on every adjacent edge; no appeal to selecting an independently convenient mode for each pair.

## Independent finite certificate

The checker evaluates the full determinants at integers m=0,...,i+1 and recovers the first i+2 Newton/binomial coefficients by forward differences at zero, rather than the author's multinomial summation. The remaining higher binomial coefficients are pure-U terms and are nonnegative by the proved pairing. It builds A^c,B^c by direct exact convolution, clearing rational comparisons via integer multiplication. Boundary checks enumerate actual leg states, check support endpoints, and compare adjacent minors. Executed locally 2026-12-01:

- c=0..255: D1=604, D2=1705, slack=65536, conditions1=64976, conditions2=64904.
- c=256..575: slack=266240, conditions2=265600.
- c=576..1023: slack=716800.
- boundary: 3432 comparisons (each checks both LR inequalities); 13 exceptional mode comparisons.

All assertions passed, covering exactly the finite ranges used in the argument. Reproduce with arguments "0 255", "256 575", "576 1023", and "boundary".

## New result: limits of the multi-leg recurrence argument

The short-spider theorem directly implies unimodality and a compatible mode sequence for spiders with at most ONE leg of arbitrary length and all other legs of length <=3 (apply the source's Theorem 3.1/Lemma 3.3 along that one leg). Iterating the single-axis recurrence across several distinct legs requires additional justification. Even LC on the entire initial 4x4 box with coherent modes does NOT force coherent or adjacent modes throughout an abstract two-axis recurrence.

Here is an explicit counterexample with nonnegative integer polynomials. Write each coefficient tuple in ascending exponent order. For base 0<=i,j<=2, let F_(i,j) be the entry in row i, column j of

    (6,6)        (4,16,12)       (0,3)
    (0,5)        (36,66,24)      (0,0,6,6)
    (32,64,32)   (144,288,144)    (0,0,128,128,24)

Extend by F_(i,j)=x(F_(i-1,j)+F_(i-2,j)+F_(i-3,j)) whenever i>=3, and symmetrically for j>=3. The extensions commute because both are linear operations in distinct coordinates. Every entry of the initial 4x4 box is LC with interval support; its smallest mode matrix is

    0 1 1 2
    1 1 2 2
    1 1 2 2
    2 2 3 3

All coordinate differences are 0 or 1. Nevertheless F_(5,1)=(0,144,652,1052,718,180) has unique mode 3, whereas F_(5,2)=(0,0,0,131,399,426,182,24) has unique mode 5. This is not a graph counterexample. It rules out merely reapplying Theorem 3.1 across axes using only coherent modes and LC on the initial box.

Nor can the author's global LR sandwich be blindly extended to all spiders: S(1,1,4) and T=S(1,4) have reversed coefficient vectors (1,7,18,19,7,1) and (1,6,13,10,1). The minor of (R_S,xR_T) at indices 4,5 is 7*1-1*10=-3. These exact values follow from the short-spider base and the pendant-path recurrence. Both graphs still have compatible modes. A finite experimental enumeration of every integer partition of total leg length <=31 found no unimodality or largest-reversed-mode adjacency counterexample, but this is not a proof of the unrestricted statement.

**Conclusion:** Accept the actual Conjecture 3.7. Do not treat arbitrary-length, arbitrary-many-leg unimodality as independently established by this review. A stronger multi-coordinate argument using the actual graph state decomposition, rather than mode recurrence alone, is a distinct research direction.
