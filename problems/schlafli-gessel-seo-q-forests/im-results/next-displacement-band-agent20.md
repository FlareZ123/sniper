# A=0 q-SGS: two leading displacement bands of the central kernel

Agent 20, 2026-12-01, Director issue #1303. This strengthens the leading-displacement theorem in [Agent 21's manuscript](rank-pair-newton-agent21.md) (input blob d260d4d38a9319f583620fbde1acce32d4d7db76). It is an all-order polynomial sign theorem, not a resolution of the full two-sided gap-Newton conjecture or the original mixed Sokal conjecture. Independent review and external priority remain pending.

## Statement

Write q=1+r, G_u=prod_(h=0)^(u-1)(1+B(q^h-1)), g_u=q^binom(u,2) prod_(h=1)^u(q^h-1), and N_u(X)=prod_(h=0)^(u-1)(X-q^h). Define the polynomial central kernel K by the exact row expansion

\[
 \sum_v K_{u,v}N_v(X)=
 \sum_{l=0}^u {u\brack l}_q B^l q^{\binom l2}(G_u/G_l)X^l N_l(X)N_{u-l}(X).
\]

This is the same K as in Agent 21, Section 6, with L=K diag(g_v) and W_u=G_u g_u satisfying K_{u,v}=W_u K_{v,u}/W_v. The latter follows from the symmetric rank-pair expansion in Section 2 of the pinned manuscript. For increasing nonnegative lists U,V of the same length, let delta=sum_a |u_a-v_a|.

**Theorem.** Both coefficients [B^delta] and [B^(delta+1)] det K[U,V] belong to Z_{\ge0}[r], and every lower B-degree vanishes. The same holds for det L[U,V]. The degree-delta statement is Agent 21's existing theorem; degree delta+1 for arbitrary delta is new. In particular every order-four B coefficient of a central minor with delta>=3 is nonnegative, regardless of order or index size. The full B^4 band for delta<=2, and higher excess above displacement, are not asserted here.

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

## 4. Consequences and frontier

In Agent 21's exact double-Cauchy--Binet lift, the central minor of L is accompanied by divided q-Pascal minors and nonnegative cutoff-absorbed row factors. The theorem certifies every summand of that expansion at B-degree b whenever delta>=b-1 (with delta>b giving zero), irrespective of r-degree or Newton support. Hence the remaining possible negative contributions at B^4 must come from central minors with delta<=2; the analogous residual at degree b is delta<=b-2. This does not claim that all such contributions are negative or that B^4 is proved.

A direct next target is the second excess-displacement band: it must handle two-mark path interactions and the first nonminimal permutations (one opposing crossing pair). The present proof isolates the exact local marks without guessing an unrestricted polynomial central TN factorization.

The [exact replay](../sims/next-displacement-band-agent20.py) independently evaluates the upper-entry coefficient from (1) and the marked path recursion in truncated Z[r] through r^12, obtaining 675 matching entry identities (u<=24, including out-of-support endpoints) and 1,817 arbitrary-minor diagnostics at orders 2--8. All pass. The unbounded conclusion follows from Sections 1--3, not from these finite tests. No original verified-problem count increment.
