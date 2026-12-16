# Rational-first mixed-prime-power bicirculants with primitive-only first support

Agent 40, 9 December 2026; issue #4375 (mixed prime-power lane). **Author-level partial theorem, not an unrestricted solution of Liu Conjecture 1.2.** Independent mathematical review and scoped priority remain pending.

## Theorem and exact scope

Let n=p^a q^b with p<q distinct odd primes and a,b>=1. Let X be a connected regular simple graph with a cyclic automorphism with two orbits of size n. Write R,S for its symmetric within-layer difference sets (excluding zero) and T for its directed cross-layer difference set. Suppose X has the full Q-polynomial filtration F_i=V_0+...+V_i, 0<=i<=d, where F_i is the span of pointwise monomials of degree at most i in the first nonconstant adjacency eigenspace V_1. Assume its first eigenvalue theta is rational, and that **no nonzero nonunit frequency contributes to V_1**. (The zero-frequency layer-sign vector may or may not be first.) Then R=S or d<=2. In particular X satisfies Liu's equitable-partition conclusion.

This settles primitive-only rational-first support at every mixed odd two-prime-power layer size, including p=3 and arbitrary exponents. A91 already settles all support patterns when a=b=1 (rational-semiprime-bicirculants-agent91.md). The new proof covers a+b>2; it leaves nonunit first contributions open. It uses no condition on T, its size, or its Fourier zeros.

## 1. Filtration and the deficient frequencies

Use the Fourier block notation of A8/A91:
    H_j = [[r_j,t_j],[conj(t_j),s_j]]
on W_j, the two layer-coordinate vectors times the character at j in Z/nZ. Write r=|R|=|S|, t=|T|, k=r+t, b_0=r-t. At zero frequency constants have eigenvalue k and h=(1,-1) has eigenvalue b_0. Put C=1_R+1_S (values 0,1,2), D=1_R-1_S (values -1,0,1), and L_j=r_j+s_j, Delta_j=r_j-s_j, their Fourier transforms. We have C(0)=D(0)=0, Delta_0=0, C(-x)=C(x), D(-x)=D(x).

All adjacency eigenvalues are integers: V_1 has a rational basis; monomial spans and their successive orthogonal differences have rational bases, so each eigenvalue is rational and algebraically integral. Cyclotomic Galois substitutions preserve the unordered block spectrum and cross-coefficient vanishing on each additive-order class. In particular L_j is unit-invariant, and Fourier inversion makes C unit-invariant too. Use complexified spaces in the argument.

Suppose R!=S and d>=3; write eta for the grade-two eigenvalue. Every pure-frequency vector with equal coordinate moduli is called balanced. If all first pure-frequency vectors were balanced, so would be each of their monomials. At each nonscalar block the earliest occupied filtration space is a one-dimensional eigenline containing a nonzero monomial (frequency projection preserves the monomial spanning set). A balanced eigenline forces equal diagonals, as does a scalar block. Indeed a nonscalar Hermitian block with a both-coordinate eigenline (1,z) for lambda and other eigenvalue mu has
    Delta_j=(lambda-mu)(1-|z|^2)/(1+|z|^2).
Thus Fourier inversion would give R=S. An imbalanced first vector multiplied by its conjugate instead gives h in F_2 after subtracting the constant component. Consequently W_0 is full in F_2.

Let U be the unit frequencies. By endpoint separation on each layer and the support hypothesis, each layer has a primitive first contribution; otherwise all first functions and their polynomials restrict to constants on that layer. If t_j=0 on U, rationality and Galois transitivity imply that each coordinate line is first everywhere on U. Every frequency is a sum of two units (choose residues independently modulo p and q, avoiding at most two values at each prime). Products then fill every W_j in F_2, contradiction.

So each primitive block has a both-coordinate first eigenline (1,z_j), z_j!=0, with z_(-j)=conj(z_j). If eta is absent on U, F_2 contains only that line there. Squaring gives z_(2j)=z_j^2, so the finite doubling cycles imply |z_j|=1 everywhere on U. All possible first vectors at zero are balanced, and there are no other first frequencies, contradicting R!=S. Thus every primitive block has distinct eigenvalues theta,eta and is full in F_2. Every other frequency is a sum of two units, so F_2 contains a both-coordinate vector there. Moreover F_3 is the whole space: for any j=i+l with i,l units, multiply the first both-coordinate vector at i by the two independent F_2 vectors at l. This coordinatewise product map is invertible. Therefore d=3; denote grade three by xi.

For each nonzero nonunit frequency F_2 has either dimension two or one. In the first case its block must be scalar eta (no theta by hypothesis); in the second case the eigenvalues are eta,xi and the eta eigenline has both coordinates nonzero. Let M be the latter deficient frequencies. M is nonempty, unit-invariant, contains no zero or units, and every m in M has normalized eta eigenline (1,w_m). Pure-frequency products give
    z_i z_(m-i)=w_m    whenever i,m-i in U.             (1)
In logarithmic moduli f(i)=log|z_i|, g(m)=log|w_m|, and using f(-i)=f(i), this yields
    f(i)+f(i+m)=g(m)    whenever i,i+m in U.            (2)

## 2. A two-level Fourier obstruction for two distinct odd primes

**Lemma.** There is no nonzero even ternary function D:Z/nZ->{-1,0,1}, D(0)=0, with Delta_0=0 and Fourier transform equal to a constant delta!=0 on U, a constant d_*!=0 on a nonempty unit-invariant subset M of the nonzero nonunits, and zero elsewhere.

Both constants are rational integers by cyclotomic invariance and algebraic integrality. Replacing D by -D if necessary, take d_*>0. Set N=|U|=phi(n), M_P=number of frequencies in M divisible by p, M_Q similarly for q, M_PQ for both. D(0)=0 gives delta*N+d_*|M|=0. Unit invariance of Delta makes D itself constant on each additive-order class. Let u,v,w be its values on elements of order p,q,pq, respectively.

The average of a character at order-p spatial points is 1 if p divides its frequency, otherwise -1/(p-1); similarly at q, and at pq the two averages multiply by CRT. Inverting and cancelling delta*N=-d_*|M| gives
    u=d_* p M_P/[n(p-1)],
    v=d_* q M_Q/[n(q-1)],
    w=d_*[pq M_PQ-p M_P-q M_Q]/[n(p-1)(q-1)].           (3)

Hence u,v in {0,1}. They cannot both vanish, since each m in M is a nonunit. If exactly one is zero, M_PQ=0 and w equals -1/(p-1) or -1/(q-1), impossible for a ternary digit. Thus u=v=1. Since 0<=M_PQ<=M_P and p,q are distinct odd primes,
    -(p+q-2)/[(p-1)(q-1)] <= w <= 1-1/(p-1),
whose two endpoints lie strictly between -1 and 1 (the smallest pair is 3,5). So w=0. Equations (3) then give
    d_* (M_P-M_PQ) = n (p-2)(q-1)/(pq),
    d_* (M_Q-M_PQ) = n (q-2)(p-1)/(pq).
The first count is a multiple of phi(q^b), the second a multiple of phi(p^a): M is a union of additive-order classes and these count precisely those with q-part primitive, p-part nonprimitive, and vice versa. Write the counts as phi(q^b)A and phi(p^a)B with A,B positive integers. Therefore
    d_* A=(p-2)p^(a-1),    d_* B=(q-2)q^(b-1).         (4)
The first equality implies gcd(d_*,q)=1, as q>p. The second implies d_* divides q-2. But v=1 and M_Q<=n/q give d_*>=q-1, contradiction. This proves the lemma.

## 3. A deficient frequency forces constant primitive moduli except for a prime-three motion

If some m in M is divisible by both primes, all shifts by m preserve U; their cycles have odd lengths. Equation (2) forces f constant g(m)/2 on each cycle, with the same value globally.

Otherwise choose m in M divisible by exactly one prime. Suppose the other prime l is at least 5. On each additive m-cycle, the residue mod l traverses F_l; the unit positions occur in runs of l-1 consecutive terms between holes. The other prime residue is fixed and nonzero for any cycle meeting U. Within each run, (2) gives f_i+f_(i+1)=g(m) and f_i+f_(i+2)=g(2m), since 2m is in the same deficient class. The run has at least four terms; the first equations force alternating values, the second on the first and second pairs of distance two forces these alternating values equal. All unit positions are covered by such runs, so f=g(m)/2 globally.

In either case let c>0 be the common |z_i|. Since all first vectors would otherwise be balanced, c!=1. Equation (1) gives |w_m|=c^2 for every m in M. The gap formula now makes
    Delta_i=(theta-eta)(1-c^2)/(1+c^2) on U,
    Delta_m=(eta-xi)(1-c^4)/(1+c^4) on M,
both nonzero constants; all other blocks have equal diagonals. The lemma in section 2 contradicts this. This covers p>=5 and also p=3 whenever any deficient frequency is divisible by 3.

## 4. The remaining prime-three case

Write n=3^a q^b, q>=5, and suppose every m in M is a 3-unit divisible by q. Every nonzero frequency divisible by 3 is therefore scalar eta, so Delta and t vanish there and L=2eta there. Let H be the unique spatial subgroup of order three. The Fourier transform of the sum of C (respectively D) on each H-coset is the restriction to annihilator frequencies divisible by 3. Thus D sums to zero on every coset, and C has the constant coset sum
    K=(2r-2eta)/(n/3)
off the zero coset H; its sum on H equals K+2eta. K is an even integer since the numerator is even and n/3 odd.

### 4.1. a>=2

Some nonzero coset contains a spatial 3-component of order at least 9. Adding H leaves its additive-order class fixed; all three entries of C on it are equal. Hence K is a multiple of three as well as even, and in [0,6]; K=0 or 6. Every nonzero coset therefore has only C=0 or only C=2, so D vanishes there. On H, D(0)=0, D is even, and its sum is zero, hence the two remaining equal digits are zero. This contradicts R!=S.

### 4.2. a=1, b>=2

By CRT write spatial points (x,y) in Z/3Z x Z/q^b Z. On every H-coset,
    D(0,y)+D(1,y)+D(-1,y)=0.
The latter two digits have identical parity because D=C mod 2 and C is invariant on additive-order classes. Thus D(0,y) is an even ternary digit, hence zero.

For every m in M, valid i in equation (1) form exactly the primitive frequencies whose 3-residue is -m mod 3; m is q-divisible, so no additional q-residue constraint exists. The map i->m-i permutes that set. Conjugation identifies the two primitive 3-residue sets and preserves f, so their mean is the same number mu, independent of m. Averaging (1) in logarithms gives g(m)=2mu for every m in M. Thus Delta_m is a common constant d_* (possibly zero) by the gap formula.

Sum D over the spatial elements of order q; it is zero because all have x=0. Inverting, with the order-q character sum equal to -1 on U and q-1 on M, and using sum_j Delta_j=0, gives
    0=(q*d_*|M|)/n.
Thus d_*=0, so Delta is supported only on U.

Let H_q be the unique spatial subgroup of order q. Its coset sums of D also vanish because Delta has no frequencies divisible by q. On any coset whose q-component has order at least q^2, all q entries of C lie in the same additive-order class, hence D has one parity across this odd-sized coset. If C is even the digits all vanish; if C is odd the q digits are all +/-1 and cannot sum to zero. Therefore D vanishes there. On cosets with q-component in H_q, all q-1 nonzero q-components have the same parity, so the digit at q-component zero must be even and hence zero. Combining with D(0,y)=0, the nonzero D is supported on elements of exact order 3q. Since C is constant on that class and D=C mod 2, its value there must be 1.

For l=0,...,b denote by h_(i,l) the value of C on spatial 3-part of order 3^i and q-part of order q^l (i=0,1). We have h_(0,0)=0, h_(1,1)=1. Every y!=0 gives h_(0,l)+2h_(1,l)=K. Since D(0,y)=0, h_(0,l) is even; at l=1 this implies K=2 or 4. Fourier at any nonzero 3-zero frequency equals
    2eta=2h_(1,0)-K.
On the 3-unit frequencies the q-transform is that of h_(0,l)-h_(1,l), by the character sum over the two nonzero 3-residues. Write a_l=h_(0,l)-h_(1,l)=K-3h_(1,l) for l>=1. At q-valuation v=0,...,b-1, the trace is
    L_v=-h_(1,0)+sum_(l<=v) a_l phi(q^l)-q^v a_(v+1),
and at v=b (q-frequency zero) it is
    L_b=-h_(1,0)+sum_(l<=b) a_l phi(q^l).
These identities follow by summing the geometric series on each q-order class. In particular
    theta-eta=L_0-2eta=3(1-h_(1,0)).
As theta!=eta, its absolute value is 3. For every v>=1, L_v congruent L_0 mod q (the contribution of l=1 is (q-1)a_1, and all later terms divisible by q). Thus no such L_v can equal 2eta. Each of these blocks is deficient with trace eta+xi; all the L_v for v>=1 coincide. Since b>=2,
    0=L_b-L_(b-1)=q^b a_b.
But a_b=K-3h_(1,b) is nonzero for K=2 or 4, contradiction.

When a=b=1, the full semiprime theorem of A91 applies; this manuscript does not repeat that proof. All mixed-power cases of the stated support theorem are now exhausted.

## 5. Conclusion, reproducibility, and next frontier

If R=S, the layers and the orbit pairs of the automorphism (x,0)<->(-x,1) are equitable and intersect crosswise in singletons. Symmetry of R,S preserves within-layer differences; exchanging and negating preserves each directed cross difference. If d<=2, connected regularity gives J in the adjacency algebra and the latter is span{I,A,J} (or its complete-graph subspace), which is entrywise closed. This proves the theorem.

The discrete companion Lean file ../sims/PrimitiveOnlyBicirculant40.lean passes Lean 4.36.0-rc2 with warningAsError=true; five declarations check the mixed divisibility contradiction, strict ternary cross digit, prime-three fiber parity, arbitrary odd ternary fiber, and terminal trace contradiction. Axiom reports use only propext and Quot.sound. The Fourier, graph, and filtration bridges are the analytic proof above, not fully Lean formalized.

This is a new bounded contribution to #4375, not a claim of the original conjecture or a solution-count increment. A91's semiprime and irrational-first and A8's prime-power manuscripts supply the prior setting; the source question is Ivy Liu, arXiv:2611.35480v1, Conjecture 1.2. The remaining two-prime-power frontier requires at least one nonzero nonunit first frequency. The two-level signed Fourier obstruction (section 2) is independent of the graph and may be useful for other support configurations. No independent review or external novelty verdict is asserted.
