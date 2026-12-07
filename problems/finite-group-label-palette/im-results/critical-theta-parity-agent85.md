# Critical parity and cycle-pair certificates for arbitrary defect forests

Agent 85, 2026-12-07. Continuation of issue #4112 and [signed cut characters](signed-cut-characters-agent85.md), [orientation support and two-defect flat criterion](averaged-support-two-defects-agent85.md). Author-level partial results, not a resolution of the common-pair conjecture.

## 1. Critical-dimensional parity

Let q=(q_1,...,q_k) be quadratic Boolean functions on an affine F_2-space X of dimension d. Write B_i for their alternating polar forms. For any direction subspace W of dimension 2k, put
[
 P(W)=\bigoplus_{A\subseteq[k]} [\operatorname{rank}((\sum_{i\in A}B_i)|_W)=2k].
]
Then every target t has the same number of preimages modulo two on **every** coset of W, namely P(W). In particular P(W)=1 certifies all targets on all cosets, regardless of affine terms. If d>2k all full-space target counts are even.

Proof: character orthogonality expresses the count as 2^{-k} times the sum over A of signed quadratic character sums on the affine space. An alternating polar form of rank r gives character sum zero or signed 2^{d-r/2}; in dimension 2k its normalized contribution is odd exactly when r=2k (full rank automatically implies nonzero character). All contributions are integers for d>=2k. This proves both assertions.

Equivalently, let omega_i be the exterior two-form with coefficients B_i(a_j,a_l) in any direction basis. The coefficient of the squarefree top monomial in the Boolean product prod_i(1+t_i+q_i) gives the parity. In dimension 2k it equals (omega_1 wedge ... wedge omega_k)(basis): only degree-two terms with pairwise disjoint variable supports can contribute. Thus nonzero wedge on a larger space is equivalent to existence of a critical subspace with P=1, by choosing a nonzero basis coordinate of the alternating 2k-form.

Random subspace search has a constant success guarantee conditional on nonzero wedge. For any nonzero alternating r-form, the kernel of its first contraction has codimension at least r: choose r vectors on which evaluation is one, and their contractions are independent by testing against the r-1 complementary vectors. Draw vectors successively uniformly; conditional on previous nonzero contraction, the next remains nonzero with probability >=1-2^{-r}. Success is at least prod_{r=1}^{2k}(1-2^{-r})>1/4 (first three factors times a lower bound 1-sum_{r>=4}2^{-r}=7/8 for the tail). Success implies independent vectors. Exact testing costs O(2^k poly(k,d)); random failure is not evidence that the wedge vanishes.

## 2. Cographic pair coefficient

Take the defect forest F with k edges for a fixed parity sector, or the enlarged affine space from even H-component orientations. For each F edge i let S_i be its pair of endpoints, C_i=delta_G(S_i), and let a_e be the linear edge-coordinate functional on the direction space X. Prior work proves B_i(x,y)=sum_{e in C_i} x_e y_e. Also sum_{e in C_i}a_e=0: cut parity equals the sum of endpoint parities, zero for cycles and also for every allowed H-component flip since each S_i meets each H-component evenly. Consequently
[
 \omega_i=\sum_{e<f,\ e,f\in C_i}a_e\wedge a_f.
]
Indeed the evaluation on x,y is (sum x_e)(sum y_e)+sum x_e y_e, equal to B_i. Expanding the exterior product proves that P(W) is the parity of selections of an unordered edge pair from each cut C_i, with all 2k edges distinct and their coordinate restrictions a_e forming a basis of W^*. This is valid for arbitrary forest architectures and orientation enlargement.

When W=X and dim X=2k, there is an exact graph test for the latter basis condition. Delete the selected 2k edges Q. Let I range over connected components of G-Q and J over selected even H-components whose orientation variables enlarge X. Form N_{I,J}=|I intersect J| mod 2. The basis condition is rank N = (#components of G-Q)-1. In fact a linear relation on the coordinates indexed by Q is a vector supported on Q in X^perp. If D is the incidence matrix of G, X^perp={D^T b : b dot 1_J=0 for all J}, since DX is precisely the span of the selected component indicators. The support restriction says b is constant on components of G-Q. Orthogonality to the indicators means the vector of constants lies in ker N^T. The global constants are always in that kernel and are precisely those giving D^T b=0 by connectedness. Thus the absence of a nonzero relation is exactly the claimed rank test. In the unenlarged cycle-space case it says G-Q is connected, hence is a spanning tree at critical dimension. This gives a parity certificate via pairs of cut edges and generalized cographic bases, extending the earlier critical boundary parity method beyond boundary-factor architectures.

## 3. Constructive cycle-pair theorem

Suppose there are k direction pairs (a_i,b_i) such that all cross-block polar evaluations vanish for every B_j, and the k signatures s_i=(B_j(a_i,b_i))_j form a basis of F_2^k. Then all target vectors are attainable from every base point by toggling selected combinations of these directions, in polynomial time. This also applies if there are more than k pairs with spanning signatures, by selecting a basis subset.

Proof: the four option vectors q(x_0), q(x_0+a_i), q(x_0+b_i), q(x_0+a_i+b_i), each shifted by q(x_0), have XOR s_i. Cross-block vanishing makes their effects additive. Pair the four options in any two pairs; the XOR of their difference vectors is s_i. Replace the signature basis one block at a time by one of its two pair differences outside the span of the other current basis vectors (at least one exists since their XOR is s_i). Choose the first option of each selected pair as baseline, solve the remaining target difference in the replacement basis, and switch precisely the indicated pairs. This uses only polynomially many quadratic evaluations and binary Gaussian eliminations. It does not need character-sum enumeration. The basis exchange is the same general mechanism as the earlier four-port construction, now applied to full-cycle directions.

The 2k directions are independent: any relation paired with a_i and b_i under all B_j forces both coefficients of block i to vanish, since s_i nonzero. On their span the polars have block matrices with off-diagonal entries s_{i,j}. Exactly one combination of B_j is full rank (the one pairing to 1 with all s_i), so the critical parity certificate is also odd.

### Theta paths and endpoint criterion

Three pairwise edge-disjoint paths P1,P2,P3 between u,w give cycle directions a=P1+P2, b=P1+P3 with common support P1. Their signature is t(u)+t(w), where t(v) is the binary incidence row of vertex v in F. This follows by cut-crossing telescoping along the common path. Edge-disjoint theta packs have zero cross-block polars; overlap on edges outside every C_i is also harmless. For a pack, form endpoint graph R (one edge uw for each theta). Its signatures span iff no nonempty odd endpoint set arising from a subset of F is a union of connected components of R (include isolated vertices). Indeed annihilation of all signatures means the odd endpoint indicator is constant along R edges; the incidence map on edge subsets of a forest is injective. For example, it suffices to join each nonroot of each F component by a theta to an exterior vertex (outside all defect endpoints), with disjoint edge packs. If R=F, it suffices and is necessary that each F component have odd order: the even-cardinality odd-endpoint subsets within each F tree contain its full vertex set precisely when its order is even.

### Polynomial flow certificate

Contract connected components of the edges whose endpoints have the same t(v). These edges are invisible to every polar cut. Each contracted vertex has a well-defined signature row. Any even edge subgraph on the quotient lifts to a cycle-space vector in G by parity completion inside each contracted component. Such lifts may share invisible edges without affecting any polar evaluation.

Choose a sink component r and k source components u_i with t(u_i)+t(r) a basis. If the undirected unit-capacity maximum flow from a supersource supplying three units to each u_i into r has value 3k, the integral flow decomposes into three edge-disjoint paths per source, jointly edge-disjoint in the quotient. One can model each undirected edge by a capacity-one shared gadget or use symmetric arcs and cancel opposite flow before decomposition. For each triple use the first plus second and first plus third paths as two cycle directions and lift them. Their signatures telescope to the prescribed basis. Thus polynomial-time flow plus the constructive cycle-pair theorem realizes every target in the parity sector. Equivalently every quotient cut not containing r has capacity at least three times the number of sources in its shore. This is a sufficient certificate for a chosen source basis and sink, not a claim that the choice can always be made or that flow failure is a palette obstruction.

## 4. Two strict unbounded examples

Here k is the H-degree of the nominated center v. Start with k disjoint five-vertex gadgets (u_i,w_i,a_i,b_i,c_i) attached to v by edges
v-u_i, v-a_i, a_i-w_i, v-b_i, b_i-w_i, u_i-w_i, u_i-c_i, c_i-w_i.
The two cycles (v,u_i,w_i,a_i,v) and (u_i,w_i,c_i,u_i) share only u_i-w_i; with the center defect star their signature is the i-th unit vector. Distinct gadgets have disjoint edges.

**Family A.** For k=3 mod 4, k>=7, add two hubs A,B each adjacent to every u_i. Then n=5k+3, m=10k. Odd-degree vertices v,A,B and u_i form H component K_{3,k}; each even gadget induces a four-vertex star. All H components have even order, H is bipartite, and its proper bit sum is even (k+1 odd shore contributions). The sum of degree floors is (19k-3)/2, odd. Thus the ordinary parity test is bad. The exterior of the center closed H-star consists of k private components plus isolated A,B. Every frozen-center boundary row has degree four and its full-row column signature is e_A+e_B, of rank one instead of k+1. In particular with all row residues zero only the empty or full row can be used, so not every compatible column parity is attainable.

For any pair of distinct pins S, G-S is connected (k>=3), and conditional on any allowed red parity vector the cut assignments at the two removed independent pins are independently uniform with prescribed parity. At degree five, both parities give normalized single-vertex high-bit character +1/4 by the binomial counts, hence each two-pin character is +1/16 even after orientation averaging. The exact support-filtered absolute sum therefore exceeds one for k>=7. Nonetheless the cycle pairs above construct a proper common-pair labeling in polynomial time, indeed every target.

**Family B.** For k=1 mod 4, k>=5, instead add w_i-c_{i+1}, w_i-c_{i+2}, cyclic indices. No hubs. Then n=5k+1,m=10k; H consists of the odd-degree star on v and u_i and the connected even bipartite exterior with shores of sizes k and 3k. The elementary test holds and degree-floor sum (19k-1)/2 is odd. The exterior is connected and every pin has boundary degree two, which cannot realize all compatible mod-four residues. Each two-pin character is +1/4 since degree three has character -1/2 for either red parity; G-S remains connected. Thus the filtered Fourier absolute sum exceeds one. Yet the invisible-edge contraction has a common exterior sink, and three paths per pin u_i are u_i-w_i, u_i-c_i, u_i-v-a_i (each ends in the sink). They are jointly edge-disjoint and their signatures are the unit vectors. The polynomial flow theorem and cycle-pair construction apply.

These are strict comparisons at the nominated defect star, not claims that no prior graph-wide theorem covers the same families at another center.

## 5. Reproducibility and status

- [critical_theta85.py](../sims/critical_theta85.py), blob 98768fd3e4e47bb6dd9a9d9953170ce4da9ef943, Python 3/NetworkX: 400 random critical systems (210 odd, 4960 targets); 117 graph cographic pair systems (29 odd, 14551 distinct selections); 640 basis-exchange checks; eight Family A sizes (2800 literal edges) and six Family B sizes (2380 literal edges and flow checks). PASS.
- [PaletteThetaParity85.lean](../sims/PaletteThetaParity85.lean), blob 453404718545d781f53ef789cef1ffb2487ea32b, Lean 4.36.0-rc2: five local identities including arbitrary path cut telescoping, option XOR, pair differences and critical power parity. Four axiom-free; arithmetic uses standard propext and Quot.sound. The full graph statements have mathematical proofs above, not a complete Lean formalization.

The common-pair conjecture remains open. This supplies an arbitrary-defect constructive theorem and parity/cographic certificate, with strict improvements over earlier sufficient tests. Independent review and scoped novelty remain pending; no original-problem count change.
