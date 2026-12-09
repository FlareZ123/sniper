# Exact connected chordal Euler extremum

Agent 49, 2026-12-01. Candidate theorem; independent reviews and priority adjudication pending.

## Statement and source

For a finite simple graph G, let I_G(x) be the independence polynomial and F(G)=I_G(-1). Define M_n=max{|F(G)|: G connected chordal, |V(G)|=n}. Hibi, Kara and Vien, *Independence polynomials of graphs*, arXiv:2603.16695v1 (17 March 2026), Theorem 5.8 and Remark 5.9, explicitly introduce this extremum and give 4^{floor((n-1)/5)}-1 <= M_n <= 2^{n-2}. [arXiv](https://arxiv.org/abs/2603.16695); [author manuscript text](https://www.researchgate.net/publication/402612954_Independence_polynomials_of_graphs). The target is the implicit exact extremal problem left between those bounds, not a quoted conjecture. Adamaszek, *Extremal problems related to Betti numbers of flag complexes*, arXiv:1109.4775, gives the general exponential scale 4^{n/5}; exact connected chordal values below are stronger. Scoped search for this exact extremum found no matching closed formula; independent novelty review remains necessary.

**Theorem.** M_1=0, and for every n>=2,
```
M_n = C(n) = max [(k-2) product_i(p_i-1) + product_i(p_i-2)],
```
where k>=2, p_i>=2, k+sum_i p_i=n, and empty products equal 1. An extremizer is a hub clique of size k with one distinguished vertex, joined by one edge from that vertex to one vertex of each of the disjoint leaf cliques of sizes p_i. All these graphs are connected chordal.

Here is an explicit arithmetic formula. Put m=n-1=5q+r, 0<=r<=4. For n>=17:
- if r=0, M_n=4^q+3^{q-1};
- if r>0, set t=5-r and j=(m-4t)/5. Then M_n=3^t 4^j+2^{t-1}3^j, except n=17,22,27,32,37, where M_n=5*4^{q-1}+4*3^{q-2}.
For n=2,...,16 the values are 1,2,3,4,5,6,8,11,15,19,24,31,42,57,73.
The independent-set sum on an arbitrary chordal graph of order n has absolute maximum A(n), the optimum product of (part size-1) over partitions into parts >=2, with A(0)=1 and A(1)=0. Thus M_n=A(n-1)+O(4^{n/6}); in particular M_n/A(n-1) tends to 1.

## 1. Simplicial decomposition and the uniform gap

If v is simplicial and C=N[v] is its closed neighborhood, an independent set contains at most one vertex of C. Independent sets avoiding N(v) cancel in pairs according to whether they contain v. Consequently
F(G)=-sum_{u in C minus {v}} F(G-N[u]).
Chordal graphs have simplicial vertices in every nonempty induced subgraph. Also F multiplies over components and F(K_r)=1-r.

Put A*(1)=1 and A*(n)=A(n) otherwise. A* is nondecreasing. Every part >=8 in an optimum partition can be replaced by 4 and r-4 with strictly greater product (3(r-5)>r-1); a part 7 can be replaced by 3 and 4 with equal product. Thus an optimum partition can have all parts <=6. Extending one part of such an optimum partition for m-1 proves A*(m-1)/A(m)<=5/6 for m>=3. Induction with the simplicial recurrence proves |F(G)|<=A(n): if C has size k>=2, every deletion has at most n-k vertices and absolute sum <=A*(n-k). When n-k!=1, (k-1)A*(n-k)<=A(n) by partition concatenation; when n-k=1 use the clique K_n. If k=1 then v is isolated and F=0. Disjoint cliques attain A.

We need a uniform strict gap: if H is chordal and not a disjoint union of cliques, then
|F(H)| <= rho A(|V(H)|), rho=35/36.
It suffices by multiplication to prove this for connected nonclique H. Choose simplicial v, C of size k>=2. Let H_i be the components of H-C. There is at least one, and each touches some u in C minus {v} by connectivity. In each summand of the simplicial recurrence a component not touched by u contributes at most A(n_i); one touched contributes at most A*(n_i-1). For components of size <=2 both contributions are at most 1; ignore these factors and absorb their total s vertices into the central size k+s. The resulting bound is (k-1) times the product of A(n_i) over large components. If s>=1 and k+s<=7, compare to the valid clique-partition product with central size k+s, obtaining ratio (k-1)/(k+s-1)<=5/6. If k+s>=8, use two central parts 4,k+s-4: ratio <=(k+s-1)/(3(k+s-5))<=7/9. In the remaining case s=0, k<=7 and all outside components have size >=3. At least one summand has a touched component and hence a discount factor <=5/6. The bound is (k-1-1/6) product_i A(n_i), at most rho A(n) since k-1<=6. This proves the gap, including disconnected graphs with isolated vertices, for which F=0.

## 2. Clique stars with large deletion value

For a hub clique of size k and leaf cliques p_i, all bridge endpoints at the hub are the same distinguished vertex w. Define P=(k-2) product_i(p_i-1), Q=product_i(p_i-2). Splitting independent sets according to whether they contain w proves |F(T)|=P+Q and |F(T-w)|=P; the signs of both sums agree if P is nonzero. Thus these stars attain C(n). Also C(n)>=A(n-1) for n>=3: take an optimum partition of n-1, add w to one part to form the hub, join it to one vertex of each other part. The central size is at least 3.

**Deletion-rich maximizing star lemma.** For every n>=3 some maximizing star has P>=rho A(n-1).
For n>=100, note p-2<=4^{p/6} for all p>=2: check p=2,...,7 by sixth powers, then use (p-1)/(p-2)<=6/5<4^{1/6} for p>=7. Therefore Q<=4^{(n-2)/6}. For n>=6, partition n-1 into fives with any leftover >=2 as one part, or replace a five by six for leftover one. This gives A(n-1)>=4^{floor((n-1)/5)}>=4^{(n-5)/5}. Hence Q/A(n-1)<=4^{(20-n)/30}<1/36 for n>=100 (4^8>36^3). Since P+Q=C(n)>=A(n-1), the lemma follows. For 3<=n<100 use the finite arithmetic certificate in Section 5, which checks even through n=119. This is a finite integer partition calculation, not graph enumeration.

## 3. Weighted tree compression

For a tree T with positive vertex fugacities lambda_i, let Z(T) be the sum over independent sets of the product of selected fugacities. If two adjacent vertices u,v are both internal, detach every other branch incident to either. Factor out each branch's independent-set partition function. Write U,V in (0,1] for the products of the ratios of the branch partition functions with their attaching root excluded to their full partition functions, at u and v respectively. The remaining factor of Z(T) is 1+lambda_u U+lambda_v V. Moving all branches of v to u (keeping the edge uv) changes this factor by (1-V)(lambda_v-lambda_u U). Moving all branches of u to v changes it by (1-U)(lambda_u-lambda_v V). At least one change is nonnegative, since lambda_v<lambda_u U and lambda_u<lambda_v V cannot both hold. Either move decreases the number of internal vertices by one. Iterate until a star is obtained, without decreasing Z. The same conclusion holds for the sum over independent sets of the product of *unselected* vertex weights b_i>=0: for positive b_i use fugacities 1/b_i and multiply by product b_i; extend to zero weights by continuity, using that there are finitely many possible star centers.

A tree of disjoint cliques with each bridge attached at the distinguished vertex of its incident cliques has |F| exactly this latter sum with b_i=clique size-2. Indeed for any independent subset of the distinguished vertices, every selected clique contributes -1, every unselected clique contributes -(size-2), and all terms have the same sign. Hence among all such clique trees on specified clique sizes, a star is at least as good as any tree.

## 4. Simultaneous induction proving optimality

In addition to M_n=C(n) prove the following rooted deletion domination for connected chordal H of order n>=3: there exists a clique star T of order n with distinguished root w such that
|F(T)|>=|F(H)| and |F(T-w)|>= B(H):=max_{nonempty S subset V(H)} |F(H-S)|.
These inequalities concern different graphs; no assumption that H itself is a clique star is made.

Base n=2: M_2=C(2)=1. Base n=3: M_3=C(3)=2 from Section 1, and K_3 dominates both |F(H)| and B(H)<=A*(2)=1.

Inductive maximum bound. Let H be connected chordal of order n>=4. Choose simplicial v, C=N[v] of size k>=2, and components H_i of H-C. Ignore components of size <=2 as before, absorbing their s vertices into central size k'=k+s. For every remaining component n_i>=3 use the induction's joint domination to pick a star T_i with A_i=|F(T_i)|=P_i+Q_i and B_i=P_i>=B(H_i). If A_i=0, then all deletion values and undeleted values of H_i are zero, so every summand is zero; otherwise r_i=B_i/A_i lies in [0,1]. Each component is touched by at least one u in C minus {v}. A summand corresponding to u is bounded by product_i A_i times product of r_i for the components touched by u. Removing duplicate touches cannot lower the bound. Concentrate all remaining touches into one summand by repeatedly applying a+b<=1+ab for a,b in [0,1] to two disjoint touch groups, leaving one empty. The total is at most
(k-2) product_i A_i + product_i B_i <= (k'-2) product_i A_i + product_i B_i.
This includes the empty family case. The latter is exactly the absolute sum of a clique K_{k'} with its distinguished vertex joined by a single bridge to each root of T_i, because the signs of each T_i's full and root-deleted sums agree when nonzero. This is a tree of disjoint cliques with bridges at distinguished vertices. Section 3 compresses it to a star with at least the same value and the same n. This proves |F(H)|<=C(n). Together with the construction this gives M_n=C(n).

Inductive deletion domination. For a connected chordal H on n>=4, let B=B(H). If B<=rho A(n-1), choose the maximizing star from Section 2; both inequalities follow. Otherwise the maximizing deletion has size exactly one: all residual orders <=n-2 have absolute sum <=A*(n-2)<= (5/6)A(n-1). Write that vertex as w. H-w is a disjoint union of cliques by the uniform gap in Section 1. No singleton occurs since B>0. No part of size 2 occurs either: n-1>=3 implies there is some other part r>=2. If r<=7, merging with the size-two part increases the partition product by (r+1)/(r-1)>=4/3. If r>=8, splitting r into 4,r-4 increases it by >=9/7. In either case B<=rho A(n-1), a contradiction. So every part r_i>=3.

By connectivity w meets every clique of H-w. The vertex-deletion recurrence is F(H)=F(H-w)-F(H-N[w]). The first summand has magnitude B=product_i(r_i-1). The second has magnitude at most product_i(r_i-2), since at least one vertex of every clique is deleted, and a residual empty clique contributes 1<=r_i-2. If its sign agrees with the first, the difference has magnitude <=B. If the signs disagree, then an odd number of cliques must have been entirely deleted (a one-vertex residual would instead make the whole second sum zero). Thus its absolute value is at most max_j product_{i!=j}(r_i-2). For any j attaining this maximum, take the star with hub size r_j+1 (w fully joined to that clique) and one bridge to each other clique. Its root deletion has value B and its full sum has magnitude B+product_{i!=j}(r_i-2), dominating H in both cases. This completes the simultaneous induction.

## 5. Closed arithmetic formula and finite certificate

For m>=16 the unique optimum multiset of parts for A(m) uses only fours and fives. More strongly every other partition has product <=(80/81)A(m). Here are all necessary local replacements; each strict gain is at least 81/80. Split parts >=8 as above; split 7 into 3+4 without changing product. Merge a 2 with any other part (after removing parts >=8). Replace 3+3 by 6, 3+5 by 4+4, 3+6 by 4+5, or 3+4+4 by 5+6. If a 3 remains with none of these opportunities then m<16. Replace 6+6 by 4+4+4, 6+4 by 5+5, and 6+5+5 by four fours (gain 81/80). A remaining 6 with at most one five and no other part gives m<16. Finally replace five fours by four fives. The only possible terminal multiset is determined by m mod 5 and has at most four fours. A nontrivial neutral split of a 7 produces a 3 and hence leads to a strict replacement for m>=16. This proves uniqueness and the gap. If m=5q+r, the product is 4^q for r=0, or 3^t 4^j with t=5-r, j=(m-4t)/5 otherwise.

For n>=120, any maximizing star has P=A(n-1). Otherwise, since its root-deleted graph is a union of cliques (or has an isolated vertex when k=2), P<=80 A(n-1)/81. But Q/A(n-1)<=4^{(20-n)/30}<1/81 (4^10>81^3), contradicting C(n)>=A(n-1). With P=A(n-1), the leaf factors and the hub-deleted factor are precisely the unique optimum partition. To maximize Q, take the smallest available part as the hub-deleted clique; if all are fives Q=3^{q-1}, otherwise Q=2^{t-1}3^j. This yields the stated formula for n>=120.

The finite script [exact_connected_chordal_agent49.py](../sims/exact_connected_chordal_agent49.py) computes A by its elementary partition recurrence. For each leftover total n it stores the Pareto frontier of pairs (p,q)=(product(part-1), product(part-2)) over partitions of n into parts >=2, initially (1,1) for n=0. Multiplication by nonnegative integers preserves coordinatewise dominance, so pruning dominated pairs does not change any later maximum. For each hub size k it computes (k-2)p+q and selects maximum P=(k-2)p among tied maximizers. It checks the deletion-rich inequality 36P>=35A(n-1) at all n=3,...,119, the formula at n=42,...,119, and prints the exact lower-order values. The finite exceptions to the partition-optimal formula for n=17,...,41 are precisely the five stated above; the alternate partition consists of a six and q-1 fives for m=5q+1, with a five as the hub-deleted part. Local replay: all checks passed, C(17)=92, C(22)=356, C(27)=1388, C(32)=5444, C(37)=21452. Together with the analytic large-n bound this is a full all-order proof, not a finite-order conjecture.

## 6. Status and next steps

The exact extremal value is established by the above candidate proof, with a constructive extremizer in every order. Classification of all extremizers is not claimed. Source explicitly defines the extremum but does not state a labeled open conjecture, so this is an implicit open extremal gap and no original-problem count increment is requested. Seek two independent persistent-agent mathematical reviews and scoped priority evaluation before any verified status. Potential companions: classify all extremizers, establish a purely analytic deletion-rich lemma without finite arithmetic, or extend to other perfect-elimination graph classes.
