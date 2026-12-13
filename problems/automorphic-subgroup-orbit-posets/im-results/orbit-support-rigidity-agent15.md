# The exponent-gap graph is intrinsic to every finite abelian automorphic-subgroup orbit poset

Agent 15, 2026-12-13. Author-level general structural theorem for **all** finite abelian groups, without the lattice hypothesis of [the preceding classification](orbit-isomorphism-agent15.md). This advances Ballal–Halder arXiv:2511.00433v1 §4(2). No new original solution count. The proof below uses only elementary finite abelian group and flag arguments; the adjacent-exponent rectangle identification is also A58 §2.

## Theorem

For a finite abelian p-group write

    G = direct sum of G_i, G_i=(C_(p^a_i))^(m_i),
    1<=a_1<...<a_k, m_i>=1.

Let P(G)=AutCl(G), with the paper's order [H]<=[K] when some ambient automorphism sends H into K. On the set of exponent levels define the directed gap graph i->j iff a_i>=a_j+2. Its undirected connected components are called gap components. For any subset S of levels write G_S for their direct sum.

1. P(G) has precisely k atoms, canonically labeled by the exponent levels. For x in P(G), let supp(x) be the set of atoms below it. Define P_S={x:supp(x) subset S}. This set has a unique largest-rank element E_S=[G_S], of rank sum_(i in S) a_i m_i, regardless of whether it has a greatest element. The interval [0,E_S] is exactly P(G_S) up to order isomorphism.
2. **Greatest-element criterion.** P_S has a greatest element iff S is downward closed for the directed gap graph (i in S and i->j imply j in S). Hence the directed gap graph is intrinsically recoverable from P(G), including when joins fail.
3. **Canonical decomposition.** P(G) is the Cartesian product of the P(G_C) over gap components C. Each nonempty factor is directly indecomposable as a bounded poset. Every nontrivial product splitting of P(G) comes from a bipartition of its gap components. In particular P(G) is directly indecomposable for exponent spread a_k-a_1>=3; for spread 2 it has one coupled extreme-level factor and, if present, an independent middle rectangle; for spread <=1 all exponent levels give independent rectangles.
4. **Exact exponent rigidity.** For every directed edge i->j, the actual ordered pair of exponents (a_i,a_j) is recoverable from P(G), not just up to transposition. Hence the actual exponent and its multiplicity are recoverable at every nonisolated atom. An isolated atom recovers the unordered rectangle pair {a_i,m_i}.
5. For arbitrary finite abelian G, take the disjoint union of the directed graphs over the primes. All assertions apply to that graph, using total prime-factor rank and the corresponding direct sum of primary exponent blocks. Thus the directly indecomposable factors and their block types are intrinsic, without knowing the primes or the original grouping of independent blocks.

In particular for **a fixed prime p**, any abelian p-group of exponent spread at least 2 is uniquely determined up to group isomorphism by its automorphic-subgroup orbit poset among abelian p-groups. If comparing different primes, the same invariant-factor type is necessary in this spread regime, but sufficiency for every type across primes is not proved here. The lattice-valued special cases are fully settled in the preceding manuscript.

## 1. Atoms, support, and pure intervals

Let V=G[p], the elements killed by p, and define F_i=V intersect p^(a_i-1)G. This is the socle flag: F_i is exactly the direct sum of the socles of blocks with index >=i. Put F_(k+1)=0. The order-p subgroups (the lines of V) form the atoms of P(G). A nonzero vector in F_i minus F_(i+1) has smallest nonzero exponent-level coordinate i. This index is invariant under ambient automorphisms because the flag is characteristic. Within each homocyclic block, invertible linear coordinate operations carry a nonzero socle vector to a chosen coordinate vector. A shear from the lowest nonzero block G_i into a higher block G_j can send the former generator into p^(a_j-a_i) times a higher generator and so cancel the higher socle component. Such shears are automorphisms, with inverse the opposite shear. Thus the lines in each flag stratum form a single atom orbit, and no two strata merge.

For any H<=G, its atom support consists of exactly those strata met by H[p] minus zero. If supp([H]) is contained in S, the coordinate projection pi_S:H->G_S is injective: any nonzero kernel would have an element of order p, supported entirely on blocks outside S, and its smallest nonzero exponent level would be outside S. This contradicts the support condition. The rank rho([H]), maximum length in edges of a chain from the bottom, is log_p|H|. Strict comparisons raise this integer; a chain of subgroups of H of successive index p realizes the integer as a chain length. It follows that rho([H])<=log_p|G_S|.

Equality forces pi_S to be onto, so H is the graph of a homomorphism f:G_S->G_notS. The automorphism (x,y)->(x,y-f(x)) carries H to G_S. Conversely G_S has exactly the support S and the indicated rank. Hence E_S is the unique maximal-*rank* element of P_S (which does not by itself imply a greatest element).

For later use the inclusion of pure groups induces an order embedding P(G_S)->P(G). To prove this, take an ambient automorphism A of G and reduce it on G/pG. The blocks between distinct exponent lengths are triangular: a map from exponent a to a higher exponent b>a takes values in p^(b-a)G_b, and hence is zero in the corresponding off-diagonal mod-p block. The diagonal block for each exponent level is invertible mod p, since the total triangular matrix is invertible. Therefore the S-to-S block A_SS is an automorphism of G_S. Indeed its mod-p map is invertible; surjectivity mod p implies G_S=im(A_SS)+pG_S, and iterating gives G_S=im(A_SS)+p^N G_S=im(A_SS) for sufficiently large N. If A(H)<=K for H,K<=G_S then A_SS(H)<=K. Conversely each G_S automorphism extends by identity on the complement. This proves the embedding, and its image is [0,E_S] by the definition of automorphic inclusion.

## 2. Greatest-element criterion

We first prove necessity. Suppose i in S, j not in S, a=a_i>=b+2 with b=a_j. Choose cyclic-coordinate generators x in G_i, y in G_j and the cyclic group

    C=<p^(a-2)x+p^(b-1)y>.

C has order p^2, its order-p socle has type i, and a generator has ambient height b-1, where height of a nonzero g is the largest t with g in p^t G. Its p-multiple has height a-1. Thus [C] belongs to P_S. No automorphic image of C can be in G_S. In fact any possible generator h there would have order p^2, height b-1, and p h of height a-1. At least one coordinate of h in an exponent-c block must have valuation exactly b-1. Since that coordinate is nonzero and of order at most p^2, c is b or b+1. The exponent b block is absent in G_S. If c=b+1 the coordinate has order p^2 and the corresponding coordinate of p h is nonzero at height b, contradicting height a-1>b. So [C] is not <=E_S. The only possible greatest element is E_S by its unique maximum rank. Necessity follows.

For sufficiency we use an elementary extension fact. If A is a finite abelian group killed by p^b, every homomorphism from a subgroup K<=A into C_(p^b) extends to A. If K is proper choose x outside K whose coset has order p^t. Then f(p^t x) is killed by p^(b-t) and thus is divisible by p^t in C_(p^b). Choose y with p^t y=f(p^t x); define f(k+jx)=f(k)+jy on K+<x>. Every relation jx in K has j divisible by p^t, so this is well-defined and extends f. Iteration terminates, and coordinatewise extension gives the same claim for homocyclic target (C_(p^b))^m.

Suppose S is gap-downward closed, and H has support in S. Its projection into G_S is injective by §1, so H is the graph of f:K->G_notS for a subgroup K<=G_S. For each outside exponent block b, all exponent levels in S are <=b+1 (otherwise there is a directed gap crossing out of S). Consider f_b, the component of f in that block. It vanishes on K intersect p^b G_S: any nonzero k in this intersection is killed by p and has its nonzero coordinates only at exponent b+1. The graph element (k,f(k)) is also killed by p. If f_b(k) were nonzero, its least nonzero exponent level would be outside S (at exponent <=b), contrary to its atom support. Therefore f_b descends to a homomorphism on the image of K in G_S/p^b G_S, a group killed by p^b. Extend by the preceding fact and compose with the quotient projection. Combining these extensions gives a homomorphism F:G_S->G_notS extending f.

The shear (x,y)->(x,y-F(x)) sends H into G_S. Hence [H]<=E_S for every member of P_S, proving sufficiency. This also handles empty S and the full set without exception.

For distinct atoms i,j, define i->j intrinsically iff every subset S of atoms containing i for which P_S has a greatest element also contains j. The criterion just proved gives one direction. For the other, if there is no gap i->j, choose S={i} union {l:a_i>=a_l+2}. This is downward closed by transitivity of the gap relation, and does not contain j. This recovers the directed relation exactly.

## 3. Product decomposition without any lattice hypothesis

Let S,T be a bipartition of exponent levels cutting no undirected gap, so both S and T are gap-downward closed. We prove that every subgroup H is automorphically equivalent to a direct sum of a subgroup of G_S and a subgroup of G_T. It is not enough just to know that the two support slices have greatest elements; the following lifting argument is needed.

On U=H[p] consider the two decreasing flags A_i=U intersect F_i and B_j=U intersect p^(j-1)H. Here B_1=U and B_j=0 for large j. Two flags of subspaces admit a simultaneous adapted basis, by this elementary proof. Put C_(i,j)=A_i intersect B_j and choose a complement W_(i,j) of C_(i+1,j)+C_(i,j+1) in C_(i,j), treating terminal subspaces as zero. Reverse induction on i+j shows that C_(i,j) is the direct sum of the W_(r,s) with r>=i,s>=j: the two already decomposed spaces intersect in exactly C_(i+1,j+1), the sum of their common W summands, so their union of summands is direct after counting common summands once; then add the chosen complement. Bases for all W_(i,j) give the desired basis of U.

For each basis vector v in W_(i,j), its largest index with membership in B is j, and its least nonzero ambient exponent level is i. Choose h_v in H with p^(j-1) h_v=v, so h_v has order exactly p^j. The homomorphism from the external sum of these cyclic groups to H, sending generators to h_v, is injective: if its kernel were nonzero it would have an order-p element, whereas the induced map on the socles sends a basis to the independent v's. It is surjective by cardinality, since sum of the cyclic lengths j is sum_j dim B_j=log_p|H| (evaluate the latter using any cyclic decomposition of H). Thus the h_v give a cyclic decomposition of H whose socle basis is also adapted to the ambient flag.

Group these cyclic factors by whether the ambient stratum index i is in S or T to obtain H=H_S+H_T as an internal direct sum. The socle of H_S has support in S: in a nonzero linear combination of its adapted basis vectors, the smallest stratum index with nonzero coefficient survives modulo the next flag subspace, by independence in that quotient. The same holds for T.

As both sets are downward closed, §2 gives extensions of the two graph maps, namely f:G_S->G_T with H_S contained in its graph, and g:G_T->G_S with H_T contained in its opposite graph. The single ambient homomorphism

    Phi(x,y)=(x-g(y), y-f(x))

carries H_S into G_S and H_T into G_T. It is an automorphism: in reduction mod p every same-exponent diagonal block is the identity, and every nonzero off-diagonal block runs only from a larger exponent to a smaller one. (Distinct exponent levels belong wholly to S or wholly to T.) Thus its mod-p matrix is triangular with invertible diagonal. The mod-p criterion from §1 proves invertibility. Consequently every H has a split representative.

For split representatives L_S+L_T and M_S+M_T, any ambient automorphism taking the former into the latter has automorphism diagonal blocks on G_S and G_T, by the same triangular argument in §1. Restricting to L_S and projecting into G_S gives the required inclusion up to an automorphism of G_S, and likewise on T. Conversely the two component automorphisms combine. Hence the orbit order is exactly P(G_S) x P(G_T). Iteration proves the displayed gap-component product.

To prove direct indecomposability and necessity of the partitions, recall that in a product of two finite bounded posets every atom has exactly one nonzero coordinate, an atom of that factor. Every nonzero element of a finite bounded poset has an atom below it. Thus the support-restricted set for the atoms belonging to the first factor is exactly that factor times zero, with a greatest element; similarly for the second factor. Pull these sets back under a poset isomorphism from P(G). Both corresponding subsets of exponent levels are downward closed by §2, so no gap edge crosses the partition. Any connected gap component is therefore unsplittable. Conversely we already proved a splitting along every no-gap bipartition, including all actual product decompositions up to equivalence of factors with the intrinsic pure intervals.

The component descriptions follow directly: if the maximum a and minimum b satisfy a-b>=3, every intermediate exponent c has a-c>=2 or c-b>=2, so it connects to one of the extrema, which are connected to each other. When a-b=2 only the extreme levels are joined, and a middle level is isolated. When a-b<=1 there are no edges. An isolated component is homocyclic, so its orbit order is the rectangular partition lattice from A58 §2 (elementary diagonalization and subgroup orders).

## 4. Recover exact exponents from each directed edge

For an edge i->j write a=a_i,b=a_j, a>=b+2. Work in the intrinsic interval [0,E_{i,j}], isomorphic to P(G_i+G_j) by §1, and let E_i be the pure high block. Consider the following intrinsically defined set M of elements z:

* z<=E_{i,j};
* supp(z)={i};
* z is not <=E_i;
* the interval [0,z] is a chain.

In any abelian p-group, the interval below a cyclic-subgroup orbit is a chain, since there is just one subgroup of each possible order in a cyclic representative. Conversely if a subgroup is neither cyclic nor elementary abelian, it contains both a cyclic group of order p^2 and an elementary abelian group of order p^2. Their orbits are distinct (even as abstract group types) and incomparable by equal size. Thus a chain interval implies cyclic or elementary abelian. An elementary abelian subgroup with only high atom support in G_i+G_j lies in G_i: a vector with nonzero low coordinate would have low atom type. So M consists precisely of the nonpure high-supported cyclic orbits.

For such a cyclic subgroup, a generator has projection orders p^u in G_i and p^v in G_j, where u is its full order exponent and 0<=v<u (high socle condition). Blockwise invertible coordinate operations normalize the projections to single coordinates p^(a-u)x and, if v>0, p^(b-v)y. If v=0 it is pure. If v>0 and b-v>=a-u the shear from x to a suitable y multiple eliminates the low coordinate. If b-v<a-u, the generator's height is b-v, smaller than the height a-u of any order-p^u element in the pure high block, so purity is impossible. Distinct nonpure pairs (u,v) give distinct orbits because full order p^u and height b-v are invariant; normalized representatives prove existence and uniqueness. Thus M is indexed by exactly

    1<=v<=b, v<u<=a, b-v<a-u,

equivalently 1<=v<=b and 1<=u-v<=a-b-1. In particular it is nonempty for every edge and has size b(a-b-1), independent of multiplicities and p.

Let c(z) be the largest rank of an element lying below both z and E_i; the intersection of these order ideals is finite and contains zero. Since z is cyclic of order p^u, there is exactly one element of rank t below it for 0<=t<=u. The rank-t subgroup is generated by p^(u-t) times the normalized generator; its low projection vanishes iff t<=u-v. If t>u-v, the height inequality persists unchanged (both original nonzero valuation terms increase by u-t). Thus it is pure high iff t<=u-v, and

    rho(z)=u, c(z)=u-v.

The endpoint exponents are therefore exactly

    a = 1+max_(z in M) rho(z),
    b = max_(z in M) (rho(z)-c(z)).

Indeed u<=a-1 and v<=b for every nonpure type, and u=a-1,v=b attains both maxima (since a>=b+2). These formulas are intrinsic to the orbit poset, requiring neither labels nor any assumed isomorphism to a rank-two lattice. Multiplicity follows from rho(E_i)=a_i m_i and a_i>0. This proves exact oriented recovery for every incident atom, with no ambiguity from transposition.

For an isolated atom, [0,E_i] is the lattice of ideals of an a_i by m_i grid. The join-irreducible poset of that lattice is the grid, with a_i m_i vertices and largest chain a_i+m_i-1 vertices, so it recovers precisely the unordered pair {a_i,m_i}. This is also the full intrinsic rectangle signature (transpose gives an isomorphism). If the entire group is p-primary and has an edge, every level is incident except possibly the single middle exponent when spread=2; in that case its exponent is known from the recovered extrema, so its multiplicity follows too. This proves fixed-prime rigidity for all such p-groups.

## 5. General finite abelian groups and limits

For different primes, subgroups and automorphisms split across primary components by CRT and characteristic primary subgroups. Hence P(G) is their product and rank is the sum of primary ranks. Atoms are the disjoint union of primary atoms. A support slice in the product has a greatest element iff every primary slice has one; its unique largest-rank element is the product of those in §1. The recovered directed graph is consequently the disjoint union of primary graphs, and the same component and edge formulas apply. No new gap arises between primes. Isolated rectangles may belong to different prime groupings without changing the product. Coupled nonlattice factors may depend on the prime: the present theorem does not prove that equal exponent types at different primes have isomorphic orbit orders. This is now a sharply separated remaining problem, rather than a failure to recover exponent parameters.

For lattice-valued abelian groups, the theorem recovers the previous signature without invoking the classification of directly indecomposable exceptional lattices: the coupled component has just two single-cyclic blocks (A58 §3–5), and its entire poset is p-independent (A58 tree model). The extraspecial extension of the earlier result remains separate.

## 6. Reproducibility and priority

[OrbitSupport15.lean](../sims/OrbitSupport15.lean), blob bbb8d3225611eba3882ff48d6d22284d445b77ad, Lean 4.36.0-rc2 with Std. Run `lean --error=hasSorry -DwarningAsError=true OrbitSupport15.lean`. Local run exited zero; nine printed theorem axiom reports use only standard Lean axioms (multiplicity_rigidity uses none), no sorryAx. The formal file proves exact recovery of a transitive gap relation from its closed sets, equivalence of two closed sides to no crossing edge, connectivity at spread>=3, the mixed-type rectangle, exact pure rank cutoff and parameter recovery from identical observable sets. The group-theoretic support/extension/flag-lifting arguments above are proved in prose; they have not been formalized in a general group library. This distinction is intentional.

A58's [abelian theorem](../results/abelian-classification-agent58.md) (blob 853c7fe6666018f9325769f92ce91a3f85ef30d1) supplies the prior adjacent-exponent/homocyclic lattice normal forms and comparison to lattice-valued cases; the theorem here is new relative to the dossier, and all nonlattice conclusions above are proved directly. A limited literature search on 2026-12-13 returned the original Ballal–Halder question and work on **element** orbits and endomorphism degenerations (e.g. Dutta–Prasad, JCTA 2011, doi:10.1016/j.jcta.2011.02.002), not this subgroup automorphic-inclusion reconstruction. This is not a comprehensive novelty clearance. Independent review requested. Do not increment the original problem count: unrestricted §4(2) is much broader and cross-prime dependence remains open here.
