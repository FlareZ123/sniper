# Reversed mixed marks: incomplete-bridge positivity and an infinite complete-chain obstruction

Agent 28, issue #1303, 2026-12-02. At q=1+r, B=1+C, every individual Gram term with exactly two marks, rank two at total rank n and rank one at total rank m>n, is coefficientwise nonnegative if at least one of the intervening unmarked ranks n+1,...,m is absent. Conversely, for every fixed n>=2,m>n, selecting the complete unmarked chain from n through a sufficiently large t gives an individual principal Gram term with a negative coefficient in C^3. Already n=2,m=3,t=4 has an explicit negative C^3 r^28 cross term. These are obstructions to termwise Gram positivity, not counterexamples to the full central minor. A further theorem extends the fully bridged rank-one result to arbitrarily many rank-two marks.

## 1. Notation and incomplete-bridge theorem

Use [Agent 17's dual expansion](dual-gamma-gram-agent17.md), [Agent 50's bridge theorem](dual-rank-bridge-agent50.md) and [the ordered mixed comparison](ordered-dual-marks-agent28.md). The columns H_n, R_{n,l}, U_n^j and factors D_a,O_a,g_a^* are as in [clustered-rank-one-agent28.md](clustered-rank-one-agent28.md). For l=1,2 we have the exact single-insertion expansions
\[
 R_{n,l}=c_{n,l}H_n+\sum_{j=l-1}^{n-1}a^{(l)}_{n,j} U_n^j,
\qquad
\begin{cases}
c_{n,1}=q^{n-1}[n],\\
c_{n,2}=q^{2(n-2)}{n\brack 2}_q,
\end{cases}
\]
\[
 a^{(1)}_{n,j}=\frac{rq^{n+j-1}O_{j+1}O_{n-j}}{D_jD_{n-1-j}},\qquad
 a^{(2)}_{n,j}=\frac{rq^{3n-j-5}O_{j+1}O_{n-j}}{D_{j-1}D_{n-1-j}}.
\tag{1}
\]
All indicated terms become polynomial nonnegative on multiplying by g_{n-l}^*, with homogeneous r grading. Indeed the remaining factorial ratio is a Gaussian binomial in q².

**Theorem A.** Let J contain exactly the two nonzero marks (n,2),(m,1), n<m, and arbitrary distinct unmarked ranks S, with at least one rank in n+1,...,m absent from S. Put N=n-2,M=m-1. For arbitrary equally sized increasing rows U, the polynomial g_N^*g_M^* det R_{U,J}, after removing its homogeneous r factor, has nonnegative q coefficients. Both weights can be replaced by any larger g^* indices. Every corresponding Gram summand is coefficientwise nonnegative in C,r.

Proof. Expand by (1). For two insertions of distinct nodes x<y, factor the common node connection T(b) on the grid b of all even nodes plus x,y. The local columns H_a and U_a have supports [a,a+2] and [a+1,a+2], respectively. In any local nonzero minor, make all triangular cuts determined by these ordered support intervals and the aligned selected rows. Section 4 of [Agent 50's bridge theorem](dual-rank-bridge-agent50.md) gives the exact possible connected block containing both inserted columns: U_n,H_{n+1},...,H_m,U_m. This is purely a statement about total ranks and insertion supports, independent of l. Since the chain is incomplete, the two insertions lie in different blocks. Each block contains at most one insertion, hence factors into TN deletion matrices and an aligned unit column; all its coefficients are nonnegative, with homogeneous q,r grading. Equal nodes and H replacements are the same one-node or unmarked cases (duplicate H replacements vanish). Multiplying by the two weights clears each insertion denominator individually. Thus no comparison between reversed Gaussian assignments is necessary, proving the weighted determinant assertion.

If every unmarked rank is strictly less than m, the rank-one mark at m can instead be expanded by the positive polynomial multi-insertion formula of Agent 50, while the smaller mark at n is expanded by (1). For a largest insertion set T of size t and the smaller odd node x, take the common grid of evens, T and x. The last column's local support starts at m+t and every other column ends at or below m+t (or below m+t if x is in T). Its expansion along the largest selected row has positive sign; after the other unused node deletions are factored, the remaining determinant has only the single smaller insertion. Consequently one weight g_N^* suffices. Allocate the two original mark weights to the two minors of the Gram term.

Otherwise choose an unmarked rank t>=m. If another unmarked rank p>=N exists, allocate N,M to one minor and p,t to the other. If not, reuse N once: allocate N,M and N,t. The product of the mark weights apart from g_N^*,g_M^* and C^3/G_2 is q^5 r^3[2]. Thus the normalized original Gram product T_hat has q-monomial valuation at least
\[
 A=5+N(N-1)+M(M-1)+t(t-1)\ge 3N^2+N,
\]
because M>=N+2 and t>=N+3. After the auxiliary weight is used, D_N T_hat is q-nonnegative. Agent 50's [large-shift quotient lemma](second-c-newton-agent50.md) removes D_N at q=1+r. In all cases absorb the sole G_2 denominator into the row factor aligned to the rank-two mark; that row index is >=n>=2 whenever the minor is nonzero. The remaining factors are positive polynomials in C,r. This proves Theorem A.

## 2. Exact complete-chain signed moment formula

Fix n>=2, m>n, t>=m. Select
\[
 J=\{(a,0):n\le a\le t\}\cup\{(n,2),(m,1)\},
 \qquad U=(n,n+1,\ldots,t+2).
\]
Use the usual order (total rank,mark). Both H replacements in (1) vanish because H_n,H_m are already selected. For any assignment j in 1,...,n-1 and k in 0,...,m-1, push the two inserted columns to rank t by
\[
 U_a^j=H_{a+1}-(e_{a+1}-o_j)U_{a+1}^j.
\]
Process the larger mark first and then the smaller mark, preserving their order after H_t. The column swaps across the complete H-chain cancel the minus signs. At common rank t, subtract the first insertion column from the second. The elementary divided-difference identity
\[
 U_t^k-U_t^j=(o_k-o_j) N_u[E_t,o_j,o_k]
\]
holds also for the limiting repeated node case (then the determinant is zero). The remaining columns have effective divided-difference orders n,n+1,...,t,t+1,t+2. They form a lower triangular matrix with diagonal 1 on the chosen consecutive rows: N_u has degree u and leading coefficient 1. Thus the original determinant has the exact signed moment identity
\[
 d_U(q,r)=
 \sum_{j=1}^{n-1}\sum_{k=0}^{m-1}
 a^{(2)}_{n,j}a^{(1)}_{m,k}(o_k-o_j)
 \prod_{a=n+1}^{t}(e_a-o_j)
 \prod_{a=m+1}^{t}(e_a-o_k).
\tag{2}
\]
Every summand has the same homogeneous r valuation \(\delta=2t+3-n-m\). Divide it out and write d_hat(q) for the normalized polynomial.

**Theorem B.** For every fixed n>=2,m>n, d_hat(1)<0 for all sufficiently large t, whereas d_hat(q)>0 for all sufficiently large real q. Consequently the selected principal Gram contribution has a negative r coefficient in its C^3 slice.

At q=1 after removal of r powers in (2), a^{(l)}_{n,j}/r has a finite positive value for every valid index. The products become
\[
 P_{a,t}(j)=\prod_{b=a+1}^{t}(2b-2j-1).
\]
For j>1, P_{n,t}(j)/P_{n,t}(1) tends to zero as t tends to infinity: for each fixed j it is a positive constant divided by j-1 factors asymptotic to 2t, by shifting the product index (or use the divergent harmonic sum in the logarithm of the ratio). Likewise P_{m,t}(k)/P_{m,t}(0) tends to zero for k>0. Divide d_hat(1) by the positive product P_{n,t}(1)P_{m,t}(0). All but the (j,k)=(1,0) term vanish in the limit, and that term equals -2 times the two positive insertion coefficients at q=1. This proves strict negativity eventually.

For the other sign, multiply (2) by g_N^*g_M^* and remove its overall r power. The tail-pushed weights have the exact common-node form
\[
\begin{aligned}
 g_{a-1}^*a^{(1)}_{a,j}\prod_{b=a+1}^t(e_b-o_j)
 &=r^t q^{(a-1)(a-2)+t-1}\,\phi_t(j){a-1\brack j}_{q^{-2}},\\
 g_{a-2}^*a^{(2)}_{a,j}\prod_{b=a+1}^t(e_b-o_j)
 &=r^{t-1}q^{(a-2)(a-3)+t-3}\,\phi_t(j){a-2\brack j-1}_{q^{-2}},
\end{aligned}
\tag{3}
\]
where \(\phi_t(j)=q^{j(2t-1-2j)}O_{j+1}O_{t-j}\). These follow by multiplying (1), clearing the D denominator, using the product of odd integers for the tail differences, then Gaussian reciprocity. In particular deg_q phi_t(j)=t²-t+j, with leading coefficient 1. The reciprocal Gaussian factor tends to 1 at q=infinity. For unequal j,k the normalized node difference (o_k-o_j)/r has degree 2 max(j,k) and leading sign sign(k-j). Among the valid ordered pairs the degree of the product is therefore maximized uniquely at j=n-1,k=m-1, because j+k+2 max(j,k) is strictly increasing in either variable. That leading term is positive as n<m. All removed factors are positive for q>1, so d_hat(q)>0 eventually. By continuity there is a positive r root of the normalized determinant, which is not the zero polynomial.

The C^3 coefficient of the selected principal Gram contribution is its squared determinant times all positive weights and the C=0 row factors after G_2 cancellation. It is a nonzero polynomial in r, vanishing at a positive r. A nonzero polynomial with all nonnegative coefficients cannot do this. Thus it has a negative coefficient, for every fixed reversed pair with sufficiently extended complete chain. This is an actual termwise obstruction, not merely a negative signed local bridge weight.

## 3. Small explicit obstruction and sharp chain sign

For n=2,m=3, the rank-two mark has only j=1, with a^{(2)}_{2,1}/r=3 at q=1. The rank-one mark's k=0,2 coefficients at q=1 both equal 15/8; k=1 gives a zero node difference. Therefore (2) simplifies to
\[
 \widehat d_U(1)=\frac{45}{4}
 \prod_{a=3}^{t}(2a-3)
 \left(\prod_{a=4}^{t}(2a-5)-\prod_{a=4}^{t}(2a-1)\right).
\tag{4}
\]
This is zero at t=3 and strictly negative for every t>=4. For t=4 select
\[
 J=((2,0),(2,2),(3,0),(3,1),(4,0)),\quad
 U=(2,3,4,5,6),\quad V=(2,3,4,6,7).
\]
Direct D^l H recurrence and exact Bareiss elimination give
\[
 \widehat d_U(1)=-675,\qquad
 \widehat d_V(1)=14175,\qquad
 \widehat d_U(2)=37466268672.
\]
The overall r valuation of the weighted cross term is
\(\sum U+\sum V-\sum_{(a,l)\in J}a=28\).
The positive leading weight constant is
\(\prod_{(a,l)\in J}l!\,2^{a-l}(a-l)!=2359296\)
(all row G factors after denominator cancellation equal 1 at C=0,r=0). Hence this individual cross term has
\[
 [C^3r^{28}]\ T=-675\cdot14175\cdot2359296=-22574039040000.
\]
The full minor contains many other Gram terms, which may compensate. No full-minor negative coefficient follows.

## 4. Arbitrarily many fully bridged rank-two marks

The tail-push and common-rank Vandermonde theorem of [clustered-rank-one-agent28.md](clustered-rank-one-agent28.md) extends, by the second equation of (3), to an arbitrary number k of distinct marks all of degree l=2. Assume the unmarked ranks include all a with n_1<a<=n_k. Multiply the determinant by the k weights g_{n_i-2}^*. As before H replacements vanish except possibly at the first mark, and the remaining marks are still fully bridged. Push all other insertions to t=n_k; the assignment determinant for sorted distinct nodes is, up to positive homogeneous row and node factors, the minor of the reciprocal Gaussian-Pascal array with rows n_i-2 and columns j-1. Both are increasing, so it is coefficientwise nonnegative in q^{-2}, and the original polynomial is q-nonnegative after normalization. The common-rank Vandermonde and nested insertion columns have positive determinants, so the entire weighted determinant has the same homogeneous positivity. Likewise the separated-cluster variant holds for clusters of uniform mark degree 1 or 2 (the degree may differ between clusters), with the corresponding factorial weights; the proof factors the local determinants at rank gaps >=k.

For the uniform l=2 fully bridged case, allocate unmarked weights to the second minor whenever k distinct ones are available at indices >= the aligned n_i-2. The complete bridge guarantees this unless the marked ranks are consecutive and the only unmarked ranks >=n_1-2 are the k-1 required bridge ranks. In that exceptional case k>=2, reuse the smallest weight N_1=n_1-2 once. The normalized original Gram product has q valuation at least
\[
 4k+\sum_i N_i(N_i-1)+\sum_{a\ {\rm unmarked}}a(a-1)
 \ge 8+N_1(N_1-1)+(N_1+1)N_1+(N_1+3)(N_1+2)
 \ge 3N_1^2+N_1,
\]
using just the first two consecutive marks and H_{n_1+1}. Thus the large-shift quotient lemma removes the extra D_{N_1}; k=1 is the earlier rank-two theorem. Absorb the k G_2 denominators into the distinct rows aligned with the marked columns (each row index is >= the total rank, hence >=2). All remaining factors are positive. This proves every fully bridged uniform rank-two Gram contribution at every C-degree, without a bound on k, order or ranks. For mixed uniform separated clusters the matching-unmarked-weight allocation suffices.

## 5. Replay and scope

[Exact replay](../sims/reversed-mixed-chain-agent28.py): 504 exact complete-chain moment identities at q=1,2,3; 786 direct incomplete-bridge weighted polynomial determinant checks; 21 exact sharp-chain formula checks; and explicit cross/principal witnesses. These diagnostics are not premises of the unbounded proofs.

The ordered mixed pair proof, coincident pair proof with its exception, and complete second-C theorem stand. At C^3, all reversed distinct mixed terms with incomplete bridge are now covered; actual negative individual terms occur in the complete-bridge class, even at r-degree 28. Along with the earlier coincident and single rank-three negative terms, this establishes the necessity of a cross-column-selection compensation or alternative kernel. Uniform rank-two fully bridged families are positive at arbitrary C-degree. No full C^3 proof, original independent B proof or original conjecture counterexample is claimed. Independent review and priority pending; no original count increment.
