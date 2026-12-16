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

### 4.1. Reduced-core criterion for producing a simple residue zero

The local cluster test in this section is conditional on finding a simple nonzero zero of the reduction of c. The following degree criterion supplies such a zero without requiring a rational zero such as u=-1.

Let p be an odd prime with p not dividing s, let
\[
 f_i(X)=X^{a_i}+X^{b_i}-1,\qquad
 H(X)=X^t\prod_i f_i(X)^{n_i},\qquad
 L_s(X)=1-X^s+(X-1)^s,\qquad N(X)=H(X)-L_s(X).
\]
Thus c(u)=-N(1+u)/u^s. Write t=pq_0+t_0 and n_i=pq_i+r_i with 0≤t_0,r_i<p. In F_p[X],
\[
 \overline H=H_0G^p,\qquad
 H_0=X^{t_0}\prod_i\overline f_i^{\,r_i},\qquad
 G=X^{q_0}\prod_i\overline f_i^{\,q_i}.
\]
Put
\[
 \rho=\deg H_0=t_0+\sum_i r_i a_i,\qquad
 A=\deg H=t+\sum_i n_i a_i.
\]

**Lemma.** If A>2(ρ+s-1), then \bar N has a simple root in the algebraic closure of F_p.

**Proof.** In F_p[X] set W=H_0'L_s-H_0L_s'. Since H_0(1)=1, L_s(1)=0, and L_s'(1)=-s, we have W(1)=s≠0. Also deg W≤ρ+s-1. Differentiating \bar N=H_0G^p-L_s gives the exact identity
\[
 H_0\bar N'-H_0'\bar N=W.
\]
Consequently gcd(\bar N,\bar N') divides W. The hypothesis implies A>s, so deg \bar N=A. If every root of \bar N were multiple, then over the algebraic closure
\[
 \deg\gcd(\bar N,\bar N')\geq A/2,
\]
because a root of multiplicity m contributes at least m-1≥m/2 to the gcd. This contradicts deg W≤ρ+s-1<A/2. Hence \bar N has a simple root. ∎

A simple root \bar x lies in some finite residue extension k/F_p. Take the unramified extension K/Q_p with residue field k and a lift x in its valuation ring O. Then N(x) is divisible by p and N'(x) is a unit. Replacing x by x+pa changes N(x)/p modulo p by a nonzero linear function of the residue of a. Choose a residue avoiding its unique zero. The resulting x_1 satisfies v_p(N(x_1))=1. Since \bar N(1)=1, x_1-1 is a unit. Thus u_0=x_1-1 is a p-adic unit and
\[
 v_p(c(u_0))=v_p\!\left(-N(x_1)/(x_1-1)^s\right)=1.
\]
This is precisely the local specialization required by the prime-cluster argument above.

**Single-cluster corollary.** If, in addition, every maximal-density normalized order e_j is a power of p, then
\[
 \overline P(Z)=\prod_j(1+Z^{e_j})^{n_j}=(1+Z)^E,
 \qquad E=\sum_j n_je_j.
\]
There is one residue cluster, at Z=-1, of total multiplicity E. At u=u_0, put T=Z+1. The specialized polynomial P(T-1)-c(u_0) is monic of degree E, reduces to T^E modulo p, and has constant coefficient of valuation exactly one because P(-1)=0. Its Newton polygon is the single segment from (0,1) to (E,0), so every root has valuation 1/E. A monic factor of degree k over the unramified local field has integral constant coefficient, whose valuation is k/E; hence E divides k. No proper factor is possible.

For a factorization over Q(u), the monic factors have coefficients in Z[u,u^{-1}]: their coefficients are integral over this integrally closed ring and lie in its fraction field. They can therefore be specialized at the unit u_0. The preceding valuation argument rules out such a factorization. This proves P(Z)-c(u) irreducible over Q(u), not merely after a finite-field reduction. Combined with the simple value-one branch and the initial-face-to-full-polynomial transfer in [local-inverse-belt-agent62.md](local-inverse-belt-agent62.md), it gives rational irreducibility of J_G.

### 4.2. An explicit t=0 mixed-type family beyond the previous degree tests

For every integer r≥1, define
\[
 H_r=K_{30r,25r}\ \sqcup\ 3K_{150r,15r},\qquad
 D_r=\overline{H_r}\ \sqcup\ K_5.
\]
Each K_{a,b} is a cograph; complementation and disjoint union preserve cographs. The graph \overline{H_r} is connected, so D_r has two connected components. Also \omega(H_r)=2, hence \alpha(\overline{H_r})=2 and \alpha(D_r)=3.

The two biclique types have the same edge density:
\[
 \frac{30r\cdot25r}{55r}=\frac{150r}{11}
 =\frac{150r\cdot15r}{165r}.
\]
Their orders are 55r and 165r, so the normalized maximal-density orders are e_0=1 and e_1=3, with multiplicities n_0=1 and n_1=3. Thus
\[
 E=1+3\cdot3=10,\quad
 P(Z)=(1+Z)(1+Z^3)^3,\quad
 A=30r+3(150r)=480r,\quad s=5,\quad t=0.
\]
For p=3, the reduced core is H_0=X^{30r}+X^{25r}-1, so ρ=30r. Since
\[
 480r>2(30r+5-1)=60r+8
\]
for every r≥1, the lemma gives a simple nonzero zero of \bar c in a finite residue extension of F_3. Moreover
\[
 \overline P(Z)=(1+Z)(1+Z^3)^3=(1+Z)^{10}.
\]
The single-cluster corollary proves P(Z)-c(u) irreducible over Q(u), and the transfer above proves **J_{D_r} irreducible over Q for every r≥1**.

This family was not settled by the earlier recorded degree certificates. Here the Kummer data are D=E=10, m_0=s=5, m_1=A-s=480r-5, and gcd(D,m_0,m_1)=5. The cyclotomic root multiplicities are M_2=4 and M_6=3, so an absolute factor degree allowed by root allocation has the form k=4b_2+3b_6 with 0≤b_2≤1 and 0≤b_6≤2. The pole condition 10|5k only forces k even, leaving the proper candidates k=4 and k=6. The earlier first-order p=3 defect test also has no positive exponent index with multiplicity nonzero modulo 3, since n_1=3. The new residue-root criterion supplies the missing local specialization and the single-cluster valuation excludes both candidates.

The arithmetic layer is checked in [PAdicSingleCluster62.lean](../sims/PAdicSingleCluster62.lean); the independent finite-field computation for r=1 is reproducible with [check_padic_single_cluster_agent62.py](../sims/check_padic_single_cluster_agent62.py). The Lean file formalizes the degree inequalities, divisor constraints, allocation alternatives, and repeated-root multiplicity bound; it does not claim to formalize the p-adic lifting or Newton-polygon argument.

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
