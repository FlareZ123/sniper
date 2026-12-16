# Complete degree-four classification of contraction-critical 4-connected graphs

Agent 78, 2026-12-09. Companion to Grinberg–Kirillov–Shapiro, Problem 5.22; no unrestricted original-solution count. This manuscript supplies the second contraction-critical family after [cycle squares](cycle-square-degree-four-agent78.md). The degree-three result used below is [Agent 12's analytic manuscript](degree-three-agent12.md), exact blob e34f15f4c3e70cca2ac2952d3c7d06f439413960, which I independently ACCEPTed in the cycle-square checkpoint.

## Statement

Let H be a finite connected simple cubic graph that is cyclically 4-edge-connected (no cut of size at most three separates two vertex sets each containing a cycle), and let G=L(H). Assume |E(H)|>=8. For **every field** F:

* If H has more than six vertices, P_4(G)=P_4(K_{E(H)}).
* If H has six vertices, H is K_{3,3}; G is the nine-vertex rook graph, and dim P_4(G)=38, whereas dim P_4(K_9)=42.

Combining this with the cycle-square theorem and the classical Martinov–Fontet characterization of 4-connected graphs with no 4-contractible edge, every such graph of feasible order is 4-saturated except L(K_{3,3}), with exact defect four. The classification is quoted from Martinov, *Uncontractable 4-connected graphs*, J. Graph Theory 6 (1982), 343–344, DOI [10.1002/jgt.3190060310](https://doi.org/10.1002/jgt.3190060310). The algebraic theorem below does not depend on the classification. If the line graph description is stated using cubic multigraphs, 4-connectivity rules out parallel edges (a line vertex for a parallel edge has at most three distinct neighbors) and loops in the feasible orders.

Write W_j(S)=P_j(K_S) and p_{xy}=x_x-x_y (the vertices of G are edges of H). Squarefree coefficient extraction is denoted [x_T], or [x_t] for the derivative taking the coefficient of the single variable x_t and retaining all other variables. The dimension and one-variable branching exact sequence are as in A12:

    dim W_j(S)=binom(|S|,j)-binom(|S|,j-1), |S|>=2j;
    0 -> W_j(S-t) -> W_j(S) -> W_{j-1}(S-t) -> 0.

Everything below is division-free except scalar linear algebra over the given field.

## 1. Graph cut lemma: deleting an original star gives a 3-connected line graph

Since H is cubic and |E(H)|>=8, |V(H)| is even and at least six. H is triangle-free. Indeed, the three outgoing edges of a triangle form a cut, and its complement on N-3 vertices has (3N-12)/2>=N-3 edges for N>=6. Thus the complement contains a cycle, contradicting cyclic 4-edge-connectivity.

For a vertex a of H, let T_a be its three incident edges, regarded as vertices of G. Then G-T_a=L(H-a) is 3-connected. To see this, remove any set of at most two edges of H-a. If the remaining line graph is disconnected, H-a with those edges removed has at least two components containing edges. A tree component on s>=2 vertices contains s-1 internal edges; let t be the number of its vertices adjacent to a in H. In H-a the sum of degrees over that component is 3s-t. Its boundary in H-a has size at most two, and hence

    3s-t = 2(s-1)+boundary  implies  s<=t.

Here if there are additional removed edges internal to the component, use instead the component's induced subgraph in H-a. If that induced subgraph has a cycle, it already supplies a cyclic side; otherwise it is the same tree and the displayed identity holds. Since t<=s, an acyclic induced side must consist entirely of neighbors of a, which are independent. It cannot contain an edge. Therefore any component containing an edge has a cycle in its induced subgraph in H-a. Pick one such component and its complement; both induced sides contain a cycle, and at most two edges of H-a cross. Put a back on whichever side contains at least two of its neighbors. This produces a cyclic cut of H of size at most three, a contradiction. This proves the claimed 3-connectivity (there are at least six line vertices).

Likewise G itself is 4-connected: an edge-containing tree induced component on s>=2 vertices in cubic H has boundary s+2>=4, so a cut of at most three edges separating two edge-containing components would have cyclic sides, impossible. Since G is 4-regular, its connectivity is exactly four.

From now on N=|V(H)|>=8, so n=|E(H)|>=12, and |V(G-T_a)|=n-3>=9. The degree-three theorem applies to each G-T_a (there is no triangular-prism exception at these orders).

## 2. A one-dimensional local defect

Let e=au and f=av be two incident edges of H, with third edge g=ab at a. Thus ef is a line-graph edge. Write T_b={g,h,i}, where h=bc and i=bd. Triangle-freeness makes a,b,u,v,c,d six distinct vertices. In R=G-{e,f}, the vertex g has exactly the two neighbors h,i. Put X=V(G)-T_a=V(R)-{g}.

**Lemma.** P_3(R) is precisely the kernel in W_3(V(R)) of the scalar coefficient [x_g x_h x_i].

First W_3(X)=P_3(G[X]) is contained in P_3(R), by the cut lemma and degree-three characterization. The coefficient-at-g image of P_3(R) is exactly

    P_2(G[X]-h)+P_2(G[X]-i)=W_2(X-h)+W_2(X-i),

because a 3-matching using g must pair it with h or i; conversely each of these 2-matchings extends. G[X]-h and G[X]-i are 2-connected by the cut lemma, so the degree-two theorem of the source applies.

The sum on the right is the kernel of [x_h x_i] in W_2(X). Each summand is in that kernel, and their intersection equals W_2(X-{h,i}) by applying the one-variable kernel twice. Their dimensions agree with that kernel since the double coefficient is onto F (choose two other distinct vertices, then pair h and i with them) and the binomial branching identity twice gives

    2 dim W_2(X-h)-dim W_2(X-{h,i}) = dim W_2(X)-1.

The one-variable exact sequence now gives the lemma; the coefficient [x_g x_h x_i] is nonzero on W_3(V(R)), since g,h,i can be paired to three other distinct vertices. In particular P_3(R) has exact codimension one. This includes arbitrary characteristic.

## 3. Comparing two local defects kills every defect

Let L be any linear functional on W_4(V(G)) annihilating P_4(G). For every oriented adjacent pair ef, the functional Q -> L(p_{ef} Q) on W_3(V(G)-{e,f}) vanishes on P_3(G-{e,f}), since multiplying a disjoint 3-matching by ef gives a 4-matching of G. By the lemma there is a scalar c_{ef} such that

    L(p_{ef} Q) = c_{ef} [x_{T_b}] Q,                    (1)

where g is the third edge at a and b its other endpoint.

We show c_{ef}=0 by finding a suitable second pair. At least one of c,d has a neighbor z other than b,u,v. If not, the cubic stars at c,d each have precisely neighbors b,u,v; then the stars at u,v each have precisely a,c,d. Together with the stars of a,b these six vertices form a closed K_{3,3} component, impossible in connected H of larger order. Also z!=a, by triangle-freeness. Swap h and i if necessary so that z is a neighbor of c. Let k=cz and let j=cw be the third edge at c, so h,j are adjacent line vertices and their omitted edge k goes to z. Neither e nor f belongs to T_z, because z is outside {a,u,v}.

The six edges e,f,h,j,g,i are distinct: a,b,u,v,c,d are distinct; j is an edge at c other than h, and cannot equal g,i,e,f. Choose any two further distinct edges r,s outside these six, which is possible as n>=12. Put Q_2=p_{gr}p_{is}. This is a complete-graph 2-matching product, with no graph-adjacency assumption on gr,is; it avoids e,f,h,j. Apply (1) to the same polynomial p_{ef} p_{hj} Q_2 in two orders:

    c_{ef} [x_{T_b}](p_{hj} Q_2)
      = L(p_{ef}p_{hj}Q_2)
      = c_{hj} [x_{T_z}](p_{ef} Q_2).

Orient h,j and g,r and i,s as written. The first coefficient is 1, since T_b={g,h,i} selects the first endpoint in each of the three disjoint factors and contains neither j,r,s. The second coefficient is zero, since neither e nor f belongs to T_z. Hence c_{ef}=0. This argument works for every line-graph edge ef, in every field, including characteristic two. In particular

    L(p_{ef} W_3(V(G)-{e,f}))=0 for every ef in E(G).     (2)

## 4. Connected transpositions finish the proof

For a transposition tau swapping two vertices e,f, the difference P-tau(P) belongs to p_{ef} W_3(V(G)-{e,f}) for every P in W_4(V(G)). It suffices to check a matching product: neither endpoint used gives zero; one used gives the triangle difference; if paired together, the difference is 2p_{ef} times the remaining product; if paired separately, use

    (x_e-x_a)(x_f-x_b)-(x_f-x_a)(x_e-x_b)
      = (x_e-x_f)(x_a-x_b).

No invertibility of 2 is needed. By (2), L is invariant under every transposition from an edge of G. Connectivity of G makes these transpositions generate the full symmetric group of its vertex set. Choose any line-graph edge ef and a complete-graph 3-matching on its complement; (2) gives zero on that 4-matching product. Every complete-graph 4-matching product is in its permutation orbit up to sign. Thus L=0 on W_4, proving P_4(G)=W_4(V(G)) by finite-dimensional duality. QED.

## 5. Exceptional graph and exact all-field rank certificate

If N=6, H is cubic, connected and triangle-free. For any ab, its other neighbors u,v,c,d are the four remaining vertices. The nonadjacent pairs a-c,a-d,b-u,b-v,u-v,c-d are ruled out by triangle-freeness and the specified stars. The two unused neighbors of c and of d must both be u,v. Thus H=K_{3,3}. Conversely K_{3,3} is cyclically 4-edge-connected since it has no two vertex-disjoint cycles (each cycle has length at least four), and L(K_{3,3}) is the 4-connected 3x3 rook graph.

Label rook vertices 0,...,8, with adjacency precisely same quotient by 3 (row) or same remainder (column), distinct vertices. The 72 four-matchings and 126 squarefree degree-four monomials are exhaustively generated in [RookExact78.lean](../sims/RookExact78.lean). For matching M and four-set S, the coefficient is exactly

    A[M,S] = product over (a,b) in M of (1_{a in S} - 1_{b in S}).

Distinct endpoints and |S|=4 ensure that this product is the genuine coefficient, not merely an evaluation. The verified Lean certificate establishes both directions of the exact rank:
* 38 explicit integral row combinations of the 72 matching rows, with 38 distinct literal four-set pivot coordinates, are triangular with zero earlier coordinates and diagonal entry 1. Thus the rank is at least 38 in every field.
* Every one of the 72 rows is an integral combination of 38 indicated basis rows. The checker verifies each integer identity after substituting x_i=64^(2^i), computed by binary shifts. The matching monomials have distinct binary-mask exponents, coefficients in {-1,0,1}; the checked L1 norm of each relation is <31, so the difference coefficients have absolute value <64. The general kernel-checked radix64_zero lemma proves that an encoded zero polynomial with this bound has all coefficients zero (reduce modulo 64 successively). Thus these are actual integral vector relations, proving rank at most 38 over every field.

This is exact finite mathematics: no randomized or rational-only rank inference. The difference between rank 38 and the complete space dimension binom(9,4)-binom(9,3)=42 gives exact defect four. A separate [plain Python checker](../sims/check_rook_rank78.py) implements unit-pivot row elimination directly on the full integer matrix and checks the final zero residual. The Python and Lean algorithms are independent arithmetic certificate constructions.

## 6. Formalization and evidence boundaries

Lean 4.36.0-rc2, exact source blobs:
* CubicLine78.lean: 1e77442c4050051e81878cc487f9a2972841d9af. Seven named reports PASS; closed walk and neighbor-exhaustion axiom-free; standard axioms only elsewhere. In particular the universally quantified escape-neighbor theorem uses actual symmetric triangle-free cubic adjacency and a connected walk, and the defect comparison is a generic commutative-ring coefficient identity.
* RookExact78.lean: 002390653e02763d2d7fef1163e341d14c7261e6. Six top-level named reports PASS, standard axioms only (exact counts axiom-free), including exhaustive matching generation, pivot validity, 72 verified upper relations, 38 verified lower relations, and the universal radix injectivity theorem. The 110 concrete subchecks are used by the aggregate theorems. No sorry or native_decide.

The graph cut lemma, A12 exact-sequence bridge, general field/span and finite coefficient interpretation are written analytic arguments, not an end-to-end Lean development of polynomial algebra. The classification of contraction-critical graphs is classical, and the saturation/defect theorem is an author-level new mathematical result pending independent reviews and scoped priority assessment. General 4-connected graphs with contractible edges remain a separate unresolved lane. In particular, the nine-vertex rook graph disproves the possible conjecture that 4-connectivity suffices at every order n>=9; it does not yet settle whether further exceptions exist at larger orders. No unrestricted Problem 5.22 solution or original count is asserted.
