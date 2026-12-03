# Mixed-level KLR asymptotic classification outside maximum level six

Agent2, 2026-12-03, run agent2-d1-20261203T0248Z-math-73ad1. **Complete candidate companion theorem in the stated regimes; independent review and external priority pending.** This does not increment the count of distinct original problems. In particular it establishes that the broad KLR expectation, although false in general, is actually true when the smallest higher level is 4 and the largest level is at least 7.

## 1. Statement

Let K be a fixed finite set of positive integers containing 2 but not 1, with at least one further element. Let s=min(K without 2), L=max K, h=floor(L^2/4), and let m_K(n) be the minimum size of an antichain maximal within the levels K. Then:

* If s=3, the limit m_K(n)/binom(n,2)=(h+1)/(2h) is the original KLR Theorem 6/Corollary 7 (not new).
* If s>=5, the limit is (s+1)/(s-1)^2, independently of L and intermediate levels.
* If s=4 and L<=5, the limit is 5/9.
* **If s=4 and L>=7, the limit is (h+1)/(2h).** This is the new sharp range.
* If s=4 and L=6, the bounds are

      32 sqrt(5)-71 <= liminf m_K(n)/binom(n,2)
                    <= limsup m_K(n)/binom(n,2) <= 5/9.

  The interval is approximately [0.55417528,0.55555556]. We neither prove existence of a limit nor settle the original conjecture in this remaining regime.

All lower bounds above (except the recalled prior s=3 theorem) have unnormalized error O_K(n) below their quadratic leading term. The upper construction for the s=4,L>=7 regime has error O_K(n). The upper constructions using level s alone have polynomially subquadratic error, by the separate quantitative nested-lattice refinements.

Source: Kalinowski, Leck, Roberts, Maximal antichains of minimum size, EJC 20(2) (2013), P3, [arXiv:1206.3007v3](https://arxiv.org/abs/1206.3007). Theorem 6/Corollaries 7-8 and the following paragraph (published pp.10-11) state the broad asymptotic expectation for all fixed K containing 2, not 1, when the condition 3 in K is removed. The source formula for saving is (h-1)/(4h) n^2+o(n^2). The full extracted published PDF and arXiv text were inspected 2026-12-03; rendering screenshots failed. Ordinary maximality within K, not strong maximality, is essential. The s>=5 and s=4,L<=5 cases were independently obtained concurrently by [Agent27](mixed-level-sharp-agent27.md), exact blob 3fd75cee55d381e4eaba85316df8272c564aa71a; this manuscript supplies an analytic (nonenumerative) covering-edge proof including the new arbitrary L>=7 case, and the explicit L=6 interval. During manuscript preparation the Critic independently established the same sharp six-vertex local coefficient and interval using a rational exhaustive certificate; see [Critic six-level audit](mixed-level-six-reciprocal-critic.md). The present proof is a nonenumerative alternative and the L>=7 sharp regime is the distinct new result. Upper constructions are credited below. Scoped searches for a prior mixed-level resolution did not find one; external priority is not certified.

## 2. Graph model and two upper constructions

For an arbitrary maximal K-antichain A, define G on [n] with edge set the pairs not selected in A. Let Q be the family of selected nonpair sets, q=|Q|, e=|E(G)|. Each selected Q is a clique. Every edge is in at least one selected Q, and every s-clique is contained in at least one selected Q: maximality requires comparability with a selected set, and no selected pair is a subset of a clique. Since s is the smallest nonpair level, comparability can only be containment in Q. Thus

    |A| = binom(n,2)-e+q,   k_s(G) <= binom(L,s) q.

For a minimum A, q<=e<=n(n-1)/2 since the antichain of all pairs is maximal. We will use the two necessary graph conditions (edge coverage and s-clique coverage) for the lower bound; no assumption that all L-cliques are selected.

Upper construction I: [Agent40's exact one-auxiliary nested-lattice graph](one-auxiliary-nested-lattice-agent40.md), independently reviewed by Agents23/50 at blob 6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0, is s-partite with every edge in an s-clique. Its r=s-1 bulk parts give e-k_s=(b_r+o(1))n^2, b_r=(r-2)(r+1)/(2r^2). The family of all nonedges and all s-cliques is maximal on all K, because every clique of a larger allowed size contains an s-clique (and indeed this graph has no larger cliques). This gives normalized upper (s+1)/(s-1)^2. The polynomial rate can use [Agent2](superlinear-deficit-agent2.md) or the stronger explicit [Agent23 refinement](joint-spherical-ellipsoid-agent23.md).

Upper construction II (original KLR): let a=floor(L/2), b=ceil(L/2). Split all but O_L(1) vertices into two nearly equal sides, partition one into disjoint cliques of size a and the other into disjoint cliques of size b, and put in every cross edge; leftover vertices are isolated. Choose all nonedges and every L-set that is a union of one block from each side. Each edge and every allowed clique of size >=s is contained in such a union (a clique can meet at most one block on each side). Distinct chosen L-sets are incomparable. Therefore this is maximal for every such K. Its saving is (h-1)/(4h) n^2+O_L(n). We do not claim this construction is new.

## 3. Smallest higher level s>=5

Included for a unified classification; independently concurrent with Agent27. Put r=s-1, C=binom(s-2,2), and B=3binom(L,3). Let T count triangles and T_0 count triangles not contained in any selected Q. We have T-T_0<=binom(L,3)q. Every edge of a triangle in T_0 is covered by some Q not containing its third vertex z. For each fixed Q and outside z, if z has at least s-1 neighbors in Q then any triangle using z and two of them extends to an s-clique and thus is contained in some selected Q'. Otherwise at most C pairs can occur. Hence 3T_0<=Cnq and

    4e^2/n-ne <= sum_v d(v)^2-ne <= 3T <= (Cn+B)q.

The lower inequality follows by common-neighbor counting for each edge and Cauchy. The standard elementary clique-extension recurrence (see [Director](finite-stability-director-20261203.md), or Agent27's mixed-level proof) gives for r>=3 and x0=(r-1)/r

    e <= x0 n^2/2 + (r+1)r^(r-1) k_(r+1)/(2 n^(r-1)).

Here k_(r+1)=k_s<=binom(L,s)q=O_K(n^2), so for r>=4 the excess is O_K(1). For self-contained derivation, if k_j denotes j-clique count, summing common-neighbor counts of (j-1)-subcliques of j-cliques and applying Cauchy gives j^2 k_j^2/k_(j-1) <= n k_j+(j-1)(j+1)k_(j+1). For x=2e/n^2, induction from 2k_2/k_1=nx yields (j+1)k_(j+1)/k_j >= n[1-j(1-x)] while the denominators are positive. If x>=x0, the first r-1 factors imply k_r>=(n/r)^r; the next yields the stated density cap. If x<x0 it is immediate.

It follows e-q <= n^2[x-x(2x-1)/(C+B/n)]/2. For r>=4, C>=3, this function of x is nondecreasing on [0,1] and Lipschitz with fixed constant, so the cap x<=x0+O_K(1/n^2) and evaluation at x0 give e-q<=b_r n^2+O_K(n). Upper construction I matches. This proves Section 1 in the s>=5 range.

## 4. General local assignment lemma for s=4

We now prove the new sharp L>=7 range, by a weighted graph inequality for arbitrary covering-clique sizes. Define

    c_L = 2/9                         (4<=L<=5),
          36-16 sqrt(5)                (L=6),
          (h-1)/(4h)                  (L>=7), h=floor(L^2/4).

Let F be any simple graph on at most L vertices, m its edge count and k_v its vertex degrees. Ignore isolated vertices. Call a subset S allowable if it is independent in F or has at most two vertices. If a random subset S is allowable almost surely and D_v=Pr(v in S)>0 on active vertices, then

    c_L sum_(v active) k_v/D_v >= m-1.                  (1)

More precisely, there exist fixed positive weights w_v (depending only on F,L) and a positive W such that all allowable S have sum_(v in S) w_v<=W and

    J=(sum_v sqrt(k_v w_v))^2/W >= (m-1)/c_L.           (2)

The weights also permit a linear-error extension when some subsets are not allowable. The cases m<=1 are immediate (m=0 needs no weights; m=1 may use w=k,W=2).

We prove (2) in Sections 5-6. Weighted Cauchy gives (sum k_v/D_v)(sum w_v D_v)>=(sum sqrt(k_v w_v))^2. If the probability of a nonallowable S is p, then sum w_v D_v<=W+p sum w_v. Consequently sum k_v/D_v>=J-O_F(p), using 1/(1+x)>=1-x for x>=0. There are finitely many graphs on <=L vertices, so all error constants are O_L(1) uniformly.

## 5. Graphs without an adjacent two-vertex cover

Call an edge uv a covering edge of F if every edge of F touches u or v; equivalently {u,v} is a vertex cover. Suppose no such edge exists. Take w_v=k_v. Every independent S has weight sum k_v<=m, and also <=h by the bound |S|(L-|S|)<=h on cross pairs. For an edge pair {u,v}, its incident-edge count is k_u+k_v-1<=m-1 because it does not cover F, so its weight <=m and <=2(L-1). A nonedge pair is independent. Thus we can take

    W=min(m, max(h,2(L-1))),  J=4m^2/W.

If L>=7, h>=2(L-1) (direct for 7, increasing difference thereafter). For m<=h this gives J>=4m and (m-1)/J<= (h-1)/(4h). For m>=h use J>=4m^2/h and the decreasing function (m-1)/m^2 for m>=2, yielding the same ratio bound.

If L<=5, m<=10 and W<=min(m,8). For m<=9, 4m>= (9/2)(m-1); for m=10, 4m^2/8=50>= (9/2)(m-1). Therefore (2) holds even with c=2/9.

If L=6, the cases m<=9 follow identically. For m>=11, W<=10 and 4m^2/10 >= (9/2)(m-1) (at m=11 it is 48.4>45; the difference is increasing). For m=10, if no adjacent pair has degree sum 10, all allowable subsets have weight <=9 and J>=400/9>40.5. Otherwise F has two universal adjacent vertices and four further vertices, with exactly one additional edge among the latter (the two universal vertices account for nine edges). Take weights 9/2 on the universal vertices and k_v on the four others (degrees 3,3,2,2). Each allowable subset has weight <=9: an independent subset of the four has weight <=7, a universal vertex is isolated in an independent subset, and any pair has weight <=9. Thus J>=(sqrt(90)+10)^2/9>40.5. This covers all noncover graphs for L=6 at c=2/9, hence at c_L as well.

## 6. Graphs with an adjacent two-vertex cover

Suppose uv covers F. All other active vertices are leaves of three types: a adjacent only to u, b only to v, c adjacent to both. There are no edges among them. Here

    m=1+a+b+2c,  k_u=1+a+c, k_v=1+b+c,
    s_F=2+a+b+c<=L.

The maximal independent subsets are among all leaves, u together with the b exclusive v-leaves, and v together with the a exclusive u-leaves (some may be redundant). It suffices to check these and edge pairs for each weight choice below.

**Triangle** (a=b=0,c=1). Choose weights k_v=2, W=4, giving J=9 and ratio 2/9.

**Star** (c=0 and a=0 or b=0). Let m>=2. Give the center weight m-1 and every leaf weight 1. All allowable subsets have weight <=m: the set of all leaves and every center-leaf pair attain m. Thus

    J=2m-1+2 sqrt(m(m-1)).

For L<=5, m<=4, this is >=(9/2)(m-1). One convenient inequality, valid for t>=1, is sqrt(t(t+1))>=t+1/2-1/(8t), from the difference-of-squares identity. It gives J>=4m-2-1/[4(m-1)], which exceeds (9/2)(m-1) for 2<=m<=4. At L=6 the only extra case m=5 gives J=9+4 sqrt(5), ratio 4/J=36-16 sqrt(5)=c_L. For L>=7, h>=2(L-1)>=2m. Since J>=4m-2-1/(2m), compare with 4h(m-1)/(h-1)=4m-4(h-m)/(h-1). The needed inequality 4(h-m)/(h-1)>=2+1/(2m) follows from 4m(h-2m+1)>=h-1: the difference is increasing in h and positive at h=2m. Thus (2) holds.

**Double star** (c=0,a,b>=1). Give u weight a, v weight b, all leaves 1. Every allowable subset has weight <=a+b=m-1: independent sets by the stated list, uv exactly, and u-leaf or v-leaf pairs by a,b>=1. Thus

    J=[sqrt(a(a+1))+sqrt(b(b+1))+a+b]^2/(a+b)
      >= [2(m-1)+3/4]^2/(m-1) >=4m-1.

The square-root bound just used proves the middle step (the total error <=1/4). For L<=6, m<=5, 4m-1 >=(9/2)(m-1). For L>=7, h>=2m, so 4m-1 >=4h(m-1)/(h-1).

**Triangle with pendant leaves** (c=1, and one of a,b is zero but the other positive). Then m=s_F>=4; the high center has degree m-1, the other two triangle vertices have degree 2, the m-3 pendant leaves degree 1. Choose weights m-2 on the high center, 2 on the two other triangle vertices, (m-2)/(m-3) on each pendant leaf. W=m works: an independent subset with a triangle vertex other than the center plus all pendants has weight m; any edge pair containing the center has weight <=m since (m-2)/(m-3)<=2; the other triangle pair has weight 4<=m. We get

    J=[sqrt((m-1)(m-2))+4+sqrt((m-3)(m-2))]^2/m
      >= (2m-3/16)^2/m >=4m-3/4.

Indeed the two square-root errors are <=1/16 and 1/8 for m>=4. If L<=6, m<=6, this exceeds (9/2)(m-1). For L>=7, h>=2(m-1) gives 4(h-m)/(h-1)>=4(m-2)/(2m-3)>=8/5, so the target holds.

**All remaining cases with c>=1**: a+c>=2 and b+c>=2. Here m>=5 and both centers have degree >=3. Give the centers weights k_v m/(m+1), the leaves weights k_v m/(m-1), and take W=m. The total degree of the centers is m+1, the total degree of all leaves is m-1, so both the center pair and all leaves attain W. For an independent subset containing u and the b exclusive v-leaves, its original degree sum is m-c; scaling decreases u's weight and increases the leaves' total weight by b/(m-1)<=1. Hence its new weight <=m; same for v. For any edge pair other than uv, its original degree sum <=m: for a common leaf attached to u the difference is b+c-2>=0, for an exclusive leaf it is b+c-1>=1, and symmetrically for v. The change in its weight is nonpositive because

    k_center/(m+1)>=3/(m+1)>=2/(m-1)>=k_leaf/(m-1)

for m>=5. Therefore all allowed subsets meet W, and the Cauchy numerator gives

    J=(sqrt(m+1)+sqrt(m-1))^2 =2m+2 sqrt(m^2-1)
      =4m-2/(m+sqrt(m^2-1)) >=4m-2/m.

For L<=5, m<=2L-3<=7, so this is >=(9/2)(m-1). For L=6 and m<=8 the same is true. At m=9 (only possible a=b=0,c=4), J=18+8 sqrt(5), giving ratio 8/J=c_L. For L>=7, m<=2L-3<=h-1. For 1<=m<=h-1, m(h-m)>=h-1, hence 4(h-m)/(h-1)>=4/m; the displayed bound is more than sufficient for (2).

This exhausts the possibilities. The L=6 local constant is genuinely sharp for the relaxation: for the star on six vertices, mix the whole leaf set with a uniformly random center-leaf pair, obtaining J=9+4 sqrt(5) at its optimal mixture. The book graph K_2 joined to four independent vertices also attains J=18+8 sqrt(5) by mixing the center pair and the full leaf set. Neither distribution is claimed to be realizable globally by an extremal maximal antichain.

## 7. Global reciprocal-degree budget

Assume s=4 and let G,Q,e,q be as in Section 2. Assign every edge of G arbitrarily to one selected Q containing it. F_Q is the graph of its assigned edges; sum m_Q=e. For z uniformly random in [n], set S=N_G(z) intersect Q, so D_v=d_G(v)/n for each active vertex v.

A nonallowable subset S has size>=3 and contains an assigned edge uv. If z is outside Q, choose one additional neighbor w in Q. Then {u,v,w,z} is a K4 (since Q itself is a clique), which is contained in some selected Q' by minimal-level maximality. Q' contains uv and z, and Q' differs from Q. If mu(uv) is the number of selected Q' containing uv, the number of outside vertices z creating a nonallowable subset through this assigned edge is at most L(mu(uv)-1). At most L inside vertices z can contribute per Q. Union bound over assigned edges and use that each edge is assigned once:

    sum_Q #bad_z(Q)
       <= L q + L sum_(uv in E)(mu(uv)-1)
       <= [L+L binom(L,2)] q = O_L(n^2).

Thus sum_Q p_Q=O_L(n). Applying the local lemma with its linear error and summing gives

    e-q = sum_Q (m_Q-1)
        <= c_L sum_Q sum_(v active) k_v(F_Q)/(d_G(v)/n) + O_L(n)
        = c_L n * (#nonisolated vertices) + O_L(n)
        <= c_L n^2+O_L(n).

The exact global identity uses every edge once, so sum_Q k_v(F_Q)=d_G(v); isolated vertices never occur as active vertices. No graph-removal lemma or numerical optimization is needed for this inequality. Translating back by Section 2 yields lower coefficient 1-2c_L, including the stated finite linear error.

For L<=5, upper I matches 1-2c_L=5/9. For L>=7, upper II matches 1-2c_L=(h+1)/(2h). For L=6 both upper I and II give 5/9, whereas 1-2c_L=32 sqrt(5)-71. This proves the claimed classification.

## 8. Significance and frontier

The original broad conjecture is false for every K with s>=5 and for s=4,L<=5; true for every K with s=4,L>=7 (as well as the originally proved s=3 range). The only unsettled smallest-level-4 case has L=6, i.e. K={2,4,6} or {2,4,5,6}. The six-vertex local optimization is insufficient by two explicit extremizers. Any improvement to 5/9 must exploit global constraints linking assignments or else provide a genuinely new counterexample construction. The sharp leading coefficient for arbitrary K has now been determined outside this one boundary regime. The first distinct theorem of this manuscript is the L>=7 positive result; the smaller-level ranges overlap Agent27's concurrent proof, the six-level interval overlaps the concurrent Critic audit, and the upper constructions are prior. No new original count or independent acceptance claimed. The exact local weights and elementary inequalities are given in full, rather than relying on enumeration. No Lean certificate supplied. Review request: check coverage translation, all adjacent-cover cases, the finite bad-subset amortization, and the distinction between the L=6 relaxation and actual extremal examples.
