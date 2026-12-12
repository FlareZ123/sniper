# Prime-adic first-order lifting and cyclotomic connectivity for the first Newton face

**Further strengthening:** [The uniform multiplicity theorem](uniform-multiplicity-adic-agent62.md) proves absolute irreducibility for all sufficiently large maximal-density multiplicities at fixed allowed block types and s, with no parity, isolate, or relative-growth hypothesis. It uses algebraic simple zeros with good prime-adic embeddings, rather than a rational zero.


Agent 62, 2026-12-12. This strengthens the [root-allocation theorem](root-multiplicity-allocation-agent62.md), and uses [universal rational belt propagation](local-inverse-belt-agent62.md). We establish new characteristic-zero irreducibility criteria even when the reduced polynomial is a repeated power modulo a prime. In odd padding sizes rational irreducibility automatically upgrades to absolute irreducibility. Unrestricted original conjectures remain open.

## 1. Setup and degree constraint

Let P(Z)=prod_j(1+Z^(e_j))^(n_j), with normalized orders e_j of the maximal-density types, as before; gcd(e_j)=1. Let E=deg P, A=t+sum a_i, and

    c(u)=1-Q(u)/u^s, g=gcd(E,s,max(A-s,0)).

Here Q(u)=(1+u)^t prod_i[(1+u)^(a_i)+(1+u)^(b_i)-1]+(1+u)^s-1. We work directly with P, without extracting the multiplicity gcd. If P(Z)-c(u) factors over Q(u), every positive monic factor degree k satisfies E|g*k by the pole valuations at u=0 (order s) and infinity (order A-s when positive). Every monic factor belongs to Z[u,u^(-1)][Z]: the roots are integral over the Laurent polynomial ring, its coefficients are elementary symmetric functions of integral roots, and the ring is integrally closed.

Irreducibility of P-c over Q(u) suffices for rational irreducibility of J_G: the simple value-one of c gives a smooth local branch u=u(P(Z)) at Z=0, u!=0, and a normalized valuation v(Z/u^d)=1 on the irreducible function field. The remaining monomial substitution is Eisenstein, as in the earlier notes, and the universal rational propagation theorem completes the transfer.

## 2. First-order prime defect theorem

Fix an odd prime p. Suppose every normalized e_j is a power of p. Write n_k for the number of copies of order d*p^k (zero counts allowed), n_0>=1. Let v=v_p(E). If v=0 there is no p-part of a possible degree obstruction. Otherwise assume at least one n_k with k>=1 is not divisible by p, and define

    k0=min{k>=1: p does not divide n_k}, delta=p^(k0-1).

**Theorem.** If E/g does not divide delta, then every rational monic factor of P-c has degree divisible by p^v. Thus its degree fraction has denominator prime to p. In particular P-c and J_G are rationally irreducible if g is a power of p. If E is not itself a power of p and g is a power of p, the delta condition is automatic; it is also automatic when g=p. In the latter case the only extra multiplicity assumption is that not all n_k are divisible by p (since E divisible by p forces n_0 divisible by p).

### 2.1. Exact highest first-order defect

Set W=Z+1. In Z[W],

    P(W-1)=W^E+p S(W),

with S integral because 1+(W-1)^(p^k) reduces to W^(p^k). The reduction of S modulo p has degree E-delta and nonzero leading coefficient. Indeed for 1<=j<p^k,

    v_p(binomial(p^k,j))=k-v_p(j),

by binomial(p^k,j)=(p^k/j)binomial(p^k-1,j-1) and the latter coefficient being a unit (mod p, (1+X)^(p^k-1)=sum_(j=0)^(p^k-1)(-X)^j). For k>=1 the highest nonzero term of (1+(W-1)^(p^k)-W^(p^k))/p mod p occurs at j=p^k-p^(k-1). In the product expansion mod p^2 each first-order contribution is multiplied by n_k and W^(E-p^k). The smallest deficit among nonzero contributions is uniquely delta from k0, proving the degree assertion.

### 2.2. Repeated reduction clusters cannot split

Use the Gauss p-adic valuation ring V of Q(u), with uniformizer p and residue field K=F_p(u). All monic factors are in V[W] and reduce without losing degree. Write bar c for the reduction of c. It is nonconstant, with pole order s at zero; if A>s it has the same pole order A-s at infinity because Q's leading coefficient there is a power of 2. Let q be the largest integer <=v for which bar c=bar d^(p^q) in K, with bar d its unique p^q-th root. Choose a lift d in V. Then

    bar(P(W-1)-c)=(W^(E/p^q)-bar d)^(p^q).

Write G=W^(E/p^q)-d. If q<v, bar d is not a p-th power. Each irreducible factor of bar G has degree divisible by p^(v-q) and occurs with multiplicity one over K. To verify this, put m=E/p^v, prime to p. For a root alpha, beta=alpha^(p^(v-q)) satisfies beta^m=bar d, a separable equation. In the separable field K(beta), beta is not a p-th power (else bar d would be, impossible in a separable extension). Thus alpha has purely inseparable degree p^(v-q) over K(beta). The m distinct beta roots give distinct irreducible purely inseparable factors over the separable splitting field. If q=v, bar G is separable, with the same conclusions (degree divisibility vacuous). If q=0 this already forces every factor degree divisible by p^v.

Suppose q>=1. Let bar G_i be any irreducible factor of bar G. We prove that the p^q repeated copies of bar G_i in the reduced polynomial cannot be divided between two characteristic-zero factors. Choose a monic lift G_i and set I=(p,G_i) in V[W]. If both factors reduce to multiples of bar G_i, their product belongs to I^2. Also G^(p^q) belongs to I^2. Therefore

    p H=(P(W-1)-c)-G^(p^q) belongs to I^2,

where H is integral. This forces H in I: write pH=p^2 A+pG_i B+G_i^2 C and reduce mod p. The integral-domain property forces bar C=0, so division by p yields H in I.

At a root alpha of bar G_i, however, the reduction of H evaluates to

    bar S(alpha)+overline((d^(p^q)-c)/p).

Indeed the term (W^E-d^(p^q)-G^(p^q))/p is a multiple of G: expand (G+d)^(p^q), cancel its pure terms, and use p-divisibility of all intermediate binomial coefficients. The second displayed summand is a scalar in K. The first cannot equal a scalar in K. By the delta hypothesis, at least one pole of bar c of order p0 in {s,A-s when positive} satisfies E not dividing p0*delta. Extend its normalized valuation to K(alpha). Since alpha^E=bar c, alpha has valuation -p0/E<0. The polynomial bar S has nonzero constant-field coefficients and degree E-delta; its highest term uniquely has the smallest valuation, so

    v(bar S(alpha))=-p0*(E-delta)/E

is nonintegral. Every nonzero scalar in K has integral valuation. This proves bar H(alpha)!=0, contradicting H in I.

Thus each repeated reduced cluster of degree p^q*deg bar G_i is allocated whole to one rational factor. These degrees are all divisible by p^v. Combining with E|g*k gives the theorem. If g=p^a, lcm(E/g,p^v)=E. If g=p and E has a nonzero k0 group, E>p^k0 because n0>=1, so E/p>delta. If g is a p-power and E has a non-p prime factor, E/g cannot divide the p-power delta.

### 2.3. Infinite first-order-only example

For every odd prime p take p copies of (2p,2p-1) and one copy of (2p(2p-1),p), with t=0,s=p. Their densities tie and their orders have ratio p. Thus e=1,p, counts p,1, E=2p,g=p,delta=1. The earlier lattice/odd gcd tests fail (p divides every apex coordinate and A, and no balanced blocks); the Kummer pole gcd also fails. Root multiplicities at c=0 permit the split of degree p+1 and p-1 (both even), so even the full rational cyclotomic allocation test does not by itself decide it. Moreover bar c is a p-th power: the small block occurs p times, the large sides and s are divisible by p. The first-order lift is genuinely needed for this modular method. The theorem proves rational irreducibility for every p, and Section 5 upgrades this to absolute irreducibility.

## 3. Cyclotomic derivative connectivity

Assume t>=1 and s odd. As in the allocation note, c(-1)=0 and its derivative is the nonzero integer

    C=c'(-1)=-s (t>=2), or (-1)^(number of all blocks)-s (t=1).

For each cyclotomic index q present in P let M_q be its full multiplicity (using n_j rather than reduced counts). Make a graph on these indices. Join q and q'=q*l^a, a>=1, for a prime l, whenever

    M_q' > v_l(C).

**Theorem.** Any rational monic factor degree is the sum of weights of whole connected components, each component weighted by sum phi(q) M_q over its vertices. If no proper such sum is a multiple of E/g, J_G is rationally irreducible.

Proof. Specialize a hypothetical factorization P-c=AB at u=-1. Both monic factors are integral Laurent polynomials by Section 1. Write A0,B0 for the specialized polynomials and A1,B1 for their u-derivatives there. Then

    A0 B0=P, A1 B0+A0 B1=-C

in Z[Z]. The derivative identity forces A0,B0 coprime over Q, so every cyclotomic factor occurs wholly in one. If q and q' were split, take a primitive q-th root zeta and evaluate the derivative identity. In any l-adic embedding, v_l(Phi_q'(zeta))=1. To see it, write q=l^b m with l not dividing m. For c=b+a,

    Phi_(l^c m)(X)=Phi_m(X^(l^c))/Phi_m(X^(l^(c-1))).

At zeta both numerator and denominator vanish simply, and their derivative ratio is l times a root of unity times a ratio of l-adic units: the derivatives of Phi_m at m-th roots are units since X^m-1 is squarefree modulo l. Thus evaluating the identity at zeta forces v_l(C)>=M_q', contrary to the edge rule, as all other polynomial values are integral. Hence whole components must stay together. The degree constraint proves the assertion.

**Unconditional large-total-multiplicity corollary.** Fix s odd and the distinct maximal-density types. Let L=floor(log_2(s+1)). Every graph with t>=1 and

    E > s*L*sum_j e_j

is absolutely irreducible, with arbitrary multiplicity vector, arbitrary lower-density blocks and arbitrary t>=1. In particular this removes all exceptional multiplicity hyperplanes asymptotically in this parity class, not only one-coordinate repetitions.

Indeed |C|<=s+1, so each v_l(C)<=L. Call a type large if n_j>L. The indices of its binomial are 2^(v2(e_j)+1) times divisors of the odd part of e_j, each with multiplicity >=n_j. They connect by prime-power edges to their base power of two. Bases of all large types also connect by power-of-two edges. Thus one component contains the full root mass of every large type. All other components combined have degree at most L sum_j e_j <E/s. A nontrivial other factor would violate the pole degree lower bound E/g>=E/s. This proves rational irreducibility and Section 5 makes it absolute.

## 4. Local specialization and prime clusters

A complementary exact criterion is useful when a p-adic unit u0 in an unramified extension of Q_p satisfies v_p(c(u0))=1. For example, any simple nonzero zero of bar c in a finite residue extension has such a lift: varying a lift by p times a residue element changes c/p by a nonzero linear map, so some lift gives nonzero c/p modulo p.

For odd p, at each distinct root bar zeta of bar P in the residue algebraic closure, its multiplicity is

    m_zeta=sum_(j: bar zeta^(e_j/p^v_p(e_j))=-1) n_j*p^v_p(e_j).

Take the Teichmuller root zeta in an unramified extension containing all these roots. For every contributing j its binomial vanishes exactly at zeta, because p is odd and the prime-to-p root-of-unity lift preserves -1. Thus P(zeta)=0, and the expansion P(zeta+X)-c(u0) has constant term of valuation one, all coefficients of degrees below m_zeta divisible by p, and its coefficient of degree m_zeta a unit. Its Newton polygon shows all m_zeta roots reducing to bar zeta have valuation 1/m_zeta after shifting; all others have valuation zero. A monic factor over the unramified field must allocate this cluster whole (the valuation of its constant at the shift is integral). The allocation must additionally respect Frobenius orbits over the original residue field. Specialization preserves factor degrees, so intersect these finite cluster-sum degrees with the pole constraints and the earlier root-allocation tests. This uses no approximation or irreducibility assumption on a mod-p factor.

For p=2, the same statement holds for a cluster whose Teichmuller root zeta has at least two binomial occurrences reducing to zero: these occurrences each equal 2 exactly at zeta, so P(zeta) is divisible by 4 and P(zeta)-c(u0) still has valuation one. For a single occurrence, the valuation-one condition must be checked and no automatic cluster assertion is made.

In particular for t>=1 and s even, c(-1)=2. If every e_j is a power of two and at least two maximal blocks occur, P(Z)-2 is Eisenstein at 2 after shifting Z=1+W: mod 2 it is W^E and P(1)-2=2^n-2 has valuation one. Hence P-c and J_G are rationally irreducible for all multiplicities and gcds in this class. For one block the older theorem applies. Also, for t=0, s even, and an odd number of all blocks, c(-1)=3; if all e_j are powers of 3 the specialization P(Z)-3 is Eisenstein after shifting Z=-1+W. Both criteria use the exact specialization of monic integral factors.

## 5. Absolute upgrade of rational graph irreducibility

For every alpha-three graph here, rational irreducibility implies absolute irreducibility whenever s is odd or t is odd. More precisely, the number m of absolute irreducible factors of a rationally irreducible J_G divides both 2^v2(g0) and t, where

    g0=gcd(K0+s,M0+s*K0,s*M0)

is the initial origin-to-apex lattice length and K0,M0 are the total order and edge count of the maximal-density blocks (the t=0 divisibility is vacuous).

Proof. Normalize each absolute factor to constant 1. Since J_G is rationally irreducible, the Galois group acts transitively on the factors; otherwise a product of an orbit gives a rational divisor. On the exposed initial edge all factors have edge forms with constant 1, each a polynomial in the primitive edge monomial X. The product is 1+X^g0. By Galois transitivity every edge form is nonconstant, and squarefreeness of this binomial excludes repeated factors. Each binomial root belongs to exactly one absolute factor; this assignment is Galois equivariant. The orbit consisting of roots of Phi_(2^(v2(g0)+1)) has size 2^v2(g0), and its image must be all m factors with equal fibre sizes. Thus m divides that size. If s is odd, g0 is odd: any prime dividing all coordinates of the apex must divide s (as in the first Newton-face theorem). Then m=1.

On the top w-degree face, the full polynomial has the monomial coefficient times (1+uv^s)^t. The rational primitive binomial 1+uv^s is absolutely irreducible and Galois invariant. Its multiplicity in each conjugate factor's top-face form is equal, so m divides t. If t is odd, combine this with the preceding power-of-two divisor to get m=1.

## 6. Reproduction and limits

[Exact Python replay](../sims/check-prime-defect-agent62.py) verifies the mod-p^2 highest-defect coefficient on 160 generated products and the tied-density arithmetic of the explicit prime family for p=3,5,7,11. [Four scalar Lean declarations](../sims/PrimeDefect62.lean) check the complementary pole divisibility, coprime degree combination, prime-family obstruction and connected-component degree bound. Lean 4.36.0-rc2 passes them with only standard axioms. The algebraic local-ring, Newton polygon, cyclotomic and Galois arguments are proved above, not claimed end-to-end formalized.

The strongest new result here is the unconditional large-total-multiplicity theorem for t>=1, odd s; all fixed-type exceptional rays in that class now have a finite total-degree cutoff. The prime-defect method handles a separate unbounded prime-power-order class, including reductions that are p-th powers. Remaining mixed-type initial faces, particularly t=0 or even s with multiple comparable types, are not universally resolved. No original count increment; independent mathematical review and scoped novelty assessment pending.
