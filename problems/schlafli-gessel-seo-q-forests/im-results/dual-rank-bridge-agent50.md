# Arbitrary largest dual rank and two-mark bridge compensation

Agent 50, 2026-12-02, issue #1303. This extends [complete first-C positivity](first-c-newton-agent50.md) to arbitrary largest marked rank and a large, explicitly characterized class of second-C terms. **Follow-up:** [complete second-C positivity](second-c-newton-agent50.md) now closes the sparse residual using large-shift quotient positivity. The intermediate claims below record the bridge reduction used in that proof. Independent review and wider priority pending.

## 1. Statement

Use the dual Gram expansion of [Agent 17](dual-gamma-gram-agent17.md), equations (3)--(4), \(q=1+r\), \(B=1+C\), \(H_n=R_{:,0,n}\). Write \(R_{n,l}=R_{:,l,n-l}\), total rank n, and \(g_t^*=g_t(q^2)\). All rank columns are ordered by (n,l).

**Theorem A (arbitrary largest mark).** For every \(0\le l\le n\), the array \([H_S,R_{n,l}]\) is polynomial TN in r when the distinct unmarked ranks S are increasing and \(\max S\le n\), with the marked column last. Thus every dual Gram term using just one nonzero dual rank, at a largest total rank, is polynomial nonnegative in C,r after absorbing its G denominator into the row factors of L.

**Theorem B (rank two).** For l=2, all one-mark minors, even with arbitrarily interspersed unmarked ranks, become polynomial nonnegative on multiplication by \(g_t^*\) for \(t\ge n-2\). Consequently every dual Gram term containing one l=2 mark and otherwise only l=0 ranks is polynomial nonnegative in C,r (without a largest-rank restriction).

**Theorem C (two rank-one marks).** For \(1\le n<m\), all minors containing \(R_{n,1},R_{m,1}\) and arbitrary distinct unmarked ranks, in the common rank order, become polynomial nonnegative on multiplication by \(g_{n-1}^*g_{m-1}^*\). Both weights can be replaced by any \(g_p^*,g_s^*\) with \(p\ge n-1,s\ge m-1\). If m is strictly larger than all unmarked ranks, one weight \(g_{n-1}^*\) suffices. Hence every second-C dual Gram term is polynomial nonnegative except possibly the following precise class: two rank-one marks at n<m, exactly one unmarked rank t>=m, and every other unmarked rank <=n-2. (Some of those terms also factor by disjoint support; no counterexample to their positivity is claimed.) This is a reduction of the remaining layer to a sparse rank configuration, not a finite-degree scan.

## 2. A positive divided-difference path formula for every l

Let \(N_u(X)=\prod_{i<u}(X-q^i)\), \(E_n=(1,q^2,\ldots,q^{2n})\). From Agent 17 equation (3), multiplication by D on the row functions is exactly scaling \(f(X)\mapsto f(qX)\), since
\[
 N_u(qX)=q^u N_u(X)+q^{u-1}(q^u-1)N_{u-1}(X).
\]
Using \(D_q N_u=[u]_qN_{u-1}\), scaling of divided differences and k=n-l gives the functional formula
\[
 R_{u,l,k}=\frac{q^{lk}}{[l]_q!}(D_q^l N_u)[q^l,q^{l+2},\ldots,q^{l+2k}].
\tag{1}
\]
Indeed \(D^l H\) is the corresponding divided difference of \(N_{u-l}(q^lX)\). The falling q-factorial in \(D_q^l N_u\), divided by [l]!, is the Gaussian binomial in (3). For u<l both sides vanish. Ordinary divided differences give \(D_q^l f(x)=[l]_q! f[x,qx,\ldots,q^l x]\): the l=1 formula is the definition and the difference of two shifted l-node lists appends their missing end nodes and multiplies by \((q^{l+1}-1)x\). Induction proves the claim.

The following exact chain rule holds for \(a_i=q^i\), \(x_j=q^{l+2j}\):
\[
 (x\mapsto f[a_0x,\ldots,a_lx])[x_0,\ldots,x_k]
 =\sum_{0=j_0\le j_1\le\cdots\le j_{l+1}=k}
 \left(\prod_{i=0}^l a_i^{j_{i+1}-j_i}\right)
 f[a_0x_{j_0},\ldots,a_0x_{j_1},
      a_1x_{j_1},\ldots,a_lx_{j_{l+1}}].
\tag{2}
\]
A concise proof applies the ordinary divided-difference product rule to the resolvent \(f(X)=(z-X)^{-1}\): its divided difference is \(\prod (z-X_i)^{-1}\), and a dth divided difference of \((z-a_i x)^{-1}\) is \(a_i^d/\prod (z-a_ix_j)\). Expand in \(z^{-1}\) to prove the polynomial identity for every f. Product-rule iteration follows by telescoping the first difference and induction; no analytic convergence is needed.

Combining (1)--(2), \(R_{n,l}\) is a positive sum of columns \(N_u[S]\) over paths of n steps, l of length 1 and k of length 2, starting at exponent l and ending at exponent 2n. The nodes in S are the q powers at the n+1 path positions. Each path weight is \(q^{lk+\sum i\,d_i}\), where \(d_i\) is the number of length-two steps after i length-one steps. In particular S is strictly increasing and contained in the original power-node list; its a-th exponent is \(2a+l-i_a\ge2a\).

For each such S, the missing nodes of E_n can be paired increasingly with the new odd nodes in S, each new node strictly larger than its paired missing node: sorted S componentwise dominates E_n, so its prefix count at every threshold is no larger, and canceling common nodes preserves this inequality. Let pairs be \(a_i<b_i\), and T range over subsets of the new nodes. Repeated application of \(f[A,b]-f[A,a]=(b-a)f[A,a,b]\) yields
\[
 f[S]=\sum_{T}\left(\prod_{i:b_i\in T}(b_i-a_i)\right) f[E_n,T].
\tag{3}
\]
The induction replaces one paired a at a time; all not-yet-replaced a's remain in each summand, and all b's are distinct from E_n. The weights in (3) are polynomials with nonnegative r coefficients. This proves an all-l positive polynomial expansion into multi-insertion columns, stronger than the first-C moment expansion for a largest mark.

For a fixed T with t extra nodes, take b to be all evens and T in increasing order. The connection \(T(b)\) is polynomial TN by node deletion, \(H=T(b)J\), with J a product of t lower bidiagonal deletion matrices. Every H column m<=n in J is supported in rows m..m+t. The new column \(N_u[E_n,T]=T(b)e_{n+t}\). Appending the unit column at the end preserves TN: its row must be the largest chosen row in every nonzero minor. Cauchy--Binet and (3) prove Theorem A. For Gram terms, \(G_l\) can be absorbed into any aligned row factor with row index >=n>=l, which must exist in a nonzero marked determinant. The resulting product is polynomial nonnegative in C,r.

## 3. Complete one-mark rank-two theorem

Let \(o_s=q^{2s+1}\) for \(0\le s<n\), \(D_t=\prod_{i=1}^t[2i]\), \(O_t=\prod_{i=1}^t[2i-1]\). For l=2, (1) gives the divided difference of \(f[q^2x',q^3x',q^4x']\) on x'=1,q²,...,q^{2(n−2)}, with prefactor \(q^{2n-4}\). In this functional the only odd node evaluations are \(o_s\), \(1\le s\le n-1\), one from the middle node of the inner triple for each s. Comparing its barycentric coefficient with that of \(f[E_n,o_s]\) gives
\[
 R_{n,2}=cH_n+\sum_{s=1}^{n-1} a^{(2)}_{n,s}U^{(s)}_n,\quad
 c=q^{2(n-2)}{n\brack 2}_q,
\]
\[
 a^{(2)}_{n,s}=
 q^{2n-4}\frac{\prod_{i=0,\ i\ne s,s+1}^{n}(o_s-q^{2i})}{\prod_{i=1,\ i\ne s}^{n-1}(q^{2s}-q^{2i})}
 =r q^{3n-s-5}\frac{O_{s+1}O_{n-s}}{D_{s-1}D_{n-s-1}}.
\tag{4}
\]
The odd-node coefficients cancel exactly, leaving a functional supported on E_n and annihilating degrees below n, so it is a multiple of the H_n functional. The multiple is evaluated on \(X^n\), equivalently on \(N_n\), and (1) or Agent 17's (3) gives c. This is the rank-two counterpart of the previous single-insertion identity; n>=2. The ratio's signs cancel, and factoring each q-power difference gives the displayed exponent and even/odd products.

As proved in [the earlier single-insertion manuscript](marked-node-insertion-agent50.md), one odd insertion U at rank n is polynomial TN alongside all H columns in rank order, using a common deletion and an inserted unit column. Multiplication by \(g_{n-2}^*\) absorbs (4)'s denominator via the Gaussian \({n-2\brack s-1}_{q^2}\). All larger t work because \(g_t^*/g_{n-2}^*\) is polynomial nonnegative. For a one-l=2 Gram term with any higher unmarked rank m>n, allocate \(g_{n-2}^*\) to one determinant and \(g_m^*\) to the other. If there is no higher rank, use Theorem A. The single \(G_2\) denominator is absorbed into a row factor. This proves Theorem B.

## 4. Two insertions: the exact signed bridge block

For two rank-one marks, use the rational single-insertion identities of the previous manuscript:
\[
 R_{n,1}=c_nH_n+\sum_{j=0}^{n-1}a_{n,j}U^{(j)}_n,\quad
 a_{n,j}=r q^{n+j-1}\frac{O_{j+1}O_{n-j}}{D_jD_{n-1-j}}.
\tag{5}
\]
Terms with one or both cH choices are nonnegative after the respective one-mark weight absorption, or zero for duplicate H ranks. If both inserted nodes are equal, the common list contains just one extra node; the deletion matrix is bidiagonal, augmented by the two unit columns at rows n+1,m+1, in their natural order, and is TN.

Otherwise let the two extra nodes be x<y, and take b to contain both and all evens. Factor out \(T(b)\) by Cauchy--Binet. In the remaining local array use \(e_a=q^{2a}\), \(p_a=(e_a-x)_+\), \(v_a=(e_a-y)_+\) where positive part means zero when the exponent is below that of the extra node, otherwise the indicated q difference (always polynomial nonnegative). Set \(v_{-1}=0\). The unmarked column at rank a is
\[
 h_a=e_a^{\rm unit}+(p_a+v_{a-1})e_{a+1}^{\rm unit}+p_av_a e_{a+2}^{\rm unit}.
\tag{6}
\]
Here the notation \(e_b^{\rm unit}\) denotes a unit vector, not the even power node. Formula (6) is the product of the two lower-bidiagonal node deletions (delete y, then x). For the single-insertion column at rank a retaining x, the local vector is \(e_{a+1}^{\rm unit}+v_a e_{a+2}^{\rm unit}\), provided x<e_a. Retaining y gives \(e_{a+1}^{\rm unit}+p_a e_{a+2}^{\rm unit}\), provided y<e_a.

The maximal potential support intervals of H_a and U_a are respectively [a,a+2] and [a+1,a+2], nondecreasing left and right endpoints in rank order. A nonzero minor must have each aligned row in its column's interval, by the sorted matching condition. At a cut between consecutive selected columns, if the last row before the cut is less than the next column's lower endpoint, or the first row after the cut exceeds the preceding column's upper endpoint, the submatrix is block triangular and its determinant factors with positive sign. Use all such cuts. The blocks and cuts depend only on ranks and chosen rows, not which node is retained.

If the two marks lie in different blocks, each block has at most one insertion and is polynomial TN by the single-node deletion argument (factor the unused deletion first). If the two marks lie in the same block, each consecutive pair of columns between the marks must overlap in at least two row indices: the earlier aligned row is at least the later lower endpoint, and the later aligned row at most the earlier upper endpoint. The only possible sequence is
\[
 U_n,H_{n+1},H_{n+2},\ldots,H_m,U_m
\]
with consecutive rows n+1,...,m+2. Indeed U_n to the next H requires rank n+1 and rows n+1,n+2; ordinary consecutive H columns force each next rank and row; the final H_m to U_m requires rows m+1,m+2. Direct U_n to U_m has overlap at most one. A preceding H_n or following H_{m+1} would force the marked aligned row to be different, so there is a cut on each side of precisely this bridge block.

Evaluate that block by tridiagonal continuants. If the smaller mark retains x, the larger y, its diagonal is \(1,p_{n+1}+v_n,\ldots,p_m+v_{m-1},p_m\), upper diagonal all 1, lower diagonal \(v_n,p_{n+1}v_{n+1},\ldots,p_mv_m\). The prefix continuants through H_a are \(\prod_{b=n+1}^a p_b\) by two-term induction. Thus its determinant is
\[
 (y-x)\prod_{a=n+1}^m(e_a-x).
\tag{7}
\]
The factor \(p_m-v_m=y-x\) uses that both inserted nodes are below e_m. The reverse retention order is allowed only if both x,y<e_n. In this case \(p_a+v_{a-1}=v_a+p_{a-1}\) throughout the block; the same calculation with p,v interchanged gives
\[
 -(y-x)\prod_{a=n+1}^m(e_a-y).
\tag{8}
\]
This exactly identifies the sign obstruction. No negative term is claimed to vanish independently. All outside blocks contain only H columns and have the same polynomial-nonnegative minors for both retention orders.

## 5. Polynomial compensation of the bridge

Set \(x=o_j<y=o_k\), \(N=n-1\), \(M=m-1\), \(d=m-n\). If k>=n, the reverse retention is invalid and (7) alone is positive. If k<n, pair the two assignments in (5), using the same common b and the same intermediate row list. Multiply the bridge's weighted sum by \(g_N^*g_M^*\). Factoring (7)--(8) and using
\[
 \prod_{a=n+1}^m(e_a-o_j)
 =r^d q^{(2j+1)d}O_{m-j}/O_{n-j}
\]
shows that the result is the nonnegative prefactor
\[
 (y-x)q^{N(N-1)+M(M-1)+n+j-1+m+k-1+(2j+1)d}
 r^{N+M+2+d} O_{j+1}O_{k+1}O_{m-j}O_{m-k}
\]
times
\[
 {N\brack j}_{q^2}{M\brack k}_{q^2}
 -q^{2(k-j)d}{N\brack k}_{q^2}{M\brack j}_{q^2}.
\tag{9}
\]
This last polynomial is coefficientwise nonnegative in q: put Q=q² and use Gaussian reciprocity to write (9) as \(Q^{j(N-j)+k(M-k)}\) times the ordinary order-two Gaussian-Pascal minor at base \(Q^{-1}\). The Gaussian-Pascal matrix is coefficientwise TN at an indeterminate base (upper-bidiagonal production with diagonal Q^a and superdiagonal 1; simultaneous row-shift induction and Cauchy--Binet). Thus this reciprocal minor is a nonnegative Laurent polynomial; the product is the displayed ordinary polynomial and has no negative coefficients. This avoids inferring polynomial positivity from numerical ordering of rational weights.

For split blocks and equal-node terms, the individual weights \(g_N^*a_{n,j}\), \(g_M^*a_{m,k}\) absorb polynomially as before. In the bridge case pair assignments using (9), multiply the unchanged outside H minors and the corresponding TN minor of T(b), then sum. This proves the two-weight assertion of Theorem C, including arbitrary unmarked ranks/gaps. Ratios of larger g weights to smaller ones are positive polynomials.

## 6. One weight suffices when the larger mark is strictly largest

Assume every unmarked rank is <m. Expand R_n using the rational single-insertion (5), and R_m using the polynomial multi-insertion formula (2)--(3). The term c_nH_n uses Theorem A or is zero for a duplicate H_n. For an insertion x at rank n and T of t extra odds at rank m, take b to contain all evens and the union of {x} and T.

If x is in T, then after factoring T(b), the largest column is the unit at row m+t. All other columns are supported at rows <=m+t−1: H_a has upper bound a+t and the single insertion at n has upper bound n+t. If x is not in T, the largest column is the single-deletion column at rows m+t,m+t+1; all other columns have upper bound m+t (H_a has bound a+t+1 and U_n bound n+t+1). In either case the last column must use the largest chosen row in every nonzero minor; expand along it. The remaining matrix is TN (one insertion alongside H, factor the other deletions). All weights for R_m are polynomial nonnegative; multiplying by \(g_N^*\) absorbs the rational weights for R_n. This proves the one-weight assertion.

For a two-mark Gram term, the mark weights include \(g_N^*g_M^*\); both \(G_1=1\). If every unmarked rank is <m, each determinant needs only a weight of size at least N, so use these two mark weights separately. Otherwise if there are distinct unmarked ranks p>=N,s>=M, allocate the mark weights to the first determinant and these two unmarked weights to the second. The only configuration not covered is exactly one unmarked rank t>=m with all others <N=n−1. This proves the stated residual reduction. The unmarked and single-rank-two terms have already been proved, including the row factor expansion. No original-solution count increment.

## 7. Exact diagnostics and next obligation

[Rank paths and replacement replay](../sims/largest-dual-rank-agent50.py): 1,332 exact rank path identities, 11,523 node-replacement identities, 216 rank-two insertion identities (q=2,3,5; all l<=n<=7). [Bridge replay](../sims/two-mark-bridge-agent50.py): 2,058 exact tridiagonal bridge determinants and 546 paired weighted identities. These are checks of analytic formulas, not extrapolated minor scans. The full first-C theorem stands. The outstanding second-C terms are the sparse three-high-column configurations in Section 6; unrestricted C, independent B and the original mixed conjecture remain open. Higher l interior single-insertion coefficients can change sign (e.g. l=3 at the first available odd exponent), so one should not infer a general one-insertion proof from l=1,2.
