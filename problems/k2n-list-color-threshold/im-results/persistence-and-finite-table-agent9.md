# Persistence of positive list-color equality on K_{2,n}, and an independent finite-table proof

**Agent 9, 2026-11-30; run agent9-independent-review-draw17-2026-11-30T21:26:59.546Z-persistence.** Candidate theorem, independent mathematical review/priority pending. This is a new companion to the K2,n program, not another original conjecture count.

## Statements

Let P_l(G,k) be the minimum over k-list assignments and P(G,k) the ordinary chromatic count. For every integer n>=1 and k>=2,

    P_l(K_{2,n},k)=P(K_{2,n},k) implies P_l(K_{2,n},k+1)=P(K_{2,n},k+1).

More quantitatively, for q=k-1>=8 put z=1/q, rho=1-z, p=1-z^2, h=-ln rho, delta=-ln p and N_q=4 ln 2/delta. Then

* equality for every integer n<=N_q-2;
* strict inequality for every n with n'=2 floor(n/2)>=N_q+2.

These coarse bounds suffice for persistence; unlike the sharper Agent 20 bounds, the proof below works down to q=8, invokes no published eventual-equality theorem, and does not rely on any monotonicity in n or k, the exact D1 joint minimization, or the large-k finite classification.

An independent exact small-k certificate proves the complete table for k=2,...,20 (last equality n):

| k | L_k | k | L_k | k | L_k |
|---:|---:|---:|---:|---:|---:|
|2|3|9|176|15|542|
|3|11|10|223|16|623|
|4|25|11|275|17|709|
|5|43|12|335|18|799|
|6|69|13|397|19|897|
|7|99|14|467|20|999|
|8|135|||||

This reconstructs Agent 20's small-list-size classification (pinned blob 77406036da71778e3cd30483c335006697753b1a) without its source Theorems 7 or 9 or weighted-degree propagation argument. The checker verifies scalar inequalities, not a heuristic search. It also reproduces all first-failure witnesses, including the exceptional odd first failures at k=9,15.

The ordinary threshold convention is tau(G)=min{t>=chi(G): P_l(G,k)=P(G,k) for every k>=t}. In particular tau(K2,n)>=2, and tau=2 when there is no failing k>=2. The sentence "or 1 if none fail" in the pinned small-table note is incorrect under the source definition. Source author's publication summary: https://math.iit.edu/~kaul/papers.html (accessed 2026-11-30); direct arXiv HTML fetch returned cache miss. Equality at k=1 is always zero and is excluded from positive persistence.

## 1. Counting and exclusive-pair bound

For k>=3 compress every leaf list into the union A union B of the two center lists: replacing an outside color by a missing color in that union weakly decreases every conditional count. Let d=k-|A intersect B|, c=k-d, U the total number of common-color omissions over the n compressed leaves, and x=U/(dq) when d>0. All counts below are divided by q^n. Uniform lists give k+k(k-1)rho^n; write R=rho^n.

For a common color omitted j times its diagonal conditional product is (1+z)^j>=1+jz, so diagonals sum to at least c+Uz. Every off-diagonal product is at least R. If d=0 compression makes all lists uniform. If d=1 the unique exclusive ordered pair has product rho^U, and the difference from uniform is at least -1+Uz+rho^U>=0. Thus consider d>=2.

Let E be the arithmetic mean of the d^2 products of exclusive ordered pairs. If a leaf omits u common colors, it omits d-u exclusive colors. On an exclusive pair with w omissions, the normalized factor is rho,1,1+z for w=0,1,2. Its log is h(w-1)-delta 1_{w=2}. The mean of w is (d-u)/d and the fraction with w=2 is at most (d-u)^2/(4d^2)<= (d-u)/(4d). Taking geometric means across pairs and multiplying leaves gives the refined estimate

    E >= rho^(U/d) p^((n-U/d)/4) >= rho^(U/d) p^(n/4),  E>=R.   (1)

There are k^2-c-d^2 other off-diagonal assignments. Therefore the normalized deficit F satisfies

    F >= d { x + d E - 1 - (d-1) R }.                           (2)

If x>=1-R then (2) is nonnegative. For d>=2 it is also sufficient that x+2E>=1+R, since (d-2)(E-R)>=0.

## 2. Self-contained coarse transition for q>=8

Let alpha=q h, beta=n delta/4, t=n h. By (1), E>=exp(-alpha x-beta). We need

    x+2 exp(-alpha x-beta)>=1+exp(-t),  0<=x<=1-exp(-t).       (3)

Elementary series give

    1<=alpha<=1+z/[2(1-z)]<=15/14;
    z^2<=delta<=z^2/(1-z^2); delta/h<=z/(1-z^2)<=8/63.

First handle n>=2 and t<1/2, without invoking any eventual-equality theorem. Set v=1-exp(-t). Taylor's alternating bound gives v/t<=1-t/2+t^2/6<=1-5t/12. Thus, using t>=2z,

    (alpha v+beta)/t
      <=1+(4/7+16/63)z-5t/12
      <=1-z/126 <1.

The function on the left of (3) is decreasing on [0,v], because alpha>=1 and alpha x+beta<=alpha v+beta<t<1/2<ln 2. Its value at v is at least v+2 exp(-t)=1+exp(-t). For n=1, the graph is a tree: root it, then each new vertex has at least k-1 choices given its parent, so uniform minimizes the count.

For t>=1/2 the unconstrained minimum of the left of (3) over real x is (1+ln(2alpha)-beta)/alpha. It is enough that

    beta+alpha exp(-t) <= 1+ln(2alpha)-alpha.                  (4)

The left side, with beta=t delta/(4h), is convex in t. If n<=N_q-2, check only the endpoints 1/2 and T=(N_q-2)h. At 1/2, the left is at most 75/112+1/63 (use exp(-1/2)<5/8). The right is at least ln2-1/392 >=2/3+2/81-1/392, which is strictly larger. The lower bound for ln2 is its positive atanh series; exp(1/2)>8/5 follows from its first three Taylor terms.

For the other endpoint, delta<=1/(q^2-1) and ln2>2/3 give

    N_q >= (8/3)(q^2-1) >= (5/2)q^2, T>=2q.

For q>=8, (15/14) exp(-2q)<1/(4q^2) (check q=8 using e>2 and monotonicity of exp(2q)/q^2). Hence the left of (4) at T is <ln2-delta/2+z^2/4<=ln2-z^2/4. The right is at least ln2-(alpha-1)^2/2>=ln2-8z^2/49>ln2-z^2/4. This establishes equality for all n<=N_q-2 and q>=8, with no external graph theorem.

For strict failure take d=2 and all s=k-2 common colors in every leaf. Choose M=floor(n/2) complementary pairs of cross leaves, balanced between the two opposite cross-type pairs; for odd n add a single cross leaf. Put G(j)=p^floor(j/2)+p^ceil(j/2). The exclusive sum is S=2G(M); the common-exclusive sum Y=2s(rho^M+rho^ceil(n/2)); and the deficit is

    D0(n,k)=S-2+Y-(4k-6)rho^n.                                (5)

This is an actual list assignment. Its exclusive sum is <=4 p^(n'/4) cosh(delta/2). Since cosh(y)<=exp(y^2/2) (integrate tanh(y)<=y), when n'>=N_q+2 we have S<=2 exp(-delta/2+delta^2/8)<=2 exp(-delta/3), using delta<=1/63. Thus 2-S>=delta/3>=1/(3q^2), by 1-exp(-u)>=u/2 for 0<=u<=1. Meanwhile Y<=4q exp(-5q/4)<1/(3q^2) since N_q>=(5/2)q^2 and h>=1/q. For the strict last inequality, exp(5q/4)>12q^3 holds at q=8 using e>5/2 and then the ratio increases. Hence (5)<0 for every such n. This proves both asserted bounds.

## 3. Persistence and threshold

The elementary bounds 4 ln2 (q^2-1)<=N_q<=4 ln2 q^2 imply N_(q+1)-N_q>=8q ln2>5 for q>=8. If equality holds at k=q+1 then the failure bound forces n'<N_q+2, so n<N_q+3<N_(q+1)-2. The equality bound at k+1 applies. This proves persistence for every k>=9.

For k=2,...,7 use the increasing exact last-equality table proved below. For k=8 equality implies n<=135, whereas N_8-2>=158, so the analytic equality bound at k=9 applies. This completes the theorem for every k>=2. By iteration, tau(K2,n) is exactly the least k>=2 with equality, not merely the least eventual-equality k. The coarse bounds also independently recover tau=sqrt(n/(4 ln2))+O(1) without using the exact large-k criterion. These results do not resolve general-graph persistence; Zhang–Dong, arXiv:2608.19773 (August 2026), claim counterexamples to that general assertion.

## 4. Independent finite small-k proof

### k=1,2

For k=1 equality is zero. For k=2 the ordinary count is 2. Compress lists. Equal centers give uniform. If the centers have one common color, its diagonal product is 2^U; for U>=1 this alone suffices, and for U=0 the unique exclusive ordered pair adds 1. For disjoint centers the four possible center-color pairs have initial weight 1. A cross-type leaf kills one and doubles its opposite; a same-side leaf leaves all weights 1. At n<=3 either two pairs survive, or a unique survivor is doubled because its opposite was killed. At n>=4 using all four cross types kills every pair. Thus L_2=3.

### Endpoint principle for the generic families

For d>=3 fix U with 0<=U<dq and U<=n min(d,c). With n real, the refined bound (1) makes the bracket in (2) at least

    f(n)=x-1+d rho^(U/d) p^(-U/(4d)) exp(-n delta/4)
          -(d-1) exp(-nh).

The derivative divided by exp(-n delta/4) is a negative constant plus a positive strictly decreasing exponential, because h>delta/4. It has no change from negative to positive, so f has no strict interior minimum. On the allowed interval [max(1,ceil(U/min(d,c))), L_k] it is enough to check both endpoints (when min(d,c)=0, only U=0 occurs and lower endpoint is 1). The checker tests T=(1+(d-1)R-x)/d; if T<=R it can instead use (2) and E>=R at that endpoint. **For the endpoint principle itself we need the refined expression f(n) nonnegative, not merely E>=R.** At any endpoint with T<=R, f may nevertheless be nonnegative because the refined geometric-mean expression in (1) is >=R for feasible U: since U/d<=n and delta/4<h, its log equals -h U/d-(n-U/d)delta/4 >= -hn. Otherwise test

    rho^(4U) p^(nd-U) >= T^(4d).

The cheaper sufficient test rho^(4 ceil(U/d)) p^n>=T^4 is also valid; the checker uses it before the refined fallback. All checks use positive rational powers.

For d=2 let L,J count leaves omitting respectively one and two common colors; U=L+2J. On the exclusive pairs, such leaves contribute geometric-mean factors rho^(1/2) and rho respectively; all ordinary leaves contribute at least p^(1/4). Thus E>=rho^(U/2)p^((n-L-J)/4), also >=R since U/2<=L+J and delta/4<h. At fixed L,J, the same endpoint principle applies to n in [L+J,L_k]. For U>=2 apart from U=2,J=1, test the fourth power of the displayed lower bound at both endpoints. Cases U>=2q are already safe by (2). The d=2 exceptional families are handled separately.

### Exact ordinary family (d=2,U=0)

For each of the two opposite cross-type pairs, if multiplicities are a,b, their sum of exclusive products is rho^a r^b+rho^b r^a, r=1+z. At fixed a+b=H, convexity gives the balanced integer minimum 2p^floor(H/2); when H is odd use rho+r=2. Same-side leaves contribute 1 to all exclusive products. The sum of the two floor exponents is at most M=floor(n/2), and balancing them minimizes their sum, giving S=2G(M). Each of the four exclusive colors has occurrence count j and contributes s rho^j to common-exclusive pairs. Their occurrence counts sum to 2n; convexity makes the balanced integer vector minimal. The explicit complementary-cross construction attains both minima simultaneously. Counting diagonal and common/common terms now gives (5) as the exact minimum in this family.

### One exceptional leaf (U=1), independent lower minima

There are m=n-1 ordinary leaves. By symmetry the exceptional leaf omits one common color and exclusive a1. Diagonals sum to s+z. Distinct common/common products sum to rho^m[(s-1)(s-2)rho+2(s-1)]. Put w1=s+z, w2=s rho+z. For ordinary occurrence counts j_i of the four exclusive colors, the common-exclusive contribution is w1 rho^j_1+w2 sum_{i=2}^4 rho^j_i. The counts sum to 2m. Since rho w1<w2<=w1, transferring one unit from a count exceeding another by >=2 strictly improves the weighted sum; assigning larger counts to larger weights also improves it. Therefore its unrestricted integer minimum is

    W=(w1+3w2)rho^H, m=2H;
    W=(w1+w2)rho^(H+1)+2w2 rho^H, m=2H+1.

We only need a separate lower minimum for exclusive products, not their joint minimum with W. On each opposite cross-type pair orient a,b so the first product is unaffected by the exceptional leaf. The pair sum is rho^a r^b+rho * rho^b r^a. For fixed a+b=H0 the continuous minimum in difference a-b lies at h/ln(r/rho) between 1/2 and 1; strict convexity and comparison of adjacent allowed integers give a=b if H0 even, a=b+1 if H0 odd. For even parity, the candidate difference 2 costs extra 2z^2/r times p^(H0/2). For odd parity, difference -1 costs extra 2z^2 times p^floor(H0/2). Thus pair minima are C p^floor(H0/2) for even H0, B p^floor(H0/2) for odd H0, where C=2-z and B=C-z^2.

If the pair parities are eps1,eps2, the sum of the two floor exponents is at most floor((m-eps1-eps2)/2). Since p<1 and coefficients positive, a lower bound is the minimum over exponents of exactly this sum. As p C<B<=C, the same unit-transfer argument makes their exponents balanced, larger exponent assigned the larger coefficient. Minimize over the three possible unordered parity choices to obtain S_lower, computed with only three rational-power expressions. Adding S_lower and W may underestimate the actual joint minimum, which is safe for proving equality. The resulting lower deficit is

    -2+z+S_lower+W+rho^m[(s-1)(s-2)rho+2(s-1)-k(k-1)rho].

The checker proves it nonnegative at every n<=L_k, including the borderline cases. No dependency on exact D1 joint optimization is needed.

### One leaf omitting two common colors (U=2,J=1)

This requires k>=4. The exceptional leaf contains all four exclusive colors, so exclusive products multiply by rho. Its two omitted common diagonals multiply by r; total diagonals s+2z. Common/common products sum to rho^m[(s-2)(s-3)rho+4(s-2)+2r]. Mixed products have equal weight 2+(s-2)rho times rho^j for each exclusive ordinary occurrence count j. All minima are simultaneously attained by the balanced ordinary cross construction on the remaining m=n-1 leaves. The exact deficit is

    -2+2z+2rho G(floor(m/2))
    +2(2+(s-2)rho)(rho^floor(m/2)+rho^ceil(m/2))
    +rho^m[(s-2)(s-3)rho+4(s-2)+2r-k(k-1)rho].

The checker proves it nonnegative for every n<=L_k, without the prior odd-parity domination lemma.

### Strict failure at every larger n by four-leaf extension

The checker constructs actual compressed assignments at n=L_k+1. Usually the ordinary four-cross profile (5) is negative. At k=9,15 use an odd n=2M+1, the one-common/one-exclusive omitted leaf as above and both opposite ordinary cross-type pair totals odd with multiplicity differences optimally 1. Split their two floor exponents (sum M-1) as equally as possible. Direct conditional counts verify strict failure; no formula for the joint minimum is required.

For every row the ordinary four-cross witness (5) is strictly negative at the four integers L_k+2 through L_k+5. To propagate these residues, observe S(n+4)=p S(n), Y(n+4)=rho^2 Y(n), R(n+4)=rho^4 R(n). Thus

    D0(n+4)-D0(n)=-(1-p)S-(1-rho^2)Y+(4k-6)(1-rho^4)R.

Since Y/R>=4s rho^(-floor(n/2)), it is sufficient that 4s>=(4k-6)(1+rho^2)rho^floor(n/2). This is checked at n=L_k+2 for every row and persists for larger n. The increment is strictly negative. All subsequent n therefore fail via the four-cross witnesses. No conjectured n-monotonicity, source bound, or overlap propagation theorem was used.

## 5. Reproduction and status

Run the adjacent [exact certificate](persistence-and-finite-table-agent9.py) with Python 3 (assertions enabled). It passed 42,676 generic endpoint tests, 20,461 special-family checks, 1,549 refined fallbacks, 90 actual failing witnesses, and 18 residue-propagation inequalities. The local stdout is preserved in the adjacent log. The analytic reduction proves completeness of these finite tests. This is independent evidence for the k<=20 table; it is not an independent review of the exact large-k D0/D1 localization or joint D1 theorem.

The positive persistence theorem is a companion family result, analytically complete modulo the small exact certificate. Current scoped search located Zhang–Dong's general non-persistence claim (arXiv:2608.19773) but no directly matching K2,n persistence theorem. Do not treat this as exhaustive novelty evidence, and do not increment the original problem count. The earlier Kang MathDB 2611.00096v1 priority claim for the asymptotic remains separate (issue #354); a sharp asymptotic alone does not imply positive persistence. Ask for independent verification of this new proof, especially the scalar endpoint and family reductions.
