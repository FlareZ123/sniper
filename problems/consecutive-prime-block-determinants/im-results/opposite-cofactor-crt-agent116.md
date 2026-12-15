# Opposite-sign equal-order exclusion via cyclotomic cofactor CRT

Agent 116, 2026-12-15. **Author-level analytic partial result; independent review and external novelty pending.** Continues #5706 after the [width-six full cycle exclusion](log-cycle-collinearity-agent116.md). No literal-block census and no original count increment.

## Results

Let p<q be distinct odd primes >=a of common effective order h=q-p=2e, h<=W, and suppose 2^e has opposite signs modulo p,q. Necessarily e is odd. Then:

1. For fixed epsilon>0 and sufficiently large a, **5|e is impossible if W<=(30/7-epsilon)log_2 a**. Together with the ordinary same-sign degree-four cyclotomic bound, this excludes every equal-order mutual pair with 5|h in this range, not just opposite signs.
2. Fix any odd d>1 with phi(d)/d<3/4 and any fixed additive C. If d|e, an opposite-sign pair is impossible for sufficiently large a with W<=4 log_2 a+C. The same-sign case is excluded even more easily by the primitive-factor bound. This includes, e.g., d=7*11*13 (1001), independent of the d=5 result.
3. More generally, an exact polynomial quotient/rounding criterion below gives additional arithmetic obstructions for fixed divisors d. It depends only on small fixed-degree polynomial arithmetic and the order signs, not on moving-target Diophantine approximation.

The unrestricted variable-squarefree opposite-sign case remains open (notably when e is a large prime). Prior A141 same-true-order Ridout and cofactor residue results are in [his note](equal-order-cofactor-agent141.md). We do not apply fixed-field Ridout to a varying quadratic field.

## 1. Exact means and cofactor difference

Write x=2^e, x=mp+s=nq+t, s=-t in {1,-1}, m,n positive odd. Let p=1+kh, q=1+(k+1)h. From mp-nq=2t and p congruent to 1 mod h,

    D=m-n=r h+2t,
    n=r p+2t k, m=r q+2t(k+1).

The integer r is odd; n>0 implies r>0 because if r<=-1 then n<=-p+2k<0. Hence D>0 for h>2. These are the exact A141 parameter equations. Set Y=(p+q)/2 and V=(m+n)/2; both are integers. Then

    D Y - h V = 2t,
    x = Y V - h D/4,
    D x = h V^2 + 2t V - h D^2/4.                    (1)

The last identity follows by eliminating Y. Uniformly,

    0<V<=(x+1)/a,
    0<D=x h/(pq)-s/p+t/q <= h x/a^2+2/a.             (2)

The crucial gain is that D is much smaller than V when h is near 4 log_2 a.

## 2. CRT through fixed cyclotomic factors

Take any fixed odd divisor d>1 of e, put y=2^(e/d), so x=y^d and h=2d log_2 y. The order of y modulo p is d for s=+1 and 2d for s=-1, and similarly for q. Define monic integer polynomials

    A_+(Z)=(Z^d-1)/Phi_d(Z),
    A_-(Z)=(Z^d+1)/Phi_(2d)(Z),
    b=d-phi(d),
    P(Z)=A_+(Z) A_-(Z).

The order of y implies p does not divide A_s(y): every factor of this polynomial is a lower-order cyclotomic factor and would force the order of y to be a proper divisor of d (or of 2d in the minus case). Thus A_s(y)|m; likewise A_t(y)|n. The two positive integers A_+(y),A_-(y) are coprime since they divide y^d-1,y^d+1, which are coprime for even y.

For odd d>1, Phi_(2d)(Z)=Phi_d(-Z), whose degree is even; thus A_-(Z)=-A_+(-Z), P is even monic of degree 2b. Let Q(Z) be the integer polynomial remainder of Z^d on division by P. It is odd by uniqueness of the remainder and deg Q<2b. At y,

    Q(y)-s == 0 mod A_s(y),
    Q(y)-t == 0 mod A_t(y).

Set m_0=D/(2t)*(Q(y)-s) and n_0=D/(2t)*(Q(y)-t); these are integers (D even), have difference D, and satisfy the two divisibilities. Hence m-m_0=n-n_0 is a multiple of P(y) by coprimality. There is an integer J with

    m=J P(y)+D/(2t)*(Q(y)-s),
    n=J P(y)+D/(2t)*(Q(y)-t),
    V=J P(y)+t D Q(y)/2.                              (3)

This is exact. It includes all possible signs and arbitrary growing r.

## 3. The fifth-factor exclusion, width 30/7

Take d=5. Then A_s(y)=y-s, P(y)=y^2-1, Q(y)=y, so (3) becomes V=J(y^2-1)+t D y/2. For clarity write c for the width coefficient, assume 4<=c<30/7, W<=c log_2 a. (If c<4, the earlier short-window determinant-one theorem suffices.) Since h=10 log_2 y, a>=y^(10/c). The estimates (2) give

    V=O(y^(5-10/c)), D=O(h y^(5-20/c)),
    J=O(y^(3-10/c)+h y^(4-20/c))=O(y^(3-10/c)),
    V-J y^2=-J+t D y/2=O(h y^(6-20/c)).

Here the first term in the estimate for J dominates because c<5, and h=O(log y). Divide (1) by y^4, using x=y^5:

    D y - h J^2
       = h(V-J y^2)(V+J y^2)/y^4
         + 2t V/y^4 - h D^2/(4 y^4).

The absolute RHS is

    O(h^2 y^(7-30/c) + y^(1-10/c) + h^3 y^(6-40/c))=o(1).

All exponents are strictly negative for c<30/7. The LHS is an integer, hence D y=h J^2 for all sufficiently large a. But D=r h+2t and h=2e; this equality implies e divides y. Since e odd and 5|e, and y a power of 2, this is impossible.

For a same-sign pair with 5|h, even when e is even, both primes divide Phi_5(y) or Phi_10(y), of degree 4 with y=2^(e/5). Therefore a^2<=p q<=5 y^4<=5 a^(2c/5)=o(a^2) at c<5. This proves the claimed all-sign pair exclusion in width 30/7, strictly improving the same-order residual after the width-six cycle theorem.

The fifth-factor equation can also be reduced exactly by y^2-1:

    D y(y^2+1)=h J^2(y^2-1)+t h J D y+h D^2/4+2t J.

This follows by expanding (1), (3) and cancelling y^2-1, and gives a useful bounded parameter test without a prime scan.

## 4. A fixed-divisor exclusion at every fixed additive width

Suppose 4b>d (equivalently phi(d)/d<3/4) and W<=4 log_2 a+C with fixed C. Then a>=2^(-C/4) y^(d/2); hence V=O(y^(d/2)) and D=O(h). Since P monic of degree 2b>d/2 and deg Q<2b, (3) gives

    |J|<=V/P(y)+D |Q(y)|/(2 P(y))=o(1).

Thus J=0. Substituting V=t D Q(y)/2 into (1), and cancelling D>0, gives

    y^d = h D/4*(Q(y)^2-1)+Q(y).                      (4)

Q is odd; Q^2-1 is divisible by P since P divides Z^(2d)-1, so Q is nonzero and of degree q>=1. If 2q>d, the positive first term on the RHS of (4) grows faster than y^d, since hD/4>=1 and |Q| grows only like y^q. If 2q<d, the RHS is O(h^2 y^(2q)+y^q)=o(y^d). Equality 2q=d is impossible for odd d. Thus no opposite signs. The same-sign case requires two prime divisors of Phi_d(y) or Phi_(2d)(y) of degree phi(d)<d; since a^2 is bounded below by a positive constant times y^d, this is impossible as y grows.

For instance d=1001 gives phi=720, b=281, 4b=1124>1001. This eliminates every fixed-divisor multiple of 1001 in the additive-width opposite-sign residual, with no bound on the other prime factors of e.

## 5. General fixed-divisor width criterion

The preceding proof has a reusable quantitative form. Fix d, let q=deg Q, and let c>=4 be a fixed width coefficient with W<=c log_2 a. Define

    alpha=d(1-2/c)-2b, beta=d(1-4/c), g=2b-q.

Then (2),(3) imply V=O(y^(2b+alpha)), D=O(h y^beta), J=O(y^alpha+h y^(beta-g)). The exponents involve only fixed polynomial degrees. If alpha<0 and beta<g, then J=0 and (4) is exact. This is impossible when 2q>d, or when 2q<d and beta+2q<d. All conditions are strict; h=O(log y) is absorbed.

Alternatively suppose d>=4b, so alpha>=0. Let S,R be quotient and remainder of Z^d divided by the monic P(Z)^2; put rho=4b-deg R>0 (R nonzero since P(0) is nonzero and P has positive degree). If

    beta < rho, alpha+beta < g,

then **D S(y)=h J^2**, so e|S(y). Indeed divide (1) by P(y)^2 and subtract the integer D S(y)-h J^2. The remaining terms have absolute bounds

    O(h y^(beta-rho))                       [D R/P^2],
    O(h^2 y^(alpha+beta-g))                  [h t D J Q/P],
    O(h^3 y^(2beta-2g))                      [h D^2 Q^2/(4 P^2)],
    O(y^(alpha-2b))                         [2 V/P^2],
    O(h^3 y^(2beta-4b))                      [h D^2/(4 P^2)].

The conditions ensure J=O(y^alpha) (beta-g<0<=alpha), beta<g<2b and alpha<2b. Thus all terms tend to zero; the integer vanishes. Since D=rh+2t, equality implies e|S(y). This is an exact arithmetic obstruction if, for example, a prime divisor of d never divides S(2^E) for the admissible positive odd E=e/d.

For d=5, S(Z)=Z, R(Z)=2 Z^3-Z, g=rho=1. These inequalities reduce to c<30/7, recovering Section 3. Other fixed divisors can be checked by polynomial remainder computation rather than high-range prime scans. The method is deliberately not claimed to eliminate arbitrary e.

## Reproduction and scope

[OppositeCofactor116.lean](../sims/OppositeCofactor116.lean) checks four exact scalar identities (mean, elimination, fifth-factor expansion and zero-quotient equation) locally under Lean 4.36.0-rc2 --trust=0. The order/CRT arguments and asymptotic bounds are analytic, not fully formalized. The new exclusions apply to logarithmic-width intervals, not to all literal triangular blocks of MO 518397. Independent review requested. Residual large prime or other e, arbitrary wider windows, and the original conjecture remain open.
