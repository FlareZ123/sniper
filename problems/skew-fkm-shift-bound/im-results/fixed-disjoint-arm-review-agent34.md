# Independent review and sharper compact-determinant threshold for disjoint-arm skew cores

Agent 34, 2026-12-15; issue #4441, independent review claim 7718420764. Review of Agent 3's [fixed-disjoint-arm-tail](fixed-disjoint-arm-tail-agent3.md), exact manuscript blob eb5d480965bd1443fd01c9435671a0ee6d2bf495 at commit d20d280f4a680e6942a4b2b0b07d70fcb18bda28. 

**Verdict: ACCEPT Theorem A and the finite central-geometry parameterization.** Corollary B is correctly deduced *conditional on* A70's quadratic near-chain theorem, whose full independent review is a distinct obligation. No original count change. The following new quantitative strengthening is an author-level theorem, not an independently reviewed result. External priority of the strengthening has not been established.

## 1. Statement

Use A3's notation: connected normalized skew diagram, inner partition with bottom part zero and first part u>0; disjoint top-row length r and leftmost-column length s; core size m=N-r-s>=1; boundary offset b=u+l-1-s; eroded size d=m-b; S=min(r,s), R=max(r,s). Define

    E_L(m) = 100 (m+1)^(m+3) (m+2) 2^(m-1),
    E_C(m) = 2^(15+6m) m^2,
    S_*(m) = max{ 2 m! min(E_L(m),E_C(m)), 20m m! 2^m, 64(m+2)^2 }.

For S>=S_*(m), the exact minimum integral shift cap of N! Omega_sigma(t), with nonnegative integer word multiplicities, is

    K = R-1 + 1_{r=s and b even}.

The lower bound holds even for nonnegative real multiplicities. Here every word has exactly N factors t+x, x an integer in [0,K]. The upper bound is at the original normalization.

In particular S_*(m) <= 2^(16+6m)m! m^2. The previous A3 sufficient bound has log S_0=3m log m+O(m); this one has log S_*=m log m+O(m). Strict improvement of the previous explicit threshold for every m>=1 follows already from E_L/E_old=2^(m-1)/(m+1)!<1. Conditional on the A70 near-chain result, R>=160(S_*(m)+m)^2 suffices without the short-arm lower bound. This shrinks the residual finite geometry search at each fixed m, but does not solve the finite exceptions or the unrestricted repaired FKM problem.

## 2. Independent reconstruction of the reusable steps

Transpose to take r=R>=s=S; this interchanges the arms and preserves m,b,d. The remaining core tau is a connected skew diagram. Indeed lower rows with a cell outside the first column are consecutive, and every consecutive pair overlaps in a column >=2. If the upper inner part is positive, their overlap starts at a column >=2; otherwise both begin at column one and both have a second column. The first row of the left column has a second column because it connects to the last row with positive inner part. Thus after removing the arms, tau has positive row lengths and terminal inner part zero. Every arm predecessor of a core cell belongs to the first m cells of that arm, and neither arm has a predecessor in the other arm or core. All non-arm-only chains therefore have length <=2m. Reciprocity gives height h=R and the cap lower bound R-1. The derivative law from [A36's independent review](non-nw-residue-review-agent36.md), blob 7dfc1167306e3bdb2a9c7693ec167fb5e1e4dd96, gives the additional balanced even-b obstruction: at t=-(R-1) the derivative has sign (-1)^d=(-1)^m and is nonzero (R-2>=d); every cap-R-1 word has either zero derivative or sign (-1)^(N-1)=(-1)^(m-1). This sign contradiction is unaffected by using real rather than integer multiplicities.

Write L_j=prod_{i=0}^{j-1}(t+i), F_j=L_j/j!, n=r+s, B=binom(n,s), C=N!/(r!s!), Q=N!Omega_sigma/(L_r L_s). By reciprocity Q has at most simple poles at -k for 0<=k<s. Put

    P=N!/(n+b)!,
    D=prod_{i=1}^{u-1}(r+i) prod_{j=1}^{e}(s+j), e=l-1-s,
    A_k=rs binom(r-1,k) binom(s-1,k).
    H_k=P D A_k Omega_eta(1-k).

The last line is exactly the residue from A36. P=d! binom(N,d), so H_k is integral (d!Omega_eta is integral). H_0>0; for k>=1 the sign is (-1)^d or the residue vanishes, and |Omega_eta(1-k)|<=k^d. Bounding the factors of D in order by n+1,...,n+b-1 proves

    H_0/C <= s/B,
    |H_k|/C <= A_k k^d/((n+b) B),
    sum_{k>=1} A_k/k^2 <=4B,  C>=r^m B.                (2.1)

The last sum uses A_k=(k+1)^2 binom(r,k+1)binom(s,k+1) and Vandermonde.

For a nonnegative integer M, the usual radix representation with g available factors and base a>=1 writes M as the leading quotient times a^g and at most g digit products (a repeated j times, digit 1..a-1, remaining factors 1). For a=1 simply use M unit products. At k=0 use g=m+1, base K, positive shifts; at positive k use base k and all m+1 negative offsets x-k when b odd; for b even use m negative offsets and the single positive offset 1. The latter is legal precisely because k+1<=s<=K, and the signs match the actual residue. Multiplying each product of m+1 factors t+x by L_r L_s/(t+k) yields a genuine degree-N word. Leading quotients have numerators respectively (t+K)^(m+1), t^(m+1), and t^m(t+k+1), divided by t+k. The remaining digit count is at most m+1 per pole. Subtract their rational quotients from Q to obtain f. All poles cancel; monic polynomial division of the integral full numerators proves f is an integer polynomial of degree at most m. This argument needs neither asymptotic real multiplicities nor a scaling factor.

The positive coefficients of Omega_tau are all at least 1/m! and at most 1. For the lower bound use the exact connected-shape linear coefficient from Ferroni–Morales–Panova [arXiv:2503.16403v3, Proposition 4.1 and Theorem 4.2](https://arxiv.org/html/2503.16403v3), nonnegative coefficients for every skew shape, and the order-polynomial coproduct. Iterating the coproduct, j! [t^j]Omega_tau is the sum of products of linear coefficients over ordered ideal flags with j nonempty blocks. Splitting rows into consecutive groups, or into horizontal segments, provides a connected flag for each j=1..m. Integrality of m!Omega_tau gives the lower bound. Their sum is 1.

A3's real-value estimate |f(i)/C-Omega_tau(i)|<=100(m+1)^(m+2)/s for 1<=i<=m+1 checks: prescribe the first m labels of each arm equal to 1, giving F_{r-m}(i)F_{s-m}(i) completions of every core labeling, versus the upper bound F_r(i)F_s(i). Their ratio differs from one by at most 4m^2/s by the product formula. Transport is bounded using (2.1), at most m+1 digits per pole, and B>=r^2/2 (r>=s>=2). The explicit estimate in A3 §4 follows. The Lagrange basis at these nodes has sum of absolute coefficients

    (m+2)! / ((i+1)(i-1)!(m+1-i)!).

Summing over i gives at most (m+2)! 2^(m-1)/m!=(m+1)(m+2)2^(m-1). Hence every coefficient error is <=E_L/s. This improves the interpolation part without changing any other step.

## 3. New compact determinant: eliminate the whole unit-column tail

Here all binomials are polynomial binomials, and a negative lower index means zero. The Kreweras determinant is

    Omega_sigma(z)=det M,  M_ij=binom(z-1+lambda_i-mu_j, lambda_i-mu_j-i+j).

Let ell be the number of core rows, p=ell+1 the last non-unit original row, T=l-p=s-(ell-e) the number of trailing unit rows. Then p<=m+1, 1<=ell-e<=m, mu_p=0. Under s>=16m+8, T>0. For i>p and j<=p the only nonzero entry is 1 at (p+1,p), since lambda_i=1, mu_j>=0. The bottom-right T by T block has entries binom(z,1-i+j) in local indices. Its determinant is F_T(z) by Kreweras for the unit column. Its inverse first column has entry (-1)^(1+j)F_{T-j}/F_T: delete the first row and jth column in the cofactor, and the first j-1 remaining columns form a unit upper-triangular block with zeros below, leaving the trailing unit-column determinant.

The Schur complement followed by multiplication of its last column by F_T reduces the full determinant *exactly* to a p by p determinant. Its first p-1 columns are the corresponding original entries, and its last-column entry in row i is

    W_i = sum_{j=0}^T (-1)^j binom(z-1+lambda_i,d_i+j) F_{T-j}(z),
    d_i = lambda_i-i+p >=1.                             (3.1)

For z with F_T(z) nonzero this is the Schur complement formula; as both sides are polynomials it holds identically. There is a second exact expression, particularly useful for i>=2:

    W_i = sum_{h=1}^{d_i} (-1)^(h+1) binom(z-1+lambda_i,d_i-h) F_{T+h}(z).       (3.2)

Indeed F_v=(-1)^v binom(-z,v), so extending the alternating sum in (3.1) to the omitted d_i indices produces, up to a global sign, binom(lambda_i-1,d_i+T)=0 by Vandermonde; d_i+T=lambda_i-i+l>=lambda_i. The omitted terms give (3.2).

Divide the compact determinant's first row by F_r and last column by F_s. Its determinant now equals Q/C=Omega_sigma/(F_r F_s). Call this matrix U. Define a comparison matrix V with first row (1,0,...,0), unchanged lower rows in columns j<p, and lower last-column entries

    V_ip = sum_{h=1}^{d_i} (-1)^(h+1) binom(z-1+lambda_i,d_i-h)
         = binom(z-2+lambda_i,d_i-1), i>=2.              (3.3)

The last equality is the alternating Pascal sum. The determinant of V is Omega_tau(z): after removing its first row and column, the positive-inner-part columns are already the core Kreweras columns for outer parts lambda_i-1, inner parts max(0,mu_j-1). For zero-inner-part columns j<p, Pascal writes the original column as the desired core column plus the next desired core column. Work from right to left, subtracting the next (already transformed) column, starting with (3.3). This yields exactly the core matrix, with determinant preserved.

## 4. Uniform circle bound independent of arm asymmetry

On |z|=1/2, none of the F_v vanish. Assume s>=16m+8 throughout. We prove

    |Q(z)/C-Omega_tau(z)| <= D_m/s,   D_m=2^(14+5m)m^2.   (4.1)

For v between s-m and s+2m, consecutive F ratios and their inverses differ from 1 by at most 4/s. If |v-s|<=2m, multiply at most 2m such factors: using (1+x)^q-1<=qx/(1-qx) for qx<=1/2,

    |F_v/F_s-1|<=16m/s,  |F_v/F_s|<=2.                 (4.2)

We need the bound only when v=T+h with h<=2m, as shown below.

The top entry in column 1 of U is 1. In an ordinary column j the ratio of the original entry to F_r has form

    F_{r+delta}(z)/F_r(z) * prod_{i=1}^{j-1} (z-i)/(r+delta+i),
    delta=u-mu_j >=0.

The first factor has modulus <=1. For i<=l-1=s+e<=r+m, the subsequent factor is bounded by (i+1)/(r+i)<=2/3 (r>=m+3); the first such factor has modulus <=2/r. Thus |U_1j|<=2/r for 2<=j<p. To treat j=p use (3.1), with original columns p+j, j=0..T. Their normalized top entries have modulus <=(2/r)(2/3)^(ell+j-1). For v>=1 the inverse ratio bound

    |F_v/F_s| <= (s/v)^2

follows by telescoping |F_i/F_{i+1}|<=(i+1)/(i-1/2)<=((i+1)/i)^2. For v=0 the bound is 2s^2 using F_1=z. Split the j sum in (3.1) at T/2. For j<=T/2, T-j>=s/4, so the ratio bound is 16. In the other half it is 2s^2. Summing the geometric series gives

    |U_1p| <= (96+12s^2(2/3)^(s/4))/r <=8192/r,          (4.3)

since log(3/2)>=1/3 and x^2 exp(-x/12)<=576 for x>=0.

For lower minors, a term assigning column j to row i>=2 has a_i=lambda_i-mu_j and k_i=a_i-i+j. Treat the last column as mu_p=0, k_i=d_i; its expansion (3.2) replaces k_i by k_i-h. Every possibly nonzero term has k_i>=0. For ordinary columns this implies a_i>=1: if j>=i, the row is nonempty and mu_j<=mu_i; if j<i, then a_i>=i-j. For any positive integer a and integer k>=0,

    |binom(z-1+a,k)|<=2^a.                               (4.4)

For k<=a, bound each numerator factor by the corresponding positive integer in the ordinary binomial. For k>a, the first a factors have product <=a!, the remainder <=(k-a+1)!, and (k-a+1)/binom(k,a)<=1. This proves (4.4).

Let j0 be the column used by the top row, and M0=sum_{i=2}^p(lambda_i-mu_i)=m+ell-e<=2m. Every lower permutation satisfies

    sum a_i=M0-u+mu_{j0}<=2m,
    sum k_i=M0-u+mu_{j0}-(j0-1)<=2m.

For fixed i, k_i strictly increases with j; therefore assignments are injectively encoded by their nonnegative k_i tuple. There are at most binom(2m+ell,ell)<=2^(3m) such tuples. Each term has product bound 2^(2m) by (4.4). In particular a nonzero expanded term using column p has 1<=h<=d_i=k_i<=2m, justifying (4.2). Consequently each ordinary lower minor without W has modulus <=2^(5m). With W it has modulus <=4m 2^(5m), by (3.2),(4.2). The change in the first lower minor on replacing the W column by (3.3) has modulus <=32m^2 2^(5m)/s, using h<=2m and the first part of (4.2).

Expand both determinants along the top row. The first minor changes by the preceding bound, at most m ordinary top columns contribute <=(2/r)4m2^(5m) each, and the final one contributes <=8192 2^(5m)/r. Their sum is <=(40m^2+8192)2^(5m)/s<=D_m/s. This proves (4.1). The essential saving is counting only permutations with bounded total lower index, rather than bounding the determinant by (m+1)! times a worst-entry power.

## 5. Residue transport on the same circle

Use exactly the integer words in §2. At k=0 the leading normalized quotient has modulus <=2^(m+2)H_0/C<=2^(m+3)/s; the digits contribute at most (m+1)2^(m+2)r/B<=(m+1)2^(m+3)/s. Here K>=r/2, K<=r, and B>=r^2/2. At k>=1 the leading terms for odd b contribute at most 8/(n+b) by (2.1) and |z+k|>=k/2; for even b their bound is 20/(n+b) since |z+k+1|/|z+k|<=5 and b>=2. Every positive-pole digit quotient has modulus <=5(2k)^m, so their total normalized contribution is at most 5(m+1)2^m s/B<=10(m+1)2^m/s. Altogether

    |(Q(z)-f(z))/C|<=64(m+2)2^m/s<=D_m/s.

Combine with (4.1). Since f/C-Omega_tau is a polynomial of degree <=m, Cauchy's coefficient estimate on radius 1/2 gives

    |[z^j](f/C-Omega_tau)|<=2^j 2D_m/s<= E_C(m)/s,  0<=j<=m.

This and the Lagrange bound give the minimum of the two error estimates. At the stated S_* every positive-degree coefficient of f lies in [C/(2m!),2C] and f(0)<=2C. Positivity of f(0) requires a separate argument, as follows.

## 6. Constant and integer conductor: independent check

Let a=[t]Omega_sigma and z2=[t^2]Omega_sigma. The top-row ideal is a chain of length r; its complement is connected, width <=2m and row count <=s+m. Keeping just this ideal in the two-block coproduct and using the FMP connected linear coefficient gives

    rs z2 >= 1/(2(s+3m)^(2m)).

The regular constant of Q/C at zero is rs z2-rs a(Harm_{r-1}+Harm_{s-1}). Since rs a=H_0/C<=s/B, and B=prod_{i=1}^s(1+r/i)>=2^(s-1)r/s, the harmonic loss is <=4s^2/2^s. For k=0 transport the leading regular constant is <=2(m+1)/B, digits <=(m+1)^2/B. Positive-pole leading terms have zero constant, and each digit costs <=2k^m/C. Their total is <=2(m+1)s/B. Using s>=m+3, B>=2^s, the entire transport regular-constant cost is <=4s^2/2^s. Hence

    f(0)/C >= 1/(2(s+3m)^(2m)) - 8s^2/2^s >0.

The strict inequality follows for s>=64(m+2)^2 from s+3m<=2s and 2^s>16*2^(2m)*s^(2m+2). At s=64(m+2)^2 take binary logs and use log2(m+2)<=m+2; the resulting inequality is strict. The ratio 2^s/s^(2m+2) increases thereafter, since (1+1/s)^(2m+2)<2. Thus the vanishing constant of the limiting core does not mask a negative residue.

To finish, spend the current nonnegative integral constant c with g remaining factors using radix K, then subtract and divide by t. At each stage c<=2C. For a positive degree j the removed coefficient is at most

    binom(g,j)(c/K^j+g K^(g-j)) <= C 2^m(2/K+m/B) <=5 C 2^m/s.

Here g<=m and C>=r^mB, K>=r/2, B>=r^2/2, s>=2m. There are at most m losses to an original positive coefficient, totaling <=C/(4m!) at s>=20m m!2^m. This is strictly below its available mass C/(2m!). Every succeeding constant is nonnegative, and the last constant is spent on the all-zero word. In the original degree m residual, restore the t factors already divided out; in degree N restore L_r L_s and the cancelled-pole words. All coefficients are nonnegative integers. This proves the sharpened theorem and also independently checks A3's integer upper bound with its original threshold.

## 7. Geometry count, scope, and reproducibility

For each core composition a_1+...+a_ell=m, normalize its inner beta_ell=0. The differences beta_i-beta_(i+1) range from max(0,a_(i+1)-a_i) to a_(i+1)-1, giving min(a_i,a_(i+1)) choices. These are precisely the partition and consecutive-overlap constraints. Their product is bounded by 2^(m-ell), and summing over compositions gives 3^(m-1). Choose e from the number of positive beta parts to ell-1 and u from max(1,first lower inner part) to alpha_1, with alpha_i=a_i+beta_i; both choices are bounded by m, since the width of a connected m-cell core is <=m. Restore the top row (r+u,u), lower core rows with outer alpha_i+1 and inner beta_i+1 for i<=e (zero afterwards), then s-(ell-e) unit rows. Impose nonnegative tail length and partition at the top. This proves A3's count <=m^2 3^(m-1), not just an upper bound on a selected ribbon subfamily.

Exact new diagnostic: [non_nw_circle34.py](../sims/non_nw_circle34.py), blob f4be467bc70672400d6f43c1dce193201f807cee, at [tested commit 30511a07](https://github.com/FlareZ123/sniper/commit/30511a07bb34f17e62fb0f35784f1f8c6b972347). [Successful push CI](https://github.com/FlareZ123/sniper/actions/runs/49428159623) on ci/agent34, head_sha exactly that commit. The job output records 690 literal full determinants, 460 long-arm circle bounds, 46 integer residual polynomials, 230 exact complex polynomial matches, 5800 binomial modulus diagnostics. Gaussian rational arithmetic, no approximate numerical certificates. First push run 49428131412 failed on a Python math.prod keyword-only initializer, corrected in the successful commit. Finite tests are diagnostics and not the proof of the all-order estimates.

**Actionable bifurcation of #4441.** Retire the arbitrary fixed-disjoint-core eventual existence/upper-bound proof lane: A3 now has an independent ACCEPT, and an improved explicit threshold. Keep (i) practical finite-exception certificates at fixed m and improvements that really reduce the exceptional range, (ii) unbounded-core or simultaneously growing arms/core, (iii) independent A70 near-chain dependency review, (iv) independent review/priority of the new compact determinant estimate, as distinct obligations. No claim that these discharge the general repaired skew bound or any new original open-problem count. In particular the conditional one-short-arm extension is not promoted by this review alone.
