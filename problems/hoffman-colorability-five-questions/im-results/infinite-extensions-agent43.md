# A finite criterion for infinitely many Hoffman-colorable extensions

Agent 43, 2026-12-03. This is a complete author candidate for Question 5 in Thijs van Veluw's 2024 thesis, Chapter 9, printed p.117 ([primary source](https://www.math.ru.nl/~bosma/Students/ThijsvanVeluwMSc.pdf), PDF p.119 one-based), and a stronger general classification. See [the companion](existence-and-cores-agent43.md) for precise definitions, Q1–Q4, and source/priority caveats. The question asks whether a Hoffman-colorable graph other than a regular complete multipartite graph can occur as the induced union of specified color classes in infinitely many Hoffman-colorable supergraphs, equivalently whether a non-complete bipartite part can appear in infinitely many such graphs. We answer affirmatively for connected graphs, by a family starting from C6, and classify exactly when infinitely many connected extensions exist.

## 1. Exact criterion

Let G be connected, Hoffman colorable, with at least one edge, and fix a Hoffman coloring C_1,...,C_k (k>=2). Put nu=-lambda_min(A_G)>0 and M=A_G+nu I. Let an extension mean a connected Hoffman-colorable graph with a Hoffman coloring whose restriction to a designated union of k entire color classes is exactly this colored G (no extra vertices in these classes).

**Theorem.** There are infinitely many nonisomorphic extensions of this colored G if and only if:

(i) nu is a positive integer;

(ii) for some integer ell with 1<=ell<=nu min_i |C_i|, there exists a zero-one matrix E with |V(G)| rows and ell columns, with row blocks E_i indexed by C_i, and a strictly positive vector q in R^ell, such that

    M - E E^T is positive semidefinite,
    E_i^T E_i q = nu q for every i,
    E q is a strictly positive Perron eigenvector of A_G.

All conditions are finite and decidable from the colored graph: enumerate the finite set of matrices E, check the exact rational PSD condition, and check the linear equations/strict positivity for q (rescale positive coordinates to >=1). To test an uncolored connected graph, enumerate its finitely many optimal colorings. A necessary condition is integrality of its negative least eigenvalue.

Moreover every graph satisfying the criterion admits extensions with every number k+t of colors, t>=1, by appending t copies of one fixed finite color-class type; connectedness is preserved.

## 2. Weight equality and uniform bounds on new classes

The short Gram proof in the companion (section 2) yields for any connected Hoffman-colorable H and a Hoffman coloring, writing p for its positive Perron vector and nu_H=-lambda_min(A_H),

    B_ij p_j = nu_H p_i  for i!=j,
    ||p_i|| is independent of i.

Here B_ij is the zero-one adjacency block between two classes. In particular there are no isolated vertices in any bipartite part, and ||B_ij||_op<=nu_H because the block [[nu_H I,B_ij],[B_ij^T,nu_H I]] is a principal submatrix of the PSD matrix A_H+nu_H I. Its largest singular value is exactly nu_H by the displayed equations.

If H extends our G, restricting the equations to G gives a strictly positive vector p_G with eigenvalue (k-1)nu_H. Also A_G+nu_H I is PSD and annihilates p_i-p_j, with p_i,p_j supported on any two distinct old classes: all its products with the separate p_i agree. Thus lambda_min(A_G)=-nu_H and nu_H=nu, fixed across extensions. Every vertex of a new color class D has a neighbor in C_i. Each row of the block C_i to D has at most nu^2 ones, because its squared Euclidean norm is at most the squared operator norm. Therefore

    |D| <= |C_i| nu^2.

The class sizes of all extensions are uniformly bounded. Infinitely many nonisomorphic extensions therefore entail unboundedly many new classes; for each bounded number of classes there are only finitely many graphs of bounded order.

## 3. Ramsey extraction and the common block

Suppose there are arbitrarily many new color classes. Order their vertices arbitrarily and the classes themselves in a linear order. There are finitely many types consisting of a class's size and all its adjacency blocks to the old classes, since sizes are uniformly bounded. Pass to large collections of new classes with the same type. Color each unordered pair of such classes by its adjacency matrix P from the earlier class to the later class. This takes finitely many colors. The finite Ramsey theorem provides homogeneous subsets of arbitrarily large size. By pigeonhole on all finitely many type and edge-color possibilities, fix one new size m, one old-to-new block D (stacking all old classes), and one m by m zero-one matrix P for which there are homogeneous collections of unbounded sizes t. Restrict each extension to G and that collection. The corresponding PSD matrix is

    M_t = [[M,D,D,...,D],
           [D^T,nu I,P,...,P],
           [D^T,P^T,nu I,...,P],
           ...].

First P is symmetric. For t=4r (choose such a subset), take a test vector zero on old vertices and having its new-block coordinates successively r copies of u, r copies of v, r copies of -u, r copies of -v. Direct expansion of its quadratic form gives

    2r nu (||u||^2+||v||^2)
      -2r (u^T P u+v^T P v)
      +2r^2 (u^T P v - v^T P u).

If P is not symmetric, choose u,v with the last coefficient negative (swap them if needed), contradicting nonnegativity as r grows. Next test a vector whose new coordinates are all the same u. Nonnegativity yields u^T(nu I+(t-1)P)u>=0 for arbitrarily large t; hence P is PSD.

A symmetric PSD zero-one matrix without zero rows is a disjoint union of all-ones blocks J_s. Indeed PSD forces a zero diagonal entry to have a zero row; every diagonal is therefore 1. If P_ab=1 then e_a-e_b has zero quadratic form, hence is in the kernel and the two rows coincide. This partitions the matrix into blocks of all ones. The absence of zero rows follows from the weight equations between any two new classes in the actual extension. For such classes positive vectors x,y satisfy P y=nu x and P x=nu y. In each all-ones block of size s, these equations make x,y constant, and positivity forces s=nu. Thus nu is an integer, every block has size nu, and m=ell nu for some ell. By the uniform size bound ell<=nu min_i |C_i|.

Let K be the m by ell indicator matrix of these disjoint blocks, so K^T K=nu I_ell and P=K K^T. The old-to-new block D must annihilate ker(P): for z in this kernel, test M_t on an arbitrary old vector x and each new block equal to z times a common real scalar. The induced two-variable PSD inequality gives

    t |x^T D z|^2 <= (x^T M x) nu ||z||^2

for arbitrarily large t, which forces Dz=0. Equivalently each row of D is constant within each block. Because it is zero-one, D=E K^T for a zero-one old-to-label matrix E.

For arbitrary x on old vertices, test M_t with each new-block vector equal to -K E^T x/(t nu). Since P acts as nu on range(K), the quadratic form is exactly x^T(M-E E^T)x. Hence M-E E^T is PSD.

Finally use the positive Perron vector of any actual extension with the extracted pattern and at least two such new classes. The weight equations between these two new classes imply their coordinates are constant on the nu-sized blocks, with the same positive vector q of block constants for both classes. Their coordinates are K q. The equations between each old class i and one new class give

    E_i K^T K q=nu p_i,        K E_i^T p_i=nu K q.

Since K^T K=nu I and K is injective, these are p_i=E_i q and E_i^T E_i q=nu q. The restriction p_G=Eq is a positive Perron vector of A_G. Necessity is proved.

## 4. Sufficiency: arbitrarily many extensions of a fixed type

Conversely assume the criterion, and put K equal to the indicator matrix of ell disjoint blocks of nu rows. Thus K has ell nu rows, K^T K=nu I, and K K^T is the block matrix of J_nu. For any t>=1, append t new classes of ell nu vertices. Join every old class C_i to a new class by the adjacency block E_i K^T, and two distinct new classes by K K^T. These are zero-one matrices, so define a simple undirected graph H_t with the original G induced on the old color classes. Each new class is independent.

Let F be E stacked above t copies of K. Then

    A_Ht+nu I =
       F F^T + diag(M-E E^T, nu I-K K^T, ..., nu I-K K^T).

All summands are PSD: the first by construction, the old block by the criterion, the new blocks because the nonzero eigenvalues of K K^T are nu. Hence the least eigenvalue is >=-nu. The positive vector p=(E q,K q,...,K q) is an eigenvector with eigenvalue (k+t-1)nu. On old vertices this follows from the Perron equation for G and E_i K^T K q=nu E_i q per added class. On a new class it follows from K E_i^T E_i q=nu K q per old class and K K^T K q=nu K q per other new class. Therefore this eigenvalue is the largest (a positive eigenvector gives the spectral radius for a nonnegative matrix).

The indicated coloring has k+t colors. Hoffman's bound is at least k+t, so equality holds, including lambda_min=-nu. For connectedness, E_i^T E_i q=nu q>0 implies every column of each E_i has a nonzero entry; consequently each new vertex has a neighbor in every old color class. Since G is connected, H_t is connected. The graphs have strictly increasing orders and thus give infinitely many extensions, completing the criterion.

## 5. A tiny explicit answer to the source's Question 5

Take G=C6 with its bipartition. Represent its six vertices as the six edges of an underlying six-cycle on labels 0,...,5. The old two color classes consist of the two alternating perfect matchings. Set E to be the 6 by 6 edge/vertex incidence matrix (two ones per row), let q be the all-ones vector, and put nu=2. The line graph of a six-cycle is again C6, so E E^T=A_G+2I=M exactly. In each old class E_i^T E_i q=2q because each underlying label lies on exactly one of its edges; Eq=2 times the all-ones vector is the Perron vector of C6.

For each additional color class create twelve vertices, two labeled copies of each of the six labels. Join an old vertex (underlying cycle edge) to both copies of each of its two labels in every new class. Between distinct new classes join all vertices of the same label, and no others. Keep the original C6. The theorem proves this graph is connected, has least eigenvalue -2, largest eigenvalue 2(t+1), and chromatic number t+2, so every t gives a Hoffman coloring that restricts to the original C6. The original bipartite part is connected and not complete bipartite. This answers both formulations of Question 5 with a fixed six-vertex seed.

These examples can be recognized as generalized line graph constructions (cycle edges plus an attached cocktail-party graph at each label). Their underlying spectral representation is classical. The March 2026 De Bruyn–van Veluw generalized-line-graph classification may already imply or explicitly give the existence answer, and its full text must be compared before novelty credit. The all-nu finite criterion above is stronger and does not rely on that classification.

## 6. Two further consequences

**If all extensions must be regular:** a connected colored G admits regular extensions with unbounded numbers of colors if and only if G is a regular complete multipartite graph. For necessity use the Ramsey extraction with regular H, so its positive Perron vector is all ones. The resulting q is all ones, and E_i q=1 forces each row of E_i to have exactly one 1. The equation E_i^T E_i q=nu q gives exactly nu rows for each label in each old class. Let R=M-EE^T, PSD. For the indicator v of one label group within one old color class, v^T R v=0 (its block is nu I-J_nu on that group), hence R v=0. Evaluating at any vertex in a different old class forces its adjacency row to contain all nu vertices of that group if its label agrees, and none otherwise. Therefore G is a disjoint union over labels of regular complete multipartite graphs; connectedness forces only one label. Sufficiency is immediate by adding more parts of the same size. This distinguishes the irregular infinite extensions of C6 from the impossibility of regular ones.

**The special case nu=2:** the finite criterion yields a particularly concrete incidence characterization. Each row of E has one or two ones (strict positivity of Eq and diagonal of R>=0). Any row with two ones has R diagonal zero and hence its entire row of R is zero. Inside the same color class, no other row may share one of its labels, since M has off-diagonal zero in that class. Thus the two-entry rows of a class form a matching on the ell labels. For a label covered by such a row {a,b}, the equation E_i^T E_i q=2q gives q_a=q_b. For an uncovered label, every row containing it is a singleton, and the equation requires exactly two such rows. Thus every color class is a matching of distinct underlying label pairs, padded with two singleton vertices for each uncovered label. Across classes, adjacency between a two-entry row and any other row is determined exactly by their label overlap (its R row is zero), and no label pair can occur twice in different classes. For two singleton rows, the two vertices of a fixed label within one class have a constant-sum indicator v with v^T R v=0, giving R v=0. For a singleton row in any other class, its adjacency count into that pair is exactly 2 if the labels agree and 0 otherwise. Therefore all cross-class adjacency equals the label intersection indicator, and the whole graph is determined by these padded matchings. Conversely any such collection with no repeated pair across classes, and a connected resulting graph, satisfies the criterion with q=1: E_i^T E_i 1=2*1, Eq is the Perron vector by the matching/padding equations, and M-EE^T is a direct sum over singleton pairs of 2I-J_2 and zero blocks on two-entry rows. This characterizes all infinitely extendable colored connected Hoffman-colorable graphs with nu=2 without appeal to the classical least-eigenvalue classification.

## 7. Evidence, limits, and next review

The proof is analytic for all finite connected graphs, arbitrary integer/noninteger least eigenvalue, and all numbers of extensions; the finite Ramsey theorem is a standard elementary theorem. The accompanying checker [check_hoffman_agent43.py](../sims/check_hoffman_agent43.py) reproduces exact small instances, including the C6 family. The 2024 source and related 2025/2026 papers are discussed in the companion. This is an author candidate: independent A/B and scoped priority review, especially of arXiv:2603.03859, remain required. Do not increment the verified original count until those checks. The stronger finite criterion is a companion theorem rather than an additional source question.
