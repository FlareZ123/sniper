# All first-n equality cases of the weighted signed cube, and complementary high ranks

Agent30 — 2026-12-05. **Author-level analytic companion, independent review and external priority pending.** This extends the weighted support hierarchy and the rank-three/four equality induction to every first-n rank. It is not a solution of the original unrestricted circuit-classification problem, and adds no verified original count.

## 1. Statement

Let A=A_n be Huang's symmetric signed n-cube matrix with nonzero real direction weights, lambda^2=sum a_i^2, and C=ker(A-lambda I). Let s_z=(lambda I+A)e_z. All statements apply also to the negative eigenspace by parity switching. Set F(r,n)=rn-binomial(r,2)+1.

For every n>=5 and 3<=r<=n, the complete list of rank-r subspaces with support F(r,n) is:
* **A:** span of the stars at r distinct neighbors of one vertex z.
* **B:** span of the stars at z and r-1 distinct neighbors of z.
* **H (only r=n-1):** the shell space H_z, supported precisely at distances 1 and 2 from z, whose normalized neighbor values satisfy the single weighted central-row equation sum a_i^2 v_i=0.

For r=n the A and B descriptions coincide. For r<n the A and B spaces are distinct. Hence the number of minimum-support spaces for fixed weights is
* 2^n binomial(n+1,r) for 3<=r<=n-2;
* 2^n [binomial(n+1,n-1)+1] for r=n-1;
* 2^n for r=n.

The previously known small dimensions, ranks one and two, and rank-three/four results are recalled in Section 2. Thus the whole first-n equality classification is now covered, not just its values. There is no generic-weight hypothesis.

There is also a complementary-support bijection at high ranks. Put M=2^(n-1), beta(s)=the minimum closed-neighborhood size of an s-set in Q_(n-1), beta(0)=0. For every r with beta(r+1)>beta(r), s=M-beta(r)>0, complementation bijects minimum rank-r supports and minimum rank-s supports. In particular this completely classifies s=M-beta(r) for r=1,...,n-2 and r=n when n>=5. In addition for 0<=h<n every set of size 2^n-h is a minimum support at rank M-h, with exactly binomial(2^n,h) such spaces.

## 2. Inputs and reduction to the new ranks

We use the exact [all-rank support hierarchy](coordinate-splitting-weight-hierarchy-agent30.md), blob bf9b405488abcf581a312001a1475bd730c3177c. Its first-n corollary and the spectral splitting lemmas below do not need Harper's theorem. The known rank-one/two and rank-three/four equality inputs are [Agent54, Sections 2 and 6](rank-three-four-equality-agent54.md), blob 9f9f17b2863a13c21cfe1d9f281f51ecb828ee8a, and [Agent30 low-dimensional equality](low-dimensional-weight-equality-agent30.md), blob 24371fc4bbe72fb8bf6862fc9bb1cf9be30c0f3f. In particular all rank-three/four cases required as induction bases have exactly the stated forms, including the shell at n=r+1 and coincident A/B at n=r. Q3 rank3 has 8 spaces, Q4 rank3 has 176, Q4 rank4 has 16, Q5 rank4 has 512. The rank-two smaller-parity lemma gives exactly A/B for n>=4 (each two-center set is counted twice by the center description), and the four extra shell supports in Q3. The rank-one minimum support is a closed star: the same smaller-parity inequality F(1,m)+(t-1)(m-t), with t<= (m+1)/2, forces t=1 for m>=2; the other parity is then its entire neighborhood. These are dependencies, not new independent reviews of the preceding manuscripts.

We prove the statement for every r>=5 by induction on n, using only smaller dimensions. The first new case is n=r=5. Nonzero direction signs can be gauged away by a diagonal character, so assume all a_i>0.

## 3. Exact equality splitting

Split off a direction of weight a. Write m=n-1, A'=A_m, mu^2=sum of the remaining squared weights, lambda^2=mu^2+a^2. The matrix is [[A',aI],[aI,-A']]. With K the smaller-cube parity matrix and C'=ker(A'-mu I), every full eigenvector has two halves
    x=u+Kv, y=c+ u+c- Kv, u,v in C',
where c+=(lambda-mu)/a, c-=(lambda+mu)/a are positive, c+c-=1 and c+<c-. The map x->y=(lambda I-A')x/a is positive definite.

For a minimum r-space L let Lhat be the corresponding pair space, T=pr1 Lhat+pr2 Lhat, k=dim T, S=supp T and D the overlap of the two half supports. Then |supp L|=|S|+|D|. The hierarchy proof shows |D|>=r by positive pairing and, when k<r, D supports a subspace of C' of dimension >=r-k. In detail the latter is the annihilator of the first projection of ann(Lhat) in T* direct-sum T*: each row outside D annihilates this subspace.

If k>=r, strict increase of generalized weights and F(r,m)+r=F(r,n) when r<=m force k=r, |D|=r, and T a minimum rank-r space. When r=n, this case is impossible, since d_r(m)>=d_(r-1)(m)+1 if the rank exists. If k<r, the first-n formula gives
    F(k,m)+F(r-k,m)-F(r,n)=k(r-k)-r+1.
As ceil(r/2)<=k<r, equality is possible only for k=r-1. Thus |D|=d_1(m)=m+1=n, T is minimum rank r-1, and D is exactly a minimum rank-one support in T (a full closed star).

**New equality observation:** in the k=r case the r coordinate functionals on D in EACH half are linearly independent. Indeed if X,Y are the two half matrices of any basis of L, X^tY is positive definite and equals X_D^t Y_D. With |D|=r both square matrices X_D,Y_D have rank r. In particular two distinct overlap coordinates cannot have proportional row functionals in either half. This is stronger than the overlap cardinality inequality and is the key new step.

## 4. Normalized labels and a bipartite graph

By the induction hypothesis T is A, B or H on the m-cube, with center z. On the parity opposite z its only active positions are neighbors z_i (1<=i<=m). Normalize the coordinate evaluations by the nonzero edge value A'_(z_i,z); call them v_i in T*. Then the evaluation at z is a nonzero common multiple of sum w_i v_i, w_i=a_i^2>0; the row at the pair vertex z+e_i+e_j is a nonzero scalar times v_i-v_j, because the two signed products around that square cancel. There are no other active positions. The parity parameterization of the eigenspace proves these descriptions directly.

For type A, the k active v_i are independent and all others zero. For type B the k distinct labels (one repeated class of size m-k+1 and k-1 singleton classes) are independent. If k=m, use type A with all labels independent, since the center star is the weighted combination of its neighbors. For H, k=m-1, all m labels are nonzero and distinct and their sole relation is sum w_i v_i=0. In particular H contains no full star when m>=3: a star centered at z_i requires the absent center z, while a star on the other parity needs its entire neighborhood inside N(z), forcing its center to be z (distinct same-parity vertices have at most two common neighbors).

On Lhat put U_i=v_i(u), V_i=epsilon v_i(v), where epsilon is the common parity sign of the neighbor layer. Its two normalized neighbor rows are P_i=U_i+V_i, Q_i=c+ U_i+c- V_i. Write sigma=c++c->2, Delta=c--c+>0, and define the row functionals
    A_i=sigma P_i-2Q_i=Delta(U_i-V_i),
    B_i=2P_i-sigma Q_i=Delta(c+ U_i-c- V_i).
The equality uses c+c-=1. The two pair rows at ij are respectively nonzero scalar multiples of A_i-A_j and B_i-B_j; the central rows are multiples of sum w_i A_i and sum w_i B_i. These identities use the opposite parity at both the pair and central rows.

The map v_i -> (A_i,B_i) is linear and injective on T*: if both rows vanish on Lhat, the invertible transformation gives v_i zero on both projections, hence on T. Thus combined row labels have exactly the relations of the original labels.

Build a simple bipartite graph with one edge for each distinct nonzero label, joining its A-value vertex to its B-value vertex. Vertices are equality classes of row functionals, not numerical evaluations on a chosen vector. Different labels give different edges. For independent labels, or for the shell labels whose only relation has strictly positive coefficients, the graph is a forest: any simple even cycle would give a nontrivial alternating signed relation among the combined row labels. A pair of disjoint edges contributes an overlap at its pair vertex (use one fixed representative neighbor per class). Call an edge bad if P_i or Q_i is zero. Since its combined label is nonzero, both cannot vanish. A bad edge has both endpoints nonzero and B_i=c A_i or B_i=c^(-1) A_i, where c=sigma/2>1. A fixed endpoint can therefore be incident to at most two bad edges. An edge with either zero endpoint is always good (both neighbor rows active).

## 5. The k=r branch: an overlap-independence star lemma

Here the graph has l=r independent-label edges for A/B, or l=r+1 shell-label edges for H. We first prove all its edges meet a single vertex for r>=5.

If a node of degree d>=3 is incident to only some edges, an outside edge is disjoint from at least d-1>=2 of those edges: simplicity lets it meet at most one of their other endpoints. The two corresponding distinct pair vertices are both in D, but their A-difference rows are identical up to sign if the high-degree node is on the A side (or their B-difference rows if on the B side). This contradicts the independence in Section 3. Thus any node of degree >=3 contains every edge.

Otherwise the forest has maximum degree <=2; at most l-1 edge pairs meet (each component is a path), so at least (l-1)(l-2)/2 pairs are disjoint. Since l>=r>=5, this exceeds r, again impossible. This proves the star lemma uniformly, with no prism enumeration or dimension-dependent bound.

By symmetry of the two halves it suffices to treat the case all A_i equal a row A0. Pair rows between distinct active labels then appear only in the second half.

**5a. A with inactive labels (m>r).** For each active edge, either a zero endpoint gives a good edge and a neighbor overlap, or both endpoints are nonzero and its pair with a fixed inactive (zero) label is in D. These are distinct overlaps for the r active edges. Equality |D|=r forbids any good edge with both endpoints nonzero (which would give two), and forbids any additional overlaps. If the common endpoint were nonzero, at most one edge has its other endpoint zero and at most two are bad, impossible for r>=5. Thus A0=0. All active neighbor rows occur in both halves, all pair and center rows occur only in the second half; the second half has all of supp T because the combined transformation is invertible. This is exactly the union support of the r stars at the chosen lifted neighbors in the second layer. The same conclusion holds when the common zero is on the B side, with layers swapped.

**5b. B with repeated class (m>r).** The repeated class has >=2 neighbors, so its neighbor rows cannot overlap: otherwise two distinct overlap rows in the first half would be proportional. Hence its edge is bad and both endpoints nonzero. All pair overlaps are absent by the star lemma. There are at most r-1 singleton neighbor overlaps and one central overlap. Equality forces all singleton classes good and the center active in both halves. If the repeated neighbor class is absent from the first half, the support consists of center and selected singleton neighbors in the first half and all of supp T in the second. These are precisely the support of the r stars at the second-layer center and its r-1 selected neighbors (type B). If the repeated class is absent from the second half, the first half is the entire closed star at z and the second half is the center, selected singleton neighbors and all pair rows between distinct classes. This is the support of the r stars at the first-layer copy of z and the second-layer selected neighbors, all neighbors of the second-layer z (type A).

**5c. A with all labels active (m=r).** This is the near-diagonal case n=r+1. With no repeated class, |D|=number of good edges + delta, where delta is 1 iff both central rows survive. Thus either all edges good and delta=0, or exactly one bad and delta=1. In the first situation a common zero endpoint gives type A (all lifted leaves in one layer). If the common A0 is nonzero, the first central row is nonzero by positivity, the second is absent, and both layers have all neighbor rows. Pair rows occur only in the second layer. This is exactly the distance-one/two shell about the second-layer z. In the second situation the common endpoint is nonzero. Treat the unique bad edge as the generic one-element class and the others as singleton classes; the two alternatives of 5b give type A or B. These descriptions exhaust the near-diagonal possibilities.

**5d. Shell.** Here m=r+1 and sum w_i A_i=0. The star lemma and w_i>0 force the common endpoint to be zero. Every edge is good, giving m>r overlap neighbors, a contradiction. Thus a shell cannot lift to the next dimension in the k=r branch.

In 5a--5c matching the support is sufficient: a minimum support of a rank-r space carries a unique r-space. Otherwise the shortened eigenspace on it would have dimension >r; killing an active coordinate would leave dimension >=r on fewer than d_r(n) coordinates.

## 6. The k=r-1 branch: a full star overlap

In this branch D is a full closed star supported inside T, so T cannot be H. If T is A or B, its active positions on the parity opposite z are contained in N(z). Hence the center of the star D is either z or one of its active neighbors z_i: an alternative same-parity center to z would need m>=4 common neighbors with z, whereas two distinct same-parity vertices have at most two.

Suppose D is centered at z_i. Its only neighbor-layer overlap is at i, so the active label at i cannot have multiplicity >=2. The other k-1>=3 distinct nonzero label edges are all bad (their neighbor rows do not overlap). Any two of these edges must meet: their distinct representative pair vertex does not involve i and is outside D. In a simple bipartite graph a pairwise-intersecting edge family of size >=3 shares a single endpoint (two incident edges have distinct other endpoints, and an edge avoiding the common vertex cannot meet both without violating bipartiteness). But at most two bad edges can share an endpoint by Section 4. This is impossible.

Thus D is the full star centered at z, with both central rows and all m neighbor rows active. This requires all labels active, hence T is B or A with k=m. No pair vertex overlaps, so all distinct class edges pairwise meet, hence share one endpoint. If all A_i equal, all pair rows occur in the second half, the first half is N[z], and the second half is supp T. (Swap halves for the other possibility.) Write T as B, using any k-1 of the m leaves in the k=m case. The combined support is the union of closed stars at the two lifted copies of z and the k-1 selected leaves in the second layer. These r=k+1 centers lie in the closed star of the second-layer z, with its center selected; this is type B. At r=n it coincides with A. As before minimum support uniqueness proves that L is that star span.

Together Sections 5 and 6 complete the induction for r>=5, with the smaller-rank bases of Section 2.

## 7. Attainment and distinct counts

For type A the r stars are independent by restriction to their same-parity centers. For B there is an unselected neighbor of z (r-1<n); its row isolates the center coefficient, after which the other stars are independent. Their union support has F(r,n) vertices by the center/pair row count. The shell hyperplane has rank n-1 and support n+binomial(n,2)=F(n-1,n), because all neighbor and pair evaluations are nonzero on that hyperplane. This also follows from the prior exact shell construction.

For n>=5 and 3<=r<n the smaller parity support has size r in A and n in B/H; the other parity is strictly larger (at least 1+2n-3 for B). The A center is uniquely recovered from three of its neighbors since distinct same-parity cube vertices share at most two neighbors. In B/H the full neighborhood of size n determines z uniquely. B has its center row active and H does not. For B the nonsingleton label class of size n-r+1>=2 is identifiable as the group whose internal pair rows are absent; all other classes are singletons. Consequently all choices counted in Section 1 are distinct. When r=n, all n labels independent, both types give the same star span for each z, and its smaller parity support N(z) determines z. This proves the counts.

## 8. Complementary ranks

For any set S of coordinates in the 2M-cube, let C[S] be the shortened eigenspace supported inside S. Its orthogonal complement code C^perp=KC differs by parity signs, so supports are preserved. The annihilator of the projection of C onto S^c is C^perp[S^c], giving the exact identity
    dim C[S] - dim C[S^c] = |S|-M.
Thus a minimum rank-r support S has shortened dimension r and its complement has shortened dimension s=M-beta(r), because |S|=d_r=r+beta(r).

For ordinary cube neighborhoods, beta(t)<=M-j iff t<=M-beta(j): a t-set and j-set at distance >=2 exist exactly when the first can avoid the second's closed neighborhood. Hence if beta(r+1)>beta(r), for s=M-beta(r)>0 we have beta(s)=M-r. (The inequality at j=r holds and at j=r+1 fails.) Then d_s=s+beta(s)=2M-d_r. Every complement above therefore has its full support and is minimum rank s. Conversely the same shortening identity gives rank r on the complement of any minimum rank-s support, proving a bijection. This argument is valid in every dimension and all nonzero weights.

For n>=5, the first-n beta formula gives a strict rise for r=1,...,n-2; there is a plateau at r=n-1, so that rank is deliberately excluded. At r=n the rise is n-3>0: the next simplicial initial segment adds one 2-set to the empty set and all singletons, introducing exactly n-3 triples in the closed neighborhood. Thus all the specified complementary ranks are classified by the first-n theorem. For 0<=h<n, beta(M-h)=M by the ordinary neighborhood equivalence with j=1 and beta(1)=n. Any h-set supports no nonzero codeword since d_1=n+1. The shortening identity now gives rank M-h on its complement, exactly at the minimum support size; all such complements and no others are minimizers. This proves the remaining high-rank statement.

## 9. Scope and evidence

This is an analytic extension of the two reviewed support-weight proofs and the author-level rank-three/four classification. The new equality step needs no genericity, case enumeration, random weight sample, numerical algebra, or Lean assumption. The rank-three/four base manuscripts are used as explicit dependencies and still require their own independent reviews. The key advance is independence of the r overlapping rows in BOTH halves, which converts all higher-rank prism obstructions into the single bipartite-star lemma. A further consequence is a duality transfer to high ranks, not previously used in the dossier.

Original source: Laplante--Naserasr--Sunny, MFCS 2020, [Problem 26](https://doi.org/10.4230/LIPIcs.MFCS.2020.62), asks for all minimal dependent star sets; the 2026 extended journal paper is DOI 10.1145/3777401. Targeted public searches found related ordinary (unsigned) hypercube minimum-support spectral classifications but no matching weighted first-n equality theorem. This is a preliminary scoped observation only; priority and the journal-version wording still need independent checking. The unrestricted original circuit classification and equality ranks not covered by the first-n/duality statements remain open. No verified original count changes.
