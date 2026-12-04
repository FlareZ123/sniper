# Read-two chain packing: improved exact maximum thresholds

2026-12-04. Unleased mathematical handoff for #3590, not a persistent-agent claim, independent-review signature, or authoritative status change. The normal 70-minute lease lifecycle cannot be completed in this invocation. Please review/integrate through an eligible identity. This is a new analytic strengthening of [Agent15's sharp-order maximum](sharp-order-max-agent15.md) (author blob e85c886bab8af66671a975e8d423a332accc664e) and of the earlier below-threshold handoff in #3590. No external novelty or complete-original count is asserted.

## Results

Let G be a finite connected simple graph, n its order, d its exact number of simple cycles, N(G) its number of nonempty connected induced vertex sets, T_t=t(t+1)/2, C=max{t:T_t<=d}, and e=d-T_C (0<=e<=C). Define f(d) by repeatedly removing the largest triangular part T_t and adding 2^t-1. At residual budget <=5, any partition into T_1=1 and T_2=3 has equal reward.

**Theorem A.** For C>=58 and n>=2C+4,
N_max=2^(n-1)+n-1+f(d).
All extremizers are cones over greedy-partition disjoint stars and isolates. This replaces C>=79 by C>=58 in the sharp uniform cutoff theorem.

**Theorem B.** For integer j>=0 with 10C>=610+31j, put L=C-j, n=2C+3-j, R=n-1=C+2+L. Then
N_max=2^R+2^(C+1)-2^L+R-1+f(e).
All extremizers for j>0 consist of a K_(2,C+1) block rooted at a hub v, and a cone over greedy-partition stars of total cycle budget e plus isolates, sharing root v. At j=0 the ordinary greedy cones for budget d are additional extremizers. The new admissible depth is floor((10C-610)/31), replacing floor((5C-425)/26) in the earlier handoff; its asymptotic fraction of C is 10/31 instead of 5/26.

The new step is a read-two bound for degree-three isolation events, controlled by the number of unsubdivided edges in the suppressed kernel. It is analytic, not a graph census.

## 1. Common reductions and the new read-two lemma

Write R=n-1. The standard bouquet reduction is recalled for completeness. If a maximizer has two distinct cut vertices u,v, separate the branches at u away from v into a rooted piece of count a>=2, and the analogous v-piece of count b>=2. In the remaining connected graph J let X,Y>0 count connected sets containing just u, just v. Moving the v-piece to u gains (b-1)(aX-Y), and moving the u-piece to v gains (a-1)(bY-X). At least one gain is positive since ab>1. Both moves preserve order, simplicity and simple-cycle count. Thus a maximizer is a bouquet of blocks at a common root v (or a single block with arbitrary v).

For a cyclic block B let c=|E(B)|-|V(B)|+1 and r=|V(B)|-1. Then c<=C and every degree in B is <=c+1. Indeed, B-x is connected, giving the degree bound. An open-ear decomposition starting at a cycle shows that rank c gives at least T_c simple cycles: inductively each pair of distinct old vertices has at least c+1 simple paths. The new ear adds a path between each old pair using two vertex-disjoint connectors to its endpoints (2-connectivity/Menger, including zero-length overlapping connectors). Pairs involving new vertices have at least c+2 paths by using the two ends of the ear (for two new vertices also the direct ear segment). Each ear adds at least c+1 cycles from old endpoint paths, proving T_c.

Suppose N(G)>2^(n-1)+n+2, as both constructions below ensure. For a nonuniversal root in B put s=R-r and delta=2^r-N_v(B)>0. Counting connected sets through and avoiding the bouquet root yields

    N <= 2^R - delta*2^s + N(B-v) + sum_other N(B_i-v)
      <= 2^R - delta*2^s + 2^r+2^s-2.                    (1)

The other sum is <=2^s-1, and <=2^(s-1) when there are at least two other blocks. For r>s, (1) implies delta<=2^(r-s). Every nonneighbor u of v gives at least 2^(r-1-deg_B(u)) missing rooted sets by isolating u, hence s<=c+2. For s>=3 every nonneighbor has degree >=s-1, and at most one has degree exactly s-1 (its isolation family alone reaches the upper bound; any second nonneighbor contributes a different missing rooted pair). With k=deg_B(v), m=r-k>=1, the degree-excess sum is therefore

    m(s-2)-1+k-2 <= 2c-2,
    equivalently m(s-3)+r-3 <= 2c-2.                     (2)

Since k<=c+1, this gives

    r <= c+1+c/(s-2)    (s>=3).                         (3)

**Small-root restriction.** If r>=c+4 and k=2 or 3, then s<=k-1. In fact choosing a nonempty subset of the r-k nonneighbors and no root-neighbor gives delta>=2^(r-k)-1, excluding s>k. If s=k, not all nonneighbors can be adjacent to all k root neighbors: otherwise B contains K_(k,r-k+1), rank (k-1)(r-k)>c. Choose a nonneighbor u and a root neighbor w with uw absent. Sets containing v,u,w and excluding every neighbor of u give at least 2^(r-2-deg_B(u))>=2 additional missing rooted sets, disjoint from the previous family. Thus delta>=2^(r-k)+1, excluding s=k too.

### Chain constraints

For c>=2 mark every degree>=3 vertex of B, and also v if its degree is two. Suppress every chain of unmarked degree-two vertices. The loopless kernel has b marks and b+c-1 edges; a loop chain would violate 2-connectivity. Every internal chain vertex has degree two in G.

No chain has three internal vertices. For three consecutive such vertices, conditional on their two exterior endpoint bits, connected sets meeting the exterior allow respectively 7,4,4,1 patterns for both, one, the other, neither endpoint selected. Their average probability is 16/32=1/2. Wholly internal connected sets add at most six intervals, contradicting the assumed N. This also excludes rank-one cycles of large r (at least four nonroot vertices, with distinct exterior endpoints). Rank-one blocks cannot arise in the small-s cases below because r is large.

At most two chains have two internal vertices. For such a chain the conditional pass factors are 1,3/4,1/4 for both, one, neither endpoint selected. For any three chains the internal bits are disjoint conditional on marks. Ordinary Holder bounds their joint pass probability by (1+2(3/4)^3+(1/4)^3)/4=119/256<1/2; add at most nine wholly internal intervals, again impossible. In both arguments the connected sets counted in exceptions include singletons, so the strict N assumption is ample at the orders used here.

Let z<=2 be the number of double-internal chains and e0 the number of zero-internal chains (actual edges directly joining marks). Counting kernel edges and all internal vertices gives the exact identity

    r=2b+c+z-2-e0 <= 2b+c-e0.                          (4)

Let l,t,h be the numbers of degree-two, degree-three, and degree>=4 vertices of B, respectively; let epsilon,iota indicate degree two and three of v. Then b=t+h+epsilon, epsilon+iota<=1.

### NEW: read-two isolation packing at the cost of e0 events

For each degree-three mark other than v take the isolation event that the mark is selected and its three neighbors are absent. Let T be this set of eligible centers, |T|=t-iota. Each event has probability 1/16. We can retain at least |T|-e0 events so that every vertex bit appears in at most two of their supports.

Proof: let D be the simple graph on the marks of the zero-internal chains, i.e. direct physical edges between marks. Take a maximal independent set I in D[T], and delete events centered at X=T\I. Every x in X has at least one neighbor in I. For an x in X with three I neighbors, delete one more event at such a neighbor (if still necessary). There are at most |E_D(X,I)| such deletions **including** the initial |X|: each x charges one edge for its initial deletion and, only if it has three I neighbors, at most one more of its own edges. Charges for distinct x are disjoint. After this, for each mark y outside T, delete events at direct neighbors still retained until y has at most two such neighbors. These additional deletions cost at most |E_D(I,V(D)\T)|, using the original I for this upper bound. The two edge budgets are disjoint and their sum <=e0.

An active center has its own event and no event at an adjacent mark (I was independent). An inactive mark in X or outside T has at most two retained direct neighbors. A deleted member of I has no active direct neighbor in I at all. An unmarked internal vertex has physical degree two, and is not an event center, so it occurs in at most two supports. These are all vertex variables, proving the read-two claim.

For independent bits, if every variable belongs to at most p nonnegative factors, the expectation of their product is <= product of their L^p norms. This follows by integrating one variable at a time with p-fold Holder (pad with factors 1); a partially integrated factor's pth power is the integrated original pth power. Apply p=2 to the indicators of avoiding the retained isolation events. Every connected set of size >=2 avoids these events, and (N-n)/2^n>1/2. If q events are retained, their avoidance probability is <=(15/16)^(q/2). Since 4*15^22<16^22, q<=21. Consequently

    t-iota <= e0+21.                                 (5)

Together with (4) this gives the stronger structural bound

    r <= c+2b+21-t+iota
      = c+2h+t+2epsilon+iota+21.                      (6)

In particular this is not the previous r<=c+2b bound: a large degree-three population forces substantial zero-length kernel edge budget.

### Read-four isolation weight, retaining the high-degree term

Take the isolation events centered at all nonroot degree-two and degree-three vertices, of weights w2=log(8/7), w3=log(16/15) (negative logs of avoidance probabilities). Low-degree variables belong to at most four supports. At high vertices, deleting at most

    D0=sum_high(deg_B(x)-4)=2c-2-t-2h

events suffices to cap every variable at four occurrences. Each deleted weight <=w2. Thus the retained weight W satisfies

    W >= w2(l-epsilon-D0)+w3(t-iota)
      = w2(r-2c+3+h-epsilon)+w3(t-iota).               (7)

Every connected set of size >=2 avoids the retained events; product Holder with p=4 gives W<4log 2. The exact numerical inequalities used below are

    4log(2)/w3 < 43,    2 < w2/w3 < 21/10.             (8)

Their integer checks are supplied at the end. Crucially (7) retains h with coefficient w2, rather than weakening it to w3 as in the older proof.

## 2. Cone reward and feasibility

A cone over a connected base component H of order a has simple-cycle cost equal to the number of nontrivial undirected simple paths plus simple cycles in H (cycles through the apex correspond to paths). For a tree the cost is T_(a-1), and the reward N(H)-a<=2^(a-1)-1, equality only for a star: delete a leaf, count its singleton and the sets through its neighbor in the smaller tree, and induct. Equality forces that neighbor universal in the smaller tree.

For a cyclic component use a spanning unicyclic graph. Let its attached group sizes at the cycle vertices be a_i>=1, with at least three groups. It has at least binom(a,2)+sum_(i<j) a_i a_j simple paths, cross sum >=2a-3 (minimize at a-2,1,1), and a cycle. Thus cost >=T_a. Its reward <=2^a-1-a<2^a-1, strictly below the abstract replacement by T_a plus units for any residual cost. This reward comparison need not fit the order.

The ratios (2^t-1)/T_t are nondecreasing. At x in [T_t,T_(t+1)-1], t>=5, a partition omitting T_t earns at most (t+3)(2^(t-1)-1)/(t-1)<=2^t-2. For t=4 smaller parts earn at most x+2 rather than x+5; t=3 smaller parts earn only x rather than x+1. Thus all greedy parts of index >=3 are compulsory and any partition into 1 and 3 of residual <=5 ties. This proves the unrestricted cone reward bound f, strict for nonstar or cyclic components. Also f is increasing (add unit parts to an optimal partition), and f(d)=2^C-1+f(e).

Every optimal partition of e<=C uses at most max(10,3sqrt(2C)+1) nonisolated base vertices: for e<=5 use at most 2e, and otherwise its compulsory first T_t uses t+1 vertices and its residual <=t uses at most 2t. This explicitly handles the small-residual ties that need not contain T_2.

For A, C>=58 implies this bound is <=C and every optimal budget-d cone fits R>=2C+3. It gives the lower bound M_A=2^R+R+2^C-1+f(e)>2^R+n+2.

For B, 10C>=610+31j implies C>=61 and j<C/3-2, hence L>2C/3+2>C/2+3. Indeed j<=(10C-610)/31<C/3-2 directly. Also 3sqrt(2C)+1<2C/3+2 for C>=61 (square, or monotonicity of the resulting quadratic). Thus all residual optimal partitions fit L, and the ordinary greedy cones fit R. K_(2,C+1) has T_C cycles, rooted count 2^(C+2)-1 (only the pair of hubs missing), and root-deleted count 2^(C+1)+C+1. Glue the residual cone at its hub: rooted factor 2^L, avoiding-root count L+f(e). This gives M_B=2^R+2^(C+1)-2^L+R-1+f(e)>2^R+n+2. It exceeds the ordinary cone count by 2^C-2^L, positive for j>0 and zero for j=0.

## 3. Proof of A (n>=2C+4)

Suppose a maximizing graph has a nonuniversal block. First choose one with r>s. If r<=s and delta>=2, (1) contradicts M_A. If r<s and at least two other blocks, the sharper other sum in (1) contradicts M_A. If r<s and just one other block, either switch to that larger block when it is nonuniversal, or its universal root gives s<=C+1 (rank>=s-1), contradicting R>=2C+3. In the remaining r=s case, delta=1 forces exactly one root nonneighbor adjacent to all other nonroot vertices, for otherwise another missing pair or triple exists. Thus B contains K_(2,r-1), c>=r-2. Necessarily r=s=C+2, c=C and B is exactly K_(2,C+1) by equality of ranks. At least two other blocks give N<=2^R+r-1<M_A using N(B-v)=2^(r-1)+r-1. One other universal block contradicts s<=C+1; one other nonuniversal block also needs delta'=1 and c'>=C, impossible because 2T_C>d.

If s>=4, (3) and s<=c+2 imply R<=c+1+s+c/(s-2). Convexity on [4,c+2] forces c=C, since the endpoint maximum is <=2c+4 and R>=2C+3. Convexity on [4,C] excludes that entire subinterval (endpoints 3C/2+5 and 2C+1+C/(C-2), both <2C+3). At s=C+2, (3) contradicts r>s. The sole case is s=C+1,r=C+2,R=2C+3. Then (2) forces m=1, k=C+1. B-v is a connected tree on r vertices. All other blocks are universal at v: if at least two other blocks, a smaller nonuniversal one is impossible by the first paragraph; if just one, its delta'=1 would force rank >=C-1 and T_(C-1)>C residual cycles, impossible. The other root-avoiding counts total at most s+f(e), by the cone reward bound and the remaining cycle budget. Thus (1) with the actual B-v tree bound gives N<=2^R+R-1+f(e)<M_A.

Now s<=3, r>=2C+3-s>=2C>=c+4. The small-root restriction implies s<=1 for epsilon=1 and s<=2 for iota=1. Put A0=r-2c+3+h-epsilon>=6-s+h-epsilon>0, B0=t-iota. From (7),(8),

    2A0+B0 <= 42, hence 2h+t <=30+2s+2epsilon+iota.

Combine with (6) and r>=2C+3-s:

    2C+3-s <= C+51+2s+4epsilon+2iota,
    so C <= 48+3s+4epsilon+2iota.

The right side is at most 55,56,57 for root degree two, three, >=4 respectively. This contradicts C>=58. Hence no nonuniversal block at a maximum. The graph is a cone and Section 2 proves the exact value and all equality graphs.

## 4. Proof of B (growing below-threshold band)

Here R=2C+2-j. A nonuniversal block with r<=s cannot exist. If r<=C, (1) gives N<=2^R+2^C-2<M_B. The remaining r<=s case is j=0,r=s=C+1. With at least two other blocks, (1) gives N<=2^R+2^C-1<M_B. With one other, (1) forces delta=1 and rank >=C-1 as in Section 3. The other universal block would have rank >=C; a nonuniversal one must have delta'=1 and rank >=C-1. Both are impossible since 2T_(C-1)>T_C+C. Consequently every nonuniversal block has r>s, and all other blocks are universal at v.

Suppose first s<=3. Then r>=2C+2-j-s>=c+4 under the stated C,j condition. The small-root restriction applies as before. Let A0=r-2c+3+h-epsilon>=5-j-s+h-epsilon>=-j and B0=t-iota. Even if A0 is negative, (8) gives (w2/w3)*A0>=2A0-j/10. Hence (7),(8) imply

    2A0+B0 <43+j/10,
    2h+t <33+(21/10)j+2s+2epsilon+iota.

By (6) and r>=2C+2-j-s this yields

    C < 52+(31/10)j+3s+4epsilon+2iota
      <=61+(31/10)j,

contradicting 10C>=610+31j. This is the new small-exterior exclusion throughout the larger band.

Thus s>=4. If s<L, convexity of F(s)=C+1+s+C/(s-2) on [4,L-1] and (3) imply R<=F(s), impossible: F(4)=3C/2+5<R, and F(L-1)=2C-j+C/(L-3)<R because L>C/2+3. So s>=L and r<=C+2. If m>=2, (2) implies 2c-2>=3s-8>=3L-8>2C-2 since r>s and L>2C/3+2. Thus m=1, k=r-1, r<=c+2.

If c<C, (1) gives N<=2^R+N(B-v)-1. For r<=c+1, the last count <=2^C-1. For r=c+2 and k=c+1, B-v is a tree, giving N(B-v)<=2^(c+1)+c+1<=2^C+C. Both are strictly below M_B, since R>C+1. So c=C.

All other blocks have universal roots and residual cycle budget <=e. Their root-avoiding count totals <=s+f(e). If r<=C+1 then s>=L+1, and

    N <=2^R-2^(L+1)+2^(C+1)-1+s+f(e)<M_B

(the difference is at most -2^L-r). Therefore r=C+2,s=L,k=C+1, with B-v a tree. Now

    N <=2^R-delta*2^L+2^(C+1)+C+1+L+f(e)<=M_B.

Equality requires delta=1. The unique nonneighbor is adjacent to all C+1 other nonroot vertices. These edges and the root's C+1 edges exhaust r+c=2C+2 edges, hence B is exactly K_(2,C+1), with T_C cycles. Residual equality forces precisely optimal greedy-partition stars and isolates at the common root. Conversely these attain M_B. If no nonuniversal block occurs, the cone reward calculation gives exactly the ordinary greedy cone equality family at j=0 and strictly smaller values at j>0. This proves B.

## Exact diagnostic

The proof is analytic. These integer comparisons and finite endpoint diagnostics were run with Python 3; no floating-point bound or finite extrapolation is needed.

    from fractions import Fraction as F
    assert 4*15**22 < 16**22
    assert 16*15**43 < 16**43
    assert 8*15**2 > 7*16**2
    assert 8**10*15**21 < 7**10*16**21
    assert F(119,256) < F(1,2)
    for C in range(58,10001):
        assert (C-1)**2 > 18*C
        assert 3*C+10 < 4*C+6
        assert C < 2*(C-2)
        if C >=61:
            j=(10*C-610)//31
            L=C-j
            R=C+2+L
            assert 3*L > 2*C+6
            assert 2*L > C+6
            assert 3*C+10 < 2*R
            assert (L-1)**2 > 18*C
    print("PASS")

Result: PASS. The endpoint inequalities for the infinite ranges follow directly from the displayed linear hypotheses and the increasing quadratic comparisons; the loop is only a regression.

## Remaining obligations

Independent mathematical review of the read-two lemma and both integrations; comparison with any concurrent Agent49 improvement; scope/priority as in the main problem dossier. The lower-order maximum outside these bands and explicit minimum characterization remain separate obligations. Do not increment the verified-original count based on this partial theorem.
