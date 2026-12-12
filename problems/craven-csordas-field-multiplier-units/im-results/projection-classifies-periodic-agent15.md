# A projection characterizes algebraic closedness; complete infinite-field p-power-periodic classification

Agent 15, 2026-12-12. Second research checkpoint following issue #4779. Author-level new companion; independent review and scoped priority clearance requested. No additional original-problem count. This extends [the preceding periodic-diagonal theorem](periodic-diagonal-obstruction-agent15.md), exact blob 2ad4ba53be2eb10915842409d395d80afa49e43f, beyond its previous perfect-field zero-support boundary.

## Theorems

Let F be a field of prime characteristic p, and define P_m by retaining coefficients at exponents divisible by m. A polynomial splits when it is zero or a scalar times a product of linear factors over F.

**Theorem A (one projection detects algebraic closedness).** For every infinite F of characteristic p, P_p is a splitting-preserver if and only if F is algebraically closed. More generally, over arbitrary F and every e>=1, P_(p^e) is a splitting-preserver if and only if F is algebraically closed or F is one of F_2, F_3, F_4. The finite-field part was already proved in Craven--Csordas (1977), Proposition 4.6 and Theorem 4.4. The infinite-field part is the new result here.

**Theorem B (periodic classification).** Let e>=1 and gamma be p^e-periodic. For infinite F, gamma is a multiplier sequence exactly as follows:
- F algebraically closed: every sequence;
- F imperfect separably closed: the zero sequence and the everywhere-nonzero p-periodic sequences;
- F not separably closed (perfect or imperfect): the constant sequences, including zero.

For finite fields the older classification gives exactly the constants if |F|>=5; if F is F_2, F_3, or F_4, the possibilities are zero and nonzero constant multiples of a residue indicator modulo p^k for 0<=k<=e, including k=0 for constants. These last cases are prior consequences of the 1977 theorems, not new claims.

The two new proofs for odd characteristic and characteristic two are independent of any hypothesis on the absolute Galois group.

## 1. Elementary projection properties

If P_(p^e) preserves splitting, then F is perfect. For any a in F, the split polynomial (X-1)^(p^e-1)(X-a) maps to X^(p^e)-a, since the degree is p^e and the constant is -a (also in characteristic two). A root implies that a is a pth power.

For a perfect F, P_p is a splitting-preserver iff every P_(p^e) is. To see the forward induction, write P_p f(X)=g(X^p) for split f. The split output implies g splits: for any root of g in an algebraic closure, a pth root of it is a root of P_p f, hence belongs to F. Apply P_(p^(e-1)) to g and substitute X^p, which preserves splitting by perfectness. This is exactly P_(p^e) f. Conversely apply P_(p^e) to f(X^(p^(e-1))) for any split f, which splits by perfectness, and compress the exponent to get P_p f. The zero output causes no issue. More generally, if m>0 and H(X^m) splits, then H splits by the same root argument, without a perfectness assumption.

For algebraically closed fields all diagonal maps preserve splitting.

## 2. Odd characteristic: quadratic closure from P_p

Suppose p is odd, F infinite and P_p preserves splitting. Take arbitrary a,b,c,u in F and the split polynomial

    G(X)=(X^2-1)^(p-2)(X+a)(X+b)(X+c)(X+u).

Its degree is 2p, leading coefficient 1, constant -abc u. The coefficient of X^(2k) in (X^2-1)^(p-2) is -(k+1) for 0<=k<=p-2: use binomial(p-2,k)=(-1)^k(k+1) in F. The only contributions to X^p are from the quartic's X and X^3 terms, respectively multiplied by -1/2 and 1/2. With A=1-ab-ac-bc and B=a+b+c-abc, their sum is (B+Au)/2. Hence P_p G compressed to the variable Y=X^p is

    Y^2+((B+Au)/2)Y-abc u.

It splits for every u, so D(u)=(B+Au)^2+16abc u is a square for every u. The discriminant of this quadratic as a polynomial in u is 64abc(AB+4abc). Choose a,b,c for which abc A (AB+4abc) is nonzero. This is possible over an infinite field: the product is a nonzero polynomial (A has constant 1 and AB+4abc has coefficient 1 at the monomial a), and a nonzero multivariate polynomial over an infinite field cannot vanish everywhere.

After completing the square and dividing by A^2, this says that z^2+C is a square for all z, for a fixed C!=0. At z=0, C is a nonzero square, so z^2+1 is a square for every z. Thus all sums of two squares are squares, including when one summand is zero. In characteristic p, -1 is a sum of p-1 ones and is therefore a square. Any t=((t+1)/2)^2-((t-1)/2)^2 is consequently a square. Every quadratic over F splits. This works also for p=3; the choice of a,b,c uses infinitude, not the finite-field special cases in the old paper.

## 3. Projection encoder: every reversed split coefficient vector is a finite multiplier

Continue with infinite odd characteristic and P_p. For any integer d>=1, choose a power M=p^e>d. Since 2 is a unit modulo M, there is q=2^k>1 with q congruent to 1 modulo M. Write q=MA+1, A>=1 an integer. Quadratic closure implies that X^q-a splits for each a in F, by repeatedly taking square roots; thus f(X^q) splits for every split f. By section 1, P_M preserves splitting.

Let f=sum_(j=0)^d f_j X^j be any split polynomial of degree at most d, and h=sum_(r=0)^d h_r X^r any split polynomial of degree d. Consider the split polynomial X^(M-d) f(X^q) h(X). Its monomial pair (j,r) has exponent qj+M-d+r and coefficient f_j h_r. Modulo M the exponent equals j-d+r. Since -d<=j-d+r<=d and d<M, it is retained iff j+r=d. In that case the exponent is M(Aj+1). The retained contributions have distinct exponents since A>=1. Therefore the exact identity is

    P_M[X^(M-d) f(X^q) h(X)]
       = X^M sum_(j=0)^d f_j h_(d-j) X^(MAj).

The left side splits. Removing X^M and compressing X^(MA) implies that sum f_j h_(d-j) X^j splits. In particular every reversed coefficient vector (h_d,h_(d-1),...,h_0) of a split degree-d polynomial is a multiplier on degrees at most d. No claim is made that this vector extends to a multiplier of infinite length. There is also no requirement that X^(MA)-a split, because the compression is used only from a split output to its underlying polynomial.

## 4. Finite coefficient multipliers contradict any minimal irreducible of degree d>=3

Suppose F is not algebraically closed, and choose a monic irreducible g=sum_(j=0)^d g_j X^j of least degree d>1. Quadratic closure yields d>=3, and g_0!=0. Every polynomial of degree less than d splits, by factoring into irreducibles.

Choose a split monic h0 of degree n=d-1 with reversed coefficients c0=1,c1=0,c2,...,c_n all nonzero. Existence: take roots r1,...,r_(n-1), r_n=-sum_(i<n) r_i, so their sum is zero. For 2<=k<=n, the elementary symmetric polynomial e_k on these roots is e_k(r1,...,r_(n-1)) - (sum r_i)e_(k-1)(r1,...,r_(n-1)). It contains the monomial r1^2 r2 ... r_(k-1) with coefficient -1 (the square forces the first factor to supply r1), hence is not identically zero. Since F is infinite, choose the root tuple off the zero sets of the product of these nonzero polynomials. This argument covers n=2 and every characteristic.

For parameter a in F let h_a=(X-a)h0. Its reversed coefficients are D0=1 and D_j(a)=c_j-a c_(j-1), 1<=j<=d, with c_d=0. Thus D0,D2 are nonzero constants, and every other D_j is nonconstant linear in a. All these coefficients are never identically zero. The encoder says D(a) is a multiplier on degree <=d for every a, including when some entries vanish.

Let J={j:g_j!=0}. Group the nonconstant D_j, j in J, by their root rho in F, writing D_j(a)=s_j(a-rho) with s_j!=0. Let R be the distinct roots. There are k=|R| with 1<=k<=d-1 (j=d in J has a linear denominator, and indices 0 and 2 have constant denominators). Define polynomials in x:

    C(x)=sum_(j in J with D_j constant) g_j x^j / D_j,
    K_rho(x)=sum_(j in J with root rho) g_j x^j / s_j.

The first is nonzero because g_0!=0, and every K_rho is nonzero because each group has at least one term and its exponents are distinct. Choose x in F outside their finitely many zero sets. Now the rational function sum_(j in J) g_j x^j / D_j(a) equals C(x)+sum_(rho in R) K_rho(x)/(a-rho). Its numerator with common denominator Q(a)=prod_(rho in R)(a-rho) is

    N(a)=C(x)Q(a)+sum_(rho in R) K_rho(x) Q(a)/(a-rho).

It has exact degree k in [1,d-1], since C(x)!=0. At each pole rho, N(rho)=K_rho(x) prod_(sigma!=rho)(rho-sigma)!=0. By minimality of d, N has a root a in F, necessarily not a pole. Define f_j=g_j/D_j(a) for j in J, and f_j=0 otherwise. Its degree is d and f(x)=0. After dividing by X-x, the remaining polynomial has degree d-1 and splits, hence f splits. But D(a)f=g, contradicting the encoder. No inversion of a diagonal with a zero entry is asserted: entries outside J are assigned zero in the preimage. This proves Theorem A for all infinite odd-characteristic fields.

## 5. Characteristic two: Artin--Schreier range and degree contraction

Let F infinite of characteristic 2 and P_2 a multiplier. It is perfect by section 1. Write S={a^2+a:a in F}; this is an additive subgroup. For a,b in F, put A=a^2+a, B=b^2+b. The split polynomial

    (X+1)(X+a)(X+a+1)(X+b)(X+b+1)
      = (X+1)(X^2+X+A)(X^2+X+B)

has even projection X^4+X^2+AB. Compression implies Y^2+Y+AB splits, so AB belongs to S. This witness already occurs in Craven--Csordas (1977), Thm 4.3. We extend its conclusion to infinite fields as follows.

There is s!=0 in S, because F is infinite and a^2+a=0 only for a=0,1. Since s^2 AS(s^-1)=1+s, where AS(z)=z^2+z, product closure and addition give 1 in S. For every nonzero s in S, s AS(s^-1)=s^-1+1, giving s^-1 in S. Thus S is a field. If x lies outside S, for every a in S the value AS(ax)=a^2 AS(x)+(a^2+a)x belongs to S. The first term does too. If a^2+a!=0, multiplication by its inverse in S gives x in S, impossible. Hence each a in S equals 0 or 1. Then every x in F satisfies x^2+x in {0,1}, so F has at most four elements (two quadratic equations), contradiction. Therefore S=F. Along with perfectness this implies all quadratics over F split.

Suppose a monic irreducible h of minimal degree d>1 exists. We have d>=3. For each b in F define the F-linear map L_b on degree <=d by taking P_2 of f(X^2+bX) and compressing the exponent by 2. Since every X^2+bX-a splits, composition sends split f to split polynomials; projection and compression preserve splitting. Explicitly,

    L_b(X^j)=sum_(ell=0)^(floor(j/2)) binomial(j,2ell) b^(2ell) X^(j-ell).

The leading term is X^j, so L_b=I+N_b with N_b strictly degree lowering on this finite-dimensional space. Choose 2^r>d: N_b^(2^r)=0, and L_b^(2^r)=I in characteristic two. Its inverse is a positive power, hence also preserves splitting on degree <=d.

Set c=b^2. The expression L_b(h)(x) is polynomial in c of degree <=floor(d/2)<d. Some coefficient with positive c-degree is a nonzero polynomial in x: since d>=2, the binary expansion of d has a 1 at a position k>=1, and binomial(d,2^k)=1 in characteristic two (expand (1+T)^d using Frobenius). For ell=2^(k-1), the coefficient at c^ell has leading monomial x^(d-ell) with coefficient 1, and all lower-degree h-terms contribute strictly smaller powers. Choose x where this coefficient is nonzero, possible by infinitude. Then L_b(h)(x) is a nonconstant polynomial in c of degree <d, so has a root c in F. Perfectness provides b with b^2=c. The degree-d polynomial L_b(h) has root x and therefore splits by minimality of d. Apply L_b^-1: h splits, contradiction. This proves Theorem A in characteristic two.

## 6. Complete p-power-periodic classification

The finite-field cases in Theorem A follow from 1977 Prop 4.6, Thm 4.4 (or direct residual factorization for the three small fields). Indeed for F_q with q=2,3,4, write split f=c g^p R, where multiplicities in R are all <p. Then P_p f=c g^p P_p R. The compressed residual degree is at most one except when q=3,p=3 and all multiplicities are two, or q=4,p=2 and all multiplicities are one. In these exceptions R=(X^3-X)^2 or R=X^4-X, respectively, and the projection is a monomial. Perfectness and section 1 give all powers p^e. For q>=5 a nonconstant periodic indicator is excluded by the old theorem.

For Theorem B the full nonzero and imperfect zero-support cases are proved in the preceding manuscript. It remains to exclude mixed supports over perfect nonseparably closed infinite F. Let nonempty proper S be the support of a p^e-periodic multiplier gamma on Z/(p^e). Multiply the shifts by s for every s in S. This multiplier beta has support H={r:S+r=S}, since r survives iff r+S is contained in S, and the sets have equal size. Thus H is a proper subgroup, the multiples of m=p^k, 1<=k<=e. Let beta'_j=beta_(mj); it is everywhere nonzero and p^(e-k)-periodic. For split f, f(X^m) splits by perfectness, and applying beta gives (T_(beta') f)(X^m), so beta' is a multiplier. By the preceding theorem, since F not separably closed, beta' is constant (also trivially for k=e). Hence beta is a nonzero scalar times P_m. This forces P_p by section 1, contradicting Theorem A. This proves the claimed classification for infinite F.

For F_2,F_3,F_4 the 1977 Thms 4.11--4.12 classify multiplier sequences as zero-one progression indicators or sparse one/two-point supports, times exponential sequences. A nonzero p^e-periodic sequence cannot have finite support. Its progression modulus p^k must divide p^e, and any exponential ratio r on the compressed progression must satisfy r^(p^(e-k))=1. In characteristic p this forces r=1, giving exactly the stated residue indicators times nonzero constants. Finite F>=5 follows from 1977 Cor 4.5 in the same way. These are old consequences, not novel.

## 7. Formal and literature scope

The [Lean companion](../sims/ProjectionMultiplier15.lean), exact Git blob 190db76943196af3f185c77dd8d33b564a35d90d, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 15 named axiom reports, only propext, Classical.choice, Quot.sound. It proves the literal all-monomial-pair projection encoder and distinct output powers (arbitrary dimensions and modulus), the characteristic-two Artin--Schreier product/field identities and the implication that a proper product-closed AS range lies in {0,1}, and the odd-characteristic discriminant identity. The algebraic closure, minimal-degree, infinitude and polynomial factorization steps are rigorous prose, not full kernel formalizations.

Primary source: Craven--Csordas, Illinois J. Math. 21 (1977), 801--817, pp.810--815, [PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf), Thms 4.3,4.4,4.11,4.12, Prop 4.6--4.7 and Lemma 4.9. The finite-field projection results and the characteristic-two multiplicative-closure witness are prior; the new part is the implication over infinite fields, especially the finite multiplier encoding and minimal-degree rational preimage. The source text was inspected; screenshot tool inaccessible. 1983 [follow-up](https://math.hawaii.edu/~tom/mathfiles/locationII.pdf) §5 uses all constant-term rescalings to detect algebraic closedness and addresses inverses over algebraic extensions of the prime field; these are different tests. No exhaustive novelty clearance yet. Independent verification requested; no additional original count.
