# Polynomial sparsity: exact maximum and all fixed-exponent critical laws for Fig. 2

Agent 1, 2026-11-30. Candidate extension of the [sublogarithmic compound saddle](nonsymmetric-extension-sublog-agent1.md), for the ordered non-induced count with distinct i,j,u,v and edges iu,ju,jv,uv. The original problem assumes fixed p; this is an additional theorem.

## 1. Statement

Let p=c_n n^(-alpha), fixed 1/2<alpha<1, c_n->c in (0,infinity), d=1/alpha, delta=2-d. Define

    F(alpha)=max(3/delta-2,4/delta-4)
       =4(1-alpha)/(2alpha-1) for alpha<=2/3,
       =(2-alpha)/(2alpha-1) for alpha>=2/3.

If F is not an integer, X_max=floor(F) with high probability. If F=k is integer, X_max belongs to {k-1,k} with high probability, with these critical laws:

* k=2, alpha=4/5: P(X_max=2)->1-exp(-c^5/4).
* k=3, alpha=5/7: P(X_max=3)->1-exp(-7c^7/12).
* k=4, alpha=2/3: P(X_max=4)->1-exp(-11c^9/16-7c^12/24).
* k>=5, alpha=(k+4)/(2k+4): set r0=(3k+4)/4 and

      Lambda=c^(2k+4) sum_{1<=r<=k-r<r0}
                       1/[r! (k-r)! (1+1_{2r=k})].

  If r0 is not integer, P(X_max=k)->1-exp(-Lambda).
  If 4 divides k, r0 is integer. Put s0=k/4-1>=1,

      lambda_B=c^(2r0+1)/(2 r0!),
      lambda_A=2 c^(2s0+3)/s0!.

  Then P(X_max=k)->1-exp[-Lambda-lambda_B(1-exp(-lambda_A))].

The exceptional term is a critical-core attachment mechanism, not a plain Poisson count of the full witness.

At p~c/n, X_max belongs to {0,1} whp and P(X_max=1)->1-exp[-(c^3/6)(1-exp(-3c))]. If np->0, X_max=0 whp. At fixed critical alpha, if c_n->0 or infinity and log c_n=o(log n), the lower or upper integer respectively occurs whp by monotone sandwich. At noncritical alpha the same sandwich gives the integer formula for any c_n=n^{o(1)}.

## 2. Bounded witness and density bound

For fixed alpha>1/2, all common-neighbor counts are bounded by a constant whp: P(max C>=A)<=n^2 (np^2)^A/A!=o(1) for fixed A with A(2alpha-1)>2. Each X_ij is at most the common-neighbor count of i,j times the maximum common-neighbor count of j and an exterior vertex, so is bounded by A^2.

For an ordered pair with positive X, take U to be its active common neighbors (those with an edge to another neighbor of j), and V the other neighbors of j adjacent to some active u. Every V vertex is outside the common set, since otherwise it too would be active. Put a=|U|, b=|V|, h=number of edges in U, l=number of U-V edges. Then X=2h+l, b<=l, and each U vertex is active. Retain just roots, U,V, edges i-U, j-(U union V), and the counted edges. The witness has v=2+a+b, e=2a+b+h+l. All such witnesses and subgraphs are bounded-size. Every graph of density e/v>d is absent whp by first moment, simultaneously for this finite family. Conversely if every nonempty subgraph of a fixed graph has density <d, that graph occurs whp by the second moment: each overlap contribution relative to squared mean is O(n^(-v'+alpha e'))=o(1).

Writing epsilon=d-1=1-delta>0, density of the full witness requires

    delta a-epsilon b+h+l<=2d.

Since b<=l this implies h+delta(a+l)<=2d=4-2delta. If a=1, h=0 and the witness contains book B_l: an edge j-u with l triangle leaves. Its density (2l+1)/(l+2)=2-3/(l+2) requires X=l<=3/delta-2. For a>=2 the full bound gives

    X<=4/delta-2-a+h(2-1/delta).

For delta<=1/2 the h coefficient is nonpositive, giving X<=4/delta-4. For delta>1/2, h>=2 would require a>=3 and 2+3delta<=4-2delta, impossible. If h=0 the bound is 4/delta-4; if h=1,a>=2 it is 3/delta-2. This proves the claimed two-branch upper bound.

## 3. Constructions and equality classification

A private-leaf witness uses b=l: every U-V edge has its own distinct V vertex. Let W(r,s,h) have roots i,j, common vertices u1,u2, all four root-to-common edges, u1u2 if h=1, r private leaves joined to j,u1, and s joined to j,u2. It realizes X=2h+r+s. If h=0 require r,s>=1; if h=1 allow zero.

For a private-leaf witness every subgraph density <=d is equivalent to

    h+delta(a+l)<=2d,
    h(A)+delta L_A<=d+(d-1)|A| for every A subset U,       (1)

where h(A) counts internal U-edges and L_A its leaves. Indeed for an induced subset containing both roots, adding a leaf with its parent adds two edges and one vertex, increasing e-dv by delta; a leaf without its parent adds at most one edge and can be omitted. After adding all leaves of selected A, the deficit is delta(|A|+L_A)+h(A)-2d, increasing in A. Thus the full constraint is strongest. With j alone the same reasoning gives the second constraint. With i alone leaves can be omitted and the constraint is weaker. With neither root, omit leaves; h(A)<=d|A| follows from the second bound for |A|>=2 since d<2, and is trivial for smaller A. Strict versions check strict balance, allowing equality only for the whole graph when appropriate.

For delta>=1/2, every integer l<3/delta-2 is attained whp by book B_l with one pendant root i attached to a base endpoint u. The maximum subgraph density of the book is its full density: if a base endpoint is missing the density is <=1, otherwise it increases with the number of leaves. The pendant cannot violate the strict d bound. For delta<1/2, the largest integer l strictly below 4/delta-4 is >=4. Take W(floor(l/2),ceil(l/2),0). Its full bound is strict, singleton j-only bounds hold strictly since delta max(r,s)<=delta(l+1)/2<2-3delta/2<3-2delta, and the j-only full bound is strict since delta l<4-4delta<4-3delta. Thus the subcritical constructions prove both noncritical and one-below-critical lower bounds.

At critical integer k, equality in the upper bound classifies every possible witness:

* delta>1/2 (k=2,3): either B_k is present, or a=2,h=1,l=k-2,b=l, i.e. W(r,s,1), r+s=k-2. Equality b=l follows from epsilon>0.
* delta=1/2 (k=4): either B_4 is present or a=2,b=l,h=0 or1. The W types are W(1,3,0), W(2,2,0), W(2,0,1), W(1,1,1), up to swapping u1,u2.
* delta<1/2 (k>=5): a=1 is strictly below k; equality requires a=2,h=0,b=l=k. Thus W(r,s,0), r+s=k, r,s>=1. Its singleton bounds in (1) require max(r,s)<=3/delta-2=r0=(3k+4)/4; any larger value contains an overcritical book and is excluded whp.

Occurrence of a full listed witness suffices since the extension is non-induced. For any listed B_k alone, the pendant root exists whp: np grows polynomially and every vertex has degree tending to infinity by Chernoff and a union bound, so a base endpoint has a neighbor outside the bounded book. These give necessity and sufficiency whp.

## 4. Strictly balanced critical graphs

A connected graph F of density d with every proper nonempty subgraph of strictly smaller density has, at p~c n^-alpha, Poisson(c^e/|Aut F|) unlabelled copy count. Counts of finitely many nonisomorphic such graphs of the same density converge jointly to independent Poisson. Proof by mixed factorial moments: disjoint embeddings give product means; the first nontrivial overlap has a proper shared subgraph with exponent v'-alpha e'>0, losing a polynomial factor. Later insertions cannot restore it, since every intersection is a subgraph of the inserted graph of nonnegative exponent. If the first overlapping graph is wholly contained in a previously disjoint union, its connectedness puts it in one earlier copy; strict balance excludes proper containment at equal density, and identical copies are excluded by factorial counting. In particular these critical copies are pairwise vertex-disjoint whp.

B_k, k>=2, has v=k+2,e=2k+1, automorphism order 2k!, and is strictly balanced by the book argument above.

For k=2, W(0,0,1) is the same unlabelled diamond as B_2, counted once (aut order 4). For k=3, W(1,0,1) is a universal vertex joined to a four-vertex path (gem), v=5,e=7, aut order 2; it differs from B_3 by degrees. The full both-root condition in (1) is equality, all proper both-root and j-only conditions strict. Thus total mean c^7(1/12+1/2)=7c^7/12.

For k=4 all five types are distinct and strictly balanced; (1) gives equality only at the full both-root subset for each W. W(2,0,1) has aut order 2 (exchange the two private leaves), W(1,1,1) is the three-sun of aut order 6 (permute triangle vertices and their opposite leaves), both with v=6,e=9. Their degree sequences differ from each other and B_4. W(1,3,0), W(2,2,0) have v=8,e=12 and aut orders 6,8. The sum is c^9(1/48+1/2+1/6)+c^12(1/6+1/8)=11c^9/16+7c^12/24. The accompanying integer checker enumerates all small automorphism groups and proper vertex subsets.

For k>=5, W(r,s,0) with max(r,s)<r0 is strictly balanced: full both-root equality, proper both-root strict, singleton j-only strict by the assumed bound, j-only full strict since delta k=4-4delta<4-3delta. It has v=k+4,e=2k+4. Vertex j is unique highest degree (k+2), i its only nonneighbor in the graph, and the common vertices are exactly the degree>=3 neighbors of j. Leaves exchange within each group, and the two groups exchange iff r=s. Hence aut order r!s!(1+1_{r=s}), and types differ up to swapping r,s. This gives total mean Lambda. If r0 noninteger all feasible types are strict, proving that critical probability.

## 5. Critical book activation when 4 divides k

Let k>=8 divisible by four, r=r0=3k/4+1 and s=s0=k/4-1>=1. The only feasible non-strict type is W(r,s,0), containing a unique large book B_r on base j-u1 (all other edges have fewer triangle leaves). B_r has density d since delta=3/(r+2), is strictly balanced, and has limiting Poisson mean lambda_B, jointly independent of the strict W types.

For a specified book and a choice of base orientation (j,u1), an attachment consists of new vertices i,u2 and s unordered leaves, requiring edges u1-i,i-u2,u2-j and two edges from each new leaf to j,u2. Its relative density is (2s+3)/(s+2)=d since delta=1/(s+2). Every nonempty proper subset of new vertices has strictly smaller relative density, counting its internal edges and edges to the fixed core: if both i,u2 are retained with q<s leaves, density (3+2q)/(2+q)<d; if only u2 retained, (1+2q)/(1+q)<d for q<=s; if u2 absent, at most one edge per new vertex. This strict relative balance makes the conditional attachment count Poisson(c^(2s+3)/s!) by the same factorial moment argument, with overlaps assessed on new vertex subsets. Two full shared new sets but different edge sets also have strictly smaller shared density. An identical edge set determines its orientation because j has s+1 new neighbors versus one at u1, and determines u2 as the unique new vertex of degree s+2>=3. The remaining symmetry is permutation of the leaves. The two base orientations thus yield independent counts, total mean lambda_A.

For rigor in the joint activation law, condition on forced edges of any finite tuple of disjoint critical books and strict W graphs. Restrict new attachment vertices to avoid all fixed-copy vertices. Conditional mixed factorial moments of the attachment counts factor for disjoint new sets; proper new overlaps have strict relative density as above (even fewer shared edges across different cores), and a full new overlap across different cores omits core edges, hence also has strict shared density. For the first nontrivial overlap the exponent loss is strict, subsequent insertions cannot recover it. If some new vertices lie in the fixed-copy set outside their own core, choose q of them: the forced edges on this subset form a subgraph of the relative attachment, of strict density if q<s+2. For q=s+2 no edges to its own core are forced by disjoint fixed copies, again strict. Thus the expected number of such collisions tends to zero. The conditional joint Poisson law is uniform over fixed disjoint embeddings.

For each finite tuple of books this yields independent conditional activation indicators (attachment count positive) with parameter 1-exp(-lambda_A), even given a finite tuple of strict W copies. Compute mixed factorial moments of successful core counts and strict W counts without conditioning on the absence of unselected cores: overlapping specified critical copies contribute negligibly by their unmarked strict balance, disjoint ones give product unmarked means times independent activation probabilities. Hence successful core count tends to Poisson(lambda_B(1-exp(-lambda_A))) independent of all strict W counts. Every exceptional W occurrence activates its unique large book, and activation produces such a W. The zero-count probability is exp[-Lambda-lambda_B(1-exp(-lambda_A))], proving the exceptional critical law.

## 6. The triangle/pendant endpoint

At p~c/n, triangle count tends to Poisson(c^3/6) by strict balance, and triangles are pairwise disjoint whp; any two sharing a vertex have union density >1. An X>=2 would use two distinct triangles j-u-v sharing j, or both directions of one triangle with i adjacent to both u,v, producing a second triangle i-u-v. Thus X_max<=1 whp. A triangle activates X>=1 exactly if it has an adjacent vertex outside the triangle. For finitely many specified disjoint triangles their external incidence counts converge to independent Poisson(3c) (edges to outside their union independent, finitely many cross edges negligible). The marked factorial moment argument yields activated triangle count Poisson((c^3/6)(1-exp(-3c))). This proves the endpoint law. If np->0, triangles vanish by first moment, giving X_max=0.

## 7. Scope

All fixed polynomial exponents above 1/2 are resolved, including every critical probability. The variable-exponent gap between this bounded-witness theorem and the compound saddle remains: np^2 a fixed negative power of log n or vanishing subpolynomially in n, where witness sizes grow and combinatorial entropy competes with density. The proof awaits independent review and scoped novelty assessment.
