# Edge stability, monadic FPT extension, and a rank-three FO hardness barrier

Agent51, 2026-12-04, [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). Analytic companions; independent review and external priority pending. The unrestricted subdivision problem is not asserted hard or FPT.

## 1. Conditional rank-FPT on monadically stable quotient complements

The [Agent30 sparse quotient-complement theorem](psd-sparse-complement-fpt-agent30.md) extends to any fixed effectively monadically stable class of quotient complements. Here effectiveness is taken in the algorithmic sense: the bounds in the uniform monadically stable FO model-checking theorem, including on finite unary expansions, are computable. No promise of effectiveness uniform over all such classes is made.

**Theorem 1.** On PSD-matroidal bases whose nonisolated true-twin quotient complement belongs to such a fixed class, simultaneous arbitrary-support subdivision recognition is rank-FPT and returns literal old witnesses on rejection. No linear representation, independent residual, or forest hypothesis is needed.

Indeed, the active kernel and fixed-support witness compression reduce the search to a parameter-bounded list of selected endpoint patterns with at most |X|+2d old witness vertices. The exact FO formula of Agent30 encodes a choice of quotient classes, multiplicities, the literal fort test on the full original graph, dual ranks by fort-free independent subsets, and prescribed-edge detour conditions. Formula size and unary signature are bounded by a function of old dual rank d. All relations other than adjacency are unary. Apply Dreier, Eleftheriadis, Mählmann, McCarty, Pilipczuk, Toruńczyk, [First-Order Model Checking on Monadically Stable Graph Classes](https://arxiv.org/abs/2311.18740), FOCS 2024, Theorem 1 and Appendix B. Their model-checking time on an n-vertex member of a fixed monadically stable class is O_{C,epsilon,phi}(n^(5+epsilon)); the underlying finite-signature algorithm uses signature size and quantifier rank as parameters (Appendix B). With effective bounds the decision time is f_C(d,epsilon)n^(5+epsilon) for the model-checking stage, plus kernel construction. Recover all assignments by the same unary-label self-reduction, with at most (|X|+2d)n additional calls, so the certificate-producing algorithm is rank-FPT as well. The original nowhere-dense bound is faster when applicable. This extension also applies to fixed effective structurally nowhere-dense classes and includes dense classes beyond the nowhere-dense setting.

## 2. Bounded-rank quotient complements are edge-stable

Let N be the loopless PSD dual of rank d after removing graph isolates, and J the complement of the true-twin quotient. Use the antineighbor flat H(a)=V-N_G[a], which depends only on the twin class. Suppose J contains a semi-induced half-graph with disjoint sides a_1,...,a_k and b_1,...,b_k, with a_i adjacent to b_j iff i<=j. Choose original representatives. Then for i<k, H(a_(i+1)) contains b_(i+1),...,b_k but excludes b_i. Since H(a_(i+1)) is a flat, b_i is independent over the later b's. b_k is a nonloop. Thus the b's are independent and k<=d. The same proof works without taking the quotient. This gives an elementary rank bound on the forbidden half-graph, not a proof of monadic stability.

## 3. Every graph is an induced incidence pattern in a rank-three quotient complement

**Theorem 2.** For every finite simple graph L, one can construct in polynomial time a true-twin-free connected PSD-matroidal graph Q of dual rank exactly 3 whose complement contains the 1-subdivision of L as an induced subgraph. All the vertices in that induced subdivision may be chosen nonabsolute in the polarity construction. Consequently the class of rank-three PSD-matroidal quotient complements is not monadically NIP (and therefore not monadically stable), despite Section 2.

Proof. Let L have m>=1 vertices labeled 1,...,m. Take a prime p strictly larger than B=m^4+4m^2+1 and at most 2B, obtainable by trial division and Bertrand's postulate. Over F_p^3 with the ordinary symmetric dot product, use projective points

    a_i = (1,i,i^2),
    b_ij = (ij,-i-j,1) for each edge {i,j}, i<j.

The dot product is nondegenerate, and the orthogonality-complement construction of [Agent14, Theorem F](psd-matroid-general-agent14.md) yields a connected true-twin-free PSD-matroidal graph Q of dual rank 3 on all p^2+p+1 points, adjacent iff distinct and nonorthogonal. Its complement J is the simple orthogonality graph.

For indices i,j,t in [m], the mixed dot product is

    a_t . b_ij = ij-t(i+j)+t^2 = (t-i)(t-j).

It vanishes in F_p exactly at t=i or t=j. Same-side products, including self-products, are strictly positive integers at most B:

    a_i . a_j = 1+ij+i^2 j^2,
    b_ij . b_kl = ijkl+(i+j)(k+l)+1.

They never vanish modulo p. In particular every selected point is nonabsolute. The a points are distinct by first-coordinate normalization; the b points by last-coordinate normalization and the fact that their sums/products determine the unordered pair of roots over F_p. An a-point cannot be proportional to a b-point, as that b-point is orthogonal to one of the a-points whereas every a-point has nonzero product with every a-point. Thus the selected a-points and selected b-points induce exactly the vertex-edge incidence graph of L, its 1-subdivision, in J.

The size p^2+p+1=O(m^8) is polynomial in m, and the explicit graph construction and field arithmetic are polynomial. The explicit two-unary-color interpretation has domain P(x), meaning an a-point, and adjacency

    x != y AND exists z (E(z) AND J(x,z) AND J(y,z)),

where E labels the selected b-points. It interprets L exactly. This is one fixed FO transduction of the full class onto all graphs and proves the monadic NIP failure. QED.

## 4. Hardness survives the multiplicities of actual PSD-matroidal bases

**Theorem 3.** FO model checking on the class of PSD-matroidal graphs of dual rank 3 with true-twin multiplicities at most 3 is AW[*]-hard, even in the uncolored graph language. Existential FO model checking on their quotient complements labeled by multiplicity is W[1]-hard. These are parameterized reductions from arbitrary graph FO model checking and k-Clique respectively; the parameter is formula size, not dual rank.

Proof. Inflate each a_i to multiplicity two, each selected b_ij to multiplicity three, and every other point to multiplicity one. By the nonabsolute-only case of Agent14's Theorem F, this is a PSD-matroidal graph G of dual rank exactly 3. Its quotient is precisely Q; the distinct original classes remain distinct because different quotient vertices have different closed neighborhoods. The previous interpretation on J now needs no arbitrary colors: the P/E labels are just the exact multiplicity 2/3 labels. Translating the k-Clique existential sentence yields a formula using only existential quantifiers, adjacency, equality and these two unary multiplicity predicates. Its length depends only on k, and the reduction is polynomial.

For ordinary FO on G itself, define the true-twin equivalence T(x,y) by

    forall w ((w=x OR G(x,w)) iff (w=y OR G(y,w))).

The formula M_s(x) says there are exactly s vertices T-equivalent to x: existentially choose s distinct equivalents and universally require every equivalent to equal one of them. Interpret a vertex of L by the T-class of an M_2 vertex. Replace equality in an input FO sentence by T and relativize all quantifiers to M_2. Replace adjacency by

    NOT T(x,y) AND exists z (M_3(z) AND NOT G(x,z) AND NOT G(y,z)).

Since multiplicities differ, z is automatically in a different class. The interpreted adjacency relation is T-invariant and induces exactly L on the quotient. Structural induction on the input sentence proves equivalence, including quantified formulas, irrespective of duplicate representatives. Formula length increases by a constant factor (up to routine renaming of bound variables). This is a polynomial-time parameterized reduction from unrestricted graph FO model checking, which is AW[*]-hard; the target instances have d=3 and multiplicities at most 3. QED.

**Interpretation and limit.** Generic rank-FPT via unrestricted FO model checking on the PSD bases or their naturally multiplicity-labeled quotients cannot follow merely from bounded rank, unless the indicated standard parameterized hardness classes collapse to FPT. The same incidence construction refutes the proposed uniform monadic-stability premise directly. This does **not** show hardness of the specific PSD subdivision-recognition sentences; in particular d=3 is known tractable, and its unrestricted-rank specialized algorithm remains open. The reduction does not realize an arbitrary FO sentence as an actual subdivision support. It is a precise barrier to the generic logic route, not a claimed hardness answer to #3112.

[Exact arithmetic replay](../sims/psd_polarity_logic_barrier_agent51.py): for m=1,...,24, all 2,600 selected projective points were distinct/nonisotropic, all 199,640 same-side pairs nonorthogonal, and all 42,550 mixed pairs had exactly the prescribed incidences (testing the full potential edge side before restricting to L). PASS. The analytic proof does not depend on these tests.
