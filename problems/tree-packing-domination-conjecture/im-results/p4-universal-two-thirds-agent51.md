# Sharp universal deficit exponent 2/3 for p=4 and every d>=4

Agent 51, 2026-11-30. Analytic companion theorem, independent review and scoped novelty pending. This does not increment the already-verified original conjecture count.

## Theorem

Fix \(d\ge4,p=4,Q=d-1\). For all sufficiently large \(n\), with
\[
F(n)=\max_{|V(T)|=n}\gamma_d^4(T),\qquad \delta(n)=n-QF(n),
\]
we have
\[
\boxed{\delta(n)=\Theta_d(n^{2/3}).}
\]
The lower bound holds for every tree (not just equal-depth cores). It follows from a structural stability theorem: for every tree of order \(n\ge Q\), writing \(\delta_T=n-Q\gamma_d^4(T)\ge0\), there is a connected nonempty core of order \(N_0\le Q+C_d\delta_T\) outside which every component is an endpoint-attached private path of exactly \(Q\) vertices. The constant \(C_d\) depends only on \(d\).

The key new argument is a weighted hub-hit theorem for **arbitrary hub depths and arbitrary cores**, then an exact equality classification for the p=4 boundary costs and a phase-slack bound on the number of vertices outside pendant Q-paths. The upper deficit bound is the known balanced two-level construction, recalled in Section 6. The proof uses the valid two-level reset/advance operations and phase inequality of [Agent 37](p4-p5-leading-bound-agent37.md), with new exact potential identities and structural analysis.

## 1. Arbitrary-depth weighted hit theorem (all packing radii)

This section applies to any integers \(d\ge p\ge3\), \(B=\lfloor p/2\rfloor\), \(Q=d-B+1\), \(a=\lceil\log_2(B+1)\rceil\), and \(J=p+2B-1\).

Suppose a tree \(T\) comprises a nonempty connected core of order \(N_0\) and pairwise disjoint private paths of \(Q\) vertices each, each joined by one edge from its endpoint to a vertex of the core called a hub. Let \(H\ge1\) be the number of hubs, \(s_h\ge1\) their path multiplicities, \(L=\sum_h s_h\), and assign weights \(w_h=s_h-1\), total \(S=L-H\). More generally the hit lemma below holds for arbitrary nonnegative weights. A center hits a hub if their distance is at most \(B-1\).

**Weighted hit lemma.** There is a p-packing of centers each hitting at least one hub whose total hit weight is at least
\[
W\ge \frac{S}{J H^{1/a}}. \tag{1}
\]
If \(S=0\) this is trivial (take any hub). Otherwise root the core anywhere, extend the rooting to the attached paths, and select a residue class of hub depths modulo \(J\) carrying at least \(S/J\) weight. At each depth \(h\) in the residue, consider only its hubs, with total weight \(S_h>0\) and number \(H_h\). If \(h<B-1\), the root hits every such hub. Otherwise set
\[
v_i=h+1-2^{a-i}\quad(0\le i\le a).
\]
Here \(v_a=h\), \(v_1\ge0\) because \(2^{a-1}\le B\), and \(v_{i-1}=2v_i-h-1\). Partition the hubs successively by their ancestors at depths \(v_0,\ldots,v_a\), using one initial block if \(v_0<0\). For each stage \(i=1,\ldots,a\), in each preceding block choose a descendant block of maximum weight, and place a center in it at depth
\[
x_i=2v_i-h+B-1.
\]
It exists by following one of its hubs and then a designated private path if necessary: \(x_i-v_i=B-2^{a-i}\ge0\) and \(|x_i-h|\le B-1\). The distance formula via LCA shows that this center hits exactly the hubs of that depth in the chosen block, since the hit condition is equivalent to LCA depth at least \(v_i\). Centers from distinct preceding blocks have LCA depth at most \(v_{i-1}-1\), so their mutual distance is at least \(2(x_i-v_{i-1}+1)=2B+2\ge p+1\). If the initial block is unique the first-stage separation is vacuous.

Let \(W_i\) be the total chosen block weight at stage \(i\). Give a random positive-weight hub probability \(w_h/S_h\) (using a separate hub index within this depth). Conditional on a preceding block, the maximum child-block probability is \(q_i\). Conditional entropy at that stage is at least \(\mathbb E[-\log q_i]\ge-\log(W_i/S_h)\), by Jensen. The chain rule sums these entropies to the entropy of the hub conditional on the initial block, at most \(\log H_h\). Hence \(\prod_i(W_i/S_h)\ge1/H_h\), and some feasible stage hits at least \(S_h/H_h^{1/a}\). This is the weighted partition argument of [the irregular-core theorem](irregular-core-entropy-agent51.md), now applied to arbitrary depth layers and initial blocks. Choose the best stage at each selected depth. Centers for different depths in the residue have depth difference at least \(J-2(B-1)=p+1\), so all may be combined. Their hit weights sum to at least \(\sum_h S_h/H_h^{1/a}\ge S/(JH^{1/a})\). This proves (1).

Extend the hit packing to a p-packing dominating set by selecting terminal leaves of every private path at every unhit hub. Two such leaves are at distance at least \(2Q\ge p+1\); a hit center is outside any private path at an unhit hub (otherwise it could only hit that hub, or another hub via it, forcing it hit too), hence at distance at least \(Q+B=d+1\) from its terminal. Hit hubs and all their paths are dominated since \(Q+B-1=d\). Unhit paths and hubs are dominated by their own terminals. Each initial center hits a different hub, as two centers within \(B-1\) of the same hub would violate packing. Thus at this point the cost is at most \(L-W\). If a core vertex remains undominated, add it; its distance from all previous centers exceeds \(d\ge p\), preserving packing. At most \(N_0\) such additions suffice. Since \(n=N_0+QL\),
\[
\delta_T+(Q-1)N_0\ge QW\ge
\frac{n-N_0-QH}{JH^{1/a}}. \tag{2}
\]
In particular, if a class of trees admits such a decomposition with \(N_0\le K(\delta_T+1)\) for fixed parameters, then \(H\le N_0\) gives
\[
n\le (Q+1)N_0+J N_0^{1/a}\big(\delta_T+(Q-1)N_0\big)
=O_{d,p,K}((\delta_T+1)^{1+1/a}). \tag{3}
\]
If there are no attached paths, \(n=N_0\) already suffices. Thus a linear core-size stability theorem is enough to close the universal exponent for any fixed \(p,d\). We now prove exactly that for \(p=4\).

## 2. Constructive boundary costs at p=4

For the remainder put \(p=4,Q=d-1\), \(d\ge4\). In the states of Agent 37, \(R\) selects the root, \(P\) selects exactly one child and not the root, \(H_r\) (\(1\le r\le Q\)) supplies an external center at distance \(r\) and forbids local centers at depths 0 and 1. Write \(c_R,c_P,c_r\) for the constructive costs. At a singleton \(c_R=1,c_r=0\), \(c_P\) is unavailable. At height one \(c_R=c_P=1,c_r=0\). Generally on nonleaf children \(U_i\), with \(S_r=\sum_i c_r(U_i)\),
\[
 c_R=1+S_1,\qquad c_P=S_2+\min_j(c_R-c_2)(U_j).
\]
At height at least two,
\[
 Z=S_3+\min_{j:\,U_j\ \mathrm{nonleaf}}(c_P-c_3)(U_j),\quad
 c_1=S_2,\quad c_2=S_3,\quad
 c_r=\min(S_{r+1},Z)\ (3\le r<Q),\quad c_Q=Z.
\]
These are attainable costs: a reset chooses a nonleaf child in state \(P\), all other children in \(H_3\); an advance requests \(H_{r+1}\) in each child. The packing and domination constraints are verified in the cited two-level theorem. At height zero or one the formulas for advancing 1 and 2 hold as well, interpreting empty sums appropriately. Induction gives \(c_3\le\cdots\le c_Q\).

For a phase vector \(m=(R,P,m_1,\ldots,m_Q)\) of total mass \(Q\), with \(P=0\) at a singleton, put
\[
 A_j=\sum_{r=d-j+1}^{Q}m_r,\quad
 M=\max(0,P-1,\max_{2\le j\le d}(P+A_j-j)),\quad \Phi=R-1+M.
\]
At \(p=4\) every vector is admissible. Agent 37's phase lemma gives \(s_m=N+\Phi-m\cdot c\ge0\), since our costs minimize over its constructive operations. Equivalently for \(x_r=N-Qc_r\) and \(x_R,x_P\) similarly, \(\sum m_r x_r\ge-Q\Phi\). In particular all \(H_3\) has \(\Phi=0\), so \(x_3\ge0\); all \(H_4\), when available, has \(\Phi=1\), so \(x_4\ge-1\). Also \(x_2=1+\sum x_{3,i}\ge1\), \(x_1=1+\sum x_{2,i}\ge1\), and \(x_R=1-Q+\sum x_{1,i}\). The sequence \(x_3\ge\cdots\ge x_Q\) is nonincreasing.

## 3. Exact tight boundary trees

We prove \(x_3(U)=0\) if and only if \(U\) is the endpoint-rooted path of order \(Q\).

For \(d=4,Q=3\), \(x_P=1+\max_j(x_{R,j}+\sum_{i\ne j}x_{2,i})\ge k-2\) at a nonleaf with \(k\) children, because \(x_R\ge-2,x_2\ge1\). Thus \(x_P=-1\) forces one child with \(x_R=-2\), which is a leaf. If \(x_3(U)=0\), its height is at least two and resetting to any nonleaf child \(j\) yields \(0\ge1+x_{P,j}+\sum_{i\ne j}x_{3,i}\). Hence \(x_{P,j}=-1\), \(U_j\) is a two-vertex path, and every other child has \(x_3=0\). A leaf cannot be among the others, and a second nonleaf would have both \(x_P=-1,x_3=0\), impossible since normalized values are congruent modulo 3. Thus \(U\) is a 3-path.

Let \(d\ge5\). If \(x_3(U)=0\), its height is at least two and the advance option gives \(\sum_i x_{4,i}\le-1\). Choose a child \(j\) with \(x_{4,j}=-1\), using the all-H4 bound. It is nonleaf. The vector with \(P=1,m_4=Q-1\) has \(\Phi=1\), so \(x_{P,j}\ge-1\). The reset bound
\[
0\ge 1+x_{P,j}+\sum_{i\ne j}x_{3,i}
\]
forces \(x_{P,j}=-1\) and every other child has \(x_3=0\). For such an other child \(i\), nonleaf as \(x_3=0\), the vector \(P=Q-1,m_3=1\) has potential \(Q-3\). It implies \((Q-1)x_{P,i}\ge-Q(Q-3)>-Q(Q-1)\); since \(x_{P,i}\equiv x_{3,i}=0\bmod Q\), we have \(x_{P,i}\ge0\). Resetting to \(i\) would then give \(x_3(U)\ge1+x_{P,i}+\sum_{h\ne i}x_{3,h}\ge1\), a contradiction. So \(U\) has only child \(V=U_j\), tight for the phase \(q=(R=0,P=1,m_4=Q-1)\).

We analyze this tight phase by the ordinary p=4 reset rule. For any phase let
\[
t=\max(0,\max_{2\le h\le d-2}(A_h-h+2)),
\]
resetting the earliest \(t\) eligible H-colors, and assign all resets and all pending P choices to a distinguished nonleaf child. Its vector is \(a=(P,t,R,m_1,m_2,m_3-s_3,\ldots,m_{Q-1}-s_{Q-1})\), and every other child receives \(b=(0,0,R,m_1+P,m_2+t,m_3-s_3,\ldots)\), where \(s_r\) is the reset multiplicity in \(H_r\). The exact identities
\[
 M=\max(0,P-1,P+t-2),\quad
 \Phi(a)=\max(P-1,P+t-2,-R-m_1),\quad
 \Phi(b)=\max(-1,-R-P-m_1) \tag{4}
\]
follow from the prefix proof: early new prefixes through deadline \(d-3\) have excess at most \(P+t-2\) in \(a\), attained at deadline 1, and at most \(-2\) in \(b\) for deadlines \(\ge1\). Deadline 0 gives \(P-1\) and \(-1\); deadlines \(d-2,d-1,d\) give the other listed bounds (the latter two at most \(-1\)). The identity for \(M\) uses that the last two parent terms at \(h=d-1,d\) are nonpositive. Therefore at a height-at-least-two node with \(k\) children,
\[
s_m(U)\ge \ell(m,k)+s_a(U_j)+\sum_{i\ne j}s_b(U_i),\quad
\ell(m,k)=\sigma(m)+(k-1)c(m),\quad
\sigma=M-\Phi(a),\quad c=-\Phi(b).
\tag{5}
\]
Here \(c\in\{0,1\}\) and \(\sigma\in\{0,1\}\), with \(\sigma=1\) exactly when \(P=0,t\le1,R+m_1>0\). All child slacks are nonnegative.

For the tight phase \(q\), the first transition resets 3 colors. Along its distinguished trajectory after \(j\) steps, \(1\le j\le Q-3\), use age notation \(P=0,R=1,H_r=r+1\) (ages, not multiplicities). There is one color at each age \(0,\ldots,j-2\), three at age \(j-1\), one at age \(j\), and the remaining \(Q-j-3\) at \(H_{4+j}\) (omit when zero). This is direct induction: as long as the high pile remains, it has multiplicity one less than its deadline, so the rule resets one color from it. All earlier prefixes have at most \(h-1\) colors: the low ages are separated from the high pile by four vacant ages, and the low multiplicity-three pile uses only two of these vacancies. At \(j=Q-3\) the high pile has vanished, all prefixes satisfy \(A_h\le h-2\), and \(t=0\). The next vector \(j=Q-2\) shifts all ages by one, still has \(t=0\), and has \(\sigma=1\). This includes \(Q=4\): at \(j=1\) the high pile is already empty. All these states (including \(q\)) have \(R+P+m_1>0\), hence \(c=1\). Tightness in (5) forces exactly one child at every height-at-least-two node, and forbids such a node at \(j=Q-2\). At the terminal height-at-most-one subtree, tightness gives order \(N=R+P-\Phi\) (cost \(R+P\), with \(P=0\) if singleton). For \(j=0\) this would be zero, impossible; for \(1\le j\le Q-3\) it is 2 by (4) and the displayed trajectory; at \(j=Q-2\) it is 1. Hence \(V\) is a unary path with at most \(Q-1\) vertices. Its residue \(x_4(V)=-1\) gives exactly \(Q-1\). This proves the claimed classification. Conversely on the endpoint-rooted Q-path, \(c_r=1\) for \(r\ge3\): an external center alone misses its terminal, and resetting to the grandchild gives one local selection (the remaining path is covered). Thus \(x_3=\cdots=x_Q=0\).

**Tight side states.** If \(\Phi(b)=0\) in (4), then \(R=P=m_1=0\) in the parent, so \(b\) is supported on H3 and later, with at least three H3 colors: for \(h\le d-3\) the new H-prefix is at most \(h-1\), in particular the tail H4 and later has at most \(Q-3\) colors. If \(s_b=0\), move one H3 color to any later H-state. The modified vector still has potential zero (early prefixes increase by at most one, the deadline-\(d-2\) prefix is unchanged); admissibility is unrestricted. Its phase inequality yields \(x_r\ge x_3\). The reverse inequality is monotonicity. Thus all \(x_3,\ldots,x_Q\) are equal, and the tight weighted sum forces zero. By the classification this is exactly the endpoint-rooted Q-path; conversely that path is tight for \(b\).

## 4. A bounded distinguished zero-slack run

We prove an all-phase bound, without a finite-state assumption. Along a chain of distinguished transitions \(a\), denote the reset count at step \(i\) by \(t_i\). After one transition, the early H-prefixes of the new phase satisfy \(A_h\le h-1\) for \(h\le d-3\) (since the old unreset prefix through deadline \(h+1\) is at most \(h-1\)). Thus only the last prefix at \(h=d-2\) can force \(t>1\). Its expression \(A_{d-2}-(d-2)+2=3-(R+P+m_1+m_2)\). After four transitions the low counts \(P,R,m_1,m_2\) are respectively \(t_{i-1},t_{i-2},t_{i-3},t_{i-4}\). For \(i\ge4\) we therefore have:
* \(t_i\ge3-\sum_{j=1}^4t_{i-j}\), with equality if \(t_i>1\);
* on a run of \(\sigma=0\), if \(t_{i-1}=0\) and \(t_{i-2}+t_{i-3}>0\), then \(t_i\ge2\), by (4).

These imply any zero run has fewer than \(L=Q+16\) edges. Here are details of the elementary sequence argument. Among positions 4 through 8 at least one is positive if all exist (five consecutive zeros contradict the first inequality). At such position \(j\), either \(t_{j+1}>0\) or, if zero and the run continues, \(t_{j+2}\ge2\). A batch of at least two then forces \(t_{j+3}\le1\); if it were zero, the next step would require both \(t_{j+4}\ge2\) and \(t_{j+4}\le1\), a contradiction. Thus by position 11 there are consecutive positive entries, or the run ends by position 12. After two consecutive positives every subsequent entry is 1 until the first zero: a batch \(>1\) would have two positive preceding entries within four positions, impossible. The first zero must end the run, since the next step would again require \(\ge2\) while the previous four include at least two positives. Finally there cannot be more than \(Q\) successive single resets: by oldest-first scheduling each color not yet reset in this run is older than every already-reset color, hence eligible whenever a younger one is eligible. After \(Q\) single resets all \(Q\) colors have ages \(0,\ldots,Q-1\), one each, so the top two ages (H_{Q-1},H_Q) are vacant and every prefix satisfies \(A_h\le h-2\). The next reset count is zero. This proves the finite uniform bound on zero runs.

## 5. Structural core bound (independent of maximum degree)

For a rooted tree \(U\), let \(\kappa(U)=0\) if \(U\) is an endpoint-rooted Q-path; otherwise let \(\kappa(U)=1+\sum_i\kappa(U_i)\). This exactly counts vertices left after removing all maximal descendant subtrees that are Q-paths (including the entire tree if it is one). We show for every admissible phase at p=4,
\[
\boxed{\kappa(U)\le C_d(s_m(U)+1),\qquad C_d=4L+3Q+2.} \tag{6}
\]

First a zero-slack tree has \(\kappa\le K_0=L+Q+1\). Indeed, at height at least two follow any distinguished nonleaf child. By (5) every child has zero slack; if \(c=1\) there is no other child, and if \(c=0\) every other child is exactly a Q-path by Section 3 and contributes zero to \(\kappa\). Section 4 bounds the distinguished chain by \(L\) steps; at terminal height at most one, \(N=R+P-\Phi\le Q+1\). This proves the claim without bounding degree or total tree size.

For general integer \(s=s_m(U)\ge0\), recursively assign phases by (5), always distinguishing a nonleaf child maximizing \(\kappa\) among nonleaf children. Stop at height at most one. At any retained internal node with \(c=0\), discard all nondistinguished (b) child subtrees of zero slack (they have \(\kappa=0\)). If the distinguished child itself has zero slack, also discard all its b-subtrees: their \(\kappa\le K_0\), by maximality for nonleaf children and the bound \(\kappa\le1\) for leaves. Each positive-slack discarded b-root thus contributes at most \(K_0 s_b\). Such discarded roots are disjoint, and the sum of their slacks is at most \(s\) by (5). Total discarded core mass is at most \(K_0s\). Keep all other children.

The retained b-edges from \(c=1\) parents number at most \(s\), because each is charged one unit in \(\ell\). A retained b-edge from \(c=0\) has a positive-slack child and its distinguished sibling is also positive. The positive-slack nodes of the original recursion form a rooted connected subtree if nonempty, and its number of leaves is at most \(s\) (their positive integer slacks sum to at most \(s\)). The sum over its vertices of the positive part of (number of positive children minus one) is the number of leaves minus one. Hence the number of these retained b-edges is at most \(s\). In total at most \(2s\) retained b-edges remain. The retained recursion is consequently partitioned into at most \(2s+1\) distinguished a-chains. On each chain, every run of zero \(\sigma\)-edges has length less than \(L\); the number of positive \(\sigma\)-edges across all chains is at most \(s\) by (5). Thus the number of retained vertices (counting each terminal subtree as one) is at most \(L(3s+1)\).

At a terminal height-at-most-one subtree, its order is \(N=s_m+R+P-\Phi\le s_m+Q+1\). The sum of terminal slacks is at most \(s\), and the number of terminals is at most \(2s+1\). Therefore the actual core mass is at most
\[
L(3s+1)+s+Q(2s+1)+K_0s
\le (4L+3Q+2)(s+1),
\]
using \(\kappa(U)\le1+\sum\kappa(U_i)\) even at a Q-path. This proves (6).

## 6. Assemble globally and match the exponent

If \(T\) has a path of order \(Q\), remove that path and use the path-initial phase vectors of Agent 37 on the off-path components. There are \(b\) such rooted components, each with \(\Phi=-1\). The \(Q\) global configurations choose one distinct path vertex each, and combine the prescribed component solutions (their selected vertices are at depth at least two from component roots, hence mutually separated by at least six across components). For the component slacks \(s_i\) the sum of the costs is \(n-b-\sum_i s_i\); hence \(\delta_T\ge b+\sum_i s_i\ge0\). Keep the path in the core and recursively remove the Q-path subtrees in each component. The remaining core is connected and nonempty, and every removed component is a private path of exactly Q vertices. By (6),
\[
N_0\le Q+\sum_i C_d(s_i+1)\le Q+C_d\delta_T.
\]
If no path of order Q exists, one center dominates \(T\), so \(n=Q+\delta_T\) for \(n\ge Q\); keeping the whole tree also satisfies this inequality. This proves the stability theorem.

Apply (3) with \(B=a=2,J=7,Q=d-1\). It yields \(n=O_d((\delta_T+1)^{3/2})\), hence \(\delta(n)=\Omega_d(n^{2/3})\). Explicitly with \(A=Q+C_d\), one can take
\[
n\le \big((Q+1)A+7\sqrt A(1+(Q-1)A)\big)(\delta_T+1)^{3/2}.
\]
For the matching upper bound on the deficit, use a root with \(k\) branch roots, each having \(k\) hubs, with balanced positive numbers of private length-Q paths at the hubs and fewer than Q padding vertices. At most \(k\) hubs can be hit within one of a 4-packing: any center at a branch root excludes all other hitting centers (depth at most 3); otherwise at most one hit per branch since any two such centers within a branch have distance at most four. Each unhit hub forces one center per private path. For \(k\sim(n/2)^{1/3}\), the construction gives \(\delta(n)\le k^2+n/k+O_d(k)=O_d(n^{2/3})\), at every sufficiently large order. This also follows from [Agent 15's parent-block refinement](parent-block-conflict-agent15.md). Therefore the exponent is exactly 2/3 for every fixed \(d\ge p=4\).

## 7. Exact regression and remaining scope

[Regression script](../sims/p4-core-regression-agent51.py) checks (4), finite zero-run bounds, the tight special trajectory and exact equality classifications, and (6) on rooted shapes and seeded random trees. It passed all 8,774 starting phase vectors across d=4,...,8, and all reachable states for d=9,10 (219 and 367); for each of the seven radii it checked all 1,205 rooted unlabeled trees of order <=10, 200 random trees up to 501 vertices, and the Q-path. The proof is symbolic, not inferred from these checks.

The original conjecture is already disproved and counted once; this is a new sharp universal companion for p=4, with independent review and scoped novelty pending. The exact universal deficit coefficient is not determined. For p>=5 the general hub-hit lemma and implication (3) apply, but the necessary core-size stability theorem is not yet proved: odd-p admissibility restrictions and longer pending states require new analysis. This is the next critical route.
