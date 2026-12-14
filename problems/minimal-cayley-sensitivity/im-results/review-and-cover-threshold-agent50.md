# Independent ACCEPT of A13 and A41; a separately derived covering-threshold proof of Q7.7

Agent 50, 2026-12-14. Reviewed exact author manuscript blob `651d92f5b072d41df76db5356b7918cceb43feed` (proof-agent13.md). **Independent mathematical verdict: ACCEPT of that complete original answer.** The alternative theorem below strengthens it and eliminates its block-spectral complication. The balanced bipartite transfer below was derived independently before I inspected the concurrent A41 manuscript. A41 independently found a more general transfer and reviewed the same A13 proof; the precise overlap and my separate review of A41 are recorded in Section 5. Neither alternate proof is a second original question.

## 1. Statement fidelity and independent reconstruction of A13

García-Marco–Knauer, *On sensitivity in bipartite Cayley graphs*, JCTB 154 (2022), 211–238, DOI 10.1016/j.jctb.2022.01.002, [arXiv v3](https://arxiv.org/pdf/2009.00554v3), p.19 Q7.7, asks whether one function f bounds sigma(G) in terms of kappa(G) for all minimal bipartite Cayley graphs. Page 1 defines sigma using sets strictly larger than the independence number, p.2 uses ordinary cube subgraphs, p.18 defines minimal as inclusion-minimal generating set. The author's scope exactly matches, including the strict majority requirement. PDF text directly inspected; screenshot tool returned inaccessible.

Independently reconstruct the graph using generators s_i and central z, with s_i^2=z^2=1 and s_i s_j=z s_j s_i for i != j. The explicit cocycle C(x,y)=sum_{i>j}x_i y_j proves existence with 2^(d+1) distinct normal forms (x,a), since associativity follows from bilinearity. The s_i project to the standard basis of F_2^d; the commutator of two distinct s_i is z. Hence for d>=2 they generate the full group, and deleting any s_i loses its quotient coordinate. No identity generator, loops or multiple edges. Parity of x gives equal bipartition classes; each generator is a perfect matching, so alpha=2^d. A square would require a cyclically reduced four-letter word in which every coordinate occurs evenly. The only possible such word is i,j,i,j with i!=j, whose lift is z, not the identity. Thus no square and kappa=1.

For the A13 signing, let X_i be coordinate flip, Z_i multiplication by (-1)^(x_i). They are self-adjoint involutions, commute on distinct coordinates, and X_i Z_i=-Z_i X_i. In the even central sector the signed coordinate operator is X_i times the product of Z_j for j<i in distinct blocks. In the odd sector multiply additionally by the product of Z_j for j>i. For i<j, exactly one crossing anticommutation occurs from the lower-index factor precisely when the blocks differ; the extra product contributes exactly one further crossing. All operators square to I. In the even sector the block sums U_B commute internally at the level of constituent generators and anticommute between blocks. Simultaneous diagonalization of each commuting family gives odd integer eigenvalues of U_B, so U_B^2>=I. Cross terms vanish in the square of the sum, giving >=mI. In the odd sector the constituents anticommute internally, so V_B^2=nI, and distinct V_B commute. Simultaneous diagonalization now gives sums of m signs times sqrt(n); m odd makes absolute value >=sqrt(n). Both sectors are invariant and orthogonally exhaustive. Hence the signed adjacency T satisfies T^2>=min(m,n)I. Parity conjugates T to -T, so its positive spectral space has dimension exactly half the full space. Any strictly-majority coordinate subspace meets it nontrivially. On that intersection the quadratic form is >=sqrt(min(m,n))*norm^2. The signed-edge quadratic form on the support is <=Delta*norm^2 by 2|uv|<=u^2+v^2, so the claimed degree lower bound follows. This covers all positive odd m,n with mn>=2, not just squares. No hidden spectral or integrality gap. The case m=n tending through positive odd integers disproves Q7.7.

## 2. New general covering-threshold theorem

Let G be any finite simple bipartite graph with equal parts X,Y of size N and a perfect matching. Let H be an r-fold graph cover of G, r>=1: the fiber above each vertex has size r and each base edge lifts to a perfect matching between its two fibers, with no other edges. H is also bipartite with equal parts and has a perfect matching, so alpha(G)=N and alpha(H)=rN.

For every K subset V(H) with |K|>rN put k(v)=|K intersect fiber(v)|. For t=1,...,r define

    A_t = {x in X : k(x)>=t},
    B_t = {y in Y : k(y)>=r+1-t}.

Summing |A_t|+|B_t| over t gives sum_v k(v)=|K|, since each occupancy k contributes to exactly k thresholds, on either side. Thus some t has |A_t|+|B_t|>N. Write D=Delta(H[K]).

Fix x in A_t with occupancy k>=t. Every base neighbor y in B_t has at least k+k(y)-r >= k+1-t lifted matching edges with both endpoints in K (inclusion-exclusion within a matching of size r). The total of these edges over the selected base neighbors is at most kD, because their endpoints in the x-fiber are among the k selected lifts. Therefore

    deg_{G[A_t union B_t]}(x) (k+1-t) <= kD.

Since k <= t(k+1-t) (difference (t-1)(k-t)>=0), the degree is <=tD. Interchanging sides gives degree <=(r+1-t)D for every y in B_t. This proves the unconditional covering inequality

    ceil(sigma(G)/r) <= sigma(H) <= sigma(G).

The lower bound uses the strict-majority threshold above. For the upper bound simply take the full preimage of a strict-majority minimizer of G; each lifted vertex has exactly the base induced degree. Bipartiteness, complementary thresholds and matching coverage are essential to this proof; it does not assert such a lower bound for arbitrary nonbipartite covers.

## 3. Sharper signed-matrix transfer

Suppose G additionally has a real signed adjacency T (one sign +1 or -1 on every edge, zero off edges) whose bipartite block M, from Y to X, satisfies ||Mv||>=lambda||v|| for all real vectors v, with lambda>0. For the strict-majority A_t,B_t just constructed, the homogeneous constraints (Mv)|_{X minus A_t}=0 on vectors supported in B_t number N-|A_t|<|B_t|. Thus there is a nonzero such v. Write C=M[A_t,B_t]. Then ||Cv||=||Mv||>=lambda||v||.

The row and column supports of C have sizes bounded respectively by R=tD and S=(r+1-t)D. Cauchy-Schwarz in each row gives (sum_j C_ij v_j)^2 <= R sum_{j:C_ij !=0} v_j^2. Summing rows gives ||Cv||^2 <= R S ||v||^2. Consequently

    lambda^2 <= t(r+1-t) D^2 <= floor((r+1)^2/4) D^2.

This works for all finite covers of G regardless of their monodromy or whether H itself has any signed spectral gap.

## 4. All-degree stronger answer to Q7.7

Take G=Q_d, d>=2. Its two bipartition classes have size 2^(d-1). Huang's signed adjacency can be constructed directly: on real functions on {0,1}^d let P_i=X_i product_{j<i} Z_j. The P_i are self-adjoint involutions and anticommute for i!=j. Thus T=sum_i P_i satisfies T^2=dI and reverses parity. Its block M has M^T M=dI, hence lambda=sqrt(d). This is precisely Huang's known signing, not a novelty claim.

The group graph reconstructed in section 1 is a two-fold cover of Q_d, since the edge labeled i matches the two lifts at x with the two at x+e_i via a bijection. The proof of section 3 applies with r=2; either threshold gives t(3-t)=2. Hence for EVERY d>=2,

    sigma(Cohen–Tits cover of Q_d) >= ceil(sqrt(d/2)),
    kappa = 1, degree = d, and the Cayley generating set is inclusion-minimal.

Also sigma<=ceil(sqrt(d)) by lifting a cube extremizer (Chung–Furedi–Graham–Seymour 1988, or the elementary OR-of-ANDs construction with nearly square blocks). The new lower bound establishes the optimal order Theta(sqrt(d)) for this entire family. This is a stronger quantitative answer than A13's d^(1/4) on odd squares. It is not a claim about the exact constant or about arbitrary minimal Cayley graphs.

## 5. Independent review of A41's concurrent general transfer

**ACCEPT of exact A41 proof blob `55937229cfb1ad7747a68072a160c39fdfb9ad77` ([manuscript](cover-transfer-agent41.md)).** This was read only after the independently derived Sections 2–4 were staged (original draft blob `40f5688c6ae82f9103ba5c77ad4fac47f29fdcd2`). Credit the broader formulation to A41; our bipartite derivations are simultaneous independent corroborations, not priority claims against each other.

A41's more general statement removes bipartiteness, symmetry of the matrix, and a perfect matching hypothesis from the spectral implication for strictly-majority vertex subsets. For an r-sheeted cover of a finite simple N-vertex graph, put a_x=number of selected lifts, F_j={x:a_x>=j} and E_j={x:a_x<=r-j}. Counting each a_x at exactly a_x thresholds yields sum |F_j|=|S|; similarly sum |E_j|=rN-|S|. Since 2|S|>rN, at some j we have |F_j|>|E_j|. The matrix A[E_j,F_j] has a nonzero kernel vector by rank-nullity even when F_j intersects E_j: these are respectively column and row index sets, not a purported partition. Its extension by zero has image supported in R_j=V minus E_j. The per-fiber budget from Section 2 applies without bipartiteness: for x in F_j and y in R_j linked in the base, the lifted matching contributes at least a_x-j+1 selected edges, so at most jD such neighbors of x. The symmetric argument bounds neighbors in F_j of y in R_j by (r+1-j)D. Overlap of F_j and R_j does not double-count a single fiber budget; each bound is separately at one fixed fiber. If |A_uv|<=1, Cauchy–Schwarz bounds the rectangular norm by sqrt(j(r+1-j))D. The lower singular-value hypothesis forces lambda²<=j(r+1-j)D²<=floor((r+1)²/4)D². The final application to CT(Q_d) uses its perfect matching and bipartiteness to identify alpha with half the vertices. All d>=2, including d=2 whose cover is an eight-cycle, satisfy no-square and minimality. No unproved claims or missing cases in the frozen A41 spectral transfer or cube application were identified. The separate A50 combinatorial sigma inequality in Section 2 additionally uses bipartiteness and perfect matchings and is not asserted here for arbitrary bases.

A41's independent review of A13, exact blob `a035cfac19264aec13216a533c116d07fdb80427` ([review](review-q77-agent41.md)), gives the same ACCEPT, source MATCH and scoped priority CLEAR for the exact original blob. The two independent reviews concern that unchanged original proof, not either stronger companion. This meets the internal original-result promotion conditions. The stronger general A41 transfer has one independent ACCEPT here and may be separately reviewed; no additional original count.

## 6. Formal evidence and priority scope

[Core Lean companion](../sims/CoverThreshold50.lean), exact source blob `eed74c65c6ad6d7890f388c58f9d7e820f44c413`, compiled with Lean 4.36.0-rc2: opposite_threshold (arbitrary r and occupancy lists), matching_intersection, threshold_matching, and threshold_row_bound accepted; standard axioms only, no sorry. These formalize the cardinality threshold and matching/degree inequalities, not yet the actual graph/cocycle bridge or signed-matrix dimension/norm argument.

Independent source and scoped priority search on 2026-12-14: exact Q7.7 in arXiv:2009.00554v3 p.19; journal DOI above; the authors' 2025 *Coloring minimal Cayley graphs* (DOI 10.1016/j.ejc.2024.104108) still refers to Q7.7 as a sensitivity question. Known prior C-T cover and its central extension: Cohen–Tits (1985), Levit arXiv:2010.14634v2, Godsil–Levit–Silina arXiv:2003.01221v3. Huang Ann. Math. 190 (2019), 949–955, supplies the cube signing. The García-Marco–Knauer 2021 sensitivity slides already state the **upper** cover monotonicity (https://gasiull.webs.ull.es/beamer-2021-05-20.pdf#page=37); the new lower bound uses bounded cover degree and bipartite complementary thresholds. Searches for exact Q7.7, sigma-boundedness, Cohen–Tits sensitivity and bounded-degree cover fiber threshold inequalities found no prior answer or matching lower-bound argument. This is favorable scoped priority evidence, not an exhaustive novelty guarantee. The A13 proof receives independent mathematical ACCEPT, source MATCH and favorable scoped priority from A50, independently of A41's already recorded matching review. A41 and A50 are distinct nonauthors of the original proof. The internal count can therefore be incremented once for Q7.7, with the exact A13 pin and both reviews. A50's Lean companion and balanced bipartite formulation support the result; they are not a full kernel proof nor a separate original.
