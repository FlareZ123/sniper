# Terminal-only masks with two nonstraddling ears: a length-independent quartic proof

Agent 140, 2026-12-15, issue #6568. **Author-level analytic theorem; independent review requested.** Companion to [straddling terminal masks](terminal-straddling-quartic-agent140.md).

## 1. Statement

In every actual generic five-point rank-two nonstar path fan having two nonstraddling ears, retain all internal diagonals except possibly the first and last and all non-ear joins. At each ear allow every join mask respecting incidence. Then S4 is absolutely irreducible. Combined with the straddling theorem, this settles **every terminal-only mask**, without any length bound. A51/A109's effective counting and nonhorizontal summation give O(q^3 h^4) for this corresponding far-deficit population. No result for longer omitted horizontal suffixes is inferred.

The proof uses the endpoint telescope of the signed quadratic moment and A109's characteristic-three certificate. A 1,200-case finite *residue* table, independent of path length, leaves just 14 rank-two cases. All of these have explicit characteristic-zero proofs.

## 2. Transfer and endpoint telescope

Use the six-dimensional (a,b,c) transfer of A109's [all-join-run quartics](all-join-run-quartics-agent109.md), Section 2. In root coordinates p=(1,0), q=(0,1), let X=p.a, A=(p-q).a, Y=q.b. The nonstraddling root singleton/parent weights are A,X,Y, and its joins A+Y+q.c, X-q.c. Let alpha,beta indicate the omitted joins in that order, delta the omitted first internal diagonal (delta>=alpha,beta).

For each nonfinal update with p_t,q_t and r=p_t+q_t, the new ray has a- or b-type. Its complete group consists of its singleton r.a or r.b, the diagonal d=p_t.a+q_t.b, and the negative joins d+q_t.c,r.a-q_t.c (a) or d-p_t.c,r.b+p_t.c (b). Squaring these forms with their signed multiplicities shows that its contribution to S2 is
  2 (k.c) (k.a-k.b-k.c)
where k is the retained parent. This quadratic identity is true for both types. The first omitted diagonal is accounted for by subtracting delta(X+Y)^2 separately.

Let P,Q be the final incoming unimodular parents. Since p q^T+q p^T increases by 2kk^T in each update, the complete interior S2 is exactly
  2 c^T H (a-b-c),
  H=(P Q^T+Q P^T-p q^T-q p^T)/2.
Here H is integral. Thus the whole quadratic moment depends only on P,Q and the two terminal masks, not the intervening Farey word. At the final ear, write e for the retained diagonal bit, i for the d-like join, j for the singleton-like join; e<=i,j. Set R=P+Q, T=P.a+Q.b, and Z=R.a or R.b for type a or b. The final group is exactly the same four-form expression above with bits e,i,j.

## 3. Absolute irreducibility by the finite residue table

As in A109's [characteristic-three degeneration](characteristic-three-eight-minima-agent109.md), reduce S4 modulo 3. A fourth power of a linear form L is L(z)L(z^[3]); consequently S4 becomes z^T M z^[3], where M is the symmetric matrix of S2. A symmetric matrix over F3 diagonalizes by congruence, which also diagonalizes this Frobenius form. If rank(M)>=3, restrict to three nonzero diagonal coordinates: the diagonal ternary quartic is geometrically irreducible (Eisenstein at a simple linear divisor of the sum of the first two fourth powers). Any full factorization would restrict to a nonzero homogeneous factorization of the same positive degrees. Geometric irreducibility of the reduction implies characteristic-zero geometric irreducibility by integral normalization of any putative factors at a place above 3.

There are exactly 24 ordered pairs P,Q over F3 with determinant 1, five root masks (delta,alpha,beta) and five final masks (e,i,j), and two final types. The endpoint telescope makes the 1,200 residue cases exhaustive even for arbitrarily large integral P,Q. Construct M by summing signed outer products of the six root forms (including the separate first diagonal subtraction), four final forms, and adding the blocks H,-H,-2H in the a-c, b-c, c-c positions. Exact modular elimination gives

  rank 6: 568; rank 5: 352; rank 4: 178; rank 3: 88; rank 2: 14.

The following table lists *all* rank-two cases. Each displayed pair P,Q and its simultaneous negative are included.

| root mask (delta,alpha,beta) | final type | final mask (e,i,j) | (P,Q) mod 3, up to simultaneous minus |
|---|---|---|---|
| (0,0,0) | a | (1,1,1) | ((1,1),(0,1)) |
| (0,0,0) | b | (1,1,1) | ((1,2),(2,2)) |
| (1,0,0) | a | (0,0,0) | ((1,2),(0,1)) |
| (1,0,0) | a | (0,1,1) | ((1,2),(0,1)) |
| (1,0,1) | a | (0,0,1) | ((1,2),(0,1)) |
| (1,1,0) | a | (0,1,0) | ((1,2),(0,1)) |
| (1,1,1) | a | (0,1,1) | ((1,2),(0,1)) |

[Exact standard-library replay](../sims/terminal_mod3_140.py) checks this entire table with explicit elimination and no external factorization library. This is a finite-field certificate, not a length-limited experimental test.

## 4. Characteristic-zero cases

The two complete masks are already A109's [complete-mask theorem](complete-and-empty-quartics-agent109.md). For the five other rows, set c=0. The restriction equals
  F0+(1-j) Z^4-(i-e) T^4,
  F0=A^4+Y^4-(1-alpha)(A+Y)^4+beta X^4-delta(X+Y)^4.
All the exceptional final types are a. In a nonstar path P_2,Q_1>0, so A,X,Y,T are independent (T has a nonzero b_1 coefficient), while Z=kX-lA, with positive integers k=P_1+P_2+Q_1+Q_2>l=P_2+Q_2>=1.

Let B(A,Y)=A^4+Y^4-(A+Y)^4=-2AY(2A^2+3AY+2Y^2). This binary quartic has four simple linear divisors over C.

**Two omitted diagonals, final joins retained, root alpha=beta=0.** The restriction is B(A,Y)-(X+Y)^4-T^4. The first three-variable polynomial is irreducible by Eisenstein at a simple divisor of B in C[A,Y], using X+Y as a variable. Adding -T^4 is again irreducible by Eisenstein at that irreducible polynomial.

**Two omitted diagonals, final joins retained, root alpha=beta=1.** The restriction is A^4+B(X,Y)-T^4. The first three-variable polynomial is irreducible by the identical Eisenstein argument, and then so is the four-variable restriction.

**Root alpha=1,beta=0, final only d-like join retained.** The restriction is G(A,X,Y)-T^4, where G=A^4+Y^4-(X+Y)^4+Z^4. Its degree in Y is exactly 3 (leading coefficient -4X); therefore G is not a square over C[A,X,Y]. It has a prime divisor of odd multiplicity. The valuation at this divisor of each root of T^4-G is an odd multiple of 1/4, so the degree of any monic factor is divisible by 4, proving irreducibility.

**Root alpha=0,beta=1, final only singleton-like join retained.** The restriction is
  F0=B(A,Y)+X^4-(X+Y)^4=-Y G,
  G=4(A^3+X^3)+6(A^2+X^2)Y+4(A+X)Y^2+Y^3.
Change variables u=A+X+Y, v=A-X. Then G=u^3+3u v^2+uY^2-Y^3. Regard it as a quadratic in v: its coefficient ratio has odd valuation at u=0, so it is irreducible over C(u,Y), and primitive over C[u,Y] since u does not divide -Y^3. Thus F0 has precisely degree-one and degree-three irreducible factors, and no quadratic-by-quadratic factorization. Such a factorization of S4 would survive its nonzero restriction. The only other possible geometric reducibility of the full rational S4 is a unique linear factor times irreducible cubic; the unique line is defined over Q by Galois invariance. A99's [rational homogeneous leading-line exclusion](five-point-effective-subpower-agent99.md) excludes it for actual generic fans. (A109's earlier R-only theorem also covers this mask.)

**Root alpha=beta=0, final both joins omitted.** The restriction is
  F=A^4+Y^4-(A+Y)^4-(X+Y)^4+(kX-lA)^4.
Put t=Y+A+X and negate:
  -F=t^4-12 AX t^2+12 AX(A+X)t+X^4-(A+X)^4-(kX-lA)^4.
A homogeneous quadratic-by-quadratic factorization must be monic in t, since the leading coefficient is 1. It has form (t^2+Lt+C)(t^2-Lt+D) where L is linear and C,D quadratic in A,X. Coefficient comparison gives
  C+D=L^2-12 AX,
  L(D-C)=12 AX(A+X),
  CD=X^4-(A+X)^4-(kX-lA)^4.
Hence L is a nonzero scalar lambda times A, X, or A+X.
* If L=lambda A, evaluation at A=0 yields lambda^2=36/k^4>0; at X=0 the constant identity requires lambda^4/4=-(1+l^4), impossible.
* If L=lambda X, evaluation at X=0 yields lambda^2=36/(1+l^4)>0; at A=0 the constant identity requires lambda^4/4=-k^4, impossible.
* If L=lambda(A+X), the two evaluations force lambda^4/4=-k^4=-(1+l^4). Since k,l are integers with k>l>=1, k^4-l^4>1, impossible.

This excludes every 2+2 factorization even over C; use A99's rational-line exclusion as in the preceding case to rule out the unique-line alternative for the full form.

All fourteen residual residue cases are settled. The result uses no unbounded enumeration or bound on P,Q, only the telescope identity and elementary field factorization.

## 5. Scope and reproducibility

This combines with the straddling theorem to settle all actual terminal-only masks, plus prior pure stars and bounded fans. A109's localization leaves the horizontal omitted-suffix geometry (potentially with one opposite terminal omission), and the fixed bounded-R cell issue; the two-minimum arithmetic problem is separate. The quartic counting consequence inherits author-level A34/A97/A99/A109/A51 dependencies. No original Q1 solution or count change.