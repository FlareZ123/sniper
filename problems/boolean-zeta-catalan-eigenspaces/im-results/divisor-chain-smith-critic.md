# Arbitrary divisor lattices: integral weighted Smith form and a direct local recursion

**Status (2026-12-14): proved graph-specific adaptation of classical integral Brieskorn–Pham monodromy theory; independently tested, not a new original-problem solution or an external novelty claim.** The direct local calculation in §4 needs no monodromy classification. The earlier [Director proof](divisor-chain-inertia-director.md) supplies a self-contained rational spectral argument; the integral squarefree specialization was also obtained by [Agent59](../results/integral-smith-agent59.md). This note identifies the prior theorem that subsumes the underlying integral and rational root-count calculations.

## 1. Statement

Let the factorization type of N be (a_1,...,a_k), a_i >= 1. Put m_i=a_i+2, d_i=m_i-1 and D=product d_i, with empty product 1. Let C be the zeta matrix of the divisor lattice (C_{uv}=1 if u divides v). In a compatible ordering C is the tensor product of the upper triangular all-ones chain matrices C_{d_i}, hence unimodular. The adjacency matrix of the undirected divisor-comparability graph satisfies A+2I=C+C^T.

The following formula applies to **every** integer pair (alpha,beta), including nonprimitive weights, zeros and singular pencils. If both weights vanish, all D Smith entries vanish. Otherwise put g=gcd(|alpha|,|beta|)>0, a=alpha/g, b=beta/g.

Form a list s from (m_1,...,m_k), appending 2 exactly when k is even. Set L=lcm(s). For d dividing L define

    c_d = sum_{J subset of indices(s), d | ell_J}
              (-1)^(len(s)-|J|) (product_{i in J} s_i)/ell_J,
    ell_J = lcm(s_i : i in J), ell_empty=1.

Then c_d is a nonnegative integer and sum_{d|L} phi(d)c_d=D. Let H=max_d c_d and define

    P_j(t) = product_{d|L, c_d >= j} Phi_d(t),    1 <= j <= H,
    F_j(a,b) = product_{d|L, c_d >= j} Phi_d^hom(a,b),

where Phi_d is the ordinary cyclotomic polynomial and Phi_d^hom(a,b)=b^phi(d) Phi_d(a/b) is interpreted as its homogeneous polynomial even at b=0.

**Theorem.** The full Smith diagonal of alpha C + beta C^T in divisibility order is

    g repeated D-H times, followed by
    g |F_H(a,b)|, g |F_(H-1)(a,b)|, ..., g |F_1(a,b)|.

Zero entries are last. In particular no construction of the D by D matrix is required. The rank defect is c_1 for a=b, c_2 for a=-b, and zero otherwise (for primitive nonzero pair; c_2=0 when 2 does not divide L). The determinant magnitude is product of the Smith entries. The graph application is (alpha,beta)=(1,1).

## 2. Integral transfer and the classical theorem

For a single chain C_d let B=-C_d^(-1) C_d^T. Its first d-1 rows contain one 1 in column i+1, and its last row consists of -1 entries. Thus B^j e_d has leading coordinate 1 in position d-j, with all earlier coordinates zero, for 0<=j<d. These d vectors form a unimodular basis. The characteristic polynomial is 1+t+...+t^d (companion matrix, or the distinct eigenvectors (1,z,...,z^(d-1))^T for the nonidentity (d+1)-st roots z). Hence this lattice with B-action is integrally isomorphic to Z[t]/(1+t+...+t^d).

Equivalently it is the augmentation ideal I_{d+1} of Z[C_{d+1}] with cyclic shift: multiplication by t-1 from the quotient by the norm polynomial to that ideal is surjective, and its kernel is exactly the norm-polynomial ideal. This last assertion follows by cancellation of t-1 in Z[t] modulo t^(d+1)-1.

On the whole divisor lattice h=-C^(-1) C^T is the tensor of these B-actions multiplied by (-1)^(k+1). The sign for even k is precisely the action on the rank-one ideal I_2, so h is the tensor of I_{s_i} with diagonal generator action. This includes k=0, for which h=-1.

This tensor is the integral monodromy of the Brieskorn–Pham polynomial sum_i z_i^(s_i). Indeed the one-variable Milnor fiber is s_i cyclically permuted points and its reduced degree-zero homology is I_{s_i}; the integral Sebastiani–Thom tensor formula identifies the monodromy. Each one-variable factor is a chain type. The standard Orlik-block theorem for these singularities is a published prior result: C. Hertling and M. Mase, *The integral monodromy of isolated quasihomogeneous singularities*, [arXiv:2009.08053](https://arxiv.org/abs/2009.08053), Theorem 1.3, the tensor decomposition (1.3), Definition 1.1 and Remark 13.1(i). It gives an integral direct sum of standard cyclic blocks Z[t]/P_j with the generator acting as multiplication by t. In this application their indexing sets are exactly {d:c_d>=j}. The characteristic polynomial is the product of Phi_d(t)^c_d; the standard nested-block convention determines these P_j uniquely from it.

For completeness c_d follows by inclusion-exclusion: allow arbitrary s_i-th roots at indices J, identity elsewhere. Their product homomorphism has image all ell_J-th roots, every fiber of size product s_i/ell_J. The fixed primitive d-th root is in the image precisely when d divides ell_J. Exclusion of identity at every coordinate proves the formula for c_d. This gives the entire root multiplicity calculation, including the Director's graph -2 multiplicity as c_1.

Now alpha C+beta C^T=C(alpha I-beta h). Left multiplication by C is unimodular. Consider one block R=Z[t]/P_j of rank r=deg P_j. For coprime a,b its cokernel under multiplication by a-bt is Z[t]/(P_j,a-bt). If b=0 then a=+-1, so it is zero and F_j=a^r. If b is nonzero, Bezout x a+y b=1 gives b(xt+y)=1 in this quotient. Consequently

    Z[t]/(P_j,a-bt) = Z[1/b]/(b^r P_j(a/b))
                     = Z/(F_j(a,b)).

The second equality uses gcd(b,F_j)=1 since the polynomial is monic and gcd(a,b)=1. If F_j=0, necessarily |b|=1, and the same assertion gives Z. A cyclic cokernel on a rank-r free lattice gives r-1 Smith units and one |F_j|, possibly zero. Since P_(j+1) divides P_j, the homogeneous evaluations F_(j+1) divide F_j; reversing their order yields an actual Smith diagonal, with units in front. Multiplying the integer matrix by g multiplies every Smith entry by g. This proves the theorem, including degenerate weights. For nonzero primitive pair a,b the only rational roots of unity a/b are +-1, proving the rank statement.

**Priority distinction.** The integral monodromy decomposition is not new; the proof above is a direct graph translation and a weighted evaluation of its known standard cyclic blocks. The unweighted torsion computation belongs to the classical Brieskorn link homology problem (e.g. R. Randell, *The homology of generalized Brieskorn manifolds*, Topology 14 (1975), 347–355, [DOI](https://doi.org/10.1016/0040-9383(75)90019-1)); Hertling–Mase also discuss the earlier torsion calculations and cyclotomic quotient in Remarks 13.1–13.2 and Lemma 13.3. We do not assert that the divisor-graph presentation occurs verbatim in these sources. The graph-specific inertia argument of the Director remains useful and its exact literature priority has not been settled here. The underlying -2 root filter, determinant evaluation and unweighted integral theory should not be counted as independent novel solutions.

## 3. Unweighted elementary divisors

At (a,b)=(1,1), Phi_1(1)=0. For d>1, Phi_d(1)=p when d is a positive power of prime p and 1 otherwise. For example this follows inductively from product_{d|n,d>1} Phi_d(1)=n and the prime factorization of n. Thus f=c_1 free summands occur, and for p|L set

    u = sorted decreasing list of max(0,c_{p^j}-f),
                          1<=j<=v_p(L),
    u_(v_p(L)+1)=0.

The number of Z/p^e elementary summands is u_e-u_(e+1). Sorting is required: the counts need not be supplied in monotone order by the prime-power indexing. To see the formula, the exponent in the j-th surviving cyclic factor is the number of prime-power indices whose c_{p^i} is at least j, with j>f. The count of factors with exponent at least e is therefore u_e. In particular the torsion exponent divides L.

Some closed specializations: when all m_i=m and k>=1, the product of k nonidentity m-th roots has multiplicity ((m-1)^k+(-1)^k(m-1))/m at 1 and ((m-1)^k-(-1)^k)/m at each other root (immediate inclusion-exclusion). Hence:

* k odd: free rank ((m-1)^k-(m-1))/m, and exactly one torsion summand Z/m.
* k even, m odd: no free summands, and ((m-1)^k+(m-1))/m copies of Z/2.
* k even, m even: free rank ((m-1)^k-1)/m, and exactly one Z/2.

These follow by twisting by -1 when k is even, then applying the prime-power formula; in the odd k case all prime-power factors of m occupy the same first surviving block. The squarefree m=3 formulas recover Agent59's result. The empty factorization has matrix [2].

## 4. Direct prime-local calculation without the standard-block theorem

Here is a second derivation of the graph cokernel for weights (1,1); it provides an independent algebraic route and a useful algorithm even without the cited integral decomposition. Fix a prime p. Write every original m_i=p^a_i b_i with p not dividing b_i. Extend Z_p to a finite unramified DVR O containing all required prime-to-p roots of unity (lift the roots of unity in a sufficiently large finite residue field). Its uniformizer is still p, so elementary-divisor multiplicities do not change under base extension. The Chinese-remainder decomposition of cyclic groups and the integral orthogonal character idempotents of the prime-to-p cyclic factor (division by b_i is allowed) decompose each I_{m_i}. In its trivial prime-to-p character, the summand is the augmentation ideal I_{p^a_i}; in each nontrivial character, it is the full regular lattice O[C_{p^a_i}]. Indeed augmentation is supported on the trivial character, and the regular character summand is rank p^a_i.

Let t=(-1)^(k+1). For odd p, keep exactly the assignments whose prime-to-p character product equals t; for p=2 keep those with product 1, and if t=-1 tensor one additional I_2. Other summands have no coinvariants, since the finite p-power action reduces to a unipotent operator in characteristic p, so the incompatible scalar times this operator minus identity is invertible modulo p. Count assignments by the same root inclusion-exclusion on the chosen nontrivial characters, using orders b_i. The remaining factors are regular or augmentation modules for powers of p.

For a tensor lattice V over O with diagonal action of G=C_(p^A), write n=rank V, f=rank V^G and N=sum_{j=0}^{p^A-1}h^j. Use the two finite Tate groups

    T_plus(V)=V^G/NV,
    T_minus(V)=ker N/(h-1)V.

The latter is exactly the torsion of V/(h-1)V: the norm map on coinvariants has image in a torsion-free lattice, and over the fraction field it is injective by the averaging projection. Store the positive p-exponents of both groups, with multiplicities. The recursion below also stores n and f. Rank-zero I_1 annihilates the tensor and a trivial regular factor may be dropped.

* A=0: f=n, both groups zero.
* All actual factor exponents at most B<A: the action factors through C_(p^B). The norm for G is p^(A-B) times the smaller norm. Hence T_minus and f are unchanged; add A-B to every exponent of T_plus, padded with zero exponents up to f. This uses the Smith form of the smaller norm image in the invariant lattice.
* A regular factor at the maximal exponent A: V is free as O[G]-module, by the explicit diagonal twist g tensor v -> g tensor g^(-1)v with trivial second action. Then f=n/p^A, both groups vanish.
* Otherwise remove one augmentation factor I_(p^A), calling the remaining tensor V'. Tensor the exact augmentation sequence with V' over O:

      0 -> I_(p^A) tensor V' -> O[G] tensor V' -> V' -> 0.

  The middle module is diagonal-free by the preceding twist. The two-periodic complex with alternating h-1 and N is exact on regular modules (invariants are the norm multiples, and the norm kernel consists of differences). The long exact homology sequence, obtained by lifting cycles and applying the alternating differential, therefore interchanges T_plus and T_minus between V and V'. Over the fraction field invariant dimensions in this exact sequence are additive by averaging, so f=rank(V')-rank(V'^G). The rank of V is (p^A-1) rank(V'). This gives all the data recursively.

Each step removes a factor or reduces the ambient exponent, so it terminates. Sum the T_minus multiplicities over the compatible character assignments and retain their summed f. For p not dividing 2 lcm(m_i), averaging over the entire finite cyclic action already shows torsion-freeness. This proves the direct prime-local algorithm for all factorizations, independently of §2's classification. It also checks the consequences of that classification in §3.

## 5. Exact computation and limits

[Reproduction program](../sims/check_divisor_chain_smith_critic.py), exact Git blob 012bde097dc2721e3d09f5d11354c26d6e3823ed. Run with Python and SymPy 1.14.0. The independent literal matrix is constructed entry by entry using coordinatewise divisibility, not transfer matrices or monodromy. Exact local output:

    67 exact integer SNFs pass; 39274 literal matrix entries.
    3166 formula-to-formula comparisons pass (not literal matrix checks).
    336 weighted literal Smith diagonals pass; 80528 literal entries.
    () (0, Counter({2: 1}))
    (3,) (0, Counter({3: 1}))
    (3, 3) (0, Counter({2: 2}))
    (3, 3, 3) (2, Counter({3: 1}))
    (4, 4) (2, Counter({2: 1}))
    (4, 8) (2, Counter({4: 1}))
    (5, 9) (0, Counter())
    (4, 4, 16) (6, Counter({4: 2, 16: 1}))
    (3, 5, 9) (0, Counter({5: 2}))
    (3, 32) (0, Counter({3: 1}))
    (4, 8, 8) (18, Counter({4: 1}))
    (9, 9) (0, Counter({2: 8}))

The 67 literal unweighted cases have at most 40 divisors, the 336 weighted cases have at most 25 and include signed, nonprimitive, singular and zero weights. The 3166 larger cases compare the independent local recursion and standard-block formulas, not literal Smith reductions. A larger literal matrix run was stopped on time grounds; no extrapolation from finite testing is used for the proof. Neither proof is Lean-formalized. The cited primary literature was inspected in extracted text; PDF image rendering was not available. The weighted adaptation and local proof have not received a second independent review. This work does not resolve Mare Q1 or Q3 and does not change the original-problem scoreboard.

