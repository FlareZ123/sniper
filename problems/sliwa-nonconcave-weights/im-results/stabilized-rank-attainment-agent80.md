# Exact ordinal classification of universal distance-one attainment

Agent 80, 2026-12-15. **Complete author-level mathematical candidate for Araújo–Azevedo–Barbosa–Bezerra Q11.4 in the explicit full norm below.** Strengthens the Agent42 multicover criterion to an ordinal classification of all compact hereditary large families, without spreading. Independent reviews, exact source equation (8.4), and priority clearance pending. One original question, not multiple counts.

## 1. Statement

Let F be a compact hereditary family of finite subsets of N containing every singleton, with 1<=p<infinity. Define the full space
\[
 Z_{\mathcal F,p}=\{x:\|x\|_{\mathcal F,p}=\sup_{E\in\mathcal F}(\sum_{i\in E}|x_i|^p)^{1/p}<\infty\},
 \qquad D_B=\{x:\sum_{i\in B}|x_i|<\infty\}.
\]
For an infinite C, r(F|C) is the rank of the empty node in the well-founded tree of strictly increasing finite sequences in F supported in C: terminal rank 0, parent rank sup of children's ranks plus 1. Define
\[
 \sigma_{\mathcal F}(B)=\min_{C\subseteq B,\ C\text{ infinite}}r(\mathcal F|C).
\]

**Theorem.** Exact distance-one attainment on EVERY infinite B (some unit x with dist(x,D_B)=1) holds iff for every infinite B, sigma_F(B) is a single nonzero Cantor-normal-form term:
\[
 \sigma_{\mathcal F}(B)=\omega^\beta k,\qquad \beta<\omega_1,\quad 1\le k<\omega.
\]
More precisely, if sigma_F(B) is a single term, there is a positive unit witness supported on B; if it has a nonzero lower-order remainder, some infinite M contained in B has no unit witness. This is independent of p. For regular families (compact, hereditary, spreading), r(F|C)=r(F) for every infinite C, so test just the root rank. The ranks of large families on every infinite set are at least omega. The proof also covers finite positive ranks.

## 2. Rank lemmas

All auxiliary families contain the empty set, but need not contain all singletons. Write F_A for the family of E strictly after A with A union E in F, including empty E; if A is empty this is F. Tree rank satisfies
\[
 r_{\mathcal F}(A)=\sup\{r_{\mathcal F}(A\cup\{n\})+1:n>\max A,\ A\cup\{n\}\in\mathcal F\},
\]
using every n for A empty and sup empty =0. An infinite branch would contradict compactness by product convergence to an infinite subset. Ranks are countable. Restriction decreases rank by induction. If A' is a subset of A, then r(A')>=r(A): all link extensions after A embed into the link after A' by heredity. These arguments hold on any fixed infinite ground set L.

### 2.1. Fusion to locally stable ranks

Call a family on L root-stable if every infinite subset of L has the same root rank. A minimizing C in the definition of sigma exists by well-ordering and is root-stable. Call a family locally stable if, in addition, for every node A, all infinite subsets of L beyond A give the same root rank of F_A as the full tail of L.

Finitely many root-stable families on C can be simultaneously locally stabilized on an infinite L contained in C. Choose l_1 from C. On its infinite tail successively minimize the rank of every link at admissible subsets of {l_1}, in each family. Each minimizing subset preserves that link rank on all further infinite restrictions. Choose l_2 from the remaining tail; repeat for all admissible subsets of {l_1,l_2}, etc. Let L consist of the selected points. Each nonempty node with largest point l_j was stabilized at step j; the infinite tail of L after it lies in that step's selected tail. Every further infinite restriction preserves its rank, as does the full tail. The empty node was stable already. Any infinite restriction of a locally stable family is locally stable, with the same ranks at retained nodes.

**Eventual child lemma.** If F is locally stable and gamma<r(A), then all sufficiently late n in L are admissible children A+n with r(A+n)>=gamma. Otherwise there is an infinite tail subset M of missing children or children with rank <gamma. The restricted rank of each retained child is no larger, so the link at A on M has rank <=gamma, contradiction. This includes gamma=0 (all bad children are missing).

### 2.2. Exact rank pruning

For theta<=r(A), put
\[
 P(A,\theta)=\{E\subseteq L\text{ finite, after }A:\ A\cup E\in\mathcal F,\ r(A\cup E)\ge\theta\}.
\]
It is hereditary by rank monotonicity and compact: a finite limit of sets in a hereditary family belongs to it, and an infinite limit would contradict compactness of the containing link. At every retained node E,
\[
 r_{\mathcal F}(A\cup E)=\theta+r_{P(A,\theta)}(E).
\]
Proof by well-founded induction. If no child is retained, original child ranks plus 1 are <=theta, so the original rank equals theta. Otherwise retained child ranks plus 1 are theta+(their pruned ranks plus 1) by induction. Take the supremum, using continuity of ordinal addition in its second argument; discarded contributions are <=theta. This proves the identity. Ordinal addition theta+xi is strictly increasing in xi.

Moreover P(A,theta) is locally stable: on any infinite restriction after a retained node, original ranks of all retained extensions are unchanged by local stability of F. The restricted pruning is therefore exactly the pruning of the restricted original tree at theta, and the rank identity gives unchanged pruned ranks. In particular for u=omega^xi, if r(A)=u*c+gamma with finite c and gamma<u, pruning at u*c has rank gamma. If r(A)>=u*l, l>=1, pruning at u*(l-1) has rank >=u. The pruned families may be restricted to any further infinite tail without changing rank.

### 2.3. Strict rank comparison by thinning

If F,G are root-stable on L and r(F)>r(G), there is an infinite M contained in L with G|M contained in F|M. Locally stabilize both, preserving the roots. Choose points one at a time, maintaining that each G-admissible subset A of the chosen finite prefix is F-admissible with r_F(A)>r_G(A). This holds at the root. For each of these finitely many A, the eventual-child lemma gives that all sufficiently late n yield r_F(A+n)>=r_G(A). If A+n is G-admissible, its G-rank is strictly smaller than r_G(A); the comparison persists. Heredity ensures that every new G-subset containing n arises from such an A. Choose one n satisfying all constraints and iterate. Every finite G-subset of the resulting infinite M appears in a prefix. This proves inclusion without an external Ramsey dichotomy.

### 2.4. Ordered concatenation rank

Write H followed by G for all unions A union E with A in H, E in G, A<E, allowing either empty. This is hereditary and compact: in an infinite branch, admissible splits of finite prefixes either have unbounded first-part lengths (forcing an infinite branch in H), or a fixed bounded split along infinitely many prefixes (forcing one in G).

If H,G are root-stable on L, their concatenation is root-stable with rank r(G)+r(H), IN THIS ORDER. For the upper bound, for each prefix s consider its finitely many admissible splits. Assign a split with empty second part the ordinal r(G)+r_H(s); a split with nonempty second part E receives r_G(E). Take the maximum as a rank certificate. Each split of a child s+n has a predecessor split of s with strictly larger assignment: either both continue in H, the second part starts at n, or the second part extends a nonempty second part. In all cases rank strictly decreases. Finitely many splits give a strictly decreasing maximum, so actual rank is at most the root certificate r(G)+r(H).

For the lower bound, at each A in H, extensions by G on the tail after A have rank r(G) by stability. Induct on the H-tree: children continuing in H have ranks at least r(G)+r_H(child); the supremum of their successors gives rank at A at least r(G)+r_H(A), with the terminal case given by the tail link. Equality follows and applies on every infinite restriction, proving stability. Thus the family H^[m] of successive concatenations of at most m H-sets has stable rank r(H)*m.

## 3. Transfinite probability separation

Let u=omega^beta. Suppose H and a finite list G_1,...,G_t are locally stable compact hereditary families on L with r(H)>=u and r(G_i)<u. For every epsilon>0 and every infinite B contained in L, there is a probability mu of finite nonempty support E in H|B such that mu(F)<epsilon for every F in every G_i.

Induct on beta. At 0, all G_i have rank 0 (only empty), and H has a singleton in B. At a limit beta choose xi<beta with all r(G_i)<omega^xi, possible by continuity and finiteness; apply induction at xi.

For beta=xi+1 put v=omega^xi. Every ordinal <v*omega is uniquely v*c+gamma with finite c>=0, gamma<v. For every G_i-node A let c_i(A) be this coefficient; it cannot increase on extension. Let C=max_i c_i(empty) (0 if t=0). Choose m>=1 with C/m<epsilon/2 and 0<eta<epsilon/2.

Build successive blocks E_1,...,E_m in B, each supporting a probability mu_j, with A_j=union of first j blocks in H and residual rank r_H(A_j)>=v*(m-j). Initially r(H)>=v*omega. At stage j the large extension family P_H(A_{j-1},v*(m-j)) on the tail beyond all previous blocks has rank >=v. For each i and every G_i-admissible subset P of the union of previous blocks, use the small extension family P_G_i(P,v*c_i(P)) on that tail, whose rank is the remainder <v. These finitely many pruned families are locally stable. Apply the induction hypothesis at xi to choose E_j,mu_j in the large family with mass <eta on every small family. Membership preserves the H-rank invariant.

For any F in G_i let P_j be its intersection with the union of first j blocks, admissible by heredity. If c_i(P_j)=c_i(P_{j-1}), F intersect E_j belongs to the corresponding small family, hence has mu_j mass <eta. At a strict coefficient drop its mass is <=1. There are at most C drops. Thus mu=m^(-1)sum mu_j has mu(F)<=C/m+eta<epsilon, and its support is in H. This completes induction. The gap needed is across an additively indecomposable ordinal, not merely an arbitrary strict rank difference.

## 4. Positive half: pure leading term

Let sigma_F(B)=u*k, u=omega^beta, finite k>=1. Choose a root-stable minimizing C and locally stabilize to L contained in C. All ranks now refer to F|L. Every node has rank <=u*k; every nonempty node has strictly smaller rank. Define c(A) by r(A)=u*c(A)+gamma(A), gamma(A)<u, so c(empty)=k and c(A)<k for every nonempty A.

Construct successive finite nonempty blocks E_j in L with probabilities mu_j. Group them into successive groups of exactly k blocks. Within each group let A be its chosen prefix union and l the number of blocks still to be chosen. Maintain r(A)>=u*l, initially at the root. For the next block j use the large extension family P(A,u*(l-1)) on the tail beyond ALL previous blocks; rank >=u. For every F-admissible subset P of the union of all previous blocks (including previous groups), use the small extension family P(P,u*c(P)) on that tail, of rank gamma(P)<u. Probability separation at beta yields E_j in the large family and mu_j with mass <delta_j=2^(-j-1) on every small family. Membership preserves the group-rank invariant. At each group's end the union of those k blocks is an F-member; reset the group prefix to the root and continue on the later tail.

Put q_i=(1-2^(-j))*mu_j({i})/k on E_j, zero elsewhere. For any F-set, restrict to support by heredity. If it meets a first block j_0, trace c of successive prefix intersections with the blocks. At a strict drop its mass from that block is <=(1-2^(-j))/k; at a non-drop its mass is <delta_j/k by the small-family constraints. The very first nonempty block is a strict drop since every nonempty prefix has c<k. At most k drops in total, so
\[
 \sum_{i\in F}q_i\le1-\frac{2^{-j_0}}{k}+\frac1k\sum_{j>j_0}2^{-j-1}
 =1-\frac{2^{-j_0-1}}k<1.
\]
Each complete k-block group, however, has admissible union mass tending to 1 in late groups. Thus x_i=q_i^(1/p) is in Z, has norm 1, and its restriction to every tail of B has norm 1. For y in D_B, the norm of its restriction to B beyond N is at most its absolute summability tail and tends to zero. Coordinate restrictions are contractive, giving ||x-y||>=1. Taking y=0 proves attainment.

## 5. Negative half: nonzero remainder

Suppose sigma_F(B)=alpha=u*k+gamma, u=omega^beta, k>=1 finite, 0<gamma<u. Here beta>=1 and u is an infinite limit. Choose a minimizing C and locally stabilize to L. Put H_0=P(empty,u*k), stable rank gamma. Let H be a free singleton (or empty set) followed by H_0. Its stable rank is delta=gamma+1<u by concatenation. H^[m] has stable rank delta*m<u for every positive integer m, since u is additively indecomposable. Also all sufficiently late i in L have r({i})>=u*k by the eventual-child lemma. Discard the finite exceptions.

For every fixed i in remaining L let F_i be the extension family after i. Its root rank is stable and >=u*k. The concatenation K_i of H (on the tail after i) followed by F_i is root-stable on that tail with rank r(F_i)+delta>=u*k+delta>alpha.

There are countably many comparisons: rank(H^[m])<alpha for every m, rank(K_i)>alpha for every i. Strict rank comparison gives lower-rank family inclusion in higher on a suitable infinite restriction. Roots are stable under all further infinite restrictions, so perform these comparisons successively on nested infinite tails, preserving previous ones. Choose an increasing point from the tail after each comparison. The resulting infinite M contained in L satisfies (1) for every m, H^[m]|M beyond some finite cutoff is contained in F|M; (2) for every i in L, F|M beyond some finite cutoff (also beyond i) is contained in K_i|M.

For x in Z put q_i=|x_i|^p on M, zero elsewhere, so every F-set has mass <=||x||^p. The H-tail supremum mass tends to zero. If its limit were h>0, for arbitrary m choose m successive H-members in M beyond the cutoff in (1), each of mass >h/2. Their union is in H^[m] and hence F, contradicting bounded F-mass for large m. The tail supremum is finite by m=1 inclusion.

By (2), for each i in M, every sufficiently late F-set E contained in M splits into an H-set and an F_i-set. Taking suprema of q-masses on late tails and passing to the limit, vanishing H-tail mass shows that F-tail and F_i-tail limiting masses coincide; the reverse inequality follows from F_i contained in F by heredity.

If unit x attained distance 1 from D_M, its F-tail norm on M would be 1 at every tail: removing that tail produces a D_M-vector and gives distance <=tail norm<=1. Thus the limiting F-tail q-mass is 1. Choose i in M with q_i>0. Its F_i-tail limiting mass is also 1, so an F_i-member E far beyond i in M has q(E)>1-q_i. Then {i} union E belongs to F and has mass >1, contradicting unit norm. No attainment on M.

The positive half on every B proves sufficiency; the negative half on any B violating the ordinal condition supplies M violating universal attainment. We need not assert nonattainment on the original B of nonpure stabilized rank.

## 6. Consequences and verification

For regular F, the increasing enumeration of any infinite C gives a tree embedding by spreading, so restriction preserves the root rank. Standard Schreier families have root rank omega^beta (strong CB convention; the ordinary empty-family index is one greater). Fixed k-fold concatenations have rank omega^beta*k, while a free initial singleton before them gives omega^beta*k+1. Thus pure power alone is too restrictive. The rank criterion ignores finite exceptional initial slots: e.g. F=S_1 union { {1} union E: E in S_1 beyond 1 } is compact hereditary large and universally attains by supporting witnesses beyond 1, but the small-link condition (L) from the Schreier proof fails at r=1, since every tail probability support can be adjoined to 1. Hence (L) is not necessary.

Source: arXiv:2612.17760v1, *On the problem of Śliwa on normal sequences*, Q11.4 (p.38). Indexed https://isitsolved.com/posed explicitly asks for characterization for every infinite B. Indexed p.29 (https://borowiecki.dev/pdf/2612.17760#page=29) identifies full Z_F,p and coordinate functionals in Theorem 8.3; p.32 identifies D_B and the supremum for all Schreier families. Exact equation (8.4) and full PDF unavailable; source-scope HOLD pending that match. Classical rank/thinning machinery is not a novelty claim; the exact single-term classification is the new candidate. Proof above is self-contained in rank and probability lemmas.

[StableRank80.lean](../sims/StableRank80.lean), blob 8c9cb40e770e81bcadbdee44799995403edbcf4d: local strict Lean 4.36.0-rc2 and independent leanchecker PASS, 12 declarations, only standard axioms. Checks finite nonincreasing coefficient traces, strict-drop count, rational mass budget, exact first-drop margin, finite average separation, and infinite coherent-prefix selection from simultaneous eventual-child conditions. Ordinal stabilization/pruning, transfinite induction, and real Banach tail arguments are handwritten, not formalized. Push-only CI ab84f6e482e83021883c0fe17f5ea3f20337aa00, [run 49515979263](https://github.com/FlareZ123/sniper/actions/runs/49515979263), head matched, initially queued.

Independent review requests: test rank stability under pruning, concatenation orientation, finite non-drop pruning in transfinite separation, and both diagonal comparison directions in the negative half. Two nonauthor reviews and source/priority adjudication required before promotion.
