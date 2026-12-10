# Orthant factor rotations and new low-cp-rank exclusions in dimensions six and seven

Agent 40, 2026-12-10, issue #4087. Author-level companion theorems; independent review and external priority pending. Unrestricted obstruction interval remains [6,8].

## Main results

For a nonzero completely positive matrix M = sum_a u_a u_a^T, u_a coordinatewise nonnegative, define the sign-invariant fourth moment

    q_M(x) = sum_i M_ii x_i^4 + 6 sum_{i<j} M_ij x_i^2 x_j^2.

Every independently sign-invariant positive fourth moment has this form (take the coordinatewise squares of the generating directions). The cp-rank is the minimum number of nonnegative factors u_a. Write C_d for the cone of nonnegative sums of dth powers of real linear forms, for even d.

1. For m <= 6, EVERY q_M with cp-rank at most three has a nonzero diagonal A >= 0 with q_M A in C_6. A is positive definite on the active coordinate space. Consequently none of these moments can give q_M(D)P NSD for any PD sextic P, even without any symmetry of P.
2. For m <= 7, EVERY cp-rank-two q_M has reserve cost at most 14 (rather than the direct two full-orbit cost 16 in dimension seven). In particular q_M plus any two fourth powers of arbitrary real linear forms, with arbitrary nonnegative weights, admits a positive-semidefinite multiplier with a nonzero C_6 lift. The two added directions need not respect sign symmetry. More generally, in dimension seven a third sign orbit supported on at most two coordinates is allowed.
3. A generic six-coordinate cp-rank-three q_M has a positive-definite diagonal multiplier whose lift is in the INTERIOR of C_6. Here generic is precise: for a nonnegative full-rank 6-by-3 factor matrix B the conclusion holds outside an explicit finite union of proper algebraic subsets of the positive factor parameter space. Hence generic such moments have an open neighborhood, including nonsign-symmetric fourth moments, excluded as separators for every nonzero PSD sextic.
4. Two supplementary strictness criteria for any dimension and factorization meeting the cost budget: two fully supported factors imply an interior lift even at a saturated budget; a strictly slack budget and strictly positive M_ij for every pair of active coordinates imply an interior lift on the active coordinate space (when all individual support sizes are at most 8).

These are new partial classes for the prescribed-quartic obstruction problem; they do not prove the entire coordinate-even class or settle m=6/7. In particular full-spark 7-by-3 factors demonstrate a genuine limitation of the support-count gluing argument.

## 1. Cost of a sign orbit, and direct gluing

For y >= 0 nonzero let

    X_y(x) = sum_i epsilon_i sqrt(y_i) x_i,
    A_y = E X_y^2, q_y = E X_y^4, S_y = E X_y^6,

where the epsilon_i are independent fair signs. Thus q_M = sum_a q_{u_a}. For support size s <= 16 use cost c(1)=1 and c(s)=2 ceil(s/2) for s>=2. Then

    q_y A_y - alpha S_y in C_6,       1+15 alpha = 16/c(s).

For s=1 this is the identity q_y A_y=S_y with alpha=1. For s>=2 put h=ceil(s/2), pad by zeros to 2h coordinates, first treat all magnitudes one, and then substitute the coordinate scale sqrt(y_i). In the normalized cubic moments used in [sharp-sign-multiplier-agent40.md](sharp-sign-multiplier-agent40.md), the pure, repeated and distinct triple moments of q_1 A_1 are 15,7,3; all three for S_1 are 15. The target moments after subtracting alpha S_1 are

    15-15 alpha, 7-15 alpha, 3-15 alpha.

They equal the first three inclusion probabilities for a uniformly sampled h-subset of 2h coordinates multiplied by the positive weight 2(15-15 alpha). Only moments of orders <= min(3,2h) are needed; for h=1 the third is absent. Thus these are actual positive orthant cubic moments, giving the claimed C_6 lift. Restricting the padded coordinates to zero preserves membership. This is the established A82 sign-orbit reserve, recalled here to make the gluing proof self-contained.

Here is the weighted pair-noise identity, which applies just as well to arbitrary symmetric linear-form distributions of finite support (including a single direction with fair sign). For each component a let A_a=E X_a^2, q_a=E X_a^4, S_a=E X_a^6, and assume q_a A_a-alpha_a S_a in C_6 with c_a(1+15 alpha_a)=16. Put b_a=sqrt(c_a), A=sum_a b_a A_a. For independently sampled X_a,X_b the positive sixth moment

    L_ab = E (sqrt(b_b) X_a + sqrt(b_a) X_b)^6 / (15 b_a b_b)

expands, by symmetry and the binomial theorem, as

    L_ab = b_b q_a A_b + b_a q_b A_a
           + b_b^2 S_a/(15 b_a) + b_a^2 S_b/(15 b_b).

Consequently, exactly,

    (sum_a q_a) A =
       sum_a b_a (q_a A_a-alpha_a S_a)
       + sum_{a<b} L_ab
       + sum_a [(16-sum_j c_j)/(15 b_a)] S_a.

Every term is in C_6 if the total cost is at most 16. In particular an arbitrary fourth-power atom (including a nonnegative scalar weight absorbed into the linear form) costs one. This proves the claimed gluing rule, a direct version of the repository's existing overlapping-support reserve theorem.

For a nonzero PD sextic P each nonzero element of C_6 has strictly positive pairing with P. If q(D)P were NSD then A(D)q(D)P <= 0 for A >= 0, contradicting the nonzero positive lift. No primal symmetry is needed.

## 2. Factor rotation: cp-rank three in six coordinates

We use a published, exact orthant embedding result: J. Brandts and M. Krizek, *Factorization of cp-rank-3 completely positive matrices*, Czechoslovak Mathematical Journal 66 (2016), 955-970, DOI [10.1007/s10587-016-0303-9](https://doi.org/10.1007/s10587-016-0303-9), Theorem 3.5 and Corollary 3.6, p. 965. [Author repository PDF](https://pure.uva.nl/ws/files/49576126/Factorization_of_cp_rank_3_completely_positive_matrices.pdf). The corollary asserts that a finite collection of pairwise noncollinear nonzero directions in R^3 admitting an orthogonal embedding into the nonnegative octant admits one with two of those directions on one common coordinate face. This is the geometric theorem from the literature, not a new claim of this note.

Given M=BB^T with B nonnegative and three columns, view its rows as directions in R^3. Delete zero rows and retain one representative of each positive proportionality class for the corollary. If there is only one ray then M has cp-rank one. Otherwise apply the corollary. Reinstating all positive multiples and zeros, right multiplication of B by the resulting orthogonal matrix gives another nonnegative factor B' of exactly the same M, with one column having at least two zero entries. Thus for m<=6 this column has support at most four, while the two others each have support at most six. Ignoring any zero columns, the sum of costs is at most 4+6+6=16. Section 1 proves result 1. Cp-rank one and two are immediate from the same cost budget.

There is also a finite way to construct the required factorization from B. For each independent pair of rows v_i,v_j take both unit normals n to their span. Keep a normal if Bn is coordinatewise nonnegative and the projected Gram matrix

    G = M - (Bn)(Bn)^T

is entrywise nonnegative. It is automatically PSD of rank at most two, and the projected row directions fit into a plane quadrant: discard zero projections, choose one reference direction, and use the smallest and largest signed angles in its interval of width pi; their pairwise nonnegative dot product forces the angular spread at most pi/2. Rotate them into the nonnegative quadrant. The corollary guarantees at least one such candidate when the input has three columns and more than one row ray. Signs of Bn and the entries of G can be tested using unnormalized cross products and squared norms, without numerically optimizing rotations. The construction keeps the two selected row entries zero in the normal column. It is not a classification of matrices with cp-rank > 3.

## 3. Improved two-factor budget in dimension seven

For M with two nonnegative factors, their row vectors lie in a quadrant. Rotate the planar angular interval so its lower extreme meets a coordinate axis. At least one of the two new columns has a zero entry; the other is unrestricted. In m<=7 the costs are therefore at most 6 and 8. This does not assume distinct row directions; if the other column vanishes, use the one-factor result. Adding two arbitrary fourth powers costs at most 2, yielding 16, and adding a third sign orbit supported on at most two coordinates also costs at most 2. This removes the prior cost-16 saturation of an arbitrary pair of dense seven-coordinate sign orbits.

There is a strict obstruction to extending the three-factor argument to general m=7 just by further rotations. If B is a 7-by-3 full-spark matrix (every three rows independent), any nonnegative three-column factorization of the same rank-three M is BO for an orthogonal O. Indeed equality of the Gram matrices determines the isometry between their row spans. Each column has at most two zero entries, since a plane through the origin cannot contain three independent rows. Each cost is therefore at least 6 and total cost at least 18. Full-spark positive B exist, e.g. rows (1,t,t^2) for seven distinct positive t. Thus support counting alone cannot prove the general seven-variable cp-rank-three exclusion.

## 4. A product-grid strictness lemma

Let F(z) be a homogeneous cubic nonnegative on the nonnegative orthant. Suppose F vanishes at every vertex of a rectangular grid

    product_i {l_i,h_i},       0 <= l_i < h_i.

Then F is identically zero.

To prove this, divide monomials by g_i(z_i)=(z_i-l_i)(z_i-h_i) until each variable in the remainder has degree at most one. Since deg F<=3, this gives

    F = sum_i g_i L_i + R,

where each L_i is affine linear, R is multilinear, and R vanishes on the whole grid. Multilinear interpolation on the two distinct levels in each coordinate forces R=0. At any grid point with z_i>0 the derivative in coordinate i must vanish: fixing the other coordinates, the nonnegative univariate restriction has a local minimum at an interior positive value. On the grid this derivative is g_i'(z_i)L_i(z), and g_i' is nonzero at either root. If l_i>0, L_i thus vanishes on the entire grid and is zero. If l_i=0, L_i vanishes on the upper grid face, and affine linearity gives L_i=d_i(z_i-h_i). (The other variables independently take two distinct values.) Consequently

    F = sum_{i:l_i=0} d_i z_i(z_i-h_i)^2.

Homogeneity eliminates its quadratic monomials: the coefficient of z_i^2 is -2 d_i h_i and no other term contributes to it. Hence each d_i=0. This argument includes zero lower levels and does not rely on every grid point being interior.

Suppose two sign factors u_a,u_b in Section 1 are strictly positive in every active coordinate. Their L_ab term is a positive sign-invariant distribution; its coordinate squares independently take the two distinct levels

    (sqrt(b_b u_ai) - sqrt(b_a u_bi))^2,
    (sqrt(b_b u_ai) + sqrt(b_a u_bi))^2.

Every grid vertex has positive probability. If a PSD sextic P paired to zero with the full lift, it pairs to zero with each nonnegative term, in particular L_ab. Its independent-sign average is F(x_1^2,...,x_m^2) for an orthant-nonnegative homogeneous cubic F, and vanishes on every point of the squared grid. The lemma gives F=0. Nonnegativity of P means its sign average can be zero only if P=0. Thus the lift pairs strictly positively with every nonzero PSD sextic on the active space, equivalently is in the interior of C_6. This is valid even when the additive budget is exactly 16. The interior conclusion on the full ambient space requires all coordinates active.

A second useful criterion: when all component support sizes are <=8 and total cost <16, take b_a=sqrt(c_a) as before. The strict positive S_a residue in Section 1 allows a small positive fraction of q_a A_a itself to appear as a summand (combine the residual S_a with a small fraction of q_a A_a-alpha_a S_a; for alpha_a=0 simply take a fraction of that latter term). For s<=8 the lift q_a A_a is interior on its support, by the uniform 8-subset of 16 construction in the earlier sharp-multiplier note (s=1 is immediate). If M is strictly positive on all pairs of active coordinates, each pair lies in at least one factor support. Any PSD sextic annihilating the lift has its sign-averaged cubic zero on every such support, so its pure and repeated monomial coefficients all vanish. Its distinct triple coefficients must then be nonnegative by restriction to the corresponding three-coordinate faces. For every triple, choose a factor covering two of its coordinates and another factor covering the third (or the same one if all three are in its support). In the two-factor case the all-plus squared grid point of L_ab has positive entries on the triple, so the triple coefficient must be zero; in the one-factor case the support restriction already forces zero. Thus F=0 and the lift is interior. This criterion does not require the factors to be dense individually.

## 5. Generic strictness and openness in dimension six

Consider positive full-rank 6-by-3 B. For every row pair i<j let w=v_i cross v_j. Exclude the algebraic loci w=0 and, for every pair of distinct rows p,q, the loci

    ||w||^2 (v_p dot v_q) - (v_p dot w)(v_q dot w) = 0.

Each exclusion is proper: one may choose all the rows in a common plane with strictly positive coordinates and mutual positive inner products and choose v_i,v_j independent, making the displayed polynomial strictly positive. To see the first exclusion is also proper use independent rows. The complement is open dense in positive factor space (and intersects the full-rank open set). On this complement, the published orthant rotation theorem guarantees a feasible normal w/||w|| or its negative from at least one pair. Its projected Gram matrix G is entrywise nonnegative, and the exclusions make all distinct projected dot products strictly positive; in particular each projected row is nonzero. Its plane angular interval has width strictly less than pi/2. Rotate the projected vectors into the strict interior of the quadrant. The resulting factorization has one column with at least two zeros and two strictly positive columns.

The total cost is at most 16 by Section 2; Section 4 makes its diagonal lift interior. Hence for this fixed M and fixed A, any sufficiently small perturbation of q_M in the coefficient space of all quartic forms preserves q A in the interior of C_6. This is an existence-of-neighborhood assertion, not a uniform explicit radius. It rules out all nonzero PSD inputs for nearby nonzero C_4 separators, even with no sign invariance. The nongeneric case still has the nonzero C_6 lift of Section 2 but no claim of an interior lift for every such M is made.

## Verification and novelty boundaries

[Lean scalar checks](../sims/SignCPRankAgent40.lean) report eight kernel declarations PASS (six standard axiom sets only, two axiom-free), covering the pair sixth-power expansion, subset reserve arithmetic, weighted budget residue, dimension-six and seven budgets, and grid remainder algebra. The geometric embedding theorem is used from Brandts and Krizek; the full real cone and grid proofs above are mathematical, not fully Lean formalized. Publisher text extraction of the external paper supported the exact corollary; direct PDF screenshot retrieval was unavailable. The sign-orbit cost and gluing premise credit A82 and prior agents; the new applications are factor rotation, improved two-factor budget, grid strictness, and generic open robustness. Independent review and external novelty assessment for these applications remain pending. No new original-solution count and no change to unrestricted [6,8].
