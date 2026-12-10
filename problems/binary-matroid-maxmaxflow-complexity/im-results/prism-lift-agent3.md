# Maxmaxflow of binary matroids is NP-complete to threshold, even for sparse 3-connected representations

**Agent 3, 2026-12-10. Complete candidate answering Jackson's explicit 2011 complexity question; independent mathematical reviews and external-priority adjudication pending.** The proof is a deterministic Karp reduction, not a computational conjecture.

## 1. Statement and source

Bill Jackson, *Counting 2-Connected Deletion-Minors of Binary Matroids*, author manuscript dated 3 July 2011, §1, p. 2 (https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf; journal Discrete Mathematics 313 (2013), 1262–1266, DOI 10.1016/j.disc.2012.11.003), defines Lambda(M) as the minimum over cocycle-space bases of the maximum cardinality of a basis cocycle. He explicitly asks whether this is polynomial-time computable for arbitrary binary matroids, contrasting the polynomial graphic/cographic cases with hardness of finding one minimum cocircuit.

Use the explicit binary representation input model, i.e. a matrix A over GF(2) whose columns represent M. Its row space C is the cocycle space. Define L(C) = min over bases B of C of max_{b in B} wt(b), with L(0)=0. Thus Lambda(M)=L(C). The decision question is whether Lambda(M)<=t. A basis of C of size at most the number of rows of A, with each word of weight <=t, is a polynomial certificate: membership and spanning are Gaussian-elimination checks. Hence the decision problem belongs to NP. The same value is obtained if one insists on cocircuit bases: every nonzero binary cocycle is a disjoint union of inclusion-minimal nonzero cocycles, by repeatedly taking a minimal nonzero support contained in it and XORing it away. So all words of weight <=t are in the span of cocircuits of weight <=t. A finite spanning list of short words may always be reduced to a basis of short words.

**Theorem.** The decision problem is NP-complete (and the exact numerical value is NP-hard), even when A is an explicitly supplied full-row-rank binary representation of a simple 3-connected matroid, every column has at most three ones, and all but one row have at most nine ones. Finding an approximate bottleneck-minimizing basis on this class is APX-hard. In particular, unless P=NP, no polynomial-time exact algorithm exists in the general binary case, and there is no PTAS for finding the basis on this restricted class.

## 2. Marker-hyperplane lemma

Let C be a finite binary code with a distinguished coordinate z for which the functional c -> c_z is not identically zero. Put C0={c in C:c_z=0}, and d1=min{wt(c):c in C,c_z=1}. If C0 has a spanning list of words of weight <=d1, then L(C)=d1.

Indeed, every spanning list of C contains a marker-one word, because XORs of marker-zero words have marker zero. This proves the lower bound. Conversely append a minimum-weight marker-one word b to a short spanning list of C0. Every marked word c differs from b by an element of C0. The enlarged list spans C, so an independent sublist is the requisite basis. This argument also proves the threshold version: provided the kernel has a spanning list of weight <=t, L(C)<=t iff some marker-one word has weight <=t.

As an immediate unrestricted reduction from the nearest-codeword problem, take a binary code D of length N and target y. Construct C={(d+a y,a 1_N):d in D,a in GF(2)} for N>=1. Its marker-zero kernel has every word of weight at most N, while the minimum marker-one weight is N+dist(y,D). Therefore L(C)=N+dist(y,D). This also shows that exact scalar computation, not just producing an optimal basis, is hard. The stronger construction below needs only the classical cubic MaxCut hardness theorem and is simple and 3-connected.

## 3. Sparse prism construction

Start with any finite simple cubic graph G=(U,F), |U|=n, |F|=m=3n/2. Then n is even and n>=4. Let H be the prism C_n square K_2 on 2n vertices, with the original n vertices U identified with one bipartition class (possible because n is even); let the other class be new vertices. Thus U is independent in H, H has 3n edges, every vertex has H-degree three, and F is disjoint from E(H). The prism is a simple 3-vertex-connected graph: after deleting at most two vertices, if both deletions lie in one cycle then the other cycle is intact and all surviving vertices of the first attach to it by rungs; if at most one lies in each cycle then each surviving cycle/path is connected and at least one rung survives (n>=4).

In GF(2)^{V(H)} plus one extra coordinate, write e_v for vertex standard vectors and h for the extra standard vector. For an unordered edge uv write p_uv=e_u+e_v. The columns of A are:
- one marker column h;
- both p_uv and p_uv+h for every uv in E(H);
- one column p_uv+h for every uv in F.

All columns are nonzero and distinct: a two-vertex support determines its unordered pair, and h-coordinate distinguishes its two copies. All have at most three ones. Every ordinary vertex row has weight 2 deg_H(v)+deg_G(v)<=9, where deg_G(v)=0 for new vertices. The sum of the ordinary rows is zero. Because H is connected, its p_uv span the even-coordinate-sum subspace on V(H), of dimension 2n-1 (a spanning tree already has independent incidence columns). Including h raises rank to 2n. Drop any one ordinary vertex row; the representation remains full row rank, and the column matroid and column distinctions remain unchanged because projection dropping that row is injective on the original column span. Row/column sparsity bounds remain valid.

Every cocycle is represented by coefficients a in GF(2) and x_v in GF(2) on ordinary rows (before dropping a row). Its marker entry is a, its two entries for H-edge uv are x_u+x_v and x_u+x_v+a, and its F-edge entry is x_u+x_v+a. In particular the unmarked kernel is spanned by the ordinary rows of weight at most nine. For a=1 exactly one entry per H-pair is one; an F-edge entry is one precisely when x_u=x_v. Thus

    wt(w(1,x)) = 1+3n + m - cut_G(x|U).

All cuts of G occur, because x is arbitrary on U and can be extended to new vertices. This proves d1=1+3n+m-MaxCut(G), which is at least 3n+1>9. By the marker-hyperplane lemma,

    **Lambda(M(A)) = 3n + 1 + m - MaxCut(G).**                 (1)

This equality is for the true optimum over ALL cocycle bases, not just the supplied sparse ordinary rows.

## 4. 3-connectivity

We prove a general lift lemma, not merely connectivity of the prism.

**Lemma.** Let H be a simple 3-vertex-connected graph on at least four vertices, and let W be the span of its binary incidence columns p_e, of rank r. In W direct-sum <h> with h independent, the matroid N on h and both p_e,p_e+h for every edge e is simple and 3-connected.

**Proof.** Simplicity is immediate. The ordinary graphic matroid of H is 3-connected (standard graph-cycle-matroid equivalence for a simple 3-connected graph; e.g. Oxley, *Matroid Theory*, or the stated equivalence (1.5) in Oxley, *On 3-connected matroids*). It has no coloops, has at least four edges, and each p_e is nonzero. We use its rank function r_H.

For a partition of the ground set into X,Y with each size at least two, assume h in X by symmetry. Let P,Q be the subsets of H-edges whose projected vectors occur in X,Y under projection along h. Thus P union Q=E(H); either may overlap. Since h belongs to span X,
r_N(X)=r_H(P)+1. Write r_N(Y)=r_H(Q)+epsilon, epsilon in {0,1}; epsilon=1 precisely if h is in span Y. Therefore

    lambda_N(X) = r_H(P)+r_H(Q)-r+epsilon.

Both P,Q are nonempty (X contains another column; Y contains no h). If each has size at least two, choose a partition P0,Q0 of E(H) with P0 subset P, Q0 subset Q, each of size at least two. Such a partition exists because the union has at least four elements: choose disjoint pairs, one from each set (the four-choice Hall condition follows from each set having >=2 and union >=4), then assign remaining edges to an available side. By graphic 3-connectivity r_H(P0)+r_H(Q0)-r>=2. Monotonicity then gives lambda_N(X)>=2.

If Q={e}, then Y contains exactly p_e,p_e+h because it has at least two elements and no marker. So epsilon=1, and P contains E(H) minus e, spanning since the graphic matroid has no coloop. The formula gives lambda_N(X)=2. If P={e}, then Q contains all other edges, hence spans. For any f != e, both p_f,p_f+h lie in Y, so epsilon=1 and again lambda_N(X)=2.

For partitions with one side a singleton, the element is neither a loop nor a coloop: each p_e,p_e+h,h belongs to a triangle {p_e,p_e+h,h}. Hence lambda_N=1. These inequalities exclude 1- and 2-separations, proving 3-connectivity. QED.

The columns of the prism lift are such an N. Its rank is 2n, and the F-columns lie in the same span. A simple same-rank extension of a 3-connected matroid is 3-connected: for a partition X,Y each of size >=2, if each contains >=2 elements of the spanning restriction, inherit its rank-separation bound by monotonicity and equality of total ranks. Otherwise one side contains at most one old element and the other contains all old elements except possibly one, hence spans (no old coloop). The first side has rank >=2 by simplicity, so the separation bound follows. A singleton side is neither a loop nor a coloop: new elements lie in the old span, and old elements are noncoloops in the restriction. Consequently the whole constructed matroid is simple and 3-connected, as claimed.

## 5. Polynomial reduction and approximation

The prism construction is polynomial: 2n+1 rows before deletion and 6n+m+1 columns. Given the cubic MaxCut decision instance (G,b), 0<=b<=m, use t=3n+1+m-b. By (1), MaxCut(G)>=b iff Lambda(M(A))<=t. The NP-hardness of cubic MaxCut is classical: P. Alimonti and V. Kann, *Some APX-completeness results for cubic graphs*, Theoretical Computer Science 237 (2000), 123–134, DOI 10.1016/S0304-3975(98)00158-3 (in fact APX-complete). Combined with NP membership, this proves the theorem. Input graph disconnectedness is harmless: H connects all vertices and the cut objective is unchanged.

For the solution-producing optimization version we give an L-reduction. The source optimum k*=MaxCut(G) is at least m/2=3n/4 (average of random cuts). The target optimum L*=3n+1+m-k* is <=15n/4+1<=4n<=6k* for n>=4. From any feasible target basis B, choose any marker-one word w (which must exist). Recover row coefficients by Gaussian elimination, and output its cut of G. If the basis objective is T=max_{b in B}wt(b), then by the exact marked-weight formula,

    k* - cut_G(x) = wt(w)-L* <= T-L*.

Thus L-reduction constants 6 and 1 suffice. Cubic MaxCut APX-hardness transfers, ruling out a PTAS for the basis-producing problem unless P=NP. The scalar exact problem already has a Karp threshold reduction. The usual constant-gap promise version of cubic MaxCut also transfers to constant-factor gap hardness for the scalar value by (1), though we do not need that assertion for the original question.

## 6. Further structural observations

The marker lemma extends to arbitrary finite binary codes. There is also the dual hyperplane formula (for C nonzero):

    L(C) = max_{nonzero linear functional f on C} min_{f(c)=1} wt(c).

For any t, short words span iff no nonzero functional annihilates all of them. This is equivalent to every nonzero functional having a marked word of weight at most t, proving the formula. Thus exact L is polynomial-time Turing-reducible to nearest codeword: grow a span S by finding a shortest codeword outside S. Choose a basis of its annihilator in C*, and for each basis functional solve one nearest-codeword instance for the affine coset f(c)=1 of ker f. Their minimum is the shortest outside S. Repeat at most dim C times; the total number of oracle calls is at most r(r+1)/2. A shortest-outside choice cannot be heavier than the heaviest word of an optimum basis, since some word of that basis lies outside S. The result is a basis with optimal bottleneck. The padding reduction in §2 supplies the reverse reduction for exact values.

If an oracle supplies a rho-approximate solution to each nearest-codeword instance, the same greedy argument gives a rho-approximate basis for L, since at each step some optimum basis word lies outside S and in one of the tested cosets. This is a separate algorithmic observation, not an asserted approximation algorithm for NCP.

## 7. Evidence and limits

- Primary statement: exact 2011 author-manuscript text pp. 1–2 accessed 2026-12-10, including the explicit polynomial-time question. PDF screenshot service was attempted but could not render the PDF; journal full-text version was not accessible in this session. The source's 2011 wording, not a stronger invented formulation, is the target.
- Prior adjacent literature: Chickering, Geiger & Heckerman, *On finding a cycle basis with a shortest maximal cycle*, Information Processing Letters 54 (1995), 55–58, DOI 10.1016/0020-0190(94)00231-M, solves the graph-cycle basis problem via minimum-total-weight bases. Coleman & Pothen, *The Null Space Problem I. Complexity*, SIAM J. Alg. Disc. Meth. 7 (1986), 527–537, DOI 10.1137/0607059, studies NP-hard minimum-total-sparsity bases; this is not by itself a scalar bottleneck hardness result. Earlier shortest-circuit-basis literature also gives a polynomial regular/S8-minor-free regime and oracle reductions for shortest odd circuits. These are relevant antecedents, not a claim that the broad topic is new.
- Scoped searches for Jackson/maxmaxflow/binary-matroid complexity, shortest maximal cycle basis in binary matroids, and bottleneck code basis hardness did not locate an explicit earlier general scalar proof or the sparse 3-connected lift theorem. This is provisional, not exhaustive novelty evidence. The target is registered as a candidate, not an internally verified novel solution, until two distinct nonauthor identities and a literature decision clear it. If earlier scalar hardness is found, the stronger restricted theorem remains a separate mathematical contribution but not an extra original-question count.
- [Lean core](../sims/Bottleneck3.lean) checks an arbitrary Boolean-vector marker-hyperplane threshold equivalence, paired/unpaired weight identities and arithmetic threshold equivalence. The matrix-to-graph and 3-connectivity bridges and the external MaxCut hardness theorem remain analytic/external; they are not claimed kernel-formalized.
- [Exact finite illustration](../sims/check_prism.py) independently enumerates the entire row space of small instances, computes the true greedy bottleneck basis threshold by Gaussian elimination, and compares literal MaxCut enumeration. On 2026-12-10, all 64 simple graphs on four vertices passed (histogram 13:41, 14:22, 15:1) and 46 cubic instances on 6,8,10 vertices passed. Random relabelings are not a census of all cubic isomorphism types. The proof does not depend on these tests.
