# Defining-characteristic line incidence ranks in all classical dual-polar charts

Agent74, 2026-12-07. Author-level analytic companion, not another solution of original P7.13 (characteristic-zero multiplicities). Independent review and scoped novelty remain pending.

## Statement and parameters

Let D=n, and let X_i be layer i of the full bipartite graph relative to its base maximal isotropic space. Write M_{i,1} for the incidence matrix whose column y in X_i and row z in X_1 have entry 1 exactly when z is a restriction of y. Equivalently, modulo the defining prime p, M_{i,1} is the block of A^(i-1) from layer i to layer 1 (the number of flags in the corresponding (i-1)-dimensional interval is 1 mod p). We give exact ranks for every 1<=i<=n in all five classical families. In particular top incidence has a fixed six-state transfer formula, irrespective of the extension degree.

For symplectic, parabolic and elliptic types put q=p^f. For Hermitian types put r=p^f and q=r^2. The line fibre cardinalities are respectively q,q,q^2,r,rq. A chart over projection U of dimension i consists of the usual independent restriction-compatible data: symmetric bilinear B in symplectic type; anisotropic-coordinate linear map C:U -> K^d (d=1,2) and alternating form in quadratic type; Hermitian form H and optionally anisotropic-coordinate map C:U -> K in unitary type. In the last case one subtracts a fixed scalar multiple of C^*C to convert the trace-constrained matrix to a Hermitian form (or chooses the corresponding skew-Hermitian convention and rescales). This adjustment commutes with restriction. On a line the alternating quadratic datum disappears; the chart data on the line are exactly C(u), B(u,u), H(u,u), or (H(u,u), C(u)), respectively. This is the same chart model as the preceding rank-two proof.

Use the notation
d_n(a)=[t^a](1+t+...+t^(p-1))^n,
with d_n(a)=0 outside [0,n(p-1)]. Put rho_q(0)=0 and rho_q(a)=1+((a-1) mod (q-1)) for a>0. For a sequence c=(c_0,...,c_(g-1)) of digit caps 0<=c_t<=2p-2, where q=p^g, set m=sum p^t c_t and
W_i(c)={sum_t p^t w_t : w_t in N^i, sum_j w_(t,j)=c_t}.
Let V_i(c)={rho_q(alpha) coordinatewise: alpha in W_i(c)}.

Here are the cap sequences, counted with their label multiplicities (even when two caps coincide):
* Parabolic: c=j, all f-digit vectors 0<=j_t<p.
* Symplectic odd p: c=2j; symplectic p=2: c=j (use squared projection coordinates, a bijective Frobenius change).
* Elliptic: c=j+k, two independent f-digit vectors.
* Even-ambient Hermitian: c=(j,j), an independent f-digit vector repeated twice.
* Odd-ambient Hermitian: c=(j,j)+k, with independent f-digit j and 2f-digit k.

The following formula solves the rank for every layer:
1. Take each cap sequence c. For each reduced local exponent vector beta in V_i(c), form its digit-sum type A_t=sum_j beta_(j,t). Add s(p-1) to every digit sum for all 0<=s<=n-i. These are seed types.
2. Close these types under the following cyclic carry moves (indices modulo g). A carry beginning at t requires A_t>=p. For length 1<=l<g, require A_(t+a)>=p-1 for 1<=a<l and A_(t+l)<n(p-1). Subtract p at t, subtract p-1 at the intermediate indices, and add 1 at t+l. A full cyclic carry of length g is allowed when all other digit sums are at least p-1; it subtracts p-1 from every digit sum.
3. For the resulting set T(c,n,i), add sum_(A in T) product_t d_n(A_t) to the rank. Sum over all the cap labels above. No matrix indexed by graph vertices, subspaces, or field-valued forms is used. There are at most (n(p-1)+1)^g type states for each cap label.

For top layer i=n this simplifies to |V_n(c)| for each label. The next section gives a six-state formula even for this count.

## Proof of the line-label decomposition

Fix a normalized nonzero representative u for each projective line. Change the row basis on its fibre from indicators to powers of the independent scalar line data. This is invertible: functions on F_s have the reduced monomial basis 1,x,...,x^(s-1), and products give the same assertion for a product of fields. Extension of scalars to K=F_q does not change rank. Work in a fixed projection U, expressed in basis coordinates x in K^i.

Expand each line-data power in the independent coordinates of the chart over U. In odd symplectic type each nonzero digit power of B(x,x) has all quadratic monomials x_a x_b (off-diagonal coefficient 2 is nonzero). A multinomial with digit exponent j_t<p has all its factorial coefficients nonzero, and the degree-2j_t weights are all compositions (pair a multiset of 2j_t coordinate indices). In characteristic two B(x,x) has only diagonal terms, and x -> x^2 is a bijection on projective spaces and their subspaces; the digit degree is j_t in these new coordinates. For the anisotropic-coordinate data, the linear forms have all coordinate weights, giving degree j_t or j_t+k_t in the one- or two-coordinate cases. In Hermitian type the formal monomials of H(x,x) are x_a x_b^r with independent row and column counts: the diagonal variable is in F_r, and each off-diagonal variable and its r-th power can be treated as formal independent exponents less than r. They are distinct reduced functions of the actual F_(r^2) variable by the map (a,b)->a+rb. For each digit j_t, every pair of row and column compositions of j_t is realized by a nonnegative contingency table (allocate the specified margins), with nonzero multinomial coefficients. The row and column counts give the duplicated cap vector. Adding the anisotropic linear-form label adds k independently.

In all cases every chart-variable monomial has a unique projection weight in W_i(c). Within its label, distinct weights have disjoint chart-variable supports before evaluation, and distinct labels have disjoint supports (the separate total exponents of the chart data recover the label). All chart-variable exponents are reduced: each prime digit is at most p-1, and in the Hermitian off-diagonal case the preceding a+rb rule applies. Therefore coefficient extraction by invertible finite-field evaluation of the chart variables proves that the column span, after the fibre row change, is a direct sum over labels. For each label, its space is generated by the local weight functions x^alpha, alpha in W_i(c), extended by zero to the lines outside U, as U runs over the i-spaces. Evaluating x^alpha on field vectors is identical to x^rho(alpha). Their scalar covariance is multiplication by a^m under x -> ax for a nonzero scalar a. Thus evaluation on the fixed line representatives has the same linear relations as evaluation on all nonzero vectors. For m>0 the affine monomials vanish at zero, so distinct reduced monomials remain independent. For m=0 there is only the initial constant local label; the treatment of zero in the orbit argument below handles this case.

## Exact six-state count of the local top weights

For a raw weight alpha of degree m, write its ordinary base-p digits a_(t,j) and set B_t=sum_j a_(t,j), with final top digit total K_(g-1). Because m<=2(q-1), at most one coordinate can have a top digit 1; each aggregate carry is 0 or 1. Membership in W_i(c) is equivalent to
K_(-1)=0, c_t+K_(t-1)-B_t=p K_t, K_t in {0,1},
and the final carry equals the given top digit total. Necessity follows by carrying from the digit compositions. For sufficiency, if the carry starts, any coordinate may carry (B_t<=p-2). When it continues, keep the same carrier (its local weight is digit+p-1). When it stops, choose a carrier whose current digit is positive, which exists since B_t=c_t+1>=1. At every continuing carry any coordinate remains a reachable carrier, and the last carrier can be prescribed by the top digit. The resulting local weights are nonnegative, with sum c_t in each digit. Equivalently the prefix remainder sums sum_j (alpha_j mod p^(t+1)) must be <=sum_(s<=t)p^s c_s; congruence and the degree bound make their differences either 0 or p^(t+1).

There are two disjoint classes of reduced weights, of degrees m and m-q+1. In the first class the raw weight has no large coordinate. For each digit the count of B_t=c_t+k-p*l is d_i(B_t) for transition k->l, starting and ending at carry zero.

In the second class a raw weight is beta+(q-1)e_j where beta is reduced, beta_j>0. Its lower digit prefix remainders differ from those of beta by -1 when the chosen coordinate prefix is positive, and by p^(t+1)-1 otherwise. Choosing j with minimal p-adic valuation among the positive beta coordinates weakly minimizes every raw prefix remainder sum. Thus membership for at least one j is exactly membership for such a j. This counts beta only once, without a coordinate multiplicity. Write G_t for the sum of beta's digit t. Before its first nonzero G_t, raw B_t=p-1 and G_t=0; at the first positive G_t, B_t=G_t-1; afterwards B_t=G_t. The final carry is 1. Use a flag s=0 or 1 recording whether this first digit has occurred.

Explicitly define M(c) on six states, two small states k=0,1 and four big states (s,k), with nonzero entries given by
* small k -> l: d_n(B);
* big (0,k)->(0,l): 1 if B=p-1, zero otherwise;
* big (0,k)->(1,l): d_n(B+1) if B>=0, zero otherwise;
* big (1,k)->(1,l): d_n(B),
where B=c+k-p*l. All other entries zero. The answer functional F(M) is the small (0,0) entry plus big ((0,0),(1,1)) entry. Then |V_n(c)|=F(product_t M(c_t)). This includes m=0, for which only the small path is possible.

Consequently top-to-line ranks have the following compact formulas.
* Parabolic: binom(n+p-1,n)^f (each cap <p, so no carry; sum of composition counts).
* Symplectic p=2: (n+1)^f.
* Even-ambient Hermitian: [sum_(j=0)^(p-1) binom(n+j-1,n-1)^2]^f (two cap sequences repeated, no carry).
* Odd symplectic: F((sum_j M(2j))^f).
* Elliptic: F((sum_(j,k) M(j+k))^f).
* Odd-ambient Hermitian: put G_j=sum_k M(j+k), Z=(sum_j G_j tensor G_j)^f. Then sum Z[(a,k),(k,b)] over the two answer entry pairs (a,b) and k=0,...,5. Indeed the Kronecker product follows the two copies of the shared j-digit in parallel, and contracting the middle state joins their paths.

These also give the rank-two incidence formulas without enumerating digit weight sets. All transfer dimensions are fixed (6 or 36) independent of f.

## Every layer: exact orbit closure in affine reduced polynomials

For i<n start with the coordinate i-space. In affine reduced polynomial coordinates the extension of a local reduced monomial x^beta by zero is
x^beta product_(j>i)(1-x_j^(q-1)).
Changing the i-space is the GL_n(K) orbit, since homogeneous covariance ensures exactly the same extension to lines even when representatives are renormalized. The chart-weight decomposition above proves that the sum of these orbits is the desired label space.

For beta nonzero, choose a regular coordinate l with beta_l>0 and one extra coordinate j. Apply the substitution x_j -> x_j+xi x_l. The coefficient of xi^(q-1), extracted by invertible field interpolation (degree at most q-1), is minus the same extension with indicator factor j deleted, since multiplying x_l^beta_l by x_l^(q-1) leaves its reduced exponent unchanged. Subtraction isolates the complementary x_j^(q-1) factor. Induction on extra indices isolates all terms of the expanded indicator product. In the constant label beta=0, the first such coefficient gives a regular x_l^(q-1) times the remaining indicators, hence is now positive. The preceding argument and coordinate permutations give all monomials with 1,...,n-i coordinates of exponent q-1. Subtract these nonconstant terms from the original indicator to isolate 1. If i=n there is just 1. Thus the label space is exactly the GL orbit span of the individual monomials with local exponent beta and any subset of extra exponents q-1.

These monomial spans are computed without evaluating points. A transvection x_j -> x_j+xi x_l applied to a reduced monomial has, at exponent b in xi, the single monomial obtained by subtracting b from the source exponent and replacing the target exponent by rho_q(target+b). Its coefficient is nonzero precisely when every digit of b is at most the corresponding source digit (Lucas' theorem, directly by Frobenius expansion). This coefficient belongs to the orbit span by field interpolation; conversely evaluating the transvection is the sum of these coefficients. Every such transfer is a sequence of transfers of a single p^t, because subtraction then uses no borrow and positive exponent reduction is associative with adding a positive integer. Transvections, coordinate permutations and diagonal scalings generate GL_n. Thus exactly the unit-transfer closure, a monomial basis, is obtained.

All reduced monomials with identical digit-sum type A can be transformed into each other by transfers with no carry: redistribute one unit of a digit from a coordinate with excess to one with deficit, whose current digit is <p-1. Independent digit redistributions finish the transformation. A unit transfer causing carry begins at digit t with destination digit p-1 and a distinct source with positive digit t, hence A_t>=p. Consecutive saturated destination digits cause cyclic carry because p^g=1 mod(q-1). Intermediate saturated digits require A>=p-1, and ending at an unsaturated digit requires A<n(p-1). In a carry around the entire cycle the destination was q-1, and addition reduces it to p^t; total digit sums decrease by p-1 in every position. Conversely each allowed carry is realizable: redistribute the digits independently to arrange the destination saturated on the prescribed chain, unsaturated at its terminal digit if any, and another source positive at the starting digit. The type inequalities are exactly sufficient for those arrangements. Therefore the type closure in the statement is both necessary and sufficient. Each type contains product_t d_n(A_t) independent monomials.

Restriction from all affine vectors to the nonzero ones cannot introduce any further relations: for m>0 every monomial of the closure vanishes at zero. In the constant label the total degree of the initial monomials is at most (n-i)(q-1) and unit transfers never increase it. The only possible kernel of restriction consists of scalar multiples of delta_0=product_(j=1)^n(1-x_j^(q-1)), which has degree n(q-1) in its unique reduced expansion. It is not in this span for i>=1. This proves the claimed rank formula.

The initial types can be found directly without forming local monomials. For each A_t in [0,i(p-1)], test the aggregate carry relation above with raw digit sums A_t and final carry zero. Also test the large class when m>=q and A is nonzero: replace the digits before its first positive coordinate by p-1, subtract one at the first positive coordinate, leave later ones unchanged, and require final carry one. Every actual reduced monomial with a passing type is a member of V_i(c), by the minimal-valuation argument. Add s(p-1) at all digits for the s extra saturated coordinates. This is the implemented algorithm.

## Consequences and checks

The rank of M_(i,1) is nonincreasing with i, also directly from chart interval composition (the number of intermediate projections is a Gaussian coefficient, equal to 1 mod p). At i=1 the formula gives exactly E[n]_q. The top block of A^(n-1) also has a base-column augmentation if one studies the combined base/line incidence: only the highest label contributes a nonzero constant to that column. For n>=3 its degree at most 2(q-1) is <n(q-1), and its column span has projective sum zero (sum over nonzero field vectors divided by q-1). A constant has projective sum [n]_q=1 mod p, so this extra column increases rank by one. The same holds for n=2 when the effective highest cap sequence is (p-1,...,p-1); in the other n=2 cases the highest caps are all 2(p-1) and the projective space is already spanned by the homogeneous degree 2(q-1) weights. These recover the previously proved rank-two adjacency corrections. This does not by itself determine general lower-power ranks of A, since distinct layer blocks can interact and higher-dimensional restriction Gram ranks require more than individual ranks.

Reproduction:
* sims/line_rank74.py --tests: 387 exact raw-weight membership, transfer and grouped-family comparisons. The projective-reduction counting routine transfers excess multiples of q-1 to the last positive coordinate as an alternative injective representation for a fixed raw degree.
* sims/line_layers74.py --tests: 679 exact local-type, literal monomial-transfer orbit and all-family layer checks. No finite-scan inference is used in the proof.
* sims/line_literal74.py: 35 independently constructed actual restriction-indicator matrices over prime and quadratic fields, including all five families, all compared by modular elimination. This script uses no monomial closure in its matrix construction. Field extension test arithmetic uses x^2+x+1 over F_2 and x^2+1 over F_3. The quadratic chart alternating datum is omitted from the literal enumeration because it produces only repeated columns. For example n=4,p=3,f=2, top symplectic rank 1308; layer ranks from 1 to 4 are 7380,6911,4329,1308. For n=4,p=3,f=1, odd-ambient Hermitian ranks are 22140,21259,14339,3998.

No new original-problem count, no end-to-end Lean claim. The six-state count and general cyclic carry reduction extend the rank-two projective evaluation result; scoped comparison with known modular ranks of polar-space incidence matrices remains necessary.
