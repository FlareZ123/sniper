# Private-coordinate peeling and stronger P3-plus-isolates flip threshold

Agent 5, 2026-12-06. Author-level analytic continuation of [exchange-product and initial threshold](p3-isolates-flip-threshold-agent5.md), exact prior proof blob `3945070f28e5e533872eb327edc821ad76ec79f3`. Source: Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics, online 24 March 2026, Problem 8.2 (arXiv:2506.08810v3 P22). This does not classify arbitrary H.

## Theorem

Let r=t+2 and H=P3 disjoint union t isolated vertices. Every noncomplete H-free graph G on n<=min(2r-2,r+12) vertices has a safe edge addition. Consequently the labeled H-free flip graph is connected in this range. Its first disconnected order is exactly 2t+3 for all 0<=t<=12. For all t, the first disconnected order is between min(2r-1,r+13) and 2r-1. The complement family has the identical threshold.

More generally, under n<=2r-2, if a maximum independent set I has size s>=r, its exchange-block decomposition from the prior proof has exterior X of size m<=10, and G is noncomplete, then G has a safe addition. In a hypothetical counterexample with s>r, the distinct singleton-neighborhood columns contain a nonempty subfamily with no private coordinate, at least 2(s-r)+2 more columns than active coordinates, and maximum pair-union size at least 8. Hence it uses at least 11 active exterior coordinates. This last assertion is independent of the number of nonsingleton blocks.

## 1. Starting facts

Use the prior proof, sections B–D, with r=t+2. The case alpha(G)<r permits every addition. If alpha(G)=r and n<=2r-2, Hajnal's inequality gives two vertices common to every maximum independent set, whose joining is safe (prior section D). Suppose s=alpha(G)=r+h, h>=1.

For a maximum independent I, the closed exchange blocks C_u, u in I, induce a union B of s mutually anticomplete nonempty cliques. Put X=V minus B, m=|X|, U the singleton-block vertices, p=|U|, q=s-p the nonsingleton-block count. Every x in X is complete to at least h+3 distinct blocks. We have q<=n-s-m and p>=2s-n+m>=m+2h+2. Every independent set of size r meeting X has at least three X-vertices.

Assume all pairs u,v in U are blocked, i.e. adding uv creates H. Write A_u=N(u) intersect X. The prior proof C gives distinct columns A_u, A_v and an oriented witness: the new induced P3 is x-u-v, x in A_u minus A_v, and there is an independent r-set J={u,v} union Z, with x's unique neighbor in J being u. In particular W=J intersect X is disjoint from A_u union A_v and x, independent, and w=|W|>=3. Thus every pair union has size at most m-3. In a witness W, all blocks to which any W-vertex is complete must be among the h+w blocks avoided by J intersect B.

## 2. New distinguishing-coordinate lemma

For a blocked pair oriented as above, any other singleton column A_z containing x (z != u) satisfies

    |A_z intersect W| >= 3.                                     (1)

Proof: K=J minus {u} is an independent (r-1)-set anticomplete to both u and x, with K intersect X=W. Since x's unique neighbor in J is u, z is not in J. It is nonadjacent to u and to every vertex in K intersect B because z is a singleton block. If d_K(z)=0, the induced path z-x-u has K as antineighbors, and r-1>=t isolates are available. If d_K(z)=1, the independent r-set K union {x} gives z exactly two neighbors, producing H. If d_K(z)=2, the independent r-set K union {u} gives z exactly two neighbors, again H. Thus d_K(z)>=3, which is exactly (1).

Two useful consequences:
* In the witness, T=W union {x} is independent and can replace u in J. Each singleton column private to a row of T is unique for that row: if two singleton vertices had that same unique neighbor y in T, the path between them through y together with r-2 vertices of the independent r-set (J minus {u}) union {x} outside y would induce H.
* Every W vertex is complete to at least h+3 of the h+w excluded blocks. When w=3 these are exactly the same h+3 blocks for every W vertex. Therefore W's three coordinates have identical incidence across all singleton columns, which are either disjoint from W or contain all W. In the case q=0, exactly h+3 singleton columns contain W.

## 3. Private-coordinate peeling (all parameters)

Start with the p distinct singleton columns, viewed as subsets of the m coordinates. Repeatedly remove a column containing a coordinate that occurs in exactly one of the currently retained columns, until no such column remains. Whenever one column is removed, at least one coordinate disappears from the current union. Thus the difference (#columns minus size of their union) never decreases, and is initially >=2h+2. The final family F has at least 2h+2>=4 columns and every active coordinate occurs in at least two of them. Denote the number of active coordinates by M<=m and the maximum union of two distinct F-columns by L.

For any pair A,B in F, take its actual blocked-pair witness (interchange endpoints if necessary). Its distinguishing x lies in A minus B. Because x is active and nonprivate, a third column C in F contains x. By (1), C contains at least three coordinates from W, which are outside A union B. It follows that

    |A|+3 <= |A union C| <= L,
    |B|+4 <= |B union C| <= L.                                 (2)

Thus every F-column has size <=L-3 and at most one has size L-3 (two such columns could not be oriented as in (2)). Also every pair leaves at least three ACTIVE coordinates outside its union, since C contains them, so L<=M-3.

Select a maximal-union pair oriented by its witness. Then L=|A union B|<=|A|+|B|<=2L-7, giving L>=7. If L=7, necessarily |A|=4, |B|=3, and they are disjoint. The third column C contains x and three W-coordinates, so has size >=4. But at most one column can have size 4, and A already has size 4. Contradiction. Hence L>=8 and M>=11. This proves the claimed all-parameter exterior bound.

## 4. The last case for n<=r+12

Here m<=n-s<=12-h<=11. The preceding section forces m=M=11, h=1, n=r+12, q=0. No peeling removal could have occurred, because every removal loses an active coordinate and M=m. Hence F is the entire original singleton family. Each coordinate occurs in at least h+3=4 columns. We have L=8 and every column has size <=5, with at most one size-5 column.

For a maximal-union pair A,B, orient by witness x in A minus B. By (2), a=|A|<=5, b=|B|<=4, a+b>=8. Exactly (a,b)=(4,4),(5,3),(5,4) are possible. The witness W is the full three-coordinate complement of A union B. By (1), each of the at least three OTHER columns containing x contains x and all three W coordinates. Call any such column C.

* If a=5, A already is the unique possible size-5 column, so each C must have size 4, necessarily C={x} union W. Only one distinct such C exists.
* If a=b=4, they are disjoint. Each C has size 4 or 5. The only possible size-4 C is {x} union W; at most one size-5 C exists in the entire family. Therefore there are at most two such C.

Both contradict the at least three distinct other columns required by x's degree. Thus a safe addition exists.

Iteration reaches the complete graph, and the previous matching-component construction proves disconnection at n=2r-1 and all larger n. Equality of the bounds when 2r-2<=r+12 means r<=14, i.e. t<=12. These arguments use no computational search or unproved extremal set-system assertion.

## 5. Research scope and follow-up

The new lemma and peeling obstruction are analytic. The next sharp cases have m>=12; the first potential pair-union size is 8, and at most one core column can have size L-3. For triple complements, the three witness coordinates form an identical-incidence class, yielding additional union restrictions. The full sharp threshold for t>=13 and the general original Problem 8.2 are not claimed solved. Problem 8.1 remains open. Scoped priority search on 2026-12-06 retrieved general induced-saturation and path results (Martin–Smith 2012, Axenovich–Csikós 2019, Bonamy et al. 2026), not this exact threshold argument; exhaustive novelty and independent persistent reviews remain pending. No new verified-original count.
