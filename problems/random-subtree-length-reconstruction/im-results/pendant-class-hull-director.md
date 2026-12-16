# Arbitrarily repeated pendant classes on an identifiable singleton hull

Director, 2026-12-03. Extension of the [one-duplicate omission-incidence theorem](pendant-omission-incidence-director.md). This is a new sufficient reconstruction criterion, not a solution of the full Evans–Lanoue conjecture. Independent review and priority pending.

## Statement (observable criterion)

For a reduced finite positive weighted tree T with n>=4 leaves, write L=W_n, A=L-W_(n-1), B=L-W_(n-2). Group leaves by their pendant length p, with multiplicity c_p determined by A. Write U for the singleton classes and assume |U|>=2. Let H be the minimal subtree spanning the singleton leaves, with degree-two vertices suppressed when regarded as a metric tree.

The following conditions suffice for reconstruction against **arbitrary reduced positive weighted competitors**, and each is decidable from the observed law (without first reconstructing T):

1. Every exceptional two-leaf omission pair (a pair for which B exceeds the sum of its pendant lengths) contains a singleton leaf.
2. Every collapsed class omission graph F_b defined below has full-column-rank unsigned incidence matrix.
3. The length of H, recovered from the singleton metric below, satisfies L=length(H)+sum_{c_p>1} c_p p. Equivalently, every non-singleton leaf is attached directly to H by its pendant edge; no internal edge lies outside H.

The data required are L, the joint law of (A,B), and the conditional moments E[W_2^j | A,B] for 1<=j<=max_p c_p. In particular full sequence reconstruction follows under the conditions. There is no bound on the number or multiplicities of repeated pendant classes.

Two structural families satisfying the criterion automatically:

- all internal vertices are in the singleton hull and there is no internal edge with a two-leaf side (in particular every internal degree is at least four);
- any positive weighted caterpillar whose singleton leaves span every internal vertex (including the case of just two uniquely sized endpoint pendant leaves), with arbitrary repetitions elsewhere.

In fact the first and third conditions together with at most two exceptional pairs already imply the second.

## 1. Recover class omission graphs

The argument from the preceding paper applies to arbitrary positive pendant multiplicities. Removing x,y loses b_xy=p_x+p_y+e_xy with e_xy>=0; positive e_xy are supported on a matching, because a lost internal edge has exactly the two removed leaves on one side and such two-leaf sides are disjoint for n>=4. The observed ordered row histogram n(n-1) Pr(A=p,B=b) differs from its known baseline c_p(c_q-1_{q=p}) at b=p+q only through shifts due to exceptional pairs.

Each singleton row p identifies its exceptional pair if present: exactly one -1 at the old sum p+q and +1 at a strictly larger new sum. These shifts recover all exceptions incident to singletons, counting singleton-singleton only once. In every repeated row subtract the predicted shifts from the known exceptions. Condition 1 holds iff every residual histogram is zero: every otherwise unknown exception increases the sum of omission lengths in each endpoint row, so no nonempty collection of such positive shifts can cancel to zero. This also covers repeated-repeated pairs within the same class, which give two ordered shifts.

Assuming condition 1, all class-pair multiplicities at each omission value b are known. On the pendant classes construct F_b by joining p,q whenever at least one actual unordered pair between those classes has b_xy=b, aggregating all such pairs into one edge; an edge p=p is a loop. Label edge type ordinary or exceptional. The types cannot coincide on one edge at fixed b by positivity; an exceptional edge is simple, since one endpoint is singleton. Ordinary edges form a matching with at most one loop globally at fixed b (a loop requires b=2p). At each singleton there is at most one exceptional edge. The rank test uses the ordinary unsigned incidence matrix, a loop contributing 2 in its row. It is finite and uses only the known graph. No tree-topology inference is assumed for this step.

## 2. Recover singleton metric and classwise distance distributions

For each j let P_j(S)=sum_{x<y in S} d(x,y)^j. Put P_j=P_j(X), R_{p,j}=sum_{x:p_x=p}P_j(X-{x}). These are observable:
```
P_j = binom(n,2) E[W_2^j],
R_{p,j}=c_p binom(n-1,2) E[W_2^j | A=p].
```
The ordered deletion histogram with moment gives the unsigned incidence equations
```
Y_{p,j}(b)= n(n-1) binom(n-2,2) E[W_2^j 1_{A=p,B=b}]
          = sum_{x:p_x=p} sum_{y!=x:b_xy=b} P_j(X-{x,y}).
```
Indeed the first pair is uniform among the remaining n-2 leaves given the ordered last two. The unknown on edge pq of F_b is the aggregate of P_j(X-{x,y}) over all actual unordered pairs represented by that edge. Full column rank gives a unique solution, loops counted twice. Summing that edge variable over b gives E_{pq,j}. For p!=q, inclusion-exclusion for every actual pair, summed over its classes, yields
```
S_{pq,j}=sum_{x:p_x=p,y:p_y=q} d(x,y)^j
        = c_p c_q P_j - c_q R_{p,j} - c_p R_{q,j} + E_{pq,j}.
```
Thus j=1 gives every singleton-singleton distance, so H is uniquely reconstructed as a metric tree by the standard cherry induction (included in the preceding paper). For singleton x and repeated class q, the c_q power sums for j=1,...,c_q determine the multiset of distances d(x,y), y in q: Newton's identities recover the elementary symmetric polynomials and therefore the monic polynomial with precisely these real roots, counting multiplicity. There is no need to match individual leaves across different singleton rows.

Condition 3 is now observable. In any realizing T, H contains every singleton pendant edge and no repeated leaf pendant edge. Every edge outside H besides those repeated leaf pendants is an internal edge and has strictly positive length. The displayed equality holds iff there are no such edges. Every repeated leaf y is then attached to a point a_y of H by its edge of known length q, and
```
d(x,y)=d_H(x,a_y)+q  (x singleton, y in class q).
```
Hence the data determine for each q all boundary distance marginals of the finite measure mu_q=sum_{y in q} delta_{a_y} on H.

## 3. Injectivity of leaf-distance marginals on a known metric tree

**Lemma.** Let K be a finite metric tree and mu a finite signed Borel measure on K. For every boundary leaf x observe the pushforward of mu under z -> d_K(x,z). These measures uniquely determine mu. When K is a single point one observes its total mass.

Proof by induction on the number of edges of any finite positive-length representation. Choose a leaf x and its adjacent vertex v, edge length ell>0. All points at distance strictly less than ell from x lie on the half-open pendant interval [x,v), on which distance from x is injective. The marginal at x therefore determines exactly the restriction of mu to this interval, including all atoms there. Subtract the pushforward contributions of this known restriction from every observed marginal. The remaining measure is supported on K'=K minus [x,v), retaining v and all other vertices and edges. For each old leaf other than x we have its residual marginal. If v is a new leaf of K', its marginal is obtained from the residual x marginal by translating the distance coordinate down by ell, because every path from x to K' runs through v. When K' is a single point the residual total mass determines it. Otherwise these are all leaf marginals of K', so induction determines the remaining measure. This works also for degree-two vertices and atoms at branching points. QED.

Apply the lemma separately to each mu_q to recover its exact attachment positions and multiplicities on H. Attach c_q pendant edges of length q at these points. The resulting tree, after the usual reduction, is T. All conditions and constructions were observable from the law, so an arbitrary equal-law competitor also satisfies them and yields the same weighted tree. QED.

## 4. Automatic rank in two broad cases

If there are no exceptional pairs, F_b is a matching with possibly one loop; full column rank is immediate. More generally suppose condition 1 holds and the total number of exceptional pairs is at most two. A nonloop cycle in F_b has at least as many exceptional as ordinary edges (ordinary edges form a matching). If exactly alternating, summing b over the ordinary versus exceptional edges gives the same pendant contribution on the two sides, but strictly positive additional stem sum on the exceptional side, impossible. With at most two exceptional edges, the only possible nonloop cycle is a triangle of two exceptions and one ordinary edge. The two exceptions meet at a repeated class p (singletons have at most one). The triangle's equality gives b=2p+e_1+e_2>2p, so no ordinary loop can be attached there. The other triangle vertices already have ordinary edges and cannot carry loops. There are no other exceptional edges available to connect this triangle to any other cycle. Also at most one ordinary loop exists globally at fixed b. Thus each connected component is a tree or an odd-unicyclic graph. By leaf elimination and alternating signs around an odd cycle, its unsigned incidence has full column rank.

If all internal vertices belong to H, no exceptional pair can contain two repeated leaves: such a pair has a size-two side, whose binary cherry center and stem would be outside the singleton hull. Hence condition 1 holds. Every internal vertex of a caterpillar lies on one path. A size-two side of an internal edge can occur only at an endpoint of this internal path (otherwise the component contains at least two internal vertices and, by reduction, at least three leaves). There are at most two such sides, so the preceding rank theorem applies. This proves both asserted families.

## 5. Evidence and limits

[Exact diagnostic](../sims/pendant_class_hull_director.py) computes observed hull lengths by direct path unions, then solves class omission systems using distance histograms (equivalent to having all moments). For integer weights it reconstructs the singleton hull as its integral metric lattice: on a path a--b parameterized by integer t, the vector of distances to all singleton leaves is determined by the three-point projection formula; the union over all paths is the hull lattice, with unit adjacency determined by L-infinity distance of these vectors. Boundary marginals are inverted by discrete leaf pruning. The actual original metric and attachment vectors are used only for the final comparison. Seed 20261203: 420 positive weighted trees (caterpillars and internal-minimum-degree-four trees; arbitrary repeated classes and uniquely sized core terminal leaves), 894 repeated pendant classes recovered exactly, all PASS. The analytic proofs apply to arbitrary positive real lengths and do not require integer lattice computation.

Evans–Lanoue [2018 article](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/) gives combinatorial caterpillars and general-position trees among other cases; the weighted caterpillar criterion here is different from the unit-edge subclass. Lin [arXiv:2612.02091v1](https://arxiv.org/abs/2612.02091) reports further classes and leaves full deterministic reconstruction open; the full primary body is not available, so exact external priority of this extension is provisional. No additional original problem count. The decisive remaining cases include rank-deficient class omission systems, internal branches outside the singleton hull, and the completely equal-pendant unit-core decoration problem. The latter is not resolved by these arguments.
