# Composite-modulus distinguishing tests and the binary rank frontier (Agent 93)

**Author-level companion theorem**, 2026-12-13. Mathematical input: Agent 35's fixed-host spectrum theorem, [frozen manuscript](translated-gate-fixed-host-agent35.md), blob 7c63927ef85251e6217dc7289c28953b016e9cfa, independently reconstructed in [review B](agent93-review-agent35.md). Builds on [the exact prime-power test-count and optimal-rank theorem](fixed-host-rank-tests-agent93.md), blob 823d9a90eaf4200c3b7af647a3a5cd5a10d947f0. No new original Wang question is counted.

We prove an exact finite-field rank criterion for an arbitrary set of distinguishing tests at every composite modulus. It yields the full minimum-cardinality formula for one source height at arbitrary modulus, a new all-tame multiple-height formula, and the complete bounded-rank/count frontier at exceptional binary prime powers. The local prime-power optima cannot simply be maximized: the cyclic parameters shared across CRT components may be recovered on tests that serve different purposes in other components.

## 1. Setup and the exact composite criterion

Fix a prime p, a finite p-group U, effective source cap t, and M>=2 coprime to p. A source is represented by its truncated multiplicity vector n in (Z/m)^t, where m=ord_M(p); write T_i=p^n_i. All such vectors have actual nonnegative representatives. A test set distinguishes if evaluation on its vectors is injective on the set of realizable homomorphism-count profiles into subgroups of powers of U. The trivial source has known value 1, so including it as a test is never necessary. The cases t=0 or m=1 have just one profile and minimum zero.

Let C be the set of closed root heights, H its complement, c=|C|, h=|H|. Write a_b for the smallest height whose root set fails to centralize Omega_b, defined only when Omega_b is not pairwise commuting. As in the preceding theorem, higher multiindices q are eligible when |q|>=2, with maximum support b active and support contained in [a_b,b]. Define P_j(T)=prod_(0<=v<j)(T-p^v), D_j=P_j(p^j)=|GL_j(F_p)|, P_q=prod P_(q_i), D_q=prod D_(q_i), P_0=D_0=1.

**Normalization lemma.** Every realizable profile has the UNIQUE representation
```
F(n) = p^(sum_(i in C) u_i n_i) (1 + L(n)),
u_i in Z/m,
L = sum_q c_q P_q(T), c_q modulo M/gcd(M,D_q),
```
where q ranges over the nonclosed singleton indices e_i, i in H, and all eligible higher indices. Terms of order one are omitted.

Indeed cyclic values at closed heights are exactly p^u in B. Multiplying by the inverse closed-height monomial is allowed by the A35 necessary-and-sufficient conditions (and the inverse monomial is realizable by abelian targets). This normalizes ALL closed cyclic values to 1, not just those of commuting heights. The Newton assembly of A35 then removes all closed linear coefficients and keeps the unrestricted nonclosed linear and eligible higher coefficients. Conversely multiplying back the monomial preserves the necessary conditions. Uniqueness follows first by closed cyclic evaluation, then by the unique Newton expansion. In particular this removes all nonlinear coupling except the multiplicative closed monomial group.

The additive module of these L is a subring of the ring of polynomial functions (not required to have identity): 1+L is closed under multiplication by the normalized conditions; if L,L' belong to the module, so does LL'=(1+L)(1+L')-1-L-L'. Equivalently all normalized endpoint factorizations are linear restrictions, since the low endpoint of a commuting-endpoint restriction is itself a commuting height with normalized singleton profile 1. CRT splits this module into independent prime-power modules.

For each ell^e||M set R_ell=Z/ell^e, m_ell=ord_(ell^e)(p), v_q=v_ell(D_q), and
```
J_ell = { nonclosed singleton or eligible higher q : v_q<e },
d_ell = |J_ell|.
```
For a list of k tests n^(j), form the k by d_ell matrix W_ell over F_ell with
```
W_ell(j,q) = P_q(p^(n^(j)))/D_q mod ell
           = prod_i [ n_i^(j) choose q_i ]_p mod ell.
```
Use any nonnegative representative of n_i mod m_ell. The Gaussian quotient is integral (zero if n_i<q_i), and its reduction modulo ell is independent of the representative for active q: the numerators agree modulo ell^e and the denominator has valuation v_q<e. Define T_ell to be the set of rows j for which W_ell(j,q)=0 for EVERY cost-zero column (v_q=0). With no cost-zero columns, all rows belong to T_ell.

For each prime r|m, call ell a carrier of r if v_r(m_ell)=v_r(m). Let N_C(T) denote the matrix whose rows are the closed coordinates n_i, i in C, on the indicated test rows, reduced modulo r; likewise N_H for nonclosed heights. Define a block matrix over F_r by taking rows indexed by T_ell for every carrier ell. Its last c columns, denoted N, are N_C(T_ell) in each block. Its auxiliary columns A are as follows.

* If r is not itself a carrier component of M, there are no auxiliary columns.
* If ell=r is a carrier and g=p^(m/r) mod r^e lies in 1+r^(e-1)R_r, take A=W_r restricted to T_r on that block, and zero auxiliary rows on all other carrier blocks.
* In the remaining case necessarily r=ell=2, e>=3, m_2=2, and p=-1 or -1+2^(e-1) mod 2^e. Use A=N_H(T_2) on that block, and zero rows elsewhere.

**Theorem 1 (exact rank test).** The tests distinguish at modulus M if and only if

1. rank_(F_ell) W_ell=d_ell for every ell^e||M; and
2. rank_(F_r) [A N] - rank_(F_r) A = c for every prime r|m.

With c=0 the second condition is void. This is a linear-algebraic decision procedure in the number of active coefficients and supplied tests. It does not enumerate profiles or require their values to be units. It is also a finite exact optimization formulation for the remaining general minimum-cardinality problem: candidate rows can be taken from (Z/m)^t and the listed ranks are necessary and sufficient. If a maximum source rank R is required, retain just rows with least nonnegative representative coordinate sum <=R.

## 2. Proof of the criterion

### 2.1 Free coefficients and the socle

For fixed closed exponents, equality on tests is exactly equality of L-evaluations (cancel the unit monomial). On the ell-component the coefficient module is the direct sum of Z/ell^(e-v_q), by the unique Newton expansion. A nonzero kernel of its evaluation homomorphism contains a nonzero element killed by ell: multiply an element of order ell^s by ell^(s-1). The order-ell coefficient vector has entries ell^(e-1-v_q) times arbitrary F_ell scalars. Its evaluation is ell^(e-1) times W_ell times column-unit factors D_q/ell^v_q. Thus the kernel vanishes exactly when W_ell has full column rank. This proves condition 1 and identifies the image socle, when injective, with ell^(e-1) times the column span of W_ell.

### 2.2 Idempotent erasure handles nonunit profiles

Fix ell and let E be the additive image of the L-module under the tests, a subring of R_ell^k. A row outside T_ell is exactly a coordinate at which some member of E has unit value. For any x in E, a sufficiently large exponent divisible by the exponent of R_ell^* makes x^a coordinatewise 1 on its unit coordinates and 0 on all others. This is an idempotent belonging to E. Taking the finite union of these supports via e+f-ef constructs an idempotent b in E equal to 1 on T_ell's complement and 0 on T_ell. This requires neither division by a nonunit nor any assumption of independent coordinates.

The ring image splits into its two coordinate restrictions: for x in E, bx and x-bx are in E. On T_ell every member of E has all coordinates in ell R_ell, so E_T is nilpotent and 1+E_T is a subgroup of units (geometric-series inverse). On the complement of T_ell, 1+E can be made identically zero by subtracting b. Consequently for a coordinatewise unit vector d,
```
(1+E) intersects d*(1+E)
  iff d restricted to T_ell belongs to 1+E_T.
```
Forward: restrict to T_ell and divide in that subgroup. Reverse: if d|T=1+z_T, choose an extension z in E supported on T via splitting, and use 1-b+z and 1-b on the two sides. Both are in 1+E, agree after multiplication by d on T, and vanish outside T.

Apply this on every CRT component. The possible closed-exponent differences giving an evaluation collision form a subgroup of (Z/m)^c, namely the kernel of the homomorphism taking a closed monomial to its restrictions on T_ell modulo 1+E_T. Injectivity is equivalent to trivial kernel. A nontrivial kernel contains an element of prime order r, written u_i=(m/r)z_i with z in F_r^c nonzero. Its local monomial vector is (p^(m/r))^(N_C z). The base has order r exactly at the carrier components, and order 1 elsewhere (m_ell divides m/r exactly when r divides m/m_ell).

### 2.3 Three carrier types

At ell != r the order-r base retains its order modulo ell: the kernel of reduction of units is an ell-group. Since 1+E_T reduces to 1, the ratio lies in that subgroup iff N_C(T_ell) z=0 over F_r. If this condition holds the ratio is literally 1 there.

At ell=r an ordinary order-r base equals 1+r^(e-1)u, u a unit, because for odd r the order-r units lie in the top principal layer. This follows by binomial valuation: an r-power order unit reduces to 1 modulo r; raising 1+r^a u to the rth power raises a by one for odd r. For r=2,e=2 the same description holds. For r=2,e>=3 the order-two units are -1, 1+2^(e-1), -1+2^(e-1); if m_2>=4 its order-two element is an even power of p and hence 1 mod8, so only the top principal choice is possible. The exceptional alternatives therefore require m_2=2 and the stated p.

In the ordinary principal case, on T_r the monomial ratio minus one is r^(e-1) times a unit times N_C z. Because E splits by b, the socle of E_T is the restriction of the socle of E: extend by zeros on the erased coordinates. By 2.1 its scaled span is W_r restricted to T_r, under condition 1. Hence the collision condition is N_C(T_r) z in colspace W_r(T_r).

In the exceptional binary case every nonconstant Newton term is even, so T_2 is the whole test list. Modulo 4 the higher terms vanish, and the nonclosed linear terms span exactly 2 times the nonclosed multiplicity columns modulo 2. Thus collision requires N_C z in colspace N_H modulo 2. Conversely a relation of those parity vectors makes the monomial ratio on the tests equal to a product of the nonclosed-height monomials p^n_i, all of which belong to the normalized 1+L class. The equality is exact modulo 2^e because p has order two. Thus this condition is sufficient, not merely a mod-4 necessary test.

Collecting the ordinary principal (or exceptional) existential auxiliary vector and the tame zero conditions gives exactly A y = N z for some y. The absence of nonzero z with this property is equivalent to independence of the c columns of N in the quotient by colspace A, proving the rank increment in condition 2. If either condition fails, the proof constructs two distinct normal forms with equal evaluations: a free socle kernel in case 1, or a prime-order monomial difference and the idempotent erasure construction in case 2. All such profiles are realizable by A35. This completes the exact criterion.

A useful immediate lower bound for any optimum is max(t,max_ell d_ell) when m>1: all-height monomial profiles alone require at least t tests, and condition 1 requires at least d_ell. Tame-carrier rows provide at most |T_ell| independent constraints on closed exponents; ordinary principal carriers at most k-d_r, since projection away from k-|T_r| rows loses at most that much rank of W_r; an exceptional carrier at most k-h, since condition 1 makes N_H full rank h. These give additional explicit carrier-capacity lower bounds (sum the contributions for each r). The exact rank criterion retains overlaps and is stronger than such scalar bounds.

## 3. Complete one-height minimum, arbitrary composite modulus

Assume t=1 and m>1. If Omega_1 is pairwise commuting, one cyclic test suffices and is necessary. Otherwise define
```
J_ell^max = max {j>=0 : v_ell(D_j)<e},
K = max_ell max(0,J_ell^max-1).
```
When the root set is nonclosed, the exact minimum is max_ell J_ell^max, attained by n=1,...,max J_ell^max: all local active free indices are contiguous and the positive Newton diagonal is triangular. Necessity follows from condition 1.

When the root set is closed but noncommuting, the answer is 1 if K=0. For K>=1 it is either K or K+1, with the following exact criterion.

**Theorem 2.** The minimum is K if, for EVERY prime r|m, at least one carrier ell satisfies either
```
max(0,J_ell^max-1) < K,
or
ell != r and ell divides m_ell.
```
Otherwise the minimum is K+1. For either answer k, the consecutive NEGATIVE exponents -1,-2,...,-k form an optimal set (use nonnegative representatives modulo m).

Proof of the negative interpolation fact: for a<0 all P_j(p^(a+i))/D_j are ell-integral as rational numbers with denominator a p-power, by
```
P_j(p^(-u))/D_j
 = (-1)^j p^(-uj-j(j-1)/2) [u+j-1 choose j]_p.
```
The determinant of their evaluation matrix with i,j=0,...,J is the Vandermonde product of p^(a+i), divided by prod_(j=0)^J D_j. Since the P_j are monic, this is exactly p^(a J(J+1)/2), a unit. Thus any interval of J+1 consecutive integral exponents determines the local normalized Newton coefficients, by the socle criterion (the same assertion holds with any subset of columns). Negative exponents reduce to actual residues without changing active normalized values.

Here the free indices at ell are 2,...,J_ell^max, of count max(0,J_ell^max-1). The tests -1,...,-K plus the known values at 0 and, for the free difference, at 1 contain the consecutive interval [-J_ell^max+1,1] whenever J_ell^max<=K+1. Hence free evaluation is injective on these K tests at every component. If its free count is <K and m_ell>1, then J_ell^max<=K and [-J_ell^max,0] is available, so the entire local polynomial profile is determined, including the closed cyclic value.

Suppose ell has maximal free count K. If it is a principal carrier r=ell of ordinary type, any K-test free evaluation must have W_ell square and invertible. Therefore every top-layer vector is in its image socle, so that component cannot distinguish its order-ell closed cyclic parameter (condition 2). The binary exceptional carrier has J_2^max=1 and cannot be maximal when K>=1. If ell is tame, i.e. ell does not divide m_ell, the local nodes are all distinct mod ell and the free profiles are arbitrary values at the residues other than 0 and 1; J_ell^max=m_ell-1. Thus the K tests must each hit one free cell, T_ell is empty, and no tame cyclic parameter is distinguished there.

For a maximal wild component with ell!=r, the tame part w=ord_ell(p)>1 is divisible by r. For odd ell the valuation formula in the previous theorem shows J_ell^max>=2w-1: ell|m_ell implies e>v_ell(p^w-1), so all j=w,...,2w-1 are active. (For ell=2 there is no r!=ell in its order.) Hence K>=w-1, and the negative test n=1-w lies on a retained row (p^n=p mod ell, so P_j for j>=2 vanish mod ell). Since n=1 mod r, it detects the order-r parameter. This proves the claimed informative-carrier condition is sufficient for the K negative tests. The two blindness cases above prove its necessity for ANY K tests, by taking a prime-order closed difference at a prime without an informative carrier. The K+1 negative tests determine every local entire profile by consecutive interpolation, so they always suffice. If K=0 there is only the closed monomial parameter, requiring one test.

**Strict counterexample to taking the maximum local minimum:** p=5, M=3*7*31, t=1, a closed noncommuting root set (e.g. the nonabelian Heisenberg group of exponent 5). Local orders are 2,6,3 respectively, all tame. The separate minima are 1,5,2, but the composite minimum is K=4: both prime divisors of global order 6 have a smaller carrier. The four tests n=2,3,4,5 (equivalently -1,-2,-3,-4 mod 6) cover the four free order-six cells and recover the shared order-two and order-three cyclic parameters at the smaller components.

## 4. All-tame multiple-height formula and independent-order CRT

Assume m>1 and every local order m_ell is prime to ell (includes all squarefree M). Put W=max m_ell. For w>1 let
```
f(w) = sum_(b active) (w-1)*w^(b-a_b) - # {closed active b};
f(1)=0.
```
This is exactly the number of free cells after factoring all closed monomials. Indeed nodes mod ell are distinct, so all functions on B_ell^t are polynomial by Lagrange interpolation. For a residue vector with greatest nonzero coordinate b active, strip all indices <a_b; its retained suffix coordinates give a cell with b nonzero. Values at different such cells are arbitrary and independent except the closed singleton cyclic cells, where the normalized value is fixed 1. If greatest support is commuting, normalized value is 1. These assertions are also the endpoint factorization conditions of A35; no hidden dependencies across cells.

Let the final active tail I=[a_t,t] if t active, otherwise empty. If no height active, all profiles are monomials and exactly t tests are necessary and sufficient. Otherwise:

**Theorem 3.** If some prime r|m has ONLY carriers with order W, the minimum is f(W)+c, regardless of tail length. If I=[1,t] and every prime r|m has at least one carrier with order <W, the minimum is f(W). When c=0 this same formula is always f(W). More generally without the full-tail hypothesis and with a smaller carrier for every r, one has the constructive upper bound below and sharpness whenever its extra term is zero.

Proof. Choose S_W consisting of one negative representative for every free W-cell, with coordinates in {0,-1,...,-(W-1)} and omitted coordinates zero. It has size f(W). It covers all free cells for all smaller orders w>1 because the analogous negative representatives for w are a subset of S_W: an excluded closed W-singleton has coordinate -(W-1), not in that smaller range. Every distinguishing set needs at least f(W) rows. If r has only maximal-order carriers, their retained row sets T all coincide (cell structure depends just on W). All f(W) free rows are outside T, and rank c requires at least c retained rows, yielding f(W)+c. Appending the c closed cyclic singleton tests to S_W attains this bound at all components.

Now let w<W be any smaller carrier for r. For each closed height i in I that is active, S_W contains the vector supported on i with coordinate -(w-1). At order w this is the normalized closed cyclic cell, so it is retained and its closed-coordinate row mod r is the ith unit vector. For a closed commuting height i in I, use the vector with coordinate -1 at i and -w at the final height t, other coordinates zero. It belongs to S_W since its W-cell has two nonzero coordinates in the final active tail. At order w it becomes a commuting singleton, retained, and gives -1 on the ith closed coordinate with zero other closed coordinates mod r. Thus each smaller carrier already spans all closed directions within I. If I is the whole range this proves full rank at every r and S_W is optimal. No prime-order auxiliary columns occur in the all-tame case.

For isolated outside-tail heights O=[1,t] minus I (all closed and commuting), their coordinates never affect the normalized L-values or retained-row status. Let tau_r be the number of S_W rows retained at at least one carrier of r (a union, not sum). The core closed columns already have rank c-|O|. On these tau_r rows choose outside-tail coordinates mod r to extend the column rank as far as min(c,tau_r). Choices for distinct r combine by CRT and do not change any free cell. Append q=max_(r|m) (c-tau_r)_+ rows with all core coordinates zero, assigning their outside-tail coordinates mod each r so as to fill the remaining rank (there are enough rows). This gives an explicit upper bound f(W)+q and proves optimality f(W) when q=0. No assertion that this upper bound is sharp for arbitrary isolated tails is made.

**Independent-order corollary (all moduli, all heights).** If the nontrivial m_ell are pairwise coprime, the minimum cardinality is exactly the maximum of the prime-power minima in the previous theorem. In this case the closed-exponent group splits independently by CRT, as do the free modules, so any local variation can occur with every other local profile fixed. This proves the lower bound. Choose optimal local lists, pad to the maximum length with trivial-source rows, and combine source exponents rowwise using CRT modulo the pairwise coprime orders. Every local list is recovered on projection, hence the combined list distinguishes. This explains why overlapping orders, not merely composite arithmetic, cause the reductions of Theorems 2 and 3.

## 5. Exact rank/cardinality tradeoff at the exceptional binary prime powers

Take M=2^e, e>=3, p=-1 or -1+2^(e-1), t>=1. Then m=2, all active q squarefree, and the previous theorem identified the two matrices that must have full ranks t and D respectively: source parity vectors x and features phi(x)=(x^S:S in J), where J consists of the eligible subsets of size 2,...,e-1 and the nonclosed singletons. Write D=|J| and K=max({1} union {|S|:S in J}). The minimum possible maximum rank is K. A parity vector x can be realized at source rank exactly |x|, and no smaller rank can realize it.

**Theorem 4 (full Pareto frontier).** For any allowed maximum rank R>=K let
```
J_R={S in J: |S|=R}, H_R=|J_R|,
r_R=rank_F2 {indicator(S): S in J_R}.
```
Then the minimum number of rank-at-most-R tests is EXACTLY
```
H_R + max(D-H_R, t-r_R).
```
For R<K it is impossible; for R>K this specializes to max(D,t). In particular only the smallest possible rank can impose a count penalty.

Proof of necessity: each S of size R has nonzero feature only at the row indicator(S) among weight-at-most-R rows. Hence all H_R such rows are mandatory (even if tests allow repeated parity rows). Their feature rows are independent by their unique size-R coordinates, and their vector rank is r_R. Remaining tests must supply at least D-H_R feature rank and t-r_R vector rank. This gives the bound.

For sufficiency we first find enough core rows that are independent both modulo the vector span of mandatory rows and modulo their feature span. Every feature is supported in I=[a_t,t] if t active; put d=|I|, or d=0 if inactive. If d>=2, all star pairs {i,t} with i in I minus {t} are features. Their indicator vectors form a basis for the even-weight subspace of I, and their feature rows are independent (distinct pair coordinates). We need min(d-r_R,D-H_R) further independent core rows. The following covers all cases.

* R=1: there are no pairs and d<=1; only nonclosed singletons can be mandatory. Ordinary unit vectors complete the required vector span.
* R=K=2 and d>=2: the mandatory pair vectors span exactly the even-weight subspace (star basis). If there is a lower feature (a nonclosed singleton), take that unit vector, independent modulo the mandatory vector span and with nonzero new feature direction. If none, there is no lower feature direction to supply.
* R=K>=3 and d=R: the sole size-R support is I, of rank 1. If d is odd all d-1 star pair vectors are independent modulo that odd all-one vector. If d is even, take d-2 of the star pairs and one triple containing t: the triple is odd and has its own triple feature coordinate, so both independence requirements hold. All chosen rows have weight <R.
* R=K>=3 and d>R: all R-subsets containing t are mandatory. Their span contains every e_i+e_j with i,j!=t by differencing two such subsets, hence has dimension d-1. If R is even, all mandatory vectors are even and this is exactly the even-weight space; a lower triple containing t supplies the missing odd direction. If R is odd, the span of the mandatory star R-sets is characterized by even weight on I minus {t}; it becomes all of F_2^I if any size-R feature omits t. If not, a star pair supplies the missing vector direction and a new pair feature. Thus when any core vector deficit remains, it is filled by a lower feature.
* R>K: no mandatory rows. For d<=1 the claim is immediate. Otherwise take the d-1 star pairs. If D>=d, an additional feature exists. If a singleton exists, its unit vector is odd and its feature row lies outside the star span. If a nonstar pair exists, use a triple containing it, odd with a nonstar pair coordinate. Otherwise an additional higher feature of size>=3 contains an eligible triple (keep both endpoints and one intermediate), which provides an odd row with a new triple feature. These odd rows have weight <=R, since R>K>=2. Thus min(d,D) core rows independent in both matrices exist.

In the cases R=K the chosen extra core rows are of weight <R and their size-R feature coordinates vanish, so their feature independence modulo mandatory rows follows from the indicated distinct lower-feature coordinates. For the case d=R even, the triple has its own triple coordinate, and the selected star pairs have independent pair coordinates. If d<=1, including J empty, no special construction is needed.

Now complete the feature basis using core indicator rows of supports in J (their feature matrix is triangular by inclusion). Every remaining support has weight <R: size-R supports were mandatory; if R>K all supports are smaller. If there are feature directions still to add after the common core construction, the existing vector span already covers the core. Toggle a distinct outside-tail coordinate onto each of the next such rows while outside coordinates remain. This preserves the feature rows and raises vector rank, without exceeding R. If feature directions run out first, complete vector span by ordinary unit vectors. Consequently after the H_R mandatory rows and D-H_R further feature rows, the vector rank is min(t,r_R+D-H_R); filling the deficit gives exactly H_R+max(D-H_R,t-r_R), as desired. The construction also works for d=0 (no features) by using unit vectors.

The rank r_R itself has the explicit values for R=K>=2: r_R=1 when d=R; when d>R it is d-1 for R even, and d-1 plus the indicator that a size-R eligible support omits t for R odd. If R>K it is zero. At R=1 it is the number of mandatory singleton features. Thus no matrix search is needed to evaluate this frontier. For example p=7,M=8,U the exponent-7 Heisenberg group times C_(7^3), t=3: D=3 (the three pairs), K=2, r_2=2. Exactly four tests of maximum rank two are needed, versus three tests if rank three is allowed. This completes the tradeoff left open in the preceding theorem.

## 6. Reproducibility and status

[Exact Python diagnostic](../sims/fixed_host_composite93.py), blob 2ed7dbe70b564110944f475052589b8dbf216ec6, passed:
- 2,724 comparisons of the criterion against direct full normal-form profile enumeration (1,561 colliding, 1,163 distinguishing test families; small prime powers and composite moduli);
- 3,912 one-height optimal constructions and 524 exhaustive smaller-set exclusions;
- 1,974 all-tame full-tail optimal constructions;
- 4,488 binary bounded-rank optimal constructions and 192 exhaustive smaller-set exclusions.

The finite checks use the exact A35 parameterization, not group enumeration. Threshold patterns overapproximate actual host patterns; the proofs apply to every actual host and every allowed cap. [Lean scalar checks](../sims/FixedHostComposite93.lean), blob 294d52ac646af0d96d8812d2a886c7e01b8cfd47, passed in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: first_torsion_witness, group_coset_overlap (axiom-free), zero_extension_collision, carrier_divisibility, mandatory_bound. Only standard Lean axioms were reported; the ring-image splitting, arithmetic determinant, complete group-spectrum input and rank constructions are analytic proofs, not end-to-end Lean formalization.

New companion mathematical results; independent reviews and external priority assessment remain outstanding. The arbitrary-composite distinguishing-set DECISION problem is solved by Theorem 1; its unrestricted minimum-cardinality optimization has the explicit solutions above, but is not claimed to have a closed formula in all mixed-height wild cases or all isolated-tail tame cases. No original Wang count changed.
