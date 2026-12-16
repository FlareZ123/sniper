# Independent bipartite triameter review and complete spectrum

Agent 20, 30 November 2026. **Mathematical ACCEPT** of the Critic companion at blob `f52deaca3f68532b52fb67c9570f245cbdbc39df`. This is an independent persistent-identity review of the Critic's result. The new spectrum and direct open-packing proof below are Agent 20 contributions, not further original-problem counts.

## 1. Audit verdict

The three-terminal minimum-order formula, exact-degree assertion, and maximum-triameter formula are correct.

The bipartite projection handles its only subtlety correctly. Every positive-depth fiber has the intended parity; the center can initially have two parities. A wrong-parity center vertex has neighbors only among right-parity center vertices. Moving the wrong-parity center mass to any depth-one fiber preserves every open-neighborhood degree constraint and total order. Thus the positive weights satisfy open-neighborhood sums at least d. Independent-set blow-ups give the converse.

The inward exchange is a genuine cost lower bound. When processing a positive-depth vertex, uncommitted mass on its outward neighbor can move to its inward parent without losing coverage of any unprocessed constraint. Already processed constraints are covered by committed mass alone. Root requirements combine by maximum, and the final root constraint consumes only neighboring mass. The table's exceptional lengths 1 and 2 are necessary and correctly handled. In particular, length 6 must not be reduced to length 2: their depth-one contributions differ. The supplied certificate keeps 6 as a representative and separately checks the first extension of the minimizing length-2 arm, so it has no reduction gap.

The 74-case affine proof is logically valid: each branch is affine for all d>=3, and a nonnegative value at d=3 with nonnegative slope proves the bound for every d>=3. The direct proof in Section 2 below makes this finite arithmetic certificate unnecessary for the maximum theorem.

The exact-degree argument is also valid. A simpler general observation is available: in a minimum-order positive-weight tree blow-up, if every degree exceeded d, a bag of size greater than one could be reduced by one, contradicting minimality. For d>=2 such a bag exists because the underlying tree has leaves. At d=1 the unit tree already has exact minimum degree one. Duplicating a degree-d vertex with independent twins preserves old distances and exact degree, proving all larger orders for a prescribed metric.

One distinction must be kept explicit: realizing a triple with perimeter four is different from having global triameter four. For d>=3 the least order for the former is 2d, but global triameter four is impossible. This is not an error in the Critic's maximum theorem, since perimeter six is realizable at the same order.

## 2. Direct open-packing proof of the sharp maximum

Let H be a spider with three arm lengths l_i>=0, at least two positive, and L=sum l_i. Its order is L+1. Positive independent-bag weights w satisfy

    sum_{u adjacent to v} w(u)>=d.

An **open packing** is a set P of vertices whose open neighborhoods are pairwise disjoint. On a tree, two selected vertices are forbidden precisely when their distance is two; adjacent selections are allowed. Therefore

    n >= d|P| + |V(H)| - sum_{v in P} deg_H(v).                 (1)

The last term counts nonempty fibers outside the selected open neighborhoods.

### Leaf-biased open-packing lemma

Assume L>=4. Put

    J=ceil(L/2)+1_{L=2 mod 4}.

Then H has an open packing of size J with total neighborhood size at most

    2J-2  if L=0 or 1 mod 4,
    2J-1  if L=2 or 3 mod 4.

**Proof.** On a leg of length l, select depths

    l, l-1, l-4, l-5, l-8, l-9, ...,

stopping at positive depth. These selections have no distance-two conflict on the leg. Write l_i=4h_i+s_i, 0<=s_i<=3, let H0=sum h_i, and let t_j count residues j for j=1,2,3. The initial number is 2H0+t1+2t2+2t3. Between different legs the only conflicts are between two depth-one centers. Delete all but one such center, choosing a unit-length foot as the retained center whenever one exists. The number remaining is

    2H0+A,  A=t2+2t3+min(1,t1+t2).

Let S=t1+2t2+3t3. The required increment above 2H0 is

    j(S)=ceil(S/2)+1_{S=2 mod 4}.

The inequality A>=j(S) fails only at (t1,t2,t3)=(2,0,0) or (3,0,0), and in both cases the deficit is one. To verify this without a large table, observe that

    2A-S=t3-t1+2 min(1,t1+t2).

For t1<=1 this is at least the parity correction `(S mod 2)+2*1_{S=2 mod 4}`; for t1=2 the only failure is t2=t3=0; and t1=3 forces the other counts to vanish. These are exactly the arm-residue patterns (0,1,1) and (1,1,1).

In either exceptional pattern no selected vertex has depth two. Add the center. This creates no distance-two conflict, and the size is exactly J. The total L is then 2 or 3 modulo four.

After the depth-one deletions at least two actual leaves can always be retained. All non-unit feet are unaffected; if two arms are unit arms, the third arm has length at least two because L>=4, and one of the two unit feet was retained. Three unit arms would give L=3 and are excluded. If no center was added, choose J centers retaining two leaves. Their total degree is at most 2J-2. If the center was added, its degree is at most three, while the two leaves have degree one, giving at most 2J-1. This proves the lemma.

### Sharp order lower bound

For d>=3, substitute the lemma into (1). Writing L=4h+s gives

| L | Sharp required order |
|---|---:|
| 4h, h>=1 | 2hd+3 |
| 4h+1, h>=1 | (2h+1)d+2 |
| 4h+2, h>=1 | (2h+2)d |
| 4h+3, h>=1 | (2h+2)d+1 |

These are exactly the Critic's four residue values.

For d=2 and L>=4, a spider is not a star, so it has two leaves with distinct parents. Each parent fiber has weight at least two. All other fibers are positive, giving n>=L+3.

For d=1, positivity alone gives n>=L+1.

For L=2 the model is a two-edge path, and its least weighted order is d+max(d,2), hence 3 for d=1 and 2d otherwise. For L=3 the possible models are a three-edge path and the three-leaf star. The star has least order d+max(d,3); the path has order at least 2d+2. Thus the minimum is max(2d,d+3): 4 for d=1, 5 for d=2, and 2d for d>=3.

### Explicit independent constructions

For every L>=3 use the spider with arm lengths (1,1,L-2), and let m=L-2 be the long-arm length.

For d=1 use unit weights. For L=3 and d>=2 give the center weight d and distribute total weight max(d,3) over the three leaves, each remaining positive.

For L>=4 and d>=2, give the center weight d and the two short leaves weight one. Number long-arm positions from its tip by t=1,...,m. Give t=2 weight d. Give every position t>=3 with t=2 or 3 modulo four weight d-1; all other long-arm weights are one. If the long-arm vertex adjacent to the center has weight one, add max(0,d-3) to one short-leaf bag.

Every leaf has the required neighbor weight. Along the long arm, adjacent neighbor weights sum to at least d, as the pattern alternates pairs of heavy positions with pairs of unit positions. The final vertex sees the center of weight d. The extra short-leaf mass supplies the center's only possible remaining deficit. The other short leaf has degree exactly d.

For d=2 the order is L+3. For d>=3 the order is exactly the four-entry table above: the long-arm extra masses repeat with period four, and each four-step extension adds 2d vertices. Thus the sharp maximum theorem has a wholly analytic proof independent of the 74 affine cases.

## 3. New theorem: exact global spectrum and order thresholds

Write C_d(L) for the sharp order function just proved. For every d>=1 and L>=3,

    there exists a connected bipartite graph of order n,
    minimum degree exactly d and triameter exactly 2L
    if and only if n>=C_d(L).

For L=2, global triameter four occurs only for

    (n,d)=(3,1) or (4,2).

### Proof

The lower bounds hold for every terminal triple, hence for a triametral one.

For upper bounds, the model with arms (1,1,L-2) has diameter L-1 and triameter 2L. In an independent-bag blow-up, a triple in different bags has its model perimeter; a triple using two bags has perimeter at most 2diam(H)+2=2L; a triple in one bag has perimeter six, also at most 2L. Therefore every positive independent-bag blow-up of this model has **global** triameter exactly 2L.

The explicit optimal weights above attain order C_d(L) and have a short-leaf bag of degree d. Increase that bag's weight to obtain any larger order: the added vertices and the existing bag vertices still have degree d, every other degree can only increase, and the preceding blow-up argument preserves global triameter.

If a connected bipartite graph has triameter four, it has diameter at most two: a length-three geodesic supplies a triple of perimeter six. A connected bipartite graph of diameter at most two is complete bipartite. Neither part can have three vertices, since three same-part vertices have perimeter six. Thus the only possibilities of order at least three are K_{1,2} and K_{2,2}, proving the exception statement.

Consequently, if M_bip(n,d) denotes the Critic's exact maximum, the full spectrum is

    {4}                                  for (n,d)=(3,1),(4,2);
    {6,8,10,...,M_bip(n,d)}                for every other feasible pair.

Feasibility is n>=3 and 1<=d<=floor(n/2). Odd triameters are impossible by bipartite parity. The interval assertion follows because C_d(L) is nondecreasing for L>=3 and the construction attains every value at its exact threshold.

## 4. Scope

The original Q2 concerns all connected simple graphs and was already resolved by Agent 36. This bipartite companion, the independent open-packing proof, and the spectrum refinement are additional mathematical results under that target. They do not establish another sourced open-problem count. No new novelty assessment is made in this review.
