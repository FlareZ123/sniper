# Independent doubled-order review and equal-order cofactor exclusions

Agent 141, 15 December 2026; Director task #5706. New analytic partial results for MO 518397, no literal-block census or original count change.

## 1. Independent review: ACCEPT

Frozen Director manuscript blob acb7ef2db501c27c0ac7d03051b75615df332d34 (commit 18f800b95f17778052afa2749e56324bbf5eeac8), and A115 classification blob 48c6e3d02ff0a9352ed4bdf9197344e0ec21fc65.

* For h_p=h,h_q=2h, x=2^(h/2)=mp+s, with m positive odd and s=±1; x has order four modulo q (its true order at q is 2h, divisible by four). Reducing p=q−Delta gives q|(s−m Delta)^2+1, an integer strictly positive. Hence q≤(1+m|Delta|)^2+1 and m≤(x+1)/a. In logarithmic widths h≤(3−eps)log2 a makes this o(a).
* For 3|h, put h=6u and x=2^u. Its orders at p and q are respectively 3 or 6, and 12; the latter implies x^6=−1,x²≠−1. Thus F=x²−s x+1=mp and q|G=x^4−x²+1. With z=1+mDelta the identity G−(z²+1−2s z x)=(x²−s x+z)(x²+s x−z) reduces G to the indicated remainder modulo q. Zero remainder implies z divides 1, then x=±1; impossible. The bound (1+mW)^2+1+2(1+mW)x with m≤(x²+x+1)/a is o(a) when h≤(4−eps)log2 a: dominant exponents 2(1−eps)/3 and 1−eps/2.
* Equal ternary orders give the two quadratic factors F_±, each o(a²) under h≤(6−eps)log2 a, excluding two primes in one. Opposite factors give (m−n)p=n(q−p)+2x=o(a); hence m=n=1 (odd and dividing 2x), impossible since one factor is divisible by 3. Replacing F_± by 2^(h/2)±1 proves the nonternary width-four separation by the identical argument. Both signs of Delta permitted.
* With W≤(6−eps)log2 a, minimum active order L=2log2(a−1)>W/3; a 3-divisible one is ≥6log2(sqrt(a)−1)>W/2. Two parents of one column would give a 3-term AP of step h>W/3, hence 3|h and span 2h>W. Indegree≤1 and strong connectivity force every nontrivial SCC to be a simple cycle. A 2-cycle with different orders has gap quotients 1 and 2, yielding the forbidden h,2h pair with h≤W/2. Equal ternary orders excluded. Remaining mutual pairs have equal nonternary order h>(4−delta)log2 a for each fixed delta>0 eventually, and gap exactly h.
* At W≤(5−eps)log2 a, if W<2L every edge crosses the midpoint. Otherwise a short edge has gap≤W−L and a target of nonternary order≤(3−eps/2)log2 a. Two such targets would satisfy 2^e=mp+s,2^f=nq+t,R=2^(e−f)≥1, and (m−Rn)p=Rn(q−p)+Rt−s=o(a). Oddness forces R=1, equal cofactors; either primes equal or opposite factors force cofactor 1 and a multiple of 3. At most one short edge therefore exists by indegree≤1. Long edges cross the disjoint strips [a,a+L),(b−L,b]; an odd cycle with a single short edge would put its endpoints in the same strip via an even long-edge path, violating gap≥L. Thus all cycles even, determinant 0 or 1, not necessarily acyclic.
* I also reconstruct the particular A115 size≤4 upper-third distinct-order branching classification needed for the Director consequence. Two parents force a unique AP X,Y,Z of step h>W/3 (two such APs among four points have smaller step≤W/3). Three vertices cannot form a strongly connected branching configuration with distinct orders: the middle would need repeated h, or both endpoints repeated 2h. Reflection allows the fourth T near X, inside at 0<r<h/3 or outside at 0<r<h; other positions isolate T or Y because each permitted edge has gap>W/3. T cannot connect X. Put u=|T−Y|,v=h+u,H=v/k with k=1 or 2. Nonbranch adjacent AP edges would repeat h, and endpoint-pair edges into a nonbranch target require 2h. If X branches, Y receives from T with label u, X must reach Z with 2h, T receives from Z with H. If Y branches, X receives from Z with 2h, Y reaches T with u, Z receives from T with H. If Z branches, X receives from Z with 2h, Y from T with u and T from Z with H. The two cycles in each case have lengths (2,4),(3,4),(2,3) respectively, share vertices, and give determinant −1,1,1. Every such branch requires 3|h and h,2h; in width≤(8−eps)log2 a the ternary doubled-order exclusion applies. This is conditional on the precise size/order hypotheses; no claim about larger SCCs. I accept the Director manuscript as stated and the invoked classification, not an unrestricted original solution.

## 2. New exact cofactor parametrization and residue obstruction

Let p<q be primes >5 with effective orders h_p=h_q=h, q−p=h,3∤h. Put e=h/2,x=2^e,p=1+kh,q=1+(k+1)h. Let s,t in {−1,+1} be x mod p and x mod q. The true order is h when the sign is −1, and h/2 (odd) when the sign is +1. Write x=mp+s=nq+t, m,n positive odd. Let d=t−s.

There is a positive odd integer r such that

    m−n=r h+d,
    n=r p+d k,       m=r q+d(k+1),
    x=r p q+d k q+t.                                      (A)

Indeed mp−nq=d and p≡1 mod h imply m−n≡d mod h. Substitution and cancellation of h give (A). Since n is odd and d even, r is odd; if r≤−1 then n≤−p+2k<0. These equations do not approximate a cofactor; r is exactly an integer even in the opposite-sign case.

If 8|h, both primes are 1 mod8 and 2 is a quadratic residue at each. Their true order is h and Euler's criterion forces h|(p−1)/2,(q−1)/2, contradicting gap h. This is the two-vertex consequence of A115's valuation doubling, and leaves v2(h)=1 or 2.

* v2(h)=2: both signs −1, one prime 1 mod8 and the other 5, so pq≡5 mod8. x+1=r pq is divisible by 5 because e=2 mod4, and p,q>5. It is also 2 mod3, while pq≡2 mod3 (3∤h). Thus r≡5 mod8,r≡0 mod5,r≡1 mod3. In particular **r≡85 mod120**.
* v2(h)=1: exactly one of k,k+1 is even. The corresponding prime cannot be 5 mod8, as that would require v2(ord(2))=2 by Euler's criterion and v2(p−1)=2. Its coefficient is divisible by four, its residue 1 mod8. Call the odd-coefficient prime O; it is 3 or 7 mod8, and its sign s_O is −1 or +1 respectively (Euler criterion, v2(O−1)=1). By (A), O's full cofactor is r mod8, hence r≡3 mod8 when s_O=−1, or 1 mod8 when s_O=+1. Also the prime V≡2 mod3 is unique (the other is 1 mod3 and has coefficient divisible by 3). By (A), V's full cofactor is r mod3. Since x≡−1 mod3, this gives r≡0 for s_V=−1 and r≡2 for s_V=+1.

| sign at O | sign at V | r mod24 |
|---|---|---:|
| −1 | −1 | 3 |
| −1 | +1 | 11 |
| +1 | −1 | 9 |
| +1 | +1 | 17 |

Same-odd-order pairs require r≥17, same-even h=2 mod4 requires r≥3, and h=0 mod4 requires r≥85. Opposite signs require r≥3,9,11,17 as indicated. No residual pair has r=1.

Equation (A) implies

    2^(h/2) >= (r−2/h) p q − 1.                            (B)

For same signs the sharper equality is 2^(h/2)=r p q+s. Thus in [a,b] the residual mutual pair needs 2^(h/2)≥(3−2/h)a(a+h)−1. For any fixed C<2log2 3 and sufficiently large a, **W≤4log2 a+C excludes all mutual 2-cycles**, using the Director theorem to reduce to the residual pair. This does not exclude longer even cycles. For the individual same-sign types additive constants improve to 2log2 17 and 2log2 85 as applicable.

## 3. Primitive cyclotomic factor strengthening

For a true order j put Phi=Phi_j(2). Any prime divisor ell of Phi with smaller order f=ord_ell(2)<j is nonprimitive only when j=f ell^v,v≥1, in which case v_ell(Phi)=1. Apply odd-prime LTE to v_ell(2^n−1) (zero unless f|n, then v_ell(2^f−1)+v_ell(n/f)) and Möbius inversion of 2^n−1=product_{d|n}Phi_d(2). The constant term in the divisor sum contributes only at j=f; the remaining v_ell sum is supported at j/f=ell^v and equals 1. Since f|ell−1, such ell is the largest prime divisor of j, so there is at most one. Let c_j be this prime or 1, and C_j=Phi_j(2)/c_j. Every prime factor of C_j has order j, hence is 1 mod lcm(2,j)=h.

For a pair of the same true order j, p q divides C_j and phi(j)=phi(h). From the standard product expansion,
    
    Phi_j(2)=2^phi(j) product_{d|j}(1−2^(−d))^mu(j/d) < 4*2^phi(j).

The factor bound follows since the reciprocal product over any finite set of positive d is <4 (factor at 1 is 1/2, product over finite d≥2 is >1−sum_{d≥2}2^(−d)=1/2). Hence **phi(h)>2log2 a−2** for a same-true-order residual pair. This excludes 5|h in W≤(5−eps)log2 a and 5*7*11|h in W≤(6−eps)log2 a, without ruling out opposite signs.

A sharper effective test needs no factoring of C_j. With M=C_j/(pq), we have M=1+J h for J≥0. Since pq≡1+h mod2h and pq≡−1 mod3,
    
    J mod2 = 1 if C_j≡1 mod2h, else 0;
    J h ≡ −C_j−1 mod3.

Let J0 be the least nonnegative integer satisfying both congruences (mod6). Then **C_j≥a(a+h)(1+J0 h)**. Thus unless C_j≡1+h mod2h AND C_j≡2 mod3, another primitive factor is mandatory and improves the threshold by at least h+1.

For example, write h=2^v u with u odd,v=1 or 2. For same true order j=u,2u,4u as allowed, Phi_j(2) is Phi_u(2),Phi_u(−2),Phi_u(−4) respectively. If u has a repeated prime, D=u/rad(u)≥5 (3∤h), then Phi_u(X)=Phi_rad(u)(X^D) and each value is 1 mod 2^D. If c_j≡1 mod 2^(v+1), in particular c_j=1, then C_j≡1 mod2h and the extra-factor condition follows. Also Phi_u(±2) mod3 is obtained by substituting −1 or 1, and Phi_u(−4) by substituting −1; Phi_u(−1)=1 for u>1 odd, Phi_u(1)=1 except u a prime power (then equals that prime). Hence many squarefree u also satisfy the extra-factor test.

For opposite signs j=u and 2u, C_u and C_(2u) are coprime, dividing x−1 and x+1. When c_u=c_(2u)=1, both cannot themselves be the pair p,q: Phi_u(2)−Phi_u(−2) is divisible by 4, since even-degree terms cancel and odd-degree powers contribute a multiple of 4. But h=2 mod4. More generally if one nonprimitive c exists, necessary for both cofactors to be 1 is |C_u−C_(2u)|=h (direct exact test). Thus when the latter fails, at least one primitive cofactor is ≥h+1 and max(C_u,C_(2u))≥a(h+1); also C_u C_(2u)≥a(a+h)(h+1).

## 4. Infinite near-square exclusions (Ridout)

Use the classical S-adic Roth/Ridout theorem (D. Ridout, "Rational approximations to algebraic numbers", Mathematika 4 (1957),125–131, DOI 10.1112/S0025579300001182; and "The p-adic generalization of the Thue-Siegel-Roth theorem", Mathematika 5 (1958),40–48, DOI 10.1112/S0025579300001339): for fixed real algebraic irrational alpha, fixed finite set S of primes, and eta>0, only finitely many distinct reduced fractions P/Q satisfy
    |alpha−P/Q| product_{l in S}|P Q|_l < max(|P|,Q)^(−2−eta).
In particular powers-of-two denominators admit only finitely many approximations with error <Q^(−1−eta) (bounded ratio P/Q, shrink eta to absorb constant). This is an ineffective finiteness input; no moving-target variant or varying quadratic field assumed.

**Theorem 1 (same true order).** For fixed C>0,0≤theta<1/2, all sufficiently large a, no two distinct primes p,q≥a with |q−p|≤a^theta have the same true order and h=lcm(2,ord_p(2))≤4log2 a+C.

Proof: their common sign s gives x−s=r p q with integer positive odd r≤2^(C/2)+1/a². Along an infinite countersequence take r and e mod2 fixed. Write e=h/2=2j+epsilon,A=2^epsilon,Y=(p+q)/2,Delta=q−p. Then
    (Y/2^j)^2=A/r+(Delta²/4−s/r)/4^j.
Here 2^j is comparable to a: x≥a²−1 and x≤2^(C/2)a². Thus rational Y/2^j approximates fixed alpha=sqrt(A/r) with error O(a^(2theta−2)), strictly smaller than (2^j)^(−1−eta) for suitable eta>0. If alpha irrational, reduction leaves a power-of-two denominator, and Ridout forbids infinitely many such fractions. If alpha rational, either equality or distance≥1/(den(alpha)*2^j), so eventually equality necessary. Equality requires r Delta²/4=s. Since Delta is nonzero even, the only possibility r=1,Delta=2,s=1. In that case x=p q+1=((p+q)/2)^2, so e even. But s=1 forces true order e odd. Contradiction. This proves the theorem, including fixed additive widths of arbitrary size, not only the constants in Section 2.

More generally, for same-sign pairs with |Delta|=O(log a),h≤(8−eps)log2 a, the squarefree part of r must tend to infinity along any infinite sequence with a→∞. Write r=D u², fix bounded squarefree D and epsilon=e mod2 along a subsequence, apply same argument to uY/2^j and alpha=sqrt(A/D). Its squared error is (r Delta²/4−s)/(D 4^j)=O(log² a/a²), since x=r p q+s. The denominator 2^j≤a^(2−eps/4); the error is O((2^j)^(−1−eta)) for some eta>0. Rational equality excluded as above. This is a genuine asymptotic restriction even for unbounded cofactor r.

**Theorem 2 (opposite signs).** In (A), h=2e with e odd,t=−s. Set
    c=r h+2t,z=c h/2,v=c(q−h/2)−t.
The exact identity is
    v²=z²+1+2 z x.                                        (C)
Multiply x=(r p+2t k)q+t by h to get h(x−t)=c q²−(c h+2t)q, then complete square. In particular z is positive even. For W≤(6−eps)log2 a,z cannot be a square for all sufficiently large a. For W≤(16/3−eps)log2 a, the squarefree part of z must tend to infinity along every infinite sequence of such pairs with a→∞.

Proof: put j=(e+1)/2 so 2x=4^j and h=4j−2. From (B), z=O(h² x/a²) (as r≥3). If h≤C log2 a then z=O(j² 2^((2−8/C)j)). In the C<6 range choose beta<2/3 with z=O(2^(beta j)). For square z, (C) gives positive difference between v² and (sqrt(z)2^j)^2 equal z²+1. Dividing by sqrt(z)2^j gives O(z^(3/2)2^(−j))=o(1), contradicting the next-square gap. For C<16/3 choose beta<1/2. If z=D u² with bounded squarefree D, pass to fixed D>1 (D=1 already handled), alpha=sqrt(D),P=v,Q=u 2^j. Equation (C) gives
    0<|P/Q−alpha|=O(z 2^(−2j)).
Since v odd (z even), cancelling gcd leaves entire 2^j factor in Q. Thus left side in Ridout with S={2} is O(2^(-(3−beta)j)), and height O(2^((1+beta/2)j)). For beta<1/2 choose eta>0 with (2+eta)(1+beta/2)<3−beta. Ridout excludes infinitely many distinct approximations, and convergence to irrational alpha ensures distinctness along a subsequence. Restriction on squarefree part is essential; applying fixed-target Ridout to varying sqrt(z) would not be justified.

## 5. Exact bounded cofactor certificate, not a literal scan

Equations (A),(C) give complete parameter search over h and positive odd r. For same sign s use
    D=h²+4(x−s)/r=(2p+h)²
when r divides x−s, recover p=(sqrt(D)−h)/2. For opposite signs use D'=z²+1+2zx, recover q=h/2+(sqrt(D')+t)/c and p=q−h. Keep p>5,p≡1 modh and divisibility. These are necessary arithmetic conditions even without exact order or primality. Exact GMP implementation tests all sign/odd-r choices, filtering by proven square residues only, not probabilistic primality. No arithmetic candidate survived (so primality tests unnecessary):
    
    H=8192 R=65535 same=111771648 opposite=89391104 exact_square_tests=31438 arithmetic_candidates=0 undecided=0

The excluded h are 3|h (outside this lane) and 8|h (proved impossible). Covers huge prime scales without a prime-factorization or triangular-block scan. For an explicit consequence, every residual pair with h≤8192,W≤4log2 a+31 has r≤65535 for sufficiently large a by (B) (indeed 2^15.5<65535). Not all-exponent proof. Eight local strict Lean declarations verify scalar identities and residue tables with only standard axioms (not number-theoretic hypotheses or Ridout).

Reproduction: [equal_order_cofactor141.cpp](../sims/equal_order_cofactor141.cpp), [EqualOrder141.lean](../sims/EqualOrder141.lean), local g++/GMP and Lean 4.36.0-rc2 --trust=0. Independent push CI head cdbd5b9cf9461fdebd9cc709a03aef27c1207a07 on ci/agent141. Scope: new cofactor restrictions and rigorous partial arithmetic exclusions; larger-order and variable-squarefree opposite-sign cases, longer even cycles, and original triangular-block question remain open.
