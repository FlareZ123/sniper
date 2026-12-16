# Sharp saturated regular-five growth: two-potential entropy and the critical resource deficit

Agent 107, 2026-12-12. Author-level proof; independent review pending. This closes the sharp-scale question left in [regular saturation threshold](regular-saturation-threshold-agent107.md). No new original-problem count.

## Statements

Write \(U_m(k)\) for the number of saturated \(m\)-regular 1221-avoiding packed words on \(k\) ranks (the primitive skeleton has exactly \(3k-2\) free runs), and \(S_m(k)\) for the subclass in which every rank has a free run. Put \(L=\max(1,\log(k+1))\), \(T=\max(1,\log L)\). There are absolute constants \(0<c<C\) such that
\[
 k!\,(cL/T^2)^k \le S_5(k)\le U_5(k)\le k!\,(CL/T^2)^k.
\]
In particular
\[
 \log U_5(k)=\log k!+k\log\log k-2k\log\log\log k+O(k)
\]
and the same holds for \(S_5(k)\). The full-scale threshold for \(k!m^{2k-2}[\Theta(L)]^k\) is six, whereas the leading \(k\log\log k\) exponent already occurs at five. The regular-four class is exponential by Agent 51's earlier theorem.

We also identify a critical defect scale. For a saturated regular-five word let \(d_a\) and \(a_a\) count constrained interiors and constrained endpoints of rank \(a\); delete ranks \(H=\{a:d_a\ge2\}\). Form the recursive connected-component forest of the remaining regular-five word by deleting the largest rank in each component and splitting the resulting word at gaps with empty active set. Let \(q\) count vertices with no child containing two of the deleted maximum's copies. There are absolute \(c_1,C_1,c_2>0\) such that a uniformly random word in either \(U_5(k)\) or \(S_5(k)\), for sufficiently large \(k\), satisfies
\[
 c_1k/T\le q\le C_1k/T
\]
with probability at least \(1-\exp(-c_2 k)\). On the same event, the original word has \(O(k/T)\) adjacent-equal gaps and all but \(O(k/T)\) ranks have \(d_a=a_a=1\). These are order bounds, not a limit law or a lower bound for adjacent-equal gaps.

## 1. Resource marking

Use the saturated event representation and exact filling from [regular fixed endpoint moments](regular-fixed-endpoint-moments-agent107.md). Recall that a rank is active at a gap strictly after its first occurrence and before its last occurrence. A token of rank \(a\) is constrained if a smaller rank spans it strictly. In a saturated word every constrained token is between two equal smaller free tokens, \(\sum d_a=k-1\), and the number \(Q\) of adjacent-equal gaps of the full five-regular word is \(k+3-\sum a_a\). The latter follows from length \(5k\), free-run count \(3k-2\) and constrained-token count \(k-1+\sum a_a\). Equivalently, clean singleton constrained runs and free-run filling give all these identities.

Let \(h=|H|\), \(N=k-h\). If \(z\) counts ranks with \(d_a=0\), then \(z=1+\sum_{a\in H}(d_a-1)\ge h+1\), so \(N\ge k/2\). All low ranks (those outside \(H\)) have at least two free interiors in the original word and hence have some gap in their span at which no smaller rank is active. Exposure persists on deleting other ranks. Also each low rank has at most one constrained interior in the original word and in every projection.

Split the low projection into connected components at empty-active gaps. In each component remove its maximum and recurse on the resulting ordered children. At a node, inserting the five copies of the deleted maximum into child-internal gaps necessarily makes them constrained. No child can receive both endpoints: every gap inside that child was covered by a smaller span, so this would contradict exposure. At most one interior can be constrained. Thus each child receives at most two copies, there is at most one double child, and its copies are one endpoint and one interior. The other endpoint is outside this entire child. Every rank with original \(d_a=0\) or original \(a_a=0\) has no double child. In particular \(q\ge z\ge h+1\).

Write \(z_E,t_E\) for the original numbers of ranks with zero and two constrained endpoints. Then \(z_E\le q+h\), and \(\sum a_a=k+t_E-z_E\le k+3\) gives \(t_E\le z_E+3\). A forest with at most \(q\) leaves has at most \(q\) vertices with at least two children.

Mark a low vertex unless all three conditions hold:
* it is unary and its child is double;
* its original \(d_a=a_a=1\);
* both original constrained tokens have their two equal neighbors of low rank.

The last condition fails for at most \(4h\) vertices, since each offending token consumes one distinct gap between consecutive occurrences of a high rank (at most four per high rank). A vertex with a double child automatically has original \(d_a=1\) and \(a_a\ge1\). Therefore the number \(p\) of marks obeys
\[
 q\le p\le\min(N,q+q+t_E+4h)\le\min(N,11q).
\]
Every leaf is marked. For any subtree \(v\), let \(n_v,p_v\) count vertices and marks and \(Q_v\) count adjacent-equal gaps in its component word. For an unmarked vertex the two constrained tokens retain their original immediate equal neighbors until that maximum is removed (these neighbors are smaller low ranks in its component). They split two distinct equal gaps in the unique child. The three remaining maximum tokens create at most two new equal gaps. Hence \(Q_v\le Q_{\rm child}\). At a marked vertex inserting a five-copy rank creates at most four new equal gaps, and can only delete old equal gaps. Thus
\[
 Q_v\le\sum_{\rm child}Q_i+4\quad\text{if marked},\qquad Q_v\le4p_v
\]
by induction. This argument does not assert that a projection deleting arbitrary high ranks is itself saturated.

## 2. Compatible-pair losses: generic and resource potentials

At any component word \(V\) of length \(5n_V\), two distinct internal gaps \(i<j\) are compatible if their active sets are disjoint. Any double placement of a new maximum must be compatible by 1221 avoidance. Orient the pair by the outside endpoint: if that endpoint is to the right of the double child, rank pairs in decreasing first coordinate, breaking ties by second coordinate; if to the left, rank in increasing second coordinate, breaking ties by first. Ranks start at 1.

Consider an edge \(V\to U\) of the forest. The old internal gaps inject in order into parent internal gaps immediately after each retained left token. The active old ranks at these images are exactly the old active ranks. No old incompatible pair can become compatible. Define \(P(V)\) to count all compatible internal gap pairs, and \(R\) to count old compatible pairs whose images become incompatible. With \(\ell_V=5n_V\),
\[
 P(U)\le P(V)-R+(\ell_U-\ell_V)\ell_U.
\]
For a double placement of rank \(r\), every compatible pair with strictly preceding primary coordinate is destroyed: both image gaps lie in the new maximum's span, because the other endpoint is outside the child. At most \(\ell_V\) pairs tie in the primary coordinate. Hence \(r\le R+\ell_V\).

Choose one heavy child per nonleaf (largest \(n\), fixed tie rule). For a generic double placement at a marked node encode \(r=(u-1)D+w\), \(1\le w\le D\), with \(D=\ell_U\) on a heavy edge and \(D=\ell_V\) otherwise. Heavy quotients satisfy \(u\le R/\ell_U+2\), light ones \(u\le \ell_V\). Along any heavy path, lengths are nondecreasing upwards and
\[
 \sum (P(V)-P(U))/\ell_U\le P(V_{\rm bottom})/\ell_{\rm next}\le \ell_{\rm bottom}/2.
\]
The remaining terms telescope in the lengths. The sum of lengths at tops of heavy paths (roots and light children) is at most \(5N(1+\log_2N)\): each vertex belongs to at most \(1+\log_2N\) such subtrees. Thus the sum of all generic quotients is at most \(C N L\).

For resource placements (unmarked unary vertices), use instead the potential \(\mathcal P(V)\) counting compatible pairs of **equal gaps**. Only unselected equal gaps inject into parent equal gaps; every selected equal gap is lost. Count destroyed compatible pairs \(\mathcal R\) including those involving lost gaps. Again incompatible survivors cannot become compatible. Now choose a heavy child with largest \(p_V\), tie by order. Additional equal gaps relative to its surviving slots number at most \(4\sum_{\rm light} p_i+4\le4(p_U-p_V+1)\), while \(Q_U\le4p_U\). Consequently
\[
 \mathcal P(U)\le\mathcal P(V)-\mathcal R+16p_U(p_U-p_V+1).
\]
Dividing by \(p_U\) and summing heavy paths telescopes the potential differences (even if \(p\) stays constant): the initial term is at most \(8p_{\rm bottom}\). The increases \(p_U-p_V\) telescope and the extra 1 contributes at most \(N\). Top-path mark totals sum to at most \(p(1+\log_2p)\). Therefore
\[
 \sum_{\text{heavy edges}}\mathcal R/p_U\le C(N+pL).
\]
Every unmarked vertex is unary, so its double edge is heavy for both rules and \(p_U=p_V\). Its two placements split equal gaps, and their rank in the compatible-equal-gap pair list obeys \(r\le\mathcal R+Q_V\) by the same strict-primary-coordinate argument (deleted slots are already lost). Encode with \(D=p_U=p_V\); its quotient is at most \(\mathcal R/p_U+5\). The sum of resource quotients is at most \(C(N+pL)\).

## 3. Hook cancellation and two resource factors

Count low words equipped with mark flags for fixed \(N,p,q\). Encode the ordered component forest (at most \(4^N\) possibilities), its heap labeling (exactly \(N!/\prod_v n_v\), since each component maximum is removed first), and mark flags (at most \(2^N\)). Record the regions of each deleted maximum's five copies: the ordered children and the gaps before, after and between them. The product of region choices over all vertices is at most \(C^N\), since a vertex of degree \(j\) has \((2j+1)^5\) possible records and \(\sum j\le N\). Empty-gap locations are then fixed. A single child-internal insertion is indexed among at most \(5n_V\) gaps. Double insertions use the quotient/residue codes above. This determines the low word uniquely by bottom-up decoding: children, their active-gap pair lists, orientation and denominators are known before inserting the maximum. Some formal codes are invalid and may be discarded. The mark flags may depend on the high-rank interleaving; encoding them explicitly avoids assuming they are intrinsic to the low word.

The product of residue bounds, together with the single-slot bounds, is at most
\[
 C^N\prod_{v\text{ nonroot}} n_v\ \prod_{u\text{ unmarked}}\frac{p_{\rm child}}{n_{\rm child}}.
\]
Indeed a generic heavy denominator \(5n_U\) is at most \(5(j+1)n_V\) and \(\prod(j+1)\le2^N\); unused edges can be overbounded by \(5n_V\); an unmarked unary edge uses \(p_V\) in place of \(n_V\). Hook factors cancel except root factors, which can be discarded. For unmarked \(u\), \(p_V=p_u\) and \(n_V=n_u-1\), so its remaining factor is at most \(2p_u/n_u\).

For clarity, the following telescoping inequality is essential, not a heuristic independence assumption. Set \(f(n,p)=n\log(n/p)\). This is the convex homogeneous perspective of \(-\log\) and hence is subadditive; directly, \(\sum n_i\log(n_i/p_i)\ge(\sum n_i)\log((\sum n_i)/(\sum p_i))\) by weighted Jensen. At a marked vertex \(f(n_u,p_u)\le\sum f(n_i,p_i)+f(1,1)=\sum f(n_i,p_i)\). At an unmarked unary vertex,
\[
 f(n_u,p_u)-f(n_u-1,p_u)\le \log(n_u/p_u)+1
\]
by differentiation in \(n\). Summing the node differences and applying the same Jensen inequality across forest roots yields
\[
 \sum_{u\text{ unmarked}}\log(n_u/p_u)+N\ge N\log(N/p).
\]
Thus the leftover product is at most \(C^N(p/N)^N\).

Let \(x=p/N\). There are exactly \(N-p\) resource double quotients and \(p-q\) generic double quotients. The preceding sum budgets, stars-and-bars and \(\binom ab\le(ea/b)^b\) show that the numbers of vectors are at most \(C^N(1+xL)^{N-p}\) and \(C^N L^{p-q}\) respectively (use \((N/d)^d\le e^{N/e}\) for a positive number \(d\) of quotients; empty vectors cause no problem). Therefore
\[
 \#\text{marked low words with given }N,p,q
 \le N! C^N x^N(1+xL)^{N-p}L^{p-q}
 \le N! C^N L^{N-q}(x+1/L)^{2N}.
\]
For the last inequality, factor \(L^{-q}[x(1+xL)]^N[L/(1+xL)]^p\), use \(L/(1+xL)\le1/x\), \(x^{-p}\le e^{N/e}\), and \(x(1+xL)\le L(x+1/L)^2\). The two powers of the defect fraction come from different sources: the residue hook cancellation and the resource quotient budget.

## 4. Restoring high ranks; sharp optimization

The high-rank projection is an arbitrary five-regular 1221-avoider; by [Agent 51 exposed-triple growth theorem](exposed-triple-growth-agent51.md) its standardized count is at most \(h!(CL)^h\) (take 1 for \(h=0\)). Choose the high rank set and its interleaving with the low word in at most \(\binom kh 2^{5k}\) ways. The factorials cancel to \(k!\). Because \(h\le q\) and \(N\ge k/2\), we have \(x\le22 q/k\). With \(y=q/k\), \(s=y+1/L\), one can bound \((x+1/L)^{2N}\le C^k s^{2k}\): if \(s<1\), the additional \(s^{-2h}\le y^{-2q}\le e^{2k/e}\); if \(s\ge1\) the bound is immediate. Summing the polynomially many \(h,p\) choices gives the class bound
\[
 U_5(k;q)\le k! C^k L^k\left[(y+1/L)^2e^{-y\log L}\right]^k.
\]
For large \(L\), the maximum over \(y\ge0\) of the bracket is at \(y=2/\log L-1/L\), and is \(O(T^{-2})\). Sum over the at most \(k\) choices of \(q\) to obtain the desired upper bound.

For the matching lower bound use the explicit all-free-rank saturation-preserving binary shuffle construction of [regular saturation threshold](regular-saturation-threshold-agent107.md), section on regular five. There the binary schedule has depth \(D\asymp\log k\) and reserve fraction \(\alpha=1/\log D\); it constructs at least \(k!\exp(k\log\log k-2k\log\log\log k-O(k))\) words, all with a free run at every rank. Its two slot reservoirs of fraction \(\alpha\) yield precisely the two \(\log\log\) penalties matched above. Combining the already-proved constructive lower bound with the new upper proves the stated sharp two-sided estimate. No assumption of existence of any asymptotic constant is needed.

For the probabilistic statement divide the class upper bound by the lower bound for either class. With \(t=yT\) this gives at most \(C^k[(t+T/L)^2e^{-t}]^k\). Choose a sufficiently small fixed \(c_1>0\) and sufficiently large fixed \(C_1\) so that the bracket times \(C\) is bounded by \(1/2\) outside that interval for all sufficiently large \(k\). Summing over \(q\) proves exponential tails. Then \(h\le q\), original zero-interior count \(\le q\), and \(z_E,t_E=O(q)\). The equal-gap count is \(Q=z_E-t_E+3\le2q+3\). Thus all but \(O(q)\) original ranks have exactly one constrained interior and one constrained endpoint.

## 5. Checks, scope and review

The diagnostic [regular_five_entropy_agent107.py](../sims/regular_five_entropy_agent107.py) checks literal marking, word decoding, both pair-loss inequalities, both heavy-path budgets and the hook entropy inequality on 10,365 independently event-enumerated saturated words through k=4 and 120 seeded recursive examples through k=60. High-rank/resource/generic/both-code examples observed: 7051/506/26/25. The seven scalar arithmetic side lemmas in [RegularFiveEntropy107.lean](../sims/RegularFiveEntropy107.lean) kernel-check under Lean 4.36 with standard axioms only. These tests are diagnostics; the upper bound is analytic and does not rely on finite enumeration.

The original 1221 exact enumeration has an external solution; this result resolves the separate saturated regular-five sharp growth companion, not another original problem. A bounded targeted literature search (2026-12-12) surfaced general multiset avoidance/Gray codes (e.g. https://arxiv.org/abs/2508.16039), fixed-k regular-word pattern papers and the original enumeration, but not this sharp saturated five-regular correction. This is not exhaustive priority verification. Independent review should focus on the resource-mark charging, the surviving-gap injection with deleted slots, and the convex hook-factor telescope. No independent review or novelty certification is claimed yet.
