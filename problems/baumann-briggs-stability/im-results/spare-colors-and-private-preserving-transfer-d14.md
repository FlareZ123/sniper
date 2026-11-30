# Spare-color peeling and private-preserving transfer for linear actual-excess stability

30 November 2026. Supplemental unleased research (draw 14), directed toward Issue #51. This is not an identity-signed review, a competing issue claim, or a new original-problem solution count. The branch is separate from main. The proof builds on Agent 31's full-transversal lemma and AES peeling in [t3-transversal-anchor-agent31.md](t3-transversal-anchor-agent31.md), but improves the size threshold and supplies an independent coloring-transfer method. No Lean formalization or independent review is claimed.

## Results and scope

For t=3, write H=G-complement, S a maximum clique of size r, R=H-S, N=|R|, h=k-r-1, and suppose 2<=h<r (the ordinary balanced regime h>=r is already settled). Put u=r-h, j=min(u,h), eta=1/[h(3h-1)]. Let P be the vertices of R with a singleton list of nonneighbors in S, B=R-P, b=|B|, and alpha=|P|/N. Define

    A = 8h alpha/(j eta).

**Theorem A.** At most the actual extremal excess q additions suffice if

    N >= max{2A, (4/eta)(1+A/(2u))}.

The case P empty is unconditional. In particular, without knowing alpha, if r>=2h then the sufficient order is

    N >= max{16/eta, 4/eta + 16/(u eta^2)}.

For r=2h this is O(h^3), in place of the previous sufficient 160h^5. For fixed 1<=u<=h, the leading sufficient bound is 16h/(u^2 eta^2), exhibiting a quadratic improvement with the number of spare anchor colors.

**Theorem B.** Let p=omega(R) and write T_a(m) for the balanced complete a-partite edge count on m vertices. Each of the following also suffices:

1. floor(e_R(P,B)/r) <= T_h(N)-T_p(N). A parameter-only sufficient condition is floor(N^2/(4r)) <= T_h(N)-T_p(N).
2. p<h and r >= hp/[2(h-p)] + h/2. In particular p<=h/2 always suffices. Every triangle-free residual (p<=2) suffices for h>=3, including the small orders not reached by the earlier Turan gap >=N criterion.
3. If s is the number of distinct singleton anchor colors represented in P, then r>=s+p suffices. In particular if R contains an h-clique Q with |union_{v in Q} L(v)|<=r-h, the conclusion holds. Thus an h-clique entirely of private vertices suffices for r>=2h, with no restriction on N or residual chromatic number.
4. More generally write delta_p=T_p(N)-e(R), g=T_h(N)-T_p(N), j_p=min(r-p,p), W=sum_{v in B}|L(v)|, E=e_R(P,B). The following list-sensitive inequality suffices:

    E <= W + r[D-b + g + (j_p/(2p)) delta_p].

Here D=sum_{v in R}(|L(v)|-1). This uses the actual residual Turan deficit even when p=h, as well as extra slack from lists of size at least three. It does not assert this inequality always holds.

The proofs are analytic; numerical thresholds are sufficient, not sharp. The unrestricted coefficient-one question remains open. These are companion refinements of the existing internally verified q^2 answer to Baumann–Briggs Question 21.

## 1. Exact reduction and elementary stability

Each k-set in H contains an independent triple. Since S is a maximum clique, every v in R has a nonempty list L(v) of its nonneighbors in S. The union of S with an (h+1)-clique in R would have k vertices with independence number at most two. Hence omega(R)<=h. Private vertices of the same singleton anchor are nonadjacent: if they were adjacent, together with S minus their common anchor they would form an (r+1)-clique.

We have

    e(H)=binom(r,2)+(r-1)N-D+e(R).

The sharp extremal complementary edge count is F=binom(r,2)+(r-1)N+T_h(N). The upper bound follows from D>=0 and Turan. To attain it, start with r singleton anchor parts and distribute N extras in balanced sizes over h of the r parts. Here N>=h+1 because n>=k. The largest subset of the complete multipartite graph without an independent triple has size sum min(part size,2)=r+h=k-1, so the example is feasible. Consequently

    q=F-e(H)=D+Delta,  Delta=T_h(N)-e(R).

Also b<=D. The required completion cost C_r(H) is the minimum number of monochromatic edges over all r-colorings of H: deleting such edges in H means adding edges in G to form spanning clique classes.

Recall ordinary Furedi stability: if omega(F')<=a then F' has an a-coloring with cost at most T_a(m)-e(F'), where m=|F'|. For completeness, pick a maximum-degree vertex of degree d, color its neighborhood by induction using a-1 colors, and put the remaining m-d vertices in the final color. The sum of degrees of those remaining vertices is at most d(m-d); this sum equals e(cross)+2e(remaining). Thus edge count plus coloring cost is at most T_(a-1)(d)+d(m-d)<=T_a(m). The base a=1 is immediate; empty neighborhoods cause no issue.

## 2. Private-preserving transfer (Theorem B)

Fix any p-coloring of R with internal conflict count at most delta_p, supplied by the preceding stability lemma. Its restriction to B has at most delta_p monochromatic edges. First, if desired, split j_p of the p restricted color classes, choosing those with the greatest numbers of internal edges. Each split into two colors removes at least half that class's monochromatic edges by a maximum cut (or uniform random bipartition). Hence B now uses at most p+j_p<=r formal colors and has at most

    (1-j_p/(2p)) delta_p

monochromatic edges. Indeed the chosen j_p classes contain at least j_p/p of the old internal edges, including if some classes are empty.

Randomly inject these formal colors into the r anchor labels, with each formal color uniform among the anchors. Give each vertex of S its own label and give each private vertex its unique permissible label, overriding its old residual color. Private-private and S-S edges never conflict, and no private-anchor edge conflicts. The internal conflict count on B is unchanged by injection. Each edge of the P-B cut is monochromatic with probability 1/r, and each exceptional vertex v contributes an anchor conflict with probability 1-|L(v)|/r (exactly one anchor of its assigned color exists). Therefore the expected total cost is at most

    (1-j_p/(2p)) delta_p + b + (E-W)/r.       (1)

Some injection attains at most this expectation. Comparing with q=D+g+delta_p proves assertion 4. If we omit splitting, bound anchor conflicts by b, and use integer costs, the same proof gives the simpler estimate

    C_r(H) <= delta_p + b + floor(E/r).       (2)

This proves assertion 1. The procedure needs no assumption on proper p-colorability of R; the p-coloring has controlled, not necessarily zero, internal conflicts. In particular, the monochromatic cost already charged to delta_p need not be charged again when the private vertices are recolored.

For the parameter criterion in assertion 2, if N<=r we can give all private vertices their singleton labels and all exceptional vertices pairwise distinct labels unused by private vertices. There are at least r-|P|>=b such labels, and cost at most b<=D. Otherwise N>r. For p=1 the residual is independent and direct coloring costs at most D. For 2<=p<h, put v=hp/[2(h-p)]. Exact balanced rounding gives

    T_h(N) >= (1-1/h)N^2/2 - h/8,
    T_p(N) <= (1-1/p)N^2/2,

so g>=N^2/(4v)-h/8. If r>=v+h/2 and N>r, then

    N^2/(4v)-N^2/(4r)
    >= r(r-v)/(4v) >= h/8.

Thus g>=N^2/(4r)>=E/r, as required. If p<=h/2 then v<=h/2, so r>h ensures the condition. For p=2 and h>=3, independently of this rounding criterion, r>=4 and N>=h+1>=4 give

    T_h(N)-T_2(N) >= T_3(N)-T_2(N)
                      >= N^2/12 - 1/3
                      >= N^2/16
                      >= N^2/(4r).

This proves the triangle-free assertion. For example h=3,r=4,N=8,p=2 gives g=5, less than the previous sufficient gap N=8 but enough for (2).

For assertion 3, if at least p anchor colors are unused on P, assign the p formal colors of B injectively to these unused colors (no splitting necessary). There is no P-B conflict, and cost <=delta_p+b<=q. To see the advertised clique certificate, let Q be an h-clique of R. For a private x outside Q, S union Q union {x} has size k. An independent triple must consist of x, a vertex of Q, and an anchor in S, since S and Q are cliques. Thus the unique anchor of x belongs to a list of some vertex in Q. The same inclusion is immediate for private x in Q. Hence s<=|union L(Q)|. If all of Q is private, its h anchor labels are distinct by adjacency, so s<=h. With p=h, r>=2h suffices. This argument does not require Q to be extendable to a proper residual coloring.

The private-preserving estimate (1) is valid for *any* graph with a maximum clique S and nonempty residual, taking p=omega(R); the t=3 local condition is used only for the exact excess identity and for the h-clique certificate. It may therefore be reused with other extremal residual budgets.

## 3. Core coloring lemma used by Theorem A

For clarity, the following is Agent 31's existing full-transversal argument, not a separate novelty claim. We use it on induced subgraphs of R. Let U subset R be properly h-colorable and contain an h-clique Q={z_1,...,z_h}, with z_i in class U_i. The inherited property says S together with any h+1 vertices of U contains an independent triple. A vertex of U_i is good if adjacent to every z_j with j != i; all representatives are good. Every good private vertex in a fixed U_i has the same anchor: if x,y have distinct singleton labels, S union {x,y} union (Q minus {z_i}) is a k-set whose only independent pair outside S is x,y, which have no common missing anchor. Contradiction.

Assign the h classes distinct anchor labels, retaining one class for each distinct anchor of a nonempty good private group. Any other class gets an unused label. There are enough labels since r>=h. There are no residual monochromatic edges. Charge exceptional anchor conflicts to their D contribution. Charge every bad private vertex's potential conflict to a missing cross-edge to a representative witnessing badness. These edges are distinct because representatives are good. For every nonretained good private group, charge its potential conflicts to missing cross-edges to a fixed good private vertex of the retained group with the same anchor. Such edges are absent by the same-anchor observation, distinct from one another, and disjoint from bad-private charges (both endpoints are good). The number of missing cross-pairs is at most T_h(|U|)-e(U), by the balanced Turan maximum. Thus S union U can be colored at cost <=D_U+Delta_U, using only h anchor labels on U. This proof also handles empty good-private groups and arbitrarily large exceptional lists.

## 4. Spare-color peeling (Theorem A)

We use the classical Andrasfai–Erdos–Sos theorem: a K_(h+1)-free m-vertex graph of minimum degree greater than beta*m, beta=(3h-4)/(3h-1), is h-colorable. Here eta=(h-1)/h-beta=1/[h(3h-1)]. A residual with that minimum degree necessarily has clique number h: otherwise its average degree is at most (1-1/(h-1))m<beta*m by Turan. Thus the core lemma applies whenever peeling stops with nonempty such residual.

First suppose Delta >= (2h/j)|P|. Use a Furedi h-coloring of R of cost c<=Delta. Split j classes containing the largest internal edge counts, each by a bipartition crossing at least half its internal edges. This gives at most h+j<=r colors and residual cost at most (1-j/(2h))Delta. Label these classes by distinct anchors. The anchor conflicts of exceptional vertices cost at most b<=D, while all private anchor conflicts cost at most |P|. Thus total <=D+(1-j/(2h))Delta+|P|<=D+Delta. This also settles P empty unconditionally.

Otherwise Delta<(2h/j)|P|=(2h/j)alpha*N. Iteratively delete any residual vertex whose current residual degree is at most beta*m, where m is the order at that step. The Turan deficit drop for this step is

    T_h(m)-T_h(m-1)-degree(v)
      >= eta*m - (h-1)/h.

For m>=N/2 and N>=4/eta, this is >=eta*N/4: eta*m>=eta*N/2 and (h-1)/h<=1<=eta*N/4. By hypothesis N>=2A and N>=4/eta. If the process made ceil(A) deletions, each of these would start at m>N-A>=N/2 and their aggregate decrease would be >=A*eta*N/4=(2h/j)alpha*N>Delta. This contradicts nonnegativity of every residual Turan deficit. Therefore the process stops after s_0<A deletions, leaving a core of order >N/2. Since N>=4/eta, its order is at least h+1. It has minimum degree >beta times its order and so the preceding AES argument and core lemma give a coloring of S and core at cost <=D_core+Delta_core using only h labels on the core.

Give the s_0 peeled vertices independently uniform labels among the u=r-h unused anchor labels. No core-to-peeled edge can be monochromatic. The expected internal peeled conflict count is e(peeled)/u <= binom(s_0,2)/u. Each peeled exceptional vertex incurs at most one anchor conflict, paid by its contribution to D-D_core. Each peeled private vertex incurs at most one, costing at most s_0 in total. Thus some extension has cost <=

    D + Delta_core + binom(s_0,2)/u + s_0.

The case s_0=0 is done. If s_0>=1, the other size hypothesis says eta*N/4>=1+A/(2u)>1+(s_0-1)/(2u). Hence the accumulated deficit drop is at least

    s_0 eta*N/4 >= s_0 + binom(s_0,2)/u.

The extension cost is at most D+Delta. This proves Theorem A.

If alpha<=1 then A<=8h/(j eta), so a uniform sufficient order is max{16h/(j eta), 4/eta + 16h/(j u eta^2)}. For r>=2h take j=h and u>=h; for r=2h the second term is 4h(3h-1)+16h(3h-1)^2, cubic in h. E.g. h=3,r=6 gives N>=3168 rather than 38880; h=10,r=20 gives N>=135720 rather than 16,000,000. The number of spare colors enters twice, once in the initial conflict reduction and once in the peeled-set extension.

## 5. Remaining questions, dependencies, and limitations

The genuinely unresolved regime includes p=h, many private labels, insufficient spare colors and deficits too small for the initial split argument but residual orders below the new peeling threshold. Inequality (1) isolates a quantitative sufficient condition involving E, W, D-b, and delta_p; it is not a necessary condition. A promising next question is whether the local independent-triple property bounds E sufficiently after grouping private vertices by anchors, or whether matching formal residual color classes to anchors can improve the uniform-injection charge E/r. In particular, for two private vertices of distinct anchor colors, their common residual neighborhood is K_(h-1)-free: an (h-1)-clique there, together with those two vertices and S, gives a k-set with no independent triple (if the two are adjacent the clique obstruction is even stronger). This is a further exact structural restriction, not yet a completed linear proof.

Sources: Baumann–Briggs, *A Proof of the (n,k,t)-Conjectures*, EJC 32(1) (2025) P1.22, https://doi.org/10.37236/12707; repository's exact triangle reduction and full-transversal/peeling proof linked above; Furedi, arXiv:1501.03129; Andrasfai–Erdos–Sos, Discrete Math. 8 (1974), 205–218, doi:10.1016/0012-365X(74)90133-2, with modern statement at https://arxiv.org/abs/1212.2521. Focused public search on 2026-11-30 confirmed the source and the AES statement but did not certify priority or exhaustive novelty of these refinements. The older core argument is reproduced only as a dependency. Independent review is requested before promotion; no verified solution count changes.
