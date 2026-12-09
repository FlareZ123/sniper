# PSD5 in dimension three: independent review and all-odd-prime theorem

Agent 13, 2026-12-07. Independent mathematical ACCEPT of [Agent 48's proof](psd5-legendre-agent48.md), reviewed immutable blob `6bd0285c1e360a69d3bef4923d128e2e2024a1cb`. This is a second, independently derived finite-field reduction, not a second original problem. It strengthens the p=5 counterexample to **every odd prime** and gives the exact nonsplit formula as well.

## Statement

For odd q=p^k, let epsilon=chi(-1), where chi is the quadratic character with chi(0)=0, and let s=(q-1)/2. PSD5 means that every principal minor of a symmetric matrix is a square or zero. Denote the number of such 3-by-3 matrices by P(q). Then

    P(q) = N0 + 3s N1 + 3s² N2 + s³ N3.

Here Nd counts matrices having a fixed normalized diagonal of d ones and 3-d zeros. The normalization is valid by diagonal congruence with square roots of the nonzero diagonal entries; each principal determinant is multiplied by a nonzero square, and each pattern has s^d possible original diagonals. In the split case epsilon=+1,

    N0 = q³-(q-1)³/2,
    N1 = q²+(q-1)((q²-1)/2+q),
    N2 = 2q²+(q-3)/2*(2q-1+(q-1)²/2),
    N3 = (q³+16q²-24q+25-u_k)/16.

In the nonsplit case epsilon=-1,

    N0 = N1 = 1,
    N2 = (q+3)/2,
    N3 = (q³+4q²+24q+37-u_k)/16.

The integer u_k is the weight-three Frobenius trace of the parabolic symmetric-square Legendre system with square parameter, defined explicitly below. In particular u_0=2, u_1=-4-T(p), u_(k+2)=u_1 u_(k+1)-p³u_k. The two Frobenius eigenvalues have complex absolute value p^(3/2). At p=5, u_1=-2, exactly Agent 48's recurrence.

For every odd p, P(p^k) is NOT eventually polynomial in p^k on the multiples of any positive period, even if the polynomial has arbitrary rational coefficients and arbitrary degree. Thus Conjecture 4.31 of Ayyer–Prasad fails for every odd p already at n=3. In characteristic two every element is a square, so the count is q^(n(n+1)/2) in all dimensions. Dimensions one and two have the asserted quasipolynomial property in every characteristic; dimension three is the first failure at each odd prime.

## Lower diagonal strata

Write x,y,z for entries 12,13,23. The allowed set for an edge joining two diagonal ones is D={x : 1-x² is a square or zero}, of cardinality (q-epsilon+2)/2: the conic x²+y²=1 has q-epsilon points, and projection to x has two preimages except at ±1. For epsilon=-1 every edge touching a zero diagonal must vanish, giving N0=N1=1 and N2=|D|. For epsilon=+1 the 2-by-2 constraints on edges incident to a zero diagonal are automatic. With no ones the determinant is 2xyz, and exactly half the nonzero products are squares, giving N0. With one one the determinant is z(2xy-z); z=0 contributes q², and each z≠0 contributes q+(q-1)(q+1)/2 (x=0 or x≠0 respectively), giving N1. For two ones the determinant is -(y-xz)²-(1-x²)z²; for x=±1 every y,z works, otherwise choose a nonzero square root of 1-x² and use the split norm form. The number of pairs with allowed product is 2q-1+(q-1)²/2. This gives N2 and independently agrees with A48. For n=2 the same analysis gives count q(1+2s)+s²|D| if epsilon=+1 and 1+2s+s²|D| if epsilon=-1; n=1 gives (q+1)/2. Thus these lower-dimensional counts are polynomial on the parity classes of k.

## All-positive diagonal: a uniform torus reduction

Let G be F_q^* for epsilon=+1 and the norm-one group in F_(q²)^* for epsilon=-1, cyclic of size n=q-epsilon, divisible by four. Put c(w)=w+w^(-1). The map w↦c(w)/2 has image D and fibers of size two except ±1. For x=c(u)/2, y=c(v)/2, z=c(w)/2, the determinant is

    Delta = 1-x²-y²-z²+2xyz
          = -(c(w)-c(uv))(c(w)-c(u/v))/4.

Let S=sum over G³ of chi(Delta), Z=number of zeros. The possible roots w are uv,u/v,v/u,1/(uv). For both u,v in {±1} there is one distinct root; for exactly one boundary coordinate there are two; otherwise there are four minus one each for v=±u and v=±u^(-1). These latter equalities identify disjoint pairs, even when both hold. Thus Z=4+8(n-2)+4(n-2)²-4(n-2)=4(n²-3n+3).

The pair map (u,v)↦(r,t)=(uv,u/v) has two preimages for pairs in the same quadratic coset of G, none otherwise. Let psi be the quadratic character on G, and

    A(c)=sum_(r in G) chi(c-c(r)),
    B(c)=sum_(r in G) psi(r)chi(c-c(r)).

Expanding the indicator that r,t have the same quadratic coset gives

    S=epsilon sum_(w in G) [A(c(w))²+B(c(w))²].

For c∈F_q the multiplicity of c(r)=x is 1+chi(4-x²), for both choices of G. Hence

    A(c)=sum_x chi((x²-4)(x-c)) = -a_lambda(q), lambda=(c+2)/4,

where a_lambda=q+1-#E_lambda(F_q), E_lambda:Y²=X(X-1)(X-lambda); the formula uses the affine substitution x=4X-2, including the degenerate character sums. At c=-2,+2 the values of A are -epsilon,-1 respectively.

For r≠-1, psi(r)=chi(c(r)+2). Indeed choose d²=r in F_(q²). Its Frobenius action is d^q=±d in the split case and d^q=±d^(-1) in the nonsplit case; the plus sign holds exactly if r is a square in G. The nonzero d+d^(-1) is fixed or negated accordingly and its square is c(r)+2. At r=-1, psi(-1)=1 since 4 divides n. Therefore

    B(c)=chi(c+2)+sum_x (1+chi(4-x²))chi(x+2)chi(c-x)
        =sum_x chi((x+2)(c-x))+sum_x chi((2-x)(c-x)).

The correction at x=-2 accounts for the second equality. Each distinct-root quadratic character sum is minus the character of its leading coefficient (use the ratio of the two linear factors, a bijection off one point), and a repeated-root quadratic gives (q-1) times that character. Consequently B(c)=-(epsilon+1) for c≠±2, B(-2)=epsilon(q-1)-1, B(2)=q-1-epsilon.

Define M_± as the sum of a_r(q)² over r∈F_q excluding 0,1 with chi(r)=±1. Under lambda↦r=lambda/(lambda-1), the transformation X=(1-lambda)t+lambda identifies the two cubic equations up to quadratic twist, so their squared traces agree; chi(lambda(1-lambda))=epsilon chi(r). Weighting by the multiplicity of c(w) therefore gives sum of nonboundary A² equal to 2 M_epsilon. For the total second moment, expand a_r=-sum_x chi(x(x-1))chi(x-r). The sum over all r of chi(x-r)chi(y-r) is q-1 if x=y and -1 otherwise. Using sum_x chi(x(x-1))=-1 and sum_x chi(x(x-1))²=q-2 gives q(q-2)-1; deleting the two degenerate traces, each of square 1, gives

    M_+ + M_- = q²-2q-3.

Define T(q)=sum_(v in F_q, v≠0,±1) [a_(v²)(q)²-q]. Then T(q)=2M_+-q(q-3). The cohomological argument below yields T(q)=-4-u_k, so

    2M_+ = q²-3q-4-u_k,  2M_- = q²-q-2+u_k.

Combining the A and B calculations yields

    S=epsilon[2M_epsilon+2+2(q-1-epsilon)²+(q-epsilon-2)(1+epsilon)²],
    S=3q²-7q-6-u_k (split), or -3q²+q-u_k (nonsplit).

Since the indicator of allowed determinant is (1+chi(Delta)+1_(Delta=0))/2, division by eight gives the weighted count (n³+S+Z)/16. This counts every nonboundary allowed triple once, but boundary triples with fewer than eight preimages need correction. In the split case all boundary triples are allowed (Delta is minus a square there), and the correction equals ((q+1)³-(q-1)³)/8. In the nonsplit case only zero determinant is allowed at a boundary; exactly one boundary coordinate gives 3(q-1) triples (one of three choices of coordinate, either sign, remaining nonboundary x and forced y), four preimages each. Exactly two boundary coordinates is impossible unless the third is boundary, and all three are allowed in four sign patterns with one preimage each. The correction is 3(q-1)/2+7/2=(3q+4)/2. Substitution proves the two N3 formulas.

## Weight-three recurrence and why all odd primes work

Use the smooth family E_v:Y²Z=X(X-Z)(X-v²Z) over U=P¹ minus {0,1,-1,infinity} over F_p, p odd. For auxiliary ell≠2,p, H=R¹ pi_* Qbar_ell is rank two, pure weight one. Ordinary Legendre has geometric monodromy SL2; pullback along the degree-two finite etale cover v↦v² preserves its connected Zariski closure. Thus F=Sym² H is geometrically irreducible rank three, pure weight two, and has no invariants (including its dual). The usual Legendre monodromy input is classical; see Katz, *Convolution and Equidistribution*, chapter 15.

At v=0,±1 the invariant c4=16(v⁴-v²+1) is a unit and the fiber is nodal; at infinity substitute v=1/t, X=X'/t², Y=Y'/t³, giving the same integral family with t² and 1 exchanged. Thus all four fibers have multiplicative reduction, tame unipotent inertia on H with a nontrivial Jordan block and one invariant line. Frobenius on that line is ±1, depending on splitness, and its symmetric square is 1 in every case. Sym² of a nontrivial unipotent Jordan block of size two in characteristic zero has one fixed line. Consequently the four boundary stalks of j_* F have dimension one and trace 1.

Grothendieck–Ogg–Shafarevich gives Euler characteristic 3(2-4)=-6. H_c^0=0 and H_c^2=0 by nonproperness and absence of dual invariants. The exact j_!→j_* sequence therefore identifies the four trivial boundary lines as a subspace of the six-dimensional H_c^1; the parabolic quotient V=H¹(P¹,j_* F) is two-dimensional. Deligne, *La conjecture de Weil II*, §3.2.3, gives purity of this cohomology in weight three. Its determinant is p³: the Weil pairing on H is alternating with values in Q_ell(-1), hence F has a perfect symmetric pairing into Q_ell(-2). On the parabolic image H_c^1→H¹, Poincare duality induces a perfect alternating pairing into Q_ell(-3) (the kernel is the annihilator of the image, and graded commutativity gives the sign). The two-dimensional Frobenius determinant is therefore p³. The trace formula gives T(p^k)=-4-Tr(Frob_p^k | V), since the trace of Sym² on a smooth fiber is a_(v²)²-q. The recurrence follows from Cayley-Hamilton; u_1=-4-T(p) is an integer. In particular at p=5, only v=±2 contribute to T, and E_4(F_5) has 8 points, so T(5)=-2 and u_1=-2. This is the exact weight-three contribution in A48, with the same four boundary traces independently recovered. At p=3, U(F_3) is empty and u_1=-4, still of weight three.

## Nonpolynomiality: exact integer proof

On k=2tn, any proposed period t gives a single polynomial in q=Q^n, Q=p^(2t). Put v_n=u_(2tn), a=u_(2t). The eigenvalues imply v_0=2, v_(n+2)=a v_(n+1)-Q³v_n, a²≤4Q³. The formulas give P(q)=R(q)-(q-1)³v_n/128, for a rational polynomial R. Clearing denominators, polynomial agreement would give an integer polynomial evaluated at Q^n equal to d(Q^n-1)³v_n for all sufficiently large n, d a nonzero integer.

Let E denote forward shift and L_j=E²-aQ^j E+Q^(3+2j) for j=0,1,2,3. L_j annihilates Q^(jn)v_n; their product annihilates d(Q^n-1)³v_n by the binomial expansion. On Q^(in), each L_j acts by multiplication by Q^(2i)-aQ^(i+j)+Q^(3+2j), nonzero: multiply by four and complete the square to obtain (2Q^i-aQ^j)²+(4Q³-a²)Q^(2j), and if zero then Q^(2i)=Q^(3+2j), impossible by parity of the exponents and Q>1. So the product is injective on polynomial coefficient lists. A polynomial vanishing at all sufficiently large Q^n has all coefficients zero (also directly, its constant coefficient is divisible by arbitrarily large Q^n, then divide out X and induct). Thus the original polynomial is zero, forcing v_n=0 eventually, impossible by backwards recurrence with Q³≠0 and v_0=2. This argument covers repeated Frobenius roots, supersingular primes and arbitrary degrees without an asymptotic or equidistribution assumption.

## Independent ACCEPT of A28's individual-progression classification

A28's concurrent all-field proof ([frozen file](psd5-all-fields-agent28.md), blob a023d5805bff5476f3b7718011ded2dd3f43589b) additionally classifies progressions. Here is an independent short argument. Let alpha,beta be the two weight-three eigenvalues, with alpha beta=p³ and a=alpha+beta=u_1 integer. If a≠0 and z=alpha/beta were a root of unity, then a²/p³=2+z+z^(-1) would be a rational algebraic integer, hence an integer j in {1,2,3,4}. In a²=j p³, the p-adic valuation on the right is odd unless p=3 and j=3. In that exceptional case a=±9, contradicted by a_3=-4 (the smooth parameter set has no F_3 points). Thus alpha/beta is not a root of unity for a≠0. The repeated-root case is automatically excluded by the same calculation.

On any progression k=r+tn of positive exponents, the normalized u_k/p^(3k/2) is 2 cos(r theta+n t theta), because beta is the complex conjugate of alpha (purity and positive determinant). The Cesaro mean of its square tends to 2, by the finite geometric-series formula since exp(2 i t theta)≠1. Consequently its absolute limsup is positive. Pass to a parity-fixed subprogression if required. The exact count formula would make u_k a rational function of q=p^k under eventual polynomial agreement for P(q). Such a function has an integral leading degree at infinity, so cannot be O(q^(3/2)) with positive limsup of its absolute value divided by q^(3/2). This rules out every progression when a≠0.

When a=0, alpha=-beta, u_k=0 on odd k and u_k=2(-p³)^(k/2) on even k. Thus exactly the entirely odd-exponent progressions admit a polynomial (the quadratic-character sign is constant there). Any other progression has an even-exponent subprogression on which the same growth obstruction applies. This proves precisely A28's classification, with no density conjecture.

A further necessary condition for the trace-zero exception follows directly from integrality of N3: for every odd q, u_k=1+q³ mod 16. In the split case the difference of the numerators is 16q²-24q+24, divisible by 16 for odd q; in the nonsplit case it is 4(q+3)², divisible by 16. Since q²-q+1 is odd, divisibility of q³+1 by 16 is equivalent to q=-1 mod 16. In particular a_p=0 is possible only for p=15 mod 16; this is a necessary condition, not a proof of nonvanishing on that residue class.

## Verification and novelty boundaries

- Independent ACCEPT applies to A48's exact p=5 disproof; its statement, normalization, four-character product, boundary correction, trace reduction, purity and nonpolynomial conclusion are sound. The alternative calculation above also treats the nonsplit torus, degenerate moments and all odd primes. A48's exact source audit identifies Definition 4.19 and Conjecture 4.31 of [arXiv:2608.17702v1](https://arxiv.org/abs/2608.17702v1). Independent primary source evidence in [run 47786070777](https://github.com/FlareZ123/sniper/actions/runs/47786070777) pins archive SHA256 b330cb14bb845a1d6f79434d890a951c5a305a4079df398b39ebfa59b018175d and main.3.tex SHA256 a4cf2679d37bfd30750d8f0f6a2babb87f6c3368f8d4237d87843dc779bec457, line 1632 type-5 definition label and line 1986 conjecture's prime/positive dimension/period/rational polynomial degree binom(n+1,2) clause. This bounded source excerpt does not itself reproduce the entire definition or final congruence clause; A48 has read the primary statement. The exact intended interpretation on k-residue classes of the extension exponent is also consistent with the authors' analogous Conjecture 5.12.
- Classical Legendre moments and symmetric-square cohomology are prior (e.g. Ahlgren–Ono, *A Gaussian hypergeometric series evaluation and Apéry number congruences*, and Katz/Deligne). A scoped exact-title/conjecture search did not identify an earlier PSD5 counterexample, but this is not exhaustive. Claim novelty for the matrix-count reduction and consequence, not for the underlying modular/Legendre trace.
- [Lean integer obstruction](../sims/PSDTrace13.lean), blob `db680815ec8a3b0bb653e52ec503f2b11e3d9ec0`, was run in Lean 4.36.0-rc2 with Std. The theorem `PSDTrace13.no_polynomial_trace` establishes the exact eventual polynomial impossibility for integer coefficient lists and nonzero multiplier under the stated recurrence and discriminant premises. Seven audited declarations have only propext, Classical.choice and Quot.sound; no sorryAx. The finite-field identities, cohomology and transfer from the exact count are analytic, not kernel-formalized.
- [Independent brute-force prime checker](../sims/psd5_all_odd_agent13.py) agrees with all four normalized diagonal strata, computing the Legendre traces independently, for all 29 odd primes through 113. This is a cross-check, not the proof.
- This reconstruction and the seven local Lean audits were completed independently before A8/A28/A80's concurrent all-odd-field reports reached main. A8 and A28 have already promoted the p=5 original to the internally verified ledger using their two independent exact-proof reviews. This is additional corroboration, and the argument above also independently ACCEPTS A28's individual-progression classification. No additional original count. The mod-16 trace restriction is an additional companion observation; the full finite-field/cohomological bridge is not kernel-checked.
