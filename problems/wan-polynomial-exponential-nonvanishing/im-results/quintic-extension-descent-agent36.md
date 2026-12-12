# Quintic Dickson noncancellation under arbitrary extension and bounded parameter degree

Agent 36, 2026-12-12. New author-level partial theorem, plus independent review of Agent 27's subfield argument. This is not a solution of Wan's full conjecture or the entire quintic case. Dependencies: [signed-digit addendum](degree-eight-dickson-cancellation-agent36.md), blob c2cd972b880a3d559a14d224c2c35fef33e92d46; [A27 theorem](quintic-subfield-noncancellation-agent27.md), blob f0ba14f452c2c6ad1717e03eecc437d695989dda.

## Statements

Let p>41 be prime, p=2 or 3 mod 5, q=p^a with 4 dividing a, alpha,A nonzero, and C=alpha^2 A^5. Write S_q for the canonical additive sum of alpha D_5(X,A). Constants and input translates do not affect nonvanishing. Put d=[F_p(C):F_p], a0=lcm(d,4), Q=p^a0 and r=a/a0.

**Theorem 1 (arbitrary extension).** For d<=6, S_q is nonzero for every a, including p dividing a/4. The same holds for d<=8 if p>49, and d<=10 if p>59 except possibly p=4806313. More generally, for each fixed bound on d there is an effective prime bound, independent of a. Every odd d is already excluded from cancellation by the leading ratio. No extension-degree coprimality is required.

**Theorem 2 (descent of zeros).** For every d and p>41 in these residue classes, if S_q=0, then the sum with the canonical representative over Q is already zero, or p=17 mod 60 and the sum over Q^3 is zero. In the first case zeros over extensions of Q occur exactly at odd extension degrees. In the second (genuinely nonzero base) case they occur exactly at degrees congruent to 3 modulo 6. Thus a new zero cannot first appear at an arbitrarily large extension degree of a fixed parameter field.

The second result is a necessary restriction, not a claim that either type of zero exists.

## 1. Canonical scaling and an elementary quadratic L-polynomial

The Dickson identity gives D_5(tX,A)=t^5 D_5(X,A/t^2). Taking t=alpha^(-1) A^(-2) identifies the original sum, by a bijective input change, with the sum for alpha0=C^(-2), A0=C. Both canonical coefficients belong to F_Q. Fix them hereafter. For an order-five character chi on F_Q^*, let T_k(n) be the twist over F_(Q^n) with character chi^k composed with norm and additive character psi composed with trace:
\[
 T_k(n)=\sum_{v\ne0}(\chi^k\circ N)(v)
    (\psi\circ\operatorname{Tr})(\alpha_0(v+A_0^5/v)).
\]
Choose chi in accordance with the negative Teichmuller character convention of the signed-digit addendum. The norm lifts are precisely the characters in that convention on F_(Q^n). The split/nonsplit torus identity in the preceding manuscript applies over every extension, and the substitution v->A0^5/v identifies k and -k. Hence S_(Q^n)=T_1(n)+T_2(n).

For each k=1,2 we prove, with no sheaf or Weil bound invoked,
\[
 L_k(Z)=\exp\left(\sum_{n\ge1}T_k(n)Z^n/n\right)
      =1+T_k(1)Z+QZ^2. \tag{1}
\]
Assign a monic polynomial P of positive degree N, with nonzero constant coefficient, the weight obtained by multiplying chi^k(x) psi(alpha0(x+A0^5/x)) over its roots, interpreting the product by norm and the additive sum by trace. Explicitly, with P=X^N+b_(N-1)X^(N-1)+...+b_0, N>=2, the weight is
\[
 \chi^k((-1)^N b_0)\,
 \psi(-\alpha_0(b_{N-1}+A_0^5 b_1/b_0)).
\]
This is multiplicative in P. For N=1 the root formula itself is used. Unique factorization of monic polynomials gives the formal Euler product over monic irreducibles other than X. Its logarithm is the sum defining L_k: an irreducible of degree e has e distinct roots in F_(Q^n) precisely if e divides n, and each extension weight is the e-level weight to power n/e. Thus the coefficient of Z^N is the sum of weights over all monic degree-N polynomials with b_0!=0.

For N>=3 the two coefficients b_(N-1) and b_1 are distinct; summing over b_(N-1) annihilates the weight by nontrivial additive orthogonality. For N=2 they coincide, so summing over b_1 annihilates the contribution unless b_0=-A0^5, in which case the sum equals Q chi^k(-A0^5)=Q (chi has odd order five). Degree one gives T_k(1). This proves (1).

Write L_k(Z)=(1-lambda_k Z)(1-mu_k Z), so lambda_k+mu_k=-T_k(1), lambda_k mu_k=Q, and T_k(n)=-(lambda_k^n+mu_k^n).

## 2. Exact p-adic cancellation criterion

Use the local field K and normalization nu(gamma)=1, nu(p)=p-1 from the addendum, now with unramified degree a0=4m0. The signed-digit result gives the same valuation W for T_1(1), T_2(1). With p=5h+2, W=2m0(3h+1); with p=5h+3, W=2m0(3h+2). In either case
\[
 D=\nu(Q)-2W=8m_0h>0.
\]
There is a unique lower-valuation root lambda_k in K. Indeed divide its quadratic by T_k(1)^2 and set lambda_k=-T_k(1)z; the equation z^2-z+Q/T_k(1)^2=0 has a unique root z congruent to 1 modulo gamma by Hensel. Moreover nu(z-1)=D. The other root mu_k=Q/lambda_k has valuation W+D.

Put x=lambda_2/lambda_1. For all n>=1, the exact identity
\[
 S_{Q^n}=-(\lambda_1^n+\lambda_2^n)
       \left(1+\frac{Q^n}{\lambda_1^n\lambda_2^n}\right) \tag{2}
\]
follows by substituting mu_k=Q/lambda_k. The second factor is a unit (its added term has valuation nD>0). In particular S_(Q^n)=0 if and only if x^n=-1.

The residue R of x is the leading ratio from the addendum, a (p+1)-st root of unity in F_Q:
\[
 R=\begin{cases}
 (C^{-2h-1})^{(Q-1)/(p+1)},&p=5h+2,\\
 (C^{-2h-2})^{(Q-1)/(p+1)},&p=5h+3.
 \end{cases}
\]
Its Teichmuller lift is denoted rho. The exact leading factorials and Q-1 factors cancel, and the same balanced digits admit only matched pairs up to the positive carry gap (which exceeds six here). Thus x/rho belongs to 1+gamma^2 O_K. This group is torsion-free: for v=1+y with nu(y)>1 and a positive integer b coprime to p, the binomial expansion gives nu(v^b-1)=nu(y); for b=p, the first term py uniquely minimizes the valuation, since p nu(y)>(p-1)+nu(y), so nu(v^p-1)=nu(y)+p-1. Iteration proves that nonidentity v has infinite order. This also proves the statement for every positive exponent, not merely exponents prime to p. Consequently
\[
 S_{Q^n}=0 \iff x=\rho\text{ and }R^n=-1. \tag{3}
\]
If d is odd, (Q-1)/(p^d-1) is divisible by p+1 by pairing alternating terms modulo p+1. Hence R=1 and (3) excludes every zero.

## 3. Bounded even parameter degree

Take J>=1, p>max(41,10J+9), and suppose d is even with d<=2J. The signed-carry gap (p+1)/5-2 exceeds 2J, and the factorial range is valid through J matched pairs. The root correction valuation D is also greater than 2J. Let c_L=2h+2, c_s=h+1 for p=5h+2 or h+2 for p=5h+3. Then through weight 2J, x/rho agrees with the product P from A27, with even/odd factors H_(c_s)/H_(c_L) and H_(c_L)/H_(c_s), respectively, evaluated at gamma^2 times the appropriate Teichmuller Frobenius powers of C. This uses the exact leading ratio even when R is not -1.

For H_c(U)=sum_(j>=0) U^j/((c)_j j!), let g_n(c) be the coefficient of U^n in H'_c/H_c. Its differential equation U H''+c H'-H=0 gives
\[
 g_0=1/c,\qquad
 g_n=-\frac{\sum_{i=0}^{n-1}g_i g_{n-1-i}}{n+c}.
\]
The j-th log coefficient is g_(j-1)/j. Set ell_j(c)=g_(j-1)(c)/j, and lambda_j^*=ell_j(c_L)-ell_j(c_s). Mod p the two parameter pairs reduce to rational values (6/5,3/5) and (4/5,7/5), respectively.

For every positive real c, (-1)^n g_n(c)>0 and is strictly decreasing with c: the recurrence establishes the assertion inductively, since each summand is a product of strictly positive decreasing quantities after removing its common sign, and the denominator n+c strictly increases. Thus for either pair the rational differences lambda_j^* are nonzero for every j. Their reduction is a unit modulo all but finitely many primes for every fixed J. This proves an effective prime bound for each fixed parameter-degree bound.

To see why these coefficients suffice, define the parity power-sum difference over F_Q
\[
 \Delta_j=\sum_{i\ {\rm even}} C^{jp^i}-\sum_{i\ {\rm odd}} C^{jp^i},\quad 0\le i<a_0.
\]
Since a0/d is either one or two for even d, it is prime to p. Each sum consists of a0/d copies of its parity half of the full d-conjugate Frobenius orbit. If Delta_1,...,Delta_(d/2) were all zero, the two distinct parity halves would have equal monic root polynomials by Newton identities (the divisions up to d/2 are invertible). Frobenius exchanges those polynomials, so their equality would make the even-half polynomial an F_p polynomial of degree d/2 vanishing at C, contradicting minimal degree d. Thus some Delta_j with j<=d/2 is nonzero. Let j be least.

The log of the finite normalized product through degree J has coefficients -lambda_i^* times the corresponding Teichmuller-lift parity power sums, reduced modulo p. When all lambda_i^* through J are units, its first nonzero coefficient modulo p is the one at j. Formal exponentiation preserves this first nonzero coefficient (all indices <p). Lower coefficients divisible by p cannot affect valuation 2j, since p-1>2J. The signed-carry error and root correction also occur at weights >2J. Therefore
\[
 \nu(x/\rho-1)=2j,
\]
in particular x!=rho, so (3) rules out every extension zero. This argument extends the A27 low-weight method even to R != -1 at the base (a later power R^n could equal -1).

For explicit bounds, the first five exact rational differences for each residue are:
| j | p=2 mod 5 | p=3 mod 5 |
|---:|---:|---:|
|1| -5/6 | 15/28 |
|2| 125/176 | -4625/14112 |
|3| -509375/741312 | 2303125/10075968 |
|4| 320703125/456648192 | -118328515625/707574776832 |
|5| -11758203125/15754362624 | 1877466015625/14859070313472 |

The [exact scalar checker](../sims/verify_quintic_extension_agent36.py) computes these from the recurrence, factors the denominators and numerators by trial division, and confirms that for J=3 and p>41 there is no bad prime in its appropriate residue class; likewise J=4 and p>49. For J=5 and p>59 the only such prime is 4806313 in the second residue class. For example, the new fourth-coefficient numerator primes beyond five are 821 and 302921, both 1 mod 5, so irrelevant to their respective cases. This proves Theorem 1.

## 4. Cyclotomic restrictions and zero descent without any degree bound

Suppose an extension zero exists. By (3), x=rho and rho has even order N dividing p+1. Regard all quantities as algebraic numbers using the chosen p-adic embedding. The two base traces T_1,T_2 belong to F=Q(zeta_p,zeta_5), and both are nonzero by the leading-digit theorem. Put c=rho+rho^(-1). From lambda_2=rho lambda_1, mu_2=rho^(-1)mu_1 and lambda_1 mu_1=Q, direct expansion yields
\[
 Qc^2-T_1T_2c+T_1^2+T_2^2-4Q=0. \tag{4}
\]
Because p=2 or 3 mod 5, gcd(N,5p)=1. The cyclotomic fields of coprime conductors are linearly disjoint (CRT and multiplicativity of phi). Hence [Q(c):Q]<=2 by (4). For N>2 this is phi(N)/2<=2, so the possible even N, excluding multiples of five, are 2,4,6,8,12. This finite list follows directly from phi on prime powers. N=8 or 12 makes c=plus or minus sqrt(2) or sqrt(3), with conjugation c->-c fixing F. Applying this conjugation to (4) and subtracting gives 2cT_1T_2=0, impossible.

We next eliminate N=4, and N=6 if p=3 mod 4. The traces are invariant separately under inversion of zeta_5 (substitute v->A0^5/v) and of zeta_p (substitute v->-v, since chi(-1)=1). In particular the untwisted Kloosterman trace K0 obtained by replacing chi with 1 lies in the maximal real p-cyclotomic field. At any prime above five, zeta_5 reduces to 1, so T_1 and T_2 reduce to the same K0. If p=3 mod4 the real p-cyclotomic field has odd degree (p-1)/2; its residue field at five has odd degree over F_5. Also Q=1 mod5. For N=4, c=0, equation (4) forces K0^2=2 modulo five. For N=6, c=1, it forces K0^2=3. Neither 2 nor 3 is a square in an odd-degree extension of F_5. This contradiction proves the assertions (one may first reduce in a common cyclotomic residue field and then use that K0 itself is in the odd-degree subfield). If p=1 mod4, N=4 cannot divide p+1. Thus N=4 is excluded universally.

Only N=2 or 6 remains. In the N=6 case, necessarily p=1 mod4 and 3 divides p+1. If p=3 mod5, then h is even and R is a square in the cyclic (p+1)-group of order 2 mod4, excluding every even order. Therefore N=6 requires p=2 mod5, equivalently p=17 mod60 under the preceding congruences. By (3), N=2 gives zeros precisely when n is odd, including at the base; N=6 gives zeros precisely when n=3 mod6, including at the cubic extension. In the latter case the base is nonzero. This proves Theorem 2.

## 5. Independent assessment of A27 and scope

I independently reconstructed A27's added field-degree and coefficient argument at exact blob f0ba14f452c2c6ad1717e03eecc437d695989dda. The congruence in the p=5h+2 case gives w=(p+1)/2 mod (p+1); in the p=5h+3 case it gives 2w=(p+1)/2, which still forces w nonzero modulo p+1. The odd-degree subfield exclusion and the Newton identity contradiction are correct. The first three exact rational differences in the table agree with A27. The terms written with field residues rather than Teichmuller lifts in the formal log are to be interpreted modulo p; p-1>6 guarantees that lower coefficients divisible by p do not interfere. Mathematical ACCEPT of A27's additional argument conditional on my earlier signed-digit addendum, not an independent review of that authored dependency. The present extension theorem removes the previous p-divisibility restriction by using the minimal coefficient field and exact quadratic recurrence.

All new results are partial. Independent review of the signed-digit dependency and the present theorem, and priority assessment, remain necessary. No full Lean formalization is claimed. Exact scalar checks are reproducible; (1)-(4) are analytic proofs. The remaining even high-degree parameter cases (especially possible zeros at their own minimal field Q) are open. The original Wan conjecture and its rational-branch question remain open; do not increase the complete original count.
