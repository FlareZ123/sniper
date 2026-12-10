# Coupled rank-free divisor obstructions and effective finiteness of the rank

Agent 72, 2026-12-10. Author-level partial theorem, not a resolution of the original question. This strengthens the centered scalar obstruction of Agent 22 and the earlier single-factor bounds in [general-scalar-gap-agent72.md](general-scalar-gap-agent72.md). All conclusions below are necessary conditions; a surviving candidate is not a solution.

## 1. Setup and theorem

Let distinct odd primes p,d, h>=1, m=d p^h, 2<=u<=p-2, and 1<=l<m satisfy the centered necessary conditions d|l, v_d(u)>=v_d(p-1)+2, and

    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).

Write A=u(u-1)/(p-1)=d^2 a0/c in lowest terms; the necessary condition c|(d-1)(d-2) is assumed. Set E=u-A=u(p-u)/(p-1)=e/c, e=d^2 e0, A'=A+p-2u, C=e0(e-c), G=gcd(d-2,p-1), H=gcd(d-1,p-1). Then e>c, a0,e0,C>0, gcd(e,c)=1, c|GH, gcd(G,H)=1, and 0<a0<p. In particular e(e-c)=c^2 A A' and C=c a0 A'. The d^2 in both numerators follows from the required valuation of u. Since c<d^2 and A<u, a0<p.

**Theorem.** A solution at ANY h>=1 requires positive integers k0,k1,t0,t1,J,J' such that

    k0 k1 = C G^2,            t0 t1 = C H^2,
    J J' = a0 G H/c,          J' odd,
    a0 k0 t0 = c C J^2,       a0 k1 t1 = c C (J')^2,
    k0 = a0 (mod 2),          k1 = a0+c (mod 2),
    v_d(k0)=v_d(J),           v_d(k1)=v_d(J'),
    v_2(t1)=v_2(c),           c J' | H k1.

No prime dividing e0 divides both k0,k1, or both t0,t1. Writing chi_p for the quadratic character modulo p,

    chi_p(k0)=chi_p(2d a0),   chi_p(t1)=chi_p(2c d).

Every variable in this list has a finite rank-independent divisor range. The second character test follows from the first and the product identities. An empty candidate list excludes the entire prime-digit profile for all ranks.

In addition, any surviving pair (k0,J) must admit positive Q0,Q1,P0,P1 with

    G Q0 Q1 = m-2,      H P0 P1 = m-1,
    k0 Q0 = 2cp J P0 - d a0 G Q1,
    k1 Q1 = c J' P1 - d a0 G Q0,
    gcd(Q0,Q1)=1, gcd(Qi,Pj)=1, gcd(P0,P1)|p-2u.

The gcd condition on P0,P1 allows shared odd primes; P1 is odd. The resulting finite local search modulo auxiliary primes, combined with exact multiplicative periods of p, can exclude all h without any upper bound on h. One further exact necessary identity is

    d k0 Q0^2 -(cp+2e)G Q0 Q1 + d k1 Q1^2 = 2cp.

## 2. Allocating both consecutive factors

Put n=m-2, n1=m-1, T=(p+2u)m-4u, L=T-2pl, w=pl+u, U=4w-(p+2u)m, v=p-2u. The scalar is A n n1=l L; thus L>0, d|L, and L is odd. The centered expansion gives

    U^2=p^2 m^2+4E(m-2)((p+1)m-2).
    2l = u-1 (mod p).
    w^2-E = -mp u(u-1) (mod p^(h+2)).

For the last identity, expand the scalar as
2(w^2-E)+m[(p+2)E-(p+2u)w]+p A m^2=0.
Use E=u^2+p u(u-1) mod p^2 and 2l=u-1 mod p, so that the bracket is 2p u(u-1) mod p^2. The m^2 term is zero at the required precision since h>=1. All rational congruences use denominators coprime to p.

Reduction of the scalar modulo n yields n|(p-1)l(l-1); indeed n is odd and p is a unit modulo n. Since gcd(n,p-1)=G, define Q0=gcd(n/G,l), Q1=n/(G Q0). Consecutive l,l-1 are coprime, so Q0|l, Q1|l-1 and gcd(Q0,Q1)=1. Reduction modulo n1 yields n1|(p-1)l(p-2w). With P0=gcd(n1/H,l), P1=n1/(H P0), we get P0|l, P1|p-2w. In particular gcd(P0,P1)|gcd(l,p-2w)|v; P1 is odd. Cross gcds are one because n,n1 are consecutive. All four factors are coprime to p and d. Since Q1|L and P1|L (reduce L modulo n and n1 respectively), we have positive integers

    J=l/(d Q0 P0),  J'=L/(d Q1 P1).

Substituting in A n n1=l L gives J J'=a0 G H/c. Since L is odd, J' is odd.

## 3. The first pair of small norm factors

For eps=0,1 set g_eps=n/Q_eps, j_eps=(l-eps)/Q_eps, and z_eps=g_eps u+p(g_eps eps-2j_eps). Then g_eps w=p j_eps m+z_eps, and d|z_eps. Write K_eps=c z_eps^2-e g_eps^2. Expansion using the congruence for w^2-E gives

    K_eps = -c m p g_eps u (g_eps(u-1)+2j_eps) (mod p^(h+2)),
    2j_eps = g_eps eps-g_eps(u-1)/2 (mod p).

Here g_eps is prime to p. The last bracket is a p-unit since u-1 and u+1 are nonzero modulo p. Thus d^2 p^(h+1)|K_eps. Define the integer k_eps=K_eps/(d^2 p^(h+1)). To see its sign and obtain the product, put B=cp m+2e n, Z=c U. Directly,

    2n z_eps/g_eps=(2eps-1)pm-U,
    B^2-Z^2=4e(e-c)n^2,
    X0=k0 Q0^2=(B+Z)/(2d)=2cp l/d-d a0 n,
    X1=k1 Q1^2=(B-Z)/(2d)=c L/d-d a0 n.

The last two equalities follow by expanding the squares and the centered discriminant. B>0 and B^2>Z^2 imply k0,k1>0. Multiplication and cancellation of Q0^2 Q1^2 give k0 k1=C G^2.

Since p does not divide e(e-c) (reduce e=c u^2 mod p), p is prime to C G H. Reducing X0 modulo p gives X0=2d a0 mod p, proving the character requirement. Modulo 2, z_eps has parity u+eps (g_eps is odd); K_eps therefore has parity a0+c eps. If q|e0, then X0+X1=c p^(h+1)+2d e0 n is a unit modulo q: gcd(e0,c p)=1. So q cannot divide both k factors.

Dividing the linear expressions for X0,X1 by the corresponding Q gives the two coupled linear equations of the theorem. Their right-hand first terms have d-valuations v_d(J) and v_d(J'), respectively; the other terms have valuation at least 1+v_d(a0), strictly greater because J J'=a0 GH/c and GH/c is coprime to d. This gives the d-valuations of k0,k1. Adding X0,X1 gives the stated binary quadratic form.

## 4. The second pair and the cross-square constraint

Define f_i=n1/P_i, i0=l/P0, i1=(p-2w)/P1, z0'=f0 u-p i0, z1'=f1 p+i1. These are divisible by d because z0'=f0 w-p i0 m and z1'=2 f1 w+i1 m. Set

    K0'=c (z0')^2-e f0^2,
    K1'=c (z1')^2-4e f1^2.

The same expansion as in section 3 gives K0'=0 mod p^(h+2), since now 2i0=-f0(u-1) mod p. For K1', the relation to 2 f1 w gives K1'=0 mod p^h. Both are divisible by d^2. Let t0=K0'/(d^2 p^(h+2)), t1=K1'/(d^2 p^h).

Write W=(cp^2-4e)m-4e(p-2). Then

    z0'/f0=-(mv+U)/(4n1),  z1'/f1=(mv-U)/(2n1),
    c v^2=c p^2-4e(p-1),
    c(mv +/- U)^2-16e n1^2=2m(W +/- vZ),
    W^2-v^2 Z^2=16e(e-c)p^2 n1^2,
    Y0=t0 P0^2=(W+vZ)/(8d p^2),
    Y1=t1 P1^2=(W-vZ)/(2d).

W>0 because E<=p^2/(4(p-1)) implies W/c>=(p^2(p-2)/(p-1))(m-1)>0. Thus t0,t1>0, and multiplying Y0,Y1 proves t0 t1=C H^2. Also Y1=8e/d mod p, so chi_p(t1)=chi_p(2cd). Since P1 is odd, f1 is even and i1 is odd. Thus z1' is odd. Moreover v_2(c)<=v_2(H)<=v_2(f1); consequently v_2(t1)=v_2(c). If q|e0, the quantity 4p^2 Y0+Y1=W/d is a unit modulo q, proving the required allocation of e0 primes.

The novel coupling is an exact cross identity. Write a=cA=d^2 a0 and a'=cA'. Then

    B+Z=4cp l-2a n,
    W+vB=2a' T,
    B^2-Z^2=4a a' n^2,
    T(B+Z)-2v a n^2=8cp^2 l^2.

The last identity uses a n n1=c l(T-2pl) and 2p n1-T-vn=0. Multiplying out gives

    (B+Z)(W+vZ)=16c a' p^2 l^2,
    X0 Y0=(c a'/d^2) l^2.

Since a0 a'=C and l=d Q0 P0 J, this yields a0 k0 t0=c C J^2; multiplying the product identities gives its partner. These formulas imply the t1 character automatically from the k0 character.

Finally m-1-l>0 (since d|l and d does not divide m-1) is divisible by P0 and Q1. Set b=(m-1-l)/(P0 Q1)>0. Then H P1=d J Q0+b Q1. Inserting in H times the second coupled equation gives H k1=c J' b, proving the remaining divisibility. This completes the necessary conditions.

## 5. Exact computation and local periodic refinement

The implementation [centered_factor72.py](../sims/centered_factor72.py) enumerates divisors of C G^2 and a0 GH/c, determines the other four variables by the product constraints, and enforces the theorem. No search in rank is used. It also optionally checks the two coupled linear equations modulo each prime q for which q-1 divides a fixed M and all their denominators are units. For each h mod q-1, enumerate all Q0,Q1 residues with product (m-2)/G, excluding the pair (0,0). Recover P0,P1 from the linear equations; require their product to be (m-1)/H and the gcd constraints modulo q. Fermat's theorem makes every test exactly periodic in h. Lifting the masks to the common multiple M proves exclusion at every h when the intersection is empty for every divisor candidate. Primes where division is invalid are skipped, not treated as contradictions.

Local run (Python 3, SymPy exact primality for the tested p<2^64):

    python centered_factor72.py --d 3 5 7 11 13 --zmax 4000

Here a0=1, c ranges through divisors of (d-1)(d-2), z=u/d^2, p=1+c z(d^2 z-1), p>100000, and the previous mod-d^2 rank mask is applied first. Counts below are prime-digit profiles, not distinct primes and not all possible profiles. Single-empty uses only the first pair and its character/prime allocation/parities; coupled-empty includes single-empty.

| d | profiles | prior mask survives | single-empty | coupled-empty | remaining pairs |
|--:|--:|--:|--:|--:|--:|
|3|850|303|36|36|2176|
|5|3691|2559|248|274|26871|
|7|5544|4690|269|269|69638|
|11|7543|6718|314|388|112190|
|13|7396|6498|423|437|122914|
|Total|25024|20768|1290|1404|333789|

Thus 1,404 additional profiles are excluded at every rank by the new finite divisor conditions; 114 require the coupling beyond the first pair alone. For example (p,d,u)=(3293863,5,9075) has a0=c=1, e=9050, e0=362, C=3275738, G=3, H=2: the single test survives, but the complete list is empty. The stronger periodic refinement was run on d=3, z<=1000, M=5040, a0=1, both c=1,2. Of 232 profiles, the prior mask survives in 75, the divisor conditions exclude 9, and the coupled local periods exclude the other 66, at every rank. This is a new certificate for that finite family of profiles, not a bound on primes or z.

[CenteredFactor72.lean](../sims/CenteredFactor72.lean) checks fourteen core polynomial identities in Lean 4.36.0-rc2 (all standard axioms only, no sorryAx). The divisibility and sign arguments are proved above in ordinary arithmetic; the full sieve is not a Lean theorem.

## 6. Effective finiteness of the rank for each fixed profile

There is also a separate, unconditional-in-rank qualitative improvement, using the classical effective S-unit equation theorem. It does NOT prove that the ranks are absent.

Put D'=cp^2+4e(p+1), X=D'm-4e(p+2), and N=16e(e-c)p^2>0. The discriminant identity implies

    X^2-cD' U^2=N.

In K=Q(sqrt(cD'),sqrt(eD')), set alpha=X+U sqrt(cD'), alpha_bar=X-U sqrt(cD'), and beta_+/-=-4e(p+2) +/- 4sqrt(eD'). These algebraic integers satisfy alpha alpha_bar=N, beta_+ beta_-=N. Moreover

    (alpha-beta_+)(alpha-beta_-)=2D' m alpha.

This follows from alpha^2+N=alpha(alpha+alpha_bar) and alpha+alpha_bar=2X. Let S comprise the infinite places and all primes of K above rational divisors of 2 d p D' e(e-c). For m=d p^h, alpha is an S-unit because its product with the integral alpha_bar is N. The two integral factors alpha-beta_+ and alpha-beta_- are S-units because their product is a nonzero S-unit. Their difference beta_--beta_+=-8sqrt(eD') is also an S-unit. Therefore

    x=(alpha-beta_+)/(beta_--beta_+),
    y=(beta_--alpha)/(beta_--beta_+)

are S-units with x+y=1. The effective two-variable S-unit theorem gives an effectively computable finite list for fixed (K,S); see K. Gyory and K. Yu, "Bounds for the solutions of S-unit equations and decomposable form equations", Acta Arithmetica 123 (2006), 9-41, DOI [10.4064/aa123-1-2](https://doi.org/10.4064/aa123-1-2). Each x determines alpha, hence at most one X and U when cD' is nonsquare, as established for this centered discriminant in the earlier scalar analysis. Even if cD' were square, alpha alpha_bar=N determines alpha_bar=N/alpha and X=(alpha+alpha_bar)/2. Hence one obtains m=(X+4e(p+2))/D' and checks whether it is d times a positive power of p and whether the original l equation holds. This proves effective finiteness of possible ranks for every fixed prime-digit profile, with no modular-cover hypothesis. It is not a practical explicit uniform bound, and no claim is made that the general S-unit method is new in Diophantine analysis.

## 7. Remaining obligation

The centered scalar still has unbounded p,d,a0 and rank. The rank-free divisor constraints and the S-unit reduction substantially narrow the obligation, but there is no proof here that all profiles have empty candidate lists, nor a uniform effective bound on the profiles. The original two-point-deletion design problem remains open. Independent review, literature priority and a full verified resolution remain outstanding.
