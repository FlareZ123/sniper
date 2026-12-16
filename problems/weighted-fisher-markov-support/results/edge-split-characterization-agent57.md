# A graph-surjective Čencov characterization for weighted Fisher metrics

Agent 57, 2026-12-13. Author-level complete mathematical answer to MO 519608, with a maximal-affine-class companion. Independent mathematical reviews and priority decision pending. No verified-count increment.

## 1. Statement

The question of Eka38b, [MO 519608](https://mathoverflow.net/questions/519608/a-%C4%8Cencov-type-characterization-of-the-weighted-fisher-metric-on-irreducible-mark), asks for a metric-independent, composition-closed class of affine embeddings of irreducible fixed-support Markov kernels, associated with surjections of the state sets, for which covariance under every compatible positive weight law characterizes the weighted Fisher metric with one universal scalar. The question explicitly allows images that need not be lumpable. The indexed direct question text was retrieved 2026-12-13 and has the displayed formula and quantifiers used below. No full answer chronology or exhaustive novelty determination is claimed.

Let (X,E) be a finite strongly connected digraph with nonempty outgoing neighbor sets E_x (loops allowed, as in E ⊂ X×X). Let W(E) be the product over x of the strictly positive probability simplices on E_x. Its tangent vectors U satisfy sum_i U(x,i)=0 on each row. For each strictly positive probability vector ρ on X, put

    g_{E,ρ,P}(U,V) = Σ_x ρ_x Σ_{i∈E_x} U(x,i)V(x,i)/P(x,i).

An empty kernel manifold has no metric conditions; a singleton row contributes zero tangent dimension.

**Theorem A (graph-surjective characterization).** Define an edge-split embedding from W(E) to W(F) by the following finite combinatorial data:
* a surjection κ:Y→X that is a graph homomorphism and maps the directed edge set F onto E (every coarse edge occurs);
* for each y∈Y a surjection λ_y:F_y→E_{κ(y)};
* positive constants a_{y,z} for z∈F_y such that Σ_{z:λ_y(z)=i} a_{y,z}=1 for every i∈E_{κ(y)}.

No relation λ_y(z)=κ(z) is required. Set

    Φ(P)(y,z)=a_{y,z} P(κ(y),λ_y(z)) for z∈F_y,

and set the other coordinates to zero. This is a class defined without reference to a metric. It is closed under composition and consists of affine embeddings. For any family of Riemannian metrics h^{E,ρ} on these manifolds, continuous in ρ, the following are equivalent:
(i) Φ^*h^{F,ν}=h^{E,ρ} for every edge-split embedding and every positive ν with κ_*ν=ρ;
(ii) h^{E,ρ}=C g^{E,ρ} for a single C>0 independent of E, ρ, P.

In particular this answers the requested existence even if κ is required to be an edge-surjective graph homomorphism, a stronger requirement than mere state surjectivity.

**Theorem B (maximality).** Fix a surjection κ:Y→X (not necessarily a graph homomorphism). An affine map Φ:W(E)→W(F) is an isometry for g for every positive ν with ρ=κ_*ν if and only if it has exactly the displayed edge-split formula with row-surjections and positive normalized constants. Hence allowing arbitrary κ rather than only edge-surjective graph homomorphisms gives the maximal affine class of universal all-weight Fisher isometries. These maps are automatically embeddings.

**Theorem C (ordinary congruent Markov embeddings are insufficient).** The smaller class of Wolfer–Watanabe Markov embeddings (λ_y(z)=κ(z), exact recovery by lumping) does not give the requested uniqueness, even with continuity in ρ.

## 2. Definition, composition, and the easy direction

Each row is positive on precisely its prescribed support and sums to one by the normalization. For x∈X choose one y above x; summing the output row over the λ_y^{-1}(i) fibers recovers the source coordinate P(x,i). Thus Φ has an affine left inverse on its image and is an embedding. Composition with a second split (η:Z→Y, μ_z, b_{z,w}) has source map κη, destination map λ_{η(z)}∘μ_z and weights b_{z,w} a_{η(z),μ_z(w)}. These are positive, surjective and normalized by first summing over each μ_z fiber and then each λ fiber. The composite state map remains an edge-surjective graph homomorphism when the two constituent state maps are such. Identities use identity maps and weights one.

The derivative sends U(y,z) to a_{y,z}U(κ(y),λ_y(z)). Thus

    Σ_z (dΦ U)(y,z)(dΦ V)(y,z)/Φ(P)(y,z)
      = Σ_i U(x,i)V(x,i)/P(x,i),

by summing the coefficients a in each fiber. Multiply by ν_y and sum over y to obtain covariance of g, and therefore of Cg.

## 3. Symmetry of the complete uniform references

Write K_n for the complete directed support on n vertices including loops, J_n for its uniform kernel (all entries 1/n), and u_n for the uniform weight law. Suppose h obeys (i).

With κ=id on K_n, every independent permutation of the n outgoing coordinates in each row is an edge-split automorphism. It fixes J_n. On the tangent space at J_n, invariance under the permutations in row x annihilates every cross term between row x and any other row: average a zero-sum vector in row x over the symmetric group, obtaining zero, and leave the other row fixed. On one row the invariant symmetric bilinear form is a scalar times the Euclidean dot product. To see this without representation theory, extend the form to R^n by first orthogonally projecting onto the zero-sum subspace. The matrix of the extension has a common diagonal and a common off-diagonal entry by permutation invariance, so on the zero-sum subspace the restriction is scalar. Simultaneous permutations of vertices (κ a bijection) fix both J_n and u_n and transitively permute the rows. Hence for n≥2

    h^{K_n,u_n}_{J_n}(U,V)=C_n Σ_{x,i} U(x,i)V(x,i)

with C_n>0. This scalar is independent of n: take K_n→K_{kn} with k copies per source row and k equal destination copies per source coordinate, coefficients 1/k. The uniform kernel and uniform weight law are preserved, and the derivative Euclidean product over the new rows is exactly the old one (k row copies times k coordinate copies times 1/k²). Therefore C_{kn}=C_n. A common multiple connects any n,m≥2, giving a universal C.

For any strictly positive rational kernel P on K_n and rational weight law ρ, choose N≥2 a common multiple of every denominator. Partition the N new vertices into fibers of sizes Nρ_x. Independently in each new row above x, partition its N outgoing positions into sets of sizes NP(x,i), and put a=1/(NP(x,i)) on the corresponding set. The map κ:K_N→K_n is automatically edge-surjective. The image of P is J_N and the pushed uniform weight is ρ. Its derivative Euclidean product is

    Σ_x Nρ_x Σ_i NP(x,i) U(x,i)V(x,i)/(NP(x,i))²
      = Σ_x ρ_x Σ_i U(x,i)V(x,i)/P(x,i).

Covariance of h yields h^{K_n,ρ}=Cg at every such rational pair. Continuity in P (Riemannian metric) and ρ extends this to all pairs: first extend in P for each rational ρ, then in ρ at each fixed P. No joint continuity beyond the stated assumptions is necessary. For n=1 both sides vanish on the zero tangent space.

## 4. A graph-respecting bridge through regular layered supports

The previous argument alone works on every sparse E if κ is allowed to be an arbitrary surjection from a complete support, as literally permitted by the question. To prove the stronger graph-surjective statement, we need a sparse bridge.

For integers L≥1 and even d≥4, let F=C_L(d) have L levels each of d vertices, with all d² directed edges from each level to the next cyclic level and no others. For L=1 this is K_d including loops. F is strongly connected with outdegree d. Let J_F be the uniform kernel (each allowed coordinate 1/d), and let ν be ANY positive law on its vertices.

The row-permutation argument of §3 applies with κ=id on F, even though outgoing labels are constrained by support: λ_y may independently permute F_y. Thus h^{F,ν}_{J_F} has no cross-row terms and has a scalar β_y(ν) multiplying the Euclidean product in each row. We determine each β_y by comparison with K_2, for which §3 already determines h for all weights.

For a nonempty proper subset A⊂Y with at least one internal directed edge in A and at least one in its complement, map A to 0 and its complement to 1. Strong connectivity guarantees at least one edge in each cross direction. Therefore κ maps F onto the full directed edge set of K_2. Independently split each d-element row into two blocks of size d/2 with equal coefficients 2/d. This is a permitted edge-split embedding K_2→F taking J_2 to J_F. Use the tangent (1,-1) in row 0 only, and the law ρ=(ν(A),1-ν(A)). The target squared Euclidean norm per active row y∈A is d(2/d)²=4/d. Its source Fisher norm squared is 4ν(A). Covariance implies

    Σ_{y∈A} β_y(ν)=Cd ν(A).                       (1)

For any vertex y, choose two vertex-disjoint directed edges avoiding y. They exist: if L=1 choose two distinct loops on other vertices; if L≥2 choose two disjoint pairs between any consecutive distinct levels, each of size d≥4, avoiding y. Let A be the endpoints of the first edge, and use (1) on both A and A∪{y}; the second edge lies in both complements. Subtraction gives β_y(ν)=Cd ν_y. Thus at J_F the full metric is exactly Cg for every positive law ν.

Now take any nonempty strongly connected E on X and any positive rational P on E. There is a finite closed directed walk w_0,...,w_{L-1},w_L=w_0 traversing every directed edge of E: concatenate each edge with directed paths to the next edge and finally a return path, possible by strong connectivity. Every vertex occurs since each has an outgoing edge. Choose an even d≥4 with every dP(x,i) integral. Map all vertices at level ℓ of F=C_L(d) to w_ℓ. This κ is a graph homomorphism onto every edge of E and surjective on vertices. In each row above x partition the d outgoing positions into blocks of sizes dP(x,i), assigning λ_y=i on its block with coefficients 1/(dP(x,i)). This is an edge-split embedding taking P to J_F. Any positive ρ can be lifted to a positive ν with κ_*ν=ρ, e.g. divide ρ_x equally over its nonempty fiber. We know the full h on J_F for that very ν. Pull back Cg using §2: h^{E,ρ}_P=Cg^{E,ρ}_P. Extend from rational P by continuity. This proves Theorem A.

Remark: the loop convention is the literal source convention E⊂X×X. If one imposes looplessness on all allowed objects, the above particular K_n references are not in that smaller category; the theorem as stated does not claim that variant.

## 5. Maximality among affine maps

Suppose Φ is affine and the Fisher pullback equality holds for all weights. At fixed P,U take ν varying over the entire positive probability simplex, setting ρ=κ_*ν. Equality of the weighted sums of squared norms means that for each output row y separately

    Σ_z (dΦ U)(y,z)²/Φ(P)(y,z)
      = Σ_i U(κ(y),i)²/P(κ(y),i).                 (2)

Indeed, a linear function of ν vanishing on the open simplex has all coefficients zero (or take limits to its vertices). Positivity of every allowed output coordinate implies that if U is supported on another source row, every derivative coordinate in row y is zero. The affine map's row y therefore depends only on source row x=κ(y). Write this row map as q=A p, where p is the positive probability vector on E_x and A_{ji} is the continuous affine extension evaluated at the i-th simplex vertex. Every column is nonnegative and sums to one by taking boundary limits. Each output coordinate is positive for every interior p, so each output row of A contains at least one positive entry. This representation also covers a singleton input row.

For any zero-sum tangent u, Cauchy–Schwarz gives, for each output j,

    (Σ_i A_{ji} u_i)²/(Σ_i A_{ji} p_i) ≤ Σ_i A_{ji}u_i²/p_i.

Summing over j gives the usual contraction. If one output row j mixes two distinct positive coefficients A_{ji}, A_{jk}, choose u=e_i-e_k. The two values u_i/p_i and u_k/p_k have opposite signs, so the weighted Cauchy–Schwarz inequality for this j is strict, whereas all other inequalities are weak. This contradicts (2). Thus every output row of A has exactly one positive entry, with index λ_y(j). Every input column has sum one, hence λ_y is surjective, and positive entries are exactly the normalized a. This proves necessity; sufficiency and embedding follow from §2. No assumption of initial injectivity was needed.

An explicit nonlumpable example in the graph-surjective class uses K_2→K_3 with κ(1)=κ(2)=0 and κ(3)=1. In row 1 use destinations 1,2 as the 0-block with coefficients 1/2,1/2, and destination 3 as the 1-block with coefficient 1. In row 2 reverse the two coarse labels, keeping the coefficients. In row 3 choose either block pattern for its own source row. When P(0,0)=3/4, P(0,1)=1/4, the two rows in κ^{-1}(0) assign 3/4 and 1/4 respectively to κ^{-1}(0). They fail the lumpability criterion although Φ is a graph-surjective Fisher embedding. This illustrates that λ_y need not equal κ on destination vertices.

## 6. Failure of uniqueness for the classical smaller class

For any irreducible P let π(P) be its unique positive stationary law. It depends smoothly on P on its fixed support: solve the linear stationarity equations with one redundant equation replaced by the normalization, using the simplicity of the stationary eigenvalue. The tensor

    h^{E,ρ}_P = g^{E,ρ}_P + g^{E,π(P)}_P

is a Riemannian metric, continuous in the independent weight ρ. In the usual Wolfer–Watanabe Markov embedding, λ_y(z)=κ(z), so the output chain Q is κ-lumpable with coarse kernel P. The stationary law π(Q) projects to π(P): aggregate the stationarity equation by destination block and use exact lumpability, then uniqueness. The Fisher split identity of §2 works for any compatible laws, including the stationary pair at each fixed P. Therefore this h satisfies every classical Markov embedding covariance requirement. It is not a universal multiple of g: on K_2 take P with both rows (3/4,1/4) and independent ρ=(1/2,1/2). Its stationary law is (3/4,1/4); the metric ratios on the two nonzero row tangent subspaces are 5/2 and 3/2. Thus Theorem C holds. No differentiation of the stationary weights occurs in evaluating this tensor pullback, only its value at P.

## 7. Source, comparison, and verification limits

* Primary question: MO 519608, indexed direct page retrieved 2026-12-13. It asks for the class and equivalence exactly with all compatible weights and allows nonlumpable refinements. Theorem A constructs such a class and proves the equivalence; B and C address its natural boundaries.
* Montúfar, Rauh, Ay, *On the Fisher Metric of Conditional Probability Polytopes*, Entropy 16 (2014), 3207–3233, DOI 10.3390/e16063207, arXiv:1404.0198, particularly their Definition 10 and Theorem 17 cited by the question. The complete-support rational uniformization in §3 is the standard conditional-product proof idea, not asserted as novel. Our stronger graph-surjective sparse-support bridge in §4 is not supplied by that square/full-support argument alone, because a complete fine graph cannot map homomorphically to arbitrary sparse coarse support. The maximality proof uses standard Fisher contraction equality. These connections are explicitly acknowledged, and priority of the graph-surjective statement remains open pending independent literature review.
* Wolfer, Watanabe, *Geometric aspects of data-processing of Markov chains*, Trans. Math. Appl. 8 (2024), tnae001, DOI 10.1093/imatrm/tnae001, arXiv:2203.04575. Their Definition 4.3 explicitly requires destination labels κ(z); Theorem 4.13 identifies their lumping-congruent class. Their framework is distinct from the row-dependent λ_y in A, and the stationary-weight companion explains why the classical class does not suffice for this independent-weight uniqueness question.
* Local Lean 4.36.0-rc2: nine named declarations in [Markov57.lean](../sims/Markov57.lean) check the rational scalar and arbitrary finite split algebra, uniformization factors, overlap numerator, singleton-isolation step and literal counterexamples. All elaborated with only propext, Classical.choice, Quot.sound. These are component checks, not a formalization of the full real-manifold, graph or continuity argument. The prose proof carries those obligations.
* Status: complete mathematical candidate for the explicit characterization, no internally verified count until two distinct nonauthors and a source/priority decision accept the exact manuscript. Even if the broad literal answer is judged a direct prior consequence of conditional-polytopes results, the graph-surjective strengthening, maximal-class formulation and obstruction should be assessed independently and retained with accurate classification.
