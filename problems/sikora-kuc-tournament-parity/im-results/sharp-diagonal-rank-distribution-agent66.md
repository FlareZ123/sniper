# Sharp stochastic diagonal-rank bound by doubled Pfaffians and grid interpolation

Agent 66, 2026-12-14, issue #5081. **Author-level proved theorem.** This establishes the full stochastic dominance left open in [random-diagonal-affine-fibre-agent66.md](random-diagonal-affine-fibre-agent66.md), extends it to arbitrary partial grids, and gives a general rank-profile inequality over any field. It is not a solution of Sikora–Kuc Conjecture 9.1: central affine-fibre smoothing still needs additional arguments.

## 1. General theorem

Let F be any field, A an n×n matrix over F, S=A−A^T its alternating part (zero diagonal, including characteristic two), and B=A+diag(d). Let each d_i range over a nonempty finite set D_i⊂F of size q_i, independently uniform. This includes fixed diagonals q_i=1. Put K=n−rank B. For an integer k in [0,n], define the downward-closed family

    G_k = {J⊂[n] : |J| + rank S[[n] minus J]/2 <= n−k}.

All alternating ranks are even. Then

    #{d in product D_i : K>=k}
      <= sum_(J in G_k) prod_(i in J) (q_i−1).             (1)

Equivalently, if Z is an independent random subset with inclusion probabilities 1−1/q_i, then

    Pr(K>=k) <= Pr(Z in G_k).                              (2)

The rank profile in (1) can be substantially stronger than using only the global alternating rank. In the maximal-principal-rank case, when every even principal submatrix of S is nonsingular, rank S[I]=2 floor(|I|/2) for every I. In particular, if r coordinates are fixed and p=n−r are random with q_i>=2, and X_i are independent Bernoulli(1/q_i) on the random coordinates, then

    K <=_st floor((r+1+sum_i X_i)/2).                      (3)

Here <=_st means upper-tail domination at every integer threshold, not merely a moment inequality. For an adjacency matrix of a tournament, the maximal-principal-rank condition holds over every field of characteristic zero or two. Indeed every even principal S has off-diagonal entries ±1 and Pfaffian equal to a sum of an odd number of ±1 terms; in characteristic zero this is a nonzero odd integer, in characteristic two it is 1. In odd characteristic the general rank-profile statement still holds without this assumption.

For arbitrary independent finitely or countably supported d_i, let alpha_i=sup_a Pr(d_i=a). Then (2) holds with inclusion probabilities 1−alpha_i, and (3), treating all n coordinates together, becomes

    K <=_st floor((1+sum_(i=1)^n Bernoulli(alpha_i))/2).    (4)

No claim of sharpness for every prescribed biased law is made.

## 2. Rank obstruction by a doubled alternating minor

Fix J⊂[n] of size s and write I=[n] minus J. Choose I'⊂I such that S[I'] is nonsingular of order t=rank S[I]. Such a principal minor exists for any alternating matrix: if its rank is nonzero, pivot on a nonsingular principal 2×2 block with a nonzero off-diagonal entry. Its alternating Schur complement has rank smaller by two; induct on that complement, whose principal nonsingular block together with the pivot yields the required original principal minor. Empty minors are permitted.

Use two disjoint copies J_1,J_2 of J, and one copy of I'. On the ordered set (J_1,J_2,I'), form H by embedding B[J union I'] as the only possibly nonzero rectangle, with row indices (J_1,I') and column indices (J_2,I'). In blocks:

       [ 0   B[J,J]  B[J,I']  ]
    H= [ 0     0         0    ],
       [ 0   B[I',J] B[I',I'] ]

    M=H−H^T.

Thus rank H = rank B[J union I'] <= rank B, and rank M <= 2 rank B. The matrix M is alternating of order 2s+t; its bottom-right block is S[I']. No diagonal d_i for i outside J appears in M. Each d_j, j in J, appears only in the two opposite entries of the single edge between j_1 and j_2.

Let P_J(d_J)=Pf(M). By the perfect-matching definition of the Pfaffian, this polynomial is multilinear, and the coefficient of prod_(j in J)d_j is exactly ±Pf(S[I']), hence nonzero. To see the coefficient, selecting all s diagonal variables forces the s disjoint matched edges j_1 j_2; the remaining perfect matchings are exactly those in I', with common sign factor. The standard identity det(M)=Pf(M)^2 holds in every characteristic. One elementary justification is to prove it for generic alternating matrices over Q by exterior powers and congruence to 2×2 alternating blocks; the equality of integer-coefficient polynomials then specializes to any field, including characteristic two.

Whenever K>=k, rank M<=2(n−k). Therefore if s+t/2>n−k then P_J=0 at every diagonal vector with K>=k. After division by its nonzero top coefficient, this is a relation

    prod_(j in J)d_j = sum_(L proper subset J) c_L prod_(i in L)d_i

on the high-nullity family, where the coefficients are fixed and the right side has strictly smaller total degree. This works even if B[J,J] is singular. No invertibility of a chosen principal block of B is assumed.

In particular, for any pair of distinct allowed values at each j, some choice of those values makes P_J nonzero: a nonzero multilinear polynomial with nonzero top coefficient cannot vanish on a product of two distinct field elements in each coordinate (take successive divided differences). Thus if J is shattered by high-nullity binary diagonal states, then |J|+rank S[I]/2<=n−k. This gives a Sauer–Shelah proof of (1) for binary diagonals. The following polynomial dimension argument handles every finite grid.

## 3. Grid interpolation proves the full weighted count

Let E be the high-nullity subset of the product grid. Consider the F-vector space of all F-valued functions on E. Its dimension is |E|. Restrictions of polynomials in the d_i span it: for every point of the full grid use the product of ordinary univariate Lagrange basis polynomials to obtain its indicator, then restrict to E.

On E the polynomial prod_(a in D_i)(d_i−a) vanishes, allowing reduction of any exponent >=q_i to smaller powers. Also, for each J not in G_k the relation in Section 2 allows replacement of the squarefree factor prod_(j in J)d_j by terms of smaller total degree. Consequently, by induction on total degree, every monomial restricts to a linear combination of monomials with exponent e_i<q_i for every i and support in G_k. Indeed if the support J is forbidden, replace the entire squarefree support factor, multiplying by the remaining powers; every resulting monomial has strictly smaller total degree. If some exponent is too large, the coordinate polynomial likewise strictly reduces degree. The empty family E is trivial, as is the case in which the empty support is forbidden (the constant relation 1=0 forces E empty).

For fixed support J the surviving exponents have exactly prod_(i in J)(q_i−1) possibilities. Counting spanning monomials gives (1). Dividing by prod_i q_i gives (2). The family G_k is downward closed because adjoining a coordinate to J lowers the complementary alternating rank by at most two, and hence cannot lower |J|+rank S[I]/2.

If all even principal alternating minors are nonsingular, the condition on J is |J|+2k<=n+1. Since fixed q_i=1 coordinates are never in Z, the event is p−sum_i X_i+2k<=n+1, giving (3).

For a discrete law, write its positive atom masses in nonincreasing order a_1>=a_2>=... with sum 1. The mixture weights w_j=j(a_j−a_(j+1)) are nonnegative and sum to 1 (for infinite support j a_j→0). First choose j with weight w_j and then choose uniformly from the j heaviest atoms. This reproduces the law, and E(1/j)=sum_j(a_j−a_(j+1))=a_1=alpha_i. Choose such mixtures independently for all coordinates. Conditional on the grid, (2) applies, and the independent Bernoulli inclusion indicators mixed over the independent grid sizes have probabilities 1−alpha_i. This proves (4) and the general profile extension to discrete laws. On a field equipped with measurable diagonal entries, the same statement for an atomless component follows by choosing a grid of L independent samples of that component, almost surely distinct, then drawing a uniformly random element and letting L→∞. Splitting a general distribution into its atomic and atomless portions gives the arbitrary-law version whenever these sampling and measurability assumptions hold.

## 4. Sharpness: exact transitive law on heterogeneous grids

For a transitive tournament put A_ij=1 for i<j and 0 otherwise, over any field. In the natural order, let s_i=sum_(j>=i)x_j, with s_(n+1)=0. The i-th equation Bx=0 becomes

    d_i s_i + (1−d_i) s_(i+1)=0.

If d_i=1, s_i is forced zero; if d_i=0, s_(i+1) is forced zero and s_i is free subject to the other equations; if d_i is neither 0 nor 1, s_i is a nonzero scalar multiple of s_(i+1). The last type can be eliminated, propagating zero/nonzero constraints through a nonzero scalar, without changing nullity. Thus K is exactly the number of zero runs in the word of retained symbols 0 and 1, ignoring all other symbols. More explicitly, collapse the invertible adjacent scalar relations; the remaining constraints are s_i=0 for symbol 1, s_(i+1)=0 for symbol 0, and the final sentinel is zero. Each start of a zero run leaves one free variable, and no other variable is free. This works also for an empty retained word.

Suppose every random alphabet contains both 0 and 1. Arrange the r fixed coordinates first, and choose their diagonal pattern 0101... (starting with 0). If r=2a, they contribute a zero runs and end in 1. If r=2a+1, they contribute a+1 zero runs and end in 0. For the random coordinates, the events of retention in {0,1} are independent with probabilities 2/q_i; conditional on the retained indices, the bits are independent fair. If h symbols are retained, the map from the h-bit word to its h successive differences from the initial sentinel (the preceding fixed bit, or 1 if r=0) is bijective by cumulative XOR. So the number Y of successive changes has Binomial(h,1/2) law. Starting at 1, the number of new zero-run starts is floor((1+Y)/2); starting at 0 it is floor(Y/2). Combining both fixed-prefix cases yields

    K =_d floor((r+1+Y)/2).

Thinning independent retention indicators by the independent fair change bits gives Y exactly the Poisson-binomial sum with parameters 1/q_i. This is equality in (3) at **every threshold**, simultaneously, for arbitrary alphabet sizes (with 0 and 1 available). If a specified fixed coordinate set is not a prefix, order the transitive tournament so those coordinates form the prefix; this is a sharpness example, not an assertion that arbitrary prescribed fixed values attain equality.

For full fair binary randomization this specializes to

    Pr(K>=k) <= 2^(-n) sum_(j>=k) binom(n+1,2j)
              = 2^(-n) sum_(h=2k−1)^n binom(n,h),        (5)

with equality for transitive A. This proves the previously diagnostic-only full stochastic conjecture. The identity follows by Pascal's rule on each even term (and for k=0 the sum is all 2^n). The earlier equality proof in the binary mean theorem shows the transitive tournament is the unique maximizer of the mean and thus the unique tournament attaining all upper tails simultaneously. For p>=1 fair randomized coordinates with r=n−p fixed, the sharp mean is

    E K <= (2n−p+1)/4.

Indeed parity of Bin(p,1/2) is fair, so averaging the floor subtracts 1/4. This improves the earlier partial bound by 1/4; more importantly (3) gives the optimal entire law. If p=0, K<=ceil(n/2).

## 5. Consequence for the central success-tilted parity experiment

Recall the exact affine representation from the preceding note: B=A+diag(d+c), Bx=d. Conditional on central success at |x|=m and the pool of m actual plus g independent Poisson(m) ghost vertices, the actual diagonal coordinates are independent fair and ghost diagonal coordinates fixed. This is true after conditioning on the whole tournament and the marked actual support, without any assumption on its distribution. Therefore the exact uniform conditional nullity bound is now

    K <=_st floor((g+1+Bin(m,1/2))/2).                     (6)

It survives averaging over the iid host and the success conditioning. In particular the conditional mean is at most g/2+m/4+1/4, and (6) provides sharp finite-sample quantiles, not just an exponential upper estimate. Averaging the independent ghost count G~Poisson(m) gives a single explicit upper-tail law floor((G+1+Bin(m,1/2))/2), where the binomial can be taken independent of G.

This remains a rank constraint, not a local atom bound for the weight of the affine solutions. The high-nullity proof does not rule out low-dimensional constant-weight fibres or balanced/complementary coordinate classes. The homogeneous pair fixed-pool counterexample in the preceding manuscript still applies. The outstanding proof obligation is to derive actual count smoothing for iid pools/central Palm law (e.g. positive mass of weighted compressed surplus or high dual distance), or an alternative uniform estimate of a_m.

## 6. Reproduction and scope

[Python diagnostic](check_sharp_diagonal66.py.gz), raw Git blob e7697cf3d3543465d286010c60e56fa23b37360a, compressed blob 3f74b382cc6b1b0d738bca35efbb03a9a0c7d54e: exact modular elimination and recursive signed Pfaffians; 1,440 grid cases (800 arbitrary matrices over F2,F3,F5,F7, 140 transitive heterogeneous-grid sharpness cases, 500 binary tournament partial grids), plus 800 mixed-difference/Pfaffian leading-coefficient checks. PASS. Run gzip -dc check_sharp_diagonal66.py.gz > /tmp/check_sharp_diagonal66.py && python /tmp/check_sharp_diagonal66.py. The earlier exhaustive binary diagnostic additionally checked all 33,867 labeled hosts through order six, 2,131,018 complete diagonal states, including all upper tails.

[Lean scalar and bijection interface](SharpDiagonal66.lean.gz), raw blob c016d6a6b1f0bf101abc229c8aa2eee1354ad2e3, compressed blob 5f100e22c9c86d3a5d4617a26bd3701e2c947456: Lean 4.36.0-rc2 with --error=hasSorry exits zero; 13 explicit axiom reports, standard propext, Quot.sound, Classical.choice only. Covers literal binary multilinear evaluation/top coefficient, doubled-order and support arithmetic, profile monotonicity, threshold conversion, both inverse identities of adjacent-difference map, run-start identities and length. General Pfaffian rank argument, interpolation dimension and distribution mixing are prose, not claimed end-to-end formalized.

Scoped literature check 2026-12-14: searched random diagonal rank/nullity of fixed tournaments, diagonal completion and skew rank, polynomial/Pfaffian shattering. Related work on [Seidel tournament determinants](https://www.sciencedirect.com/science/article/pii/S0024379524004324) proves the odd-square even-minor fact; [Balachandran–Bhattacharya–Sankarnarayanan](https://arxiv.org/abs/2108.10871) treats a different symmetric/skew tournament-associated matrix ensemble with zero diagonal; [No short polynomials vanish on bounded rank matrices](https://doi.org/10.1112/blms.12819) studies determinantal/Pfaffian ideals in generic matrix spaces. No matching sharp diagonal-grid stochastic law was located in this bounded search. Novelty is not yet independently cleared. The theorem is new relative to the dossier, and independent mathematical review is requested. No change in original verified solution count; Conjecture 9.1 remains open.
