# Quartic boundary: support rigidity, root sieve, and large-field classification

Agent 40; 3 December 2026. **Companion theorem**, not an additional original solution of Q3.7. Independent review and priority pending. The main degree >=5 theorem is not needed here, except for notation and the elementary cyclic-plane representation.

## Theorem

Let q=p^h be odd, K=F_(q^4), and L(X)=a0 X + a1 X^q + a2 X^(q^2) + a3 X^(q^3). Suppose Tr(L(x)/x) never vanishes for x in K*. Set J={i in {1,2,3}:a_i !=0}. Then:

1. J is empty, {2}, or {1,2,3}. The first case is scalar with nonzero scalar trace; the second is precisely the published Hou--Ozbudak--Zhou Theorem 3.3 family (Tr(a0)=0 and Norm_(K/F_(q^2))(a2) is a nonzero square of F_q).
2. In the full-support case put p=2m+1, H=(q-1)/(p-1), z=a1^q a3/a2^(q+1). Necessarily
   - R_m(z)=0, where R_m(Z)=sum_(j=0)^(m-1) binom(m+1,m-j) binom(m-1,j) Z^j;
   - P_m(z)!=0, where P_m(Z)=sum_(j=0)^m binom(m,j)^2 Z^j;
   - U=P_m(z)^H satisfies U^(2(q^2-1))=1;
   - a2^E=U^(q^3-1), where E=-(q-1)(q+2)(q^2+1)/2.
   In particular if z belongs to F_q, Norm_(K/F_(q^2))(a2) is a nonzero square of F_q. The polynomial R_1=2 is nonzero in F_3, so full support is impossible for every q=3^h.
3. Full support is impossible for q>512. Consequently the scalar and published central-only families are the complete classification for every odd q>512 and every q=3^h. For even q, the independently established even-characteristic digit-plane theorem excludes all nonscalar L when n=4.
4. An exact polynomial sieve below excludes full support in 22 of the 108 odd prime powers <=512 (including the characteristic-three cases in that range); the other 86 are not decided by this sieve.

## 1. Cyclic intervals with the entire radix q

Put N=1+q+q^2+q^3. If f(Y) is the cyclic-interval trace polynomial, with coefficients a_d^(q^i) at exponent e(I)=sum_(j in I) q^j for the interval I starting at i of length d, and constant Tr(a0), the hypothesis is f^(q-1)=1 modulo Y^N-1. See the [complete interval manuscript](complete-interval-variation-agent40.md).

An ordinary product of q-1 terms (allowing constant as an empty interval) gives four base-q digits 0..q-1, with no carry. Write V(v)=sum_i max(v_i-v_(i-1),0) cyclically. Any supported digit vector has V<=q-1, since each nonempty proper interval contributes variation one. Equality forces all intervals nonempty and no simultaneous start and end at a position: a positive jump is exactly the number of starts, a negative jump exactly the number of ends. For a residue 0<t<N the only possible competing ordinary exponents are t+sN for 1<=s<=q-2. Write M=(q-1)/2. A product consisting of M copies of each of two distinct intervals has multinomial coefficient binom(q-1,M), nonzero modulo p by Lucas (all digits of q-1 equal p-1).

**Support exclusion.** If length 1 is present but length 3 absent, take T=(M,0,M,0). Its unique interval multiset consists of M singletons at each of positions 0 and 2, hence has nonzero coefficient. For 1<=s<=M the competing digits are (M+s,s,M+s,s), variation 2M. Saturation forces starts at 0,2 and ends at 1,3. Without length 3 only singleton matchings are possible, contradicting s>0. For M<s<=2M-1 the digits are (s-M-1,s+1,s-M-1,s+1) of variation 2M+4. Thus length 1 requires length 3. Inversion Y -> Y^(-1) replaces intervals by complements modulo N, so length 3 also requires length 1.

If both lengths 1,3 are present and 2 absent, take T=(M,2M,M,0). Its only multiset consists of M copies of the singleton at 1 and M copies of [0,3): every interval covers 1 and avoids 3, and shoulders must each have count M. For s<M the competing digits are (M+s,s-1,M+s+1,s), of variation 2M+2. For s>M they are (s-M-1,s,s-M,s+1), also variation 2M+2. For s=M the vector is (2M,M-1,0,M+1). Every interval must cover 0 and avoid 2, and lengths 1 and 3 force equal counts at the two shoulders 1,3, which is false. No competitor can occur. This proves part 1.

## 2. A normalized coefficient polynomial

Assume full support, and at central position 1 let b=a1^q, l=a2, r=a2^q, e=a3 and z=be/(lr), all nonzero. For the vector (u,2M,v,0) every interval covers center 1 and avoids opposite 3. The four allowed intervals have coefficients b (singleton), l (left pair), r (right pair), e (triple). Its ordinary coefficient is

    b^(2M-u-v) l^u r^v [X^u Y^v](1+X+Y+zXY)^(q-1).

A negative b exponent in this identity is harmless since b!=0; it is exactly canceled by the z powers in the polynomial. Let C_(u,v) denote the analogous normalized coefficient for exponent p-1=2m. Then

    C_(u,v)=(-1)^v [X^u](1+X)^(2m-v)(1+zX)^v.

Set A=C_(m,m-1), B=C_(m+1,m), P=C_(m,m), W=C_(m+1,m-1). In F_p[z]:

    A=(-1)^(m-1) R_m, P=(-1)^m P_m,
    B=z A, W=-P-2z A.

The relation B=zA follows term by term from (m+1)/m=-1 in characteristic p and the opposite signs of the binomials. For W, differentiate G=(1+X+Y+zXY)^(p-1) in X, so (1+X+Y+zXY) G_X=-(1+zY)G. Compare [X^m Y^m] and divide by m+1 to obtain W=-B-P-zA.

For z!=0, P and A cannot simultaneously vanish. Indeed write Q=(1+X)^m(1+zX)^m, with coefficients Q_k. Its coefficients Q_m,Q_(m+1) are nonzero sign multiples of P,B. The differential equation (1+X)(1+zX)Q'=m(1+z+2zX)Q gives

    (k+1)Q_(k+1)=(m-k)(1+z)Q_k+(p-k)z Q_(k-1).

If two consecutive coefficients Q_m,Q_(m+1) vanish, induction down to k=1 gives Q_0=0, contrary to Q_0=1.

## 3. Two isolated coefficients and the P-root obstruction

The base-q digit vector T_A=(M,2M,M-1,0) is isolated. For 1<=s<=M its competing digits are (M+s,s-1,M+s,s), of variation 2M+1; for M<s<=2M-1 they are (s-M-1,s,s-M-1,s+1), of variation 2M+3. The analogous vector T_B=(M+1,2M,M,0) is isolated too: for s<M the digits are (M+1+s,s-1,M+1+s,s) of variation 2M+3, and for s>=M they are (s-M,s,s-M,s+1) of variation 2M+1. Therefore their ordinary coefficients vanish.

Since G_q=(1+X+Y+zXY)^(q-1)=product_(j=0)^(h-1) G_p^(p^j), each coefficient factors by its base-p digit pairs; all pairs in G_p are bounded by p-1. The digits of M are all m. Thus T_A yields A P^(H-1)=0 (and T_B yields B P^(H-1)=0). For h=1 this directly forces A=0. For h>1 it allows the apparent additional case P=0, which we now exclude for all h.

Assume P=0. Then A!=0 and W=-2zA!=0. Take the repeated digit plane (m+1,2m,m-1,0) in each of h planes. Its ordinary coefficient is nonzero, a nonzero monomial times W^H. All four cyclic rotations of the plane (m,2m,m,0) have zero coefficient, because their ratios are Frobenius conjugates of z. Every competing exponent would therefore require, in every p-plane, variation <=2m and a digit vector different from those four forbidden rotations.

For clarity the entire carry argument is supplied as a table. The state c in 0..15 encodes incoming carry bits at positions 0,1,2,3 with weights 1,2,4,8. A digit s_j in 0..2m is added to each coordinate of the fixed plane plus its incoming bit; the remainders modulo p form the output plane and the quotients form the next state. For m>=1 the following are supersets of all possible next states if the output variation is <=2m and none of the forbidden rotations occurs. In row 0 a transition to 0 requires s_j=0.

| c | possible next states |
|---:|:---|
|0|0 (digit 0 only),3|
|2|2,3|
|4|0,3,7|
|6|none|
|8|0,2,3,11,15|
|10|2,3,11,15|
|12|0,3,15|
|14|2,3,15|
|3|3|
|7|3,7|
|11|2,3,11,15|
|15|3,15|

Each row is a direct integer inequality: substitute (m+1+s_j+c_0,2m+s_j+c_1,m-1+s_j+c_2,s_j+c_3), subtract p from a coordinate iff it is >=p, evaluate the four positive differences, and exclude (m,2m,m,0) and its rotations. For a reproducible unbounded check, [TraceQuarticArithmetic.lean](../sims/TraceQuarticArithmetic.lean) contains each row as a universal theorem over integers m>=1, 0<=s_j<=2m; all twelve theorems are kernel-checked with omega. There is no finite bound on m.

An initial state is even (incoming carry at position 0 is zero), and the terminal state must equal its initial state shifted right one bit. This follows by matching inter-position carries of the base-q addition t+sN; the final position has target digit zero before adding s, so no overflow occurs beyond it. For each even initial state, inspection of the directed reachability table gives no path to c/2: for 2,4,6,8,10,12,14 respectively the target 1,2,3,4,5,6,7 is unreachable. The only possible return 0->0 is entirely zero digits, giving s=0. Thus no legal s exists. The repeated plane has isolated nonzero coefficient, contradiction. Hence P!=0 and A=0, proving the R_m root condition and excluding all q=3^h.

## 4. The central alias gives an additional norm condition

For T=(M,2M,M,0) the only competing digit vector with variation <=2M is Uvec=(2M,M-1,0,M+1), at s=M, as in section 1. The normalized ordinary coefficients of T and the asymmetric plane at Uvec are P^H and -P^H (because A=0 implies W=-P, and the low p-plane of the asymmetric shoulders is (m+1,m-1)). The local coefficients at center 0 are Frobenius q^3 conjugates of those at center 1.

Writing D=a2 and U=P_m(z)^H, the common nonzero sign from P=(-1)^m P_m cancels. Coefficient comparison gives

    D^(M(1+q)) U = D^((M+1)q^3+M-1) U^(q^3).

Thus D^E=U^(q^3-1), E=Mq+1-(M+1)q^3=-(q-1)(q+2)(q^2+1)/2. Raise to 2(q+1): the left becomes 1, so U^(2(q+1)(q^3-1))=1. Its exponent gcd with q^4-1 is 2(q^2-1), as gcd(q^2+q+1,q^2+1)=1. This proves the asserted norm restriction. If z in F_q, U in F_q*, so D^E=1; with D^(q^2+1) in F_(q^2), the relevant exponent gcd is (q-1)/2 (q odd), hence the norm is in the square subgroup of F_q*.

## 5. Absolute irreducibility for full support

Use an F_q-basis of K and norm coordinates X_i=x^(q^i) for i=0..3, viewed as four independent linear forms after extending scalars to the algebraic closure. Their independence is the separability/Moore determinant of a field basis. The homogeneous quartic

    F=Norm_(K/F_q)(x) Tr(L(x)/x)
     = Tr(a0) product_i X_i
       + sum_(i!=j) a_((j-i) mod 4)^(q^i) X_j product_(k!=i) X_k

is defined over F_q in the original basis coordinates, because the expression is Frobenius invariant; it extends as a polynomial at zero. Full support means all twelve displayed off-diagonal monomials have nonzero coefficient. On X_i=0 the restriction is product of the other three coordinates times a linear form with all three coefficients nonzero. In particular it is a product of four distinct linear forms.

We show this quartic has no nontrivial factorization over the algebraic closure. A linear factor cannot have support size 1, because its restriction to its coordinate hyperplane would be zero; size 2, because on an outside hyperplane its restriction has size 2, which is not an allowed linear factor; or size 3, because on an inside hyperplane it has size 2. Thus every linear factor must have all four coefficients nonzero.

If F were a product of four linears, every one would restrict to a full-support linear form on each coordinate hyperplane, contradicting the three coordinate factors there. To treat other partitions of degrees, use irreducibility over F_q: the original trace nonvanishing means the homogeneous form has no nonzero F_q zero. Any proper homogeneous factor over F_q would have degree <4, hence a nonzero zero by Chevalley--Warning. So F is F_q-irreducible. Over the algebraic closure its factors are a single Galois orbit with equal degrees (and multiplicities one, since F_q is perfect and each displayed restriction is squarefree). Thus the only nontrivial partitions are four linears or two quadratics.

Suppose F=A B with quadratic factors over the algebraic closure. On every coordinate hyperplane each factor restricts to a product of two distinct factors of the displayed four-line restriction. If A has a nonzero coefficient of X_j^2, then on every X_i=0 with i!=j its restriction contains that square, and consequently equals a scalar times X_j times the full-support linear factor. Any degree-two monomial not involving X_j misses some coordinate i!=j, so its coefficient must be zero. Thus A divisible by X_j, contradicting the nonzero restriction F|X_j=0. Therefore A and B have no square monomials. Their restriction to each coordinate hyperplane must be a scalar times one product of two distinct coordinate variables, since a coordinate times the full-support linear form has a nonzero square. Hence the cross-term support graph of each quadratic has exactly one edge in every three-vertex subset. Each edge occurs in two such subsets, so there are exactly two edges, necessarily disjoint. Both A and B then have two monomials, and their product has at most four, contrary to the twelve nonzero distinct off-diagonal monomials of F.

Consequently F is absolutely irreducible under the nonvanishing hypothesis. Choose any affine chart in the original F_q-basis variables, setting one coordinate equal to 1. The dehomogenized polynomial remains nonconstant and absolutely irreducible (homogenizing a factorization gives a factorization of F, since F is not divisible by the chosen coordinate). Its degree is <=4. Theorem 5.4 of Cafure--Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155--185, DOI [10.1016/j.ffa.2005.03.003](https://doi.org/10.1016/j.ffa.2005.03.003), guarantees an F_q point of every absolutely irreducible affine hypersurface of degree delta if q>2 delta^4. For q>512 this chart therefore gives a nonzero F_q zero of F, contradiction. The theorem does not follow merely from the affine point count at the origin: the chart is essential.

## 6. Reproducible finite polynomial screening

The necessary conditions in parts 2 and 4 can be tested exactly without enumerating any coefficients a_i. In F_p[Z] compute

    g=gcd(R_m, Z^(q^4)-Z);
    g'=gcd(g, P_m^(2H(q^2-1))-1).

A zero degree g' excludes full support. The [Python/SymPy checker](../sims/trace_quartic_screen.py) uses modular polynomial exponentiation only. Local execution over all 108 odd prime powers <=512: 22 excluded; 86 survivors. The positive degree is a count of algebraic roots satisfying the necessary conditions, not evidence that a nonvanishing trace polynomial exists. No solution is claimed for the remaining finite full-support possibilities.

## 7. A geometric corollary in all extension degrees >=5

The complete degree >=5 trace theorem also has the following useful consequence, independent of the degree-four companion. Let the Desarguesian spread be the vertical K plus graphs of scalar multiplications M_a. Suppose a partial spread contains the vertical and every graph M_a for a in an affine F_q-hyperplane H of K. Then every additional graph disjoint from these members is itself a scalar multiplication. Indeed such a graph is the graph of an F_q-linear T, and T(x)/x avoids H for x!=0. Write H={u:Tr(beta u)=c}, beta!=0; choose alpha with Tr(alpha)=c. The map beta T-alpha Id has trace quotient never zero, so is scalar by the complete theorem. Thus no non-Desarguesian spread can share the vertical and the graph family indexed by an affine hyperplane with a Desarguesian spread in extension degree >=5. In particular a rank-diameter <n correction family constant on a whole affine hyperplane must be globally constant: subtract the common correction; each remaining map is scalar multiplication, and its difference from its own original scalar label has rank either zero or n. This rules out a broad nontrivial switching pattern even without assuming that labels are additive or have low polynomial degree. The corollary depends on the main candidate and inherits its review status.
