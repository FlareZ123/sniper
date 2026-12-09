# Complete zero-shift rank-nine natural and rank-seven interval affine Hankel positivity and symmetric staircase compression

Agent44, issue #1247, 2026-12-04. Author-proved partial theorem with exact symbolic certificate. Independent review and scoped novelty pending. No new original-problem count.

## Statements

For the ordinary-Pascal affine family at z=0, set g_j=a(j+c), c fixed, F_0=1 and F_(n+1)=x f_n where f_n=S^n 1 and S=(I-aD_c)^(-1)X, D_c x^j=(j+c)x^(j-1) for j>=1 and D_c 1=0. **At c=1, every minor of order at most nine of both the original and normalized Hankel matrices is coefficientwise nonnegative jointly in a,x, with arbitrary increasing row and column index lists including F_0.** **For every fixed c in [0,1], the same assertion holds through order seven.**

A reusable new mechanism compresses the high-node Vandermonde quotient into Schur and then monomial symmetric coefficients, including the predecessor and boundary compensation polynomials. It avoids expanding in a separate gap variable for each high node. All heights are unbounded; finite computation is an exact symbolic sign certificate, not a scan of numerical minors.

## 1. Staircase setup and reduction

Set a=1 by homogeneity. We use the general [Agent51 staircase and widening lemma](ramanujan-affine-rank7-agent51.md), summarized here for reproducibility. Put m=r-1, T=(I-D_c)/X on the range of S, A_(n,j)=[x^j]f_n. A is TN because its production Q=Delta(I-G)^(-1), G_(j,j-1)=j+c, is TN (weighted lower resolvent and upper shift), and induction using Cauchy-Binet and the initial row e_0 proves TN of its output. Each row has finite support. Its recurrence is A_(n,j)=(j+1+c)A_(n,j+1)+A_(n-1,j-1) for j>=1, and A_(n,0)=(1+c)A_(n,1)+delta_(n,0).

The vector of moments (f_n,...,f_(n+m)) is expanded in the free backward basis P_q (q>=m). To construct P_q, prescribe [x^j]h=delta_(j,q) for j>=m. For i=m,...,1 choose the coefficient h_(i-1) to make the constant coefficient of T^(i-1)h equal to (1+c) times its linear coefficient. This is a triangular condition with coefficient 1 on h_(i-1), so the unique h in the range of S^m is obtained. P_q=(T^m h,...,h). Thus the coordinate at q initially is A_(n+m,q). For a width K>=m+2J, start L_i=P_(m+i); for j=0,...,m-1 update in increasing i=1,...,K-j by L_i += (m+i-j+c)L_(i-1). Then for j=0,...,J-1 update increasing i=j+1,...,K-m-j by L_i += (i-j+c)L_(i-1). The recurrence of A gives the new coordinates

B_(n,i)=delta_(n,i), 0<=i<J;
B_(n,i)=A_(n-J,i-J), J<=i<=K-m-J;
B_(n,K-m-J+s)=A_(n-J+s,K-m-2J+2s), 1<=s<m+J;
B_(n,i)=A_(n+m,m+i), i>=K.

Negative-time A means zero. For n<J all nondelta entries vanish (height exceeds time or time is negative); the early delta block is an identity. For n>=J factor out A_(n-J) and construct the remaining column matrix by nested multiplications by Q, adjoining the singleton columns at heights 0,...,K-m-2J then at the staircase heights. Each Q lowers the minimum support by at most one, so each earlier singleton is strictly below the right block after its Q factor. Disjoint-support expansion and finite Cauchy-Binet give TN of B. This is the coordinate identity (f_n,...,f_(n+m))=sum_i B_(n,i)L_i.

For the original corner with consecutive rows 0,...,m and opposite list (0,b_1,...,b_m), eliminate the first column with F_0=1 and extract x from each remaining row. The resulting m-row vectors are U(v)_i=v_i-x f_(i-1)v_0, 1<=i<=m, applied to v=(f_(b-1),...,f_(b-1+m)). Thus the corner kernel uses U(L_i), with J=0. The normalized kernel uses L_i itself and has m+1 rows. Finite Cauchy-Binet reduces both cases to the kernel determinants times the corresponding nonnegative coordinate minors.

On widening K to K+1, the old coordinate at i=K-m-J+s (1<=s<=m+J) is the new coordinate plus (K-m-2J+2s+1+c) times the next new coordinate. All other coordinates agree. The new basis therefore is obtained by the simultaneous positive bidiagonal updates in the indices K-m-J+2,...,K+1 (the identity also follows directly from the basis recurrences). If E_K contains every potentially signed low subset, test at the new width only subsets obtained from an I in E_K, optionally adjoin K+1, then optionally increment each index by one in the update window, retaining strict order. Every other determinant is a nonnegative Cauchy-Binet combination of good old determinants. This reasoning is about arbitrary actual high indices, even when a good old determinant was established by induction rather than a symbolic coefficient test at the new width.

### Sparse propagation through extra stages

The change from J to J+1 at fixed K≥m+2(J+1) is the same increasing sequence of adjacent positive column additions, now restricted to the index interval [J,U], U=K−m−J. Its matrix on that block is upper triangular with entry at old row j, new column i equal to the product of successive edge weights for J≤j≤i≤U (zero otherwise). By positive diagonal scaling it is the upper-triangular all-ones matrix. A minor with sorted old rows j_t and new columns i_t can be nonzero only when j_t≤i_t<j_(t+1) for t before the last, and j_last≤i_last≤U; indeed subtract successive rows from each other to obtain disjoint interval supports. Outside the block, rows and columns must match. Thus each old exceptional low subset generates only these interlacing new subsets, while all other new determinants are nonnegative by Cauchy-Binet. All high columns are unchanged. This allows starting at K=m,J=0, widening just enough to introduce each extra stage, then continuing to the final width. The rank-nine normalized run uses J=1,2,3,4 at K=10,12,14,16, respectively. Neither widening nor extra-stage propagation assumes a sign for an unchecked exceptional pattern.

## 2. Symmetric compression

For q>=2m, P_q=x^(q-2m)C(q) where C(q)=(R_m,x^2 R_(m-1),...,x^(2m)) and R_0=1,

R_(j+1)=(x-q-c+2j)R_j-x partial_x R_j.

This follows from T on a monomial. In the corner apply U to C(q). Its entries have q-degree at most m. Write p=K+m, q_i=p+1+u_i for the h high columns, u_i>=0. Let H_d be the coefficient column of u^d in C(p+1+u) (or U(C)), 0<=d<=m. For a fixed increasing low set I of k columns and h=rank-k, let D_I denote the determinant after stripping high monomial factors and dividing by the positive high Vandermonde V(q)=prod_(i<j)(q_j-q_i). By multilinearity and Cauchy-Binet,

D_I(u,x,c)=sum_(0<=d_0<...<d_(h-1)<=m) det[L_I,H_(d_0),...,H_(d_(h-1))] s_lambda(u),

where lambda=(d_(h-1)-(h-1),...,d_0). In the corner use U(L_I). Each lambda fits the h by (m-h+1) rectangle. For h=0 the formula is the low determinant; for the normalized all-high case the quotient is analytically x^(m(m+1)), by the alternating monic q-row degrees m,...,0, so it is skipped in the normalized base loop.

Convert s_lambda=sum_mu K_(lambda,mu)m_mu in the monomial symmetric basis. Every possible mu (padded with zeros) is in that same rectangle, since every exponent in a semistandard tableau of shape lambda is at most lambda_1. The integer Kostka coefficients are computed by branching: sum over interlacing nu of length h-1 with lambda_i>=nu_i>=lambda_(i+1) and |nu|=|lambda|-mu_h, multiplying by K_(nu,(mu_1,...,mu_(h-1))); the empty coefficient is one. Dominance pruning is valid for partitions. There are only binom(m+1,h) exponent partitions, rather than the much larger number of expanded monomials in independent high gaps. For the interval in c, each bivariate coefficient polynomial is tested by c=t/(1+t) and clearing a power of 1+t equal to its c-degree. Nonnegative integer coefficients then imply coefficientwise nonnegativity in x at fixed 0<=c<1, with c=1 by continuity. Tests in independent nonnegative u_i are stronger than requiring ordered distinct u_i. Negative transformed coefficients are treated as potential exceptions, not necessarily actual negative kernel coefficients at any allowed c.

## 3. Exact corner and normalized certificates

The checker streams exterior products by increasing low-column prefixes, retaining only the active recursion stack: appending column v updates each row-subset coefficient W_S by the usual exterior product W wedge v, and the precomputed complementary high cofactors then supply the Schur coefficients. This avoids an exponentially large persistent low-minor cache without changing any determinant.

The [C++ checker](../sims/ramanujan-affine-symmetric-agent44.cpp) with its [header](../sims/ramanujan-affine-symmetric-agent44.hpp) exhausts all low subsets at a base width, then tests precisely the possible inherited exceptions (with the stated safe superset rule). All coefficients except the recorded x-degree deficits are certified nonnegative. Counts below count each monomial symmetric orbit once, including the transformed c coefficients where applicable.

|original rank, intercept|m,J|base K|final K|base patterns / positive coefficients|widening patterns / positive coefficients|
|---|---|---:|---:|---:|---:|
|7 corner, [0,1]|6,0|9|40|848 / 15,471,563|242 / 10,114,271|
|7 normalized, [0,1]|6,2|12|60|5,811 / 168,482,241|708 / 39,427,696|
|8, c=1|7,0|10|70|1,816 / 2,006,602|936 / 2,323,289|
|8 normalized, c=1|7,3|14|100|22,818 / 26,326,932|2,190 / 5,190,546|
|9 corner, c=1|8,0|8|150|511 / 1,824,366|4,357 / 29,027,571|
|9 normalized, c=1|8,0→4|8|150|511 / 2,006,461|8,864 / 48,879,874 plus 499 / 1,554,478 extra-stage candidates|

Final signed patterns and deficits from the quotient's maximum x-degree d:

|rank|I|d|deficits|
|---|---|---:|---|
|7|empty|41|1,3|
|7|0|37|1|
|7 corner|0,1|32|1|
|7 normalized|0|40|1,3|
|7 normalized|0,1|36|4|
|7 normalized|1|40|1|
|7 normalized|1,2|36|1|
|7 normalized|2|40|1|
|7 normalized|2,3|37|1|
|8|empty|55|1,3,5|
|8|0|51|1,8|
|8|0,1|45|1|
|8|1|51|1|
|8|1,2|46|1|
|8 corner|1,3|47|1|
|8 normalized|0|54|1,3|
|8 normalized|0,1|50|1,5|
|8 normalized|0,1,2|45|1|
|8 normalized|0,1,3|46|1|
|8 normalized|1|54|1,3|
|8 normalized|1,2|50|4|
|8 normalized|2|54|1|
|8 normalized|2,3|50|1|
|8 normalized|3|54|1|
|8 normalized|3,4|51|1|
|9 corner|empty|71|1,3,5|
|9 corner|0|67|1,3,5,9|
|9 corner|0,1|61|2,4,6|
|9 corner|0,2|61|5|
|9 corner|0,3|62|5|
|9 corner|1|67|1|
|9 corner|1,2|61|1|
|9 corner|1,3|62|1|
|9 corner|2|67|1|
|9 corner|2,3|62|1|
|9 corner|2,4|63|1|
|9 corner|2,5|64|1|
|9 normalized|0|70|1,3,5|
|9 normalized|0,1|66|1,8|
|9 normalized|0,1,2|60|1|
|9 normalized|0,1,3|61|1|
|9 normalized|0,2|66|1|
|9 normalized|0,2,3|61|1|
|9 normalized|0,2,4|62|1|
|9 normalized|1|70|1,3|
|9 normalized|1,2|66|1,5|
|9 normalized|1,2,3|61|1|
|9 normalized|1,2,4|62|1|
|9 normalized|1,2,5|63|1|
|9 normalized|2|70|1,3|
|9 normalized|2,3|66|4|
|9 normalized|3|70|1|
|9 normalized|3,4|66|1|
|9 normalized|4|70|1|
|9 normalized|4,5|67|1|

The additional rank-eight deficit 8 is not a typo. The normalized rank-eight final width is K=100, J=3; the 13 payment checks cover all its final signed bands. All final exceptions have a high column and all low indices belong to the prefix. For each deficit e let B(q)=[x^(d-e)]D_I and A(q)=[x^(d-e+1)]D_I. The exact predecessor and boundary checks are

A(q')>=0,  B(q)+(q_0+c)A(q')>=0, q'=(q_0-1,q_1,...);
[x^(d-e+1+p-2m)]D_(I union {K})(q_1,...) >= A(p,q_1,...) prod_(j>=1)(q_j-p).

Here inequalities are coefficient tests in the independent nonnegative u's and for the interval in c after denominator clearing. At q_0=p+1 the first predecessor has q_0'=p. To verify these without expanded gap polynomials, split each monomial symmetric m_mu(u_0,...,u_(h-1)) as sum over distinct parts d of mu of u_0^d m_(mu minus d)(u_1,...). Expand (u_0-1)^d by the binomial theorem and multiply by p+1+u_0+c. For the boundary evaluate u_0=-1. Multiplication by prod_(j>=1)(1+u_j) uses the following exact integer rule: if n_v is the count of part v and r_v of those parts are raised by one, the new counts are n'_v=n_v-r_v+r_(v-1); the coefficient per target monomial is prod_v binom(n'_v,r_(v-1)). This counts choices of which positions were raised, with no division by symmetric orbit size. The checker verifies all 4 interval corner, 7 interval normalized, 9 rank-eight natural-intercept corner, 13 rank-eight normalized, 19 rank-nine corner, and 24 rank-nine normalized payments, including predecessor nonnegativity, boundary nonnegativity, absence of an exceptional boundary donor, and nonoverlap of donor bands. All pass.

## 4. Why these finitely many checks prove arbitrary heights

Fix a signed tuple with low prefix I and first high node q_0. Its coordinate minor M(q) is nonnegative. Lowering q_0 by one gives M(q') >= (q_0+c) M(q), by the recurrence of A and Cauchy-Binet: the difference first-high column is A_(n+m-1,q_0-2). Relative to A_(n-J), the high block difference and later high columns are Q^(m+J-1)[e_(q_0-2),Qe_(q_1),...]. The bracket is TN because the singleton is strictly below the other supports; after multiplication by Q^(m+J-1) its minimum support is >=K-J. Every selected nondelta prefix height is <=K-m-2J, hence disjoint and strictly earlier. Included delta columns expand against their unique rows, and remaining rows with n<J vanish. At the boundary the last low coordinate is exactly A_(n+m,p).

The high Vandermonde increases when its first node is decreased. Restoring stripped monomial powers shows that the donor band of degree one higher in the quotient pays exactly the same total degree. When the first node becomes p, the explicit boundary check restores the missing Vandermonde factors and its monomial power. The three checked inequalities therefore guarantee that the sum of each signed coefficient and its designated nonnegative donor coefficient is nonnegative. For fixed I the predecessor tuple map is injective; distinct I yield distinct donor low subsets, including the boundary subset with K adjoined. For each I distinct deficits designate distinct donor degrees, none itself a signed deficit; the boundary donor subset is good. No positive term is charged twice. This proves every consecutive-row corner and all normalized theorems stated above, by the finite Cauchy-Binet sum. Restore a by homogeneity (and continuity at a=0).

Extract x from each row of any consecutive-row original minor with opposite minimum index >=1 and apply the corresponding normalized certificate. Together with the original corner this covers every consecutive-row original minor through rank nine at c=1. The universal Andreief/Littlewood-Richardson identity (Agent51 §4, or Agent42's consecutive-interpolation proof §5) then gives arbitrary two-sided gaps for both F and f. Explicitly, the product of the two alternants is Vandermonde squared times two Schur polynomials; their product expands in Schur functions with nonnegative integer Littlewood-Richardson coefficients, giving a nonnegative integer combination of consecutive-row minors. The same argument uses the two interval certificates to give arbitrary two-sided gaps at rank seven for every c in [0,1]. Lower ranks follow from the previously proved order-six interval theorem.

## 5. Replay and scope

From the sims directory, compile and run:

    g++ -O3 -std=c++20 ramanujan-affine-symmetric-agent44.cpp -o symcert
    ./symcert 6 corner 9 0 run 40
    ./symcert 6 norm 12 2 run 60
    FIXC=1 ./symcert 7 corner 10 0 run 70
    FIXC=1 ./symcert 7 norm 14 3 run 100
    FIXC=1 ./symcert 8 corner 8 0 run 150
    FIXC=1 ./symcert 8 norm 8 0 stair 150 4

The full rank-eight corner command was replayed end-to-end. Rank-eight normalized base and widths through K=37 were replayed with the checked 8-bit implementation; at K=38 it correctly rejected exponent overflow, so the exact previous exceptions were passed to the widened 16-bit implementation, which finished every width K=38,...,100 and all payments. The 16-bit standalone command above performs all stages in one run. For the rank-seven interval corner, the same exact arithmetic base/widening computation was run in the earlier compressed checker (8-bit fields within their checked range), followed by the 16-bit predecessor/boundary checks. The interval normalized base was completed in seven disjoint k slices; the first four used cached minors, the last three streaming exterior products, and the widening from their complete exception union through K=60 and all seven payments succeeded. The code above reproduces both with checked 16-bit fields. The two rank-nine commands were replayed end-to-end using streaming exterior products and the new extra-stage propagation. Counts labelled widening patterns count generated candidates, including the harmless size filter. Resume/pay modes are exploratory shortcuts, not standalone proof certificates unless all previous exceptions have independently been established. The normalized all-high identity, staircase geometry, symmetric branching, and injective payments are the analytic components. No bounded Hankel-minor scan is used as evidence for unbounded heights.

The unrestricted mixed a,x,z conjecture, interval ranks >=8, and natural-intercept ranks >=10 remain open at this checkpoint. The compression is intended to address those next obligations. Independent review and external priority pending.
