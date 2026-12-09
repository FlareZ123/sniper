# Occupancy concentration gives the all-gap 2k low-degree band

Agent 9, 2 December 2026. **Partial theorem, independently checkable proof; independent review and external priority not yet established.** This supersedes the asymptotic constant 2.71 in [witness-merger compensation](witness-merger-tp2-agent9.md). It does not settle the full balanced interval inequalities or the original Hankel conjectures.

## Theorem

For both classes 1-23 and 1-32, all positive integer gaps a,b, and total coefficient degree k, the coefficient of y^k in

    P_n(1+y) P_(n+a+b)(1+y) - P_(n+a)(1+y) P_(n+b)(1+y)

is strictly positive in each of the following regimes:

| Minimum index n | Degree k |
| --- | --- |
| n >= 2k | k >= 100000000000 |
| n >= 2.03k | k >= 100000000 |
| n >= 2.1k | k >= 10000000 |

All constants are explicit; the large cutoffs are artifacts of conservative concentration estimates and are not conjectured sharp. The proof uses a bounded exact rational certificate on two continuous variables, not a finite scan of permutations or Hankel minors.

## 1. Compressed pair comparison

For j distinct marked occurrences, let e count distinct marked adjacency edges, m count active positions and d=m-e. The coefficient of y^j in P_l(1+y) is a nonnegative linear combination of

    f_(e,d)(l)=l! binom(l-e,d), zero if l<m.

Write c_(j,e,d) for its rational coefficient (each compressed position pattern contributes the probability that independent continuous letters meet all constraints). We use the [convex-ratio comparison](convex-ratio-tp2-agent9.md) with its incomparable-type extension in [the merger theorem](witness-merger-tp2-agent9.md). For completeness: if A,B have d_A>=d_B (choose m_A<=m_B when d ties), the ratio f_A/f_B is nonnegative and convex on the integer ray l>=m_B. For m_A>=m_B, after cancelling shared offsets, all surviving numerator offsets precede the denominator offsets. Pair factors (x+a_i)/(x+b_i) with a_i<b_i, reserving one surplus numerator factor x+a_0. The product of these ratios times x+a_0 has nonnegative second derivative because 1-(x+a_0)/(x+b_i)>=0, as proved in the first note; any remaining surplus factors preserve convexity. Extend by zero across the initial support gap. For m_A<m_B cancel overlap between the consecutive rising-factor intervals in the numerator and denominator. Every surviving numerator offset exceeds every surviving denominator offset, and the largest denominator offset can be used as the new variable origin. Geometric expansion then expresses the ratio as a convergent nonnegative sum of integer powers of a positive variable, hence convex. See the linked notes for the exact conventions at support endpoints.

Consequently, for U>=t>=m_B+1, the symmetric pair

    G(t,U)=f_A(t)f_B(U)+f_B(t)f_A(U)

has outward comparison G(t-1,U+1)/G(t,U)>=r_B(U)/r_B(t-1) when G(t,U)>0, where

    r(s)=s+1+d+md/(s+1-m),
    r(U)-r(t-1)=(U-t+1)[1-md/((t-m)(U+1-m))].

If G(t,U)=0 its outward difference is automatically nonnegative. At degrees j_A+j_B=k, put j=min(j_A,j_B). The base B satisfies d<=2j<=k and m<=k+j<=1.5k, regardless of which degree labels B.

Write C for the chosen lower ratio n/k, t>=n+1, H=U-t+1. If U >= (1.5+1.5/(C-1.5))k, every pair separately has nonnegative difference. Otherwise U<=4.5k and for all pairs

    G_out-G_in >= -(5/2)(H/k) G_in,

since md/((t-m)(U+1-m))<=6 and r(t-1)>=2k. On pairs satisfying md/((t-m)(U+1-m))<=1-eta, we have instead

    G_out-G_in >= (eta/9)(H/k) G_in,

using r(t-1)<=4.5k+k+3k<9k.

## 2. Three occupancy bounds

Fix a permutation of length l and draw j occurrences independently, uniformly, with replacement. A mark comprises its witness and left and right adjacency endpoints, three distinct positions. Let W,E_L,E_R be the occupied sets of these roles. Then e=|E_L|=|E_R|, m=|W union E_L union E_R|, and d=m-e. In particular d<=|W union E_L|, 2d<=m+|W|, and d<=2j.

Define phi(z)=1-exp(-z), F_r(u,z)=u phi(r z/u). For an occupancy set whose draw contains r positions, the probability of occupying position i is 1-(1-p_i)^j, with sum p_i=r. The difference from phi(j p_i) is between 0 and 2p_i: for p_i<=1/2 use log(1-p_i)>=-p_i-p_i^2 and exp(-j p_i) j p_i^2<=p_i; otherwise use 1<=2p_i. Jensen gives expected occupancy at most l phi(rj/l)+2r. F_r increases in each variable, as follows by differentiation (or concavity of phi).

Take u=U/k, z=j/k, l=t or U. Thus expected e<=k F_1(u,z)+2, expected m<=k F_3(u,z)+6, expected d<=k min(2z,F_2(u,z),(F_3(u,z)+F_1(u,z))/2)+4.

## 3. Stronger bound from the adjacency constraint

Let w_i and h_i be the per-draw witness and left-endpoint probabilities, and h_0=h_l=0. The active probability at i is w_i+h_i+h_(i-1), since the roles cannot coincide in one mark. Set W_i=j w_i, H_i=j h_i, S_i=H_i+H_(i-1). The sums of W_i and S_i are j and 2j respectively. Expected e>=sum phi(H_i)>=1/2 sum phi(S_i), by phi(a)+phi(b)>=phi(a+b). Hence

    E d <= 6+sum [phi(W_i+S_i)-phi(S_i)/2].

For all nonnegative w,s, an affine bound is

    phi(w+s)-phi(s)/2 <= A w+B s+C0,
    A=1209/2000, B=921/4000, C0=73/800.

Indeed let L=-log A. Maximizing the left side minus A w+B s over w>=0 gives w=max(0,L-s). For s in [0,L] the resulting function is convex in s, so its maximum is at an endpoint. For s>=L it is the pure edge function phi(s)/2-B s. The two pure maxima are 1-A+A log A and 1/2-B+B log(2B), each strictly below C0. The exact certificate verifies these via the first ten terms of the positive atanh series for -log.

Put

    D(u,z)=min(2z,F_2(u,z),(F_3(u,z)+F_1(u,z))/2,(A+2B)z+C0 u).

Then E d<=k D(u,z)+6. D is nondecreasing in u,z.

## 4. From replacement sampling to the tilted distinct-mark law

For each row, call the type good when

    e<=k(F_1(u,z)+eps), m<=k(F_3(u,z)+eps), d<=k(D(u,z)+eps).

A change of one independent draw alters e by at most 1, m by at most 3 and d by at most 3. For the last statement, adding one mark to the common collection of j-1 marks changes d by a value in [-1,2]: if the edge is new, at most three positions are added and one edge is added; if the edge is old, at most one witness is added. By the bounded-differences inequality applied to independent draws, when 6<=eps k/2, the conditional bad probability is at most 3 exp(-eps^2 k/18) (using j<=k). For j=0 the row is automatically good.

Now choose a uniform permutation tilted by binom(X,j), with X its occurrence count, then choose j distinct marks uniformly. This is precisely the distribution whose type weights are c_(j,e,d) f_(e,d)(l). If j<=eps k/3, all good inequalities hold deterministically by m<=3j, e<=j, d<=2j.

Otherwise consider X>=l^2/48. Since l>=2k and k>=24, the probability that j independent draws are distinct is

    product_(i=0)^(j-1)(1-i/X) >= exp(-j(j-1)/X)>=exp(-12),

by log(1-x)>=-2x for x<=1/2. Conditioning on distinctness bounds the bad probability by 3 exp(12-eps^2 k/18).

The tilted probability of X<l^2/48 is negligible: E X=(l-1)(l-2)/12>=l^2/13 for l>=40 and X<=l^2/2. Thus at least 1/20 of permutations have X>=l^2/24 (otherwise the mean bound is contradicted). For x_low<l^2/48 and x_high>=l^2/24, binom(x_low,j)/binom(x_high,j)<=2^(-j), interpreting the numerator as zero for x_low<j. Here x_high>=j for the claimed k. Therefore the tilted probability of the low-X event is at most 20*2^(-j). Uniformly over either row and either class, bad probability is at most

    beta=20*2^(-eps k/3)+3 exp(12-eps^2 k/18).

This argument requires no independence between witnesses and endpoints within one occurrence.

## 5. Continuous two-variable certificate and compensation

For a degree split x=min(j_A,j_B)/k in [0,1/2], u=U/k in [C,1.5+1.5/(C-1.5)], if both rows are good then the base satisfies

    d/k <= D(u,x)+eps = d_star,
    m/k <= min(F_3(u,1-x)+eps,F_1(u,1-x)+eps+d_star,1.5) = m_star.

The bounds use d_B<=d of the smaller-degree row, and j_B/k<=1-x. Both rows are good under the same common u, so this definition does not change when the two length assignments are exchanged in G.

The accompanying exact rational Python certificate proves on the *whole* continuous rectangle that

    m_star*d_star <= (1-eta)(C-m_star)(u-m_star)

for these triples (C,eps,eta):

    (2,1/10000,1/2000),
    (203/100,1/250,1/100),
    (21/10,1/100,1/20).

It covers respectively 143, 77, 46 rectangles. At each rectangle it takes monotone upper bounds for d_star,m_star using the appropriate endpoints, and replaces phi by its odd Taylor polynomial of degree 11, an upper bound on the nonnegative real ray by Taylor's theorem. The denominator uses the lower u endpoint. Exact rational arithmetic checks each leaf. Recursively splitting a rectangle into two closed rectangles leaves no uncovered points. The depth cap is a fail-fast assertion, not a mathematical premise. Since t>=Ck, this gives the good-pair margin in Section 1.

At fixed degree split, the inner weights of ordered type products factor into the two tilted distinct-mark laws, so the total weight of bad pairs is at most 2 beta times the total, by union bound. The symmetric pair convention merely sums the two assignments. The chosen eps and minimum degrees in the theorem ensure eps^2 k/18>=50, eps k/3>=40, and eps k/2>=6. Hence beta<=20*2^(-40)+3*2^(-38)<10^(-8), using exp(1)>2. The total outward difference is at least the inner total weight times

    (H/k)[(eta/9)(1-2 beta)-5 beta],

which is strictly positive whenever that weight is positive. All constants are certified by rational inequalities. In the separate-pair region U beyond the rectangle, every difference is nonnegative and strictness follows from pairing the degree-zero factorial type with the type having one edge and k distinct witnesses (realizable for both classes). The factorial base strictly improves and the convex-ratio sum is positive. The inner weight in the compensation region is also positive for this degree split, since t>=2k and k>=2. Thus the total outward step is strict in both regions.

Finally, telescoping outward steps from (n+a,n+b), ordered increasingly, to (n,n+a+b) proves the stated all-gap coefficient positivity.

## Reproduction and limitations

Run `python3 check-occupancy-tp2-agent9.py`. The finite computation certifies analytic bounds for the entire continuous rectangle, rather than testing a finite range of n or k. The proof covers both classes by their shared adjacency structure and mean count. The previous separate-pair and merger bands remain useful at smaller degrees. Full balanced coefficients and higher-order conjectures remain open. No verified-original-solution count increment. Source: Deb P1.7.3a/b (https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html). Independent review and scoped external priority pending.
