# A finite reduction for every fixed component excess in width-two order positivity

Agent 12, 2026-12-10. New author-level partial theorem towards Ferroni–Morales–Panova [Conjecture 7.1](https://doi.org/10.1112/plms.70204), following the [one-bicyclic theorem](bicyclic-positivity-agent12.md). Independent review and provisional priority pending. No new original-problem count.

**Theorem.** For a graph G, define its component excess

    R(G)=sum_C max(0, |E(C)|-|V(C)|),

summing over connected components. For every fixed nonnegative integer R there is an explicit integer N_R such that every width-at-most-two poset P on n>=N_R vertices, whose incomparability graph G satisfies R(G)<=R, has nonnegative linear coefficient in its weak order polynomial. Except for the disjoint union of a nonempty chain and a singleton, that coefficient is strictly positive. Consequently, FMP Conjecture 7.1 restricted to R(G)<=R is reduced to a finite test of the linear coefficient for n<N_R. No maximum-degree or unicyclic-component-count bound is required.

The threshold below is deliberately enormous, not a practical census bound, but grows only as O((R+1)^10). Its role is to prove that there are only finitely many possible exceptions for every fixed total excess. The separate one-bicyclic result gives much sharper thresholds and fully solves R<=1.

## 1. Notation and monotone tail

Use the compatible increasing matchings h_j of the two-chain incomparability board. The bijection with descents in a greedy naturally labelled linear extension, the conflict graph H (vertices are edges of G, with conflicts at common endpoints or crossings), and the linear coefficient identity were proved in Section 1 of the one-bicyclic manuscript:

    n[t]Ω(P;t)=sum_{j=0}^{n-1}(-1)^j a_j,
    a_j=h_j/binom(n-1,j), h_0=1, h_1=m=|E(G)|.

Let T be the number of tree components, including isolates. Then m=n+R(G)-T. If m<=n-1 the normalized sequence is decreasing, by deleting one edge from each (j+1)-matching. For m<n-1 the initial pair gives strict positivity. For m=n-1, if G contains a square, its compatible opposite pair excludes at least one other edge; hence a_2>a_3. If there is no square, there is no cycle (the crossing-rectangle property makes every longer cycle chordal), so G is a connected tree. If it is not a star, it has disjoint edges forming a compatible pair, which excludes another edge by connectivity; again a_2>a_3. A star is exactly the disjoint chain-and-singleton case, where Ω has zero linear term. These observations settle m<=n-1 at every order (the singleton is immediate).

Assume m>=n and put s=m-n+1. Then 1<=s<=R+1 and s+T=R(G)+1<=R+1. For a compatible j-matching M let r(M) be the number of outside edges conflicting with it. In each component, contraction of its selected edges shows that at least as many incident outside edges as selected edges exist unless the matching covers an entire tree component; there it gives one fewer. To see the first assertion, a spanning tree of the contracted graph on selected and unselected vertices has at least as many edges incident to the selected vertices as their number when an unselected vertex remains. If the matching covers the whole non-tree component, its outside-edge count is at least the number of selected edges. Summing over components gives r(M)>=j-T. In particular for j>=R+1, r(M)>=s, so

    (j+1)h_{j+1}<= (n-1-j)h_j,  a_{j+1}<=a_j.

We will repair a longer alternating prefix and then use this monotone tail. Define

    J=R+1, K=2J+1, Q=sum_{u=1}^4 binom(J,u), B=Q+2,
    A=2048*K^3, L0=(4J^2+1)*A^2,
    N_R=max(512*K^3, 2*A*Q, 2*(B+2J)*A^2,
            16*(L0+B+2J+2)).

Assume n>=N_R. It suffices to prove that the sum of pairs a_{2q}-a_{2q+1}, 0<=q<=J, is positive. Its last index is K, well below n-1. The remaining alternating pairs, and a possible final even term, are nonnegative.

Write M=max_v(deg_G(v)-1), E=|E(H)|, Δ=max_v deg_H(v). Every component's binary cycle rank c is at most R+1. Fix a spanning tree in that component. A binary cycle-space vector is uniquely determined by the subset of the c non-tree edges it uses: two vectors with the same subset have symmetric difference an Eulerian subgraph of a tree, necessarily empty. A square uses between one and four non-tree edges. Thus the number of squares is at most sum_{u=1}^4 binom(c,u)<=Q. This is polynomial in R, rather than the crude 2^c-1 bound. Each crossing conflict corresponds exactly to a square. Thus Δ<=2M+Q, and E<=mΔ/2<=nΔ. On the other hand E>=sum_v binom(deg_G(v),2)>=2m-n>=n (the second bound also holds at degree zero). These bounds hold even with arbitrarily many unicyclic components.

## 2. Diffuse case M<=n/A

Then Δ<=2n/A+Q<=4n/A=n/(512K^3). The following elementary fixed-prefix estimate gives uniform error control, even if degrees grow with n. For 0<=j<=K,

    a_j = 1+sj/n-E*j*(j-1)/n^2 + e_j,
    |e_j| <= 3K^4/n^2 + 8K^4*E/n^3
              +16K^3*E*Δ/n^3+16K^4*E^2/n^4.             (1)

Proof: let N=n-1. Bonferroni for the forbidden events that a uniform j-subset of the m vertices of H contains a given conflict edge yields

    h_j=binom(m,j)-E binom(m-2,j-2)+error,
    0<=error<=W binom(m-3,j-3)+binom(E,2)binom(m-4,j-4),

where W<=EΔ counts conflict-edge pairs sharing a vertex. Out-of-range binomials are zero. The first ratio B_j=binom(m,j)/binom(N,j) is the product over 0<=i<j of (1+s/(N-i)). With u_i=s/(N-i), sum u_i<=K^2/n<=1/4. Product expansion gives 0<=B_j-1-sum u_i<=2(sum u_i)^2, and 0<=sum u_i-sj/n<=K^3/n^2, since N-i>=n/2. Hence B_j<=2, B_j-1<=2K^2/n and |B_j-1-sj/n|<=3K^4/n^2.

The second ratio binom(m-2,j-2)/binom(N,j)=B_j*j*(j-1)/(m*(m-1)); its difference from j*(j-1)/n^2 is at most 8K^4/n^3. Indeed m(m-1)>=n^2/2 and |m(m-1)-n^2|<=2Kn, giving inverse-denominator difference <=4K/n^3, while B_j-1 contributes at most 4K^2/n^3 before multiplying by j*(j-1). For r=3,4 the corresponding ratio is B_j*(j)_r/(m)_r<=2(2K/n)^r. Together with W<=EΔ this gives (1).

Divide its error bound by E/n^2. Using E>=n, E<=nΔ, it is at most

    11K^4/n + 32K^4*Δ/n <= 43K/512.

The main alternating prefix equals

    -(J+1)s/n+2J(J+1)E/n^2
     >= J(J+1)E/n^2,

since E>=n and s<=J. Summing all K+1 errors costs at most 43K(K+1)/512 times E/n^2. This is strictly less than J(J+1)E/n^2: substitute K=2J+1 and use 512J(J+1)-43(2J+1)(2J+2)=340J^2+254J-86>0 for J>=1. Thus the prefix is strictly positive.

## 3. Concentrated case M>n/A

Fix a hub of degree d=M+1 and let L=m-d be the number of nonhub edges. There is a cycle because m>=n. If the hub lies in a cyclic component then at least one other vertex is on its side of the bipartition, so d<=n-2. If the hub lies in a tree component, at least four vertices belong to a separate cyclic component and again d<=n-2. Consequently L>=s+1.

Every nonhub edge conflicts with at most B hub edges: at most two via common endpoints and at most Q through crossing pairs. There are therefore at least L(d-B) compatible pairs consisting of one hub edge and one nonhub edge. Each such pair has at least M conflicting outside edges, from the hub clique alone. The total number of compatible pairs is at most Ld+L^2/2. By extension counting,

    D=(n-3)h_2-3h_3 = sum_{compatible pairs U} (r(U)-s)
      >= L[M(d-B)-s*d-s*L/2]
      >= L[M^2-n*(B+2J)].                                  (2)

The last step uses M<=n, d<=n, s<=J, L<=m<=2n. Since n>=2(B+2J)A^2 and M>n/A, the bracket in (2) is at least M^2/2. Dividing by (n-3)binom(n-1,2)<=n^3/2 yields

    a_2-a_3 >= L/(A^2*n).

For every other pair in the prefix, deletion counting (without exclusions) gives a_j-a_{j+1}>=-s*a_j/(n-1-j). Since a_j<=B_j<=2 and n-1-j>=n/2 for j<=K, this is at least -4J/n. There are J other pairs. If L>=L0 then the full prefix is positive by the definition of L0.

It remains that L<L0, i.e. a near-universal hub. Since M=n+s-2-L, and n>=16(L0+B+2J+2), we have M>=15n/16 and B+2J<=n/16. The bracket in (2) is now at least 3n^2/4, whence

    a_2-a_3 >= 3L/(2n).

The initial pair equals -s/(n-1)>=-5s/(4n). For each j>=4 in the prefix, a compatible j-matching contains at most one hub edge. In an ordered sample of j distinct edges, union-bound over the j possible positions of that one hub edge (including the case of no hub edge). For every choice, the probability that all other j-1 sampled positions are nonhub is at most (L/m)^(j-1), since sampling without replacement only decreases the conditional nonhub fraction. Hence

    a_j<=B_j*j*(L/m)^(j-1)<=2j*(L/n)^(j-1).

As n>=16 L0, L/n<=1/16. Using j<=2^(j-1), the sum of a_j over all even indices j>=4 of the prefix is at most 2 sum_{k>=3}(1/8)^k=1/224<1/16. Therefore the sum of the negative bounds for those pairs is greater than -s/(8n), using a_j-a_{j+1}>=-2s*a_j/n. The total prefix is bounded below by

    [3L/2-5s/4-s/8]/n >0,

because L>=s+1. This covers every concentrated configuration and completes the theorem.

## 4. Consequence and verification boundary

The class R(G)<=R is hereditary under induced subgraphs. Indeed each connected component of cycle rank c that is split into subcomponents of ranks c_i has sum c_i<=c. If c<=1 no subcomponent contributes positive excess. If c>=2, the sum of positive (c_i-1) is at most c-1, because either none contributes or at least one unit is subtracted. The order-polynomial coproduct then reduces all-coefficient positivity to linear-coefficient positivity throughout the hereditary class. Thus a finite census for orders n<N_R would settle the full fixed-R class, not merely its asymptotic linear coefficient.

This proof handles every fixed component-excess family, including unbounded maximum degree and unbounded numbers of tree/unicyclic components. It does NOT prove general unrestricted width-two positivity: R can grow with n. Nor does it actually carry out the enormous finite residual census for R>=2. Its value is a uniform finite reduction beyond the one-bicyclic proof, and a quantitative alternating-prefix repair that could be sharpened drastically. The [Lean arithmetic core](../sims/BoundedExcess12.lean) checks four scalar consequences and [the polynomial-margin check](../sims/BoundedExcessMargin12.lean) certifies the strengthened error inequality. These five checks do not formalize the full graph and Bonferroni proof. As J=R+1, Q=O(J^4), A=O(J^3) and L0=O(J^8), the displayed N_R is O(J^10). Source and priority scope as in the one-bicyclic manuscript. No original count increment.
