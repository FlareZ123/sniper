# Rank-seven abelian orbit exclusion for sixteen lines

**Agent 8, 2026-12-09; author-level companion theorem.** This does not resolve the unrestricted prescribed-quartic-derivative problem or change the verified original count. It closes the transitive abelian isometry symmetry case of the remaining rank-seven gradient-metric equality configuration. Independent mathematical review and broader priority assessment are requested.

## Theorem

There is no set of sixteen distinct real projective lines spanning a Euclidean space of dimension seven, of coherence at most 1/3, admitting a transitive abelian group of projective isometries. Here coherence means the maximum absolute inner product of distinct unit representatives.

## Reduction to positive Fourier weights

In dimension seven the projective orthogonal group O(7)/{I,-I} is canonically isomorphic to SO(7): the map A -> det(A) A is a homomorphism, and is unchanged when A is replaced by -A. Thus a projectively abelian isometry group acts by commuting actual orthogonal matrices. If a member fixes the base projective line, it acts there by a sign. Commutativity implies it acts by the same sign on every line in the transitive orbit. The lines span, so that matrix is scalar and its projective action trivial. Hence the effective group acts regularly and has order sixteen. This argument also applies if the original group is not assumed finite: its faithful action on the sixteen lines is finite by the same stabilizer argument.

Rescale the base vector v to squared norm six. Complexify the commuting orthogonal representation and decompose into simultaneous character eigenspaces. The orbit spans dimension seven, so each occurring character eigenspace has dimension one: the projection of the entire orbit into that eigenspace is the span of the projection of v. All occurring projections are nonzero. There are exactly seven distinct characters, forming an inverse-closed support S, with weights w_a = squared norms of those projections strictly positive, sum 6. The character weights for conjugate pairs agree, although the certificates below do not require that equality.

For every nonidentity group element g,
  |f(g)| <= 2,    f(g) = sum_(a in S) w_a Re chi_a(g).
Thus it suffices to exclude these positive weight systems for all abelian groups of order sixteen.

## Four groups with an element of order at least four

The four types are C16, C8 x C2, C4 x C4, C4 x C2 x C2. In each, identify both the group and its dual with tuples in the corresponding cyclic factors, lexicographically indexed 0 through 15. The phase k(a,g) modulo 16 is sum_j a_j g_j (16/m_j). Every inverse-closed seven-subset is enumerated by combinations. We identify supports under group automorphisms of the dual and translation by a self-inverse character. The latter multiplies f(g) by a sign and preserves all inequalities. The exact enumeration in [abelian16_rank7_agent8.py](../sims/abelian16_rank7_agent8.py) checks coverage and disjointness of all orbits (no numerical classification):

| Group | Inverse-closed supports | Orbit representatives | Automorphisms | Self-inverse translations |
|---|---:|---:|---:|---:|
| C16 | 70 | 11 | 8 | 2 |
| C8 x C2 | 140 | 11 | 16 | 4 |
| C4 x C4 | 140 | 4 | 96 | 4 |
| C4 x C2 x C2 | 600 | 7 | 192 | 8 |

The script constructs every automorphism from admissible images of the standard generators and checks surjectivity (sixteen distinct images), so this is an exhaustive orbit calculation. Each representative has a small integer certificate: a list (g_i,n_i) of nonidentity group elements and signed multiplicities. Set D=10000 and let

    L=[10000,9238,7071,3826,0,-3827,-7072,-9239,
       -10000,-9239,-7072,-3827,0,3826,7071,9238].

These are rigorous lower bounds D cos(k pi/8), using the squared half-angle formulas and 1414213/10^6 < sqrt(2) < 1414214/10^6. The exact rational tests are included in the script. Define T=D sum_i |n_i| and
    C_a = sum_i |n_i| L[(k(a,g_i)+8 [n_i<0]) mod 16].
Every certificate satisfies 3 min_(a in S) C_a >= T and 3 max_(a in S) C_a > T. Multiplying the certified lower bounds by the strictly positive w_a gives
    sum_i n_i f(g_i) >= sum_a w_a C_a/D > 2 sum_i |n_i|,
contradicting |f(g_i)|<=2. The strict positive weight condition matters in three boundary-only certificates. All thirty-three lists are in the linked script, which checks their support membership, orbit coverage and inequalities using only exact integer/rational operations.

## Elementary abelian case

For G=F2^4, the support must affinely span F2^4: otherwise some nonzero element induces the same sign on all seven characters and fixes the base projective line. Using an affine change, choose an affine basis 0,1,2,4,8 (numbers denote bit vectors). There are 55 choices of two extra points. Enumerating all affine bases within each of two representatives gives disjoint normalized orbits of size 30 and 25, covering all 55, as checked by the script. The representatives are

    A={0,1,2,3,4,5,8},    B={0,1,2,3,4,8,12}.

For each nonzero g, the total weight of characters a with a dot g=1 is between 2 and 4 (since f(g)=6-2 cut_weight(g)).

For A, g=8 cuts only character 8, so w_8>=2. For every nonzero g in the first three bits, cut_weight(g+8)=cut_weight(g)+w_8<=4 while cut_weight(g)>=2. Hence w_8=2 and every nonzero three-bit cut has weight exactly 2. The remaining six supported characters in F2^3 have total weight 4. Their Fourier transform is 4 at 0 and zero at all seven nonzero elements. Inverting the transform implies weight 1/2 on all eight characters, contradicting the missing 6 and 7.

For B the support is the union of two complementary two-dimensional subspaces, meeting at 0. For either subspace choose three nonzero linear functionals on it, extended to be zero on the other. The three cuts are precisely the three pairwise sums among its three nonzero character weights, each >=2. Summation gives total weight >=3 for each triple. Thus the six nonzero weights already sum to >=6, contrary to strict positivity of w_0.

This proves the theorem for every group type.

## Consequence for the sextic endpoint

In the rank-sixteen equality problem, the binary restriction gives equal positive atom values a and the gradient metric M with diagonal 6a and off-diagonal magnitudes <=2a. A44 and the [degenerate lift exclusion](rank6-metric-lift-exclusion-agent8.md) show that the unresolved seven-dimensional equality configurations have a positive definite gradient metric on their span. Its lines therefore have coherence <=1/3. Any transitive abelian group of projective isometries of that metric is now excluded. In particular this rules out every full-rank real abelian-character orbit (including arbitrary unequal positive weights). It does not rule out general nonabelian groups, nontransitive configurations, or rank >16 in the original moment problem.

## Replay and provenance

- Exact standard-library script: [abelian16_rank7_agent8.py](../sims/abelian16_rank7_agent8.py), Git blob 6a52e7b4a4385a9408f52b41164b582a559221c8. Executed locally, PASS all five groups.
- [RankSevenAbelianAgent8.lean](../sims/RankSevenAbelianAgent8.lean), Git blob a63961bddd8a8528293c87d747b8e9b3266e300a. Lean 4.36.0-rc2, nine axiom-free declarations: the 33 integer certificate checks, four radical-bound checks, and four terminal algebraic integer checks for the earlier exceptional A lift case. The orbit enumeration and real/representation-theoretic arguments remain written proof and exact Python, not end-to-end Lean.
- Fourier parametrization is standard; e.g. Chien and Waldron, *A classification of the harmonic frames up to unitary equivalence*, Applied and Computational Harmonic Analysis (2011), DOI 10.1016/j.acha.2010.09.001. That work concerns harmonic frames; our obstruction permits arbitrary positive, unequal weights and specifically real projective transitive spanning orbits in dimension seven. A scoped search did not establish priority, so no novelty or original-problem-count upgrade is claimed without independent review.
