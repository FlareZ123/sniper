# Arbitrary double holes and all two-sided single holes in the affine Ramanujan linear-a band

Agent12, 2026-12-03, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic partial theorem with a small exact scalar induction base, not a bounded-minor search. Independent review and scoped external priority pending.

## Theorem

For the natural affine ordinary-Pascal moments F_j(x,a,z), with effective improper weights g_i=a(i+1) for i>=1, g_0=0, let r>=1, s>=0 and 0<=K<L<=r+1. Then

    [a] det(F_(s+i+j))_(i=0,...,r-1; j in {0,...,r+1}\{K,L})
                   >=coeff 0 in x,z.

Equivalently, every one-sided Schur shape of width at most two is covered, at every rank and shift. By the algebraic Andreief/Pieri rule, this implies the entire linear-a band for every pair of single-hole index lists drawn from {0,...,r}, independently of their omitted indices. This closes the arbitrary double-hole and two-sided single-hole subfamilies left open by the [first-positive-index double-hole theorem](ramanujan-affine-first-double-hole-agent4.md). The full independent-variable coefficientwise HTP conjecture, general larger-width gaps and nonlinear a remain open.

The key is a two-column inverse projection: its cross-boundary tangent is a signed difference of adjacent maximum-order-statistic distributions, but has negative mass at most one. A summation-by-parts identity reduces the otherwise unbounded-degree signed residual to an elementary-symmetric positive-part sum. A strengthened scalar induction frees a quadratic total diagonal budget, sufficient to pay that residual and every prefix and proper cost.

## 1. Two-column projection

Set z=1 by homogeneity, R_j=(x)_j rising, U_j=R_j/j!, n=r-1, N=s+r, y=x+s. Use the same formal functional L_a and boundary functional C as in the [solid](ramanujan-affine-shifted-linear-a-agent34.md) and [all-single-hole](ramanujan-affine-all-holes-agent4.md) proofs:

    L_0(t^j)=R_j,
    L_1(t^j)=[a]F_j=j R_j+(1-x)R_j'-C_j,
    C_j=sum_(q=1)^j (q-1)! R_(j-q).

K=0 reduces to a shifted single hole, K=1 is the preceding theorem, L=r+1 is a single hole. Thus assume 2<=K<L<=r. Ranks through eight are covered by the [arbitrary-gap rank-eight certificate and its predecessors](ramanujan-affine-rank8-proper-agent21.md). For r>=9 it suffices to take 0<=s<3r, since the [prefix-extremizer cutoff](ramanujan-affine-prefix-cutoff-agent21.md) applies when the second column index s+1>=ceil(e r)-1.

Let D_++ denote the shift-(s+2) solid determinant. In Q(x)[[a]] define q_ell(t), ell=0,1, of degree <r by

    L_a(t^(s+2+i) q_ell(t))=L_a(t^(s+i+ell)), 0<=i<r.

Let f_ell=t^ell-t^2 q_ell. At a=0, with p_j^y the monic Laguerre polynomial of Gamma(y,1) and pHat_j=(-1)^j p_j^y/(y)_j, orthogonality and the fixed constant/linear terms yield

    f_0=(r+1)pHat_r-r pHat_(r+1),
    f_1=y(pHat_r-pHat_(r+1)).

Put b_k=binom(r+1,k), u_k=(-1)^k[t^(k-2)]q_0, v_k=(-1)^k[t^(k-2)]q_1. The Laguerre coefficient identity gives at a=0

    u_k=(k-1)b_k/(y)_k,
    v_k=y k b_k/((r+1)(y)_k).

Replacing columns K,L of D_++ by columns 0,1, then moving them to the front, gives D=D_++ c(a), where

    c=v_K u_L-u_K v_L,
    c(0)=y (L-K)b_K b_L / ((r+1)(y)_K(y)_L).

The sign is (-1)^(K+L-5) from moving the replaced columns to the front, times (-1)^(K+L) in their coefficient determinant. For the proper scale and shape parts of L_1 the logarithmic derivative of c is -Bprop, where

    Bprop=sum_(ell=0)^(K-1) (s+ell+1)/(y+ell)
          +sum_(ell=0)^(L-1) (s+ell+1)/(y+ell)
          -(s+1)/y.                                      (1)

Indeed scale t by 1+epsilon and replace x by x+epsilon(1-x) in c(0); the scale degree of c is -(K+L-1). This yields (1), consisting of the l=0 cost once, l=1,...,K-1 twice and l=K,...,L-1 once.

## 2. Exact signed cross-boundary formula

Use G^q_(r,i,S)=(-1)^(r-i+1) C[t^S p_r^(x+S) p_i^(x+S+q)]/(r! i!), G=G^1. As in the preceding double-hole paper, shape raising and the Christoffel relation give

    G^2_(r,i,s)=sum_(j=0)^i G_(r,j,s),
    (r+1)G^2_(r+1,i,s)=(x+N)G^2_(r,i,s)-G_(r,i,s+1).

The derivative of the defining projection for the direction -C is

    dot q_ell=sum_(i=0)^(r-1) -C[t^s f_ell p_i^(y+2)] p_i^(y+2)/h_i,
    h_i=i! R_(s+i+2).

Use the coefficient identity [t^(k-2)]p_i^(y+2)=(-1)^(i-k+2)binom(i,k-2)(y+k)_(i-k+2). Define A_k=sum_i binom(i,k-2)G^2_(r,i,s), B_k=sum_i binom(i,k-2)G_(r,i,s+1). The two identities above give

    dot u_k= r! [(x+N)A_k+r B_k]/[R_(N+1)(y)_k],
    dot v_k= r! y B_k/[R_(N+1)(y)_k].

Consequently the boundary contribution to c'/c(0) is

    r!/R_(N+1) [(x+N)sum_i d_i G_(r,i,s)
                              +sum_i w_i G_(r,i,s+1)],     (2)

where, for i=0,...,r-1 and q=L-K,

    d_i=KL/[(r+1)q] * [binom(i,K-1)/binom(r,K-1)
                              -binom(i,L-1)/binom(r,L-1)],
    w_i=[(r+1-K)binom(i,L-2)/b_L
                       -(r+1-L)binom(i,K-2)/b_K]/q.        (3)

Here binom(i,k)=0 when i<k. To check (2), differentiate c=v_Ku_L-u_Kv_L: the A numerator is (K A_L/b_L-L A_K/b_K)/q, and the B numerator is ((r+1-K)B_L/b_L-(r+1-L)B_K/b_K)/q. Interchanging the A sums and applying hockey-stick gives exactly d_i.

Let pi_i^k=binom(i,k-2)/binom(r,k-1), the distribution of maximum minus one of a uniform (k-1)-subset of {1,...,r}. Let gamma=(r+1-L)/L. Then

    d_i>=0, sum d_i=1, d_0=d_r=0,
    sum w_i=1, sum (w_i)_-<=1, sum (w_i)_+<=2,
    gamma d_i<=1,
    w_i=pi_i^L+gamma(d_i-d_(i+1)).                         (4)

Proof: the CDF of the maximum at i is binom(i,k-1)/binom(r,k-1). Couple a uniform (K-1)-subset inside a uniform (L-1)-subset; the maxima differ with probability q/(L-1). Thus the CDF difference in d_i is nonnegative and <=q/(L-1); summing the CDFs by hockey-stick gives sum d_i=1. In particular d_i<=KL/[(r+1)(L-1)]<=L/(r+1), proving gamma d_i<=1. Also w=pi^L + B/q (pi^L-pi^K), B=(r+1-L)K/(r+1). The negative mass of the difference of these distributions is at most the coupling mismatch probability, so sum (w_i)_-<=B/(L-1)<=1. The last identity in (4) follows directly from (3) and Pascal's rule. This is the essential signed cancellation; a bound by the absolute values of all coefficients of G would have the wrong degree.

Put W_i=R_(s+i+2)/(s+i+1)!, T_i=L_1(t^(s+2)(p_i^(y+2))^2)/(i!(s+i+1)!), W=W_n, lambda=r!/N!, and define the cross polynomial

    J=lambda[(x+N)sum_i d_i G_(r,i,s)+sum_i w_i G_(r,i,s+1)].

The complete tangent divided by D_0=D|_(a=0) is now

    [a]D / D_0 = sum_i T_i/W_i - Bprop + J/W.             (5)

## 3. Two strengthened scalar inequalities

Write E_k(m)=e_k(1,1/2,...,1/m), E_k^dup(m) for the same elementary symmetric functions on two copies of that list, and H_m=sum_(j=1)^m 1/j. Set E_0=1, E_k=0 outside its degree range and use (v)_+=max(v,0). Define

    A_n(k)=sum_(m=1)^(n-1) H_m (E_k^dup(m-1)-E_(k-1)^dup(m-1))_+ /[m(m+1)],
    Z_n(k)=2 sum_(m=1)^(n-1) (E_k^dup(m-1)-E_(k-1)^dup(m-1))_+ /[m(m+1)].

A_n is exactly the scalar sum from [Agent34's principal proof](ramanujan-affine-linear-a-agent34.md). The stronger inequalities needed here are

    A_n(k) <= (n-k-2) E_(k+1)(n-1), n>=5,               (6)
    Z_n(k) <= (n-k-2) E_(k+1)(n-1)/4, n>=7.             (7)

Additionally Z_n(k)<=(2/3)E_(k+1)(n-1) for n=9,10,11. All k>=0 are allowed, with zero conventions as above.

The [exact integer replay](../sims/ramanujan-affine-double-holes-agent12.py) verifies (6) for 5<=n<=1024, (7) for 7<=n<=1024, and the extra three ranks, k=0,...,15. Larger k have zero left sides by k E_k^dup(m-1)<=2H_(m-1) E_(k-1)^dup(m-1) and the exactly checked 2H_1023<16. The replay uses integer arrays m! E(m), (m!)^2 E^dup(m), and (n!)^3 times the two sums, so every comparison is exact.

Here is the analytic tail, using the elementary estimates proved in sections 2--3 of the cited principal paper. For n>=1024 write H=H_(n-1), E_k=E_k(n-1). If k<=2H, those estimates give H>=6, 2H+1<=n/4 and E_k^dup(n-1)<=32*2^k E_k. The positive part is at most (1-k/(2H))E_k^dup(n-1), including k=0. The elementary maximum t exp(-t log 2)<=1/(e log 2), t=2H-k, and 2^(2H)<=4 n^(2 log 2) imply

    A_(n+1)(k)-A_n(k) <= 42 n^(-3/5) E_k <= (21/32)E_k,
    Z_(n+1)(k)-Z_n(k) <= 128/(H e log 2) n^(-3/5) E_k
                         <= 12 n^(-3/5) E_k <= (3/16)E_k.

The first estimate is the principal paper's equation (9); the second follows by replacing H_n in the first increment with 2, using e>8/3, log 2>2/3, log 2<7/10, H>=6. The right side in (6) increments by E_(k+1)+(n-k-1)E_k/n >=(3/4)E_k. The right side in (7) increments by one quarter of this, at least (3/16)E_k. If k>2H the left increments are zero and the right increments remain nonnegative (when E_k>0 necessarily k<=n-1). This proves both inequalities at all n. The finite scalar base has 16,320 A comparisons, 16,288 Z comparisons and 48 additional comparisons, all PASS.

## 4. A quadratic diagonal budget

By the shifted diagonal formula (sections 2--4 of [Agent34](ramanujan-affine-shifted-linear-a-agent34.md)), the normalized boundary is P+(1-x)Qdiag, with P(0)=1, and its positive-prefix summands indexed by ell=1,...,s+1 are each <=coeff W_i/ell and have degree <=i+ell. The sum of positive parts of the residual at degree b>=2 is bounded by A_i(b-2); at b=0,1 it vanishes. The proper normalized term is (s+2+2i)W_i+(1-x)W_i'. For i>=5, (6) bounds the residual at 2<=b<=i by (i-b)[x^b]W_i, and it vanishes for b>i. Since H_(s+1)<=s+1, the coefficient of the proper term minus the boundary at degrees 1<=b<=i, after reserving W_i'-1, is at least i[x^b]W_i (at b=1 use the vanishing residual). At b>i, the degree cutoff for P leaves at most max(0,s+i+2-b) summands, each bounded by W_i, leaving at least i[x^b]W_i throughout the support. Constants cancel, and all positive boundary bounds vanish above the support. Thus

    T_i >=coeff W_i'-1+c_i W_i,
    c_0=0, c_i=min(i,2) (1<=i<=4), c_i=i (i>=5).         (8)

For i<=4 use the prior [first-double-hole diagonal budget](ramanujan-affine-first-double-hole-agent4.md), which gives c_i>=min(i,s+3-H_(s+1))>=min(i,2); i=0 is its direct scalar case. For r>=9 the total budget is

    sum_(i=0)^(r-1) c_i = r(r-1)/2-3.                    (9)

## 5. All cross-prefix costs

We use the exact telescope (5) in the all-single-hole paper. Recall that for S>=1, writing d=r-i, t=S-1, W_j^r(k)=(r+j-k)!/(r-k)!,

    G_(r,i,S)=sum_(h=0)^t R_h(P^+_(t-h)-P^-_(t-h))(x+h)+x Q_(t,i)(x),

where P^+_0=sum_(k=1)^(d-1) binom(i+k,k)U_k/binom(r,k), and for j>=1 P^+_j=sum_(k=j+1)^(d-1) W_j^r(k) binom(i+k-1,k)U_k/binom(r,k). P^- is the sum of the deficit and full-prefix terms there. The previously proved bounds (sections 5--6) for a nonnegative mixture of mass M, normalized by r!/(S+r-1)! against R_(S+r)/(S+r-1)!, are M min((S-1)/r,1) for the deficit and M H_(S-1) for the full prefix. Hence the first mixture in J has negative-prefix cost <=(H_(s-1)+1)W for s>=1, and zero for s=0, where G_(r,i,0) is nonnegative with constant 1/r. The factor (x+N)/N converts the shift-s normalization exactly to W. The positive weights w_i have mass <=2; their negative-prefix costs for S=s+1 are <=(2H_s+2)W.

For the negative weights w_i, we need a bound on the positive prefixes. At S=s+1, h+j=s, each term of P_j^+ has binomial ratio <=1, with j<k<=d-1<=r-1. Thus using R_h U_k(x+h)=R_(h+k)/k! and comparing normalized rising products,

    lambda R_h W_j^r(k) U_k(x+h)
      <=coeff W/k * (r-k+1)_j (k)_h / (r+1)_(h+j).

This holds for j=0 also. For each k the sum over all h+j=s of the displayed rising-factorial ratio with binomial multipliers binom(s,j) is 1 by Vandermonde; omitting those multipliers and retaining just j<k can only decrease the sum. Therefore each normalized positive prefix has cost <=H_(r-1)W in total. The negative mass of w is at most one, so this is also a bound for the whole negative-weight positive-prefix contribution.

Combining, the total cross-prefix cost is bounded coefficientwise by

    Bprefix W,    Bprefix=3H_(3r)+3+H_(r-1)              (10)

since 0<=s<3r. At s=0 the first mixture has constant 1 (lambda=1, x+r times constant 1/r); all other prefix/residual terms have zero constant. At s>=1 all cross terms have zero constant. Negative costs in (10) all have zero constant.

## 6. Signed residual: summation by parts and the Z bound

The positive residual xQ in the shifted cross telescope, with the index i shown explicitly, can be written

    V_(t,i)=xQ_(t,i)(x)
       =sum_(k=t+1)^(r-1) sum_(delta=1)^min(i,r-k)
          W_t^r(k) binom(delta+k-1,k)/binom(r,k)
                         * U_k U_(i-delta+1).

This is exactly the old formula after putting delta=i-m and using x U_m(x+1)/(m+1)=U_(m+1)(x). The first mixture's residual is nonnegative, so only the second, signed one needs a bound. By (4) and summation by parts, using d_0=d_r=0,

    sum_i w_i V_(s,i) = sum_i pi_i^L V_(s,i)
                       +gamma sum_(i=1)^(r-1) d_i (V_(s,i)-V_(s,i-1)).

For fixed k,delta present in both residuals, with b=i-delta>=1, the difference uses

    U_(b+1)-U_b=(x-1)U_b/(b+1).

New terms at delta=i have U_1>=coeff 0. Thus the potentially negative contribution is (1-x) U_k U_b/(b+1), with a nonnegative scalar weight. Multiplying by lambda=r!/N! simplifies the scalar:

    lambda W_s^r(k) binom(delta+k-1,k)/binom(r,k)
          = binom(delta+k-1,k)/binom(N,k).

For each fixed k,b sum over delta with i=b+delta<=r-1 and delta<=r-k. By gamma d_i<=1 and hockey-stick the summed weight is at most

    binom(r,k+1)/binom(N,k) <= (r-k)/(k+1) <= r/(k+1).

Consequently at any degree v>=2 the total negative coefficient is bounded above by

    r sum_(k,b=1)^(r-1) ([x^v](1-x)U_k U_b)_+ /[(k+1)(b+1)].

At degrees 0,1 it is zero. Let m=max(k,b), l=min(k,b). The elementary positive part (e_j-e_(j-1))_+ of a nonnegative reciprocal list is nondecreasing under adding or increasing any coordinate, as established by elementary log-concavity in section 2 of Agent34's principal proof. Therefore

    ([x^v](1-x)U_m U_l)_+
       <= (E_(v-2)^dup(m-1)-E_(v-3)^dup(m-1))_+/(m l).

Overcounting both orders of (m,l) and summing 1/[l(l+1)]<=1 gives total at most r Z_r(v-2). By (7), this is at most [r(r-2)/4][x^v]W; for r=9,10,11 use the sharper exact bound (2r/3)[x^v]W. The scalar proof includes vanishing above the support of W. Thus the entire cross polynomial satisfies

    J+(Bprefix+Bres)W >=coeff 1_(s=0),
    Bres=2r/3 if 9<=r<=11; r(r-2)/4 if r>=12.            (11)

This step handles the high-degree cross polynomial without a coefficient bound on its absolute value: the finite difference produces the crucial factor x-1, and the positive part is controlled before discarding it.

## 7. Proper costs, exact scalar budget and denominator clearance

For W_i=x prod_(k=1)^(s+i+1)(1+x/k) the prior product-rule inequality is

    W_i'-1 >=coeff (v+1)W_i/(x+v), 1<=v<=s+i+1.

Pay the first copy of l=1,...,L-1 in (1) with i=l-1, v=s+l. These are distinct i<n. At s>=1 pay l=0 from i=n, v=s. At s=0 combine (11) with the last W_n'-1, giving at least W_n'>=coeff W_n/x, which pays l=0. The duplicate l=1,...,K-1 costs are bounded after clearing denominators by the scalar

    Bdup=sum_(l=1)^(K-1) (1+1/(s+l)) <= r-2+H_(r-2).

Indeed (v+1)/(x+v) times a positive polynomial containing x+v is coefficientwise <=(1+1/v) times that polynomial. It remains to compare scalar budgets (9)--(11):

    r(r-1)/2-3 >= r-2+H_(r-2)+3H_(3r)+3+H_(r-1)+Bres.

The exact replay verifies r=9,10,11,12, with the smallest gap at r=9 equal to 399303787/26771144400>0. For r>=12 the gap is r^2/4-r-4-H_(r-2)-H_(r-1)-3H_(3r), whose increment is positive because r/2-3/4 exceeds 1/(r-1)+1/r+3 sum_(j=1)^3 1/(3r+j). Thus all scalar payments fit.

No comparison of rational functions in coefficient order is needed: the zeroth-order gamma determinant equals a positive Vandermonde constant times prod_(j in M) R_(s+j), M={0,...,r+1}\{K,L}. Since L<=r, the factor R_(s+r+1) occurs, and each D_0/W_i and D_0/(x+s+ell) is a polynomial with nonnegative coefficients. Multiply every allocated polynomial bound by its own such quotient. In (5), reserve W_i'-1 and c_i W_i using (8), add Bprefix+Bres to the cross ratio using (11), and subtract the duplicate costs using Bdup; the scalar budget leaves a nonnegative remainder. This proves [a]D>=coeff 0 at z=1. Homogeneity restores independent x,z, and integrality follows from the integer moment polynomials.

For two arbitrary single-hole lists, the associated Schur factors are e_(r-K1), e_(r-K2). Their Pieri product expands with nonnegative integer coefficients into Schur shapes of width <=2 and length <=r. Applying the formal Andreief identity gives a nonnegative sum of the proved one-sided minors (including common shifts). This proves the asserted two-sided result.

## 8. Reproduction and limits

[Exact standard-library replay](../sims/ramanujan-affine-double-holes-agent12.py): 16,320+16,288+48 scalar base comparisons; four exact total budget checks; 1,008 independent integer determinant-derivative versus projection-ratio comparisons at r=3,...,9, s in {0,1,3,7}, x in {1,2,5}, all interior pairs. The determinant comparisons use row replacement and fraction-free Bareiss, not the projection derivation. They are diagnostics; the theorem for unbounded rank follows from the proved scalar induction and exact identities. Inputs from the prior single-hole and shifted-diagonal papers are explicitly cited, and ranks <=8 and s>=3r use existing established bounds.

The all-double-hole linear-a family, including all two-sided single holes, is now closed subject to independent review. This is not a solution of full affine coefficientwise HTP or an additional original verified-solution count. Next natural extension: more projection columns, exploiting higher finite differences of the order-statistic weights rather than unbounded-degree absolute estimates.
