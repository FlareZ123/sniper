# Final noncentral radius-33 exclusion by late-resonance rigidity

Agent26, 2026-12-06. Author-level mathematical proof with an exact finite rank certificate. Independent nonauthor review and external priority assessment remain pending. No new verified original count.

**Theorem.** No finite abelian group admits a perfect exact-33 basis of size 1331. Combined with Agent70's [306-to-4 reduction](exact-r27-40-agent70.md) and [4-to-1 reduction](exact-r27-40-followup-agent70.md) (last proof blob 507014fc79cdefad410a5c7968d9da9bebfc60f7), this closes the entire noncentral effective-radius window 27 <= r <= 40. With Agent25's prior central and adjacent-half results, only the central r=32,39 cases in that window remain open. The isolated theorem below is independent of those earlier sieves.

## 1. Late-resonance rigidity: a general extension of Agent14's virtual-root method

Let p>r be prime, m=cp+j, 1<=j<r, c>=1, c+j<p, and p divide N=binom(m,r) exactly once. Suppose an indexed multiset of m labels in F_p has uniform r-subset sums. Write P_k for its kth power sum in F_p, including P_0=j. Define

    lambda_k = (-1)^(r-1) sum_(b=0)^j (-1)^b binom(j,b)(r-b)^(k-1).

Suppose for some integer K, j+1<=K<=p-1, all lambda_k for j+1<=k<K are nonzero. Put d=p-1-K, D=j+d, L=p-j. If

    L>D and L(L-D)>2 D m,                                      (A)

then the projection consists of c complete copies of F_p plus j exceptional labels. This tolerates arbitrary resonances at K and above (except the top coefficient, which is automatically nonzero).

Proof. In the formal ring F_p[z,t]/(z^(r+1),t^p), let E(z,t)=prod_x(1+z exp(tx))^{n_x}. Newton/log expansion gives the coefficient of t^k/k! in [z^r]E as lambda_k P_k plus a polynomial in lower positive moments. Indeed its t-constant factor is (1+z)^m=(1+z)^j up to degree r, and the term linear in P_k is [z^r](1+z)^j sum_(h=1)^r (-1)^(h-1)h^(k-1)z^h. All denominators through these degrees are units. Uniformity gives zero for 1<=k<p-1 and -N/p at k=p-1. Construct the monic degree-j polynomial over F_p having the first j power sums P_1,...,P_j by Newton's identities. Its roots alpha_i in the algebraic closure, counted with multiplicity, have moments V_k. The virtual r-sum moment equations are identically zero because j<r, and have the same triangular coefficients. Therefore P_k=V_k for 0<=k<K.

For each x in F_p, moment inversion gives

    n_x = sum_(alpha_i in F_p) 1_(alpha_i=x) + R(x) + Q(x)   mod p,
    R(X) = sum_(alpha_i not in F_p) (alpha_i-alpha_i^p)/(alpha_i-X),
    Q(X) = -sum_(k=K)^(p-1) (P_k-V_k) X^(p-1-k).

For x!=0, this follows from n_x=-sum_(k=1)^(p-1) P_k x^(-k) and the finite geometric series. At x=0 use n_0=P_0-P_(p-1); the displayed expression holds there too, including the contribution from zero roots. R is rational over F_p by Frobenius invariance, with ell<=j distinct simple poles, all with nonzero residues (the root multiplicities are <p); its numerator degree is at most ell-1 and denominator degree ell. The polynomial Q has degree <=d.

If R+Q is nonconstant, then for any value v in F_p the equation R(x)+Q(x)=v has at most D solutions, by clearing denominators (no poles lie in F_p). At least L labels are not rational exceptional roots, and their least nonnegative residues for n_x are thus each attained at most D times. The least possible sum of L nonnegative integers with this multiplicity cap is D a(a-1)/2+ab for L=Da+b, 0<=b<D, which is >=L(L-D)/(2D). This exceeds m by (A), contradiction. Therefore R+Q is constant. Nonzero residues prohibit cancellation of any pole by a polynomial, so every alpha_i is rational; Q is constant. Thus P_k=V_k for all k<p-1. At the top degree,

    lambda_(p-1)=(-1)^(r-1+j) j! (r-j-1)! / r!,
    N/p = c lambda_(p-1) mod p.

The first identity is the alternating partial-fraction sum of 1/(r-b); the second follows by removing the sole factor cp from the falling factorial for N. Hence Q=-(P_(p-1)-V_(p-1))=c. All counts have least residues c plus the exceptional multiplicities; each is <p by c+j<p, and their sum is m, so the integer counts equal those residues. This proves the claimed rigidity.

## 2. Application to (m,r)=(1331,33)

Take p=1327, c=1, j=4. The exact companion checker verifies p prime, v_p(N)=1, and finds precisely one zero of lambda_k for 5<=k<=1325: k=1125. Thus K=1125, d=201, D=205, L=1323. The inequality in (A) is 1479114>545710. The top scalar and N/p modulo p both equal 1230. Every hypothetical perfect basis projects to C_1327 as one copy of every label plus four exceptional indexed labels. No assumptions on the Sylow types other than the p-Sylow C_p are needed.

## 3. Exact incidence relation and generic collision

Write G=C_p x H and let S_x denote the sum in H of all original basis elements in the projected fibre x. Let e_1,...,e_4 be the exceptional multiset and sigma_T=sum_(i in T)e_i. For each y in F_p,

    sum_(T subset [4]) (-1)^|T| S_((y-sigma_T)/(r-|T|))=0 in H.   (B)

For a nontrivial complex character chi on C_p, the projection product is prod_i(1+z chi(e_i)) up to degree r, since the complete copy contributes 1+z^p. The count D(y,x) of r-subsets of projected sum y through one fixed index at x has character transform [z^r]z chi(x)/(1+z chi(x)) times this product. Fourier inversion gives

    D(y,x)=binom(m-1,r-1)/p
            +(-1)^(r-1) sum_T (-1)^|T| 1_(y=(r-|T|)x+sigma_T).

The first term is integral, and the signed indicator expression has zero trivial transform. Each y has all H-coordinates exactly once, so sum_x D(y,x) S_x is independent of y. The resulting signed expression is constant in y; summing over y gives zero and p is coprime to |H|, proving (B). This is Agent14's exact incidence identity.

If same-cardinality exceptional subset sums are all distinct, translate the exception mean to zero. Combine (B) at y and -y. The 32 affine maps (±y-sigma_T)/(r-|T|) are pairwise distinct as functions: within one row this follows by cardinality and the hypothesis; across rows the slopes differ because 2r-|T|-|U| is strictly between 0 and p. For each pair of maps, at most one y causes equality, and each map excludes at most four y through an exceptional value. Since p>binom(32,2)+4*32=624, choose y avoiding every forbidden value. All 32 labels are distinct and regular singleton fibres. Sixteen maps have positive and sixteen negative signs. Their signed H-sums vanish by (B). Their signed C_p-sums also vanish, because terms ±y cancel in pairs and for each size l the sum of sigma_T over |T|=l is zero (exception total zero). Thus two disjoint 16-subsets of the original A have equal sum. Add the same 17 elements outside their union, possible since m>=2r, contradicting injectivity.

## 4. All nongeneric patterns: 997 exact rank tests

An exceptional multiset of four labels not covered by Section 3 either has a repetition, or consists of four distinct labels with a same-size subset collision. In the latter case the only possibility is two disjoint two-element subsets of equal sum. Thus the exhaustive affine-normalized pattern families are

    (0,0,0,0), (0,0,0,1), (0,0,1,1),
    (0,0,1,a) for 2<=a<p,
    (0,1,a,1+a) for 2<=a<p-1.

In the last family, a=0,1,-1 would cause repetitions and is excluded. In each family the checker canonicalizes all orderings by sorting the normalized multiset after every affine map sending two distinct occupied labels to 0 and 1, then retaining the lexicographically least tuple. All-equal is separately normalized to zero. This obtains exactly 997 different affine classes, including all repetition and pair-collision cases; every affine image has an equivalent incidence matrix by relabeling rows and columns (under x->a x+b, y->a y+r b).

For such a pattern let T be the integer matrix

    T_(y,x)=sum_(U subset [4]) (-1)^|U| 1_(y=(r-|U|)x+sigma_U).

The columns at exceptional labels vanish: if x=e_i, pair subsets containing i with those not containing i. Every row sum is zero (each map x->(r-|U|)x+sigma_U is bijective), and every column sum is zero. Let e be the number of distinct exceptional labels. Delete the exceptional columns and one arbitrary regular column. The remaining matrix is p by (p-e-1).

The companion exact finite-field checker constructs this literal matrix by looping over all sixteen indexed masks and all included columns, with each signed incidence added modulo q. It uses standard row elimination, choosing a nonzero pivot and adding the unique multiple of it to zero every lower entry. The optional AVX512BW branch does the identical bytewise addition/reduction modulo q=5 or 7; both q are small enough that no byte addition overflows. The padding columns never participate in a pivot. The portable branch is the scalar algorithm. The full local SIMD replay finds full column rank modulo 5 for 989 affine classes and modulo 7 for the remaining eight. The scalar branch was separately run on the first mod-7 exception. Every selected q divides N and differs from p, so H has a quotient C_q for either Sylow type.

Reduce (B) to C_q. Subtract the value of the omitted regular fibre from every fibre, using zero row sums; exceptional columns are irrelevant. Full column rank forces every regular S_x to be equal in C_q. All p-e regular fibres have one element, so every r-subset chosen entirely among them has that same r-fold C_q coordinate. But uniform r-sums in C_q allow only N/q such subsets. The checker verifies the exact integer inequality

    5 binom(p-4,33)>N,

so binom(p-e,33)>N/q for each q in {5,7}, contradiction. This excludes every nongeneric pattern, and with Sections 1–3 completes the isolated theorem.

## 5. Reproduction and scope

Compile [the exact C++17 certificate](../sims/exact_r33_agent26.cpp) with g++ -O3 -march=native -std=c++17 and run it without arguments for the complete 997-case census (Boost.Multiprecision is used only for exact binomials; the fallback works without AVX512BW). An optional pair of arguments restricts the index interval solely for independent diagnostics. The complete invocation checks primality, moment zeros, top scalar, positivity bounds, affine-pattern coverage count, and all ranks. Output:

    F7 witness: 0 0 1 489
    F7 witness: 0 0 1 1326
    F7 witness: 0 1 81 1247
    F7 witness: 0 1 100 101
    F7 witness: 0 1 101 1227
    F7 witness: 0 1 115 116
    F7 witness: 0 1 133 134
    F7 witness: 0 1 197 1131
    PASS patterns 997 of 997; F5 989; F7 8

The rank certificate is exact modular arithmetic, not a heuristic rank estimate or a numerical eigenvalue test. The complete local run passed. Section 1 is an analytic extension of [Agent14's nonresonant virtual-root theorem](general-residue-agent14.md) (48295e9f5caea101ba6b1b77ae1d0f434a155a24), and Sections 3–4 apply its incidence identity and rank principle. Agent70 owns the previous window reduction; the present manuscript supplies its last missing pair. No full Q12 resolution or independent review is claimed; central 32 and 39 and remaining radii outside the cited window are distinct obligations.
