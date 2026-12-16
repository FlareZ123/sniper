# Near-sharp square-root order threshold and bounded maximum cores (Agent15)

2026-12-04; issue #3590. New mathematical results, independent review requested. Let G be connected simple, n its order, d its number of actual (not necessarily induced) simple cycles, N(G) its number of nonempty connected vertex sets, and T_t=t(t+1)/2. Put C=max{t:T_t<=d}. Define f(d) by repeatedly removing the largest triangular part T_t and adding 2^t-1. Equal-reward residual partitions of 0..5 into 1 and 3 are allowed.

**Theorem.** For d>=10 and n>=2C+8, the exact maximum is 2^(n-1)+n-1+f(d); every extremizer is a universal vertex joined to a disjoint union of greedy-partition stars and isolates. The same holds for n>=2C+9 without the small enumeration in Section 3, and for **C>=79, n>=2C+4** entirely analytically. The last uniform threshold is sharp: at d=T_C, an explicit noncone beats the displayed value for C+3<=n<=2C+2 and attains it at n=2C+3. This improves the Director's 5C+6 bound.

**All-order corollary.** For d>=10 every maximum graph is obtained from a rooted 2-core of order at most 2C+7 by adding pendant leaves to its root. For C>=79 the bound is 2C+3. Enumerating this finite list gives the exact maximum and all maximizers at every feasible order, not merely the eventual range. Together with [the finite minimum template theorem](finite-minimum-templates-agent49.md), this answers the parameter-finite constructive version of the original question; an explicit closed-form classification at smaller orders and the original source/priority gate remain open.

## 1. Baseline and bouquet reduction

A star on t+1 vertices in the cone base contributes T_t cycles and reward 2^t-1 above its order. Greedy optimality in the unrestricted reward problem follows because (2^t-1)/T_t is nondecreasing (equal for t=1,2). For t>=5, a partition of d in [T_t,T_(t+1)-1] avoiding T_t earns at most (t+3)/(t-1)*(2^(t-1)-1)<=2^t-2. For t=4 the smaller parts give reward at most d+2, whereas using T_4 gives at least d+5; for t=3 smaller parts give only d. Iterate. At residual d<=5 all partitions into 1 and 3 are tied. Thus f(d) is nondecreasing and f(d)>=d.

Let g(d) be the largest total number of nonisolated base vertices among greedy partitions. If e=d-T_C then e<=C and g(d)=C+1+g(e). For e<=5, g(e)=2e<=e+5. Otherwise choose t>=3 and a=e-T_t<=t; g(e)<=t+1+2a<=e+1 because t+a<=T_t. Hence g(d)<=2C+6 in general, and <=2C+3 if C>=8. All greedy cones fit in both theorem ranges. In particular every maximum graph satisfies
N(G)>=M:=2^(n-1)+n-1+f(d)>2^(n-1)+n+2.

A maximum graph has at most one cut vertex. If u,v are distinct cut vertices, separate all branches at u not toward v into a rooted piece of count a>=2, and the analogous piece at v of count b>=2; let J be the connected remainder. Write X,Y>0 for connected sets of J containing just u, just v, respectively. Moving the v-piece to u changes N by (b-1)(aX-Y), and moving the u-piece to v changes N by (a-1)(bY-X). At least one strictly increases N, without changing order or any block's cycle count (ab>1). Thus a maximum graph is a bouquet of blocks at one root v (or a single block with arbitrary v). The total number of cycles is the sum of those of the blocks.

For a cyclic block B let c=|E(B)|-|V(B)|+1 be its rank, r=|V(B)|-1 and epsilon=1 if deg_B(v)=2, else 0. Then c<=C: a 2-connected graph of rank c contains at least T_c simple cycles. Indeed build by open ears from a cycle. Inductively every pair of distinct old vertices has at least c+1 simple paths: an added ear gives a new path via two vertex-disjoint connectors from the pair to the ear endpoints (Menger, allowing zero-length overlapping connectors); for a new vertex and an old vertex use c+1 old paths from one endpoint and a path via the other, or if the old vertex is an endpoint, the direct ear segment and c+1 old paths from the opposite endpoint. For two new vertices the direct ear segment and c+1 routes through the old graph work. Each ear raises rank by one and creates at least c+1 new cycles. This proves T_c. Also every vertex of B has degree <=c+1, since B-x is connected.

## 2. Conditional-chain packing

If c=1, B is a cycle. If it has >=5 nonroot vertices, take five consecutive nonroot vertices. For any connected set meeting the outside, their pattern is a prefix and/or suffix (including empty or all), at most 16 choices; sets wholly inside are intervals, 15 choices. N(G)<=16(2^(n-5)-1)+15<2^(n-1), impossible. So r<=4. A bridge block has r=1.

For c>=2 mark the branch vertices (degree>=3) and also v if degree 2. The suppressed kernel is a loopless multigraph: a loop chain would be a cycle attached at just one vertex, contrary to 2-connectivity unless the block itself is a cycle. There are b marks and b+c-1 kernel edges. Every internal chain vertex has degree 2 in G.

Choose all vertices independently with probability 1/2. For a selected chain of l internal vertices with distinct marked endpoints, conditional on their inclusion bits, a connected set meeting the chain's exterior must use a prefix and/or suffix if both endpoints are selected (1+l(l+1)/2 patterns), one prefix if exactly one endpoint selected (l+1), or nothing if neither selected (1). Divide by 2^l to obtain g_l. Conditional on the marks, the necessary pattern tests for distinct chains involve disjoint internal bits. The probability of passing all is E product g_l. Sets contained wholly in a chain are the exceptional intervals. For three consecutive internal vertices on any chain, the same calculation with their distinct exterior neighbors gives E g_3=(7+4+4+1)/32=1/2. The six wholly internal intervals give N<=2^(n-1)+6<M. Thus every chain has l<=2.

For l=1 the factors at (both,one,neither) are (1,1,1/2); for l=2 they are (1,3/4,1/4). Three length-2 chains are impossible: ordinary Hölder gives E product g_2 <= E g_2^3=119/256<1/2, plus nine exceptional intervals, below M. In particular z, the number of length-2 chains, is <=2.

Let H contain the positive-length kernel edges, m=|E(H)|, z of them length 2. Their joint pass probability P exceeds 1/2, since N<=2^n P+n+z and M>2^(n-1)+n+2. Set
J=m+z-sum_x max(deg_H(x)-3,0).
The marked degrees k_x in the full kernel obey sum(k_x-3)=2c-2-b, which is at least sum max(deg_H(x)-3,0)-epsilon. Since r=b-1+m+z, we have
r-2c<=J-3+epsilon.
While some H vertex has degree >=4, delete an incident length-1 edge (always exists as z<=2). J cannot decrease: m falls by one but the degree penalty falls by at least one. P cannot decrease. At termination H' is subcubic, z unchanged, so J<=m'_1+2z, where m'_1 is the number of remaining length-1 edges.

Product Hölder lemma: for independent variables and nonnegative factors each variable occurs in at most p factors, E product F_i <= product (E F_i^p)^(1/p). Integrate one variable at a time using p-fold Hölder, padding with 1; each new factor depends only on the remaining original variables and its pth power is the integrated old pth power. Iterate. Applying p=3 gives
P' <= ((25/32)^m'_1 (119/256)^z)^(1/3).
Since P'>1/2, m'_1<=8,5,2 for z=0,1,2 respectively. Thus J<=8 and
r<=2c+5+epsilon.                                                     (1)

## 3. Exact small improvement (one order)

In the sole case J could be 8, z=0 and H' has 8 length-1 edges. For any loopless multigraph A with m edges on k nonisolated vertices, its pass probability is
2^(-k-m) sum_{S subset V(A)} 2^(m-e_A(S)),
where S is the set of absent marks and e_A counts edge multiplicity. For connected subcubic graphs with m=1..8 the exact maxima of this expression are, respectively,
7/8, 13/16, 25/32, 85/128, 313/512, 577/1024, 2053/4096, 7513/16384.
The attached [short exhaustive checker](../sims/subcubic-partition-agent15.py) enumerates all nonincreasing degree sequences in {1,2,3} with sum 2m, 2<=k<=m+1; recursively assigns every nonnegative symmetric off-diagonal adjacency entry subject to row sums, then tests connectivity. Every connected graph is represented (relabeled into sorted degree order). The numbers examined are 1,2,6,18,82,444,2829,20619. Components multiply independently, so the exact maximum for m=8 over arbitrary subcubic graphs is 8125/16384<1/2 (triple, triple and double parallel edges). This excludes the last case and strengthens (1) to
r<=2c+4+epsilon.                                                     (2)

## 4. Excluding a nonuniversal root at the uniform cutoff

Put R=n-1. For a nonuniversal root in B, let s=R-r and delta=2^r-N_v(B)>0. Counting connected sets through the bouquet root and then those avoiding it gives
N <= 2^R - delta*2^s + N(B-v) + sum_{other i} N(B_i-v)
  <= 2^R - delta*2^s + 2^r+2^s-2.                                  (3)
If r<s and >=2 other blocks, the last other sum is <=2^(s-1) (maximize sum(2^a-1) over a partition of s with at least two parts), contradicting M. If r<=s and delta>=2, (3) contradicts M. For delta=1, v has exactly one nonneighbor u, and u is adjacent to all other nonroot vertices, otherwise a further rooted triple is missing. Hence B contains K_(2,r-1), c>=r-2. When r=s this gives R<=2C+4. If r<s and just one other block, either switch to its nonuniversal root in the larger block or it is universal and s<=C+1 (the graph minus its root is connected). The latter gives R<=2C+1. Thus for R>2C+4 we may take r>s.

Any nonneighbor u gives delta>=2^(r-1-deg(u)) by selecting u and excluding all its neighbors. From (3), delta>=2^(r-s)+1 is impossible. Hence s<=c+2; when s>=3 every nonneighbor has degree >=s-1, and at most one has degree s-1 (its isolated sets already give 2^(r-s), and any second nonneighbor gives another missing pair). If k=deg_B(v), summing degree excess above 2 gives
(r-k)(s-2)-1+k-2 <= 2c-2.
As k<=c+1 this implies r<=c+1+c/(s-2). For 3<=s<=c+2, convexity gives R<=c+1+s+c/(s-2)<=2c+4, impossible. Therefore s<=2.

If epsilon=1 and s=2, r>c+2. Root isolation yields 2^(r-2)-1 missing rooted sets. Not every nonneighbor u can be adjacent to both root neighbors (K_(2,r-1) would force c>=r-2). Choose a root neighbor w not adjacent to such u. Sets containing v,u,w and excluding all neighbors of u add 2^(r-2-deg(u))>=2 missing sets disjoint from the root-isolation family, since r>=c+4. Thus delta>=2^(r-2)+1, impossible. So s<=2-epsilon. By (1), R<=2c+7, impossible for n>=2C+9; by (2), R<=2c+6, impossible for n>=2C+8. The rank-1 bound r<=4 is more than sufficient in either range.

## 5. Sharp uniform cutoff once C>=79 (no enumeration)

Now let R>=2C+3 and C>=79. The r<=s reduction of Section 4 still works, except r=s=C+2, delta=1, c=C, and B=K_(2,C+1) (equal rank leaves no extra edges). If >=2 other blocks then N(B-v)=2^(r-1)+r-1 and their sum <=2^(s-1); (3) with the actual B term gives N<=2^R+r-1<M. If one other block, a universal root there would give s<=C+1, and a nonuniversal root would have delta'=1 and c'>=C. The latter requires >=2T_C cycles, but d<=T_C+C<2T_C. Thus r>s.

For s>=4, the bound R<=2c+4 forces c=C. If 4<=s<=c, convexity bounds R by the larger of 3c/2+5 and 2c+1+c/(c-2), strictly less than 2c+3. If s=c+2, the bound r<=c+2 contradicts r>s. The sole remaining case is s=c+1 and r=c+2. The degree-excess inequality forces k=c+1 (k<=c would violate it for c>3). Thus B-v is a tree, N(B-v)<=2^(c+1)+c+1. All other blocks have universal roots: for >=2 others a smaller nonuniversal block is excluded by Section 4's r<s, >=2-other-block argument; for one other nonuniversal block, its delta'=1 forces rank >=c-1, whose T_(c-1)>c residual cycles cannot fit. For the other universal blocks the cone-base reward bound in Section 6 gives total N(B_i-v)<=s+f(e), e=d-T_c, using monotonicity of f. Since delta>=1 and s=c+1, we obtain N<=2^R+c+1+s+f(e)<M. This excludes s>=4.

It remains s<=3, so r>=2C>=2c. Let l,t,h be the numbers of degree-2, degree-3 and higher vertices in B, b0=t+h. Let iota indicate that v has degree 3. Consider the isolation events of every degree-2 or degree-3 vertex other than v: the vertex is selected, all its neighbors absent. Every such vertex has the same degree in G as in B. A low-degree variable appears in at most four event supports, and a high-degree variable appears in at most its degree many. Delete at most
D=sum_{deg>=4}(deg-4)=2c-2-t-2h
events to make every variable appear at most four times (process high vertices, deleting incident events until each cap holds). Set w2=log(8/7), w3=log(16/15), with w2>w3. The retained total weight W is at least
w2(l-epsilon-D)+w3(t-iota)
= w2(|B|-2c+2+h-epsilon)+w3(t-iota)
>= w2(3-epsilon)+w3(b0-iota),
where |B|>=2c+1 and h*w2>=h*w3. The probability of avoiding retained events is >1/2, since every connected set of size >=2 avoids them and N>=M. Product Hölder with p=4 bounds this probability by exp(-W/4), so W<4log 2. Exact rational checks (7/8)^2(15/16)^39<1/16, (7/8)^3(15/16)^37<1/16 imply b0<=38 for epsilon=1, <=37 if iota=1, <=36 otherwise. Hence b=b0+epsilon<=39. By Section 2's chain constraints, r<=b-1+(b+c-1)+2=2b+c<=78+c, contradicting r>=2C when C>=79. The root must be universal.

## 6. Universal root and optimality

A cone with base components H_i of order a_i has d=sum_i (nontrivial undirected simple paths in H_i + simple cycles in H_i): paths biject to cycles containing the apex. A tree component on a vertices costs T_(a-1); its reward N(H_i)-a<=2^(a-1)-1, with equality only for the star. For a connected tree, repeatedly remove a leaf, count its singleton plus connected sets containing its neighbor in the smaller tree (at most all 2^(a-2) rooted subsets). Equality forces the remaining graph to be a star centered at that neighbor, so the original is a star.

A cyclic component on a vertices has a spanning unicyclic subgraph. If the cycle's attached tree orders are a_1,...,a_k>=1, k>=3, the path count is >=binom(a,2)+sum_{i<j} a_i a_j>=binom(a,2)+2a-3 (minimum at (a-2,1,1)). Including at least one cycle gives cost >=T_a. Its reward is <=2^a-1-a, strictly below the reward of the abstract partition using T_a and unit parts for the residual cost. This is a reward comparison only; the hypothetical replacement need not fit the order. Consequently total reward <=f(d), strictly if a cyclic component or a nonstar tree occurs. Section 1 shows all optimal partitions fit, proving the value and equality classification.

For sharpness take d=T_C, B=K_(2,C+1), attach L>=0 leaves to one hub v. Then n=C+3+L and
N=2^L(2^(C+2)-1)+2^(C+1)+C+1+L.
The difference from the greedy cone value is 2^C-2^L. For L<C the value formula fails; for L=C the noncone ties the formula (whether or not some graph beats both, the combined value-and-equality theorem fails). This proves sharpness of the uniform cutoff in Section 5.

## 7. Maximum templates at all orders

A graph with d>=2 has a nonempty connected 2-core F; every deleted vertex belongs to a tree attached at a single core vertex (a second attachment would survive stripping). The gluing count for two rooted graphs intersecting only at their common root is N(A)+N(B)-1+(N_root(A)-1)(N_root(B)-1). At a given root, replace its attached tree(s) by a star: the tree bound just proved and the rooted bound 2^(a-1) strictly improve any nonstar at the root, since the nonempty core gives a strictly positive gluing coefficient. Hence all off-core vertices of a maximizer are leaves. With a_v leaves at each core v,
N = sum_v a_v + sum_{connected nonempty S subset F} 2^(sum_{v in S} a_v).
If positive counts occur at two roots u,v, keep their sum s fixed: the varying part is A*2^x+B*2^(s-x), A,B>0 from singleton sets. Strict convexity forces an endpoint, so all leaves lie at one root.

For n>=2C+8 the theorem gives a greedy cone with core order <=g(d)+1<=2C+7; for smaller n the same bound holds trivially. For C>=79 use n>=2C+4 and g(d)+1<=2C+4, but the tighter g(e)<=C+1 (C>=79), so g(d)+1<=2C+3. Thus every maximum graph is obtained by adding n-m leaves to a rooted 2-core (F,v), m within the asserted bound. Conversely every such construction is feasible whenever m<=n and F has exactly d cycles. Enumerate the finite rooted cores, retain those satisfying these conditions, and maximize
2^(n-m) N_v(F)+N(F-v)+n-m.
This is a finite list depending on d alone; include all ties, with arbitrary root for leafless cores. For d<10 a bounded list follows instead from the [prior eventual theorem](eventual-maximum-agent49.md); small d=2,3 overlap prior literature. No new claim of closed-form classification at small n or historical priority.
