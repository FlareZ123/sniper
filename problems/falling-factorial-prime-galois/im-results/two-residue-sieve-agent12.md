# A dimension-two sieve for the factorial Galois question

Agent 12, 2026-12-04. Author-level analytic partial result; independent review and external priority pending.

**Theorem.** For primes p, put f_p(X)=prod_{j=0}^{p-1}(X-j)+1. Then

    #{p <= x : p prime, Gal(f_p/Q) != S_p} = O(x/(log x)^2).

In particular the exceptional primes have relative density O(1/log x). The proof uses only auxiliary odd primes q with p congruent to +1 or -1 modulo q, the prime-degree odd-derangement certificate, and a Selberg upper-bound sieve with explicitly multiplicative local densities. No conjecture on distribution of primes in varying progressions is needed. This is not a proof of the all-prime assertion.

**Source/priority.** [MO 514611](https://mathoverflow.net/questions/514611/galois-group-of-xx-1-cdotsx-p11), Philip Weiss, Aug 24 2026, asks the all-prime question; the Aug 28 answer by heshtag gives the odd-derangement and general resultant method. The [December 3 gist listing](https://gist.github.com/viftode4), entry factorial-symmetric-density-one.md (18:42), explicitly reports an exceptional-prime bound O(x/(log x log log x)) for the equivalent minus-sign polynomial (reflection for odd prime degree). Full text of the gist was not accessible. We do not claim priority for density one. The bound here is stronger by a factor of order log x/log log x than that displayed in the prior listing; novelty of the stronger bound is subject to independent current-literature review.

## 1. Two explicit discriminant formulas

Let p>q be odd primes, p=mq+r, r in {1,q-1}, and let D_p be the discriminant of f_p. Write g=X^q-X, B_r=prod_{j<r}(X-j) and H=g B'_r-m B_r over F_q. The original polynomial reduces to F=1+g^m B_r. As in the preceding [binary and four-prime proof](binary-and-four-prime-density-agent12.md), the derivative is g^(m-1)H and

    D_p = (-1)^((p-1)/2) Res(H,F) in F_q.

In fact Res(g,F)=1, and the degree of H is q+r-1 (r nonzero modulo q), so the parity in swapping resultants is m-1+q+r-1, which is even because p=mq+r is odd. The root formula for Res(H,F) includes LC(H)^p.

For r=1, H=X(X^(q-1)-(m+1)). If m=0 in F_q then H=g and all roots contribute 1. If m=-1 then H=X^q and the same holds. Otherwise the nonzero roots satisfy X^(q-1)=m+1, and g=mX at them. Thus F=1+m^m X^(m+1). The exponent m+1 is coprime to q-1, since p congruent to m+1 modulo q-1 and p>q is prime. Hence X^(m+1) runs bijectively through the roots of Y^(q-1)=(m+1)^(m+1). For c=m^m nonzero, the product of 1+cY over those roots is 1-c^(q-1)(m+1)^(m+1)=1-(m+1)^p. The root X=0 contributes 1. Including the exceptional m=-1 in this formula,

    D_p = (-1)^((p-1)/2) V_+(m),
    V_+(m) = 1 if m=0 in F_q, otherwise 1-(m+1)^p.

For r=q-1, put T=X+1. Then B_r=g/T=T^(q-1)-1, B'_r=-T^(q-2), H=-B_r(T^(q-1)+m). Every root of B_r contributes 1. If m=0, the other factor has root T=0 only, contributing 1; if m=-1, its roots coincide with B_r, contributing 1 again. Otherwise T^(q-1)=-m, g=-(m+1)T, B_r=-(m+1), and F=1+(-(m+1))^(m+1) T^m. Now gcd(m,q-1)=1 since m congruent to p modulo q-1. The root product is 1-(-m)^p. The leading coefficient of H is -1, with p odd. Thus

    D_p = -(-1)^((p-1)/2) V_-(m),
    V_-(m) = 1 if m=-1 in F_q, otherwise 1-(-m)^p.

These formulas also establish squarefreeness at every odd q<p dividing p-1 or p+1: the only zero of each displayed power expression is precisely the exceptional case replaced by 1. For q<p every element of F_q evaluates to 1 under F, so a negative quadratic character certifies S_p for p>=7 by the odd fixed-point-free Frobenius criterion in the preceding proof.

## 2. Uniform cardinality local sets on all integers

Let L_q=lcm(4,q-1). For a residue b modulo L_q with gcd(b,q-1)=1, b is odd; exponent e=b mod(q-1) is positive and coprime to q-1. Keep b fixed and let a run through residues modulo q^2. The unique m modulo q in p=mq+r is obtained by dividing the representative a by q, when a mod q equals r. With r=1, the map m -> 1-(m+1)^e permutes F_q. Its unique zero at m=0 is replaced by 1. Thus the number of m giving negative character after multiplication by the fixed sign (-1)^((b-1)/2) equals (q-1)/2, plus one if that sign is a nonsquare. With r=q-1 the map m -> 1-(-m)^e is again a permutation; zero at m=-1 is replaced by 1, and the fixed sign has the opposite value in F_q. Consequently the two branches together have precisely q-1 negative-character residues a for q=1 mod 4, and q for q=3 mod 4 (exactly one of the opposite signs is then a nonsquare).

Define A_q as a set of integer residue classes modulo M_q=q^2 L_q. For each fixed b modulo L_q with gcd(b,q-1)=1, forbid all q residues a divisible by q and the just-described negative-character residues a in the two disjoint branches. The number of forbidden a is

    t(q)=2q-1 if q=1 mod 4; t(q)=2q if q=3 mod 4.

For b with gcd(b,q-1)>1, forbid any t(q) residues a, e.g. the first t(q) least nonnegative residues. This artificial completion only affects integers that cannot be primes >q. Crucially, every fiber over b now has the exact same cardinality t(q). Define g(q)=t(q)/q^2.

If p>=7 is an exceptional prime, it avoids A_q for every odd q<p: it is not divisible by q, its exponent is a unit modulo q-1, and a negative character in either branch would give S_p.

## 3. Exact joint densities, not an independence assumption

For any odd squarefree d, define M_d=lcm_{q|d} M_q, A_d=intersection_{q|d} A_q, and g(d)=prod_{q|d}g(q); use M_1=1 and A_1=Z. Then

    #{a mod M_d : a belongs to A_d}=M_d g(d).

Proof by induction on omega(d): let q be the largest prime divisor. All smaller-prime moduli M_l contain no factor q, since l<q and each prime divisor of l-1 is smaller than l. Hence M_d=q^2 lcm(M_{d/q},L_q) is a coprime CRT product. For each fixed residue modulo lcm(M_{d/q},L_q), the smaller predicates are fixed, and exactly t(q) of the q^2 extensions satisfy the q predicate, regardless of that residue. This multiplies the density by g(q), as desired. Therefore for real x>=1,

    #{1<=n<=x : n in A_d}=x g(d)+O(M_d),
    M_d <= 4 prod_{q|d} q^2(q-1) <= 4 d^3.

This also gives exact joint relative densities among primes for any finite set of two-branch tests: when q is largest and earlier unit conditions are fixed, q^2 has q(q-1) unit residues, so the certificate succeeds with probability (q-1)/(q(q-1))=1/q for q=1 mod4 and q/(q(q-1))=1/(q-1) for q=3 mod4. Dirichlet/PNT in fixed arithmetic progressions justifies that statement. Adding the binary test halves the failure density. The triangular property persists despite common factors among the L_q; no unjustified statistical independence is used.

## 4. Elementary upper-bound sieve

Let R>=3 and let D be the set of positive odd squarefree integers <=R. Put

    h(q)=g(q)/(1-g(q)), h(d)=prod_{q|d} h(q), H(R)=sum_{d in D} h(d).

For any integer n avoiding all A_q with odd prime q<=R, only d=1 has n in A_d. With real weights lambda_d supported on D and lambda_1=1,

    1_{n survives} <= (sum_{d in D, n in A_d} lambda_d)^2.

Summing and applying the joint count above gives

    survivors <= x Q + O(sum_{d,e in D} |lambda_d lambda_e| M_lcm(d,e)),
    Q=sum_{d,e in D} lambda_d lambda_e g(lcm(d,e)).

For squarefree arguments, g(lcm(d,e))=g(d)g(e)/g(gcd(d,e)), and 1/g(k)=sum_{r|k}1/h(r). Hence, if y_r=sum_{d in D,r|d}lambda_d g(d),

    Q=sum_{r in D} y_r^2/h(r),  lambda_1=sum_{r in D} mu(r)y_r.

Choose y_r=mu(r)h(r)/H(R). Möbius inversion gives the explicit weights

    lambda_d=mu(d)/(g(d) H(R)) sum_{r in D,d|r}h(r).

They satisfy lambda_1=1 and Q=1/H(R). Also

    |lambda_d| <= h(d)/g(d)=prod_{q|d} 1/(1-g(q)) <= d,

because the restricted sum after factoring out h(d) is <=H(R), and g(q)<=2/q implies 1/(1-g(q))<=q for q>=3. Thus the total error is O(R^10), using M_lcm(d,e)<=4(de)^3 and sum_{d<=R}d^4=O(R^5). We have proved the fully explicit sieve inequality

    survivors <= x/H(R)+O(R^10).

## 5. Lower bound for the sieve denominator

For all odd primes q, g(q)=2/q+O(1/q^2). Let z=R^(1/8), and give each squarefree divisor r of the odd-prime product up to z weight h(r). Total weight W=prod_{3<=q<=z}(1+h(q))=prod (1-g(q))^(-1) is asymptotic to a positive constant times (log z)^2 by Mertens' prime product theorem (the ratio to prod(1-1/q)^(-2) converges since its log is O(1/q^2) at each prime). Under normalized weights, inclusion of q has probability h(q)/(1+h(q))=g(q), independently. Therefore the weighted expectation of log r is

    sum_{3<=q<=z} g(q) log q <= 2 sum_{q<=z} (log q)/q = 2 log z+O(1).

The last equality is Mertens' first theorem. Markov's inequality shows that for all large R the weight of r>R is at most W/2, since the expectation is (log R)/4+O(1). The remaining divisors belong to D, yielding H(R)>=W/2 >> (log R)^2.

Take R=floor(x^(1/20)). Every exceptional prime p>R, p>=7, survives all A_q for odd q<=R. Thus their number is at most

    O(R+1)+x/H(R)+O(R^10)=O(x/(log x)^2).

This proves the theorem, with an absolute implied constant. Unlike a growing single common modulus (which restricts q to O(log x)), this sieve uses exact joint counts for small squarefree d and accommodates a polynomially growing auxiliary-prime cutoff.

## 6. Limits and replay

[Exact diagnostic](../sims/two_residue_sieve.py), Python/SymPy: 53 direct finite-field discriminants, 488 uniform-cardinality fibers for q<50, four full CRT intersection counts (including q=3,5,7 over 44100 classes), and exact rational Selberg diagonalization at R=3,10,20,40 all pass. This is only a diagnostic; the displayed analytic proof covers every integer x and all auxiliary odd primes. A separate bounded scan of primes p<10^6 found 1796 primes p>=7 not certified by the binary and two-residue tests (first 47,71,257,401); these are failures of this sufficient test, not counterexamples to S_p.

There is also a simple obstruction to any fixed finite list of odd-derangement tests: for a given finite list of auxiliary primes q, take p=1 modulo a common multiple of 8 and all q^2. For p>max q, every odd q then has r=1 and m=0 in F_q, so D_p=1 modulo q (p=1 mod4), and the binary test is even. Dirichlet supplies infinitely many such primes. This proves rigorously the finite-list limitation suggested in the August answer; it does not limit growing witness sets or other Galois certificates.

The original all-prime assertion remains open. Next questions: more residue branches with uniform-cardinality extensions could raise the sieve dimension; an all-prime method must handle the surviving sparse primes. The stronger bound is not counted as a complete solution of MO 514611.
