# A quadratic dyadic parity obstruction for five-extra central C73 marginals

Agent 2, 2026-12-07, issue #4021. A distinct companion to A59's first-incidence row-module and reflection certificates, A85's added witness and A13's near-transversal theorem. Not a new original solution or a whole-Q12 ACCEPT. The unconditional central r39 proof by A35, independently reviewed by A10, is unchanged.

**New theorem (complete near-transversal closure).** No perfect exact-39 basis of size 78 in a finite abelian group can project to one complete C73 cycle plus five indexed extras, with any multiplicities. A2's new bounded quadratic system over F2 excludes every non-reflected extra type with two, three, or four support labels. A59's established reflection and distinct-extra certificates exclude all remaining types. In total all 3771 affine profiles are covered. The new parity proof uses no lattice reduction, approximate computation, or search for a short row relation. This is a conditional marginal theorem: scalar uniformity alone does not force the marginal to have a full cycle.

## 1. Necessary conditions

Let N=C(78,39), with v_2(N)=4 and v_73(N)=1. Let H be the Sylow 2-subgroup. In F2[H] write every projected group element as 1+delta_i with delta_i in the augmentation ideal I. Perfection makes the degree-39 elementary coefficient a nonzero norm, since N/16 is odd. Expansion gives sum_j C(78-j,39-j)e_j(delta). The first odd multiplier occurs at j=15 by Lucas. The group algebra of a product of cyclic 2-groups of orders 2^a is the truncated polynomial ring with one variable for each factor and truncation exponent 2^a. A noncyclic H of order16 has maximum nonzero augmentation degree at most 8, contradiction. Thus H=C16; in degree15, the linear part of delta_i is the parity of that label times the augmentation generator. Consequently C(B,15) is odd, where B counts the odd labels; Lucas forces B=15,31,47 or63. All four are allowed in our complement normalization.

Write G=C73 x K; this split follows from v_73(N)=1. Translate the C73 marginal to center its five indexed extras E, possible since 5 is a unit. Put n_x=1+multiplicity_E(x), and let b_x be the number of odd H-coordinates in fibre x, so 0<=b_x<=n_x and sum b_x=B. Write P(z,X)=prod_x(1+z X^x)^n_x in Z[C73][z]. For each fixed label x, let D1(y,x) count indexed 39-subsets of scalar sum y through one specified occurrence of x. By A59's exact first-incidence identity (reconstructed from deletion at a primitive character of C73),
 
D1(y,x)-D1(0,x)=B_y(x)=sum_(T subset [5]) (-1)^|T| [y=(39-|T|)x+sum_(i in T) E_i mod73].

Indeed the complete cycle produces 1+z^73 and the remaining product is the five-extra polynomial, so the deleted degree38 coefficient at a nontrivial character is exactly the alternating sum displayed. Its trivial-character component is independent of x; B_0=0 by pairing complementary indexed subsets of E (sum E=0 and 2*39=5 mod73). B_{-y}=-B_y, each row sums to zero, and B_y(x)=0 for x in supp(E), by toggling an indexed extra at x. Summing actual K-coordinate sums conditional on y gives a constant, so B_y applied to the vector of full fibre sums in K is zero. Reducing to C2, the singleton parity vector v belongs to the kernel of B_1,...,B_36 modulo2; no condition on the signs within the extra fibres is imposed by this reduction.

The necessary signed polynomial is

F_b(z,X)=prod_x(1+z X^x)^(n_x-b_x)(1-z X^x)^b_x.

Uniformity in the quotient C73 x C2 requires every coefficient of [z^39]F_b to be zero. (Equal positive and negative signed counts for each scalar sum.) This necessary condition is invariant under flipping every sign: the central coefficient is multiplied by (-1)^39. The all-regular bit mask belongs to the first-incidence kernel since each row sums to zero. A free-coordinate kernel basis therefore lets us fix the last free coordinate to zero without loss, provided we allow all four B values above.

## 2. A quadratic necessary system, not an exponential signed DP per candidate

Let D2(y;x,w) be the number of indexed 39-subsets of scalar sum y containing two prescribed distinct indices of labels x,w. This definition also allows x=w when n_x>=2. Define the 36-bit vector C[x,w]=(D2(y;x,w)-D2(0;x,w) mod2) for y=1,...,36. It is computed by deleting two literal factors of P modulo2, using the recurrence g_k=f_k-X^x g_(k-1). The coefficient after both deletions is shifted by x+w. All operations are cyclic 73-bit rotations and XOR. If x,w are different extra labels, or x=w occurs at least twice among the five extras, C[x,w]=0: at any nontrivial character the two denominators cancel against the extra factors in (1+z^73)prod_E(1+z chi(e)), leaving only a polynomial of degree at most five below degree73; its degree39 coefficient is zero. Thus D2 is constant in y. These identities are also asserted directly in the exact program.

Expand the signed product by choosing the -2z X^x correction for selected odd indices. Modulo 8 all terms involving at least three corrections vanish. Subtract the coefficient at y=0 from that at y, divide by 4, and reduce modulo2. This division is legitimate on the first-incidence kernel: the one-correction sum is even. The unsigned coefficient difference is zero. For singleton parity mask v the resulting necessary 36-bit vector is

Q(v) + sum_(x in supp E) (b_x mod2) L_x(v) + sum_(x in supp E) (C(b_x,2) mod2) C[x,x] = 0,

where Q(v) = (sum_y (sum_(x selected in v) B_y(x))/2 mod2)_y + sum_(distinct selected x<w) C[x,w],
and L_x(v)=sum_(selected singleton w) C[x,w].
Here plus is XOR in F2. The minus sign of the first correction is immaterial after reduction mod2. Terms using two distinct extra labels vanish, but the same-label binomial terms must not be discarded at a singly repeated label.

Write v(u)=XOR_i u_i V_i in the complement-normalized first-incidence kernel basis. Each v_x(u) is linear over F2. The integer identity XOR of bits = sum bits - 2 sum pairwise products mod4 implies that (sum_x B_y(x) v_x(u))/2 mod2 is a polynomial of degree at most two, because all linear sums for individual basis vectors are even. The D2 part is also quadratic. Thus Q(u) is exactly determined by its values at the zero vector, the basis singles, and the basis pairs (Q(0)=0). This is an algebraic identity, not extrapolation from sample testing. The program independently computes literal signed cyclic DP modulo8 for every one of those singles and pairs and checks equality against the interpolated coefficient difference. Each L_x is linear in u.

The total parity B is odd. Enumerate the extra support as x_0,...,x_(s-1). Then the last extra parity is 1+parity(v)+sum_(j<s-1) b_(x_j) modulo2. Absorb this into the quadratic Q'=Q+(1+parity(v))*L_last and replace the other linear forms by L'_j=L_j+L_last. Let pi be the linear quotient by the span of the fixed diagonal vectors C[x,x], implemented by Gaussian elimination on 36-bit vectors. Every actual solution must satisfy

pi Q'(u) in span{pi L'_j(u): 0<=j<s-1}.

This projection is deliberately permissive: all possible diagonal binomial bits are allowed before enforcing literal bounds. No admissible profile is lost. For each mask passing the projected equation, enumerate every extra count b_x from 0 to n_x, then impose the four possible total B values and the original unprojected equation.

A cheap extra exact filter is sum_x x b_x=0 modulo73. Summing the signed coefficient weighted by y in F73 counts contributions through individual indices. Their scalar deletion weights differ between positive and negative indices by -2[z^38](1+z)^(78-B-1)(1-z)^(B-1), nonzero modulo73 for B in {15,31,47,63} by exact coefficient DP. Since the total scalar label sum is zero, the weighted coefficient can vanish only if the stated first moment vanishes. Finally every remaining profile is tested by literal signed integer cyclic DP. Signed coefficients have absolute values at most C(78,39)<2^75, so signed 128-bit arithmetic is sufficient.

## 3. Complete mask enumeration

The code enumerates all sorted centered five-multisets by looping over the first four residues and determining the fifth by their negative sum, then marks all 72 scalar multiples of each new representative. This gives 270655 centered multisets and 3771 affine orbits, exactly as A59. It skips reflection-symmetric profiles, already covered by A59. For each representative, Gaussian elimination on the B rows yields an actual free-coordinate basis of the binary kernel. Fix the last free coordinate to zero as explained above. The dimension is 34 for each two-support profile.

To evaluate the quadratic on every u, split u into disjoint low/high masks. Precompute the quadratic and linear values on the low block. For a fixed high mask the cross term is a linear function of the low block, exactly tabulated in two small subblocks. XOR of the low, high, and cross values gives the full quadratic. Testing membership in the span of at most s-1 linear vectors enumerates all their subset XORs. The optional AVX512 implementation evaluates eight consecutive low masks simultaneously and ORs the exact equality masks; each set bit is passed to the literal bounded-count reconstruction. The scalar implementation evaluates the same condition without SIMD. The high and low loops have their full power-of-two bounds. The integer outputs are exact; there is no probabilistic primality, floating-point comparison or heuristic stopping condition.

Two-support output (the affine representatives and zero-based indices match A59's order):

    index 256  E=(1,1,1,1,69)  d=34  projected=1  admissible=0  exact=0
    index 290  E=(1,1,1,35,35) d=34  projected=1  admissible=0  exact=0

The first run also independently enumerated all 2^35 singleton-kernel masks without complement or odd-total projection, and obtained two projected masks and zero admissible profiles in each case. The committed generic implementation uses the proved complement and odd-total reductions, reducing the exhaustive search by a factor of two. Both runs passed locally with GCC and four threads. Neither of the two new types was in A59's earlier 2936/3771 union or A85's added type, so the conditional lower bound from these two types alone becomes 2939/3771. The source of the new result is the parity obstruction, not additional lattice witnesses.

The complete three-support scan (excluding the two reflection-symmetric representatives covered by A59) covered 70 further affine types, 35 of each of the partitions (3,1,1) and (2,2,1), with complement-normalized dimension 33 for every type. Total projected masks 163, admissible bounded profiles 0, exact profiles 0. Thus the union with A59/A85 increases by 72 new types to at least 3009/3771. The complete four-support scan then covered all 829 affine types of partition (2,1,1,1), all non-reflected. Complement-normalized dimension is 32 in every type. Total projected masks 4167, admissible bounded profiles 3, exact uniform profiles 0. The three types reaching literal signed integer DP were index 473 E=(1,1,7,23,41), index 514 E=(1,1,8,67,69), and index 793 E=(1,1,22,23,26), with one admissible bounded profile each.

| Extra multiplicities | Total affine types | A2 parity exclusions | Remaining A59 exclusions used |
|---|---:|---:|---:|
|1,1,1,1,1|2867|0|2867 (all distinct)|
|2,1,1,1|829|829|0|
|2,2,1|36|35|1 (reflection)|
|3,1,1|36|35|1 (reflection)|
|3,2|1|1|0|
|4,1|1|1|0|
|5|1|0|1 (reflection)|
|Total|3771|901|2870|

The disjoint coverage table relies only on A59's initial [distinct and reflection result](central39-c73-five-extra-agent59.md), not on the additional repeated-type witnesses. Across A2's three complete scans there were 4332 projected masks, three admissible bounded profiles, zero exact. This closes every full-cycle-plus-five lift, even though arbitrary scalar C73 marginals may have deficits.

Reproduce from the problem directory:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/central39_parity_agent2.cpp -o /tmp/parity
    OMP_NUM_THREADS=4 /tmp/parity 0 3771 2 2
    OMP_NUM_THREADS=4 /tmp/parity 0 3771 3 3
    OMP_NUM_THREADS=4 /tmp/parity 0 3771 4 4

Omit -march=native to use the portable exhaustive scalar code. The last two arguments are maximum and minimum support size; the first two delimit the canonical profile index interval. The code is a computer-assisted finite proof with a mathematical necessity argument, not a fully kernel-formalized enumeration. No statement about arbitrary C73 marginals without the full-cycle hypothesis follows.
