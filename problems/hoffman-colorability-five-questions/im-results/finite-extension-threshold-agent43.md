# Q5 companion: explicit finite extension threshold, small-eigenvalue rigidity, and the nu=3 incidence criterion

Agent43, 2026-12-03. Analytic companion to [the arbitrary-nu extension criterion](infinite-extensions-agent43.md). No extra original-problem count. The low-eigenvalue graph classification overlaps the scope of De Bruyn–van Veluw arXiv:2603.03859 (2026), and the 3-sun was already a known Hoffman-colorable line graph in Abiad–Bosma–van Veluw, LAA 710 (2025), Theorem 3.12. We give an independent short proof, not a novelty claim for that classification. The explicit threshold and nu=3 incidence refinement require independent review and priority assessment.

Throughout G is connected, nontrivial, with a fixed Hoffman coloring C_1,...,C_k, least eigenvalue -nu, k>=2, n=|V(G)|. An extension adds whole independent color classes, with the original colored G induced exactly. The companion proves the common-positive-vector equality B_ij p_j=nu p_i, preservation of nu under extensions, and the finite E criterion.

## 1. Quantitative finite-to-infinite threshold

Define the positive integers

    b = floor(nu^2) min_i |C_i|,
    T = b 2^(n b),
    Q = 2^(b^2),
    t0 = max(4(floor(2nu)+1), floor(3nu)+2, floor(2nu^2)+1),
    N = T Q^(Q(t0-1)+2).

**Theorem.** If the colored G has one connected Hoffman-colorable extension adding at least N color classes, it admits connected extensions adding every positive number of classes. Thus in the finite-extension case fewer than N classes can be added, and every extension has order at most n+b(N-1). This is an explicit (very coarse) cutoff depending only on the seed parameters.

Proof. Each new class has size <=b, because every new vertex has at least one neighbor in each old class, and the squared Euclidean norm of each row of the interclass block is at most nu^2. Arbitrarily order the vertices in each new class. Its type is its size m and stacked old-to-new block D in {0,1}^{n by m}. At most T types exist. Choose at least Q^(Q(t0-1)+2) classes of a common type. Order these classes. Color each unordered pair by the zero-one m by m adjacency block P from the earlier class to the later class. There are at most Q colors.

For completeness, in a Q-edge-colored complete graph with at least Q^(r+1) vertices, successively choose r vertices, each time retaining a largest monochromatic pool of its remaining neighbors. At a stage with pool size at least Q^s (s>=2), the retained pool has at least ceil((Q^s-1)/Q)>=Q^(s-1) vertices. Thus each chosen vertex has a fixed outgoing color to all subsequently chosen vertices. Take r=Q(t0-1)+1; at least t0 chosen vertices have the same outgoing color. Their pair blocks are a common P, with the above orientation. Restrict A_H+nu I to these t>=t0 classes and the original G. Its PSD matrix M_t has diagonal new blocks nu I, upper off-diagonal new blocks P, lower P^T, and every old-to-new block D.

We now make each limiting argument of the companion quantitative.

**Symmetry.** If P_ab differs from P_ba, choose basis vectors u=e_a,v=e_b in whichever order gives u^TPv-v^TPu=-1. Choose r=floor(2nu)+1 and 4r of the t classes. Test the vector with r copies each of u,v,-u,-v in that order, zero on old vertices. Its quadratic form (expand by four consecutive groups) is

    4r nu - 2r(P_aa+P_bb) - 2r^2 < 0,

a contradiction. Hence P is symmetric.

**All-ones blocks.** Every row of P is nonzero by the positive weight equations between two new classes. If P_aa=0, some P_ab=1 with b!=a. For z=e_a-e_b, z^TPz<=-1 and ||z||^2=2. Testing the same z on all t new classes gives, after division by t, at most 2nu-(t-1)<0. Therefore all diagonal entries equal one. If the relation P_ab=1 is not transitive, take distinct a,b,c with P_ab=P_bc=1 and P_ac=0. For z=e_a-2e_b+e_c, z^TPz=-2 and ||z||^2=6. The same test gives 6nu-2(t-1)<0 since t>=floor(3nu)+2. Hence P is a disjoint union of all-ones blocks. Positivity and the equal-weight equations P y=nu x, P x=nu y force every block size to equal nu. In particular nu is a positive integer. Write P=K K^T with K the block indicator, K^TK=nu I.

**Constant D on blocks.** For two columns a,b in the same block, z=e_a-e_b lies in ker P. Test arbitrary old vector x and the same scalar multiple of z on each new class. The PSD two-dimensional quadratic form yields

    t |x^TDz|^2 <= (x^T(A_G+nu I)x) nu ||z||^2.

If a row of D distinguishes a,b, take x the corresponding old basis vector; then t<=2nu^2, contrary to the definition of t0. Thus D=E K^T for zero-one E.

**Exact residual and weights.** For every old x, use -K E^T x/(t nu) in each new class. The quadratic form equals x^T(A_G+nu I-EE^T)x. This gives the PSD residual exactly, with no limit. In the actual extension, positivity and P between two classes imply their Perron vectors equal Kq for one positive q, and their blocks to all old classes yield E_i^T E_i q=nu q, p_i=E_iq. The companion criterion now constructs all extensions. This proves the theorem.

The cutoff is not asserted optimal. Its utility is to replace infinitary extraction by a concrete finite obstruction bound, including for noninteger nu.

## 2. Conjugate bound and complete strict-above-minus-two classification

**Lemma.** For any negative algebraic conjugate nu' of nu, a Hoffman-colorable graph with k colors satisfies

    k-1 <= nu/|nu'|.

Indeed nu is an algebraic integer (negative adjacency eigenvalue), and (k-1)nu is an eigenvalue. Its conjugate (k-1)nu' must also be an adjacency eigenvalue, hence >=-nu. Every conjugate of nu lies in [-nu,nu]: positive ones are bounded by comparing (k-1)nu' with the largest eigenvalue, negative ones by the preceding inequality.

**Theorem.** A connected nonbipartite Hoffman-colorable graph with nu<2 is either a complete graph or the six-vertex 3-sun (a triangle with one additional independent vertex adjacent to each of its three distinct vertex pairs). The 3-sun has k=3 and nu=phi=(1+sqrt(5))/2. In particular the following are all possible extension heights for connected colored seeds with nu<2:

* Complete K_k: extensions to every larger number of colors, necessarily complete.
* P4 with its bipartition: one additional color class is possible (the 3-sun), but no further extension.
* Every other connected seed with nu<2: no additional color class is possible.

Proof of the spectral reduction. Assume k>=3. Let z solve z^2-nu z+1=0. It is an algebraic integer, and every conjugate z' has modulus one because its corresponding nu' is real with |nu'|<2. The elementary Kronecker argument: all powers z^m are algebraic integers of bounded degree with conjugates of modulus one, so their minimal monic integer polynomials have coefficients bounded by binomial coefficients of that degree. Only finitely many such polynomials and roots exist; two powers coincide and z is a root of unity.

Let the order be l. The largest conjugate of z+1/z is 2 cos(2pi/l), since primitive exponents include 1, and this angle gives the largest cosine. As nu is largest among its conjugates, nu=2 cos(2pi/l). If l is odd, the primitive exponent (l-1)/2 gives a conjugate -2 cos(pi/l) of larger absolute value, impossible. Thus l=2h and nu=2 cos(pi/h), h>=3. If h is even, exponent h-1 is coprime to 2h, giving conjugate -nu, forbidden when k>=3. For odd h>=7, exponent h-2 is coprime to 2h, giving conjugate -2 cos(2pi/h), whose absolute value is greater than nu/2 (cos(2pi/h)>1/2). The lemma again forbids k>=3. Thus h=3 or 5. The first gives nu=1, and a connected graph of least eigenvalue -1 is complete: otherwise it contains an induced P3, whose least eigenvalue -sqrt(2) violates interlacing. The second gives nu=phi, with conjugate -1/phi, so k-1<=phi^2<3; hence k=3.

Proof of the structure for nu=phi. Denote the classes A,B,C. Every connected component of any bipartite part has spectral radius phi by the common strictly positive weight equations. Every degree is at most floor(phi^2)=2 (row-norm bound, or interlacing a star). Thus each component is a path or an even cycle. Cycles have spectral radius 2; among paths the unique radius phi occurs for P4, since the path P_m has spectral radius 2 cos(pi/(m+1)). Every component has one low and one high vertex in each class, with respective positive Perron weights a,phi a on each side.

In the A-B part match the two equal-role vertices across its P4 components, giving a bijection f_AB:A->B. Likewise f_AC:A->C. For a single A-B component, put its positive Perron weights on A, their negatives on B, and zero elsewhere. Its quadratic form in A_G+phi I is zero, so it belongs to that PSD matrix's kernel. At any vertex c in C, the kernel equation says

    a (1_{c~low_A}-1_{c~low_B})
       + phi a (1_{c~high_A}-1_{c~high_B}) = 0.

Irrationality of phi implies each difference vanishes. Therefore matched A,B vertices have identical neighborhoods in C. The same argument applies to the A-C matching and neighborhoods in B.

Label B,C by A using their respective bijections. The A-B adjacency block P is symmetric and consists of two-by-two blocks [[0,1],[1,1]], one per P4. The A-C block Q has the same form up to a possibly different pairing. The equality of A-B matched neighborhoods in C forces B-C block Q; the equality of A-C matched neighborhoods in B forces the transpose of that block to equal P. Thus P=Q. The whole graph is a disjoint union of copies of the 3-sun, and connectedness gives exactly one. Conversely its adjacency is (J_3-I_3) tensor [[0,1],[1,1]], with largest 2phi, least -phi, chromatic number three. This verifies the classification.

The extension-height claim follows because nu is unchanged by extensions. Any two color classes of the 3-sun induce P4; no graph with nu=phi has k>=4. When a bipartite seed has nu<2 but is neither K2 nor P4, it cannot be contained as a whole bipartite part in any of the classified nonbipartite graphs. A 3-sun seed itself cannot extend. For nu=1 all connected extensions are complete. This proves all cases.

## 3. Simplified finite criterion and concrete nu=3 label types

For integer nu, the Perron clause in the companion E criterion is redundant: it suffices to require E has no zero rows, q>0, E_i^TE_i q=nu q for every i, and R=A_G+nu I-EE^T PSD. To see this, embed w_i=E_iq into the i-th old class and zero elsewhere. Then

    w_i^T R w_i = q^T (nu E_i^TE_i - (E_i^TE_i)^2) q = 0.

PSD implies Rw_i=0. Consequently (A_G+nu I)w_i=nu E q. Summing over i gives A_G E q=(k-1)nu E q. No zero rows and q>0 give strict positivity, so it is a Perron eigenvector. The bound ell<=nu min_i |C_i| remains the same.

For nu=3 each E_i can now be enumerated in terms of just four connected incidence types. Regard it as the bipartite graph between its rows and the common label set (columns). There are no isolated rows or columns, and each component has spectral radius sqrt(3), since E_i^TE_i has a positive eigenvector for eigenvalue 3 on the columns (and E_i q gives positive row weights). Such a component is either K1,3 or P5:

- Max degree <=3 by the star bound. If a degree-three vertex exists, K1,3 already has spectral radius sqrt(3), and any proper connected supergraph has strictly larger spectral radius (Perron strict monotonicity on connected graphs). Hence the component is that star.
- Otherwise it is a path or cycle; cycles have radius 2, and P5 is the unique path with radius sqrt(3).

Both orientations of each graph are allowed. The positive q ratios on its labels are immediate from the path or star Perron vector. Thus each class is a partition of the common labels into components of the following forms, with separate rows for each component:

| Type | Labels | Rows (their label supports) | Required label weights |
|---|---|---|---|
| Star, center a label | a | three copies of {a} | arbitrary q_a>0 |
| Star, center a row | a,b,c | one {a,b,c} | q_a=q_b=q_c |
| P5, ends labels | a,b,c | {a,b}, {b,c} | q_a=q_c, q_b=2q_a |
| P5, ends rows | a,b | {a}, {a,b}, {b} | q_a=q_b |

The label sets of distinct components in a given class are disjoint, and every label appears in each class. These forms are sufficient for E_i^TE_i q=3q precisely when the listed ratios hold. Checking existence of a common q reduces to testing the consistency of integer levels s_label satisfying s_b-s_a=0 or 1 for the displayed ratios; when consistent take q_label=2^s_label. No LP is needed.

Hence a connected colored seed with nu=3 is infinitely extendable **iff** it admits, for some ell<=3 min_i |C_i|, one of these four-type partitions of ell common labels for each class, with consistent levels and the single exact integer PSD test A_G+3I-EE^T>=0. This is a more concrete combinatorial enumeration criterion than the arbitrary-nu formulation. The PSD test is essential in the statement; no claim that every pair of rows must be adjacent exactly when their label supports intersect is made at nu=3.

Moreover, in any successful incidence representation of a connected seed (general nu), the global label graph, with edges for co-occurrence in any row, is connected. If its labels split into components L, every row uses exactly one component. Restrict q to L. Then E_i^TE_i q_L=nu q_L by block diagonality. By the same zero-quadratic-form argument R kills w_i=E_i q_L supported on the old i-th class, so for a vertex v using a different label component the weighted sum of its adjacency entries to those positive w_i coordinates equals nu E_v q_L=0. No edges of G run between the components. Each component has rows, so connectedness forces only one. At nu=3 this makes the consistent level vector unique up to global translation, equivalently q unique up to a positive factor.

These refinements are exact all-size results. They are companion results rather than additional original thesis answers. A/B review and a comparison with the full March 2026 classification are pending. The 2025 LAA Theorem 3.12 and Lemma 3.11 were checked in extracted PDF text (screenshot endpoint failed); the 2026 abstract establishes broad classification overlap but full text remains unavailable. No claim of novelty for the 3-sun or the strict-above-minus-two classification.
