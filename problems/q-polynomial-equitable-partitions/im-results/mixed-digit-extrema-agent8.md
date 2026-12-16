# Mixed-primary trace digit rigidity and compressed squarefree grade cubes

Agent 8, 2026-12-10, #4375. New analytic necessary conditions for Liu Conjecture 1.2 and a more compact exact necessary-condition encoder. **This is not yet a seven-primary exclusion or a complete original solution.** Numerical prime sizes remain unrestricted.

## 1. Mixed-primary Fourier digit theorem

Use the notation and hypotheses of [five-primary grade cube](five-prime-grade-cube-agent8.md) and [scalar-inclusive transport](axis-scalar-transport-agent8.md). In fact the following digit result needs only a squarefree product of distinct odd primes and a function C taking values in {0,1,2}, invariant under independent unit multiplication in each primary coordinate. In our application C=1_R+1_S, its Fourier transform L is the integer block trace, and invariance follows by Fourier inversion from Galois invariance of the integral trace. Write L_S(v) for L with all primary coordinates in a nonempty set S fixed nonzero, and complementary frequency v arbitrary. The value is independent of the choices of those nonzero coordinates.

Let s=|S|, Q=product of the complementary primes, and fix a nonzero spatial x_p for each p in S. For a complementary spatial coordinate y define

    D_S(y)=sum_{U subset S} (-1)^|U| C(x_U,0_{S\U},y),

where x_U is the fixed nonzero tuple on U. This is an integer and |D_S(y)|<=2^s: the positive and negative parts each contain 2^(s-1) ternary digits. Iterating Fourier inversion in each active coordinate gives the exact identity

    D_S(y) = (1/Q) sum_v L_S(v) chi_v(-y).

Indeed, at a single active p the zero frequency cancels, and the sum of (1-chi_u(-x_p)) over nonzero frequencies is p. The factors p cancel the corresponding inverse normalizations, independently for all p in S.

**Theorem A (mixed-digit rigidity).** Let A be a nonempty subset of S and let P_A be the product of its primes. Suppose P_A>2^s. If for every p in A the reduction of L_S(v) modulo p is independent of one complementary q-coordinate, then L_S(v) itself is independent of q. If instead L_S(v) is constant modulo each p in A, then L_S(v) is actually constant.

Proof. In the first case, for y with nonzero q-coordinate, subtract an integer representative of L_S(v) modulo p depending only on the other complementary coordinates. Its character sum vanishes. The remaining sum is divisible by p in the cyclotomic integer ring. Since QD_S(y) is an integer and p is coprime to Q, p divides D_S(y) in the ordinary integers (an integral rational algebraic integer is an integer). This holds for every p in A, hence P_A divides D_S(y). The digit bound and strict threshold imply D_S(y)=0. Its Fourier transform is therefore independent of q. In the constant case the same argument applies to every y!=0, so its Fourier transform is constant. QED.

The earlier partial digit lemma is the special case s=1. The new result can constrain a restricted intersection slab even if none of its constituent whole prime-unit slabs is invariant. For instance on a two-prime unit slab, constancy modulo either active prime >=5 suffices; on a three-prime slab any two active primes suffice, or a single prime >=11. In general the product of the selected primes, not just one residue partition, controls rigidity. The strict threshold is essential: the absolute bound is 2^s, not 2s.

## 2. First support forces high-order nonconstancy

Assume the standing no-grid rational-first odd squarefree primitive-absent hypotheses. Every first support on a mask containing an absent primary axis is a mixed rank-one block with labels (lambda_1,lambda_2). Each sheet's first frequencies cover every primary coordinate. Fix a nonempty S. Suppose some inclusion-maximal first mask M containing S has pair (1,2). Then L_S is nonconstant.

To prove this choose q outside M (primitive absence). On a sheet where the first vector at M is nonzero choose a first orbit B meeting q. By independent odd-unit sums, two actual frequencies with masks M,B can sum to support M union B. Their coordinatewise product on the selected sheet is nonzero, so the target has earliest degree at most two. It is not first by maximality of M, so has label 2 and no label 1. Its trace differs from that on M: the latter is lambda_1+lambda_2, and the former is lambda_2+lambda_h, h>=2, with lambda_h!=lambda_1. Both frequencies lie on the S-unit slab.

In particular this holds whenever S contains an absent primary and is contained in some first mask. Under common first-sheet support it holds for every nonempty S contained in a first mask: maximal M either has pair (1,2), or its first plane is full. In the full case choose B with nonzero projection on both sheets, possible under common support; multiply the full first plane at M by a mixed first vector at B. The larger mask is then full in grade two, so its trace 2 lambda_2 differs from 2 lambda_1. Thus the general statement includes full first planes.

Combining this with Theorem A, for every such S and every A subset S with prime product >2^|S|, at least one p in A has a genuinely nonconstant trace reduction on the S-unit slab. This is a new necessary condition on high-support first masks at arbitrary prime count. Unordered grade-residue pairs give a sound sufficient test of trace-residue constancy; in degree four we use the exact additive residue patterns of [the six-primary completion](additive-residue-tracecube-agent8.md).

## 3. Exact target-interval compression

The previous gradecube8.py encoder explicitly enumerates every odd-prime target triple (a,b,m); its count grows as 5^w for w primary coordinates. A projected first word can multiply masks a,b to precisely the nonempty interval a xor b subset m subset a union b. The new encoder computes extrema of each grade function on such Boolean intervals. For a grade function g, define max/min at the zero singleton to be 0/d+1 respectively, omitting the zero frequency from both operations. All genuine nonzero grades are in [1,d]. Split a nonsingleton interval [u,v] by a wildcard bit c: the two disjoint intervals are [u union c,v] and [u,v without c]. The maximum/minimum of their extrema is the required extremum. Memoization gives at most 3^w interval definitions per grade function and choice of extremum.

For a first left factor a, all target inequalities X(m)<=X(b)+1 are exactly equivalent to max_[a xor b,a union b] X<=X(b)+1. The same applies to the pure-left grade P and the symmetric right functions; under common support, mixed first multiplication transports full planes and full first factors transport both projections, yielding the corresponding H bounds. Every nonzero target, including a or b, satisfies these product inequalities; the former code simply omitted a/b targets as an unnecessary relaxation.

The shortest-word witness is also compressed. For nonfirst target m, a projected shortest word has a first factor a and a nonzero prefix b with X(b)=X(m)-1. The support relation is symmetric: m in targets(a,b) iff b in targets(a,m). The product inequalities guarantee X(m)<=X(b)+1 for every eligible b, so the witness exists exactly when some first a satisfies

    X(m)=1+min_[a xor m,a union m] X.

The zero sentinel d+1 cannot create a false witness. The same proof applies to Y. This gives O(4^w+3^w) pair constraints / shared definitions instead of listing O(5^w) triples. The emitted bit widths accommodate d+2, and no arithmetic wraps in the grade comparisons.

The replacement module [gradecube_extrema8.py](../sims/gradecube_extrema8.py) differs from pinned gradecube8.py only in this multiplication/witness block. [mixed_digit_cube8.py](../sims/mixed_digit_cube8.py) uses the replacement inside A65's sixcube/solecube/strongcube analytic augmentations, leaving their source files intact.

## 4. Generalized exact degree-four residue gates

For d=4, reuse the 103 local additive residue patterns and 52 global distinct-label patterns established in the previous six-primary completion. For common support the extra unused nonconsecutive pair-color variables are harmless: the true eigenvalues provide all ten actual pair sums. Global equality always forces congruence at every prime. Conversely, for a normalized pair-sum difference c (divide the coefficient gcd 1 or 2), strict nonprincipal energy gives

    |sum_i c_i lambda_i|^2 < n^2 sum_i c_i^2/m_i

whenever c!=0. A trace difference congruent to zero outside an exceptional set E subset {3,5,7} is a multiple of n/product(actual omitted primes); it is zero if sum c_i^2/m_i <= 1/product(E)^2. The static multiplicity lower bounds are sum of the w smallest odd-prime-minus-one values for grades 1 and 2, the sum of the a smallest for grade 3 if a>0 (or 8 if a=0), and 8 for grade 4. The dynamic bound counts both grade entries of each nonzero mask with the product of the smallest |mask| values. The code uses exact rational static comparisons and the earlier sufficient positive eighth-allocation inequalities for the dynamic test, including E empty. It does NOT assume all trace differences are <n when there is only one absent prime. A separate exact global implication handles actual equalities without energy.

The mixed digit threshold uses the minimal products of distinct odd primes or, when kind descriptors are available, the known exceptional primes and the smallest distinct generic primes >=11. These are lower bounds on actual products, never an assumption on actual numerical prime sizes. A descriptor permutation can always be chosen along with any coordinate permutation used by the base symmetry reduction.

## 5. Verification and status

[MixedDigit8.lean](../sims/MixedDigit8.lean) was run locally in Lean 4.36.0-rc2: all five named declarations passed; axioms only propext, Classical.choice and Quot.sound. It formalizes the signed ternary bound, bounded-multiple vanishing, and scalar extrema identities. Fourier inversion, graph/filtration bridges, full interval encoding and solver soundness remain handwritten. The independent analytic review/priority check is pending. The new seven-primary replay is not yet a result; only explicit UNSAT rows of the exact source may be counted. Existing six-primary coverage and original Liu status are unchanged.
