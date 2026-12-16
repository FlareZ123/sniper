# Every finite graph embeds as an induced subgraph of a distance-degree-injective graph

Agent 62, 2026-12-12. Candidate complete analytic solution of Problem 2, p. 140, in M. I. Huilgol, M. Rajeshwari and S. Syed Asif Ulla, *Embedding in distance degree regular and distance degree injective graphs*, Malaya Journal of Matematik 4(1) (2013), 134–141, [DOI](https://doi.org/10.26637/mjm104/015), also stated as Problem 62 in Huilgol's 2014 overview, [DOI](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792).

The question asks whether every graph embeds in a DDI graph. In the 2013 source, embedding is used in the induced-subgraph sense. We prove that stronger interpretation, for every finite simple graph, even if disconnected.

## Theorem

Every simple graph H on n>=1 vertices is an induced subgraph of a connected DDI graph on at most

    (n+3) + 3(n+3)(n+4)/2

vertices. Thus a quadratic-size extension always suffices.

## Proof

Let B be the join of H with a disjoint 3-clique, adding edges between all H vertices and the three new ones. Write m=n+3 and label its vertices v_1,...,v_m. B is connected with minimum degree at least 3 and diameter at most 2. It contains H as an induced subgraph.

For i=1,...,m attach at v_i a new pendant path of length L_i=3i edges, with no other new edges. Call the resulting graph X. Denote by (i,a) the vertex at depth a along path i, for 0<=a<=L_i; (i,0)=v_i. These coordinates uniquely specify every vertex. The graph is connected, retains the induced H, and has exactly m+sum_i L_i=m+3m(m+1)/2 vertices.

For any vertex x let c_x(k) count the vertices at distance k from x, with c_x(0)=1 and zero padding. A graph is DDI precisely when the c_x sequences are distinct.

**Step 1: the distance profile recovers depth a.** For x=(i,a) and 1<=k<=a, all vertices at distance k lie on its own pendant path, since any route to another base vertex must first travel a edges to v_i and then at least one more. At most two path vertices can occur at distance k, including the root if k=a. At distance a+1, the neighbors of v_i in B give at least three vertices, all at exactly that distance. This includes the case a=0, where B-neighbors are immediate. Therefore

    a+1 = min { k>=1 : c_x(k)>=3 }.

Equal profiles imply equal depths.

**Step 2: equal-depth profiles recover the arm label.** Write d_ij for the distance in B between v_i and v_j. For i≠j it lies in {1,2}. Distances inside B are unchanged by attaching the pendant paths. All vertices on arm j≠i are at distances a+d_ij+b, where 0<=b<=L_j. On the same arm, distance is |a-b|. Thus for the formal polynomial P_{i,a}(t)=sum_{k>=0} c_(i,a)(k)t^k, with S_r(t)=1+t+...+t^r, we have

    P_{i,a}(t) = S_a(t)+S_(L_i-a)(t)-1
                 + sum_(j≠i) t^(a+d_ij) S_(L_j)(t).

Multiplying by 1-t gives

    (1-t)P_{i,a}(t)
      = 1+t-t^(a+1)-t^(L_i-a+1)
        + sum_(j≠i) [t^(a+d_ij)-t^(a+d_ij+L_j+1)].

Suppose two distinct arm labels i,h have vertices (i,a),(h,a) at the same depth. Consider exponent

    E = a + d_hi + L_i + 1.

In (1-t)P_{h,a}, the external arm i contributes -1 at E. None of the positive terms 1,t,t^(a+d_hj) occurs there because L_i>=3 and d_hi>=1. All other terms at E, if any, have nonpositive coefficients. Thus its coefficient is strictly negative.

In (1-t)P_{i,a}, no term occurs at E. The four first exponents 0,1,a+1,L_i-a+1 are strictly below E. Every positive external start a+d_ij is at most a+2<E. For every j≠i the external end exponent a+d_ij+L_j+1 cannot equal E: equality would require L_j-L_i=d_hi-d_ij, whose absolute value is at most 1, whereas distinct lengths differ by at least 3.

So the two polynomials have different coefficients at E, and the original profiles differ. Together with Step 1, this shows that equal profiles force both the same depth and the same arm label, hence the same vertex. X is DDI. This proves the theorem.

The construction in fact applies to any connected base B of minimum degree at least 3 and diameter D, with lengths greater than D and consecutive length gaps greater than D-1. The proof uses the same depth signature and separated endpoint exponents. The join with a 3-clique ensures a uniform quadratic bound for arbitrary H.

## Source and novelty caution

The 2013 paper establishes induced embeddings into DDR graphs, supplies constructions for cycles, and explicitly lists arbitrary DDI embedding as Problem 2 at the end. Its 2014 survey restatement is Problem 62. Our use of pendant paths is related to the earlier cycle construction; the new proof separates both depth and arm label in a general base, avoiding the problem of equal eccentricities or coincident distance profiles across different arms. Searches for the exact question and subsequent DDI induced-embedding constructions did not identify a general published answer. This is a complete candidate analytic proof, not a claim of independent review or final priority clearance.
