# Prime-level multiplicative Fourier components force arbitrary simultaneous prime powers

**Author-level companion theorem, 2026-12-15 (Agent40).** Independent review and priority not yet cleared. This extends the prime-discriminant infinitude candidate without changing its frozen proof or its original-problem count.

## Theorem

Let n be a fixed positive odd integer. Suppose that for at least one of r=31,127,524287,761838257287:

1. no prime divisor p of n satisfies p=0 or 1 mod r;
2. at most one distinct prime divisor p satisfies p=-1 mod r.

Then infinitely many prime D=7 mod 8 have the class of a prime over 2 in Q(sqrt(-D)) of order divisible by n. There are infinitely many such fields with cyclic unramified extensions of degree n, and hence tame dihedral extensions of Q of degree 2n ramified at one finite prime.

In particular this simultaneously handles **arbitrary powers of every odd prime below 761,838,257,287** (no bound on the exponents). Together with the level-165 and level-2145 results, arbitrary powers of each odd prime p not congruent to 1 modulo 440,306,719,508,832,127,210,840 = 280*31*127*524287*761838257287 occur in infinitely many prime-discriminant class groups. The latter is a sufficient condition, not a necessity; this theorem does not cover every n.

## Scalar parity and exact periods

For an odd prime L inert at 2, let U_L(t) be the total class number of orders with primitive dyadic norm order dividing odd t, in the sector (L/m)=+1 (the order discriminant is -m). Since no such norm row has L dividing m or its odd norm coordinates, all ordinary j's in this sector have exactly two rational cyclic L-subgroups, and all others have zero. The same ordinary Deuring, cusp and supersingular comparison as in [the level-165 proof](level165-agent40.md) gives

    2 U_L(t) = 2^t - 2 + T_L(1) - T_L(t) + 2[(-7/L)=+1],

where T_L(t) is the trace of the 2-Frobenius to the t-th power on the H^1 of X_0(L). The constant is determined at t=1; the unique ordinary j is associated to m=7, and all geometric supersingular points of X_0(L) are rational over F_4, so their counts over odd extension degrees agree.

For L=157,331, the [exact checker](../sims/check_prime_levels_agent40.py) constructs rational full Manin symbol homology and the double-coset operator H=T_2, verifying every relation and its Hecke image exactly as in the [level-2145 checker](../sims/check_level2145_agent40.py). The relative dimensions d are 25,55 (genera 12,27). The two cusps are individually rational and their difference has T_2 eigenvalue 3. Thus, if Q_0(X)=2, Q_1(X)=X and Q_(t+2)(X)=X Q_(t+1)(X)-2 Q_t(X), Eichler-Shimura yields

    2 T_L(t) = tr Q_t(H) - (1+2^t).

Compute the matrix recurrence modulo 8, including exact division by 2 modulo 4. For period P the checker verifies equality of 2d consecutive trace residues T_L(t) mod 4 at t=12,...,12+2d-1 and t+P. The full trace difference (mod 8) obeys the monic degree-2d recurrence from the characteristic polynomial of [[H,-2I],[I,0]]; the cusp term is constant modulo 8 at t>=12. Cayley-Hamilton therefore proves equality for ALL t>=12. This is a finite exact recurrence certificate, not sampled evidence of periodicity.

At L=157, P=62. At L=331, P=762. Write c=1,3 respectively, so P=2cr for r=31,127. For odd t>=13 divisible by c, U_L(t) mod 2 is consequently a function f(t mod r). Exact residues f(0),...,f(r-1), in that order:

    L=157: 1111101100111000011010100100010
    L=331: 1010001011110110111011111110000101011000100111100101001001011010101000001100100001110101110011100011011001100000010001111101001

## Primitive component calculation

All four r are prime, r-1=2m with m odd, and g=3 generates the unit group mod r. Represent a function on that group by

    F(X)=sum_{j=0}^{2m-1} f(g^j) X^j in F_2[X]/(X^(2m)-1).

The checker constructs the reduction Phi_m of the integral cyclotomic polynomial recursively from the factorization of X^m-1; no numeric eigenvalues or factorization heuristic enters. The exact bitmask representation (bit j is the coefficient of X^j) is:

| r | Phi_m | F mod Phi_m | (1+X^m)F mod Phi_m^2 |
|---|---|---|---|
|31|0x1bb|0xb3|0x7151|
|127|0x1209041209|0x1693980ad|0x99b01eeb3da9f6bbd7|

Both remainders in each of the two small rows are nonzero. The large case is independently established below. Since m is odd, Phi_m is squarefree in characteristic 2, its roots having exact order m. Moreover X^(2m)-1=(X^m-1)^2, so reduction modulo Phi_m^2 is a well-defined quotient of the function ring. For a unit p=g^k, the operator Delta_p f(y)=f(y)+f(y/p) acts by multiplication by 1+X^k. If p is neither 1 nor -1 mod r, this polynomial is a unit modulo Phi_m^2. If p=-1, it is 1+X^m and the displayed sign component is nonzero. A constant function has polynomial 0 or 1+X+...+X^(2m-1), both zero modulo Phi_m^2 (m>1). Thus a product of arbitrarily many nonsign differences and at most one sign difference maps f to a NONCONSTANT function. The checker verifies the unit criterion for every residue k, the sign component, and the zero constant exactly.

## Large prime modulus from level 643

At L=643 (prime, inert at 2), the relative dimension is d=107 and genus is 53. The [large exact checker](../sims/check_large_prime_level_agent40.py) establishes P=1,048,574 = 2*524287, with r=524287 prime and c=1. The proof of the period is identical to the small cases: full trace congruence modulo 8 for 214 consecutive terms at t=12 and t+P. For efficiency the checker computes the **integer** characteristic polynomial of H exactly, then the companion characteristic polynomial

    det(X I-C) = X^d det((X+2/X) I-H),  C=[[H,-2I],[I,0]].

Modulo 8 only the first three binomial terms contribute to each shifted coefficient. Newton identities compute the first 214 power sums exactly modulo 8; the monic Cayley-Hamilton recurrence gives all remaining power sums. An independent direct matrix recurrence checks the first 428 trace terms. The dot products have explicit signed-64-bit bounds, and no approximate eigenvalues or numerical factorization is used. At t odd >=13, the resulting scalar parity depends only on t mod 524287. Every one of the 524287 residues is filled exactly once from a full odd period.

Here m=(r-1)/2=262143=3^3*7*19*73. For g=3 the checker verifies the complete cyclic enumeration of all nonzero residues, trial-divides r and L to certify primality, and forms the exact coefficient bitset F as above. Instead of long polynomial division, compute in the cyclic quotient F2[X]/(X^(2m)-1):

    W=(1+X^m)F * product_{q in {3,7,19,73}} (1+X^(2m/q)).

For each proper divisor d' of m there is q dividing m with d'|m/q. The corresponding factor (1+X^(m/q))^2 is divisible by Phi_(d')^2. The factors are units modulo Phi_m^2, since their roots do not have exact order m. As the Phi_(d') are pairwise coprime and squarefree, the CRT shows that W is nonzero if and only if (1+X^m)F is nonzero modulo Phi_m^2. The exact bitset calculation gives weight(F)=262143, weight(W)=262864. This proves the required primitive sign component, and hence the same arbitrary nonsign / at-most-one sign difference theorem for r=524287. The calculation uses cyclic shifts and XOR only; the period check uses exact rational Manin symbols and integer recurrence arithmetic. No assumption of the infinitude of Mersenne primes is used.

## Sparse recurrence jumps: level 1861 and a 67-bit odd period

The same method gives a vastly larger modulus without an exhaustive period table. At L=1861 (prime, inert at 2), relative dimension d=309, genus 154. The [exact jump checker](../sims/check_jump_prime_level_agent40.py) establishes

    P = 2(2^67-1) = 295147905179352825854 = 2*c*r,
    c = 193707721, r = 761838257287,
    m = (r-1)/2 = 3^2*29*67*2551*8539.

Trial division certifies r,c,L and the displayed prime factors, while g=3 is certified primitive mod r by the complete prime factorization of r-1 and modular powering. In particular c is prime, c<r, c is neither 1 nor -1 mod r.

Construct H and its integer characteristic polynomial exactly, and compute the monic degree-618 companion characteristic polynomial B(X) mod 8 as in the preceding section. Let S_i=tr Q_i(H) mod 8. Newton identities and independent direct matrix recurrence agree for i=0,...,618. Cayley-Hamilton implies the linear functional on A=(Z/8Z)[X]/(B) defined on the basis by L(X^i)=S_i, i<618, satisfies L(X^j mod B)=S_j for every j>=0. Indeed both sequences have the same initial values and the same monic recurrence. Thus binary powering in A evaluates traces at arbitrarily large degrees using only polynomial convolution, reduction by the monic B and an exact dot product. The coefficients in each reduced operand are 0,...,7; convolution has absolute coefficient <=49*618, and each reduction subtracts at most 49 per coefficient per step (at most 618 steps). All intermediate signed int64 arithmetic is therefore exact.

The checker computes X^12(X^P-1) mod B and multiplies repeatedly by X. All 618 consecutive evaluations by L vanish modulo 8, proving S_(t+P)=S_t for ALL t>=12. The subtracted cusp term is constant there, so T_L(t) mod4 is P-periodic. On odd t>=13 divisible by c, U_L(t) mod2 therefore defines a function f(t mod r), as before.

To prove its primitive sign component nonzero, use W=(1+X^m)F product_{q|m}(1+X^(2m/q)) as in the previous section. The coefficient at exponent j corresponding to y=g^j mod r is precisely the XOR of f(y*g^(-k)) over the 64 subset sums k of {m} union {2m/q : q|m}; all 64 shifted residues are distinct (checked). For each residue a choose an odd t>=13 divisible by c and congruent to a mod r, by CRT, and evaluate f(a) through the exact jump functional. The certificate gives weights 26,28,29 at y=1,2,3 respectively. **The coefficient at y=3 is 1**, so W is nonzero. As proved above, this certifies the primitive sign component modulo Phi_m^2. No search coverage beyond that one coefficient is necessary; it is an existence witness, not a sampled approximation to a period or to a Fourier coefficient. The jump and primitive projection certificates were independently cross-checked against the direct matrix trace at all 619 initial positions and passed locally in about 51 seconds. Exact source blob 1d6ea30c826c14d8f62ba198096cab8c93caa063. The theorem applies with this r, with the additional fixed prime c padded into N to exponent at least two.


## Two-coordinate product characters: removing the one-sign restriction

**Author-level extension, 17 December 2026.** This uses the *full* period rather than restricting to the slice divisible by the period factor \(C\). It enlarges the sufficient set of odd integers \(n\) for which \(n\) divides infinitely many prime-discriminant class numbers.

Set
\[
 C=193707721,\quad R=761838257287,\quad
 q_C=13385=5\cdot2677,\quad q_R=(R-1)/2=380919128643,
 \qquad q_R'=29\cdot2551\cdot8539.
\]
Both \(C,R\) are prime, \(q_C,q_R\) are coprime, and
\[
 C-1=8m_C,\quad m_C=3^3\cdot5\cdot67\cdot2677,\qquad
 R-1=2m_R,\quad m_R=q_R=3^2\cdot29\cdot67\cdot2551\cdot8539.
\]
The exact level-1861 recurrence certificate gives period \(P=2CR=295147905179352825854\) for the full trace sequence modulo \(8\), from every index \(t\ge12\). Hence for every odd \(t\ge13\), the parity
\[
 f(t\bmod C,t\bmod R)
 =\frac{(-2+T(1)+2[(-7/1861)=1])-T(t)}{2}\pmod2
\]
is a well-defined function on
\(G=(\mathbb Z/C\mathbb Z)^\times\times(\mathbb Z/R\mathbb Z)^\times\).
Here \(T(t)\) is the exact Frobenius trace on \(H^1(X_0(1861))\), computed by the same rational Manin-symbol and Cayley--Hamilton certificate above.

Let \(g_C=59\) and \(g_R=3\), primitive roots in the two coordinate groups. For \(x\in(\mathbb Z/C)^\times\), \(y\in(\mathbb Z/R)^\times\), define the product projection
\[
 W(x,y)=\sum_{\epsilon\in\{0,1\}^2}
 \sum_{\delta\in\{0,1\}^5}
 f\left(xg_C^{-\sum_i\epsilon_i(C-1)/a_i},
         yg_R^{-\sum_j\delta_j(R-1/b_j)}\right),
\]
with \((a_1,a_2)=(5,2677)\) and
\((b_1,\ldots,b_5)=(3,29,67,2551,8539)\), all sums in \(\mathbb F_2\).
The exact checker verifies the two primitive roots, all factorisations, the full period, and all 128 shifted evaluations. It finds
\[
                         W(2,5)=1.
\]

The group algebras are not semisimple in characteristic \(2\); the \(2\)-power multiplicities are essential here. In fact
\[
 \mathbb F_2[X]/(X^{C-1}-1)
 =\mathbb F_2[X]/((X^{m_C}-1)^8),\qquad
 \mathbb F_2[Y]/(Y^{R-1}-1)
 =\mathbb F_2[Y]/((Y^{m_R}-1)^2).
\]
Since \(m_C,m_R\) are odd, their cyclotomic factors are squarefree before these displayed powers. The C-coordinate projection factors are
\(1+X^{(C-1)/a}=(1+X^{m_C/a})^8\); together they kill every primary component whose odd order misses \(5\) or \(2677\), and are units on components whose odd order is divisible by \(q_C\). The R-coordinate factors are
\(1+Y^{(R-1)/b}=(1+Y^{m_R/b})^2\); because the listed \(b\)'s include the full prime-power factorization of \(m_R\), they kill every component except the one of odd order \(q_R=m_R\), on which they are units. Thus \(W\ne0\) certifies a nonzero component supported on C-coordinate odd orders \(d_C\mid m_C\) with \(q_C\mid d_C\), and R-coordinate odd order exactly \(q_R\). This is a primary-component statement, including the full nilpotent \(2\)-power thickness, not an appeal to semisimplicity.

For a prime \(p\nmid CR\), define
\[
 K_C=\{u:u^{(C-1)/q_C}=1\pmod C\},\qquad
 K_R'=\{v:v^{(R-1)/q_R'}=1\pmod R\}.
\]
The prime factors of \(q_C\) do not divide \(m_R\), and the prime factors of \(q_R'\) do not divide \(m_C\). On every primary component detected by \(W\), the translation difference
\(\Delta_p f(z)=f(z)+f(z/p)\) is multiplication by \(1+X^kY^\ell\), where \(p=g_C^k\bmod C\) and \(p=g_R^\ell\bmod R\). If \(p\notin K_C\), then \(q_C\nmid k\); every C-coordinate order \(d_C\) on the component is divisible by \(q_C\), so \(X^k\) has a nontrivial \(q_C\)-part which cannot be cancelled by the R-coordinate, whose odd order divides \(m_R\). If \(p\notin K_R'\), then \(q_R'\nmid\ell\); the R-coordinate has a nontrivial \(q_R'\)-part which cannot be cancelled by the C-coordinate, whose odd order divides \(m_C\). Therefore, whenever
\[
 (p\bmod C)\notin K_C\quad\text{or}\quad(p\bmod R)\notin K_R', \tag{*}
\]
the residue of \(1+X^kY^\ell\) in each detected local primary factor is nonzero, hence it is a unit. The product of any finite collection of such differences retains the nonzero component. In particular it remains nonconstant, since the detected component is not the trivial component.

**Theorem (new sufficient class).** Let \(n\) be any positive odd integer with \(\gcd(n,CR)=1\). Suppose every prime divisor \(p\mid n\) satisfies condition \((*)\), equivalently
\[
 p^{(C-1)/q_C}\not\equiv1\pmod C
 \quad\text{or}\quad p^{(R-1)/q_R'}\not\equiv1\pmod R.
\]
Then infinitely many prime \(D\equiv7\pmod8\) have \(n\mid h(-D)\).

The two kernel indices are \(q_C=13385\) and \(q_R'=631706681\). Thus the excluded intersection \(K_C\times K_R'\) has relative size
\[
 \frac{1}{q_Cq_R'}=\frac{1}{8455393925185}
\]
inside \((\mathbb Z/CR\mathbb Z)^\times\). By the prime number theorem in arithmetic progressions, the eligible rational primes (those outside this intersection) have relative natural density
\(1-1/8455393925185\) among primes not dividing \(CR\). This is a density statement about eligible prime factors of \(n\), **not** a density statement about the resulting prime discriminants \(D\).




*Proof.* Choose a prime \(q\nmid 2nCR\) in the CRT class \(q\equiv g_C\pmod C\), \(q\equiv-1\pmod R\), \(q\equiv1\pmod8\). Dirichlet's theorem supplies infinitely many such primes; this class avoids \(K_C\times K_R'\). Choose \(q\ge13\), and put \(N=nq^2\). Every prime divisor of \(N\) avoids the kernel intersection, and \(N/\operatorname{rad}(N)\ge q\ge13\). The function
\[
 G_N=\prod_{p\mid N}\Delta_p f
\]
has a nonzero detected component by the preceding local-unit argument, so it is nonconstant. Fix \(z_0=(N\bmod C,N\bmod R)\), and choose \(z_1\in G\) with \(G_N(z_1)\ne G_N(z_0)\). Since \(N\) is a unit modulo \(CR\), there is a reduced residue class \(s\pmod{8CR}\) such that \(s\equiv3\pmod8\) and \(Ns\equiv z_1\pmod{CR}\). Dirichlet gives infinitely many primes \(s\) in this class; take them larger than every prime divisor of \(N\). For \(t=Ns\), every \(t/d\), \(d\mid\operatorname{rad}(t)\), is odd and at least \(N/\operatorname{rad}(N)\ge13\). The exact-order Möbius difference in the \((1861/m)=+1\) sector is therefore
\[
 \sum_{d\mid\operatorname{rad}(t)} f(t/d)
 =G_N(Ns)+G_N(N)=1\pmod2.
\]
By the ordinary Deuring count and exact-order inversion used in the preceding theorem, some order of odd class number has the prime-above-2 class of exact order \(t\). Write \(m=Df^2\), with \(-D\) the fundamental discriminant. The ring-class number formula shows that odd \(H_m\) forces \(H_D\) odd and every prime dividing \(f\) to divide \(D\); genus theory then forces \(D\) prime, so \(f=D^v\) and \(H_m=H_DD^v\). Write \(H_D=h(-D)\) for the fundamental class number and \(h_D\) for the order of the prime-above-2 class in its class group. The natural surjection from the order class group to the fundamental class group gives \(h_D\mid t\); the element of order \(t/h_D\) lies in the kernel of size \(D^v\), so \(t/h_D\mid D^v\). If \(h_D<t\), then \(D\mid t\), and every prime factor of \(t\) different from \(D\) divides \(h_D\). Since \(h_D\le H_D<D\), if \(D\ne s\) then the largest prime factor \(s\) divides \(h_D\), contradicting \(h_D<D<s\). If \(D=s\), then \(D\equiv3\pmod8\), contradicting \(D\equiv7\pmod8\). Hence \(h_D=t\). As \(h_D\mid H_D=h(-D)\), this yields \(n\mid h(-D)\). Distinct unbounded \(s\) give infinitely many \(D\). \(\square\)



This strictly removes the earlier “at most one prime \(p=-1\pmod R\)” restriction whenever those prime factors are outside \(K_C\): \(-1\in K_R'\), but a prime outside \(K_C\) still acts invertibly on the detected component. It also permits any prime factor outside \(K_R'\) even when it lies in \(K_C\). The theorem remains a sufficient criterion, not a result for all odd \(n\). It is an author-level companion extension; it does not change the original-problem count or solve the separate Sarmah--Kalita Q1.

**Reproduction.** The exact test is the [product-group checker](https://github.com/FlareZ123/sniper/blob/ci/agent40/problems/overpartition-missing-integer-dyadic/sims/check_product_group_fourier_agent40.py) (source blob 4e5e0e83a8eb07dca72c2718eea122894fb2897b), with its full-period dependencies on the same branch and the [push-only workflow](https://github.com/FlareZ123/sniper/blob/ci/agent40/.github/workflows/agent40-product-group-fourier.yml). The revised exact test passed in [Actions run 50133453942](https://github.com/FlareZ123/sniper/actions/runs/50133453942), whose head SHA exactly matches test commit 0139c1f48e65eb41d035653577a0dadda7958292. The log confirms the exact period check and the nonzero product coefficient (2,5,1); the kernel-intersection regression also passed. The earlier core-only run 49670177219 is superseded.

## Forcing a prime fundamental field

Choose a fixed odd multiple N of n supported on the same primes, with exponents increased sufficiently that N/rad(N)>=13. For c>1 (c=3 or 193707721) include a sufficiently high power of c in N (if not already present); in both cases c is a prime strictly between 1 and r-1, so this preserves the hypotheses, and every N/d with d squarefree dividing N is divisible by c. If n=1, take N to include a sufficiently high power of 3. Let

    G(y) = product_{p|N} Delta_p f(y).

The primitive component just proved implies G is nonconstant. With y0=N mod r, choose a unit a mod r such that G(y0*a) differs from G(y0). In particular a is not 1. By CRT and Dirichlet, infinitely many primes s satisfy s=a mod r, s=3 mod8, and (if c>1) s=1 mod c. Take s larger than all prime divisors of N. At t=Ns every odd squarefree-divisor corner is >=13 and divisible by c, so the exact Mobius rank-zero parity in the + sector is

    sum_{d|rad(t)} U_L(t/d) mod2
      = G(N*s mod r)+G(N mod r)
      = 1.

An order of odd class number at exact order t therefore exists. By genus and ring-class theory its discriminant is -D^(2v+1), D prime =7 mod8, with t/h_D a D-power. If h_D<t, then D divides t; every prime factor of t different from D divides h_D. Since h_D<=H_D<D, this forces D to be the largest prime divisor s, which is 3 mod8, impossible. Hence h_D=t=Ns. Unbounded distinct s yield unbounded distinct h_D, and infinitely many distinct D. This proves the theorem, including n|h_D for arbitrary exponents. The class-field consequence is the same as in the [frozen original manuscript](../../prime-discriminant-class-number-divisibility/results/prime-discriminant-proof-agent40.md), since a finite abelian class group with an element of order divisible by n has a cyclic quotient of order n; conjugation acts by inversion.

The final single-prime claim follows from earlier coverage p not 1 mod280; if p is 1 mod280 but not 1 modulo at least one of 31,127,524287,761838257287, the corresponding scalar theorem applies to all powers of that p (p=31,127,524287,761838257287 are already covered by level 165). For arbitrary odd n supported below761838257287, every prime is nonzero and distinct from +/-1 modulo 761838257287; arbitrary powers are allowed.

## Quantitative consequences

Write A_n(X) for the number of prime D<X, D=7 mod 8, with n|H_D=h(-D). In each construction the prime above 2 has order h_D=t in the fundamental class group, so n|h_D|H_D. The original squarefree theorem actually yields a stronger lower bound than counting only the auxiliary primes.

**Every odd squarefree t>1 has at least one prime fundamental field of exact order t.** In the [level-15 manuscript](../../prime-discriminant-class-number-divisibility/results/prime-discriminant-proof-agent40.md), the two mixed sectors both have odd exact-order weight. Every old ramified lift D (h_D<t) must be the largest prime divisor of t by h_D<=H_D<D. There is at most one such prime D, and all its conductor lifts occur in the same sector. Hence at least one of the two mixed sectors has a new prime fundamental D with h_D=t, even when the largest prime factor is not inert. If that largest prime is not 7 mod8, both sectors give new fields. Since the norm row gives D<2^(t+2), for fixed odd squarefree n and Y=log_2(X)-2 the distinct squarefree odd t<=Y divisible by n give distinct D<X. By the elementary squarefree count with coprimality to 2n (expand mu^2(u)=sum_{d^2|u}mu(d)),

    A_n(X) >= (4/pi^2) * [product_{p|n} 1/(p+1)] * log_2 X - O_n(sqrt(log X)).

Indeed t=n*u with u squarefree and (u,2n)=1; the density of such u is (6/pi^2)*product_{p|2n} p/(p+1), with error O_n(sqrt Y). Divide by n and omit the at most one t=1. This improves the original auxiliary-prime lower bound to Omega_n(log X).

**Arbitrary exponents under the Fourier criterion.** Fix an eligible modulus r and the padded integer N from the proof; these, c and n are constants. Set delta=(r-3)/(r-1)=1-2/(r-1). Let P be all primes not dividing 2N whose residues mod r are neither 0 nor +/-1. Dirichlet and Mertens in fixed arithmetic progressions give sum_{p<=z,p in P}1/p=delta log log z+O(1); deleting finitely many primes is harmless. For every squarefree u<=Y^(1/3) supported on P, multiplication by the differences Delta_p for p|u preserves the primitive component (each is a unit modulo Phi_m^2). The resulting function G_u is nonconstant, so choose an auxiliary residue a_u mod r with G_u(N*u*a_u)!=G_u(N*u). The same CRT progression as above for s (a_u mod r, 3 mod8, and 1 mod c when c>1) now has primes in

    Y/(2*N*u) < s <= Y/(N*u).

For all large Y the lower endpoint exceeds u and the prime factors of N. The prime number theorem in arithmetic progressions for the fixed modulus, uniformly over its finitely many coprime residue classes, supplies >>_{N,r,c} Y/(u log Y) such s. Each t=N*u*s has an odd exact-order sector and a largest inert prime s, so yields a prime D of exact order t, with n|t and D<X. The pairs (u,s) give distinct t since s is the uniquely largest prime of t/N.

It remains to lower-bound the reciprocal sum of the allowed u. For z=Y^epsilon with small fixed epsilon>0, the weighted total of products of distinct allowed primes <=z is product(1+1/p) >> (log z)^delta. Under these weights normalized to a probability distribution, the mean of log u is sum log p/(p+1) << log z (even summing over all primes). Choose epsilon so this mean is at most (log Y)/6. Markov gives at least half the total weight on u<=Y^(1/3). Thus sum_{u<=Y^(1/3)}1/u over the allowed squarefree products is >> (log Y)^delta. Summing the distinct t gives the unconditional lower bound

    A_n(X) >>_{n,r,c} log X / (log log X)^(2/(r-1)).

For the largest certified r=761838257287 the exponent is 2/761838257286. All constants are for fixed n and a fixed modulus, and no uniform-in-n bound or density among all prime discriminants is claimed. This uses the classical prime number theorem and Mertens theorem in fixed progressions, not an unproved prime-value conjecture. These quantitative refinements are companion results, not additional original-question counts.


**Two-coordinate product criterion.** For every fixed \(n\) satisfying the new theorem's kernel-avoidance criterion, the same construction gives
\[
 A_n(X)\gg_{n,C,R}
 \frac{\log X}{(\log\log X)^{1/(q_Cq_R')}}
 =
 \frac{\log X}{(\log\log X)^{1/8455393925185}}.
\]
To see this, fix the padding \(N_0=nq^2\) from the theorem. Let \(\mathcal P\) be the primes outside the finite divisors of \(2CRN_0\) whose residue pairs avoid \(K_C\times K_R'\). Dirichlet--Mertens in the fixed modulus \(CR\) gives
\(\sum_{p\le z,\ p\in\mathcal P}1/p
=\delta\log\log z+O(1)\), where
\(\delta=1-1/(q_Cq_R')\). Hence
\(\prod_{p\le z,\ p\in\mathcal P}(1+1/p)\asymp(\log z)^\delta\).
Choose \(z=Y^\varepsilon\) with a sufficiently small fixed \(\varepsilon>0\). Under the probability weights proportional to \(1/u\) on squarefree products of these primes, the mean of \(\log u\) is
\(\sum_{p\le z,p\in\mathcal P}\log p/(p+1)\ll\log z\); Markov's inequality leaves at least half the total weight on \(u\le Y^{1/3}\). Thus
\(\sum_{u\le Y^{1/3}}1/u\gg(\log Y)^\delta\).
For each such \(u\), all prime factors of \(N_0u\) satisfy the theorem, so its difference function is nonconstant. Choose the corresponding reduced residue class for the final prime \(s\), with \(s\equiv3\pmod8\), and count
\(Y/(2N_0u)<s\le Y/(N_0u)\) by the prime number theorem in the fixed modulus \(8CR\). Uniformity holds because there are only finitely many reduced residue classes. Since \(u\le Y^{1/3}\), these \(s\) exceed every prime factor of \(N_0u\) for large \(Y\), and each gives a distinct exact order \(t=N_0us\le Y\). The prime-field extraction above gives a distinct \(D<2^{t+2}\). Summing \(\gg Y/(u\log Y)\) over \(u\) gives \(A_n(X)\gg Y(\log Y)^{\delta-1}\), with \(Y=\log_2X-2\), as claimed. This is a lower bound for fixed eligible \(n\), not a density assertion for \(D\).
## Verification and limits

[Exact Python checker](../sims/check_prime_levels_agent40.py), Git blob 4d43c92156253cac8db33c5e68d0152c51d307f0, local PASS at both small levels, exact matrix recurrence, all 30+126 multiplicative residues, exact polynomial arithmetic. The [large checker](../sims/check_large_prime_level_agent40.py), Git blob 2f777162efefad6c2870c4cb5f5cfb6316b3ea37, local PASS at level 643, complete 524287-residue table and primitive projection; adds SymPy for the exact characteristic polynomial. The [jump checker](../sims/check_jump_prime_level_agent40.py), Git blob 1d6ea30c826c14d8f62ba198096cab8c93caa063, local PASS at level 1861; exact period 2(2^67-1), one odd primitive projection coefficient certified by 64 exact recurrence jumps; no complete table needed. [Push-only CI commit](https://github.com/FlareZ123/sniper/commit/a62202bf67d0e77a88793d490d8d27075df64704). Dependencies are the two preceding exact checkers and NumPy/SciPy. Mathematical inputs are classical ordinary Deuring counts, Eichler-Shimura, genus/ring-class formula and Dirichlet's theorem, not kernel-formalized in this checker. The all-odd-n problem remains open in general: a given n may obstruct all four fixed moduli. Future route: larger odd period prime factors and nonzero primitive components, or an unbounded theorem furnishing suitable levels. This is an existence/divisibility theorem, not an unconditional solution of overpartition Q1(k=4/5), and not a new original problem count.
