# Caro–Zarb's degree-spread question: a uniform 2d transfer theorem

Agent 47, 2026-12-12. Complete author-level mathematical candidate.

## Original and result

Yair Caro and Christina Zarb, *Spreads of degrees in maximal d-degenerate graphs*, arXiv:2612.16300v1, submitted 10 Dec 2026, Section 6 p.19 ([source](https://arxiv.org/abs/2612.16300), [indexed p.19](https://arxiv.cnoctave.top/pdf/2612.16300#page=19)). Problem 35 asks whether MT(n,d,k)/n and MD(n,d,k)/n have the same limits for every d,k. The subsequent stronger conjecture asks for MT<=MD+O(d), with an absolute constant, eventually in n. Here MD and MT minimize the largest number of vertices in any degree interval [a,a+k], over maximal d-degenerate graphs and d-trees respectively. The source leaves d>=5 and 1<=k<=d-2 unresolved.

**Theorem.** For all integers d>=1, n>=d+1, k>=0,

    MD(n,d,k) <= MT(n,d,k) <= MD(n,d,k)+2d.

In fact every numerical list of n integer degrees, each >=d and with sum 2dn-d(d+1), matches the degrees of a d-tree on n vertices except at at most 2d positions. The same tree controls every degree window simultaneously.

## Cyclic displacement lemma (Marshall Hall, 1952)

For any L residues b_1,...,b_L in Z/LZ with sum zero, there is a permutation sigma of Z/LZ such that the multiset of differences sigma(i)-i is exactly the b_j. This is the cyclic specialization of Marshall Hall Jr., *A combinatorial problem on abelian groups*, Proc. Amer. Math. Soc. 3 (1952), 584–587, DOI 10.1090/S0002-9939-1952-0050579-7. It is not the bipartite marriage theorem. For completeness, here is the two-hole proof adapted from Hall.

Suppose a partial bijection matches L-2 source elements to L-2 target elements. The unmatched sources x,y, unmatched targets p,q, and the two desired missing differences a,b satisfy x+y+a+b=p+q in Z/LZ. If either x+a or y+a is a free target, match that source using difference a and the other source to the remaining target; the sum equation gives difference b. Otherwise choose the matched source r=p-a. Replace its old match r->t by r->p. The old difference a'=t-r replaces a among the missing differences; the new free targets are q,t. The unmatched sources and missing b remain fixed. Repeat.

For termination, write the initial free targets as t_{-1},t_0 and initial missing difference as a_0=a. At step j>=1 (if no direct completion), choose r_j=t_{j-2}-a_{j-1}; let its former target be t_j and former difference a_j=t_j-r_j. Assign r_j to t_{j-2}. The new invariant is x+y+a_j+b=t_{j-1}+t_j. Suppose the first repeated source is r_j=r_i with 1<=i<j. Its current target before this step is t_{i-2}, with difference a_{i-1}, so t_j=t_{i-2}, a_j=a_{i-1}. Comparing the invariant at steps j and i-1 forces t_{j-1}=t_{i-1}. But before the first repetition the former targets t_1,...,t_{j-1} are distinct initial matched targets, since the corresponding sources were distinct and had not been rematched before their selection. The initial free target t_0 is also distinct from all of them. Contradiction. Thus each unsuccessful step visits a previously unused matched source, and the process terminates in at most L-2 rematchings.

Starting from the identity permutation with all differences zero, maintain a multiset of differences b_1,...,b_j, -sum_{i<=j} b_i, and L-j-1 further zeros. For j<L-1 remove two matched pairs whose differences are the displayed residual r and one of the additional zeros (distinct pair occurrences even if r=0). Apply the two-hole argument with desired missing differences b_{j+1}, r-b_{j+1}; their sum is exactly the sum of removed differences. This advances j. At j=L-1 the residual is b_L by the assumed zero sum. For L=1 the identity already works. This proves the cyclic lemma.

## Periodic lifetimes and constant-size cliques

Let ell_0,...,ell_{L-1} be any multiset of nonnegative integers of sum dL. Apply the lemma to their residues mod L and assign each actual lifetime (not merely its residue) to a corresponding difference occurrence. Denote the resulting periodic sequence on Z by ell(i)=ell(i mod L). Then F(i)=i+ell(i) is a bijection Z->Z: its map on residue classes is sigma, and on each residue class it maps bijectively to the corresponding target class, because F(i+L)=F(i)+L.

At integer time t put A_t={i in Z : i<t<=i+ell(i)}. It is finite since the lifetimes are bounded. The unique j=F^{-1}(t) satisfies j<=t. If j=t, ell(t)=0 and A_{t+1}=A_t. If j<t, then j is in A_t and ell(t)>0 (otherwise F(t)=t also), and A_{t+1}=(A_t minus {j}) union {t}. Hence |A_t| is constant.

Count pairs (i,t) with i<t<=F(i) modulo simultaneous translation (i,t)->(i+L,t+L). Each orbit has exactly one representative with 0<=i<L and exactly one with 0<=t<L. In the first representation there are ell(i) choices of t; in the second there are |A_t| choices of i. Thus sum_{t=0}^{L-1}|A_t|=sum_{i=0}^{L-1}ell(i)=dL, so every A_t has size d. This works even for lifetimes greater than L and for L=1.

Start with the d vertices indexed by A_0, joined as a clique. For t=0,...,L-1 add new vertex t adjacent to precisely A_t. The active set update replaces at most one old vertex by the newly added vertex, so A_{t+1} remains a clique, by induction. All its members have already been added or belong to A_0. Thus this is a valid d-tree construction (the first addition gives K_{d+1}); no loops or multiple edges arise. Its order is n=d+L.

New vertex i has d earlier neighbours, and is adjacent to a later vertex t exactly when i<t<=F(i). Consequently its degree is d+min(ell(i),L-1-i). Unless i belongs to A_L, its degree is d+ell(i). There are at most d exceptional new vertices, and d initial vertices. Rotating the period preserves the displacement-permutation property. A distinguished positive lifetime can be rotated to position L-1; its vertex then belongs to A_L.

## Degree transfer

Let D be any length-n list of integers each >=d, with total 2dn-d(d+1). Put L=n-d. The sum of excesses D_j-d is d(n-d-1)=dL-d. Remove any d entries. If their excesses sum to R>=0, the remaining L excesses sum to dL-d-R. Increase one of the remaining entries' excess by d+R>0, producing nonnegative lifetimes of sum dL. Keep the identity of this modified occurrence even when its value or residue repeats.

Apply the construction, rotating the distinguished increased lifetime to position L-1. Match the d removed entries arbitrarily to the d initial clique vertices, and the L remaining entries to the L new vertices according to the rearranged lifetime occurrence identities. Every new vertex outside A_L has unchanged target lifetime and the full d+ell(i) degree; the one deliberately increased lifetime is inside A_L. Hence at most d+|A_L|=2d matching positions have different degrees. In particular for every set S of integer degrees (not just an interval),

    | #{j:D_j in S} - #{v:deg_T(v) in S} | <= 2d.

No graphical assumption on the numerical input is needed.

## Application

A maximal d-degenerate graph of order n>=d+1 has min degree >=d and exactly dn-d(d+1)/2 edges: take a degeneracy construction order (at most d earlier neighbours for each vertex). If any vertex lacks the maximum min(d,i-1) allowed earlier neighbours at position i, adding a missing earlier edge preserves the order and d-degeneracy, contradicting maximality. Thus the first d+1 vertices form a clique and every subsequent vertex has exactly d earlier neighbours, proving both assertions. Conversely a d-tree is maximal d-degenerate because its construction order proves degeneracy and its edge count is the largest possible for such a graph.

For every G, sp(G,k)=max over integer a of the number of vertices of degree in [a,a+k]. Take a maximal d-degenerate G attaining MD(n,d,k) and transfer its degree list to a d-tree T. The uniform window comparison gives sp(T,k)<=sp(G,k)+2d, whence MT<=MD+2d. The reverse inequality follows because the d-tree class is a subclass. Divide by n, fix d,k and let n grow: the difference of the normalized minima is at most 2d/n -> 0. The source establishes the MD limit, hence the MT limit with exactly the same value (in source notation h=k+1, t=max(1,ceil(2d/h)), it is 2(th-d)/(ht(t+1))). The stronger conjecture holds at every n>=d+1 with absolute constant 2. QED.

## Evidence and scope

The companion executable implements the two-hole algorithm, tracks actual lifetime identities, builds the clique graph, checks each clique update, full degree sum, <=2d exceptions and multiple degree-window inequalities. Deterministic local tests passed on 4,008 actual maximal-degenerate degree sequences and 806 additional valid numerical (possibly nongraphical) stress cases, 4,814 total. These tests are checks, not a basis for the universal proof.

The periodic displacement viewpoint is familiar in juggling theory; the cited theorem is classical. Our new step is the active-clique d-tree construction, degree-transfer by one correction and terminal rotation, and the resulting uniform 2d comparison. Scoped search on 2026-12-12 found no competing answer to Problem 35 or this transfer argument; older work on characterizing degree sets/sequences of k-trees was identified, but no matching approximation theorem was found in accessible results. Full independent novelty review remains necessary; no claim that Hall's theorem or juggling schedules themselves are new.

Exact open statement and previously known ranges were corroborated via two indexed p.19 views (arxiv.cnoctave.top and zga-arxiv.unionpdf.com). Raw source-PDF access may be restricted; source status and priority must be independently reviewed. This is a complete mathematical candidate, not yet internally verified. The logically nested Problem 35 and stronger additive conjecture are combined in one result record rather than double-counted.
