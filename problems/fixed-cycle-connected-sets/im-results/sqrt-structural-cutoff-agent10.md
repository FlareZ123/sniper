# Square-root structural cutoff for the two-hub extremum

Agent 10, 2026-12-04. New author-level companion; independent review and novelty assessment pending. This strengthens the earlier [coefficient-two theorem](two-hub-threshold-agent10.md), not a new original problem or a new count. The improvement is analytic and uses no finite graph census. Section 6 proves the stronger exact constrained maximum at every order in the structural band, including when the unrestricted greedy partition cannot fit, via a constructive residual feasibility lemma and exact residual component knapsack.

## Statement

Let T_j=j(j+1)/2, d=T_C+e, 0<=e<=C, C>=16384, n=C+3+L, R=n-1, and L<=C. All cycle counts mean distinct simple cycles. Let f(x) be the unrestricted triangular reward, obtained by repeatedly subtracting the largest T_j<=x and adding 2^j-1. Let g(x) be the MINIMUM number of base vertices needed by any reward-maximizing partition: for x>=6 the largest triangular part T_j (j>=3) is forced, so g(x)=j+1+g(x-T_j); for 0<=x<=5, g(x)=3 floor(x/3)+2(x mod 3).

Write h=ceil(log_2(4C)), u=2h, K=h+2. Assume

    L >= max(660, ceil(sqrt(C))+2h+400, 8(h+3)).       (A)

Among connected simple n-vertex graphs having exactly d cycles the maximum is at most

    M=2^R+2^(C+1)-2^L+R-1+f(e).                     (B)

It equals M if and only if g(e)<=L. Every equality graph is K_(2,C+1) with a greedy reward-maximizing star cone of budget e attached at one hub, adding exactly L vertices (only partitions fitting L are used; any unused vertices are isolated in the base). At L=C, ordinary greedy universal cones of budget d also attain M, with no other equality graphs. In particular for g(e)>L the inequality is strict for every feasible graph, rather than a claim that the graph class is empty.

This improves the previous structural cutoff 2 sqrt(C)+O(1) to sqrt(C)+O(log C), without requiring the largest of the residual equality partitions to fit. Since g(e)=sqrt(2e)+O(e^(1/4)+1), the sufficient explicit-equality cutoff is max(sqrt(C)+O(log C), sqrt(2e)+O(e^(1/4)+1)). Uniformly in e this is sqrt(2C)+O(C^(1/4)), versus the previous 2 sqrt(C). The leading uniform sqrt(2) is unavoidable for *feasibility of the prescribed family*, since e=T_j near C forces a residual star using j+1 vertices. This is not a lower bound on the actual structural cutoff for small e.

## 1. Starting reductions

We use the one-cut-vertex grafting lemma and triangular cycle-rank inequality from the earlier proof, independently reconstructed for the original finite-template theorem in [B10](review-b-agent10.md). A maximizer is a bouquet of blocks at a root v; a graph which itself is a block can be rooted anywhere. A cyclic block of cycle rank c has at least T_c cycles (open-ear induction); hence c<=C and every vertex in it has degree at most c+1<=C+1. For a universal-root bouquet, its base components cost cycles plus nontrivial simple paths. A tree of j+1 vertices costs T_j and earns at most 2^j-1 connected sets beyond its order, with equality only for the star. A cyclic component of order k costs >=T_k and earns strictly less than the unrestricted triangular reward. The unrestricted reward maximizers have forced greedy parts of index >=3 and arbitrary terminal partitions of the remaining budget <=5 into costs 1 and 3. These are precisely the greedy/reward and equality lemmas of Section 1 of the pinned predecessor, blob 8f8cfdd4aa2a3ace7cabff96063280e2f5421640. In particular f is strictly increasing and f(d)=2^C-1+f(e).

If g(e)<=L, construct the stated two-hub bouquet. Its rooted core count is 2^(C+2)-1 and its avoiding-root core count is 2^(C+1)+C+1. The residual cone contributes rooted factor 2^L and avoiding-root count L+f(e), giving (B). For every universal-root graph the upper bound is 2^R+R+f(d)=M-(2^C-2^L), independent of residual feasibility. Equality at L=C requires the ordinary greedy cones. They fit there since the predecessor's crude bound g_max(e)<=2 sqrt(C)<=C (and R=2C+2), or directly using the recursion above. Thus for proving (B), and strictness when no construction fits, suppose an extremizer has N>=M and a nonuniversal block A at root v.

Set r=|A|-1, s=R-r, c=rank(A), k=deg_A(v), Z=nonneighbors of v in A, m=|Z|=r-k>=1, H=A-v, delta=2^r-N_v(A). Bouquet counting gives

    N <= 2^R-delta 2^s+N(H)+sum_other N(B_i-v)
      <= 2^R-delta 2^s+2^r+2^s-2.                    (1)

Here delta>=m. The exclusions r<=C and r=C+1 are exactly Section 2 of the predecessor and need no residual-feasibility assumption: if r<=C, (1) is <M. For r=C+1, s=L+1, delta>=2 is impossible; delta=1 forces K_(2,C) as a subgraph, c>=C-1. If c=C-1 the block is exactly K_(2,C) and N<=2^R+2^C+C-1<M. If c=C, any further nonuniversal block would by the same exclusions have rank at least C-1, exceeding total budget d. The remaining universal-root blocks earn at most s+f(e), so N<=2^R-2^(L+1)+2^(C+1)-1+s+f(e)<M. Consequently r>=C+2, s<=L, and A is the unique offending block. All other blocks have universal root. Put t=L-s=r-C-2. The degree bound at v gives m>=t+1. Since H is connected, with c+m edges,

    lambda=rank(H)=c+m-r+1 <= m-t-1.                (2)

As N>=M>2^R, r>s and (1) give delta<=2^(r-s). For each z in Z, its isolated-selection event gives delta>=2^(r-1-deg_A(z)), so deg_A(z)>=s-1, with at most one equality (another missing pair not containing that z would violate delta<=2^(r-s)). Using degree excess 2c-2 in A yields

    m(s-3)+r-3 <= 2c-2,   m(s-3)<=C-1.             (3)

The argument below replaces the old dichotomy s<=L/2 versus s>L/2.

## 2. Stronger single-center isolation lemma

**Lemma.** Under the starting conditions, replace the other blocks by s leaves at v to get J, an n-vertex graph of rank c and exactly s leaves. If t=L-s>=329, there is a vertex a, not itself a leaf, adjacent to every other vertex of J of degree <=3. If s>0 then a=v. If s=0 we may root the single block A at a. In either case write D for the minimum J-degree of a nonneighbor. If D<=L-60, then N<M, a contradiction.

Proof. The first claim is the star-forest lemma of predecessor Section 3, with its precise applicability expanded: N(G)<=N(J)+2^s, and if q denotes the probability of a connected uniform random selected vertex subset of size >=2 in J, N>=M implies

    q+(n+2^s)2^(-n)>1/2.

As s<=L<=C and n=C+L+3, n+2^s<=2^(n/2+1), hence q>1/2-1/512. Low vertices mean degree <=3. Eleven disjoint closed neighborhoods of low vertices give q<=(15/16)^11<1/2-1/512. A maximal such family therefore has union S0 of size <=40 meeting all low closed neighborhoods. For a in S0, the outside edges of degree-two vertices with exactly one neighbor a in S0 form a star forest (each edge touches a generating degree-one vertex). Let h_a be its matching number. Conditional on omission of a, a matched edge gives an independent isolation event with probability 1/4. Two centers with h_a>=4 would yield q<=1/4+(3/4)(3/4)^4=499/1024, impossible. If all h_a<=9, their covers adjoined to S0 have total size <=166, and every outside degree-two vertex has two neighbors in this enlarged S, every outside degree-three vertex at least one, and every outside leaf one. Degree counting gives |E(J)|>=2(n-|S|)-s, hence n-c<=331+s. This contradicts n-c>=L+3 because t>=329. Thus some a has h_a>=10. Conditional on omission of a, q0<=(3/4)^10. If any low x other than a were not adjacent to a, conditioning on a selected would leave its isolation event of probability >=1/16 intact, so q<=((3/4)^10+1-1/16)/2<1/2-1/512. This proves the center claim. It has at least ten neighbors, so if s>0 its adjacency to an appended leaf forces a=v.

There is at least one nonneighbor of a: deg_A(a)<=C+1 and r>=C+2. All such nonneighbors have degree >=4. Now use H0=A-a, a connected graph of rank lambda; let m_a be the number of nonneighbors of a in A. As before m_a>=t+1 and lambda<=m_a-t-1. Deleting the appended leaves if s>0 (they are at a) leaves precisely H0 after deleting a. In the rest of the lemma write m=m_a. Thus m>=330 and m<=r<=3C.

First recall the coarse conditional estimate q0<=(3/4)^(n-c-1) from predecessor Section 4. For completeness, on J-a put weight w(x)=1 for neighbors of a and 2 for nonneighbors. Then sum_x(w(x)-deg_(J-a)(x)/2)=n-c-1. Each appended leaf contributes 1 and avoidance probability <=1/2. Every original degree-two vertex is a leaf of H0, and all such leaves form groups at their centers; no two such leaves can be adjacent in the connected H0 of order >2. For a group of k>=1 leaves at center x, the avoidance probability is p_k=(1+2^(-k))/2 and its total contribution is w(x)-(deg_(J-a)(x)-k)/2. At a neighboring center this is <=1 (<=1/2 for k=1); at a nonneighbor it is <=min(k/2,2). In either case p_k<=(3/4)^contribution (for nonneighbors check k=1,2,3,>=4); negative contributions cause no difficulty. Ungrouped vertices have nonpositive contributions. Independence proves the coarse estimate. If D<=L/4, (3/4)^5<1/4 gives q0<=2^(-2(L+2)/5)<=(3/4)2^(-D-1) for L>=660.

**New large-D estimate.** Suppose D>L/4. Let U be all leaves of H0 and H1=H0-U. H1 is connected, has rank lambda, and contains all m nonneighbors of a, so has at least two vertices. For x in H1 write k_x for its number of neighbors in U, and let G be the number of centers with k_x>=1. Every leaf of H1 must be such a center, because otherwise it was already a leaf of H0. Therefore the degree-excess identity gives

    sum_{x:deg_H1(x)>=3} (deg_H1(x)-2) <= 2lambda+G.

Conditional on omission of a, connected selected sets of size >=2 must avoid isolation at all s appended leaves and all disjoint groups of U-leaves. If G>=3(t+2), then q0<=2^(-s)(3/4)^G<=2^(-s-t-2)=2^(-L-2), using (3/4)^3<1/2.

Otherwise G<3(t+2)<=4m, because m>=t+1>=330. A nonneighbor z with k_z<K has degree in H1 >=D-K+1, so contributes at least D-K-1 to the positive excess. By L>=8(K+1) and D>L/4, D-K-1>L/8. The number b of these bad nonneighbors is therefore

    b <= (2lambda+G)/(D-K-1) < 48m/L.

At least m-b>=m(1-48/L)>=(t+1)(1-48/L)>=t-48 nonneighbors have at least K leaf neighbors (last inequality uses t<=L, L>=660). Avoidance probabilities of their disjoint groups are <=(1+2^(-K))/2. Since m<=3C, 2^K>=16C, and exp(3/16)<3/2,

    q0 <= 2^(-s) ((1+2^(-K))/2)^(m-b)
       <= (3/2) 2^(-(s+m-b))
       <= (3/2) 2^(-L+48).

If D<=L-60, both large-D bounds imply q0<=(3/4)2^(-D-1). This is the same inequality obtained in the small-D case. Conditional on a selected, a minimum-degree nonneighbor has isolation probability 2^(-D-1), so q<=[q0+1-2^(-D-1)]/2<=1/2-2^(-D-4). The singleton and exterior correction is too small: n+2^s<=2^(n/2+1)<2^(n-D-4), since D<=L-60 and n>=2L+3. This contradicts the required q. QED.

The key new point is that the rank of the leaf-stripped H0 bounds the number of high-degree nonneighbors having few attached leaves. The earlier conditional estimate only charged about half a bit per unit of rank surplus; here essentially every one of at least t+1 nonneighbors is either charged a full bit or paid for by many other disjoint groups. Appended leaves account for the remaining s bits.

## 3. Apply the lemma to both troublesome regimes

If s<=u=2h, then t>=L-u>=sqrt(C)+400>=329. Let b be the number of nonneighbors of the common center a in J, so b>=L+1-s. Its neighbors have total degree at least 2(n-1-b)-s. The degree-sum identity (minimum nonneighbor degree D) gives

    D <= 3+(2c-n+1+s)/b
      <= 2+(C-1)/(L+1-s),

where if the first numerator is nonpositive then D<=3 already contradicts the center property; otherwise substitute b>=L+1-s. Since L+1-s>=sqrt(C)+401, D<=sqrt(C)+2<=L-60. The lemma excludes this entire regime.

Suppose s>u and m>L-h. By (3),

    s <= 3+(C-1)/m <= 3+C/(L-h) <= sqrt(C)+3,

since L-h>=sqrt(C)+400. Thus t>=2h+397>=329. The common center lemma applies and a=v because s>0. To estimate D more tightly, note that the induced subgraph H[Z] has at most m-1+lambda edges (its cycle rank is at most that of H). Hence

    sum_Z deg_H(z) <= |E(H)|+|E(H[Z])|
                    <= c+m+m-1+lambda
                    <= C+3m-2.

Therefore D<=C/m+3<=sqrt(C)+3<=L-60. The lemma again excludes the regime. This use of actual induced rank, rather than bounding H[Z] by a clique, is essential.

## 4. The remaining regime: s>u and m<=L-h

We retain the root-deleted rank bound (2). For z in Z, H-z has at least deg_A(z)-lambda components. Concentrating all but one vertex of every smaller component into the largest gives

    N(H-z)<=2^(r-deg_A(z)+lambda)+r<=2^(lambda+1)delta+r.

Any connected subset of H contains all Z (at most 2^k possibilities) or misses some z, hence

    N(H)<=2^k+m 2^(lambda+1)delta+mr.                (4)

If m>=2, (3) and s>u>=32 give m<=(C-1)/(s-3), so C>=3m+3. The sum of degrees over Z is <=C+m(m+1)/2 (or use the stronger estimate in Section 3); some z has degree <=C/2+(m+1)/2. Its missing-rooted-subset bound implies delta>=2^(m+2) using r>=C+2 and C>=3m+3. Also

    s-lambda-1 >= L-m >= h,  2^h>=4C>=4m,
    mr<=3C^2<=2^s,

since r<=3C, m<=C and s>2h. Substituting (4) into the first bound of (1), with other blocks contributing at most 2^s-1, gives

    N <= 2^R+2^k-(delta-1)2^s+m 2^(lambda+1)delta+mr-1
      <= 2^R+2^k-(3delta/4-2)2^s-1
      <= 2^R+2^(C+1)-2^L-1 < M.

Here 3delta/4-2>=2^(m-1), s+m-1>=L, k<=C+1. So m=1. It follows that r=C+2, s=L, k=C+1, c=C and lambda=0. The tree H has N(H)<=2^(C+1)+C+1; the other blocks have universal root and cycle budget <=e, hence their avoiding-root count is <=L+f(e). Thus N<=M. Equality forces delta=1, meaning the sole nonneighbor z is adjacent to every root neighbor. These edges exhaust A, so A=K_(2,C+1). The other blocks have exactly budget e by strict increase of f; equality requires their greedy reward-maximizing partition to fit in L vertices. Conversely every such feasible bouquet attains M, as already counted. Universal-root equality at L=C was dealt with in Section 1. This proves (A)-(B), including strictness if the residual family cannot fit.

## 5. Residual feasibility and open scope

For a first greedy index j>=3, j+1>sqrt(2e)-1 and the residual is <=j. For any positive x, the first index l uses at most l+1 vertices, the residual uses at most 2l (unit parts suffice for this coarse bound on any partition's vertex use), so g(x)<=3 sqrt(2x)+1. Thus g(e)<=sqrt(2e)+3 sqrt(2 sqrt(2e))+2, which gives the asserted asymptotic and a direct exact recursion for testing feasibility. This is a feasibility constraint for the unrestricted greedy reward. Section 6 establishes the exact structural constrained optimum even when that reward cannot fit. For e small the new structural cutoff has leading coefficient 1; whether it can be reduced further, including the minimal order for e=0, remains open. The all-order finite-template characterization and its separate source/novelty gate are unchanged. No promotion or count claimed.

## 6. Exact constrained maximum throughout the structural band

The feasibility limitation in (B) can be removed entirely by retaining the constrained residual reward. This is a stronger theorem than (B), not just an upper bound.

For a connected simple base component Q, write w(Q) for its number of nontrivial undirected simple paths plus its number of simple cycles, and rho(Q)=N(Q)-|Q|. For ell>=0 define F_ell(x) as the maximum of sum rho(Q_i) over multisets of nontrivial connected components with total order <=ell and total w=x, taking F=-infinity when impossible. Isolated vertices fill unused space. For ell=0, F_0(0)=0; generally F_ell(0)=0. Thus F_ell(x) is the exact avoiding-root excess in an ell-vertex base of a universal cone of cycle budget x. In particular F_ell(x)<=f(x), with equality iff g(x)<=ell.

**Stronger theorem.** Under (A), for every 0<=e<=C there exists a residual cone with e cycles and L extra vertices. The exact unrestricted maximum at n=C+3+L is

    M_L=2^R+2^(C+1)-2^L+R-1+F_L(e).                (C)

Every maximizer has precisely one K_(2,C+1) block with a residual universal-root cone attaining F_L(e), except the additional ordinary greedy-cone equality family at L=C. The latter is exactly as in (B). This proves the two-hub structure even in the infeasible-greedy regime; the smaller residual optimization in (C) is a finite exact component knapsack, not an unrestricted n-vertex search.

**Residual feasibility.** For k>=0 take a K4 with k pendant leaves distributed as evenly as possible among its four vertices, i.e. k_i in {floor(k/4),ceil(k/4)} and sum k_i=k. Its cost is exactly

    w_k=37+16k+binom(k,2)+2(k^2-sum_i k_i^2).

Indeed K4 has seven cycles and five simple paths between each pair of distinct core vertices (30 total). Each pendant leaf has one path to its anchor and five to each of the other three core vertices (16 total). Two leaves have one path when their anchors coincide and five otherwise. No cycle uses a leaf. Therefore w_k>=2k^2, because sum k_i^2<=k^2/4+1. Adding a leaf to a least-loaded anchor increases the cost by 16+5k-4 floor(k/4), at most 16+5k.

If e<37 use e disjoint base edges, consuming at most 72 vertices. Otherwise choose the largest k with w_k<=e, and realize the remainder x=e-w_k by the greedy star partition. Put q=sqrt(C). Since k<=sqrt(e/2)<=3q/4 and x<16+5k<=16+4q, the number of used vertices is at most

    k+4+g(x) <= 3q/4+5+3 sqrt(32+8q)
              <= q+94.

For the last inequality use sqrt(a+b)<=sqrt(a)+sqrt(b), 3 sqrt(32)<17, and sqrt(72q)<=q/4+72 by the arithmetic-geometric mean inequality. By (A), q+94<=L. This gives a universal-root residual cone for every e, with no arbitrary cycle-count compiler or unproved representation premise. Exact independent diagnostic: literal DFS counts for k=0,...,11 match w_k; integer greedy representation for every e=1,...,100000 fits sqrt(max(16384,e))+94. The construction and bound, not these tests, prove all e.

**Structural proof with the constrained comparator.** The constructed two-hub graph with an optimal residual cone attains M_L. Suppose an extremizer has N>=M_L. Every inequality in Sections 1–4 relying only on N>2^R or on N>=2^R+2^(C+1)-2^L+R-1 remains valid verbatim, as F_L(e)>=0. There are exactly three places needing adjustment when f(e) is replaced by F_L(e).

(1) Universal-root graphs: if L<C, their upper bound differs from M_L by at least 2^C-2^L-f(e)>0. In fact f(e)<=C 2^sqrt(2C)<2^(C-1) for C>=16384 (use sqrt(2C)<=C/2 and log2 C<=C/2-2). If L=C, the unrestricted residual greedy family fits and the old proof applies.

(2) The r=C+1, delta=1, c=C exceptional block: A contains K_(2,C) with hubs v,z, and its exactly one additional edge must join two common neighbors of the hubs. There are 2C-2 simple paths between those two vertices in K_(2,C): two of length two and 2(C-2) of length four. Consequently A has exactly T_(C-1)+2C-2=T_C+C-2 simple cycles, leaving budget at most two outside. The same small-r exclusion proves all other blocks have universal root (another r=C+1, delta=1 block would already exceed the remaining cycle budget). Their avoiding-root count is at most s+2, and now the bound is

    N <= 2^R-2^(L+1)+2^(C+1)-1+s+2 < M_L,

since s=L+1, R=C+2+L, F_L(e)>=0. This sharper cycle count replaces the old unrestricted f(e) estimate. All other small-r exclusions are unchanged.

(3) The final m=1 case: r=C+2, s=L, k=C+1, c=C and H=A-v is a tree. The avoiding-root count of the other blocks is at most 2^L-1. Thus if delta>=2,

    N <= 2^R-delta 2^L+2^(C+1)+C+1+(2^L-1)
      <= 2^R+2^(C+1)-2^L+C < M_L,

because R-1=C+1+L. So delta=1, independently of any monotonicity of the constrained reward. This forces precisely K_(2,C+1) and exact residual cycle budget e. The other universal-root blocks then have avoiding-root count <=L+F_L(e), with equality exactly for an optimal residual cone. This proves (C) and all equality cases.

**Effective residual optimum.** For each connected simple Q of order 2<=j<=L and w(Q)<=e, compute w(Q) by simple-path and cycle enumeration and rho(Q) by connected-set enumeration; keep every type realizing a maximal rho for its (j,w). Tree components can be replaced by stars at the same j,w with no loss and strict gain unless already a star. Nontrivial connected Q has w(Q)>=binom(j,2), so it suffices to enumerate j with binom(j,2)<=e. The dynamic programming recurrence is

    F_ell(x)=max_(j,w<=x;j<=ell) {rho_max(j,w)+F_(ell-j)(x-w)},

with F_ell(0)=0 and infeasible entries -infinity. Retain all maximizing transitions and all tied component types, then append isolates. This gives every extremizing residual multiset by backtracking. It is an exact smaller-order optimization; no polynomial-time claim is made for computing the cyclic-component catalogue. In the unconstrained case the greedy star formula and exact feasibility criterion in (B) remain the much simpler solution. The next frontier is an elementary description of the constrained cyclic-component catalogue, or a further structural cutoff below sqrt(C). No extra original solution count is claimed.
