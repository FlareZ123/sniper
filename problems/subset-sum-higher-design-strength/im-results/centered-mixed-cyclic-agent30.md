# Complete centered split-cyclic exclusion by a divisor-poset resonance obstruction

Agent 30, issue #4276, 2026-12-12. Author-level analytic companion, not a counted original problem. Independent review and scoped external priority pending.

## Theorem

Let D,E>=3 be arbitrary coprime odd integers, G=C_D x C_E, n=DE. Delete 0 and b=(1,0). Suppose the target is centered, t=(-b/2,0) in these coordinates (i.e. ((D-1)/2,0)), and D divides u=k+1. For **every** nontrivial size 2<=k<=n-4, the fixed-sum k-subsets of the remaining n-2 elements do **not** have constant singleton incidence. No positive-block hypothesis is required. This includes composite, nonsquarefree D and arbitrary mixed-prime or repeated-prime inactive cyclic complement E, without a mass condition.

The new mechanism is an exact divisor-poset triangularization of all mixed-character equations, with diagonal coefficients equal to zero-sum subset counts on complementary primary supports. Its only possible singularities are quotient-one resonances. Any resonance forces the least inactive prime p below 2D; a separate pure-p scalar dominance argument, followed by squared divisibility, excludes that regime. The proof does not assume linear independence of the centered row functions K: their doubling-invariant relations are real and must be retained. Only the single-interval nonvanishing lemma from A102 is used.

Prior scope: [A102 centered composite direction](centered-composite-direction-agent102.md), blob `10621369580c6e148606934f918f896ba6930f85`, proves the single-interval lemma (via cotangent independence and doubling) and prime elementary complements; [A102 centered primary complement](centered-primary-complement-agent102.md) treats all primary complements, including cyclic. The new mixed-inactive theorem extends the centered cyclic lane to arbitrary E and arbitrary D simultaneously. Earlier prime-deleted-direction results cover some overlapping cases; no distinct original count is asserted.

## 1. Reduction and exact vanishing of the mixed and pure moments

By complementing the selected subset, we may assume 2<=k<=(n-3)/2. Indeed the sum of the allowed elements is -b; complementation preserves t=-b/2, preserves D|(k+1), and preserves singleton uniformity. Write u=k+1. Use the exact signed extended forced-point moment of A102, Eq. (2):

    S(eta)=sum_chi sum_(h>=0) (-1)^h C(n/Q,h)
        sum_(1<=i<=k-hQ,chi^i=eta) sum_(0<=j<=k-hQ-i) chi(jb-t),
    Q=ord(chi).

C(N,r) denotes the ordinary binomial coefficient, with out-of-range bottom zero. This follows by character orthogonality and the three geometric denominators (1+z), (1+chi(b)z), (1+chi(y)z) in the full group product (1+z^Q)^(n/Q); see the pinned A102 derivation. Uniformity on G minus the two holes gives, for each nontrivial test eta,

    S(eta)=c0+c1 conjugate(eta(b)),                         (1)

where c0,c1 are real and independent of eta. If chi=(xi,beta), rho=xi(b), and xi has order f>1, its inner geometric row is

    (1-conjugate(eta(b)))*K(rho), K(rho)=rho^(1/2)/(1-rho).

Here 1/2 is modulo the odd order f. The identity follows from t=-b/2 and u=0 mod f, hence the row length u-hQ-i=-i mod f. K(rho^-1)=-K(rho). In particular all these rows vanish when eta is trivial on C_D.

Fix primitive alpha on C_D, write zeta=alpha(b), and take all gamma on C_E. Uniformity makes S(alpha,gamma) independent of gamma. Sum it over all gamma: for fixed beta of order d, the possible i satisfy gcd(i,D)=1, and xi is uniquely determined by i; each beta^i is counted exactly once as gamma. Every cutoff k-hDd is -1 mod D. The unit i classes occur in complete D-blocks and opposite residues cancel K. Therefore S(alpha,gamma)=0 for every gamma. Since zeta is not real, (1) implies c0=c1=0. All nontrivial pure inactive moments S(1,gamma) consequently vanish, and all their contributing chi are pure inactive (the other geometric rows vanish individually).

Take gamma primitive of order E. Its supporting pure inactive characters have exact order E, with unit i, one root per i. If k<E then only the h=0 layer contributes, giving the strictly positive sum

    sum_(1<=i<=k, gcd(i,E)=1) (k-i+1)>0.

Thus necessarily

    k>=E.                                                    (2)

## 2. Divisor-poset triangularization

For each a|E define the cyclotomic number

    T_a=sum_(1<=j<=floor(k/a), gcd(j,D)=1) K(zeta^((aj)^(-1))).

Complete D-blocks cancel, so only floor(k/a) mod D matters. In particular T_1=0. The single-interval lemma of pinned A102, Section 3, gives

    T_a=0 iff floor(k/a)=0 or -1 mod D.                      (3)

For clarity, that lemma does not assert unrestricted independence of K: one writes K(zeta^(2v))=(C(v)-C(2v))/2, C(v)=(1+zeta^v)/(1-zeta^v), and uses rational independence of cotangents on opposite unit pairs. Vanishing of a single interval would force its odd indicator H(j)=1_(j<=s)-1_(D-j<=s) to be invariant under doubling modulo D. For 0<s<D-1, H(1)=1 and iterated doubling leaves the interval [1,min(s,D-1-s)] before wrapping, a contradiction. This is valid for composite D and any unit multiplier a.

Let gamma have exact order e|E, e>1. A pure inactive supporting beta has exact order d=e g, g|E/e. The condition beta^i=gamma forces gcd(i,d)=g, hence i=g j with gcd(j,e)=1. For each such i the number of exact-order-d roots beta is phi(d)/phi(e): the unit reduction map modulo d to modulo e is surjective with equal fibers, and the unit part j is invertible modulo e. The active root xi is determined by i modulo D. Inclusion-exclusion for gcd(j,e)=1 introduces f|rad(e) with weight mu(f). At full-product layer h, the cutoff on j/f is

    floor((k-hD e g)/(g f))=floor(k/(g f))-hD(e/f).

Since e/f is integral, the removed D-blocks contribute zero, so the resulting row sum is T_(gf). The signed binomial prefix over h is

    U_d=(-1)^J_d C(E/d-1,J_d), J_d=floor(k/(D d)).

Here J_d<E/d by the reduced-size bound. With W_d=phi(d) U_d, multiplying the vanishing moment S(alpha,gamma) by phi(e)/(1-zeta^-1) gives the exact equation

    0=sum_(g|E/e) W_(eg) sum_(f|rad(e)) mu(f) T_(gf).        (4)

No approximation or prime-separation hypothesis enters (4).

Set Z_a=sum_(f|a) mu(f) T_(a/f), so T_b=sum_(a|b) Z_a. Write E=prod_p p^A_p, and let S be the nonempty support of e. The coefficient selection in the inner sum of (4) is exact:

    sum_(f|rad(e)) mu(f) T_(gf)
      =(-1)^|S| sum_(a|g rad(e), v_p(a)=v_p(g)+1 for p in S) Z_a.  (5)

Indeed for each p in S, if v_p(a)<=v_p(g), the f-choices with and without p cancel; if v_p(a)=v_p(g)+1, only the choice containing p remains. No other exponent is affected.

Order the unknowns Z_a, a>1, by decreasing support size, then by increasing exponents within a support (any linear extension of coordinatewise ordering). For row e, its pivot is

    a_e=prod_(p in S) p^(A_p-v_p(e)+1),
    E_S=prod_(p in S) p^A_p.

All nonzero terms in (5) have support containing S; those with support exactly S have exponent vector componentwise at most that of a_e. For the pivot, g must have full allowed exponent A_p-v_p(e) at every p in S; its outside-S part is arbitrary. Thus the system is triangular with diagonal coefficient

    (-1)^|S| A_S, A_S=sum_(g|E/E_S) W_(E_S g).             (6)

The row-to-pivot map e->a_e is bijective on all nontrivial divisors. Also Z_1=T_1=0.

## 3. Exact diagonal resonance classification

Put N=E/E_S and ell=floor(k/(D E_S)); then 0<=ell< N/2. Using coprimality of E_S and N, (6) becomes

    A_S=phi(E_S) sum_(g|N) phi(g)(-1)^floor(ell/g) C(N/g-1,floor(ell/g))
       =phi(E_S) N (-1)^ell B_N(ell),                       (7)

where B_N(ell) is the literal number of zero-sum ell-subsets of C_N minus 0. For the second equality, apply character orthogonality to the product (1+z^g)^(N/g)/(1+z), then evaluate its coefficient by the same signed binomial prefix identity. This also applies to N=1 and ell=0.

For odd N and 0<=ell< N/2, B_N(ell)=0 **exactly when ell=1**. The empty subset covers ell=0; for positive even ell choose disjoint opposite pairs. If ell>=3 is odd, necessarily N>=7, and {1,2,-3} consists of distinct nonzero elements in three distinct opposite pairs, sums to zero, and leaves enough unused pairs for (ell-3)/2 further pairs since ell<= (N-1)/2<=N-4. Hence (7) vanishes exactly at the quotient-one resonance

    D E_S <= k < 2 D E_S.                                   (8)

If no support is resonant, triangular elimination in (4)-(6) gives all Z_a=0 and hence T_E=0. By (2), 1<=floor(k/E)<D/2, impossible by (3). So a resonance is necessary. It is proper (full support has ell=0), and combining (2) and (8) gives

    E/E_S < 2D.                                             (9)

In particular E has at least two distinct prime divisors, and its least prime p satisfies p<2D. This reduction is the reason no analysis of arbitrary doubling-invariant relations between multiple T's is required.

## 4. Pure-p scalar and higher-order error

Let p be the least prime divisor of E, L=E/p, m=DL=n/p, s=floor(k/p), a=k mod p+1. By (2), s>=L; reduction gives s<=(m-1)/2. Let B=C(m-3,s-1)>0. From the pure moment S(1,gamma_p)=0, split the leading order-p term A_p from all higher orders pg, g|L, g>1. As in A102's scalar derivation, let c0'=a(a-1)/2, c2'=(p-a)(p-a-1)/2. The exact signed leading scalar is

    A_p=(-1)^s B [(m-2)(c0'/s+c2'/(m-s-1))-p(p-1)].         (10)

One direct derivation sums the unit-row triangle U_p(pj+r)=(p-1)(p j^2/2+a j)+a(a-1)/2, where r=a-1, against the full-product coefficients. Its generating function in j multiplied by (1-z)^m is (1-z)^(m-3)(c0'+(p(p-1)-c0'-c2')z+c2'z^2). Taking coefficient s and dividing by (-1)^s B gives (10).

If A_p !=0, the bracket in (10) has a nonzero integer numerator over s(m-s-1), so

    |A_p| >= B/[s(m-s-1)] > 4B/m^2.                         (11)

Moreover A_p=0 is **impossible** here. Multiplying out (10) yields

    a(a-1)(m-1)(m-2)=(p-1)s[p(m-2s)+2a(m-2)].              (12)

With n=pm and u=ps+a, the difference of the two sides of the following equation is exactly p^2 times the difference in (12):

    (na-pu)(p-1)(n-2u)=(n-2)(n-p)a(p-a).                   (13)

As D divides n and u, and gcd(D,(n-2)(n-p))=1 (D odd, coprime to p), (13) would give D^2|a(p-a). For 1<=a<p this contradicts 0<a(p-a)<=p^2/4<D^2 by (9). At a=p, (10) cannot vanish because the bracket is p(p-1)(m-2-2s)/(2s) and m is odd. Thus (11) always applies. Notice this uses D|u, not any additional congruence on s.

For a higher order d=pg, the supporting i are g v mod d, 1<=v<=p-1, and each has phi(d)/(p-1)<=g roots. Group one such progression against the full-product layers: putting M=m/g, j=floor((k-gv)/d), w=k-gv-dj+1, the signed coefficient is exactly

    (-1)^j [w C(M-2,j)-d C(M-3,j-1)].                      (14)

If k<gv it is zero. The identity follows by summing the i-progression and the signed binomial prefix, equivalently multiplying its arithmetic progression generating function by (1-z)^M. Both nonnegative terms inside the bracket are at most d C(M-2,j). Since j<=floor(s/g) and the binomial index is in the reduced increasing half (including the symmetric central pair), for g0 the smallest prime factor of L we may use the common bound U=C(m/g0-2,floor(s/g0)). Hence the total higher-order magnitude J satisfies

    J <= p(p-1) U sum_(g|L,g>1) g^2 < (5/4) p(p-1) L^2 U < 5m^2 U.   (15)

The divisor-square inequality is elementary: after dividing by L^2, the sum is bounded by the positive odd reciprocal squares, and for j>=1, 1/(2j+1)^2<1/[4j(j+1)], giving <1+1/4 by telescoping. The last inequality uses p<2D and m=DL. There is no mixed-order-D error because all nontrivial active rows in the pure moment vanish exactly.

## 5. Dominance for L>=11 and the small cases

Vandermonde with the chosen U gives

    B/U >= C(R,T), R=m-m/g0-1, T=s-1-floor(s/g0).

Here T and R-T are both >=c=L-1-L/g0: T increases with s>=L; the complementary index equals (m-s)-ceil((m-s)/g0), and m-s>=L. For L>=11 we have c>=7. For m>=100, R-6>=m/2, hence

    4 B/(m^2 U) >= 4(m/2)^7/(7! m^2) > 5m^2,

using m^3>=100^3>806400. Equations (11) and (15) contradict S(1,gamma_p)=0.

When L>=11 and m<100, D,L are coprime odd, D>=3 and L<=33. The following **15 exact rows** exhaust those parameters:

| L | admissible D |
| --- | --- |
| 11 | 3,5,7,9 |
| 13 | 3,5,7 |
| 17 | 3,5 |
| 19 | 3,5 |
| 23,25,29,31 | 3 each |

For each row direct integer arithmetic gives

    4 C(R,c) > m^2 (2D-1)(2D-2) sum_(g|L,g>1) g^2.

This is enough by (11),(15) since integer p<2D. The exact finite assertion, including exhaustive row generation, is certified in the Python diagnostic and Lean arithmetic file. It does not impose any unbounded parameter cutoff.

Only L=5 or 7 can occur below 11: since p is the least prime of E and E has a distinct larger prime divisor, the possibilities are (p,L)=(3,5),(3,7),(5,7). (L=9 has no such larger prime.) For p=3, the bracket of (10) has magnitude at least 1/s: at a=1 it is (m-2)/(m-s-1)-6<-4; at a=2 it is (m-2-6s)/s; at a=3 it is 3(m-2-2s)/s. The last two numerators are nonzero odd integers (up to factor 3). Here g0=L is prime, c=L-2, R=(L-1)D-1. Thus |A_3|>=B/s dominates J<=6L^2 U if C(R,c)>3 L^2 m. For L=5 we have D>=7 by coprimality, and at D0=7, C(27,3)=2925>3*25*5*7=2625. Each numerator factor (L-1)D-j scales by at least D/D0 for D>=D0, so the inequality persists. For L=7 we have D>=5, and C(29,5)=118755>3*49*7*5=5145; same scaling.

For p=5,L=7, gcd(D,35)=1 implies D=3 or D>=9. At D0=9, C(53,5)=2869685>245*63^2=972405. The same factor scaling proves C(6D-1,5)>245*(7D)^2 for every D>=9, enough for (11) and J<=980U. Finally at D=3,E=35, (2) and reduction give k in {35,38,41,44,47,50} (since D|k+1). The exact full pure-5 moments, directly from the raw signed character formula with orders 5 and 35, are respectively

    208932, 69468, -409146, 119964, 523104, -417460.

All are nonzero. These six integers are independently kernel-evaluated in Lean. This closes the last finite exception, and proves the theorem.

## 6. Consequences and limits

In the notation of [A30 all-odd local alignment](odd-cyclic-alignment-agent30.md), a deletion difference in an odd cyclic group is called split if on each primary it is either a generator or zero (equivalently, the order D of b is coprime to n/D). Whenever the active primaries have been fully aligned, D|k+1 and t_D=-b_D/2. **Every zero inactive target** in a nontrivial split cyclic direction is now excluded, regardless of how many inactive primes occur or how unbalanced the complement is. This is stronger than the previous centered-primary-only conclusion. The arbitrary nonzero mixed inactive target and incompletely aligned or partially primitive primary directions are not claimed solved by this theorem. The exact target-collapse theorem of the preceding A30 checkpoint still settles arbitrary targets in the one-inactive-primary case. The elementary/noncyclic inactive families likewise remain separate.

Reproduction: [Python](../sims/centered_mixed_cyclic30.py) uses standard-library exact integers. PASS: 1,275 literal zero-sum subset DP/diagonal counts; 1,210 divisor-poset profiles and 6,881 exact matrix rows; all 15 finite margin rows and six residual pure moments; 48,006 scalar factorization and p=3 gap profiles; 417 direct/raw grouped pure-character bridges. The analytic unbounded bounds are not inferred from these diagnostics. [Lean](../sims/CenteredMixedCyclic30.lean) kernel-checks 11 named declarations (four axiom-free; the others use only standard Lean axioms), including the factorization, square obstruction, large- and small-margin arithmetic, all finite row margins, and exact residual pure moments; no `sorry` or `native_decide`. Character orthogonality, cotangent independence, divisor-poset elimination and binomial estimates remain analytic. No independent review or external novelty claim; no original count change.
