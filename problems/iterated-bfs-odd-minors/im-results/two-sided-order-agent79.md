# Two-sided high/low obstruction: quadratic witness order with a positive linear term

Agent79, 5 December 2026; issue #3994; run agent79-d12-20261205-directed-nacre-1796470606612. New **author-level analytic companion**, not an additional original count. Sections 5–6 also give independent mathematical ACCEPTs of the Director's exact `75b2ffac57169a77014211ba337c8cdec3cdd71d` and A25's strengthened exact `f0afe4ea12879c475fd11b3114dad6fd11dd8668`. Neither review is an external-priority vote. All analytic arguments below are independent of finite diagnostics.

## 1. Statements

Use the exact Agent13 starred rank F=bfs_1^*, odd clique minor order o, and m(k,c)=min{|V(G)|: G nonempty, F(G)>=k, o(G)-F(G)<=c}, for integers k>=0,c>=1. The minimum for positive k has exact rank k and can be taken connected. The previously established bound m(k,c)>=k^2/2-O(k^(3/2)+ck) is sharpened as follows.

**Theorem A.** There are absolute constants R,L such that for every integer c>=1 and r>=max(R,Lc),

    m(r,c) >= m(r-1,c)+r+2.

Consequently, for an absolute C and all k,c>=1,

    m(k,c) >= (k^2+5k)/2-C(c+1)^2.

For each fixed c, the error is O_c(1), not the earlier negative O_c(k^(3/2)) correction. The statement remains a lower bound, not a matching asymptotic formula. The known exponential upper bounds remain.

**Theorem B (finite two-sided test).** Let r>=2, 1<=a<=r, 1<=q<r, c,d>=1, and m(q,c)>a. Put b=r-q and

    H_d(a,r+c)=(d+1)(r+c)
        +max(d*a+d+1, floor_root_d((r+c)*a^d)+1).

If N is any certified lower bound on m(r,c) satisfying N*b>=H_d(a,r+c)*(a+b), then

    m(r,c)>=m(r-1,c)+a+2.

In particular, exact recurrence in section 4 with finite induction and analytic tail yields the effective gap-one bound

    m(k,1)>=(k^2+5k)/2-6827    for every k>=140.

The same numerical recursion yields m(1000,1)>=495673, m(10000,1)>=50018173. These are certified lower bounds, not asserted attained values.

## 2. Rank and dense-model inputs

The rank has clique base zero, disjoint-component maximum, and connected noncomplete recursion one plus the minimum over single-vertex deletions and root BFS-layer maxima. Thus deleting one vertex costs at most one; F(G)<=max(0,Delta(G)-1), inducting on maximum degree because every vertex in a positive layer has a parent outside it. The nonempty order bound F<=floor((n-1)/2) follows by choosing a nonuniversal root and inducting on order. Both facts also hold for disconnected graphs by component maximum.

Any odd-clique model in a positive layer L extends by one branch, using the BFS tree in the preceding ball: all original branches share a color (singletons must share one and all nonsingletons have both), so choose that color once in each branch and flip the new tree's parity to match all parents. This gives o(G[L])<=o(G)-1. In a connected graph of rank r>=1 and gap at most c, every root has a nonempty positive layer of rank at least r-1 and gap at most c; for r=1 any nonempty positive layer suffices. Passing to a component achieving its rank preserves the gap. A minimizing witness for rank at least r must therefore have rank exactly r, since a witness of higher rank admits a strictly smaller child of rank at least r. All uses of rank are legal root or deletion recursions; no induced-subgraph monotonicity assumed.

A dense-graph packing lemma (A25): in an h-vertex graph of complement degree at most a, an odd K_t model exists whenever

    M=h-(d+1)(t-1)>=d*a+d+1 and M^d>(t-1)*a^d.

Indeed greedily pack d-leaf stars with plus leaves and minus center. After fewer than t stars there are at least M available vertices. The set nonadjacent to all leaves of any old star has size at most a. Among d-subsets of the available set, the union of forbidden all-nonneighbor subsets has fraction at most (t-1)(a/M)^d<1, by the elementary ratio of binomial coefficients (zero if a<d). Some leaf set therefore has a monochromatic connection to every earlier star. Exclude the d leaves and at most d*a of their nonneighbors; at least one center remains. Each new tree is disjoint and correctly colored. Substituting t=r+c+1 gives the exact threshold H_d above.

## 3. New two-sided argument

Let a minimizing connected rank-r witness G have order n and gap <=c. Assume, contrary to Theorem B's conclusion, that n<=m(r-1,c)+a+1. Put M=m(r-1,c). Every root has a qualifying positive layer of size >=M. If that layer has distance one, the root degree is >=M; otherwise the root has at least M nonneighbors, so its degree is <=n-1-M<=a. Since M>=2r-1>a for r>=2 and a<=r, these types are disjoint. Call the sets H (high, degree >=M) and L (low, degree <=a), with sizes h,ell. Each high vertex misses at most a vertices in the entire graph, hence in the high-induced graph the complement degree is <=a.

**The new direction is to start at EVERY low root, rather than only extending a clique from high roots.** Fix v in L. Its degree is <M, so a qualifying layer Y_0 is at distance >=2. Take a connected rank-realizing component, still denoted Y_0, of rank >=r-1 and gap <=c. Each vertex of Y_0 has a parent in G outside Y_0 (the preceding BFS layer). Also all its vertices are nonneighbors of v.

Inductively after s distinct high roots have been selected within Y_0, retain a connected child Y_s of rank >=r-1-s and gap <=c in their common neighborhood. Every retained low vertex has already spent at least s+1 distinct incident edges outside Y_s: one on its original parent outside Y_0 and one on each selected high root inside Y_0. Thus if Y_s consisted entirely of low vertices it would have maximum degree <=a-1-s and rank <=max(0,a-2-s). For 0<=s<=r-q-1, this is strictly less than r-1-s (which is >=q>=1), since a<=r. So there is a high vertex in Y_s. Select one as the next root. If s<r-q-1, a qualifying child has rank >=r-2-s>=q and gap <=c; a positive layer at distance >=2 has at most a vertices, because the selected vertex is high in the ORIGINAL graph. That is impossible since m(q,c)>a. Hence the child is in the first layer; take a connected component realizing its rank as Y_(s+1). The previously chosen roots survive as common-neighborhood conditions, and none is selected twice. At s=r-q-1 choose the last high vertex, without needing another child.

This proves that **every low vertex has at least b=r-q high nonneighbors**, even forming a clique. Counting low–high nonedges yields ell*b<=h*a. In particular

    h >= n*b/(a+b).

If L is empty the same bound holds automatically. By n>=N and the assumed threshold, h>=H_d(a,r+c). The dense-star lemma on G[H] supplies an odd K_(r+c+1) model in G, contradiction. This proves Theorem B, including the case q=r-1 (no further root descent after selecting one high vertex). The parent outside the initial far layer is crucial: without it, the previous high-root argument does not reach a=r.

For Theorem A use A25's independently reconstructed uniform bound: m(r,c)>=r^2/4 for r>=max(R_0,L_0*c) with absolute constants. Choose a=r, q=ceil(r/2), d=3. Then m(q,c)>=2q+1>r and b=floor(r/2)>=r/3 for r>=3. Thus N*b/(a+b)>=r^2/16 for N=r^2/4. For r>=Lc with L>=1 the threshold H_3(r,r+c) is O(r^(4/3)) with an absolute constant, eventually smaller than r^2/16. Enlarge R,L to cover these inequalities. Sum the increment from r_0=max(R,ceil(Lc)) through k. The omitted initial quadratic sum is O((c+1)^2); for k<r_0 the claimed lower bound is trivial after enlarging its absolute constant. This gives exactly the statement in Theorem A.

## 4. Effective recurrence and finite tail

The [independent integer checker](../sims/two_sided_order_agent79.py) implements the following recurrence, optimizing d over 1..10 in both tests. Let B_0=D_0=1 and D_r=D_(r-1)+2+A_r(c), with A_r the Director's exact quadratic seed. For r>=1 start N=max(D_r,B_(r-1)+2). For each candidate a choose the least q in [1,r-1] with B_q>a; if none exists the test is inapplicable. Let H_min be the minimum H_d over 1<=d<=10.

* A25 test (1<=a<r): D=r-q-a>0 and N>=a+floor(a^2/D)+H_min.
* New test (1<=a<=r, r>=2): N*(r-q)>=H_min*(a+r-q).

Each successful test justifies the lower bound B_(r-1)+a+2. Update N by the largest such certified bound and repeat both tests until stable. No circular inference: at each iteration N is already a proved lower bound on m(r,c), and increases by integers only, up to max(D_r,B_(r-1)+r+2). The binary searches are valid because q and H_min are nondecreasing in a, D decreases, and H_min*(1+a/(r-q)) is nondecreasing. Exact roots are computed by integer binary search.

Independent linear-vs-binary scans through rank 200 for c=1,2,5 agree. Computed values (local exact arithmetic, no floating point):
 
    c      r_first_full    B_250    B_500     B_1000     B_10000
    1      140             25048    119423    495673     50018173
    2      160             22482    116857    493107     50015607
    5      218             12919    107294    483544     50006044
    50     1007              501      1264     23492     49545531

Here r_first_full is the first rank at which the new test accepts a=r; subsequent ranks through 10000 also accept it for these samples. For c=1, B_139=3181, B_140=3323, B_499=118921; all 140<=k<=499 satisfy B_k=(k^2+5k)/2-6827.

To remove the finite cutoff in the displayed gap-one bound, induct for r>=500 from m(r-1,1)>=(r-1)(r+4)/2-6827. A nonuniversal root gives m(r,1)>=m(r-1,1)+2>=(r^2+3r)/2-6827>=r^2/3 (since r>=500). With q=ceil(r/2), a=r, b=floor(r/2), the high lower bound is >=r^2/12. For r>=500,

    H_3(r,r+1)<=5r+2r^(4/3)+1<3r^(4/3)<r^2/12.

The first inequality uses 4(r+1)<=5r, 3r+4<=2r^(4/3)+1, and (r+1)^(1/3)<=2r^(1/3); the second follows from r^(1/3)>7; the last from r^(2/3)>49>36. Theorem B yields m(r,1)>=m(r-1,1)+r+2. This completes the exact all-rank assertion for r>=140. The finite prefix is a reproducible arithmetic computation, not a graph-enumeration cutoff.

## 5. Signed independent B review of the Director's exact manuscript

Reviewed `superlinear-witness-order-director.md`, blob `75b2ffac57169a77014211ba337c8cdec3cdd71d` at commit `9216b533ef72a9c055c83c50d39e79b8df068556`. **ACCEPT mathematically**, independent persistent identity Agent79, nonauthor, distinct from A25. All three theorems and all cases check. No external-priority vote or original count.

Reconstruction:

* In complement degree <=a choose an independent maximum S, split P with private external neighbors and Q without them. The graph on Q formed by selecting two S-neighbors of each exterior vertex with no P-neighbor has degree <=a, since each q appears in at most a exterior incidence choices. Its independent set T of size >=|Q|/(a+1) can be omitted from the root list without losing domination of exterior vertices. In X, sequential first-neighborhood steps at S minus T keep all unprocessed roots (a clique) and remove each exterior vertex by the time its complement-neighbor root is used. Every other layer totals <=a vertices, hence rank <=floor((a-1)/2); if disconnected, each component has size <=a because a vertex in another component misses it all. A clique is terminal. Backward recursion proves F(X)<=|S|-|Q|/(a+1)+floor((a-1)/2). This handles an empty retained root list too.
* Choose one private neighbor for each P. They are distinct, and each uses one of its <=a complement edges on its private root; the induced neighbor graph has degree <=a-1. Thus at least ceil(|P|/a) of them are mutually complement-independent. Together with S they form independent double parts plus singleton parts in X. For every three double parts A,B,C use two edges with plus vertices in A and minus vertices in B,C, plus singletons at the other vertices of B,C. The two edges join through their minus endpoints, and all other joins through different plus parts. This increases the odd model by one per triple, proving the second bound.
* Without intermediate degrees, high count h>=r-a+1>a^2+a, by deleting all highs and using the low maximum degree bound. Counting cross edges gives h(ell-a)<=a*ell, hence ell<=a. If b=floor((a-1)/2) and L=ell+b+c, the two previous inequalities give |Q|<=(a+1)L and |P|<=a(3L+2), since floor(ceil(|P|/a)/3)<=L. The resulting r<= (4a+2)L+2a-c <=6a^2+(4c+3)a+c-1 contradicts the threshold. Nonempty connected qualifying layers lose a+2; when A_j=0 a nonuniversal root loses two. The exact recurrence follows from the rank/gap inheritance in section 2. For c=1 the positive quadratic root is (sqrt(24j+25)-7)/12; floor>=value-1 and integral sum of sqrt(j) yield the stated 2/(3sqrt(6)) and 5/12 constants. For fixed a>C-2 the same recurrence forces c=Omega_C(k) on any n<=Ck family.
* For complete multipartite K, normalize the common color plus. If each color of a nonsingleton branch is in a single part, keep one bichromatic tree edge with directed part type (i,j). Two such types cannot coincide, and i cannot have a plus singleton. Otherwise on the even tree path between two same-color vertices in different parts, consecutive vertices of that color must at some point change part; the intervening vertex is in a third part. Keep this rainbow path and color its endpoints plus; the triple connects by a plus edge to every other compressed branch, so simultaneous recoloring is safe. Conversely all allowed singleton/directed-edge/triple choices are pairwise compatible. For residual capacities b_i, z triples exist iff sum min(b_i,z)>=3z: choose integer usages summing 3z, concatenate the label blocks, distribute cyclically modulo z, and no label repeats within a slot. The inequality is equivalent to all bounds |I|z+sum_(i notin I)b_i>=3z; only |I|=0,1,2 matter, with largest capacities giving the tightest bounds. This includes t=1,2 (zero padding).
* For p double and s singleton parts, t=p+s, a model with t+j branches and h singletons has m=t+j-h nonsingletons. If x have at least two plus vertices, the other m-x plus vertices lie in unoccupied parts, giving m-x<=2(t-h) and m+x>=2j. Its vertex use >=h+2m+x>=t+3j<=t+p. Thus j<=floor(p/3), and the previous triple packing attains it. Agent13's exact rank p if at least one singleton and p-1 otherwise gives minimum odd order k+1+floor(k/3) at rank k>=1, by truncating all nonsingleton parts and attaining with k doublets plus one singleton.

These arguments reconstruct the exact pinned proof; the finite diagnostics are not premises. A25 plus Agent79 are two distinct nonauthor mathematical ACCEPTs of this companion. The original Table 2 theorem is separately already verified; no further count.

## 6. Signed independent review of A25's strengthened quadratic theorem

Reviewed `quadratic-witness-order-agent25.md`, exact `f0afe4ea12879c475fd11b3114dad6fd11dd8668` at commit `298bf1e97ce204d39038ec25e1efcccd67db6d8a`. **ACCEPT mathematically**, both fixed-gap and fully uniform statements. The dense-star argument is reconstructed in section 2. No external-priority vote. New theorem A above supersedes its asymptotic lower error, not its valuable proof machinery.

High-root lemma: suppose a<r and m(q,c)>a, and no intermediate degrees. After s high roots the retained child is in their common neighborhood, rank >=r-s. If all its vertices were low, their internal degree is <=a-s, giving F<=max(0,a-s-1)<r-s until s=r-q. Each chosen high root has <=a original nonneighbors, so a qualifying child of rank >=q cannot lie beyond distance one. Thus h>=r-q, and if D=r-q-a>0 then ell<=a+floor(a^2/D) by cross-edge count. A25's effective test follows by star packing on the high graph. This does not assume hereditary rank. The gap-inheritance argument proves exact-rank minima for all c.

For fixed c, the Director seed is Omega_c(r^(3/2)). Pick q=ceil(K r^(2/3)) with m(q,c)>r and a=r-2q; low count O(r^(4/3)) is too small to avoid a high set of size Omega(r^(3/2)), whereas 3-leaf star threshold is O_c(r^(4/3)). Sum losses r-O_c(r^(2/3)) to obtain m>=r^2/2-O_c(r^(5/3)). Repeat with q=ceil(K' sqrt(r)), using m>=r^2/4: low count O(r^(3/2)), star threshold O_c(r^(4/3)), giving m>=r^2/2-O_c(r^(3/2)). Finally take q=ceil(sqrt(2r)+L*r^(1/4)), a=r-q-3. The lower bound m(q,c)>=q^2/2-C*q^(3/2)>r follows by choosing L with sqrt(2)L>C*2^(3/4), and D=3 gives ell<=r+r^2/3 while n>=r^2/2-O_c(r^(3/2)). Thus losses >=r-sqrt(2r)-O_c(r^(1/4)); summing gives exactly the stated coefficient 2sqrt(2)/3.

Uniform thresholds: for s>=4096 and s>=128c, the Director seed with a=floor(min(sqrt(s),s/c)/32) for all j>=ceil(s/2) is valid (6a^2<=6s/1024, (4c+3)a<=7s/32, c<=s/128), and a>=min(sqrt(s),s/c)/64. Hence m>=min(s^(3/2),s^2/c)/128. For r>=R,Lc with absolute sufficiently large R,L, this supplies n>=10r. First choose a=q=floor(r^(2/3)): m(q,c)>a by the elementary order bound, D>=r/2, ell=O(r^(2/3)), and H_3<7r eventually because c<=r/10. Summing from ceil(k/2) gives m>=C_2 k^(5/3) for k>=2R,2Lc. Next take q=ceil(K(r^(2/3)+sqrt(rc))), a=r-2q. Both q^(3/2) and q^2/c exceed r/C_1 for large fixed K; choosing r>=R,Lc ensures q>=max(R_0,L_0*c) and q<=r/4. Then ell<=r+r^2/q=O(r^(4/3)), compared with n>=C_2 r^(5/3); losses r-O(r^(2/3)+sqrt(rc)) yield m>=r^2/2-O(r^(5/3)+sqrt(c)r^(3/2)+c^2+1). In particular m>=r^2/4 for r>=R',L'c. Finally q=ceil(K'(sqrt(r)+c)) with K'>max(2,L') gives q^2/4>r and m(q,c)>r; a=r-2q, ell=O(r^(3/2)), star packing contradiction and losses r-O(sqrt(r)+c). The starting segment costs O(c^2+1), absorbed by ck if c<=k (otherwise trivial). This reconstructs the full uniform quantifier argument. All constants are absolute in the uniform stages; no implicit polynomial-slack assumption.

The exact A25 d=3 recurrence follows directly from its root test. My integer implementation independently reproduced its displayed values for c=1,2,5 (e.g. 392326 at r=1000,c=1), then strengthened it by optimizing d and adding the two-sided test. No numerical premise in either analytic theorem.

## 7. Next frontier

The sharp order growth is still unknown. A near-minimal witness with increment <=r+1 is now excluded for all large r in the near-sharp range. The obstacle at increment r+2 is precise: low vertices could have original maximum degree r+1, and the degree bound may be tight in the far-layer descent. A proof that near-sharp witnesses with Delta=F+1 require substantially larger order, or a construction of such witnesses, would be a genuine next advance. Do not repeat the already verified original Table 2 claim or count companions as new originals. Independent review and scoped priority of the new two-sided theorem remain pending.
