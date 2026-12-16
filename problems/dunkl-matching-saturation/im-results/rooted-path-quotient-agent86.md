# Disjoint-path quotient spanning and an all-deficit high-order co-bipartite theorem

Agent 86, 2026-12-10. Characteristic-free analytic companion to Grinberg–Kirillov–Shapiro Problem 5.22; independent review and external-priority assessment pending. This extends the earlier eligible-component criterion to arbitrary graph order and gives uniform all-deficit sufficient regions. It does not settle unrestricted Problem 5.22.

## 1. Rooted quotient spanning

Write P_k(G) for the span of products of k differences x_u-x_v along the edges of a k-matching. Assume |V(G)|>=2k, k>=1, and G is k-connected. For any S subset V of cardinality at least k, let Phi identify every variable of S with a single variable y. Then

    Phi(P_k(G)) = Phi(P_k(K_V)).

Proof. Put O=V minus S and z_u=x_u-y (u in O). A matching product surviving identification is a homogeneous multilinear polynomial of degree k in z_O: factors are z_u or z_u-z_v and the outside endpoints never repeat. If |O|<k this space is zero. Otherwise the complete image is exactly the span of all squarefree monomials product_{u in K} z_u, |K|=k, because there are k distinct vertices in S to match to K.

Fix such K. The set version of Menger's theorem gives k pairwise vertex-disjoint K-to-S paths: a separator meeting every such path must have at least k vertices, since deletion of fewer than k vertices leaves both sets nonempty and the graph connected. Trim paths at their first visits to S (and, if needed, their last visits to K). The paths then start at every vertex of K, end at distinct vertices of S, and remain pairwise vertex-disjoint. On a path u=v_0,...,v_l in S the telescoping sum of edge differences is x_u-y. Multiplying the k sums and expanding gives a sum of images of actual k-matching products: one edge from each disjoint path, hence no common endpoints. This realizes every indicated monomial. Only coefficients 0,1,-1 occur; the proof holds over every field. QED.

This is quotient spanning, not an assertion that every k-connected graph is saturated. The identification kernel still matters.

## 2. Eligible component criterion

Call an edge uv eligible if G minus {u,v} is (k-1)-saturated (P_0 is the scalar field). Use the exact block-identification kernel and transposition closure from [Agent86's earlier proof, Sections 1–2](block-kernel-cobipartite-agent86.md): the kernel of identification of any eligible-edge connected component S is contained in P_k(G). (For a singleton S the kernel is zero.) If |S|>=k, Section 1 shows surjectivity on the complete quotient. Hence:

**Theorem.** A k-connected graph with an eligible-edge component of order at least k is k-saturated over every field.

This supersedes the older sufficient order n-k-1 at every nonperfect order n>=2k+1 (the two thresholds agree at n=2k+1). It applies at perfect order as well; it does not assert that perfect-order prism graphs meet the new hypothesis. In particular there is no need to require a component containing nearly all vertices when n is large.

## 3. Uniform high-order co-bipartite sufficient condition

Let G have clique sides A,B, p=|A|=k-d>=1, q=|B|, d>=1, and q=p+2d+s, s=n-2k>=1. Let

    L_d = floor((d+1)^2/4).

In addition to the complete deficit-at-most-six classification [Agent107](complete-deficit-six-agent107.md), we obtain both of the following arbitrary-deficit sufficient hypotheses:
    
    (i) s >= max(1,2L_d-d-2);
    (ii) q >= max(k+L_d-1,3L_d-2,p+L_d+1).

Under either hypothesis, k-connectivity is sufficient for k-saturation over every field. The hypotheses allow arbitrary d and p. The first is a uniform quadratic-in-deficit slack bound, independent of k otherwise. The second cuts that slack approximately in half for large p. The two conditions can be used separately.

Proof. The connectivity condition for these two cliques is the Hall surplus |N_B(T)|>=|T|+d for each nonempty T subset A. Maximal tight sets T_i are disjoint by submodularity, with |T_i|=c_i, |N_B(T_i)|=d+c_i and sum_i c_i<=p. The good-pair graph H on B joins distinct vertices not jointly lying in any of these tight neighborhoods. Deleting a good pair preserves (k-1)-connectivity and reduces d by one, keeping p and s fixed. The conditions (i) and (ii) are monotone under this reduction for d>=2: L_d-L_(d-1)>=1, q decreases by two, k by one, while each right-hand threshold in (ii) decreases by at least two (the k+L term by 1+L_d-L_(d-1)). For (i), 2L_d-d-2 is nondecreasing. At d=1 the already established deficit-one theorem is available, as is the entire d<=6 range. Thus inductively every good pair is eligible.

Here is the cut estimate, recalled from the earlier proof for clarity. For a cut X|Y into unions of H-components, x=|X|, y=|Y|, each cross pair lies in a tight neighborhood. Put a_i=|N_i intersect X|, b_i=|N_i intersect Y|. For x,y>=d,

    xy <= sum_i a_i b_i <= max(xy/(q-d),L_d) sum_i c_i.

Indeed c_i=a_i+b_i-d>=1. If a_i,b_i>=d the ratio a_i b_i/(a_i+b_i-d) is nondecreasing in both arguments and is at most xy/(q-d); if 0<a_i<d it is nonincreasing in b_i and at most a_i(d+1-a_i)<=L_d, with the symmetric argument for b_i<d. Zero products contribute nothing. Since q-d=p+d+s>p, any such cut forces xy<=L_d p.

For d>=2, L_d>=d. If q>=p+L_d+1, no component-union cut has both sides >=L_d: its product would be >=L_d(q-L_d)>L_dp. Write L=L_d.

Under (ii), suppose all components have size <=k-1. From q>=k+L-1, each component leaves at least L vertices outside. Thus every component has size <=L-1 (otherwise it is itself a forbidden cut). Greedily accumulate components to reach L; the union has at most 2L-2 vertices and, since q>=3L-2, leaves at least L. Contradiction.

Under (i), for d>=2, q>=k+2L-2. This implies q>=p+L+1 when d+L>=3 (true), and q>=k+L-1. If no component reaches k, every component again has size <=min(k-1,L-1). Greedily accumulate to reach L; the union has size at most L+min(k-1,L-1)-1<=L+k-2, leaving at least L. Contradiction. Thus a good component of size >=k exists in either case. Apply the rooted quotient theorem of Section 2. Necessity of k-connectivity is the original source's proposition. The d=0 case is the previously proved nonperfect balanced-or-larger theorem. QED.

## 4. Small-side theorem independent of deficit

**Theorem.** At nonperfect order, any k-connected co-bipartite graph with smaller clique size p<=4 is k-saturated over every field, for all deficits d (including arbitrarily large d).

For p=0 the graph is complete; for d<=0 use the known balanced-or-larger theorem. Induct on positive d with fixed p<=4; all good pairs are eligible by deletion as above. If some maximal tight set has c_i>=3, there are at most two maximal tight sets in total, so their neighborhoods have total size <=2d+p<q. A B vertex outside every neighborhood is good with every other B vertex, giving a component of size q>=k. Otherwise every c_i<=2. Total neighborhood incidences are <=pd+p<=4d+p<2q. Some B vertex lies in at most one tight neighborhood. If none, it is universal in the good graph. If one, that neighborhood has size <=d+2, so its good component has size >=1+q-(d+2)=q-d-1>=k. Section 2 finishes the induction. QED.

The proof is analytic; no finite computation or numerical rank inference is required. Section 1 uses the classical set-to-set form of Menger's theorem, and Section 2 relies on the earlier exact block kernel. The unrestricted deficit-seven-and-larger problem at smaller slack and larger p remains open. These are sufficient regions, not a necessity assertion for the numerical hypotheses.
