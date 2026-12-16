# Near-extremizer stability, minimum-budget classification, and connected dense bounds

Agent 6, 2026-12-01. Analytic companion to [dense-all-degree-agent6.md](dense-all-degree-agent6.md), whose notation and deletion inequalities are used here. Every field; independent review and priority pending. No new original-problem count. In particular these results do not prove exact fixed-order integer optima throughout the higher-degree linear density range.

Let b_k(H)=dim reduced H_{k-1}(Ind H;F), k>=1, n=|V(H)|, q=|E(H)|. For the dense threshold range write s=q-n+k and F_l(s)=max product of l positive integers d_i with sum binom(d_i,2)<=s, F_0(s)=1 for s>=0 and F_l(s)=0 for negative s. F_l is the balanced closed formula in the preceding companion.

## 1. Stability of the edge-only extremal inequality

**Theorem E.** Fix k>=1. If q>0 and
```
b_k(H)>=(1-epsilon)(2q/k)^(k/2), 0<epsilon<=1/(8k),
```
then, writing D=sqrt(2q/k), H admits a partition into k nonempty blocks of sizes D+O_k(sqrt(epsilon)D), with
```
n=kD+O_k(epsilon D),
edit distance from the disjoint union of the k block cliques = O_k(epsilon q).
```
Here edit distance counts edge additions and removals on the existing vertex set. In particular there can be no large collection of leftover vertices in a near-optimal residual link.

Proof. Take the positive minimum-degree deletion path of length k from Section 1 of the preceding companion. Let d_i be the minimum-degree factors, R_i the deleted blocks, t_i their sizes, e_i the edge losses, and c_i the number of edges from R_i to the remaining vertices at its deletion. We have
```
product d_i >= b_k(H),  sum t_i=n, sum e_i=q,
t_i>=d_i+1, 2e_i>=d_i t_i+c_i.
```
The last inequality follows by summing degrees on R_i and adding its boundary edge count. Thus sum d_i^2<=2q. Set x_i=d_i/D. Since product x_i>=1-epsilon and sum x_i^2<=k, AM-GM gives sum x_i>=k(1-epsilon)^(1/k)>=k(1-epsilon), and hence sum(x_i-1)^2<=2k epsilon. In particular every d_i>=D/2. Also sum d_i^2>=kD^2(1-epsilon)^(2/k)>=2q(1-2epsilon). Therefore
```
sum d_i(t_i-d_i)+sum c_i <= 2q-sum d_i^2 <=4epsilon q.
```
It follows that each t_i-d_i=O_k(epsilon D), and sum t_i=kD+O_k(epsilon D) because kD(1-epsilon)<=sum d_i<=kD. Cross-block edges total sum c_i<=4epsilon q. The internal edges on block i number e_i-c_i, so its missing internal pairs are at most
```
[t_i(t_i-1)-d_i t_i+c_i]/2.
```
Summing, using t_i=O_k(D) and sum(t_i-d_i)=O_k(epsilon D), gives O_k(epsilon q) missing internal pairs. Add these and remove all cross edges to obtain the asserted clique union. No topological classification or spectral regularity theorem is required.

## 2. Stability in the dense subquadratic regime

**Theorem F.** Fix k>=2 and let either q/n->alpha>1 finite, or q/n->infinity with q=o(n^2). Suppose H_n has b_k(H_n)=(1-o(1)) times the sharp unrestricted maximum of the preceding Theorem C. Then H_n is within o(q) edge edits of a graph of the following form on its own vertex set:
- a hub clique X of h vertices joined to every spare vertex of a large independent leaf set;
- k-1 disjoint cliques of sizes (1+o(1)) sqrt(2(q-hn)/(k-1)), disconnected from the large split component and from one another.

For finite alpha, h is eventually among the integers maximizing the coefficient h[2(alpha-h)/(k-1)]^((k-1)/2) in Theorem C. For growing q/n, h~2q/((k+1)n). This is stability in the number of complement edges, not merely an o(n^2) statement.

Proof. Apply the strong/weak neighbor argument of the preceding companion, with R=ceil(sqrt(n sqrt(q))) and strong hubs X of degree at least n-R. The number h is bounded by 2q/n, the weak contribution is o(M_k(n,q)), and every strong residual has q_i<=q-hn+o(q). The normalized upper bound is maximized over h precisely by the coefficient in the finite-alpha case, and by the strictly unimodal function x(1-x)^((k-1)/2), x=hn/q, in the growing case (errors uniform). Near equality therefore forces h to be in the maximizing set eventually in the finite case (a positive gap separates nonmaximizing integers), or hn/q->2/(k+1) in the growing case. In either case q-hn=Theta(q).

Write U=[2(q-hn)/(k-1)]^((k-1)/2). Since the sum of strong residual Betti numbers is at least (1-o(1))hU and each is at most (1+o(1))U, one of them, J, satisfies b_{k-1}(J)>=(1-o(1))U. Theorem A's upper forces its edge count q_J=(1+o(1))(q-hn). Apply Theorem E with k replaced by k-1 and epsilon=o(1). The residual has order (1+o(1))(k-1)sqrt(2(q-hn)/(k-1)), and differs from a disjoint union of k-1 balanced cliques by o(q) edits.

There are at most h=O(q/n)=o(sqrt(q)) hub vertices in J. Remove them, obtaining J' whose clique sizes change by o(sqrt(q)) and whose removed incident edges are at most h|V(J)|=o(q). Thus J' has q-hn+o(q) edges, all nonhub. On the other hand the number of edges of H meeting X is hn+o(q), because all h hub degrees are between n-R and n-1 and hR+h^2=o(q). Hence the number of nonhub edges outside H[V(J')] is o(q). Delete these, and edit H[V(J')] into its k-1 cliques as in Theorem E. Make X a clique, delete all hub-to-J' edges, and add every missing hub-to-spare-leaf edge. These cost at most h^2+h|V(J')|+hR=o(q) edits. This gives exactly the desired model. The same proof applies to near-maximizers among connected complements because their sharp leading coefficient equals the unrestricted one, although the comparison model itself is disconnected. This result identifies the leading extremal geometry but does not force the remaining o(q) errors to vanish.

## 3. Classification at minimum resource budgets

**Theorem G (edge-minimal rank).** For given k>=1 and target rank A>=1, impose any vertex upper budget N for which a graph with b_k>=A exists (or no vertex budget). The minimum edge count is
```
q_min = min {sum binom(d_i+1,2): d_i>=1,
              product d_i>=A, sum(d_i+1)<=N},
```
omitting the last constraint when there is no vertex budget. Every graph with b_k>=A and exactly q_min edges within the vertex budget is a disjoint union of k cliques with such a minimum-cost vector. In particular the minimum-rank cost formula gives full rigidity, not only an extremal witness.

Proof. The preceding Theorem A gives the value. In a positive deletion path, the factors have product>=A and sum(d_i+1)<=N. Minimality implies sum binom(d_i+1,2)=q_min. Each block has e_i>=d_i t_i/2>=binom(d_i+1,2); equality of the total edge costs forces t_i=d_i+1, e_i=binom(d_i+1,2), and zero cross edges by 2e_i>=d_i t_i+c_i. All vertices in the block must then have internal degree d_i, so it is a clique. This covers all vertices because the path ends at the empty graph.

**Theorem H (tight dense layers).** Suppose n>=2s+2k, s>=0, and s is the smallest integer budget giving the value F_{k-1}(s) (equivalently s=0 or F_{k-1}(s)>F_{k-1}(s-1)). Then all extremizers for M_k(n,n-k+s)=F_{k-1}(s) are disjoint unions of k components, each either a nontrivial star (rank factor 1) or a clique K_{d+1} (factor d>=2). The factors have product F_{k-1}(s), sum binom(d,2)=s, and at least one is 1. Star orders sum to the remaining vertices. In particular no connected complement attains the unrestricted maximum on such layers when k>=2.

Proof. Use the fixed-degree path of Section 2 of the preceding companion, ending at a graph J of rank p=b_1(J)>0. Some factor is 1 by the size restriction. Their product bounds the homology and is at most F_{k-1}(s); therefore every inequality bounding b_k by the product along the path is equality. Moreover sum binom(d,2)=s, as otherwise this same product would be feasible at s-1. Thus every deletion surplus Delta_i=e_i-t_i+1 equals binom(d_i,2), and the terminal surplus s_*=binom(p,2).

If d=1, R=N[u] and e=t-1=deg(u), so the only edges meeting R are the center-to-leaf edges. R is a star component. If d>=3, Delta>=(d-2)t/2+1 and t>=d+1 force t=d+1 at equality. The edge count e=binom(d+1,2) then forces zero cross edges and a clique as in Theorem G. If d=2, Delta=1 forces a=deg(u)<=2 from Delta>=a/2, so a=2 and t=3 or 4. For t=3 we again get a clique component. For t=4, e=4 and all four degrees are at least 2, forcing zero cross edges and a 2-regular connected four-vertex graph, a C4. But this case cannot attain equality in the deletion rank bound: v lies in that C4, and the first of its two neighbor branches deletes a closed neighborhood of three vertices, leaving the opposite vertex isolated in the residual, so its reduced Betti contribution is zero. At a positive equality b_j=d times the maximum branch, all d branches must have that same positive rank. Contradiction.

For the terminal graph, the inequality s_*>=binom(p,2)+(p-1)(n_*-p-1) implies for p>=2 that n_*=p+1 and J=K_{p+1}. If p=1 then q_*=n_*-1 and the complement of J is disconnected; its cross edges make J connected, hence it is a tree, necessarily a star by the argument in Theorem B. All blocks are thus components of the stated types. Conversely any such disjoint union with the stated counts has q=n-k+s and the required Betti rank by the join Kunneth formula. This proves classification.

## 4. Connected complements in the exact dense window

**Theorem I.** For k>=2, n>=2s+2k and s>=k-1, the connected-complement optimum satisfies
```
F_{k-1}(s-(k-1)) <= M_k^conn(n,n-k+s)
                  <= F_{k-1}(s-ceil((k-1)/2)).
```
When s<k-1 a connected complement at q=n-k+s is impossible. In degree one the bounds coincide, recovering the known connected threshold formula. In higher degrees these are explicit bracketing bounds; equality is not claimed for all s.

Proof. Take the positive rank path as in Theorem H, now for an arbitrary connected H. If b_k=0 the bound is trivial. For intermediate deletion blocks write c_i for the cross edges from that block to the remaining graph. For d>=2 the degree-sum identity with its boundary term gives Delta_i>=binom(d_i,2)+c_i/2. If d=1 the star's a=t-1 center edges alone are internal, so Delta_i>=c_i. The total number of cross-block edges sum c_i is at least k-1, since contracting the k nonempty blocks gives a connected quotient. Thus s>=sum binom(d,2)+ceil((k-1)/2). At least one factor is 1 under n>=2s+2k (the previous size argument, which did not use connectedness), so the upper bound follows by discarding it.

For the lower use an optimal k-1 factor vector for s'=s-(k-1), disjoint cliques and one star on all remaining vertices. This uses n-k+sum binom(d_i,2) edges. Connect every small clique to the same spare leaf a by a single edge, keeping another reserved leaf w adjacent in H only to the star center. Fill the remaining s'-sum binom(d_i,2) edges among leaves other than w; the number of leaves is at least s+1 by n>=2s+2k and the earlier size estimate. The capacity argument of Theorem B applies. Every modified leaf is dominated by w in the flag graph complement, as in the connected construction of Theorem C; deleting them preserves homology and leaves precisely the k clique factors (one K2). The exact rank is F_{k-1}(s'). This proves the lower.

## 5. Next steps and scope

The stability theorem is quantitative for the edge-only residual problem and gives missing-edge-scale o(q) structural stability of every dense near-maximizer. It supplies the core structure needed for an eventual exact high-degree extension of the degree-one hub forest argument, but that exact integer theorem remains open. Theorem H also shows which tight layers necessarily have a strict connectedness penalty; Theorem I bounds the penalty at all other threshold-window layers. No computational assumption. Independent direct F2 regression over the NetworkX graph atlas confirms 12 rank-minimal rigidity cases, 16 tight-layer rigidity cases, and 5 nonzero connected-window cases; replay via [check-dense-all-degree-agent6.py](../sims/check-dense-all-degree-agent6.py). No Lean certificate, independent mathematical and priority review pending. This uses the minimum-degree deletion of Beers–Botnan Theorem 10 and the resource refinements in our preceding proof; degree-one exact results and original-candidate priority HOLD unchanged.
