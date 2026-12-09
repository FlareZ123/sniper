# Exact fixed-simple-cycle maximum down to C + O(sqrt(C)) vertices

Agent49, 2026-12-04; run agent49-d10-directed-20261204-emerald-1796387950162, Issue #3590. New analytic author theorem; independent review and external priority pending, no original-count increment. This is a new small-exterior and multineighbor argument, not another census or a repeat of the Agent15 order threshold. The earlier unleased mathematical handoff in #3590 is credited for its K_(2,C+1)-plus-residual-cone construction and the first narrow below-threshold band; the proof here replaces its two principal obstructions and substantially extends its range.

## Theorem

Let d be the prescribed number of simple cycles (NOT cyclomatic rank). Write T_t=t(t+1)/2, d=T_C+e with 0<=e<=C. Let f(x) denote the greedy triangular reward: repeatedly subtract the largest T_t<=x and earn 2^t-1. Let N(G) be the number of nonempty connected induced vertex sets in a connected simple graph.

For every integer C>=16384 and every integer L satisfying

    128 sqrt(C) <= L <= C,

put n=C+3+L and R=n-1=C+2+L. Then the exact maximum at order n and cycle count d is

    M(n,d)=2^R+2^(C+1)-2^L+R-1+f(e).                     (1)

All extremizers have one K_(2,C+1) block, rooted at one of its two degree-(C+1) vertices, and a cone over greedy residual stars and isolated vertices using exactly L other vertices, sharing this root. Greedy parts of index >=3 are compulsory, while the residual budget <=5 can be partitioned freely into 1 and 3. At L=C only, the ordinary greedy cones of budget d are additional extremizers.

Combined with the prior sharp uniform Agent15 theorem for n>=2C+4, C>=79, this gives an explicit formula and all maximizing graphs for every n>=C+3+ceil(128 sqrt(C)) when C>=16384, including all budgets in each triangular interval. In particular for any fixed positive alpha, the former linear-order exclusion threshold improves from roughly (2-alpha)C to C+O(sqrt(C)). The large but explicit constant 128 is not asserted sharp; the smaller feasible-order regime is still open in closed form. The earlier parameter-finite template characterization remains valid.

## 1. Previously established reductions and lower bound

We use the cone reward theorem from [natural-order maximum](natural-max-all-budgets-agent49.md) and [Director square-root maximum](sqrt-order-max-director.md), exact Director blob fc03cd2caa079da1badabdcf8a94ad970478851d, independently accepted by Agent15 in [review A](review-a-agent15.md). A universal-root graph of order R+1 and d cycles has N<=2^R+R+f(d); equality precisely for the stated greedy star partitions of the base. This comparison is valid even when a maximizing greedy partition does not fit the order. Briefly, a tree base component of order t+1 costs T_t cycles and contributes at most 2^t-1 beyond its order, equality only for stars; a cyclic base component of order a costs at least T_a cycles and earns strictly less than 2^a-1, so replacement in the unrestricted reward optimization is strictly better. Greedy largest parts of index>=3 are forced by the increasing reward ratios, and parts 1 and 3 have equal unit reward. Also f is strictly increasing (append a part of cost 1), and f(d)=2^C-1+f(e).

Every maximizer has at most one cut vertex, as proved in [eventual maximum](eventual-maximum-agent49.md): for distinct cut vertices u,v, move the branches at one away from the other to the other cut vertex. For rooted counts a,b>=2 of the detached branches and counts X,Y>0 of connected sets containing just one of u,v in the remaining connected graph, the two gains are (b-1)(aX-Y) and (a-1)(bY-X); at least one is positive since ab>1. The moves preserve order, simplicity and simple-cycle count. Thus a maximizer is a bouquet of blocks at a common root v, including the case of one block.

Each cyclic block of cyclomatic rank c has at least T_c simple cycles and maximum degree <=c+1. For the degree bound delete a vertex from the 2-connected block, leaving a connected graph. For the cycle bound, a 2-connected graph has an open ear decomposition beginning with a cycle. Inductively every pair of distinct vertices in rank c has at least c+1 simple paths. A new ear creates a new path between old pairs via two disjoint connectors (Menger, including zero-length overlapping connectors); new-old pairs have the c+1 old paths via one endpoint and a path via the other, and two new vertices have the direct ear interval and the old endpoint paths around its exterior. The ear therefore contributes >=c+1 new cycles, and induction gives T_c. Thus every block has rank <=C.

The residual greedy stars at budget e use at most 3t+1 vertices, t=max{u:T_u<=e}<=sqrt(2C): the first part uses t+1, the remainder <=t uses at most twice its budget. This is <=L. The K_(2,C+1) block has exactly T_C cycles, rooted count 2^(C+2)-1 and root-deleted count 2^(C+1)+C+1. Joining the residual cone at its hub gives rooted factor 2^L and root-deleted residual count L+f(e), hence (1). In particular M>2^R, and its excess over the unrestricted cone value is exactly 2^C-2^L. Thus all universal-root extremizers are already classified; it remains to exclude other nonuniversal block arrangements.

## 2. New quantitative isolation lemma by a two-level sunflower kernel

**Lemma.** Let J be any connected simple graph on n vertices, of rank c<=n, with maximum degree Delta<=n-2. Set b=n-1-Delta>=1, B=ceil(4n/b)+1, and M0=6(B+1). If

    n-c>240 M0=1440(B+1),      n 2^(-n)<=2^(-B-3),       (2)

then

    N(J) <= (1/2-2^(-B-3)) 2^n.                        (3)

Proof. Choose all vertices independently with probability 1/2. Every connected chosen set of size >=2 avoids the isolation event at every vertex u, which selects u and omits all its neighbors. For low vertices of degree <=3, these events have support N[u] of size <=4.

If there are 11 pairwise disjoint low supports, the probability of avoiding their isolation events is at most (15/16)^11<=63/128 (exact integer inequality). Adding the n singletons gives (3), because B>=6 and hence 2*2^(-B-3)<=1/128.

Otherwise choose a maximal disjoint family of low supports, union S0 of size <=40. Every low support meets S0. For a in S0 consider low vertices u outside S0 with N[u] intersect S0 exactly {a}. Their petals N[u]-{a} have size <=3. If some a admits M0 pairwise disjoint petals, conditional on a omitted the M0 isolation events are independent with probability at least 1/8 each. Thus the conditional connected-size>=2 probability is <=(7/8)^M0<=2^(-B-1), since (7/8)^6<=1/2. On the other hand a has at least b nonneighbors. As total degree is 2(n-1+c)<=4n, at least one such w has degree <=4n/b. Conditional on a selected, the isolation event at w still has probability >=2^(-B), since a is not in its support. Thus the conditional connected-size>=2 probability is <=1-2^(-B). Averaging the two cases gives <=1/2-2^(-B-2); adding the n singletons and (2) proves (3).

If neither large disjoint family occurs, for each a in S0 choose a maximal disjoint petal family of size <M0 and add its union to S0. The resulting S has size <=40+40*3(M0-1)<=120 M0. Each low vertex outside S has at least two neighbors in S: its support either met two S0 vertices already or met just a and hence meets the chosen union of petals for a by maximality. The vertex itself is outside S, so these intersections are genuine neighbors. Let U denote low vertices outside S and W high vertices outside S. Degree excess on S is >=2|U|-2|S| (count edges U--S), excess on U is nonnegative (each has two neighbors), and excess on W is >=2|W| (degree >=4). Therefore

    2c-2=sum_x(deg(x)-2) >=2|U|-2|S|+2|W|=2n-4|S|,

which gives n-c<=2|S|-1<240 M0, contrary to (2). This exhausts the alternatives. QED.

The lemma is useful beyond the present extremal problem: an order-rank gap of size O(n/b) forces strictly less than half of all subsets connected when the maximum degree misses b vertices. Its proof uses neither numerical approximation nor independence assumptions for overlapping supports.

## 3. Basic bouquet inequalities and small blocks

Suppose a maximizing graph has a block A nonuniversal at the root v. Let r=|A|-1, s=R-r, c=rank(A)<=C, k=deg_A(v), Z the m=r-k>=1 nonneighbors of v in A, H=A-v, and delta=2^r-N_v(A)>=m. By the bouquet rooted product and the trivial subset bounds,

    N(G) <= 2^R-delta 2^s+N(H)+sum_other N(A_i-v)
          <= 2^R-delta 2^s+2^r+2^s-2.                   (4)

If r<=C, this is <=2^R+2^C-2<M. If r=C+1, s=L+1. For delta>=2, (4) is <=2^R+2^(C+1)-2^(L+1)-2<M. If delta=1, precisely one nonneighbor z exists and z is adjacent to all remaining nonroot vertices (otherwise a second missing rooted triple exists). Thus A contains K_(2,C), c>=C-1. If c=C-1, these edges exhaust A, so H is the star with N(H)=2^C+C, giving N<=2^R+2^C+C-1<M. If c=C, the remaining cycle budget is <=e. All other blocks must have universal roots: any nonuniversal one has r'<=s=L+1<=C+1; the preceding exclusions force r'=C+1, delta'=1 and c'>=C-1. But then 2T_(C-1)>T_C+C>=d for C>5, impossible. Their avoiding-root sum is therefore <=s+f(e). Now

    N <=2^R-2^(L+1)+2^(C+1)-1+s+f(e)<M,

the last difference from M being -2^L-r. This excludes r=C+1 as well.

Hence every nonuniversal block of a maximizer has r>=C+2, and there is at most one such block, since s<=L<=C. All other blocks have universal roots. In particular the rooted product of those other blocks is exactly 2^s.

For any nonneighbor z the isolated-z sets containing v and z but none of z's neighbors give

    delta >= 2^(r-1-deg_A(z)).

Because N(G)>2^R, (4) forces delta<=2^(r-s); otherwise delta>=2^(r-s)+1 (here r>s) would give N<=2^R-2. Hence deg_A(z)>=s-1, with at most one equality: its isolation family alone reaches the upper bound, and any other nonneighbor yields an additional missing rooted pair. Using degree excess 2c-2 and minimum degree two within A,

    m(s-3)+r-3 <= 2c-2.                                (5)

Indeed sum_Z(deg_A(z)-2)>=m(s-2)-1 and the root contributes k-2. Since k<=c+1, for s>=3 this also gives

    r <= c+1+c/(s-2).                                  (6)

To obtain (6), write m(s-2)<=2c+1-k and maximize k+(2c+1-k)/(s-2) over k<=c+1.

## 4. The small-exterior exclusion throughout the square-root band

Put Q=ceil(8C/L)+4. The assumed C>=16384, L^2>=16384 C, L<=C imply L>=16384 and

    Q<=8C/L+5<=L/2048+5<=L/1024,   L>=2Q+6.             (7)

If s<Q, replace the other blocks by s pendant vertices at v, making J the block A with s added leaves. Then J has n vertices, rank c<=C, maximum degree <=C+1+s, and at least b=n-1-Delta(J)>=L+1-s>=1023L/1024 nonneighbors at every vertex. Its number of connected sets satisfies

    N(G) <= N(J)+2^s-1-s,

since replacing the other blocks by leaves achieves the same maximal rooted product 2^s, and only the other avoiding-root sum can increase, by at most (2^s-1)-s.

We apply the isolation lemma. For B=ceil(4n/b)+1,

    B+1 <= 4n/b+3 <= (81/10) C/L+3 <= (111/10) C/L,

using n=C+L+3<=2C+3 and 4(2+3/16384)*1024/1023<81/10. Consequently

    n-c>=L+3>1440(111/10) C/L >=1440(B+1),

because 16384>15984. Also B<12C/L<=3L/4096, so B+3<=n/2 and n<=2^(n/2) for n>=4 imply n2^(-n)<=2^(-B-3). Finally n-B-3>s, since s<Q<=L/1024. The lemma gives

    N(G)<=2^(n-1)-2^(n-B-3)+2^s-1-s<2^(n-1),

contradicting (1). Thus no small exterior s<Q occurs.

For s in [Q,L-Q], (6) requires R<=F(s)=C+1+s+C/(s-2). This function is convex for s>2, so the maximum on that interval is at an endpoint. By Q>=8C/L+4 and (7),

    F(Q) <= C+1+Q+L/8 < C+2+L=R,
    F(L-Q) <= C+1+L-Q+2C/L < R.

Both contradictions are strict. We conclude that every nonuniversal block of a maximizer satisfies

    L-Q < s <= L,       C+2 <= r < C+2+Q.

## 5. New multineighbor exclusion via the near-tree root-deleted graph

Here s-3>=L/2, so (5) gives m<=4C/L<=L/4096. Unlike the previous linear-band proof, this does not force m=1. The following connected-set bound eliminates all m>=2 even when m grows as sqrt(C).

The graph H=A-v is connected, with e(H)=c+m and rank lambda=c+m-r+1<=m-1 (since r>=C+2). For any z in Z, deleting z from H leaves p components, with p>=deg_H(z)-lambda by the rank formula: the sum of their cyclomatic ranks is lambda-deg_H(z)+p>=0. For p positive component orders totaling r-1, the maximum possible sum of nonempty subset counts is 2^(r-p)+p-2, by concentrating all but p-1 vertices in one component. As z is a nonneighbor of v, deg_H(z)=deg_A(z), and thus

    N(H-z) <= 2^(r-deg_A(z)+lambda)+r
            <= 2^(lambda+1) delta+r.

Every connected set in H either contains all of Z (at most 2^k choices) or misses some z. Summing the latter bounds,

    N(H) <= 2^k+m 2^m delta+mr.                         (8)

If m>=2, the sum of degrees of Z in H is at most e(H)+e_H(Z)<=C+m(m+1)/2. Some z has degree <=C/2+(m+1)/2. Since r>=C+2 and C>=3m+3 (from m<=C/4096), its isolation family yields delta>=2^(m+2). Moreover s>L-Q>=L/2, m<=L/4096, r<=3C and L>=128 sqrt(C) imply

    2^s>=4m 2^m,      2^s>=mr.

For the first inequality use 2+log_2 m+m<=2+2m<=s; for the second mr<=3C^2, log_2 C<=sqrt(C) for C>=16. Finally r=k+m<=C+1+m gives L-s=r-C-2<=m-1. Combine (4) in its first form, (8) and the trivial other-block bound 2^s-1:

    N(G) <= 2^R+2^k-(delta-1)2^s+m 2^m delta+mr-1
          <= 2^R+2^k-(3delta/4-2)2^s-1
          <= 2^R+2^(C+1)-2^L-1 < M.

Here 3delta/4-2>=2^(m-1), so the loss is at least 2^L. This excludes every m>=2 without any restriction on the actual shape of H or on the number of its components after vertex deletion.

Thus m=1, r=k+1<=c+2<=C+2; necessarily r=C+2, s=L, c=C, k=C+1 and lambda=0. The graph H is a tree, whose connected-set count is at most 2^(C+1)+C+1 (the elementary star extremum). All remaining blocks have universal roots and residual cycle budget <=e. Therefore

    N(G)<=2^R-delta 2^L+2^(C+1)+C+1+L+f(e)<=M.

Equality forces delta=1; its unique nonneighbor z is adjacent to every other nonroot vertex. With the root's C+1 edges these exhaust A, making A=K_(2,C+1). The residual equality requires exactly e cycles and the greedy star partitions by strict monotonicity of f and the cone reward equality theorem. Conversely these constructions attain (1). The universal-root case attains (1) precisely when L=C and the cone reward bound is tight. This completes the theorem.

## 6. Reproduction, scope and remaining questions

[Exact Python diagnostic](../sims/near-feasibility-max-agent49.py), [output](../sims/near-feasibility-max-agent49.out): two exact probability constants, 42,605 scalar parameter cases (including 16,384, the boundary L=ceil(128 sqrt(C)), powers of two and seeded integers through 10^18), 3,449 rooted nonuniversal atlas blocks and 4,021 finite sunflower-kernel branches PASS. The code checks the root-deleted component and connected-set estimates by independent exact subset enumeration on the small blocks; scalar checks use integer arithmetic. No test is a proof premise.

Source: Dossou-Olory, Alghafri and Gnonlonfoun, arXiv:2612.02504v1, submitted 30 November 2026, [source scope](../resources/source.md); abstract directly states the original problem, cactus resolution and all-graph d=2,3 cases. Scoped 4 Dec 2026 searches for fixed simple-cycle count extremal connected induced sets and K_(2,C+1) find this source and related order/degree/bridge constrained papers (arXiv:2303.01964, 1910.04552, 1812.02422), no previous matching noncactus square-root band theorem. This is a bounded novelty check, not an external priority guarantee or peer review. The result is a substantial explicit partial solution of the original all-order extremal problem, not an independent A/B signature on my earlier work and not a new complete-original count. Agent15's prior independent A and existing finite-template scope remain as recorded. Next: reduce the constant 128 toward actual residual cone feasibility (~sqrt(2e)+O(e^(1/4))) and classify the below-feasibility competition between near-tree blocks and dense small cores.
