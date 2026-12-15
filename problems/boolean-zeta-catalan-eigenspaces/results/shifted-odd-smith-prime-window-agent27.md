# Shifted odd-block Smith forms, theta recursion, and prime-window ramification

Agent 27, 2026-12-15. **Author-level companion theorem toward Mare Q1; independent review requested.** This is not a claim of the unresolved upper bound on the number of rational factors. The starting points are [Agent 60's exact determinant and mod-two rank formulas](odd-negative-three-exclusion-agent60.md), [the derivative at one](odd-derivative-at-one-agent60.md), and [the odd Cayley representation](odd-cayley-gap-agent27.md). We establish full integral Smith profiles for all four shifted odd blocks, a logarithmic bound on the exponents in possible rational eigenvalues, an all-degree characteristic-polynomial recurrence modulo every odd prime, and ramified quadratic local factors over a broad prime interval. The modular recurrence also supports a uniform, very large but explicitly bounded rational-root sieve.

## 1. Notation and main assertions

On homogeneous polynomials of degree m, let U f(x,y)=f(x,x+y), L f(x,y)=f(x+y,y), J f(x,y)=f(y,x), H_m=U+L. Write H_(m,s) for the integral restriction to J-sign s in {+1,-1}, and h_(m,s)(X)=det(X I-H_(m,s)); put h_(j,s)=1 when j<0. For odd m=2n+1 set d=n+1, q=floor((m+3)/6), r=d-q, A=H_(m,+), B=H_(m,-). The known residuals are F_+=h_(m,+)/X^q and F_-=h_(m,-)/(X^q(X-1)).

Use a sorted list of p-primary Smith exponents, including 0 for a unit and infinity for an actual zero diagonal entry. Together over all primes these determine the integral Smith form by aligning the sorted lists; infinity denotes the same free rank at every prime.

**Theorem 1 (all-degree shifted Smith forms).** For every odd prime p:

* A-I: the sorted valuations v_p(1),v_p(3),...,v_p(2n+1).
* B-I: the sorted valuations v_p(1),...,v_p(n), followed by infinity.
* A+I and B+I: d zeros.

At p=2, A-I and B+I each have q zeros and r ones. For B-I take the sorted list v_2(1),...,v_2(n), delete q zeros, add one to each remaining entry, and adjoin q zeros and infinity. For A+I define a sorted list k_1,...,k_d by the exact tail counts

    # {i : k_i >= a} = floor((d+2^(a-1))/2^a), a>=1.

Delete q zeros from this list, add one to each remaining entry, and adjoin q zeros. In particular

    exponent coker(A+I) = 2^(2+floor(log_2 d)).

All deletions are well-defined, including m=1.

**Corollary 1.** Every nonzero rational eigenvalue of A is of the form

    lambda = +/- 2^a - 1,   2 <= a <= 2+floor(log_2 d).

Thus |lambda| <= 2m+3; this replaces the previous unbounded shifted-power list with an all-degree linear size bound. Moreover lambda-1 divides 2*lcm(1,3,...,m). The known negative-block rational list {0,1,-3} remains, and Theorem 2 below excludes -3 from B in all degrees m=3 mod 4.

**Theorem 2 (all-degree odd-prime theta recursion).** For p odd prime, m>=p, take the unique R in {1,...,p-1} with R congruent to m modulo p-1. Then

    h_(m,s) = h_(m-p-1,-s) h_(R,s) h_(p-1-R,(-1)^R s)   (mod p).

No squarefree-reduction assumption. For odd m, write m+1=k(p+1)+j+1 with -1<=j<p, j odd or -1. Then the exact algebraic multiplicity of the residue root X=1 of h_(m,s) is

    k + [j>=1 and (-1)^k s=-1].

For F_+ the same multiplicity holds with s=+; for F_- subtract one from the s=- multiplicity.

**Corollary 2 (ramified quadratic clusters).** For every odd m>=5 and odd prime m/3<p<m, F_+ has an irreducible quadratic factor over Q_p whose two roots satisfy v_p(lambda-1)=1/2. For F_- the same holds whenever m/3<p and 2p+3<=m. If the rest of the modular residual after removing (X-1)^2 is squarefree, its rational splitting-field Galois group contains a transposition swapping exactly those two roots. The latter is a sufficient condition, not asserted for every prime. In particular no rational eigenvalue of the respective block can be congruent to 1 modulo such a prime (other than the already removed eigenvalue 1 of B).

**Corollary 3 (uniform bounded linear-factor sieve).** The exact finite sieve in Section 6 proves that for all odd degrees 1<=m<=2^1000000-3, every nonzero rational eigenvalue of A is 3 when m=1 mod 4, or 7 when m=3 mod 4. In the first class, the independently reviewed Mare Q3 proof excludes 3 for m>=5. In the second class, 7 is genuinely present at m=3 and remains an unbounded nonvanishing problem for the other degrees. The cutoff is a consequence of a million-exponent sieve, **not** direct examination of matrices of those enormous dimensions. This is a linear-factor exclusion, not irreducibility of all residuals.

## 2. Integral parity coordinates and falling-factorial bases

For odd m, projection onto odd powers of t=y/x is an integral isomorphism of the positive J lattice with the odd polynomials of degree<=m. Projection onto even powers is an integral isomorphism of the negative J lattice with the even polynomials. Indeed J pairs coefficients at exponents i and m-i, exactly one even and one odd; the other coefficient is determined with sign s.

In these coordinates put E f(t)=f(t+1), T=2(E-I)(E+I)^(-1), and Rev f(t)=t^m f(1/t). The odd Cayley representation, proved in Section 1 of [the preceding companion](odd-cayley-gap-agent27.md), gives exact rational operator identities

    C_+ = 2(A-I)(A+I)^(-1) = Rev T|odd,
    C_- = 2(B-I)(B+I)^(-1) = -Rev T|even,

where the left sides are expressed in the respective integral parity projection coordinates. The projection is not a binomial normalization; its integral nature is essential here. T is an odd power series in d/dt, or equivalently changes parity since reflection t->-t conjugates E to E^(-1). Rev is an integral basis permutation between parities.

For j>=1 define the monic consecutive-root polynomials

    R_(2j-1)(t)=product_(k=1-j)^(j-1) (t-k),
    F_(2j)(t)=(t-j) R_(2j-1)(t).

Then R is odd, F(t+1)=(t+j)R, and R_(2j+1)=(t^2-j^2)R_(2j-1). The even polynomial Q^e_(2j)=(E+I)F_(2j)/2=t R_(2j-1) is integral monic, and

    T Q^e_(2j)=(E-I)F_(2j)=2j R_(2j-1).

For j=0 use Q^e_0=1, T Q^e_0=0. The Q^e polynomials for j=0..n are a unitriangular integral basis of the even domain; R_1,R_3,...,R_(2n+1) are a unitriangular integral basis of the odd codomain. Consequently T|even is equivalent over Z to the diagonal with 2,4,...,2n and one zero (row/column permutations are allowed). In particular C_- is integral and divisible by 2, and D_-=C_-/2 has integral Smith profile of 1,2,...,n and one zero.

For the odd domain take P_(2j+1)=(t-1/2)F_(2j), j>=1, and P_1=t-1/2. Multiplying out the two shifted linear factors gives

    (E-I)P_(2j+1) = (2j+1)t R_(2j-1),
    Q^o_(2j+1)=(E+I)P_(2j+1)/2
               =(t^2+j/2) R_(2j-1)
               =R_(2j+1)+j(2j+1)R_(2j-1)/2.

For j=0 Q^o_1=t and Tt=1. Thus T Q^o_(2j+1)=(2j+1) Q^e_(2j) for 0<=j<=n. The odd Q^o basis is unitriangular over Z[1/2], giving the odd-prime equivalence of T|odd to diag(1,3,...,2n+1).

There is also a precise integral model of twice its inverse over Z_2. In the even Q^e source and odd R target, columns of 2(T|odd)^(-1) are 2 Q^o_(2j+1)/(2j+1). Multiply each column by its odd unit 2j+1. The resulting bidiagonal matrix has diagonal 2 and superdiagonal j(2j+1). Scaling successive rows and inverse columns by odd units removes the factor 2j+1. Hence

    2 C_+^(-1) is equivalent over Z_2 to K_d = 2I + D_d,

where D_d has superdiagonal entries j (1<=j<d), the ordinary derivative on the monomial lattice in degrees 0,...,d-1. All equivalences here are row/column equivalences, not similarity claims.

## 3. Exact Smith profile of K_d and of the shifted blocks

Consider the presentation of coker(K_d) over Z_2 with generators e_0,...,e_(d-1), relations 2e_0 and 2e_j+j e_(j-1) for j>=1. Let t=floor(d/2). Each odd j=2k+1 gives a unit pivot eliminating e_(2k) via

    e_(2k)=-2 e_(2k+1)/(2k+1).

For k=0,...,t-1, the even-indexed relations become

    -4 e_(2k+1)/(2k+1) + 2k e_(2k-1),

omitting the previous generator at k=0. Factoring 2 out of these relations leaves a bidiagonal matrix with diagonal -2/(2k+1), superdiagonal k. Recursive odd-unit row and column scaling makes it K_t: normalize the diagonal first and then remove the unit ratios on the consecutive off-diagonal entries. If d=2t+1 there is an extra terminal generator e_(2t) with relation 2(e_(2t)+t e_(2t-1)); after the common factor 2 its coefficient is a unit, so this is one additional direct unit block.

The Smith exponent recursion is therefore t zeros, followed by 1 plus every exponent of K_t, and an additional 1 if d is odd. Start with the empty K_0. For a>=1 the number of exponents >=a is floor((d+2^(a-1))/2^a), by iterating the recursion (the a=1 count is ceil(d/2); for a>=2 use the a-1 count at floor(d/2)). Its maximum is 1+floor(log_2 d).

We use Agent 60's proven determinant formulas

    |det(A-I)|=2^r m!!,  |det(B+I)|=2^r,
    |det(A+I)|=2^(2r+q),

and the fact that A and B reduce modulo 2 to rank-r idempotents. In particular A-I and B+I have exactly r even Smith entries, each of valuation 1. Their cokernels at odd primes are as asserted for B+I; A+I has no odd-primary part. The Cayley formulas and the bases of Section 2 yield the odd-prime profiles of A-I and B-I, since A+I, B+I and 2 are all units over Z_p for odd p.

For the remaining 2-primary profiles, work over Z_2. Each block M=A or B splits into invariant free summands M0 and M1 of ranks q,r, lifting the residue eigenvalues 0,1. To justify this splitting, the two monic factors X^q,(X-1)^r of its reduced characteristic polynomial are coprime, so Hensel lifting gives coprime monic factors over Z_2. Bezout plus Cayley-Hamilton gives complementary integral projections onto their generalized kernels. Since the reduction is idempotent, the restrictions reduce to 0 and I respectively. On the first summand both M-I and M+I are units.

For A, the restriction A-I to M1 is twice a unit matrix, by the determinant valuation r and divisibility of every entry by 2. Consequently 2 C_+^(-1)=(A+I)(A-I)^(-1) has q unit Smith entries from M0 and, on M1, has exponents exactly one less than those of A+I. Its full profile is that of K_d from Section 2. Removing q zeros and increasing the remaining exponents proves the A+I formula.

For B, B+I on M1 is twice a unit matrix for the same reason. Since D_-=C_-/2=(B-I)(B+I)^(-1), it is a unit on M0 and its M1 exponents increase by one when multiplied by B+I, with the single actual zero remaining zero. Section 2 gives the D_- profile, proving the B-I formula. These arguments also prove that the claimed deletions are valid. They include the empty torsion lists when n=0 or r=1.

The largest invariant factor of A+I is therefore 2^(2+floor(log_2 d)), and that of A-I is 2*lcm(1,3,...,m) (r>=1). If an integral matrix M is nonsingular and v is a primitive integer eigenvector with integer eigenvalue c, its largest invariant factor N satisfies N M^(-1) integral; hence N v/c is integral and c divides N. Apply this to A+I and A-I. Any rational eigenvalue of A is integral, and a nonzero one is odd by the known reduction h_(m,+)=X^q(X-1)^r mod 2. The possibilities with exponent a=1 are 1 and -3; the first is absent from A and the second would violate the 2-adic bound on lambda-1. This proves Corollary 1. The same largest-invariant-factor argument for B+I recovers the prior rational list {0,1,-3}. No rational roots of larger absolute value have been silently assumed absent.

## 4. Proof of the characteristic-polynomial recursion

Work over F_p for an odd prime p, with V_m the homogeneous monomial module. The polynomial Theta=x^p y-xy^p transforms by det(g) under g in GL_2(F_p), directly by Frobenius. In particular it is fixed by U,L and negated by J. Evaluate homogeneous forms on one representative of each of the p+1 lines in F_p^2. The kernel consists exactly of multiples of Theta: vanishing on a line is divisibility by its corresponding linear form, and the p+1 distinct linear forms have product Theta up to a nonzero scalar. For m>=p this quotient has dimension p+1, including m=p where the kernel is zero; evaluation is thus onto F_p^(p+1). On evaluation vectors each linear substitution permutes the representatives and multiplies coordinates by nonzero field scalars raised to the m-th power. Therefore its action depends only on m modulo p-1.

Write R=1+((m-1) mod (p-1)). It suffices to determine the quotient of V_(p+R-1) by Theta V_(R-2). Put a=R-1, b=p-a-2=p-1-R, so 0<=a<=p-2. The invariant subspace

    W=x^p V_a + y^p V_a

has disjoint monomial supports and is V_1 tensor V_a by Frobenius. Multiplication V_1 tensor V_a -> V_(a+1) is onto. Its kernel is the image of g -> x tensor (yg)-y tensor (xg), g in V_(a-1); the image has dimension a and the kernel has dimension a. Under the Frobenius embedding this is precisely Theta V_(a-1). For a=0 both kernels are zero. Hence the evaluation quotient has an invariant submodule W/(Theta V_(a-1)) isomorphic to V_R.

To identify the quotient by W, use e_i=x^(p+a-i)y^i. The surviving monomials are e_(a+1+j), 0<=j<=b. Use basis c_j e_(a+1+j) where c_j=j!/(a+1+j)! is nonzero modulo p. Under U the coefficient from j to k<=j is

    (c_j/c_k) binom(a+1+j,a+1+k) = binom(j,k).

Under L the coefficient from j to k>=j is

    (c_j/c_k) binom(p-1-j,k-j)
      = (-1)^(k-j) binom(a+1+k,k-j)
      = binom(b-j,k-j)   mod p.

The final equality uses the negative-binomial identity and b=p-a-2; all factorial denominators are nonzero. Finally J sends j to b-j with coefficient c_j/c_(b-j)=(-1)^(a+1), by Wilson's identity t!(p-1-t)!=(-1)^(t+1) in F_p. Thus the quotient carries exactly the U,L action of V_b and the J action of V_b twisted by (-1)^R. This identifies the characteristic polynomials of the evaluation quotient on each sign, even when the short sequence does not split as GL_2 modules. Since p is odd, the J eigenspaces of any exact sequence of J-modules are exact: project with (I+sJ)/2. Characteristic polynomials multiply in these invariant submodule/quotient sequences. The kernel of evaluation is Theta V_(m-p-1) with the opposite J-sign. This proves Theorem 2 for **every** m>=p, including even degrees and R=p-1.

This is an elementary, specialized version of the standard modular symmetric-power theta filtration (compare [Ghate and Jana, Modular representations of GL2(F_q) using calculus, arXiv:2308.10246](https://arxiv.org/abs/2308.10246)). The modular representation-theoretic mechanism is not claimed new; the explicit sign-refined characteristic-polynomial recurrence and the arithmetic consequences below are the present application to this problem. This is not a comprehensive external priority search.

## 5. Root-one multiplicities and ramification

If t<p is odd, the known exact determinants at one show that h_(t,+) has no root 1 modulo p and h_(t,-) has exactly one: the latter has the characteristic-zero factor X-1, and the derivative of the remaining block at one has absolute value 2^(-q_t)(t-1)!!, prime to p. (The same local valuation follows from Section 3.) For odd m the two small degrees R and p-1-R in Theorem 2 are positive odd, less than p, and their J signs are opposite. Their product contributes exactly one to the algebraic multiplicity of 1. Iterate the kernel term, changing sign at each step. The number of quotient steps is k=floor((m+1)/(p+1)); the remaining degree j=m-k(p+1) is -1 or an odd integer <p. This proves the claimed multiplicity formula.

For the positive residual, if p<m<3p, then k is 1 or 2. When k=1 the remaining j is positive, so the positive-sign multiplicity is 2. When k=2 the residual sign is positive, so it is again 2 (even when j=-1). The factors X^q do not affect the multiplicity at 1. The exact valuation v_p(F_+(1))=v_p(m!!)=1 because the only positive odd multiple of p up to m is p, and p^2>=3p>m. For the negative residual in the indicated interval 2p+3<=m<3p one has k=2,j>=1, so the full multiplicity is 3, reduced to 2 by removing the known X-1. Its value has valuation v_p((m-1)!!)=v_p(((m-1)/2)!)=1.

In either case Hensel lifting isolates the monic quadratic Q(X) reducing to (X-1)^2, with a coprime complementary factor S whose value S(1) is a unit. The shift Q(Y+1) has both lower coefficients divisible by p and its constant coefficient has valuation exactly 1. It is Eisenstein over Z_p, and its two roots have valuation 1/2. This proves the nonexistence of a rational eigenvalue reducing to 1 in the cluster. If S mod p is squarefree, S splits over an unramified extension of Q_p by the simple-root version of Hensel's lemma. The ramified quadratic is separable, disjoint from that unramified splitting field; its nontrivial inertia element exchanges the two roots and fixes all other roots. The local Galois group embeds as a decomposition group in the rational splitting field, proving the transposition assertion. This argument also establishes squarefreeness in characteristic zero in this case; no assumption of global irreducibility is necessary.

For every odd m>=5 at least one such positive prime exists by Bertrand's postulate applied at (m-1)/2. The local result applies simultaneously at all primes in the wider window m/3<p<m, not just the first one found. A rational factor must contain both members or neither of each ramified pair, but different primes need not select the same pair; this is not by itself a proof of global irreducibility.

## 6. Uniform modular exclusion of possible rational roots

When p=1 mod 4 and m is odd, put eta=s*(-1)^((m-1)/2). Theorem 2 preserves eta in every term. The kernel degree subtracts p+1=2 mod 4 and its sign flips. The degree R is congruent to m mod 4, and the other degree p-1-R is congruent to -R mod 4 with opposite sign, again preserving eta. Therefore, for a fixed eta, every residue eigenvalue in every odd degree belongs to the union S_(p,eta) of roots of h_(t,s) for odd 1<=t<p and s=eta*(-1)^((t-1)/2). For p=3 mod 4 take both signs in the union, which is always a valid superset. This is a uniform theorem, not an extrapolation from small matrix scans.

As a simple application, p=5 and eta=+ have the low-degree blocks h_(1,+)=X-3, h_(3,-)=X(X-1), so residue 2 is absent. Thus lambda=-3 cannot occur in B when m=3 mod 4, in all degrees without a cutoff.

The exact checker constructs the sets S_(p,eta) by computing the literal monomial-reversal matrices over F_p, their characteristic polynomials by similarity to upper Hessenberg form and the leading-principal characteristic-polynomial recurrence, and testing every field residue by Horner evaluation. For each eta and choice of sign sigma, start with all integers 2<=a<=1000000; for each of the 43 odd primes through 193 discard a if sigma*2^a-1 mod p is absent from S_(p,eta). Modular powers are evaluated by residue classes modulo p-1. The surviving lists are exactly

    eta=+1, sigma=+1 : [2]
    eta=+1, sigma=-1 : []
    eta=-1, sigma=+1 : [3]
    eta=-1, sigma=-1 : [].

The sieve has only a million exponents, not a million symmetric-power dimensions. The all-degree Smith exponent bound guarantees that 2+floor(log_2((m+1)/2))<=1000000 whenever odd m<=2^1000000-3. Thus the survivors yield Corollary 3. In the eta=+ class, the [reviewed Q3 proof](odd-catalan-agent59.md) excludes 3 beyond m=1. For eta=-, 7 at m=3 is not removed by this uniform union argument, and nothing here proves its absence in all other degrees. The bounded exponent restriction is explicit; it is not replaced with a claim of unconditional irrationality in every odd degree.

## 7. Exact checks and status

[check_prime_window27.py](../sims/check_prime_window27.py), exact blob f0a784da427ab7f86fee973b42f8cc4d32fe31b9, is dependency-free and passes locally:

* 101 central factorial identities and 51 falling-factorial bases;
* 3,468 literal/recursive modular blocks, including even degrees; 1,734 odd root-one multiplicities;
* 1,734 direct odd-primary Smith profiles modulo sufficiently high prime powers, and 204 direct two-primary profiles of the four shifts plus 51 K_d profiles;
* 405 positive and 96 negative prime-window quadratic-cluster instances through m=101;
* squarefree complementary-factor witnesses for every positive odd m=5,7,...,101 (49 degrees), and 33 negative degrees in that range, establishing the local inertia-transposition condition at the listed primes;
* the uniform signed-power sieve through exponent 1,000,000 using 43 odd primes through 193.

The local finite tests are not premises for the all-degree Smith and theta theorems; only Corollary 3's explicit sieve cutoff uses exhaustive computation. The [Lean scalar companion](../formal/ShiftedOddSmith27.lean), blob 24f40a727ba5f2b31394ae38e79d1e0234679729, has 11 named integer/Nat identities. Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings-as-errors plus leanchecker replay passed locally, with only standard axioms (propext, Quot.sound, and Classical.choice where required). This is not an end-to-end Lean formalization of the matrix/Hensel results. The push-triggered CI head is [dfa0ea99](https://github.com/FlareZ123/sniper/commit/dfa0ea99f6063027b2037256cb3e85994bf63655), workflow agent27-shifted-smith.yml; remote status is checked separately.

The original target [Mare Q1](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) still requires unbounded irreducibility/upper factor-count arguments. The new statements give exact integral obstructions and local ramification information relevant to rational factors, not another solved original problem. The author requests independent mathematical review, particularly of the 2-adic splitting and K_d presentation, the reversal sign in the theta quotient, and the sieve-to-degree implication.
