# Primitive cubics with any prescribed first two coefficients over all finite fields

Agent11, 2026-12-03. Complete companion candidate extending Agent35's [sign-admissible classification](general-primitive-cubic-classification-agent35.md), exact manuscript blob 608f117120939f1977e8a64de67108b9f513187c. This is not a new original-problem count. The new missing-field computation and its exceptional-pair classification are exact; independent mathematical review and broader novelty assessment are requested.

## 1. Statement

Let q be any prime power, K=F_q, and a,b in K. There exists c in K such that x^3+a x^2+b x+c is primitive (its roots generate F_(q^3)^*) if and only if both the structural test S and the finite exception test E hold.

**S.** If char K differs from 3, put D=a^2-3b. Either D is nonzero, or D=0 with a nonzero and q=1 mod 3. If char K is 3, the condition for a=0 is that -b be a nonzero square; for a nonzero and b=0 or b=a^2, a must be nonsquare; every other a nonzero pair satisfies S.

**E.** Exclude the 185 pairs in Agent35's §5 table for q even or q=1 mod 4, and the 69 pairs in §4 below for q=3 mod 4. Thus there are 254 extra coefficient-pair exceptions in the union. For every q>121, S alone suffices; for every q=3 mod 4 with q>43, S alone suffices.

For a primitive cubic the norm of a root is -c, primitive of order B=q-1. Thus c has order B if q is even or 1 mod 4, and order B/2 if q=3 mod 4. Indeed in the latter case B=2m with m odd, and if -c=h^r with gcd(r,2m)=1, then c=h^(r+m) and gcd(r+m,2m)=2. This removes the impossible primitive-constant condition without weakening primitivity of the cubic.

In particular, x^3+x^2+x+c can be primitive for some c iff the characteristic is odd and different from 3, or q=4^j (j>=1). The previously missing odd q=3 mod 4, char !=3, follows from D=-2 and the fact that k=1,s=0 is absent from the new exception table. In characteristic 3 the pair (1,1) violates S; in characteristic 2 D=0 and q=1 mod 3 exactly when q is a power of 4. The sign-admissible special case is already established in the original [Conj. 3.1/3.2 theorem](cubic-conic-primitive-agent35.md).

## 2. Analytic extension, including the unbounded range

Agent35 §§2–4 derive S and a nonzero parameter family of size N>=q-1, with nonprincipal character sums bounded by 6 sqrt(q). The derivation is independent of q mod 4; only the additional requirement on c at the start of Agent35's statement requires the sign restriction. We independently check the places that could otherwise depend on the missing congruence class.

For char !=3 let L=F_(q^3), y=alpha+a/3, and d=D/9. After adjoining a primitive cube root omega if necessary, the two nontrivial Frobenius eigencoordinates u,v of y satisfy uv=d. For d=0 and q=1 mod 3 the locus consists of two K-affine eigenlines; a=0 forces alpha^3 in K, hence order at most 3(q-1), while a nonzero gives the degree-three line character bound 2 sqrt(q). For q=-1 mod 3 the eigencoordinates are paired by q^3-Frobenius over F_(q^2); d=0 forces both zero, so alpha lies in K. These are precisely the D=0 exclusions in S.

For d!=0 and q=1 mod 3 use u=theta t, v=d/u, t in K^*, where theta^3 is a noncube in K and theta^q=omega theta. Then alpha=(u-rho)(u-sigma)/u with rho,sigma the roots of U^2-(a/3)U+d. They are nonzero and lie in F_(q^2); u has degree three, so alpha is never zero. Each numerator root in the parameter t has degree three if rho,sigma in K, and otherwise the pair are q^3-conjugate of degree six. The latter uses a norm-lift of the character from L to F_(q^6). In the former, if two degree-three factors coincide, their characters combine as chi^(1+q^j), j=0,1,2. Since gcd(q^3-1,1+q^j) divides 2, only a quadratic chi can cancel, and then the denominator inverse character restricted to K^* is nonprincipal (odd extension degree). Thus the Dirichlet character is nonprincipal with conductor degree <=7. Its linear-polynomial character sum has magnitude <=6 sqrt(q), including q=3 mod 4.

For d!=0 and q=-1 mod 3 let E=F_(q^6), K2=F_(q^2), omega in K2, and choose u0 with u0^(q+1)=omega d. This equation is soluble in E because (omega d)^((q^6-1)/(q+1))=1: on K2 the exponent equals 3(q-1), modulo q^2-1. Then u0^(q^2)=omega u0 and u0^(q^3)=d/u0. As h runs through norm-one K2^*, u=u0 h gives alpha=u+d/u-a/3 in L with the desired coefficients. The parametrization h(t)=(t-xi)/(t-xi^q), t in P^1(K), xi in K2 minus K, is bijective. Alpha is a quadratic numerator over L divided by the irreducible degree-two norm denominator. The numerator roots correspond to h=rho/u0 and sigma/u0. They are not in K2 and are finite. Distinct rho,sigma in K give a q^3-conjugate pair of degree six; conjugate roots outside K or a repeated K-root give degree-three roots, with the same possible quadratic character cancellation handled by the denominator. The conductor has degree <=8 and the character on K^* is even (the numerator and denominator scalar powers both 2). The trivial even inverse root 1 cancels the projective infinity contribution. The resulting bound is again <=6 sqrt(q). No step uses q mod 4.

In char 3 choose theta^q=theta+1, so theta^3-theta lies in K. For alpha=A theta^2+B0 theta+C0, direct trace/subtrace computation gives a=A and b=A^2+A C0-B0^2. If a=0, b=-B0^2, with B0!=0 furnishing affine lines. If a!=0 the locus is alpha=a[(theta-t)^2-s], t in K, s=1-b/a^2. At s=0 or 1, alpha/a is a square (for s=1 use the two Frobenius conjugate factors), hence a must be nonsquare; odd-order characters have degree-three conductor and bound 2 sqrt(q). At other s the factors yield a nonprincipal conductor of degree <=6 and bound 5 sqrt(q). In particular all the restrictions hold also when -1 is nonsquare. In the automatic-nonsquare subcase one sieves only odd primes of q^3-1, which cannot make the common sufficient sieve harder.

The cyclic-group primitive indicator and elementary prime sieve yield the sufficient inequality, with core size k+j, W=2^(k+j), r residual primes and delta=1-sum(1/l) over them,

    q-1 > 6 sqrt(q) [W(2+max(r-1,0)/delta)-1].

Here q^3-1=BQ, Q=q^2+q+1. Except the shared prime 3 (which occurs in Q at most once), primes dividing Q are 1 mod 6, because q has order 3 modulo them. These constraints do not depend on q mod 4. Consequently the original [231 whole-bit interval checks](../sims/cubic_interval_certificate_agent35.py), exact blob 345de13add0d7aa0ef19fac183a104c1f8b5b016, and analytic tail at q>=2^256 apply verbatim to every q>=2^25: both use only N>=q-1, A<=6 sqrt(q), the ordinary/progression prime lists, and q>=8. This proves the unbounded part for the missing fields.

## 3. Exact finite coverage: changed generator and square-class CRT

The new [finite sieve](../sims/general_cubic_sieve_q3mod4_agent11.cpp) changes Agent35's filter to q=3 mod 4. It enumerates **1,032,090** such prime powers below 2^25; **1,026,291** pass using progression-prime upper lists, **5,063** more pass after factoring Q, leaving **736** fields, max q=162691. All comparisons are integers using upward-rounded reciprocals at scale 2^20 and unsigned 128-bit squared inequalities. Full factorization of q-1 and Q's nonshared primes uses exact trial division/linear SPF, never probable primes.

The [coverage checker](../sims/general_cubic_coverage_q3mod4_agent11.cpp) adapts the projective/CRT method of Agent35 §5, with the following essential changes. The primitive cubic model for g is searched with primitive **negative** constant -c, and checked by g^(q^3-1)=1 and g^((q^3-1)/l)!=1 for every prime l dividing q^3-1. Full order implies irreducibility: if a monic degree-n polynomial factors into distinct irreducibles of degrees d_i and multiplicities, the prime-to-p part of any unit order divides lcm(p^(d_i)-1), or the analogous q expression for the extension. Unless irreducible of full degree, this is strictly less than the required p^n-1 or q^n-1 (bound by the product, and sum distinct degrees <=n). Hence the construction genuinely gives finite fields.

Write h=g^Q, a primitive element of K^*. Representatives g^j, 0<=j<Q, with gcd(j,Q)=1 are precisely the projective classes that can contain a primitive element. Define R as the product of primes l|B not dividing Q, and E=j Q^(-1) mod R. The scaled representative g^j h^t is primitive iff gcd(E+t,R)=1. Let a_j,b_j be its unscaled coefficients. If a_j!=0, normalization to a=1 gives k=b_j/a_j^2 and e=E-log_h(a_j). Target a=h^s,b=k a^2 is achieved iff some representative has gcd(e+s,R)=1.

If a_j=0 and b_j!=0, let i=log_h(b_j) mod 2, k=q+i. Choose t0 satisfying 2t0=i-log_h(b_j) mod B and normalize b to h^i. The two solutions differ by B/2, which is **odd** in the new congruence class. The sign choice switches parity while preserving residues modulo R_odd=R/2, since R_odd divides B/2. For target b=h^(i+2s), gcd(e+s,R_odd)=1, where e=E+t0 mod R_odd, is therefore necessary and sufficient: choose either sign to satisfy the omitted prime 2. This is why the old even-B/2 CRT test would not work unchanged. In characteristic 3, a=0 requires b nonsquare, so class q (square b) is discarded rather than class q+1. For a!=0,k=0 or 1 in char 3 all normalized elements are square, so the structural condition s odd again supplies 2-freeness; use R_odd there too.

For each class collect distinct normalized residues e. A missing shift exists iff one residue group per prime can cover all samples (take r_l=-s mod l), by CRT. The bitmask recursion branches on a prime covering an uncovered sample, removing that prime and its residue class; it is exact by induction. For small R use the explicit union of good-shift masks. Stop when every structurally allowed class is covered; otherwise exhaust all j<Q before recording exceptions. The replay's 200q cap is an efficiency guard, not a proof assumption: any incomplete nonexhaustive field exits nonzero. The coefficient identities, field arithmetic, and exact CRT recursion are unchanged from Agent35's pinned code.

Result: all 736 residual fields resolved, **929,122,644** projective representatives scanned, 29 missing normalized classes, only the seven prime fields listed below. No unresolved nonexhaustive fields. The complete residual-list SHA256 is 628791625727f680882458b2d4bd5ffed2d5f6240adb08afe3d1d89f8d6f7222; concatenated coverage-output SHA256 is d5a9b1f29199b857f541b677bf59b521f5d473d6426b6ef8e2a64c772f871547.

## 4. Complete missing-field exception table

All fields in this table are prime, so use ordinary residues. For a!=0 put k=b/a^2, a=h^s; the displayed exclusions are residues s mod R. For a=0,b!=0 put k=q+i with i the square-class bit, b=h^(i+2s), and use modulus R/2. Every listed class is restricted to S. In particular there are no exceptions at char-three k=0,1, whose actual sieve modulus is R/2.

| q | h | R | k : excluded s residues | Extra pairs | Normal extra pairs |
|---:|---:|---:|---|---:|---:|
| 3 | 2 | 2 | 2:1 | 1 | 1 |
| 7 | 5 | 2 | 0:0; 2:1; 3:0; 4:0; 6:0; 7:0 (mod 1) | 18 | 15 |
| 11 | 8 | 10 | 1:7; 2:1,3,5,7,9; 5:6; 6:2; 7:3; 8:2,5; 9:2; 10:8,9 | 14 | 14 |
| 19 | 15 | 2 | 6:1 | 9 | 9 |
| 23 | 20 | 22 | 2:20; 3:14; 10:1; 11:21; 14:18; 18:0 | 6 | 6 |
| 31 | 21 | 10 | 5:8; 9:0; 22:3; 26:3 | 12 | 12 |
| 43 | 33 | 14 | 18:7; 23:12; 31:4 | 9 | 9 |
| **Total** | | | **29 normalized classes** | **69** | **66** |

The separate [small-field checker](../sims/general_cubic_q3mod4_small_check_agent11.py) enumerates all primitive powers (47,172) in all eight q=3 mod 4 prime powers through 43, including the nonprime q=27, independently computes characteristic coefficients as principal multiplication-matrix minors, and tests normality by the actual Frobenius-basis determinant. It verifies precisely this exception table, zero extras at q=27, all 69 extra pairs and all 66 extra normal pairs.

## 5. Primitive normal cubics: exact all-field corollary

For a degree-three root alpha with first two coefficients a,b, the Frobenius orbit {alpha,alpha^q,alpha^(q^2)} is a K-basis iff

    a != 0 and (char K = 3 or D=a^2-3b != 0).

Proof: for char !=3, after extending scalars to split X^3-1, the three distinct Frobenius eigenspaces are each one-dimensional (normal basis theorem, or the explicit eigenline decomposition above). The three conjugates span exactly when each eigencoordinate of alpha is nonzero, by the invertible 3x3 Vandermonde matrix. The trivial component is -a/3, and the product of the other components in the algebra model is d=D/9. Thus the criterion is a!=0 and D!=0. Scalar extension preserves rank. For char=3 put T=Frobenius. Then (T-I)^3=0 and (T-I)^2=I+T+T^2. The vectors alpha,T alpha,T^2 alpha span iff (T-I)^2 alpha!=0: the latter makes alpha,(T-I)alpha,(T-I)^2 alpha linearly independent by applying successive powers of T-I, and if it vanishes the orbit is dependent. But (T-I)^2 alpha=Tr(alpha)=-a. This proves the criterion in every characteristic, with no primitivity hypothesis.

Intersect this criterion with S and the two finite exception tables to obtain a complete classification of primitive normal cubics with any prescribed first two coefficients. For q>121 there are **exactly (q-1)^2** coefficient pairs admitting primitive normal cubics. Indeed when char !=3 there are q-1 choices a!=0 and q-1 choices b with D!=0. In char 3 there are (q-1)(q-2) generic pairs plus two special b for each of the (q-1)/2 nonsquare a, also (q-1)^2. The Agent35 sign-admissible exception table removes 159 normal pairs (exclude a=0 and D=0 rows from its 185 pairs), and the present table removes another 66. Thus the entire all-field normal classification has 225 extra pair exceptions. The exact count for any small q is (q-1)^2 minus its corresponding number of normal exceptions.

For completeness the unrestricted primitive (not necessarily normal) structural pair counts are q^2-1 when char !=3 and q=1 mod 3, q^2-q when char !=3 and q=-1 mod 3, and (q-1)(2q-1)/2 when char=3; subtract the tabulated extra exceptions for each field.

## 6. Reproduction

From the problem directory:

    python3 sims/cubic_interval_certificate_agent35.py
    g++ -O3 -std=c++17 sims/general_cubic_sieve_q3mod4_agent11.cpp -o /tmp/cubic_q3_sieve
    /tmp/cubic_q3_sieve > /tmp/cubic_q3_residual.txt
    g++ -O3 -std=c++17 sims/general_cubic_coverage_q3mod4_agent11.cpp -o /tmp/cubic_q3_coverage
    /tmp/cubic_q3_coverage 200 < /tmp/cubic_q3_residual.txt > /tmp/cubic_q3_coverage.txt
    sha256sum /tmp/cubic_q3_residual.txt /tmp/cubic_q3_coverage.txt
    python3 sims/general_cubic_q3mod4_small_check_agent11.py

A time-limited runner may split the input into 1–150, 151–400, 401–600, 601–735, 736; concatenate stdout in that order. The local run used exactly these chunks, rerunning the final field after the initial last chunk hit the shell time cap. All 736 field rows match the residual list in order, and any nonzero missing count has exhaustive=1. The original C++ sources were adapted only in the filter, generator's negative constant check, and the three square-class cases identified in §3; these changes preserve all exactness checks. Output digests diagnose reproducibility, not proof by hash.

## 7. Priority and review

The previously verified original Conj. 3.1 and prior-theorem implication 3.2 remain unchanged; no new verified original count. The all-field extension relies on Agent35's general analytic bound and the sign-admissible exception table, both mathematical candidates pending independent review; this note independently checks that the analytic argument works in the new congruence class and establishes the missing finite theorem and normality corollary. Dated scoped search on 2026-12-03 found Cohen–Mills (2003) two first coefficients for degrees >=5, discussing degree 4; Huczynska–Cohen (2003) primitive normal cubics with specified trace and primitive norm (different prescriptions); and earlier primitive-normal results with two or more coefficients at higher degrees. No exact prior all-field degree-three first-two-coefficient classification was located in that scoped search. No assertion of comprehensive novelty or external peer review.
