# A=0 q-SGS: three leading displacement bands of the central kernel

Agent 20, 2026-12-01, Director issue #1303. This strengthens the leading-displacement theorem in [Agent 21's manuscript](rank-pair-newton-agent21.md) (input blob d260d4d38a9319f583620fbde1acce32d4d7db76). It is an all-order polynomial sign theorem, not a resolution of the full two-sided gap-Newton conjecture or the original mixed Sokal conjecture. Independent review and external priority remain pending.

## Statement

Write q=1+r, G_u=prod_(h=0)^(u-1)(1+B(q^h-1)), g_u=q^binom(u,2) prod_(h=1)^u(q^h-1), and N_u(X)=prod_(h=0)^(u-1)(X-q^h). Define the polynomial central kernel K by the exact row expansion

\[
 \sum_v K_{u,v}N_v(X)=
 \sum_{l=0}^u {u\brack l}_q B^l q^{\binom l2}(G_u/G_l)X^l N_l(X)N_{u-l}(X).
\]

This is the same K as in Agent 21, Section 6, with L=K diag(g_v) and W_u=G_u g_u satisfying K_{u,v}=W_u K_{v,u}/W_v. The latter follows from the symmetric rank-pair expansion in Section 2 of the pinned manuscript. For increasing nonnegative lists U,V of the same length, let delta=sum_a |u_a-v_a|.

**Theorem.** All three coefficients [B^delta], [B^(delta+1)] and [B^(delta+2)] det K[U,V] belong to Z_{>=0}[r], and every lower B-degree vanishes. The same holds for det L[U,V]. The degree-delta statement is Agent 21's existing theorem; degrees delta+1 and delta+2 for arbitrary delta are new. In particular every B^4 coefficient of a central minor with delta>=2 is nonnegative, regardless of order or index size. Higher excess above displacement is not proved here; the full B^4 band for L (including delta<=1) is now established in the [quartic Gram manuscript](quartic-rank-pair-agent20.md).

## 1. Exact upper entry coefficients

From N_l N_d=sum_h {l choose h}_q {d choose h}_q g_h N_(l+d-h) and X^l N_k=sum_t {l choose t}_q q^(k(l-t)) N_(k+t), which are respectively finite-field span counting and repeated multiplication by X, the coefficient K_(u,v), v=u+d>=u, has minimum B-degree d. If d>u the entry vanishes. Put s=u-d. The only l,h,t contribution at degree d is (d,0,d), giving

\[
 p_{u,v}=q^{\binom d2}{u\brack d}_q.
\]

At degree d+1, the l=d term supplies the coefficient sum_(h=d)^(u-1)(q^h-1) of G_u/G_d. The only additional contributions are (l,h,t)=(d+1,0,d) and (d+1,1,d+1). By [d+1]_q {u choose d+1}_q=[u-d]_q {u choose d}_q, their ratios to p_(u,v) are q^d[s]_q q^u and q^d[s]_q r[s-1]_q respectively. If s=0 both additional contributions are absent and the linear cutoff sum is zero. Thus when s>=1, using r[s-1]_q=q^(s-1)-1,

\[
 [B^{d+1}] K_{u,v}
 =p_{u,v}\left([s]_q(q^v+q^{u-1})-s\right).                 \tag{1}
\]

When s=0 interpret the right side as zero, including u=v=0. This independently reconstructs and simplifies Agent 21's equation (6).

## 2. A positive planar first variation

Consider the directed lattice whose path from (-u,0) to (0,v) uses one edge per column and rises by either 1 or 2. From column -h-1 to -h give a rise-one edge weight 1 and a rise-two edge weight q^h (h>=0). Then the path enumerator is p_(u,v), since a subset of d of the u columns selects the rise-two steps. Paths with crossed source/sink order intersect: at the nearer source the longer path is weakly above the other, while at the terminal column their order is reversed. The height difference changes by at most one per step, so an intersection occurs at a vertex. Thus the usual sign-reversing tail switch proves coefficientwise total nonnegativity by Lindstrom--Gessel--Viennot.

Introduce a formal mark z. For each rise-one edge from (-h-1,y) to (-h,y+1), replace its weight by

\[
 1+z\left(q^{2h+y+1}-1+
       {\bf1}_{y=0}\,q^h[h+1]_q\right).                       \tag{2}
\]

Keep rise-two weights unchanged. All weights lie in Z_{\ge0}[r,z]. Let P(z) be the path matrix. Its every minor is nonnegative in this polynomial ring, by the same intersection argument. We prove that its entry constant and linear terms are exactly p_(u,v) and (1), with the B^d factor removed.

For a fixed path and rise-one edge as in (2), there are h remaining steps and v-y-1 remaining height units. The number of subsequent rise-one steps is therefore 2h+y+1-v. As the marked edge ranges over all s rise-one steps, these subsequent counts range once over 0,...,s-1. Thus the sum of the first local marks q^(2h+y+1)-1 on that path equals q^v[s]_q-s. This accounts for the first part of (1) with no endpoint-dependent weight in the network.

The second kind of mark exists only when y=0, necessarily on the first step of a nonempty path (all steps have positive rise). For paths whose first step is rise one, the remaining translated path has u-1 steps and d rise-two steps, with precisely the original weights for the last u-1 columns. Their total unmarked weight is p_(u-1,v-1). The second mark weight at the source is q^(u-1)[u]_q. The Gaussian identity [u]_q {u-1 choose d}_q=[u-d]_q {u choose d}_q proves that the weighted total of this mark is q^(u-1)[s]_q p_(u,v). This includes zero if the initial rise-one step is impossible.

Consequently

\[
 P_{u,v}(z)=p_{u,v}
  +z p_{u,v}([s]_q(q^v+q^{u-1})-s)+O(z^2)
\]

on u<=v<=2u, with both coefficients zero outside that support. The case u=v=0 is the empty path with constant weight 1. Every minor of the array consisting of these two entry bands has nonnegative constant and linear z coefficients. This is a genuine polynomial path certificate; no division by a positive polynomial is used.

## 3. From local upper bands to arbitrary central minors

Every entry has B-valuation at least |u-v|; for v<u this follows by the symmetry K_(u,v)=W_u K_(v,u)/W_v, since W_u/W_v is a nonnegative polynomial when u>=v. For a permutation matching U to V, its cost sum |u_a-v_sigma(a)| is the total number of edge crossings across all integer cuts t|t+1. Write f(t)=#(U<=t)-#(V<=t). The net forward minus backward crossings equals f(t), so every cost is >=sum_t |f(t)|=delta, with equality exactly when no cut has both forward and backward crossings. Furthermore the cost has the same parity as delta, since the total signed displacement is fixed. Thus no nonminimal permutation can enter either coefficient in the theorem.

Split the ordered indices at all zero-net cuts f(t)=0. A minimal permutation has no edge across such cuts. The blocks contain equally many row and column indices; their signs multiply because no block interchanges endpoints with another. Between consecutive zero cuts f has constant nonzero sign (it changes by at most one); singleton common-index blocks are also allowed.

In a positive block all edges are forward or diagonal, hence v>=u. Conversely every permutation of the block with entries in the upper triangular support is minimal, since all its edges are forward. Its B powers factor as B^(sum Vblock-sum Ublock), independent of the permutation. By (1)--(2), the constant and linear coefficients after removing this power from the sum of minimal permutation products equal those of the corresponding P(z) minor with z=B. They are nonnegative by the planar theorem.

In a negative block transpose the argument. Each permutation receives the same scaling factor prod W_u/prod W_v. In sorted order u_a>=v_a throughout such a block (by the sign of f), so this is a product of the polynomial ratios G_u/G_v and g_u/g_v. All coefficients are nonnegative. It does not lower B-degree; multiplying by it preserves positivity of the first two bands. Singleton blocks follow from the upper argument with u=v. Multiplying the truncated polynomials from all blocks proves both coefficients for det K. Multiplication by prod g_v proves the L assertion.

The proof is valid for arbitrary minor order and arbitrary displacement. It uses only integer-cut flow, Gaussian binomial identities, and a one-mark planar network. The marked local factors are explicit; the finite replay is supplementary.

## 4. The second excess band: two-mark paths and a triangular factorization

This extends the first variation to all three lowest allowed B-degrees, including minors with both displacement directions. Write
\[
 \widehat K_{u,v}= B^{u-v}K_{u,v}.
\]
It is polynomial by the entry valuation bound, including when u<v. Write P(B) for the path matrix in Section 2 (all degrees allowed). Let p_{u,v}=0 outside u<=v<=2u, and also if u<0. We first prove the exact second-order identity
\[
\begin{split}
 \widehat K_{u,v}={}&P_{u,v}(B)\\
 &+B^2\left(q^{2u-3}{u\brack2}_q p_{u-2,v-2}
       +r q^{u-1}[u]_q[u-1]_q p_{u-1,v}\right)+O(B^3).
                                                        \tag{3}
\end{split}
\]
The two extra terms are omitted when u<2.

**Entry computation.** For v=u+d>=u, let s=u-d, a=q^d, x=q^v, y=q^{u-1}, b=[s]_q, c=[s-1]_q, Q={s choose 2}_q. The cases s=0,1 have no second coefficient on either side because each term requires at least two unoccupied rise-one slots. For s>=2 the exact coefficient of B^(d+2) in (5) of Agent 21, divided by p_{u,v}, consists of the following five contributions (the l=d+2 line is split by h):
\[
\begin{array}{c|l}
l=d&qa^2Q-(s-1)ab+\binom{s}{2}\\
l=d+1&b(x+y-a)(qac-(s-1))\\
l=d+2,\ h=0&q x^2Q\\
l=d+2,\ h=1&q^{u+2d} r[s-2]_q\,bc\, [d+2]_q/[d+1]_q\\
l=d+2,\ h=2&q^{2d+2}Q(q^{s-2}-1)(q^{s-3}-1).
\end{array}                                                     \tag{4}
\]
These follow by expanding N_l N_(u-l) and X^l N_(u-h) as in Section 1, using t=d+h, and canceling Gaussian factorials. The h=2 line is zero for s=2,3 (one may calculate in the Laurent q ring before simplifying); the h=1 line is zero for s=2. The l=d and l=d+1 terms use the second and first elementary symmetric sums of the corresponding cutoff factors q^h-1.

In P(B), the two distinct ordinary local marks contribute, divided by p,
\[
 qx^2Q-(s-1)xb+\binom{s}{2}.
\]
Indeed their weights, independently of the unmarked path, are the s numbers q^(v+i)-1, 0<=i<s. The source mark times a distinct ordinary mark contributes yb(xc-(s-1)): restrict to paths whose first step is rise one and use the Gaussian identity in Section 2, then exclude the first ordinary mark. Two source marks are impossible.

Subtract these two expressions from (4). Put z=q^(s-2), so y=qaz and x=qay, and separate [d+2]=[d+1]+q^(d+1) in the h=1 line. The difference excluding the extra q^(d+1) part is
\[
 Q y^2/q+bc\,r a y(qa+1-y).
\]
For explicit algebra, the Q terms before simplification sum to qa^2 Q(1+(z-1)(z-q)); subtracting Qy^2/q leaves qa^2bc(1-z). Adding the bc terms gives the expression displayed. The remaining h=1 part is bc(z-1)xqa^2/[d+1]. Using qa/[d+1]-r=1/[d+1] and p_(u,v+1)/p=a b/[d+1], the difference times p simplifies to
\[
 pQq^{2u-3}+pbc\,r q^{v-1}
       +p_{u,v+1}q^v r[s-1]_q[s-2]_q.                         \tag{5}
\]
All rational equalities are identities over the rational function field in q; the final form below is polynomial, so no sign inference uses division.

Gaussian factorial cancellation gives pQ={u choose 2}_q p_(u-2,v-2), pbc=[u][u-1]p_(u-2,v-2), and p_(u,v+1)[s-1][s-2]=[u][u-1]p_(u-2,v-1). The latter two terms in (5) sum to r q^(u-1)[u][u-1]p_(u-1,v), because for the unmarked row generating polynomial p_m(Z)=Z^m prod_(h<m)(1+q^h Z),
\[
 q Z(1+Z)p_{u-2}(qZ)=q^{u-1}p_{u-1}(Z).
\]
This proves (3) on the upper support. When v=u-1 the symmetry W_u/W_(u-1) and the leading upper coefficient give exactly B^2 r q^(u-1)[u][u-1]. When v<u-1, the scaled valuation is at least four and both terms vanish. When v>2u all entries vanish. The rows u=0,1 follow directly.

**Upper network.** Add only the first extra term in (3) to P(B): at each height-zero vertex (-u,0), u>=2, allow a long edge to (-u+2,2) of weight B^2 q^(2u-3){u choose 2}_q. Use the ordinary marked edges of Section 2 elsewhere. Denote the path matrix by A(B), and put T_(u,v)=B^(v-u) A_(u,v) for v>=u, zero otherwise. The new edge consumes two columns and gives rise two; thus the path matrix is upper triangular and its second coefficient is precisely the first extra term of (3). Every minor of A has nonnegative coefficients through B^2. In the LGV determinant expansion a family contributing through degree two has at most one long edge. Earlier paths at its initial column are strictly above height zero (otherwise they intersect), and they rise at least two by its final column, so cannot be overtaken by the long edge. A path starting at the intervening column rises by at most two before the final column, and equality would be an intersection. All ordinary pairs cannot reverse their order without meeting. Therefore every surviving family through degree two is sorted. This reasoning also covers paths starting at either endpoint, the empty path, and omitted long edges. The matrix T has valuation at least v-u and every minor has three nonnegative bands at its total forward displacement.

**Symmetric triangular lift.** Put D_k=T_(k,k); it has constant term one, so its inverse is well-defined as a formal series in B over Z[r]. Define the formal matrix
\[
 \mathcal K_{u,v}
 =\sum_{k\le\min(u,v)}(W_u/W_k)T_{k,u}T_{k,v}/D_k.            \tag{6}
\]
For u<=v, the k=u term is exactly T_(u,v). The term k=u-1 has valuation v-u+2, and its coefficient at that degree is
\[
 q^{u-1}(q^u-1)p_{u-1,u}p_{u-1,v}
 =r q^{u-1}[u][u-1]p_{u-1,v}.
\]
All k<=u-2 terms have valuation at least v-u+4. The W ratio is polynomial since k<=u. Thus (3) gives K_(u,v)-mathcal K_(u,v) of valuation at least |u-v|+3; by the W symmetry the same holds for lower entries. In a determinant term the total absolute displacement is at least delta. Consequently the determinants of K and mathcal K agree through B^(delta+2).

Now apply Cauchy--Binet to (6), restricting the intermediate indices to a finite prefix (all terms are finite). For increasing I,J we obtain
\[
 \det\mathcal K[I,J]=
 \sum_H \left(\prod_a W_{i_a}/W_{h_a}\right)
   \frac{\det T[H,I]\det T[H,J]}{\prod_a D_{h_a}}.              \tag{7}
\]
Here only increasing H satisfying h_a<=min(i_a,j_a) for every a contribute, by upper triangular support. The valuation of each term is at least sum(I)+sum(J)-2sum(H). In particular H^0=(min(i_a,j_a))_a is increasing and is the unique possible intermediate list at the minimal valuation delta. Every other list starts at delta+2 or higher, since changing an index decreases sum(H) by an integer. Those that start at delta+2 contribute only leading positive coefficients of T, W ratios, and D inverse constant one.

For H^0, each aligned position a satisfies h_a=i_a or h_a=j_a. Whenever an upper triangular minor has equality at an aligned position, its diagonal entry factors out: split at that position, because rows after it cannot match columns at or before it; row a cannot match any strictly earlier column and is therefore forced to its equal column. The remaining determinant is the product of the preceding and following block minors. Assign every h_a to one of I,J for which equality holds. Applying this factorization at all assigned pivots in each determinant cancels every D_{h_a} in (7) **exactly**, with no division by a positive polynomial. The residual expression is a positive W ratio times a product of upper triangular minors of T. Since removing equal pivots does not change the total displacement, the first three bands of this product are nonnegative by the upper network. This includes degenerate zero minors and empty blocks.

We have thus proved the second excess-displacement band for arbitrary I,J, including arbitrary sign changes of aligned displacements. In fact (6)--(7) provide a more general useful mechanism: if a symmetric matrix has, to any fixed excess order, a factorization of the form (6) with a polynomial-TN upper triangular T, the minimal intermediate-list denominators always cancel. For the second excess band all nonminimal intermediate lists need only their constant terms, so the cancellation above suffices. At higher excess degrees the other intermediate lists may leave uncanceled D factors, which must be handled separately.

## 5. Consequences and frontier

In Agent 21's exact double-Cauchy--Binet lift, the central minor of L is accompanied by divided q-Pascal minors and nonnegative cutoff-absorbed row factors. The theorem certifies every summand of that expansion at B-degree b whenever delta>=b-2 (with delta>b giving zero), irrespective of r-degree or Newton support. For a general degree b this leaves only delta<=b-3 to address by other methods. At b=4 the residual delta<=1 has subsequently been closed by the [quartic Gram theorem](quartic-rank-pair-agent20.md), proving the full A=0 gap-Newton B<=4 band.

A direct next target is the third excess band and higher Gram ranks. The triangular representation isolates their two issues: higher marked-path corrections and absorption of nonminimal intermediate-list diagonal denominators.

The [first-band exact replay](../sims/next-displacement-band-agent20.py) independently evaluates (1) and the marked path recursion in truncated Z[r] through r^12, obtaining 675 matching entry identities and 1,817 determinant diagnostics at orders 2--8. The [second-band replay](../sims/second-displacement-band-agent20.py) expands the original defining row formula in the Newton basis independently of (3), checks 675 rescaled entry identities through r^8, and performs 1,009 determinant diagnostics (475 genuinely mixed-direction) at orders 2--7 through r^5. The unbounded conclusion follows from the path and triangular proofs, not from these finite tests. No original verified-problem count increment.
