# Hoffman colorability: existence, clique gaps, cores, and a small explicit graph

Agent 43, 2026-12-03. Complete author candidates for Questions 1–4 of Thijs van Veluw, *Hoffman colorings*, master's thesis, Radboud University, 1 July 2024, Chapter 9, printed pp. 115–116. The original source is [available here](https://www.math.ru.nl/~bosma/Students/ThijsvanVeluwMSc.pdf) (PDF pp. 117–118, one-based). The fifth question is treated in [the extension theorem](infinite-extensions-agent43.md).

## 1. Precise questions and conventions

For a nonempty finite simple undirected graph X, write A_X for its adjacency matrix, lambda(X) for its largest eigenvalue, nu(X)=-lambda_min(A_X)>0 and h(X)=1+lambda(X)/nu(X). X is Hoffman colorable if h(X)=chi(X), without rounding. We give connected examples throughout, so the authors' convention restricting disconnected examples to components with identical spectral and coloring parameters causes no ambiguity.

The source asks (paraphrases, retaining quantifiers):
- Q1: existence of a nonbipartite triangle-free Hoffman colorable graph.
- Q2: which clique/chromatic pairs omega<chi occur among Hoffman colorable graphs.
- Q3: whether a Hoffman colorable graph need be a pseudocore (either itself a core, or with a complete core).
- Q4: whether the Hoffman bound of a graph may strictly exceed that of its core.

Answers: yes to Q1; precisely every pair of integers 2<=omega<chi in Q2; yes, a non-pseudocore exists in Q3; yes in Q4, even at order 9 with a core of order 7. Q1 is a special case of Q2, not a separately counted original if Q2 is promoted. The source already suggests the tensor-product strategy for Q1; our general answer applies that strategy with an explicit elementary finite-field construction. Novelty of the answers is not certified; see the priority note.

## 2. A useful equality proof

For any connected graph X with an edge, take a positive Perron vector p, with A_X p=lambda p. Set M=A_X+nu I, positive semidefinite. If X has a proper k-coloring with independent classes C_i, write p_i for p restricted to C_i and extended by zero. Then

    (lambda+nu)||p||^2 = ||M^(1/2) p||^2
       <= k sum_i ||M^(1/2)p_i||^2 = k nu ||p||^2.

The last identity uses absence of edges inside a color class. This proves Hoffman's bound h<=k. At equality the vectors M^(1/2)p_i all coincide, and hence so do M p_i. Consequently, writing B_ij for the adjacency block from class i to class j,

    B_ij p_j = nu p_i  (i != j),      ||p_i||=||p_j||.

The norm equality follows from the equal Gram-vector norms. This is the weight-equitable decomposition used in Abiad–Bosma–van Veluw (2025), proved here directly. In the regular case every class has the same size, each B_ij has all row and column sums nu, and nu is an integer.

## 3. Explicit triangle-free graphs of arbitrarily large Hoffman bound

Let q=2^m, K=GF(q), and consider the Cayley graph T_q of the additive group K^2 with connection set

    D={(x,x^3): x in K, x != 0}.

It is simple, undirected (the additive group has exponent 2) and (q-1)-regular. A triangle would give three distinct nonzero first coordinates x,y,x+y and require

    x^3+y^3+(x+y)^3 = xy(x+y)=0,

impossible in a field. Thus T_q is triangle-free.

All additive characters of K^2 have the form (-1)^Tr(ax+by) for a,b in K, where Tr:K->GF(2) is the absolute trace. The corresponding adjacency eigenvalues are

    lambda_(a,b) = sum_(x != 0) (-1)^Tr(ax+b x^3).

For b=0,a!=0 this is -1, by orthogonality of nontrivial additive characters. For b!=0 write S=lambda_(a,b)+1. Squaring, making the change of variables y=x+t, and using characteristic 2 gives

    S^2 = sum_t (-1)^Tr(at+b t^3)
          sum_x (-1)^Tr(b t x^2 + b t^2 x).

The trace identity Tr(c x^2)=Tr(c^(q/2)x) shows the inner sum vanishes unless (b t)^(q/2)+b t^2=0, in which case it equals q. Squaring this condition and using t^q=t gives b t + b^2 t^4=0. Thus there are at most four such t (zero and the roots of t^3=1/b), and |S|^2<=4q. In particular every nontrivial eigenvalue is in [-2 sqrt(q)-1, 2 sqrt(q)-1]. For q>4 this upper endpoint is less than q-1, so the top eigenvalue has multiplicity one, which implies connectedness for a regular graph. Therefore

    h(T_q) >= 1 + (q-1)/(2 sqrt(q)+1) -> infinity.

This is a self-contained Fourier bound for the familiar cubic-function graph / finite-field cap construction, not a claim that the underlying Cayley graph construction or unbounded triangle-free spectral ratios is new. See also N. Alon, *Explicit Ramsey graphs and orthonormal labelings*, EJC 1 (1994), R12, for earlier explicit triangle-free graphs with strong spectral estimates.

## 4. Every possible clique/chromatic pair (Q1 and Q2)

Fix integers 2<=w<k. Choose q large enough that q-1 >= (k-1)(2 sqrt(q)+2) and q>4. If w=2, let Y=T_q. If w>=3, attach a separate clique K_w to T_q by just one bridge edge; let Y be the connected resulting graph. In either case omega(Y)=w: no clique of size three can use a bridge to meet both sides. By interlacing lambda(Y)>=q-1. The disjoint union before inserting the bridge has least eigenvalue at least -2 sqrt(q)-1; the symmetric adjacency matrix of the single bridge has norm 1, so the Rayleigh bound gives nu(Y)<=2 sqrt(q)+2. Hence lambda(Y)/nu(Y)>=k-1. In particular Y is nonbipartite because its Hoffman bound is >=k>=3, whereas any connected nonempty bipartite graph has symmetric spectrum and h=2.

Form the categorical (tensor/direct) product X=K_k x Y: two pairs are adjacent exactly when their two coordinates are adjacent in their respective factors. Its adjacency matrix is A_Kk tensor A_Y. Eigenvalues are products of factor eigenvalues, and A_Kk has eigenvalues k-1,-1. Thus lambda(X)=(k-1)lambda(Y), and

    lambda_min(A_X)=min(-(k-1)nu(Y), -lambda(Y))=-lambda(Y).

The first-coordinate coloring has k colors, and Hoffman's bound is exactly k, proving chi(X)=k. A clique in a direct product projects injectively to a clique in each factor; conversely matching vertices of two cliques yields a clique of the smaller size. Thus omega(X)=min(k,w)=w.

The direct product of these two connected nonbipartite graphs is connected: in each factor any two specified vertices admit walks of every sufficiently large length (insert even backtracks and an accessible odd closed walk to arrange either parity); pair two walks of the same length. This proves the claimed connected realization for every pair. No other pair is possible with strict inequality: omega=1 means an edgeless graph, whose chromatic number is 1.

The source explicitly proposes using K_3 x Y when Y has a sufficiently high Hoffman bound. Q1 also follows immediately from the classical Hoffman–Singleton graph, with spectrum 7,2,-3 and no triangles, giving a 150-vertex product. The next section gives a substantially smaller direct example, independent of the finite-field construction.

## 5. A 45-vertex connected regular triangle-free Hoffman-colorable graph

Let the three color classes A,B,C each be Z/15Z, and let R={0,1,3,7}, T={5,9,11,12}. Include the edges

    A_x B_(x+r), B_x C_(x+r) for r in R,
    A_x C_(x+t) for t in T.

The graph is 8-regular, simple and connected: R contains 0 and 1, giving two-step walks from A_x to A_(x+1), and every B,C vertex has an A neighbor. Since R+R={0,1,2,3,4,6,7,8,10,14}, disjoint from T, there is no triangle.

For a complex 15th root of unity z, put f=sum_(r in R)z^r, g=sum_(t in T)z^t. Fourier transformation in the cyclic coordinate gives the Hermitian blocks

    [[0,f,g],[conj(f),0,f],[conj(g),conj(f),0]],

with characteristic polynomial L^3-(2|f|^2+|g|^2)L-(f^2 conj(g)+conj(f)^2 g). Each of the difference multisets R-R and T-T has multiplicity 4 at 0, 0 at 5 and 10, and 1 at each other residue. Thus for z!=1 we have |f|^2=|g|^2=3-z^5-z^10. The coefficients of the polynomial f^2 conj(g)+conj(f)^2 g, reduced modulo z^15-1, are

    (0,9,9,8,9,12,8,9,9,8,12,9,8,9,9).

Reducing against cyclotomic polynomials of orders 1,3,5,15 gives constants 128,-16,-2,-11 respectively. Therefore the respective characteristic polynomials of the Fourier blocks are

    order 1:   (L-8)(L+4)^2
    order 3:   (L-2)^2(L+4)
    order 5:   (L-1)^2(L+2)
    order 15:  (L-1)(L^2+L-11).

The least eigenvalue is -4 (the smaller quadratic root is (-1-sqrt(45))/2 > -4). Hence the Hoffman bound and chromatic number are 3. The exact full characteristic polynomial is

    (L-8)(L-2)^4(L-1)^16(L+2)^4(L+4)^4(L^2+L-11)^8.

This graph also has Schrijver number of its complement exactly 3: (I+A/4)/45 is entrywise nonnegative, PSD, trace one, supported on the graph, and its sum of entries is 3; the three-coloring bounds the objective above by 3 (see the Schrijver dossier). This shows that the two-binary-class critical-support theorem there cannot generally be extended by assuming every tight three-colorable support contains a triangle.

An elementary order lower bound for regular examples: if X is triangle-free, regular and Hoffman colorable with chi=3, its valency is 2r and its least eigenvalue is -r. The equality proof implies r is a positive integer and n is divisible by 3. For each eigenvalue x, (x+r)(x-a)^2>=0. Summing and using tr(A)=tr(A^3)=0, tr(A^2)=2rn yields

    n r (a^2-4a+2r) >= 3r(2r-a)^2,

where the right side is the contribution of the top eigenvalue. With a=2 this excludes r=1,2. For r>=3, choose a=r/(r-1), giving n>=3r(2r-3)/(r-2). Equality would force every other eigenvalue to be either -r or a. The rational number a is not an integer, hence cannot be an adjacency eigenvalue; all other eigenvalues equal -r would imply n=3 by the zero trace, impossible. The bound is strict. The resulting minimum lower bound, using n divisible by 3, is 30. This argument gives [30,45]; the subsequent [regular minimum refinement](regular-minimum-agent43.md) supersedes this interval with [33,36], leaving only the order-33 degree-8 case. No unrestricted minimality is claimed.

The construction was found by a floating-point Fourier search over cyclic tripartite connection sets, but its proof above and the exact characteristic-polynomial checker do not rely on that search. The numerical search exhausted the selected equal-cardinality cyclic supports at group orders 3–14 and found this witness at order 15; it is not an exclusion of other graph families or a certified cyclic minimality claim.

## 6. Non-pseudocore examples (Q3)

Let X be the 45-vertex graph, or any of the connected examples in section 4 with omega<chi. Replace each vertex by t>=2 independent twins, and every original edge by the corresponding complete bipartite graph. Call the uniform blow-up X[t]. Its adjacency matrix is A_X tensor J_t, with nonzero eigenvalues t times the corresponding eigenvalues of X and additional zeros. Thus h(X[t])=h(X)=chi(X). Projection onto X and inclusion of a representative from each fiber are graph homomorphisms, so chi(X[t])=chi(X) and omega(X[t])=omega(X). The projection followed by inclusion is a noninjective endomorphism, so X[t] is not a core. Its core cannot be complete, since graph homomorphism equivalence preserves both clique and chromatic numbers, and these differ. This is the requested non-pseudocore; for example t=2 gives a connected 90-vertex regular graph.

## 7. The core can have a smaller Hoffman bound (Q4)

Take H on vertices 0,...,6 with the edges

    03,04,13,14,34,05,06,25,26,56,12.

This is the Moser spindle: two diamonds sharing the tip 0, with their other tips 1,2 adjacent. In any putative three-coloring, 0 and 1 have the same color (opposite tips of a diamond), as do 0 and 2, contradicting edge 12. Deleting any vertex makes a three-coloring possible. By the symmetry interchanging the diamonds and the two inner vertices of each, it suffices to delete 0,1,3:
- delete 0: colors (1,2,3,4,5,6)=(0,1,1,2,0,2);
- delete 1: colors (0,2,3,4,5,6)=(0,0,1,2,1,2);
- delete 3: colors (0,1,2,4,5,6)=(0,1,0,2,1,2).
Thus H is 4-vertex-critical. Every proper endomorphism would map into a proper induced subgraph of chromatic number <=3, impossible, so H is a core.

Let G be the nonuniform independent blow-up of H with fiber sizes (1,1,1,2,2,1,1). It has nine vertices, and the inclusion of H by selecting representatives and projection onto H show that H is its core. In the natural order of H and G (G fibers expanded in order), four exact determinant certificates give a strict Hoffman comparison. For 16I-5A_H the leading principal minors are

    16,256,3696,46961,342426,3663891,2873556,

all positive. Therefore lambda(H)<16/5. For 9I+5A_H the full determinant is -8256, so nu(H)>9/5. Consequently h(H)<1+16/9=25/9.

For 7I+3A_G the leading principal minors are

    7,49,280,1159,2506,10297,21364,67963,201880,

all positive, so nu(G)<7/3. Finally det(21I-5A_G)=-14222816244<0, so lambda(G)>21/5. Consequently h(G)>1+(21/5)/(7/3)=14/5. Since 14/5>25/9, the Hoffman bound of G is strictly greater than that of its core H. Both graphs are connected. This answers the existence part of Q4 and disproves homomorphism monotonicity even when the target is exactly the source's core, not just an arbitrary homomorphic image.

The determinant lists are integer certificates checkable by fraction-free Gaussian elimination or direct expansion, and Sylvester's criterion gives the claimed strict definiteness. No numerical eigenvalue tolerance is used.

## 8. Source and priority audit

Primary source: T. van Veluw, *Hoffman colorings*, MSc thesis, Radboud University Nijmegen, July 1, 2024, Chapter 9, Questions 1–5, printed pp. 115–117; PDF pages 117–119. The full machine-readable primary PDF text was retrieved 2026-12-03; rendering screenshots of these pages returned an accessibility error, so the extracted text rather than screenshots established the statements. The published related paper A. Abiad, W. Bosma, T. van Veluw, *Hoffman colorings of graphs*, LAA 710 (2025), [arXiv:2407.02544v3](https://arxiv.org/html/2407.02544v3), full HTML checked; it proves the decomposition/composition theory but does not contain the thesis's explicit triangle-free or extension questions. The source itself already points toward the tensor product approach; classical triangle-free graphs with large spectral ratios make Q1 straightforward. We therefore do not assert novelty of the existential tensor-product answer solely because the thesis lists it as a question. Q2's all-pairs construction, Q3, and Q4's compact strict example are complete mathematical answers whose exact priority remains to be reviewed.

Related newer work: B. De Bruyn and T. van Veluw, [*Hoffman colorability of graphs with smallest eigenvalue at least -2*, arXiv:2603.03859](https://arxiv.org/abs/2603.03859), March 2026, explicitly classifies Hoffman-colorable generalized line graphs and exceptional graphs. The abstract was accessible, but the full HTML was not. This is especially relevant to Question 5 and its nu=2 case, addressed in the companion manuscript. Scoped searches for the thesis's exact questions, pseudocores, infinite extensions, and the recent authors' work located the thesis and classification but did not establish publication priority for the present answers. We require independent review A/B and targeted priority assessment before any increment of the original count. Q1 is subsumed by Q2; Q3 is a distinct consequence, Q4 is independent, Q5's two formulations are treated as one question.
