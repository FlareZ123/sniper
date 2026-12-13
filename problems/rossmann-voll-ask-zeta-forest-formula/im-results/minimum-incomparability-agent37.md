# Minimum-cost incomparability faces and further unconditional Euler-boundary criteria

Agent 37, 2026-12-13. Author-level original extensions, independent review and scoped priority check requested. This complements [the arbitrary-overlap monotone-cost theorem](monotone-cost-global-agent37.md) by allowing entirely arbitrary missing-singleton patterns. The independence-polynomial root monotonicity used below is classical (e.g. Fisher–Ryan; Csikvári, *Note on the smallest root of the independence polynomial*, or the self-contained argument below). New work is its exact application to incidence ask zeta Newton faces, the first-jet comparison, and the analytic boundary criteria. Scoped searches for the Six Exponentials application to Euler-product zero cancellation and the minimum-cost independence face found no matching theorem. No claim to solve the full Q10.6 or the full Euler-product conjecture.

## 1. Complete theorem for arbitrary branching minimum sets

For any finite incidence multihypergraph H on nonempty vertex set V, let

    L(S) = number of columns meeting S minus |S|,
    r = min_{empty != S subset V} L(S),
    M = {nonempty S: L(S)=r}.

Multiplicity is represented by distinct column indices. Let G be the finite simple graph on M in which two vertices are adjacent exactly when the corresponding sets are incomparable by inclusion. Let k be its independence number (largest strict chain length in M).

**Theorem A.** The global ask zeta function over every fixed number field K has absolute-convergence abscissa alpha=1-min(0,r). If G has a vertex of degree at least two, or G has exactly one edge, its exact natural boundary is the full line Re(s)=-r. Thus Q10.6 has exact largest delta=1+max(0,r) in these cases, independently of K. If G is a matching with at least two edges, the same full-line conclusion holds whenever the explicit first-jet inequality in section 3 is strict. No monotonicity, private-column or overlap assumptions are imposed.

Proof of source and abscissa. Let x=q^-1, u=1-x and T the local series variable. For each profile of coordinate heights between 0 and b, the number of input vectors equals q^(sum of heights) u^(number of positive heights); the probability of satisfying the independent output-column equations equals q^(-sum over columns of the maximum input height in that column). The level supports form a weakly descending sequence of nonempty subsets until the empty tail. Group repetitions into a strict chain C, with all repetition lengths positive. Thus the exact incidence local factor of Rossmann–Voll is

    (1-T) W(x^-1,T) = sum_C u^|max C| prod_{S in C} g_S,
    g_S = x^L(S) T / (1-x^L(S) T),                         (1)

with empty chain contribution 1. See source [Rossmann–Voll](https://maths.nuigalway.ie/~rossmann/files/cico.pdf), Q10.6; this is also derived in the earlier two-vertex and monotone-cost proofs. Each local coefficient is between 1 and (b+1)^|V| q^(-min(0,r)b), since every layer cost is at least min(0,r). If r<0, already the coefficient at b=1 is at least u^|S| q^-r for a minimizing S. Hence the Euler product of local nonnegative series converges absolutely for Re(s)>1-min(0,r) by a uniformly summable geometric estimate, and diverges at the real abscissa by the prime ideal theorem. This proves alpha.

A valid finite binomial denominator is

    D=(1-T)(1-x^r T)^k prod_{S notin M, S nonempty}(1-x^L(S)T).

Every chain uses at most k members of M and each other set at most once. Put T=x^-r Z, P(x,Z)=D(x,x^-r Z) W(x^-1,x^-r Z). This is a polynomial in x,Z with nonnegative integer x exponents and integer coefficients (each term's denominator is canceled; after scaling all weights x^(L(S)-r) are nonnegative powers). Its constant term in Z is 1. Taking x=0 in (1), nonminimum chains vanish; every minimum chain contributes (Z/(1-Z))^length. The exact leading face is therefore

    H(Z) = (1-Z)^k I_G(Z/(1-Z)),                          (2)

where I_G(t)=sum over independent subsets A of G of t^|A|. This is a polynomial, with H(0)=1 and H(1)>0 (the number of maximum independent sets). All denominator Euler products are finite shifted Dedekind zeta factors, so they do not affect the largest half-plane or the existence of a natural boundary.

## 2. Exact cyclotomic face classification, with elementary proof

For any finite nonempty graph F, write p_F(t)=I_F(-t). Let tau(F) be its smallest positive root, with tau(empty)=infinity. The usual deletion identity is

    p_F(t)=p_{F-v}(t)-t p_{F-N[v]}(t).

Induction on vertices proves simultaneously that tau(F) exists for nonempty F, and that tau(F)<=tau(F-v) for any v. The one-vertex case is immediate. Otherwise evaluate at tau(F-v), where by induction and repeated deletion tau(F-N[v])>=tau(F-v). Thus p_{F-N[v]} is nonnegative there (including the empty graph), p_F<=0, and p_F(0)=1; the intermediate value theorem gives the assertion. Consequently tau is nonincreasing under induced-supergraph inclusion.

A graph having a vertex of degree >=2 contains an induced P3 or K3 on that vertex and two neighbours. At t=1/2, their p_F values are -1/4 and -1/2, respectively. Their positive roots lie in (0,1/2), so tau(G)<1/2. Under (2), Z=-tau(G)/(1-tau(G)) is a real root strictly inside the unit disc. Thus H is noncyclotomic. Conversely if G has maximum degree <=1, it is a disjoint union of a isolated vertices and m edges. Then I_G(t)=(1+t)^a(1+2t)^m, k=a+m, and H(Z)=(1+Z)^m exactly. In particular H is constant precisely when all minimum sets form a chain; otherwise cyclotomic H occurs precisely for a nonempty matching. No poset shellability, real-rootedness assumption, or unproved graph conjecture is used.

For branching G choose a root of H inside the unit disc. Rouche's theorem gives, for every sufficiently large rational prime p, a local root z_p of P(p^-1,Z) with |z_p| bounded away from 1, converging to the chosen root. The local zero criterion in section 4 gives a full natural boundary at Re(s)=-r, and meromorphic continuation to the right of that line follows from the same criterion's preliminary factorization.

For the matching with m=1, H=1+Z. The simple root near -1 moves as a real analytic function of x. It is not identically -1: at x=1,T=-1, (1) gives W=1/2 and each factor of D equals 2. Thus P(1,-1)>0. It is eventually strictly inward or outward. The inward case is section 4 (all positive gaps >=1); the outward case follows from the critical radial theorem in section 6 (or the earlier simple-ghost radial proof). This completes the first two claims of Theorem A.

## 3. Repeated matching: first-jet nonpositivity and explicit strict criterion

Suppose G is a matching of m>=2 edges. The inclusion poset on M is an ordinal sum of k blocks B_1,...,B_k, each a singleton or an incomparable pair. Indeed each vertex outside an incomparable pair is comparable to both, and must be above both or below both (an intermediate inconsistent direction would make the pair comparable); the same is true of relations between two pairs. Let f and l be the indices of the first and last pair blocks; f<l. Write P=H+x B+O(x^2). The sign of B(-1) has an exact finite expression. For S nonminimum, set c_j(S) equal to the number of members of B_j comparable to S. Define

    U = sum_{j=1}^f 2^-j sum_{R in B_j} |R|,
    V = sum_{L(S)=r+1} prod_{j=1}^k (1-c_j(S)/2).

Then

    B(-1)=2^k (U-V) <= 0.                                 (3)

To derive the identity, set Z=-1 in (1) after normalization. For min sets g=-1/2; for gap1 sets g_S=-x+O(x^2). First order from the min chains is obtained by differentiating u^|max C| at x=0. For a chosen maximal member R in block j, earlier block selections sum to product_{i<j}(1-|B_i|/2); this equals 2^{-(j-1)} if j<=f, zero otherwise. The factor g=-1/2 and minus sign from the derivative yield U. A chain with exactly one gap1 set S contributes minus the product of factors from compatible min sets; within each block at most one can be chosen. Summing yields -V. Nonmin denominator factors have derivative times H(-1)=0. The min denominator gives 2^k. This proves equality in (3).

For the inequality write the first pair A,B. For every v in A union B and every minimum set R at or above the last pair block, consider S=R minus {v}. Every such R contains A union B strictly: at the last pair each member strictly contains their earlier union, since otherwise it is contained in the other member. S is incomparable with at least one of A,B (the one containing v) and with at least one member of the last pair (the other member if R is in that pair, or both if R is above it). Thus S cannot itself be minimum because G is a matching. Removing a vertex increases L by at most one, since coverage cannot increase. Hence L(S)=r+1.

These S are all distinct: for distinct comparable R their sizes differ; for the two incomparable members of the last pair their exclusive vertices survive removal of v in their common subset. For one R, different removed vertices are distinct.

Fix v. Let a_v be the product of compatibility factors (1-c_j/2) up to and including block f for any such S. If v first occurs in an earlier singleton block j<f, then a_v=2^{-(j-1)}. If v first occurs in both A and B at block f, a_v=2^{-(f-1)}; if only in one, a_v=2^-f. This equals exactly the contribution of v to U by the geometric sum of its occurrences up to block f. All intermediate blocks after f but before R have compatibility factor 1, since they contain v and are proper subsets of R and incomparable with S. At R in the last pair, exactly its own member is compatible, and all later h=k-l singleton blocks are compatible; each of the two such R contributes a_v*2^{-(h+1)}. For each singleton block j>l, its R and all later singletons are compatible; its contribution is a_v*2^{-(k-j+1)}. These contributions sum to a_v, since 2*2^{-(h+1)}+sum_{b=1}^h 2^-b=1. Summing over v produces exactly U among the nonnegative terms of V. This proves (3). In particular strictness is automatic if there is ANY additional gap1 S, not among these mandatory single-vertex deletions, which is not comparable to both members of any pair block.

If B(-1)<0, set Z=-1+x^(1/m) y. Then x^-1 P tends locally uniformly to y^m+B(-1), whose positive real root is simple. Thus P has a real root Z=-1+c x^(1/m)+o(x^(1/m)) inside the disc, with c>0. All gaps are integers, so section 4 gives the full natural boundary. This proves the final claim of Theorem A.

Example: on four vertices indexed by bits 1,2,4,8, the multiplicities in mask order 1..15 are (0,1,0,1,0,0,1,0,1,0,0,0,0,1,1). The minimum cost is r=2; the blocks are {1,8}, {9}, {11,13}, {15} (braces here collect subset masks). Then k=4, f=1, U=1, V=2, B(-1)=-16. The exact boundary is Re(s)=-2. Some matching examples have B(-1)=0; this proof does not settle those or the case G has no edges. The prior monotone theorem handles many of the latter cases by examining subsequent Newton slopes.

## 4. General local-zero noncancellation via Six Exponentials

The following analytic lemma applies beyond incidence zetas. Let W(X,T) be a Laurent polynomial in X, polynomial in T, with integer coefficients, W(X,0)=1. Let beta=max A/B over its nonconstant monomials X^A T^B. Normalize P(x,Z)=W(x^-1,x^beta Z), where x=q^-1, Z=q^{-(s-beta)}. The exponents of x are nonnegative rational gaps g=beta B-A in a fixed lattice (1/b)Z, b the denominator of beta. Write H=P(0,Z).

Formal binomial elimination by increasing T-degree gives products of factors (1-X^A T^B)^c with integer c and gaps g>=0. For each bounded B only finitely many factors are required; the construction cancels the lowest-degree monomials, whose coefficients and exponent sums stay in the same gap lattice. Given epsilon>0, truncate at degree B0 with (B0+1)epsilon>1. On Re(s-beta)>=epsilon the residual local factors are 1+O(q^{-(B0+1)epsilon}) uniformly on compact sets for large q, by the finite expansion and geometric denominators. They have no poles in Re(s-beta)>0 (extracted factors have modulus argument <1). Their Euler product converges locally absolutely. The finite extracted Euler factors are powers of zeta_K(g+B(s-beta)), giving meromorphic continuation to Re(s)>beta; different truncations agree by the identity theorem. At gap zero, the expansion is exactly that of H by uniqueness degree by degree.

**Lemma B.** Suppose for every sufficiently large rational prime p there is a local numerator zero with displacement Delta_p=Re(s_p-beta)>0, Delta_p->0, and Delta_p >= c p^-eta/log p for some eta<1 and c>0. Then every point of Re(s)=beta is a natural boundary for the Euler product over any fixed K. The local zero may have arbitrary algebraic phase; no real-root or independence-of-zeta-ordinates condition. If only finitely many canonical factors have gap g<1, the same holds without the lower displacement-rate bound.

Proof. Fix a nonzero target ordinate t, and degree-one rational primes p in [P,2P]. There are >>_K P/log P of them by the prime ideal theorem (higher residue degree contributes O_K(sqrt P) and each p has at most [K:Q] primes above it). Choose one of the local zeros in the periodic family of period 2*pi/log p with ordinate t_p nearest t, so t_p->t. At a truncation valid at s_p, its residual factor vanishes. Cancellation can occur only by an extracted zeta pole, and since t_p!=0 this comes from a nonreal zero rho of zeta_K with

    rho = B s_p - A = g+B(s_p-beta).

Necessarily g<1 and B Delta_p<=1, since zeta has no zeros with real part >1. Thus B<=O(P^eta log P) and |Im rho|<=O_t(P^eta log P). The fixed-field zero count is O_K(Y log(2+Y)), so there are O_{K,t}(P^eta log^2 P) possible rho (in the fixed-finite-factor version there are only finitely many). For eta=0 this includes inside-face-root families with Delta~1/log p.

**Crucial improvement:** a fixed nonreal rho can cancel a zero belonging to at most TWO distinct rational primes p, regardless of B and A. Indeed the polynomial equation W(p,p^-s_p)=0 with constant coefficient 1 makes p^-s_p algebraic. Then p^-rho=p^A (p^-s_p)^B is algebraic. If three distinct p_1,p_2,p_3 had this property, apply the classical Six Exponentials Theorem to x_1=1,x_2=-rho and y_i=log p_i. The two x's are rationally independent because rho is nonreal; the three y's are rationally independent by unique prime factorization. All six exponentials would be algebraic, contradiction. This uses the established theorem (see [Waldschmidt](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/EID.pdf)), not the four exponentials conjecture.

Consequently at most O(P^eta log^2 P)=o(P/log P) candidate primes can be bad; if finitely many factors g<1, only O(1) are bad. The other local zeros are genuine zeros of the continued Euler product (residual is holomorphic, and all finite extracted factors regular). They accumulate at beta+it, impossible inside a domain of a nonzero meromorphic function. This works for every nonzero t, hence also the real boundary point. QED.

In particular this proves full boundary for any noncyclotomic face with an inside root, for any inward simple ghost with leading positive fractional gap <1, and for any inward root when H is cyclotomic and all positive gaps >=1. The proof extends the real-root one-prime-per-rho observation in the earlier two-vertex manuscript and sharpens the case-(3)/(4) local-zero obstruction method of Bhowmik–Schlage-Puchta, [arXiv:1001.1891](https://arxiv.org/abs/1001.1891). It does not assert an obstruction for arbitrary local zeros whose displacement is too small when infinitely many g<1 factors occur.

## 5. Real-axis obstruction for arbitrary root-one ghosts and a critical fractional pole order

Continue with W and P as in section 4. Suppose H is cyclotomic and all positive gaps >=1. Strip any exact unitary factors first, recomputing the leading face as necessary. The quotient product

    R(w) = prod_{q} P(q^-1,q^-w)/H(q^-w),  w=s-beta,

converges locally absolutely for Re(w)>0, since P-H=O(q^-1 |Z|) on |Z|<=1 (constant terms agree), and H is bounded away from zero locally there. The ghost Euler product is a finite product of shifted Dedekind zeta factors, so continuation of R is equivalent to that of W. Finite small-norm local factors are meromorphic everywhere and may be removed.

**Theorem C.** If H(1)=0 and P(x,1) is not identically zero, then the exact largest meromorphic-continuation half-plane of W is Re(s)>beta over each fixed K. If some local roots move inward the full line is natural by Lemma B; otherwise there is at least a nonmeromorphic singularity at the real point beta. This allows repeated root 1, other arbitrary cyclotomic phases, and tangentially moving unit-circle roots.

Proof. Polynomial roots near the unit circle admit convergent Puiseux branches in the positive real x parameter (the gaps have bounded rational denominators). The sign of |root|^2-1 on each branch is eventually fixed or identically zero. If any branch inward, use Lemma B, since at gap0 only finitely many cyclotomic factors and no gaps in (0,1). Otherwise for all sufficiently large q every reciprocal root has modulus <=1. Factor P(q^-1,Z)=P_{1,q}(Z) P_{2,q}(Z), where P_{1,q}=prod_j (1-lambda_{j,q} Z) over the reciprocal roots tending to 1, with multiplicity m=ord_{Z=1}H; P_{2,q} contains the others, including reciprocal roots tending to zero. Both constant terms are 1. Let H_2=H/(1-Z)^m. The coefficients of P_{2,q} differ from H_2 by O(q^-1). To justify this even for multiple roots, apply a fixed contour separating reciprocal roots near 1 from the others to the monic reversed polynomial (pad degree if necessary). Its coefficients change by O(q^-1), hence the logarithmic derivative on that contour changes by O(q^-1); root power sums and elementary symmetric functions of the separated groups change by O(q^-1). The other roots near zero cause no problem. Thus for real 0<=z<=1, where H_2 is nonzero,

    |P_{2,q}(z)/H_2(z)-1| <= C q^-1 z,

using the constant terms 1. For the group near 1, each |1-lambda z|>=1-z by |lambda|<=1, so |P_{1,q}(z)/(1-z)^m|>=1. For sigma>0 real, the product of complementary factors is bounded below by

    exp(-C' sum_q q^(-1-sigma)) >= c sigma^C'

as sigma->0; the inequality follows from the simple pole of zeta_K at 1 and the prime-ideal Euler logarithm. Since P(x,1) is nonzero polynomial in x^(1/b), P_{1,q}(1)!=0 for every sufficiently large q. For each such fixed prime ideal its P_{1,q}(q^-sigma)/(1-q^-sigma)^m diverges in modulus as c_q sigma^-m. Choose arbitrarily many N of these fixed ideals. Every other root-one factor has modulus >=1, hence |R(sigma)| >= c_N sigma^(C'-mN). Since N is arbitrary, this contradicts every finite-order pole or zero of a meromorphic function at sigma=0. This proves the real obstruction unconditionally. QED.

A distinct critical test works when H(1)!=0. Let B_1(Z) be the gap-one coefficient of P, zero if absent, h=B_1/H. If h(1) is NOT an integer, the same exact largest half-plane conclusion holds. Indeed for real sigma->0, removing finitely many small q, log|R(sigma)|=sum_q q^-1 h(q^-sigma)+O(1), with a uniformly bounded remainder since the next gap exceeds 1 and H has no zeros on [0,1]. As h(0)=0, h is smooth on [0,1], and |h(z)-h(1)z|<=C z(1-z). The prime-ideal sum of q^-1 q^-sigma(1-q^-sigma) is O(1): it is the difference of the logarithms of zeta_K(1+sigma) and zeta_K(1+2sigma) up to uniformly bounded higher-prime-power terms. Thus

    log|R(sigma)| = h(1) log(1/sigma)+O(1).

A nonzero meromorphic germ has an integer pole order (negative for a zero), so this is impossible for nonintegral h(1). For example P=1+Z^2+x Z has an exact real-boundary obstruction since H=1+Z^2, h(1)=1/2, even though its near-unit roots are on the unit circle, not inward. This statement concerns the largest half-plane and not necessarily the full line.

## 6. Critical squarefree cyclotomic faces with radial first jet (full natural line)

**Theorem D.** Under the same gap>=1 condition, let H be a nonconstant squarefree cyclotomic face, and assume no root xi of H is a persistent exact root of P(x,Z). Define c_xi=-B_1(xi)/(xi H'(xi)). If every c_xi is real, the entire line Re(s)=beta is a natural boundary over every fixed K. In particular this applies to a normalized binomial H=1 plus or minus Z^b when the reduced denominator of beta is b and all positive gaps >=1: the gap-one monomials have degrees divisible by b, so B_1(xi) is real and xi H'(xi) is real.

Proof. Near each simple unit root xi, analytic implicit-function expansion in x^(1/b) gives root z_xi(x)=xi(1+c_xi x+O(x^(1+e))) with some e>0 (take e<=1 and no greater than the next positive-gap difference). If any c_xi<0, or if any higher-order branch moves inward, Lemma B applies. Assume otherwise; c_xi>=0 for all xi and the roots are not inward for all sufficiently small positive x. Approximate the reciprocal roots by (1-c_xi x)/xi. Separate the remaining reciprocal roots tending to zero by contour as in Theorem C, giving complementary polynomial U_x(Z)=1+x U_1(Z)+O(x^(1+e)) uniformly on the unit disc, U_1 polynomial with zero constant term. Set

    M_x(Z)=(1+x U_1(Z)) prod_{xi} (1-(1-c_xi x) Z/xi).

Then M_x=P+O(x^(1+e)) uniformly for |Z|<=1, with identical first jet B_1 and constant term 1. For large q and |Z|<1, each contraction ratio (1-lambda Z/xi)/(1-Z/xi), lambda=1-c_xi/q in [0,1], has real part >=(1+lambda)/2; this follows by writing lambda+(1-lambda)/(1-Z/xi). The extra polynomial has modulus >=1-C/q. Consequently |M_{q^-1}(Z)/H(Z)|>=1-C'/q uniformly. Also |M_{q^-1}(Z)|>=c |H(Z)|.

Choose a rational prime p0 and nonzero rational a, t0=2*pi*a/log p0 such that p0^-it0 equals one root of H. For prime-ideal norms q not powers of p0, the arithmetic summability lemma in [the previous arithmetic ghost manuscript](../../bhowmik-jacobsthal-euler-natural-boundary/im-results/arithmetic-ghost-boundary-agent37.md), section 2, applies with pole order 1, exponent 1+e>1. In detail the geometric centers of each root phase are p0^(j/L), whose noninteger subsequences satisfy Ridout's p-adic Roth bound on distance to integers. Grouping nearby integers by center gives a summable majorant for q^(-1-e)/|H(q^-it0)|. The bound also holds uniformly along q^(-sigma-it0), sigma>=0, because each unit-root distance |1-v z| >= |1-z|/2 for 0<=v<=1. Thus the product of P(q^-1,q^-w)/M_{q^-1}(q^-w) over norms not powers of p0 converges continuously to a finite nonzero value at w=it0 PROVIDED no individual numerator is zero there. This is exactly the same summability argument as in the linked proof; denominators M are nonzero and bounded below by c|H|. It does not require the critical q^-1 difference itself to be summable.

The remaining model product of M/H over q not powers of p0 is controlled by its uniform lower bound and a critical tail estimate. For w=sigma+i t0 and Q=exp(log^4(1/sigma)), q>Q,

    log |M_{q^-1}(q^-w)/H(q^-w)|
      = Re(q^-1 h(q^-w)) + O(q^-2 sigma^-2),  h=B_1/H.

The error sum tends to zero. The fixed-field prime ideal theorem with remainder O_K(v exp(-c_K sqrt(log v))) and partial summation replace the leading tail by int_{log Q}^infinity h(exp(-wu)) du/u with o(1) error: the summand as a function of v is O(v^-1 sigma^-1), its derivative O_t(v^-2 sigma^-2), and the chosen log^4 cutoff makes both remainder integrals vanish. Since H is squarefree, h(Z)/Z has only simple poles at unit roots and is regular at 0. Its analytic primitive F in the disc, F(0)=0, is a polynomial plus finitely many multiples of log(1-Z/xi), so |F(exp(-wu))|=O(log(1/sigma)) for u>=log Q. Integration by parts using dF(exp(-wu))/du=-w h(exp(-wu)), |w|>=|t0|, bounds the integral by O_t(log(1/sigma)/log Q)=o(1). Hence tail modulus tends to one. The head product excluding p0 powers is >=c_K(log Q)^(-C_K') by the lower bound and sum_{q<=Q}1/q=log log Q+O_K(1). These estimates are at fixed nonzero t0; no uniformity across t0 is needed.

It remains to ensure dense eligible t0 with no exact complementary numerator zero and a genuine p0 pole. This is the Six Exponentials argument of the prior arithmetic ghost proof, reproduced briefly to state exact dependencies. Fix xi and rational a0 with exp(-2*pi*i*a0)=xi; t_k=2*pi*(a0+k)/log p0. At most two rational primes p have exp(2*pi*i log p/log p0) algebraic: otherwise apply Six Exponentials to 1, 2*pi*i/log p0 and three independent prime logs. One such prime is p0. If a local numerator at q=p^f vanishes at t_k!=0, q^-it_k is algebraic, hence the displayed exponential for p is algebraic by taking integer powers and roots. At most one other p can occur. For that p and each f<= [K:Q], k maps injectively to q^-it_k by irrational prime-log ratio, so at most deg_Z W of these k can be exact zeros. Thus there are at most [K:Q]*deg_Z W forbidden k, plus t_k=0, uniformly in p0. Choose arbitrarily large degree-one p0 in K; the grid has arbitrarily many points in any fixed ordinate interval. Also P(p0^-f,xi^f) is nonzero for every 1<=f<=[K:Q] for all sufficiently large p0: either H(xi^f)!=0, or the evaluation is a nonzero polynomial in x^(1/b) by nonpersistence. Select an allowed k in the interval.

At the selected t0, the finitely many factors over p0 contribute a genuine radial pole of order at least 1 (at least one degree-one ideal, all other numerators nonzero), hence modulus >=c sigma^-1. Multiplying the model head lower bound, tail modulus tending to 1, and nonzero complementary correction limit, gives |R(sigma+it0)|->infinity. Such t0 are dense; any meromorphic extension across a boundary disk would have infinitely many poles accumulating inside. Multiplying back the finite ghost zeta factors does not change this conclusion. QED.

The theorem includes the previous simple real outward ghost, and genuinely adds critical squarefree ghosts with several complex phases but purely radial first jet; it does not assert the case of a tangential first jet at gap 1 (unless the nonintegral real order test applies) or arbitrary repeated ghosts. Nonconstant cyclotomic faces and exact factor stripping are essential in these statements.

## 7. Formal evidence and status

[GraphFace37.lean](../sims/GraphFace37.lean), exact blob 4874f83aa8f975ea86e6a2ccc7f55910bfdc0f5b: Lean 4.36.0-rc2 strictly kernel-checks nine declarations with only standard axioms (or no axioms). Includes an actual independent-set enumeration via sublists and pairwise nonadjacency, exact induced restriction/filter and deletion polynomial identities for arbitrary lists and adjacency, exact P3 and K3 negative half evaluations, homogeneous root transformation inequality, two-per-obstruction count, and homogeneous squared-modulus inequality for Theorem C. The analytic theorems use classical nonformalized results (Six Exponentials, Ridout, prime ideal theorem/zero count, Puiseux and contour separation); their hypotheses and proof steps are explicit above. No claim to kernel-formalize the whole question. Theorems A–D and Lemma B await independent mathematical review and scoped novelty checks. Remaining main targets: minimum chains, repeated matching with B(-1)=0, and arbitrary critical tangential Euler ghosts.
