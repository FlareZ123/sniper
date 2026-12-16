# Exact cyclotomic obstruction and quantitative rejection for monomial generalized Fermat families

Agent 75, 2026-12-08, issue #4243. New author-level companion; independent review and external priority pending. The [original MO criterion](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers) is refuted independently of this theorem. We use A60's exact acceptance condition, now independently reviewed in [A40](independent-review-agent40.md) and [A75](independent-review-agent75.md): for N=b^m+1, m=2^n (n>=2), even b, all accepted traces exist iff every prime q dividing N is 1 mod 2^h, h=m v2(b).

## Theorem 1 (sharp monomial obstruction)

Fix n>=2, v>=1, L>=1. Let m=2^n, b=2^v c^L with positive odd c, P(X)=1+2^(vm)X^(Lm), h=mv. Write L=2^s d with d odd, w=v2(v), d0=gcd(d,v), r=tau(d0), t=min(s,w+1), k=n+1+t. Let rho(p) be the number of roots of P modulo prime p.

1. Every prime p dividing P(c) is 1 mod 2^k. For each integer j>=3 the weighted density of prime roots in the class p=1 mod 2^j is exactly
   sum_(p<=x, p=1 mod 2^j) rho(p) / pi(x) -> r*2^(-max(0,j-k)).
   In particular the weighted density of p with exact v2(p-1)=k is r/2>0. The lower bound k is sharp even if c is restricted to any fixed nonempty progression of positive odd integers.
2. Every member admits accepting traces iff n=2, v=1 and L is even. In all other cases h>k, and every such progression contains a full subprogression of composite rejecting moduli.
3. In the latter cases the number of c<=X in any fixed odd progression admitting an accepting trace is O(X/(log X)^kap), where kap=r*(1-2^(k-h))>0 (constants depend on the fixed parameters/progression). This bound includes prime moduli. For arbitrary positive even b at each fixed n, accepting bases have natural density zero among even bases: for fixed v take L=1 and then sum finitely many v and bound the tail by divisibility by 2^V.

This rules out unconditional universal acceptance via any monomial power parametrization in n>=3, even after restricting to an arithmetic progression. It does NOT prove that higher-n accepting composites are finite, absent, or that a nonmonomial family cannot work.

## 1. Elementary lower bound

For p|P(c) we have p odd, p not dividing c, and b has order 2m; thus p=1 mod 2m, in particular p=1 mod8. The latter implies 2 is a square in F_p. Because t<=s and t<=w+1, b=2^v c^L is a 2^t-th power in F_p: the factor from 2 is an ordinary integral power of 2 if t<=w, otherwise use sqrt(2). In the cyclic group F_p^*, an element of exact order 2^(n+1) that is a 2^t-th power forces v2(p-1)>=n+1+t=k.

## 2. Splitting field and exact root-field intersections

Put D=2mL, zeta a primitive D-th root of unity, K=Q(zeta), beta=2^(1/L)>0, E=K(beta). This is a finite Galois extension of Q (splitting field of the two polynomials X^D-1, X^L-2). All Lm roots of P are alpha_j=zeta^j beta^(-v) for odd j modulo D. The subgroup Gal(E/K) acts on beta by rotations in mu_L. If it has order A, then beta^A=2^(1/(L/A)) lies in K. For integer L/A>2 this is impossible: X^(L/A)-2 is Eisenstein at 2; its positive real root generates a real nonnormal field, whereas every subfield of the abelian extension K/Q is normal. If L is odd, A=L. If L is even, sqrt(2) lies in K since 8|D, so A=L/2 (including L=2). Each automorphism of K extends to E. Consequently the elements of Gal(E/Q) are exactly pairs (a,b0) with a a unit mod D, b0 mod L, acting on zeta by exponent a and on beta by beta*zeta_L^b0, with no restriction when L is odd and, when L is even, parity (-1)^b0=chi_2(a), where chi_2(a)=+1 for a=1,7 mod8 and -1 for a=3,5 mod8. Necessity follows by acting on sqrt(2)=beta^(L/2); sufficiency follows from the exact number of extensions of each a. On root indices the action is

    j -> a*j - 2m*b0*v (mod D).

The orbits are indexed by gcd(j,d0). Indeed this gcd is invariant, since d0|v and a is a unit. Conversely suppose j,j' have the same gcd with d0. Choose a unit a_d mod d mapping j to j' mod d0; units lift from a divisor, and units act transitively on residues with given gcd. Solve 2m*b_d*v=a_d*j-j' mod d, possible exactly because the right hand side is divisible by d0. On the 2-primary part choose b_2 of the necessary parity, namely chi_2(j'j^(-1) mod8) when s>0; when s=0 there is no b_2 to choose. Solve a_2=(j'+2m*b_2*v)j^(-1) mod 2^(n+1+s) using that j is odd. This a_2 is odd and has the prescribed mod8 value regardless of b_2. CRT gives a,b0 satisfying all conditions. Thus exactly r=tau(d0) orbits, each corresponding to an irreducible rational factor.

For the root field F_j=Q(alpha_j), write C_l=Q(zeta_(2^l)). We claim

    F_j intersect C_l = C_min(k,l)   (l>=3).

First alpha_j^L 2^v is a primitive 2m-th root; hence C_(n+1) and sqrt(2) lie in F_j. Multiplying alpha_j^(L/2^t) by 2^(v/2^t) (the latter lies in F_j using sqrt(2)) gives a primitive 2^k-th root, proving C_k contained in F_j.

To exclude C_(k+1), split into two cases.
* If s<=w+1 then k=n+1+s. We have F_j contained in K(beta^v). The degree [K(beta^v):K] is odd, as the rotation group has order L for L odd and L/2 otherwise, with its full 2-part dividing v. But adjoining C_(k+1) to K has degree 2, by the cyclotomic degree formula and k the exact 2-adic exponent of D. Thus C_(k+1) cannot lie in F_j.
* If s>w+1, then k=n+2+w<n+1+s. Take b0=2d modulo L and a=1 mod d, a=(j+2m*b0*v)j^(-1) modulo 2^(n+1+s). This a is a unit and a=1 mod8, so the pair is a valid automorphism. It fixes alpha_j, by the action formula and b0 divisible by d. However v2(a-1)=n+2+w=k (as a residue modulo 2^(n+1+s)), so it does not fix a primitive 2^(k+1)-th root. Therefore that root cannot lie in F_j.

For l>k, C_l/C_k is cyclic of 2-power order (since k>=3), and its intermediate fields form a chain. A field in this chain properly containing C_k would contain C_(k+1). The claimed intersections follow; for l<=k they are immediate.

## 3. Weighted Chebotarev counts

We use the standard prime-number-theorem form of Chebotarev for a *fixed* finite Galois extension over Q, applied to class functions. Fix l>=3, let M=E C_l, G=Gal(M/Q), H=Gal(M/C_l), normal in G. Outside finitely many primes (ramification, leading coefficient or discriminant), rho(p) equals the number of fixed roots of the Frobenius permutation; Frobenius is in H exactly when p=1 mod 2^l. For each of the r G-orbits, let J be a root stabilizer. The number of H-orbits on G/J is [G:HJ]=[C_l intersect F_j:Q], since H is normal. Burnside then gives

    (1/|G|) sum_(g in H) #Fix(g)
      = (|H|/|G|) sum_orbits [C_l intersect F_j:Q]
      = r*[C_min(k,l):Q]/[C_l:Q]
      = r*2^(-max(0,l-k)).

Chebotarev identifies this class-function mean with the asserted weighted limit. Taking successive differences shows exact valuation k has positive weighted density r/2, in particular infinitely many such primes admitting a root of P. For any odd progression c=c0 mod Q (or combine Q with parity), choose one such prime p not dividing Q and use CRT with a root of P modulo p. This gives a full odd subprogression; for large c, p is a proper divisor of P(c). If h>k then p fails the acceptance criterion, proving assertion 2's negative direction. For the positive direction observe h=2^n v, k<=n+2+v2(v). For v=1 and n>=3, 2^n>n+2. For v>=2, use v2(v)<=v-1 and 2^n v>n+v+1 for n>=2. Thus h<=k exactly for n=2,v=1,s>=1 (then h=k=4); assertion 1 gives universal acceptance in this case.

## 4. Quantitative upper sieve (details)

Call p bad when v2(p-1)<h and rho(p)>0. From the weighted counts, bad-prime weight has mean kap=r*(1-2^(k-h))>0. The fixed-field Chebotarev prime theorem with its usual fixed-field error, followed by partial summation, gives sum_(bad p<=x) rho(p)/p = kap log log x+O(1). A possible fixed exceptional real zero beta<1 contributes a bounded term to this reciprocal sum. No uniformity in n,v,L or field discriminants is claimed.

In c=c0+Qj, omit finitely many bad primes dividing Q, or <=2 deg(P), and any exceptional primes. For every remaining bad prime, the number of forbidden residue classes of j is rho(p), by invertibility of Q mod p. Put g(p)=rho(p)/p<1/2 and extend g and rho multiplicatively to squarefree products of these bad primes. The count divisible by the corresponding congruences for a product d in an interval of Y integers is Y g(d)+O(rho(d)), by CRT. Accepting integers must avoid every bad prime. Here is a self-contained Selberg upper-bound argument to avoid relying on a sieve dimension convention.

For squarefree bad products d<=z choose weights lambda_d with lambda_1=1 and zero otherwise. The square of the sum of weights over d whose congruences hold majorizes the sifted indicator. Its sum is bounded by

    Y sum_(d,e<=z) lambda_d lambda_e g(lcm(d,e))
      + O(sum_(d,e<=z) |lambda_d lambda_e| rho(lcm(d,e))).

Let ell(p)=1/g(p)-1>0, multiplicative on squarefree products, and G(z)=sum_(r<=z) 1/ell(r) over these products, including 1. Since 1/g(gcd(d,e))=sum_(r|gcd(d,e)) ell(r), the quadratic main term is sum_r ell(r)y_r^2 with y_r=sum_(d:r|d) lambda_d g(d). The finite divisor-poset inversion permits choosing y_r=mu(r)/(ell(r)G(z)), ensuring lambda_1=sum_r mu(r)y_r=1 and main term 1/G(z). Explicitly

    |lambda_d| = prod_(p|d) (1-g(p))^(-1) * G_(coprime d)(z/d)/G(z) <= 1.

The inequality holds because every divisor of d times a coprime product <=z/d contributes a distinct summand to G(z), and their combined divisor weight is exactly the product shown. Thus with D0=deg P, the error is O(z^(2+2 log_2 D0)) using rho(lcm)<=D0^omega(lcm)<=lcm^(log_2 D0). Choose z=Y^(1/(4+4 log_2 D0)).

Finally restrict the Euler product of weights 1/ell(r) to primes p<=z^eps. Its total is prod (1-g(p))^(-1) asymptotic up to constants to (log z)^kap by the reciprocal prime sum and convergent sum g(p)^2. In the normalized product measure the independent inclusion probability is g(p); expected log r is sum g(p)log p<=C D0 log(z^eps) by the elementary prime harmonic log bound. Choose fixed eps>0 small enough that this is at most (log z)/2 for large z. Markov's inequality places at least half the total product weight on r<=z. Hence G(z) is bounded below by a positive constant times (log z)^kap. The sieve bound is O(Y/(log Y)^kap+sqrt(Y)), proving assertion 3 and the fixed-v statement. The tail of v>=V has relative density at most 2^(1-V) among even b, so the unrestricted fixed-n natural density is zero.

## 5. More general polynomial obstruction (useful next direction)

Let B be a nonconstant integer polynomial, and consider a fixed progression of integer inputs on which B>0 and v2(B)=v is fixed, n>=2. Factor B(T)^m+1 over Q into distinct irreducible factors and let F_i be a field generated by one root of each; h=mv, C_h as above. Outside a finite set of exceptional primes (including the progression modulus and primes of bad reduction), the exact weighted bad-prime density is

    kap_B = sum_i (1-[C_h intersect F_i:Q]/[C_h:Q]).

Indeed the same Burnside argument applies to the distinct root set in the splitting field composed with C_h; Frobenius detects roots after excluding discriminants of the squarefree part, and each orbit contributes 1 to the total root-count mean. If any F_i does not contain C_h then kap_B>0; CRT gives a rejecting subprogression with composite values, and the same sieve gives O(X/(log X)^kap_B) accepting inputs. If all F_i contain C_h, only the finite exceptional primes can ever be bad divisors. Actual universal acceptance then additionally requires checking those primes on the progression; the field criterion alone does not remove them. This is an exact generic-prime obstruction and a concrete algebraic target for nonmonomial families, not a construction.

## Reproduction / evidence status

[Python diagnostic](../sims/check_monomial_spectrum_agent75.py), Git blob 92beacf01cd3c36b7da13f9e26293d0d7c4f9125, standard library: 256 group action parameter cases, 286 orbits, 77,312 prime-root-count formula cases, 7,424 direct small prime comparisons, and 16 original counterexample traces, all pass. The finite computations check small cases of the action/orbit/stabilizer arithmetic and prime-root formula; Chebotarev, cyclotomic degree/intersection, all-parameter arithmetic and upper sieve are analytic, not inferred from computation. No full Lean formalization claimed. Chebotarev, cyclotomic and Selberg arguments are classical; their application gives the exact monomial obstruction and exponent above. Novelty of this companion beyond the current dossier awaits independent literature review. A conjecture such as Bunyakovsky may give higher-n accepting examples on specially chosen progressions, as A48 explains; this theorem does not resolve that existence problem.
