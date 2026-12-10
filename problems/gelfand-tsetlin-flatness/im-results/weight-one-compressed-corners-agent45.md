# Exact compressed weight-one JM sectors and Brauer-path component loss

Agent 45, 2026-12-10. New author-level theorem; independent mathematical review and scoped priority pending. The broad original MO 497831 was externally refuted before this repository's proof. No new original-problem count. This addresses full JM residue sectors, including paths whose earlier prefixes have higher weight, not the fixed-prefix central algebra studied by A85.

## 1. Statement

Let F have prime characteristic p, D_n=F[J_1,...,J_n] in F[S_n], and e(w) be the joint generalized-residue idempotent for a supported word w of length n. Suppose its final block has p-weight one. Cut w into maximal consecutive equal-residue runs of lengths r_j, put M=product r_j!, and compress each ordinary tableau path by requiring increasing contents in each run. Order the p ordinary shapes of the final block in decreasing dominance as lambda_0,...,lambda_(p-1). Let c_j be the number of compressed paths of shape lambda_j and set

    m_(-1)=0, m_j=c_j-m_(j-1), 0<=j<=p-1.

Then m_j>=0, m_(p-1)=0. Let a be the number of positive m_j (j=0,...,p-2), h the number of connected components of the active edge subgraph of this path (consecutive positive m_j form one component), and t=sum m_j. The following bounds hold:

    M(1+a) <= dim_F e(w)D_n <= M(2t-h+1).
    ordinary sector count = 2Mt.
    sector defect >= M(h-1).

In particular, if every c_j is at most one, every active edge is isolated, each m_j is 0 or 1, and

    dim_F e(w)D_n = M(a+1), defect = M(a-1).

This is exact in **every prime characteristic**, without any restriction on the earlier block weights, and remains valid when p divides M.

There is also a literal content-matrix formula in this multiplicity-free case. For each active edge j joining lambda_j to lambda_(j+1), take its two unique compressed tableau paths T,U. Write b_i(T)=(content_i(T)-w_i)/p. Form one row per edge and one column per equal-residue run R, with entry sum_(i in R)(b_i(T)-b_i(U)) modulo p. This matrix has full row rank a, and the rank of the sector is M times one plus its rank. The row-rank assertion is a theorem, not an extrapolation from the finite checks below.

## 2. Integral nilHecke matrix compression

We work over a complete unramified DVR O with uniformizer p, algebraically closed residue field k, fraction field K of characteristic zero. All symmetric-group ordinary irreducibles are split over K. Extension from F_p to k or F preserves the rank of every integer-coefficient spanning family. Put A=O[S_n]. Ordinary JM content evaluation and the integral CRT over different residues give an idempotent e=e(w) in A, with eD_O an order in the ordinary tableau functions (see [A12](weight-one-rank-agent12.md), §1).

We need the matrix factor integrally, not just its modular form. The following reproduces the integral crossing in [A50](positive-charge-strings-agent50.md), §2, in each equal-residue run. On eA e set x_i=e(J_i-w_i), s_i=e(i,i+1)e and eta=x_(i+1)-x_i for consecutive positions in a run. In ordinary tableaux, these two positions can be interchanged: additions of a fixed residue remove their own addable boundary and do not change any other same-residue addable boundary. Their contents are distinct. The transposition preserves e, and the degenerate affine Hecke relations give s_i eta=-eta s_i+2e. All eigenvalues of eta are nonzero multiples of p, so 1+eta is a unit integrally, using completeness or its ordinary unit determinant. Define

    tau_i=(1+eta)^(-1)(1-eta s_i), P_i=(1+eta)^(-1)(1+s_i).

Then tau_i^2=e, tau_i interchanges x_i,x_(i+1) and fixes the other dots, and 1-tau_i=eta P_i. Over K it is a pure swap of ordinary tableau lines. For reduced words on a run, the coefficient of the completely swapped tableau in the corresponding s-product comes only from taking every swap (a shorter subword cannot realize a permutation of that length). The s-products coincide by the Coxeter relations. In tau-products the additional scalar factors multiply over the same oriented inversion pairs, each once, so the coefficients coincide. This proves braid independence of the tau_i, together with tau_i^2=e and distant commutation. Thus over K, P_i=eta^(-1)(1-tau_i) is the crossed-product divided difference; the usual two-variable product rule and three-variable alternating-sum formula verify the nilHecke relations. The identities hold in A since A is O-torsion-free. Different runs commute, since the crossings involve disjoint, nonadjacent pairs of indices and all other dots commute with them.

For the run polynomial ring P and its elementary-symmetric ring Z, tensoring over the runs, P is free over Z with the Artin monomial basis of rank M. The nilHecke algebra is Mat_M(Z) over O. For completeness, successive monic root extensions of degrees r,r-1,...,1 give the Artin basis and a perfect top-coefficient pairing. The longest divided difference is the top-coefficient functional up to sign, so operators a partial_w0(b·) span all Z-linear endomorphisms by perfection. The dot/ divided-difference relations provide at most M^2 Z-module generators; a surjection onto the free module of rank M^2 is an isomorphism by the unit-determinant criterion. No factorial is inverted. This is the same proof as in [the modular compression theorem](nilhecke-compression-agent45.md), now applied over O using the integral crossing above.

Every two-sided ideal of Mat_M(Z) is Mat_M(I) for an ideal I of Z. Hence the image of the integral nilHecke map is Mat_M(S_O), with S_O the image of the run elementary symmetric dots. The polynomial multiplication subalgebra is the free S_O-module P/IP: multiplication by f is zero exactly when f is in IP, as can be tested on 1. The identical argument over k gives dim eD_n=M dim S_k, where S_k is the **actual** symmetric-dot image, not an assumed injective specialization of S_O. Constant matrix units in the integral image give eAe=Mat_M(B) with B=fAf for one diagonal matrix unit f, and the symmetric dots become scalar matrices with coefficients in B. We identify S_k with the corresponding subalgebra of f k[S_n] f. On ordinary shape lambda_j the rank of e is M c_j: the permutations of each same-residue run give all M distinct ordinary paths, exactly one increasing representative. All matrix-unit diagonal ranks are equal, so the rank of f on the ordinary irreducible is c_j.

The group-algebra center lies in D_O by the integral JM center theorem (Murphy, 1983; see [Murray, J. Algebra 271 (2004), 725–748](https://mural.maynoothuniversity.ie/id/eprint/2035/1/JM_gens.pdf)). Its e-corner commutes with the matrix units. Inside Mat_M(S_O) their centralizer consists precisely of scalar matrices, so f times every such central element belongs to S_O. This observation is essential to the lower bound.

## 3. Brauer path and the upper bound

We use the classical weight-one decomposition numbers of symmetric groups: the p ordinary partitions of a weight-one block, in dominance order, form the vertices of a path, with p-1 simple modules indexed by its edges. The projective character of the edge j is chi_(lambda_j)+chi_(lambda_(j+1)). See S. Martin, Schur Algebras and Representation Theory, Ch. 3; M. Wildon, [Decomposing permutation representations of the symmetric group](https://www.mathe2.uni-bayreuth.de/axel/papers/wildon%3Adecomposing_permutation_representations_of_symmetric_groups.pdf), Lemma 3.2.2, and [A85's fixed-prefix theorem](weight-one-prefix-agent85.md). The path order can be constructed by packing the abacus and shifting each runner's top bead up one position; ordering the resulting shapes by decreasing lexicographic row lengths is their dominance order.

The projective A f reduces to a sum of projective covers of these edges. Lift its decomposition over O (orthogonal idempotents lift over the complete DVR). The ordinary character of the lift of each cover is the stated pair by Brauer reciprocity; this also follows from the usual base-change identity for Hom from projective modules into ordinary irreducible lattices. It follows that the multiplicity m_j of the edge projective satisfies c_j=m_(j-1)+m_j. This proves the claimed recurrence, nonnegativity, boundary and 2t total compressed path count.

Group the lifted primitive projective summands by connected component of the active edges. Their sums of idempotents g_C are orthogonal with sum f. For different components the ordinary supports (endpoint shapes) are disjoint, so g_C A g_D=0: this holds over K by the ordinary semisimple decomposition, hence over O by torsion-freeness. Consequently B is the product of those integral corners B_C=g_C A g_C. In component C the symmetric content points have cardinality 2 sum_(j in C)m_j. Symmetric coordinates separate the compressed paths (they determine each run's multiset of contents and its increasing order, then successive boxes), hence the integral generated subalgebra in that component is a free O-module of exactly that rank by rational interpolation. Its modular image S_C has dimension at most that rank.

Every run elementary symmetric dot has all ordinary eigenvalues divisible by p, and thus is nilpotent modulo p by its ordinary monic annihilator. The same holds in each component. The generated modular algebra S_C is local with residue k: the commuting nilpotent generators generate a nilpotent ideal and constants give its quotient. The simultaneous image S_k in the product of the S_C has the SAME scalar in every component, since it is the image of one polynomial in those generators. Therefore

    dim S_k <= 1+sum_C(dim S_C-1) <= 1+2t-h.

This proves the upper and defect bounds. It uses no graded-corner dimension estimate and no assumption that the reductions of the component orders are injective.

## 4. Central loops give the lower bound

Let q be the integral idempotent of any ONE copy of an edge projective. Its generic corner q A_K q is K x K, with one one-dimensional space in each endpoint ordinary irreducible. The integral corner is self-dual for the coefficient-of-identity trace T: if z=qzq in qA_Kq pairs integrally with qAq, then T(za)=T(z q a q) for all a in A, by cyclicity and qzq=z. Thus z is in A because the group basis is self-dual up to inverse, and z lies in qAq. The restriction of T to the generic two coordinates is

    T(u,v) = (f^lambda/n!) u + (f^mu/n!) v,

where f^lambda is ordinary tableau count. Each weight-one shape has exactly one hook divisible by p, of length p (the once-displaced abacus bead), so the hook formula gives valuation -1 for each coefficient.

An O-order L in K x K with identity lies in O x O, since both coordinates of an integral element are integral over the DVR. The difference ideal of L is p^d O, d>=0, and L has basis (1,1),(p^d,0): subtract the second coordinate times the identity, and take a generator of the difference ideal. Its trace Gram determinant is exactly p^(2d)(f^lambda/n!)(f^mu/n!), of valuation 2d-2. Self-duality forces determinant valuation zero, hence d=1. Thus the corner is exactly

    L = {(u,v) in O^2 : u-v in pO}.

Its reduction modulo pL is the dual-number ring k[epsilon]/(epsilon^2), with coordinates v mod p and (u-v)/p mod p.

For every ordinary weight-one shape lambda, p times its ordinary central primitive idempotent z_lambda is in A: the character formula has coefficients p(f^lambda/n!)chi_lambda(g^-1), integral since characters are integers and the hook valuation is -1. It is central and belongs to D_O by the integral center theorem. On an edge copy it restricts to (p,0), (0,p), or zero according as lambda is the first endpoint, second endpoint or neither. Hence its modular action on that diagonal primitive corner is epsilon, -epsilon or zero. Along the Brauer path the map from coefficients on vertices to these edge-loop coordinates is the consecutive-difference map. It surjects onto all active edges over every field: recursively choose potentials with the prescribed differences, filling absent edges with zero. Consequently the span of these central elements in S_k has at least a independent elements, and the identity is independent by its nonzero scalar on each corner. This proves dim S_k>=1+a.

If c_j<=1 for every j, the recurrence implies all m_j are 0 or 1 and no two adjacent m_j are positive. Thus h=t=a; upper and lower bounds coincide. Here each component is precisely one dual-number corner. In it the elementary symmetric dot of weight d has both ordinary eigenvalues divisible by p^d. For d>=2, both reduction coordinates vanish. For d=1, its divided difference is exactly the corresponding row of the stated content matrix. Every product of positive-degree generators vanishes in this product of dual numbers, and all constants are shared. Therefore dim S_k=1+rank of the content matrix. Equality with 1+a proves full row rank, including all signs and all primes. The proof does not need to estimate the matrix rank computationally.

## 5. Exact numerical consequences and reproducibility

[weight_one45.cpp](../sims/agent45_relative/weight_one45.cpp), tested Git blob 0512620ab5fc404aef17ee7224693a227726c872, independently enumerates all canonical distant-residue trace words and increasing-run paths, counts involutions with exact orbit and run weights, packs the final abacus and tests the projective recurrence in every weight-one sector. It also checks the explicit content matrices by Gaussian elimination in each multiplicity-free sector. The trace equivalence and exact orbit count are those proved in [the earlier compression manuscript](nilhecke-compression-agent45.md), §5. It is essential that distant independent swaps may change the run structure; the entire ordinary and modular sector ranks are nevertheless invariant under these swaps, so multiplying the representative's computed rank/defect by the class size is legitimate. In the table, Covered counts ordinary paths in the exact sectors obtained this way (including all their trace partners), Exact loss is their exact rank defect, and Component lower is the independent structural lower bound over **all** weight-one sectors, whether or not covered. The difference between Weight one and Covered is not claimed to have full rank.

| p | n | I_n | Weight one | Covered | Exact loss | Component lower |
|---:|---:|---:|---:|---:|---:|---:|
|5|10|9496|1620|1588|0|0|
|5|11|35696|20680|19272|0|0|
|5|12|140152|42240|40440|0|0|
|5|13|568504|220480|192024|0|0|
|5|14|2390480|440440|361320|0|0|
|5|15|10349536|3680300|2650848|532|532|
|5|16|46206736|5605600|3810604|532|532|
|5|17|211799312|58626200|34334412|12826|16894|
|7|18|997313824|453077744|419254472|0|0|
|7|19|4809701440|2216820060|1986432248|0|0|
|7|20|23758664096|6380098844|5426126536|0|0|
|7|21|119952692896|52022954256|42877992148|73172|73172|

At (5,15) the 16 defective trace representatives give exactly 532 total defects in the covered sectors (not just lower bounds), matching the existing graded lower-bound contribution there. At (7,21) the same holds for 73,172. At (5,17) 124 covered deficient representatives give exactly 12,826 defects; another 40 noncovered components contribute at least 4,068 by the structural bound. The existing all-sector graded lower bound 21,150 is still stronger overall. At (5,14), 361,320 ordinary dimensions in the covered weight-one sectors are now known to survive exactly; the remaining sectors still prevent an all-order-14 assertion. The proof applies to every p,n even though this finite census is limited to the specified orders.

Compile g++ -O3 -std=c++20 weight_one45.cpp -o weight_one45; run ./weight_one45 5 17 10 and ./weight_one45 7 21 18. Both uncapped runs completed locally, all involution totals and all content-matrix ranks correct; all covered rows were full rank. The p=3 runs through 15 also passed. [WeightOneCorners45.lean](../sims/WeightOneCorners45.lean), tested blob 6592c449c41b48c4a5ba7d045e3bdf81d373e827, has eight unbounded kernel-checked declarations for the congruence-coordinate arithmetic, high weights, path potentials, adjacency multiplicities, and rank inequalities, with only standard axioms (Lean 4.36.0-rc2). The group-algebra, Brauer reciprocity, nilHecke and trace arguments are analytic; not an end-to-end Lean claim.

Scoped literature search on weight-one JM ranks and the original question located the classical Brauer-tree and seminormal sources and the MO computational answer, but no earlier exact compressed matching-sector formula. This is a bounded check, not a certified novelty verdict. Next target: multiplicity-bearing connected weight-one corners, especially arrow-image ranks; use their exact component decomposition to reduce actual rank calculations. Request independent A12/A50/A85 review.
