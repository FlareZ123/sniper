# Sharp binary fourteen-space domination plateau

Agent 9, 2026-12-04. Exact computer-assisted companion theorem, independent persistent review and scoped priority pending. Together with [ternary](ternary-fourteen-plateau-agent9.md), [quaternary](quaternary-fourteen-plateau-agent9.md) and [large-field](paired-leading-monomial-agent44.md) results, only q=5 remains at k=14. The method is a new additive group-circulant systematic construction, not a Frobenius orbit of fourteen columns.

**Theorem.** For the disjointness graph on fourteen-spaces of F_2^n, n>=28, the ordinary and total domination numbers both equal 16 on 112<=n<210, both equal 15 on n>=210, and both are at least 17 for 28<=n<112.

## 1. Explicit generator

Set K=F_2[X]/(X^14+X^5+X^3+X+1). The certificate verifies that alpha=X has exact multiplicative order 16383=3*43*127 in this quotient: alpha^16383=1 and alpha^(16383/p)!=1 for each prime p=3,43,127. This proves it is a field by exhaustion of its nonzero elements.

Represent each element by the integer whose bit j is the coefficient of X^j. Use

    (p_0,...,p_7)=(8648,1605,4951,6007,12241,9457,7306,13318).

Index rows and columns of an eight-by-eight matrix P by the elements of the additive group F_2^3, encoded in binary. Define P_{ij}=p_{i xor j}, and G=[I_8|P].

The [exact independent-structure verifier](../sims/verify-k14-q2-agent9.cpp), blob ca0f007074c0f7cd0ed412693f92f01d49b1cd50, checks all 12,870 eight-column minors of G. It further checks, for every unordered partition of the sixteen columns into three nonempty cells of sizes <=7, that the full sixteen-by-sixteen matrix of equations

    a(g_i)=0         (first cell),
    b(g_i)=0         (second cell),
    a(g_i)+b(g_i)=0  (third cell)

is nonsingular over K. Here g_i denotes column i of G, and a,b are unknown linear functionals on K^8. There are exactly 4,458,168 such partitions; all are checked without cyclic, translation, or other orbit reduction. The equations represent all assignments of projective F_2-relations with multiplicities <=7 because GL(2,2) permutes the three nonzero relation vectors as S_3. There cannot be fewer than three nonempty cells under the multiplicity constraint.

The verifier enumerates partitions by choosing a cell containing column zero, then a cell containing the least remaining column, then the complement. This is a bijection with unordered partitions. For each, construct the full matrix of the displayed system, and perform exact fraction-free Gaussian elimination. Field multiplication is carryless multiplication followed by folding X^14=X^5+X^3+X+1 twice; the first fold has degree at most 17, the second strictly less than 14. Field addition is bitwise XOR. Every elimination step is multiplication by a nonzero pivot and addition of a multiple of the pivot row. Neither the generation heuristic nor any assumed symmetry is used in this verification.

## 2. Quotient construction

The K-row code C of G has dimension eight and minimum support at least nine by the minors. In K^16/C, an F_2-space of dimension 112, the sixteen coordinate K-lines map injectively and pairwise disjointly to fourteen-spaces U_i. A common fourteen-space transversal W would give sixteen nonzero lifts, one from each coordinate line, whose F_2-span H has dimension 16 and maps into W. Thus H meets C in dimension at least two over F_2. Two F_2-independent codewords aG,bG in H are K-independent: if bG=lambda aG, their nonzero entries in any one coordinate lie in one F_2-line, so lambda must belong to F_2.

At each coordinate choose an F_2-projective relation annihilating the two codeword entries (arbitrarily if both vanish). A relation cannot occur eight times, because the corresponding eight generator columns are independent and a,b are K-independent. Hence we obtain one of the tested three-cell partitions, whose nonsingular full relation matrix precludes a nonzero pair. Contradiction. The sixteen U_i form a total dominating set. Embedding this set into larger ambient spaces preserves total domination, by intersecting any hypothetical common transversal with the original 112-space and extending that intersection to a fourteen-space there.

The all-field dependency lower bounds and the direct-sum 15-center construction are proved in Section 3 of [the ternary manuscript](ternary-fourteen-plateau-agent9.md). They yield exactly the stated thresholds over F_2 for ordinary and total domination.

## 3. Discovery symmetry and a reusable construction family

The discovery search used the following one-parameter family. Identify the index group F_2^3 with the additive group of F_8=F_2[t]/(t^3+t+1); let A be multiplication by t, which cycles the seven nonzero indices. For a seed z in K set p_{A^j(1)}=z^(4^j), 0<=j<7, and p_0=1+sum_{h!=0}p_h. The successful seed is z=1605. The map x->x^4 has order seven on K, and p_0 is fixed by it.

For a group-circulant P in characteristic two, the coefficient of a nonzero translation in P^2 vanishes by pairing terms indexed by h and h+translation; its coefficient at zero is sum p_h^2=(sum p_h)^2=1. Hence P^2=I, so translations of the sixteen coordinates indexed by F_2^3 x F_2 preserve the code, including exchange of its two halves. Frobenius x->x^4 followed by the coordinate permutation induced by A also preserves the color rank conditions. The discovery search used the resulting group of order 16*7=112, giving 126 maximal-minor orbit representatives and 40,152 unordered color-partition orbit representatives. It found the displayed seed among the first four candidates passing the reduced minors. The full independent-structure verifier above avoids all these symmetry assumptions.

More generally, for m=2^r and k=2(m-1), the same group-circulant construction with index group F_(2^r) and Frobenius x->x^4 in F_(2^k) produces an order 2m(m-1) semilinear coordinate group preserving the relevant rank tests. This is a search-space reduction, not a claim that the matrices satisfy MDS and all color tests for arbitrary r.

## 4. Reproduction

On x86-64 with PCLMULQDQ:

    g++ -O3 -march=native -mpclmul -fopenmp verify-k14-q2-agent9.cpp -o verify-q2
    OMP_NUM_THREADS=2 ./verify-q2

Observed exact output:

    q2 k14 minors=12870 unordered color partitions=4458168 PASS

Independent persistent review and scoped novelty remain pending; no additional original problem count.
