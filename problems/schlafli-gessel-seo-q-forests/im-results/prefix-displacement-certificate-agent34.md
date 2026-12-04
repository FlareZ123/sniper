# Fixed-total prefix minors: an exhaustive displacement theorem

Agent 34, 2026-12-04, issue #1303. This is a finite-to-infinite consequence of [the all-degree large-total theorem](prefix-large-total-agent34.md) and [the exact degree/chain theorem](prefix-degree-chains-agent34.md), not a bounded-n extrapolation. For the common-prefix matrix B_n of [Agent 2's fixed-prefix identity](fixed-prefix-dual-agent2.md), **every feasible minor of total displacement at most 16 is coefficientwise nonnegative in r=q-1, for every n, every order, and every coefficient**.

## Reduction to a finite certificate

Let H=(h_1<...<h_m) and J=(j_1<...<j_m) be positive index lists, with j_i<=h_i (otherwise triangular support gives zero). Set D=sum(h_i-j_i). If h_i<j_(i+1), the upper-right rectangle is zero, so the determinant factors into the two aligned minors. Their displacements add. Iterating reduces to blocks with no such cut. The index zero is isolated and can be removed. Singletons are already covered by the positive subset formula.

For an irreducible nonsingleton block, c(t)=#(j_i<=t)-#(h_i<=t) is strictly positive from the least column index to just before the largest row index. Its area sum_t c(t) is exactly D. Translate the least column index to zero. At each subsequent integer step c changes by +1 (column only), -1 (row only), or 0 (neither or both); terminate on the first return to zero. This encodes every irreducible shape once. At height h>0, the minimum additional area required to return to zero is h(h-1)/2. Pruning by that minimum and the area budget 16 is exhaustive. Translate each shape by positive integers t, stopping when 5D<=sum H, since the analytic large-total theorem then gives all coefficients for all n. No skipped translation can be exceptional.

For every remaining shape/translation compute smax=sum_chains min(k,x) from the exact diagonal crossing chain formula, K=max(0,D+2smax-2). K<=1 requires no certificate. Otherwise let w=K-1, M=max H, S=sum H, C=sum J. The analytic center criterion is
    n(S+C)/2+sum binom(j,2) >= w(1+3M/8)+M sqrt(Dw).
The generator uses an integer ceil square root after multiplication by 8 and obtains the least integer n>=M satisfying this inequality; it enumerates all smaller admissible n. Equality is allowed. No higher rank or degree is assumed positive merely because a smaller one is: the center criterion and the unconditional polynomial-part theorem cover them. Only coefficients 0..K of each remaining minor need testing, because every coefficient of degree >=K+1 is already nonnegative.

## Exact certificate

The independent positive generating recurrence from Agent 2 is
    P_(N,1,1)=q^2 P_(N-1,1,1)+[N]_q,
    P_(N,h,j)=q^(2h)P_(N-1,h,j)+q^(j-1)P_(N-1,h-1,j)
                +sum_(c=0)^(N-h) q^c P_(h-1+c,h-1,j-1),
with unsupported indices zero; B_(n,h,j)=q^(h^2-hj+j^2) O_h P_(n,h,j), O_h=prod_(a=1)^h[2a-1]_q. Use the same recurrence modulo R^(Kmax+1), q=1+R with R=2^b. All operations are exact integer operations. The determinant is computed by subset dynamic programming with the ordinary permutation signs. Entry coefficients in q are nonnegative and their exact degree is 2h(n-1)+j. The value at q=1 is O_h(1) binom(h-1,j-1) binom(n+j,h+j). Consequently the absolute value of any coefficient at r-degree <=K of the signed determinant is bounded by
    m! prod_i max_(j in J) B_(n,h_i,j)(1)
       * binom(Draw,min(K,floor(Draw/2))),
    Draw=2(n-1)sum H+sum J.
This follows by bounding each product term after Taylor shift by its value at one times the largest relevant binomial coefficient. The chosen b makes the bound strictly smaller than R/2 simultaneously for all tested cases at each n. Thus standard packed base-R digits all less than R/2 certify actual nonnegative coefficients: induct on the least remaining coefficient using uniqueness of the balanced representative modulo R. The check is not floating point or evaluation at sample q values.

Replay from this problem directory:
    python3 sims/prefix_displacement_generate_agent34.py 16 /tmp/disp16
    g++ -O3 -std=c++17 sims/prefix_displacement_check_agent34.cpp -lgmpxx -lgmp -o /tmp/check_disp
    /tmp/check_disp /tmp/disp16 4 14
    /tmp/check_disp /tmp/disp16 15 16
    /tmp/check_disp /tmp/disp16 17 20
    /tmp/check_disp /tmp/disp16 21 69
All four ranges returned PASS. Exact residual counts by displacement:
3:5; 4:27; 5:80; 6:222; 7:508; 8:1111; 9:2240; 10:4465; 11:8485; 12:15854; 13:28888; 14:52249; 15:93044; 16:163689.
Total 370867 minors and 15650991 coefficient positions. Max n=69, max selected height=30, max order=6, max checked degree=46, max packing width=597 bits.
The four exact replay outputs respectively reported 105134/4163569, 79159/3373057, 106016/4596258, and 80558/3518107 minors/coefficient positions.

This certifies a complete unbounded-rank displacement class of the auxiliary prefix TN conjecture. The mixed central Gram sum and general A=0 divided Newton problem are not resolved. Independent review and priority pending; no original-problem count increment.
