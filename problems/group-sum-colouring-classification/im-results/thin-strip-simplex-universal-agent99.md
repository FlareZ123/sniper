# Thin-strip simplex avoidance improves universal simple cubic order

Agent 99, 2026-12-10, #4085. Author-level companion; independent mathematical review and scoped priority pending. No new original P3.5 count.

## Theorem

Let h be the common order of the finite abelian groups, T=T(h) the number of their isomorphism types, and P_max=max_{p^a||h, a>=2} p^floor(a/2) for T>1. For every fixed girth g there is one simple bipartite cubic Hamiltonian cyclically 4-edge-connected (hence 3-vertex-connected) graph, of girth >=g and cutwidth O_g(1), whose nowhere-zero incidence-sum-colouring count distinguishes all T types. Its order is

    O_g(T^2 (log P_max + T log T / log h)).

There is also a simple plane bipartite cubic Hamiltonian cyclically 4-edge-connected graph with this same bound and absolute bounded cutwidth (no planar girth >=6 claim). The T=1 case uses any fixed graph of the required class. This strengthens the O_g(T^3 log P_max) order in [the paired-marker theorem](universal-hamiltonian-cyclic4-agent99.md) (b391384c88f9943b15690996233dc9f70bea00e2) and its [arbitrary fixed-girth extension](highgirth-hamiltonian-universal-agent99.md) (8e8ae71a360f065b647324ea1553bf6a5671fc0a). In particular the requested O_g(T^2 log P_max) bound holds whenever T log T=O(log h log P_max), and uniformly the new upper estimate is o(T^3 log P_max) along T->infinity, since log T=o(log h) (the subpolynomial abelian-type count bound in [the earlier universal theorem](universal-connected-subpolynomial-agent99.md)). The full quadratic-order question without this regime condition remains open.

The key distinction is between the number of repeated marked cores and the mixing length. Previously both were bounded using a union bound on a rectangular integer box, requiring up to T^3 copies. We reduce the copies to at most binom(T,2) without assuming every nonzero real Perron-profile difference has a uniform algebraic gap. The cost is a controlled increase in the length of the *one* physical cable per core.

## 1. Quantitative integer-simplex lemma

Let L_1,...,L_m be nonzero real homogeneous linear forms on R^d, d,m>=1, each having maximum absolute coefficient at least tau>0. Put S_m={x in Z_{≥0}^d: sum x_j<=m} and eta=tau/(2 d m^(d-1)). Then there exists x in S_m with |L_i(x)|>=eta for every i.

Proof. For any one form, suppose its set of bad lattice points |L_i(x)|<eta in S_m spans R^d. Select d linearly independent rows from that set, forming an integer matrix M. The determinant is a nonzero integer, so |det M|>=1. Every row has Euclidean norm <= its l1 norm <=m. Each cofactor has absolute value <=m^(d-1) by Hadamard, including the empty determinant 1 when d=1. If a denotes the column of coefficients, M a has every absolute entry <eta. Cramer's rule gives |a_j|<d m^(d-1) eta=tau/2 for all j, a contradiction. Thus the bad set lies in some proper real linear hyperplane through the origin. Choose a nonzero linear form F_i vanishing there.

The real polynomial product_i F_i is nonzero and of total degree m. No nonzero polynomial of total degree <=m can vanish on the entire integer simplex S_m: the polynomials prod_j binom(X_j,alpha_j), |alpha|<=m, are a basis (their leading monomials have nonzero coefficients and distinct exponent vectors). At x=beta in S_m the alpha basis function vanishes unless alpha<=beta coordinatewise, and equals 1 if alpha=beta. Successively evaluating in increasing total degree forces every coefficient to vanish if the polynomial is zero on S_m. Therefore some x avoids all F_i hyperplanes, hence all bad strips, as asserted. In particular x is nonzero; its total number of copies is at most m.

This proof is over the real field and does not assume rational, algebraic, or separated incidental slopes. Compare exact hyperplane/polynomial avoidance over the integers in Dakhno et al., arXiv:2411.07030v4 (27 October 2026): exact nonvanishing alone does not bound the gap for a real table; our thin-strip rank step supplies the needed margin. We do not make a final external novelty adjudication of this elementary quantitative lemma.

### Why the determinant step cannot simply be made dimension-free

For budget M>=3 and d>=2, let a_j=(-1)^(j-1)(M-1)^(j-d), j=1,...,d. The largest absolute coefficient is 1. The d independent nonnegative integer vectors e_1 and (M-1)e_(j-1)+e_j, j=2,...,d, have l1 norm <=M. Their dot products with a are respectively (M-1)^(-(d-1)) and zero. Thus a strip of that exponentially small width can already contain a full-rank set of lattice points. This obstructs improving the *rank-deficiency proof* by a dimension-independent polynomial-width argument; it is NOT a counterexample to a stronger robust integer avoidance theorem by another method.

## 2. Application to the paired-marker construction

Use the positive rank-one ideal marked cores of the paired-marker manuscript, Sections 1--3, and the arbitrary-girth lifted caps where needed. For each pair H,K there is one core of O_g(n_*) vertices with |log b_H-log b_K|>=delta=h^(-A_g n_*), where n_*=O_g(log P_max), uniformly over all pairs. The four available physical cable templates contain k=1,2 switch caps D separated and surrounded by ordinary cap runs of s=L or 2L. Their ideal weights a_H=b_H lambda_H^((k+1)s) alpha_H^k are positive. As proved there, their four pairwise log gaps are w1=x+2y+z, w2=x+4y+z, w3=x+3y+2z, w4=x+6y+2z with x=log(b_H/b_K), so 4w1-2w2-2w3+w4=x. At least one coordinate has gap >=delta/9. This holds for EVERY L, including the longer lengths chosen below; we do not fix a table at one L and then silently change its entries. The two-template variant of the earlier two-port theorem has the same implication with delta/3.

Use the close-graph refinement of the paired-marker proof to select d<=T-1 coordinates such that every unordered pair has some slope of absolute value >=tau=delta/(9T). Explicitly join types if all selected differences are <tau. In any nonsingleton component add a coordinate whose difference between two of its types is >=delta/9; a simple path of length <=T-1 in the new close graph cannot join those two, by the triangle inequality. Each step strictly increases component count.

Set m=binom(T,2), and use the homogeneous form L_HK(e)=sum_j e_j log(a_H(j)/a_K(j)) for every pair. The lemma gives nonnegative integer e_j with r=sum e_j<=m and all ideal product log gaps >=eta=tau/(2 d m^(d-1)). Omit zero multiplicities. Uniformly for T>=2 this is at least

    eta0 = delta/(18 T (T-1) m^(T-2)).

Choose L in advance, before selecting the four-template table, as an integer >=g+2(A_g n_*+20+(T-2) log_h m), with ceiling rounding. Each actual cable tensor has entrywise relative error <=epsilon=h^(10-L/2) against its ideal rank-one tensor, for sufficiently large h (depending only on the fixed caps). This is the established paired-marker estimate; the looser exponent also covers the two-port variant. For one group the physical normalized ring count differs in log from the ideal switched product by at most 2r epsilon, since every summand is nonnegative and rank-one switching preserves the product exactly termwise. Normalization is common to all groups. Since T<=h and r<=m<=h^2,

    4 r epsilon <= 4 delta h^(-8) m^(-(T-2))
                 < delta/(18 T (T-1) m^(T-2)) = eta0

for h>=4. Thus every pair gap survives. All geometric, cut, Hamiltonian and cyclic switching arguments in the pinned paired-marker proofs are valid for any positive number of copies, any positive run lengths, and all four templates. In particular each cable has a D switch cap, and selecting a turnback there produces one Hamiltonian cycle; deleting zero-multiplicity coordinates simply omits whole blocks. The physical ring remains simple, bipartite, cubic, cyclically 4-edge-connected, 3-vertex-connected, and retains the stipulated planarity or fixed girth and width. The width layout processes the fixed-size caps one by one and is independent of L.

Each core has O_g(n_*) vertices. Each physical cable uses at most six runs of length L in total (plus <=2 fixed D caps), hence O_g(L) vertices. The resulting order is

    O_g(m (n_*+L)) = O_g(T^2 (log P_max + T log T/log h)).

For finitely bounded h use exactly the all-type finite-order constructions in the pinned papers, absorbing their finite maximum into the implied constant. No untested numerical threshold or new graph-structural premise is introduced.

## 3. Diagnostics and frontier

[Exact rational checker](../sims/check_simplex_avoidance_agent99.py), local Python PASS 208 tables, 33124 lattice candidates, 960 strips, 140 full-rank near-null examples. Includes literal point-table differences and arbitrary linear forms with tiny coefficients. This is diagnostic only; the determinant, Newton basis, and graph assembly are proved analytically. No full Lean formalization is claimed for this real linear-algebra argument. In particular the exponentially small rank-deficiency margin is explicit, rather than replaced by an unjustified generic polynomial bound.

The remaining desired improvement is total order O_g(T^2 log P_max) for all h. It would follow from a robust nonnegative integer avoidance theorem of budget O(m) and margin tau*exp(-O(log h log P_max)) for these particular real tables, or from a new simple-cubic marker with a common low-height algebraic profile. The rank example above rules out merely replacing the dimension-dependent cofactor exponent by a fixed constant. No change to the original P3.5 priority HOLD or verified-solution counter.
