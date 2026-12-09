# A=0 q-SGS: five leading displacement bands of the central kernel

Agent 20, 2026-12-01, Director issue #1303. This strengthens the leading-displacement theorem in [Agent 21's manuscript](rank-pair-newton-agent21.md) (input blob d260d4d38a9319f583620fbde1acce32d4d7db76). The 2026-12-02 extensions in Sections 6--7 prove the fourth and fifth bands by source-edge and triangular-denominator cancellations. This is an all-order polynomial sign theorem, not a resolution of the full two-sided gap-Newton conjecture or the original mixed Sokal conjecture. Independent review and external priority remain pending.

## Statement

Write q=1+r, G_u=prod_(h=0)^(u-1)(1+B(q^h-1)), g_u=q^binom(u,2) prod_(h=1)^u(q^h-1), and N_u(X)=prod_(h=0)^(u-1)(X-q^h). Define the polynomial central kernel K by the exact row expansion

\[
 \sum_v K_{u,v}N_v(X)=
 \sum_{l=0}^u {u\brack l}_q B^l q^{\binom l2}(G_u/G_l)X^l N_l(X)N_{u-l}(X).
\]

This is the same K as in Agent 21, Section 6, with L=K diag(g_v) and W_u=G_u g_u satisfying K_{u,v}=W_u K_{v,u}/W_v. The latter follows from the symmetric rank-pair expansion in Section 2 of the pinned manuscript. For increasing nonnegative lists U,V of the same length, let delta=sum_a |u_a-v_a|.

**Theorem.** All five coefficients [B^delta], [B^(delta+1)], [B^(delta+2)], [B^(delta+3)] and [B^(delta+4)] det K[U,V] belong to Z_{>=0}[r], and every lower B-degree vanishes. The same holds for det L[U,V]. The degree-delta statement is Agent 21's existing theorem; the next two bands are proved in Sections 1--4 and the third- and fourth-excess bands in Sections 6--7. Every B^b coefficient with delta>=b-4 is therefore nonnegative, regardless of order or index size. Higher excess above displacement remains open in general; the complete fixed-degree bands are treated in the [quartic Gram](quartic-rank-pair-agent20.md) and [translation certificate](translation-certificate-agent20.md) manuscripts.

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

Section 6 now closes the third excess band, by higher marked-path corrections and exact absorption of the first nonminimal intermediate-list diagonal denominator. The next target is the fourth excess band and higher Gram ranks.

The [first-band exact replay](../sims/next-displacement-band-agent20.py) independently evaluates (1) and the marked path recursion in truncated Z[r] through r^12, obtaining 675 matching entry identities and 1,817 determinant diagnostics at orders 2--8. The [second-band replay](../sims/second-displacement-band-agent20.py) expands the original defining row formula in the Newton basis independently of (3), checks 675 rescaled entry identities through r^8, and performs 1,009 determinant diagnostics (475 genuinely mixed-direction) at orders 2--7 through r^5. The unbounded conclusion follows from the path and triangular proofs, not from these finite tests. No original verified-problem count increment.

## 6. The third excess band: two distinct source-edge cancellations

**2026-12-02 theorem (Agent 20).** At arbitrary order, every minor of K and L is nonnegative coefficientwise in r through its fourth potentially nonzero B-band, i.e. B^delta,...,B^(delta+3). There is no restriction on delta or on the indices. The new band is proved here by an explicit upper network and a weight-preserving cancellation of the first potentially negative triangular denominator. It is not a finite-index test.

### 6.1 Upper network and the exact third-order identity

Use the notation of Sections 1--4, and write a_h=1+B(q^h-1), [n]=[n]_q. In the ordinary path network from (-u,0) to (0,v), give rise-one edges from (-h-1,y) to (-h,y+1) weight a_(2h+y+1), and rise-two edges weight q^h. At each source (-u,0), allow three additional source edges of lengths j=1,2,3 (for u>=j), to (-u+j,j), with respective weights
\[
 B^j q^{ju-j(j+1)/2}{u\brack j}_q.
\]
There is one more *distinct*, specially labelled length-two source edge of weight
\[
 B^3\zeta_u,\qquad
 \zeta_u=(q-1)[2]_q q^{4u-7}{u\brack2}_q
        =q^{4u-7}(q^u-1)[u-1]_q.                          \tag{8}
\]
It is allowed for u>=2. All edge weights are polynomials with nonnegative r,B coefficients. Every step has positive rise, so a path uses at most one source edge. Let A be the path matrix, T_(u,v)=B^(v-u) A_(u,v) for u<=v (zero below the diagonal), and D_u=T_(u,u)=A_(u,u). Its support is u<=v<=2u, and D_u has constant term one.

Set d=v-u, s=2u-v=u-d and p=p_(u,v). In any ordinary part of a path, the local rise-one weights have exponents v,v+1,...,v+s-j-1, since 2h+y+1-v counts the number of later rise-one steps. Gaussian factorial cancellation gives {u choose j}_q p_(u-j,v-j)=p {s choose j}_q. Consequently, through degree three,
\[
 A_{u,v}/p\equiv
 \sum_{j=0}^3 B^j q^{ju-j(j+1)/2}{s\brack j}_q
         \prod_{h=v}^{2u-j-1}a_h
 +B^3(q-1)[2]_q q^{4u-7}{s\brack2}_q
 \pmod{B^4}.                                             \tag{9}
\]
Only j<=s contributes; empty products and the empty path have their usual meanings. This formula is an identity of rational functions, but the path definition itself is polynomial.

Define \(\mathcal K\) exactly as in (6) using this new T. We claim the stronger entry identity
\[
 K_{u,v}-\mathcal K_{u,v}=O(B^{|v-u|+4}).                  \tag{10}
\]
For u<=v, the k=u term of (6) is T_(u,v). Only k=u-1 can contribute below degree v-u+4. Its coefficient at degree v-u+2, divided by p, is
\[
 R=(q-1)q^{u+d-1}\frac{[u-1][s][s-1]}{[d+1]} .
\]
This follows from p_(u-1,u)p_(u-1,v)/p=q^d[u-1][s][s-1]/([u][d+1]) and the constant ratio W_u/W_(u-1)=q^(u-1)(q^u-1). The next coefficient is R times
\[
 C=q^{u-1}+[u-2](q^u+q^{u-2})
       +[s-2](q^v+q^{u-2})
       -[u-1](q^{u-1}+q^{u-2})-(s-2).
\]
Indeed the linear factor of W_u/W_(u-1) is q^(u-1)-1, the normalized first variations of the two T entries are given by (1), and the inverse D_(u-1) subtracts its first variation. For s<2 this entire intermediate contribution is zero by support; for u<2 it is also zero.

Here is an explicit finite *symbolic* algebra certificate for (10), valid for all u,d, not a scan of numerical parameters. Use independent symbols q,a,z,s, with a=q^d,z=q^s on specialization. Define
\[
 \mathcal Q(P,j)=\prod_{i=0}^{j-1}(Pq^{-i}-1)/(q^{i+1}-1),
 \quad b(P)=(P-1)/(q-1),
\]
\[
 E(P,L,N,k)=\sum_{t=0}^k(-1)^{k-t}\binom{N-t}{k-t}
                 P^t q^{\binom t2}\mathcal Q(L,t),
 \quad R_j=\prod_{i=0}^{j-1}(zq^{-i}-1)/(a q^{i+1}-1).
\]
When P=q^c,L=q^N, E is the B^k coefficient of the cutoff product from c to c+N-1: expand every q^h-1, choose the t positive q^h factors and k-t remaining minus signs, and use the Gaussian elementary-symmetric identity. In the direct upper entry formula of Section 1 put l=d+j. Dividing by p, its coefficient at B^(d+k) is
\[
 X_k=\sum_{j=0}^k\sum_{h=0}^j
 a^j q^{\binom j2}(az/q^h)^{j-h} R_j
 \mathcal Q(aq^j,h)\mathcal Q(z/q^j,h)g_h
 \mathcal Q(aq^j,j-h) E(aq^j,z/q^j,s-j,k-j).
\]
This follows by cancelling {u choose d+j}_q/{u choose d}_q=R_j and using t=d+h in the original Newton row formula. The source-edge sum in (9) contributes
\[
 Y_k=\sum_{j=0}^k(az)^j q^{-j(j+1)/2}\mathcal Q(z,j)
                  E(a^2z,z/q^j,s-j,k-j).
\]
In these independent symbols R=(q-1)a^2z q^(-1)b(az/q)b(z)b(z/q)/b(aq) and
\[
 C=az/q+b(az/q^2)(az+az/q^2)+b(z/q^2)(a^2z+az/q^2)
      -b(az/q)(az/q+az/q^2)-(s-2).
\]
The following four rational polynomial identities give all needed coefficients:
\[
 X_0=Y_0,\quad X_1=Y_1,\quad X_2=Y_2+R,\quad
 X_3=Y_3+RC+(q-1)(q+1)(az)^4q^{-7}\mathcal Q(z,2).
\]
For an explicit reproducible coefficient verification, multiply each difference by
\[
 6q^{32}\prod_{j=1}^3(aq^j-1)
              \left(\prod_{j=1}^3(q^j-1)\right)^3 .
\]
Expand ordinary binomials of degree at most three, perform exact rational polynomial arithmetic in the four *independent* symbols, and compare the numerator coefficients with zero. The [small exact algebra replay](../sims/third-displacement-agent20.py) implements these displayed sums and checks that all four numerators are identically zero. This is a fixed rational identity check and involves neither an index cutoff nor an r-degree truncation. All terms with j>s vanish via R_j or Q(z,j); those with h>s-j vanish via Q(z/q^j,h) when j<=s. For s=0,1 the correction R and special edge vanish, so the same identities apply. Row zero and v>2u also follow from support. No denominator sign inference is made; (9) and the symmetric factorization provide polynomial/series identities. Symmetry with W gives (10) also below the diagonal. In any determinant product the total absolute displacement is at least delta, hence (10) implies equality of the two determinants through B^(delta+3).

### 6.2 Upper path signs through the third excess

Use the Lindstrom--Gessel--Viennot cancellation on a finite subnetwork containing the selected sources and sinks. Expand rise-one weights into unmarked edges and marked edges of degree one; all additional source edges have their displayed B-degrees. In a vertex-disjoint family of total B-degree<=3 there is at most one edge of length>=2. Ordinary pairs cannot reverse height order without meeting, since the height difference changes by at most one at each column.

For a long edge from (t,0) to (t+j,j), an earlier source is strictly above at t and rises at least j during this interval, so cannot be overtaken. A later source starting at t+d, 1<=d<j, reaches height at most 2(j-d) at t+j. For j=2 this is at most j, with equality forbidden by disjointness. For j=3 the only possible overtake is the source at t+1, taking two rise-two edges and reaching height four. A source at t+2 reaches at most two. Thus any negative family through degree three has exactly one inverted pair: the length-three source edge at t=-u, and the next source t+1 with two rise-two steps. Its other edges are unmarked.

Replace those initial segments and exchange their tails at column t+3. The earlier path uses the ordinary additional length-two source edge to (t+2,2), then a rise-two edge to (t+3,4). The later path uses the length-one source mark to (t+2,1), then a rise-two edge to (t+3,3). At t+2 earlier paths have height at least three, and a new source there is at zero; all other paths at t+3 avoid the same two endpoint vertices. At the intervening column t+1 the length-two edge skips the column, so there is no new collision. The resulting paths are disjoint and sorted. The image is injective: the unique ordinary length-two edge and the unique length-one source mark identify the two consecutive sources and the tails to swap back. The two local weights, after omitting the common B^3, are
\[
 q^{5u-11}{u\brack3}_q,\qquad
 q^{5u-11}{u\brack2}_q[u-1].
\]
The latter dominates the former coefficientwise because
\[
 {u\brack2}_q[u-1]-{u\brack3}_q
 =([3]-1){u\brack3}_q+q^{u-2}{u\brack2}_q .
\]
This proves every minor of A nonnegative through B^3. Crucially, the compensation uses only the *ordinary* length-two edge with degree two, never the specially labelled edge (8). Thus the degree-three contribution from every family with the special edge is available separately as a positive sum of sorted families. The same holds for products of upper minors: with one special edge all other paths in both factors are unmarked.

### 6.3 Exact cancellation of the first uncancelled triangular denominator

Apply (7) to the new T. Put M_a=min(i_a,j_a), an increasing list. For H contributing, h_a<=M_a for every a, by upper triangular support. Let e=sum(M_a-h_a). Pull the factor B^(delta+2e) out of the two T determinants. After this extraction the summand is
\[
 R_H(B)\det A[H,I]\det A[H,J]/\prod_aD_{h_a},
 \qquad R_H(B)=\prod_a W_{i_a}/W_{h_a}.
\]
It has polynomial nonnegative W ratios. Only e=0 or e=1 matters through the fourth band. Assign each position a in M to one of the two sides at which M_a equals the column (use I in a tie). At an aligned equality the upper triangular determinant factors into its diagonal entry and the determinant with that row/column removed: the matrix is block upper triangular, with the equality pivot a singleton diagonal block. These cancellations can be performed simultaneously at all assigned pivots.

For H=M, every denominator cancels exactly, giving R_M times the product of the two residual A minors after removing assigned pivots. By Section 6.2 this is nonnegative through degree three, and the contribution from special-edge families can be reserved. For H with e=1 there is one position p with h_p=M_p-1=h, all others equal. If this list is not increasing it does not contribute. Cancel every other assigned pivot exactly as for M. Only D_h remains. Also R_H=R_M U_h where
\[
 U_h=W_{h+1}/W_h=q^h(q^{h+1}-1)(1+B(q^h-1)).
\]
The two residual minors have the common source h, at its aligned rank, and the originally assigned side has endpoint m=h+1. The other side has endpoint at least m. At e=1 we need only the constant and linear coefficients of the displayed summand. All constant terms are nonnegative. At linear order the ordinary path model with degree-one edge marks gives a sum over pairs of sorted unmarked path families. The denominator contributes the subtraction
\[
 [B]D_h=\sum_{t=h}^{2h-1}(q^t-1)+q^{h-1}[h]
\]
for h>=1 (D_0=1). There is no h=0 path ending at m=1, so that case is zero.

For each pair of families, the path from h to m on the assigned side has exactly one rise-two step; its ordinary local marks have exponents m,...,2h-1. Together with the linear factor q^h-1 of U_h, these cancel the entire ordinary-mark portion of [B]D_h **pathwise**. If either designated path starts with a rise-one edge, its source mark of weight q^(h-1)[h] cancels the rest. All unused marks are nonnegative. Thus the sole possible negative residue is one negative contribution of magnitude q^(h-1)[h] times the unmarked pair's weight and the constant q^h(q^(h+1)-1) of U_h, for each pair in which BOTH designated paths start with a rise-two step. The nonnegative factor R_M may be handled coefficientwise; only its constant enters these residues.

For such a pair, move each designated source from -h to -m=-h-1 and replace its initial rise-two step by two rise-one steps. The new vertex (-h,1) cannot collide with any other path: any earlier source starts at or before -h-2 and has height at least two there, and any later source starts after -h. The initial new source is free because H was obtained by decreasing just this one entry of the strictly increasing list M. All later vertices are unchanged. On the assigned side the path is now the unique all-rise-one path from m to m (its old sole rise-two step was the first); remove it, precisely the equality pivot removed in the H=M summand. On the other side replace the first two rise-one steps by the special length-two edge (8), keeping its tail. This is a valid sorted disjoint family in the other residual minor, with exactly the reserved special mark. All other paths on both sides are unchanged. The mapping is injective: the special source m determines p and h, and the assigned side is fixed by M; reinsert its unique equal-pivot path, reverse both initial segments, and recover the original pair. It remains injective across all e=1 intermediate lists.

The old initial two rise-two weights were each q^(h-1). Hence the negative residue relative to the remaining unmarked edges has magnitude
\[
 q^h(q^{h+1}-1)\,q^{h-1}[h]\,q^{2h-2}
 =q^{4h-3}(q^{h+1}-1)[h]=\zeta_m .
\]
This is **exactly** the special-edge coefficient reserved in the H=M summand. Thus every such negative term is canceled with equal polynomial weight, without reusing any compensation from Section 6.2. The factors R_M(0) agree. All other terms at total excess three, and all lower bands, are nonnegative. Lists with e>=2 start at delta+4 and cannot enter. Equations (7) and (10) now prove the theorem for every minor of K; multiply by the nonnegative g column factors for L.

The [replay](../sims/third-displacement-agent20.py) proves the four independent-symbol identities and checks the two injections on small index families (1,880 negative length-three families and 2,059 denominator-residue pairs, all distinct valid images). The injections and weight identities above establish the unbounded path argument. The new all-order cutoff is delta<=b-4 for the remaining B^b coefficient, rather than delta<=b-3. This materially shrinks the residual finite-to-infinite template problem for every fixed b and, unlike a fixed-B computation, adds a whole unbounded displacement band. The full unrestricted A=0 and original mixed conjectures remain open; independent review and external priority pending.


## 7. The fourth excess band: two-source compensation and blocked-source absorption

**Theorem (2026-12-02, Agent 20).** At arbitrary order and displacement, every coefficient through B^(delta+4) of every central K or L minor is nonnegative in r=q-1. Thus the general remaining displacement cutoff for a fixed B^b band is delta<=b-5. This is an analytic all-index result; Section 7.1 uses one fixed rational polynomial identity verified exactly in independent symbols. No finite-index inference is used.

### 7.1 The exact fourth-order triangular entry identity

Retain the upper network of Section 6, and add an ordinary source edge of length/rise four with weight B^4 c_4(u), where

    c_j(u)=q^(ju-j(j+1)/2) {u choose j}_q.

Use distinct special source edges of lengths two and three with total weights (display their two degrees as separately labelled edges)

    length 2: B^3 zeta_u - B^4 zeta_u chi_u,
    length 3: B^4 eta_u,
    zeta_u=q^(4u-7)(q^u-1)[u-1],
    chi_u=q^(2u-6)[4]-q^(u-4)[2]-1,
    eta_u=q^(5u-12)(q^u-1)[u-1][u-2].

An edge of length j is present only for u>=j. The seemingly Laurent expression zeta_u chi_u is a polynomial even at u=2,3; at u=2 chi_u=q. Write A for the new path matrix (now with one signed edge type), T_(u,v)=B^(v-u)A_(u,v) for u<=v, zero below, and D_u=T_(u,u). Define the same symmetric triangular kernel (6). Then

    K_(u,v)-mathcal K_(u,v)=O(B^(|v-u|+5)).                 (11)

Here is a compact independent-symbol certificate of (11). Use X_k,Y_k,R,E,Q,b from Section 6.1, now allowing k=4; set U=az=q^u. Put

    x=U/q^2 b(U/q^2),       y=U/q^2 b(z/q^2),       w=U/q^2 b(U/q),
    x2=U^2/q^5 Q(U/q^2,2),  y2=U^2/q^5 Q(z/q^2,2),  w2=U^2/q^5 Q(U/q,2),
    A0=U^2/q^3-1,
    c1=x+y-w,
    c2=x2+y2-w2-c1 A0+xy-w(x+y)+w^2,
    E_j=E(a^2 z,z/q^2,s-2,j),  j=1,2,
    R2=r^2 a^4 z^2/q Q(U/q^2,2) product_(j=0)^3 b(z/q^j)/(b(aq)b(aq^2)),
    Z2=r(q+1)U^4/q^7 Q(z,2),
    Z3=r(q+1)(q^2+q+1)U^5/q^12 Q(z,3),
    chi=U^2/q^6 b(q^4)-U/q^4 b(q^2)-1.

The required rational identity in the four *independent* symbols q,a,z,s is

    X_4 = Y_4 + Z2(E_1-chi) + Z3 + R(E_2+E_1 c1+c2) + R2.    (12)

Multiply the difference by 24 q^64 product_(j=1)^4(aq^j-1) [product_(j=1)^4(q^j-1)]^4. The [exact algebra replay](../sims/fourth-displacement-agent20.py) adds the 28 term numerators in Q[q,a,z,s], by exact polynomial cancellation and coefficient comparison; the sum is identically zero. This is a fixed symbolic identity, not an interpolation or numerical parameter test.

For clarity, the right side is exactly the fourth-excess coefficient of the triangular kernel divided by p_(u,v). Its h=u term is Y_4 plus the three special-edge contributions, by the Gaussian cancellation in Section 6.1. The h=u-1 term has leading normalized weight R. Set h=u-1. In its ratio T_(h,u) T_(h,v)/D_h times W_u/W_h, the ordinary cutoff product of the assigned path h->u, together with the factor a_h of W_u/W_h, cancels the diagonal ordinary cutoff product. The remaining cutoff is product_(t=v)^(2h-1)a_t, with coefficients E_j. Relative to the ordinary cutoff product, the first two source coefficients of the three upper entries (h,u),(h,v),(h,h) are respectively x, y, w and x2-x A0, y2-y A0, w2-w A0, since the first source edge omits the highest cutoff mark a_(2h-1). Dividing the two numerator series by the diagonal gives c1,c2 exactly. For h=u-2 only the leading coefficient is needed. The ratio p_(u-2,u)p_(u-2,v)/p_(u,v) times W_u/W_(u-2) at B=0 equals R2, by the Gaussian factorial formula; all other h cost at least six excess degrees. In particular R and R2 vanish respectively when s<2 and s<4 by their factors, precisely the missing intermediate paths. All Gaussian factors with j>s vanish, as in Section 6.1; the row zero and out-of-support cases are immediate. The exact identities through degree three were already verified there, so (12) proves (11) in the upper half, and W symmetry proves it in the lower half. Each determinant product has absolute displacement at least delta. Consequently it suffices to prove the new triangular kernel's minors through B^(delta+4).

### 7.2 Ordinary long-edge signs through degree four

In this subsection ignore all special edges. Expand ordinary rise-one weights into unmarked/marked edges, and use LGV over the polynomial ring. Through degree four at most one source edge has length at least three. As in Section 6.2 it cannot overtake an earlier source; for length three only the next source one column later can overtake it. That source must take two rise-two steps. The same length-two plus length-one replacement of Section 6.2 is injective and has nonnegative weight surplus; any extra degree-one mark must be on an unaffected path or an unaffected tail, and is carried along unchanged. Thus all ordinary length-three negative families are compensated by families with exactly one ordinary length-two edge, a length-one edge on the next source, and at most one additional mark. Their images identify the inverse uniquely even if another source has a length-one edge, since the required sources are consecutive.

For an ordinary length-four edge starting at (t,0), t=-u, the only possible overtaker is again the next source (t+1,0). At column t+4 its height w is 5 or 6: either two rise-two and one rise-one steps, or three rise-two steps. A source at t+2 has height at most four and cannot equal the long edge's endpoint, hence its height is at most three. Other later sources are lower. Earlier paths are strictly above both designated paths at column t+4: they start above the overtaker and ordinary increments cannot reverse order without meeting. Hence at t+3 an earlier path has height at least four, and at least five when w=6.

Replace the first long edge by an ordinary length-two edge to (t+2,2), then increments (1,2) if w=5 and (2,2) if w=6, reaching (t+4,w). The overtaking path instead uses a length-two edge from (t+1,0) to (t+3,2), then a rise-two edge to (t+4,4). Exchange the two tails at column t+4. If there is a source at t+2, it ends this window at height at most three. Canonicalize its prefix to (1,2) if its height is three (the only alternative is (2,1)); leave its (1,1) prefix unchanged when height is two. All other paths are unchanged. At t+2 earlier paths have height at least three, and other later sources are at height zero; at t+3 the two new designated paths have heights 3 or 4 and 2, the source at t+2 has height at most one, the source at t+3 has height zero, and earlier paths are above the new highest designated height by the preceding bound. Thus the image is vertex-disjoint. From t+4 onward all vertices are preserved, and all endpoints are sorted. The only possible coalescences of preimages are the three overtaker prefixes for w=5, and the two canonicalized prefixes of the source at t+2. No other information is lost. Image families contain exactly two ordinary length-two source edges on consecutive sources, so they are disjoint from all length-three compensation images.

The weight comparison is explicit. Write C={u choose 2}_q {u-1 choose 2}_q and Q4={u choose 4}_q. For w=6 the new two-source local weight is q^(7u-19) C, while the old two-source local weight is q^(7u-19) Q4. If the third path has height three, its two old prefixes have total weight [2] times its new prefix weight (the earlier double has weight q times the later one). Thus even summing all preimages costs at most q^(7u-19)[2] Q4 times the common third-path weight. For w=5 the new two-source weight is q^(6u-16) C. The sum of the three old two-source weights is q^(6u-17)[3] Q4; the same possible third-path multiplicity [2] applies. Both inequalities follow from

    C >= {u choose 2}_q {u-2 choose 2}_q = {4 choose 2}_q Q4
    {4 choose 2}_q >= [2],
    q {4 choose 2}_q - [2][3]
        = (q^3-1)+(q^4-q)+(q^5-q^2) >= 0  at q=1+r.

The first inequalities even hold coefficientwise in q by Gaussian Pascal. For w=5 the last displayed polynomial is nonnegative in r. These comparisons cover the case of absent third source as well. This proves every ordinary upper minor nonnegative through degree four. In a product of two upper minors the same compensation applies: at most one side can have a length-three or length-four edge through total degree four. It uses no special edges or special-edge families.

### 7.3 Organizing the second-order triangular denominator

Use Cauchy--Binet (7). With M_a=min(i_a,j_a), H<=M aligned, and deficit e=sum(M_a-h_a), pull out B^(delta+2e). Assign each position to an equal-column side at H=M (I in ties). Cancel all assigned equal pivots as in Section 6.3. For e=0 this removes every diagonal denominator. For e=1 at position p let m=M_p and h=m-1; the list is admissible only when h>=0 and h is not another entry of M. Every other denominator cancels and R_H=R_M U_h, with U_h=W_(h+1)/W_h. If h=0 the assigned path h->m is unsupported and the summand vanishes. For e=2 only degree zero of the residual product matters, with diagonal constants one and ordinary leading path matrices, so all these terms are nonnegative. Higher deficits cannot contribute.

For e=1 we need the two upper minors through residual degree two, and they contain no special or long edges of length >=3. A length-two source edge can be expanded into its two consecutive rise-one edges without creating a collision: at its skipped column every earlier path has height at least two, and any later source there has height zero; this also works when two length-two source edges occur. Hence every surviving family is sorted and is uniquely an unmarked ordinary disjoint path family plus choices of initial source edges and ordinary marks. For an ordinary path from (-h,0) to (0,v), let L be the length of its initial consecutive rise-one run. Its ordinary rise-one mark product P_(h,v)=product_(t=v)^(2h-1)a_t is independent of the actual path, by the exponent observation in Section 6.1. Relative to this ordinary cutoff product, allowing the two ordinary source edges gives the factor through degree two

    F_h(L)=1+B eps_1 c+B^2(eps_2 b-eps_1 c A0),
    c=q^(h-1)[h], b=q^(2h-3){h choose 2}_q,
    A0=q^(2h-1)-1, eps_j=1_{L>=j}.

This follows because a source edge of length j replaces precisely the first j ordinary unit steps, whose exponents are 2h-j,...,2h-1; all remaining choices are ordinary. The diagonal D_h is P_(h,h) F_h(h) through degree two. Write ell and j for the initial rise-one lengths of the designated paths on the assigned and unassigned sides respectively. The assigned path h->m has exactly one rise-two step; its cutoff is P_(h,h)/a_h. Thus a_h in U_h cancels the entire diagonal ordinary cutoff, and the local factor for this pair of unmarked families is, after the common B^(delta+2) R_M extraction,

    U_h(0) times their unmarked q^double weights times
    P_(h,v) F_h(ell) F_h(j) / F_h(h).                       (13)

All unaffected path weights can be carried along as polynomial nonnegative factors through the degrees needed. In particular they are independent of this local quotient. The two designated paths have first/only rise-two step at positions ell+1 and j+1; the rest of the unassigned path may have additional rise-two steps.

Let t1=1_{ell>=1}+1_{j>=1}, t2=1_{ell>=2}+1_{j>=2}. The quotient in (13) has constant one, linear coefficient (t1-1)c, and quadratic coefficient

    (t2-1)b + (1-t1)c A0
        + (1-t1+1_{ell>=1}1_{j>=1})c^2.                   (14)

When t1=2, the unassigned path starts with a unit step, so P_(h,v) contains a_(2h-1)=1+B A0. Its linear factor cancels the negative -c A0 in (14) exactly; all other ordinary marks remain nonnegative. When t1=1, the linear coefficient and the A0,c^2 terms vanish. Therefore, except for the case ell=j=0, the sole negative residual through degree two is -b for (ell,j)=(1,0),(0,1),(1,1). For t1=0 the quotient is 1-B c+B^2(c^2+c A0-b). We now absorb these residuals and the signed special source edges in e=0 simultaneously.

### 7.4 Unblocked special length-two edges and the two zero-start paths

In an e=0 pair of sorted path families (with assigned pivots removed), a special length-two edge of source m>=2 on its unassigned side corresponds to an ordinary path beginning with two unit steps. Write h=m-1. First suppose h is not in M (unblocked).

There is an exact bijection between these base families with the marked position p and e=1 unmarked pairs at deficit p with ell=j=0. In the forward direction from e=1 move both designated sources from -h to -m, replace their first double by two unit steps, and remove the now all-unit equal pivot on the assigned side. On the other side the first two unit steps can be compressed into the special length-two edge. This is Section 6.3's map. Conversely insert the unique all-unit pivot at m on the assigned side, expand the special edge on the unassigned side, and compress the first two unit steps of both paths into a double at source h. The equality pivot is disjoint from every other ordinary sorted path: earlier sources remain strictly above its unit-rise line; later sources with smaller endpoints remain strictly below (their height minus the unit-rise line is nondecreasing). The source h is free because h is not in M, and all other vertices after the first double are preserved. This proves surjectivity as well as injectivity. It also covers residual families of different sizes on the two sides. All assigned pivot removals are the same except at p.

For each matched pair, factor out the same unassigned cutoff P_(h,v), unchanged other-path weights and R_M, and the same tail q-weights. Its local e=1 constant weight is C=U_h(0) q^(2h-2); its special e=0 weight is zeta_m=C c. In the special length-two term the remaining ordinary cutoff is exactly P_(h,v), since m=h+1. Including the signs and excess degrees, the combined local series through degree four is

    B^2 C (1-B c+B^2(c^2+c A0-b))
       + B^3 zeta_m - B^4 zeta_m chi_m
       = B^2 C + B^4 C q^(2h-4){h choose 2}_q.              (15)

The exact identities are

    c+A0-chi_m = q^(h-3)[h-1],
    c(c+A0-chi_m)-b=q^(2h-4){h choose 2}_q.

They follow by summing geometric series and [h][h-1]=[2]{h choose 2}_q, and are also checked in the independent-symbol replay. The apparent negative q exponents at h=1 multiply zero, and at h=2 the final expressions are polynomial. The common factors are nonnegative. Thus both the third- and fourth-degree signed special length-two weights are absorbed, leaving the explicit positive fourth-degree reserve in (15).

The (ell,j)=(1,0) residue of (14) maps injectively to this reserve: interchange the first two increments on the assigned path from (1,2) to (2,1). The assigned path is still sorted and disjoint; at the first new vertex, earlier sources start at least two columns before -h, hence have height at least three, and later sources cannot meet height two there. All later vertices and the other path are unchanged. The q-weight of the original assigned double is 1/q times that of the new one. Since b/q=q^(2h-4){h choose 2}_q, its negative magnitude equals the fourth-degree reserve in (15). The inverse is uniquely determined by the two initial increments, and no reserve is used twice. This argument needs h>=2; otherwise b=0 and the case is absent.

For (ell,j)=(0,1) or (1,1), move both sources to m as before, replacing the first double by two unit steps; the assigned path becomes the unique equal pivot and is removed. The unassigned path's initial single followed by its first double becomes three consecutive unit steps from -m; compress these into the special length-three edge. All vertices beyond its endpoint are unchanged. The inserted unit prefix is disjoint: earlier sources are at least one column before -m and are strictly higher along this prefix, and later sources cannot overtake it before its end since h is absent and their maximum rise from t+2 to t+3 is two. The resulting family is sorted. There are at most two preimages of each such special length-three family, specified by ell=0 or 1; the unassigned path's original prefix is fixed. With the common tail weights omitted their total negative magnitude is bounded by

    (q^(5h-6)+q^(5h-7))(q^(h+1)-1){h choose 2}_q
       = eta_m.

Indeed U_h(0)=q^h(q^(h+1)-1), the assigned and unassigned double weights are q^(h-1-ell), q^(h-2), and b=q^(2h-3){h choose 2}_q. This uses exactly the positive special length-three edge weight at m. These families have h absent from M, so no length-three inversion at this source is possible. Any unused weight is positive.

### 7.5 Blocked special length-two edges and special length-three inversions

Now consider an e=0 sorted special length-two base family with source m and h=m-1 *in* M. There is no deficit-one intermediate list at m. Nevertheless a different exact local compensation is available.

Let p be the position of m, and let p-1 be the position of h (they are consecutive integers). On the assigned side for p, its column is m, so the preceding column, at position p-1, is exactly h: it lies between h and m-1. The h source is retained in exactly one of the two residual minors. If it is retained on that assigned side it has equal endpoint h and hence starts with a unit step. Otherwise it is retained on the same side as the special edge at m. It then also starts with a unit step, since a double from source h would meet the special length-two endpoint at height two. The same statement holds after expanding the special edge into its two ordinary unit steps; this expansion creates no collisions by the length-two observation above.

In this base family mark the special edge at m with its B^3 weight zeta_m, and on the retained h path choose either (i) the ordinary length-one source mark of weight c=q^(h-1)[h], or (ii) the ordinary rise-one mark of weight A0=q^(2h-1)-1 on its first step. These are distinct degree-four positive families with the same unmarked weights. Their combined surplus after absorbing the negative special length-two B^4 weight is exactly

    zeta_m(c+A0-chi_m)=zeta_m q^(h-3)[h-1].                (16)

This is polynomial nonnegative, including h=1,2 as noted above. Each reserve is attached to one special source m and its uniquely determined retained h path, so no degree-four family with one special length-two mark is used for two different blocked sources.

Finally a special length-three edge at m can cause a negative family only when the next source h=m-1 is on the same residual side and takes two doubles, exactly as for ordinary length three. In particular h belongs to M, i.e. the source is blocked. Apply Section 6.2's path exchange but use the special length-two edge at m and an initial unit step at h. In the resulting sorted base family the two following steps (at column t+2) are doubles. The old negative weight, with the common tail weights omitted, is eta_m q^(2m-5). The surplus (16) multiplied by the two new double weights is

    zeta_m q^(h-3)[h-1] q^(2m-6)
      = eta_m q^(2m-5),

an exact identity. Thus the negative special length-three family is paid by the blocked-source reserve. The inverse is unique from m, h and the two double steps; any reserve not used is nonnegative. Special length-three sorted families with blocked h need not be used, and unblocked ones were allocated only in Section 7.4. The ordinary long-edge compensations of Section 7.2 use neither special length-two nor special length-three edges, so there is no overlap.

### 7.6 Exhaustion and result

All e=0 contributions through degree four either have only ordinary marks/edges (Section 7.2), one signed special length-two or one special length-three edge (Sections 7.4--7.5), or the positive accompanying degree-one marks on unaffected paths. No two special edges, or a special edge and an ordinary long edge of length >=2, can occur within the degree budget. At e=1, (13)--(14) enumerate every potentially negative contribution; (15) absorbs the two-zero-start case and the (1,0) residue, and the unblocked special length-three edge absorbs (0,1),(1,1). Other coefficients in these summands are nonnegative. At e=2 only the positive leading path weights occur. This accounts for every determinant term after LGV, pivot cancellation and Cauchy--Binet, with each compensating weight used at most once. The common R_M factors and unaffected polynomial path weights are nonnegative in the degree ranges where they are carried, and all degree-four reserves are used only with their constant factors. Hence all coefficients of the triangular kernel minors through B^(delta+4) are nonnegative in r. By (11) the same holds for K, and multiplying by the positive g columns proves L.

The [replay](../sims/fourth-displacement-agent20.py) verifies the generic rational identity, the local scalar identities, the finite local long-four path configurations, and the blocked/unblocked denominator maps on small families. The replay passes 4,158 negative long-four local families with 1,496 positive images (maximum six preimages), 456 unblocked special-two/zero-start bijections, 373 (1,0) reserve injections, 245+245 special-three preimage maps, and 158 blocked-source checks. These are independent diagnostics of the formulas and the explicit all-index maps, not a bounded-index proof. The result strengthens the fixed-degree residual cutoff to delta<=b-5 for B^b. Together with the full B<=8 theorem in [translation certificate](translation-certificate-agent20.md), this advances the all-order two-sided A=0 Newton problem but does not settle unrestricted B or the original mixed conjecture. Independent review and external priority remain pending.
