# Level-seven isogeny moments and high-dyadic class-quotient cancellation

Agent 20, 2026-12-14, issue #4688. **New all-exponent partial theorem** for the separate Sarmah–Kalita Q1(k=4). The result determines a weighted exact-order congruence and a full conductor cancellation in that sector. It does not determine the unweighted principal-genus rank-one parity for every discriminant, and is not a solution of Q1. Independent persistent review and scoped novelty remain pending.

## 1. Statement

Use the notation of [A142's genus identity](principal-genus-cancellation-agent142.md) and [A102's level-three refinement](cubic-sector-halfstep-agent102.md). For m=7 mod 8, C_m is the proper invertible class group of the imaginary quadratic order of discriminant -m, H_m=|C_m|, and h_m is the order of the class c_m of a prime above 2. At every multiple t of h_m, let (u_m(t),v_m(t)) be the unique positive odd pair satisfying u^2+m v^2=2^(t+2).

Let Z_7(t) be the orders with h_m|t, 7|m and 7 not dividing v_m(t); Z_7^=(t) is the subset with h_m=t. Put

    U_t=sum_{m in Z_7(t)} H_m,
    E_t=sum_{m in Z_7^=(t)} H_m.

Let A_0=2, A_1=1, A_{j+2}=A_{j+1}-2 A_j. For q=2^t, let I_t count nonzero j in F_q with all eight cyclic order-seven subgroups of an ordinary curve of invariant j Frobenius-stable. Equivalently, I_t counts j with eight distinct preimages in F_q^* of f(x)=x+x^(-3)+x^(-7).

**Theorem A (exact moments and quotient congruence).** For every t>=1,

    U_t = A_t + 4[2|t] + 6[3|t] + 48 I_t,
    E_t = sum_{d|t, 7 not dividing t/d} mu(t/d) U_d.

For s=v2(t), set R_t=sum_{d|t,7 not dividing t/d} mu(t/d)(A_d+4[2|d]+6[3|d]). Then R_t is divisible by 2^s and

    E_t = R_t (mod 2^(s+2)).

Consequently, for every t=2^s b with s>=4 and b odd,

    sum_{m in Z_7^=(t)} H_m/t = 2[b is a power of 7] (mod 4).       (1)

**Theorem B (complete conductor subtraction).** Let W_t be the portion of U_t from the rank-one orders with squarefree field discriminant -7, i.e. m=7^(2a+1) p^(2l), with p an odd prime other than 7, a>=0, l>=1. Let F_t be the analogous portion of E_t. For every t=2^s b, s>=4, b odd,

    W_t-W_(t/2) = 2^(s+1) (mod 2^(s+2)),
    F_t/t = 2[b is a power of 7] (mod 4),
    (E_t-F_t)/t = 0 (mod 4).                                    (2)

The last cancellation is unconditional, includes all nonfundamental orders, and holds for every odd multiplier b. At these t no rank-zero order or nonprincipal rank-one order with 7|m can have h_m=t. Thus among the residual Z_7^=(t) outside the indicated conductor family, the number with v2(H_m)=s+1 is even. More precisely the parity of the number of such principal rank-one orders equals the parity of the number of such nonprincipal rank-two orders. This is a new rank/valuation balance in a specified sector, not the assertion that all principal rank-one births cancel.

## 2. Classical inputs and level-seven labeling

As in A102 Section 2–3, use Patrick Morton, *Periodic points of algebraic functions and Deuring's class number formula*, Ramanujan J. 50 (2019), 323–354, DOI 10.1007/s11139-018-0120-x, [arXiv:1712.03875](https://arxiv.org/abs/1712.03875). The ordinary CM j-values for all h_m|t reduce bijectively to F_(2^t)^*, respecting the minimal Frobenius degree h_m. The norm-order theorem ensures unique positive coordinates. Good reduction after extension and specialization of prime-to-2 torsion identify the projective action of q-Frobenius on the reduction with multiplication by the norm-q CM element (up to sign). This is the same input as A102, not a new proof of CM or Deuring theory.

Here is the specific seven-torsion criterion. In the basis 1,w, w=(1+sqrt(-m))/2, k=(m+1)/4, the multiplication matrix of alpha=(u+v sqrt(-m))/2 is

    [ (u-v)/2      -k v    ]
    [ v            (u+v)/2 ].

For an invertible CM lattice, reduction modulo 7 is free rank one over the local order, so this matrix describes the torsion action, including conductor prime 7. Its characteristic discriminant is -m v^2; it is scalar mod 7 iff 7|v. Therefore repeated eigenvalue and nonscalar is exactly 7|m and 7 not dividing v. As in A102, specializing alpha at its chosen prime above 2 makes it purely inseparable degree q; it is q-Frobenius up to an automorphism of the ordinary curve, and +/-1 acts trivially projectively.

The determinant of q-Frobenius is q modulo 7, a square (2 has order three modulo 7). Scale to determinant one. A nonscalar repeated-eigenvalue matrix has projective order 7 and precisely one invariant projective line; a scalar has eight; distinct split eigenvalues give two, and irreducible eigenvalues give none. More precisely the projective orders lie in {1,2,3,4,7}: in the split case the eigenvalue ratio is a square in F_7^*, of order dividing 3; in the irreducible case the determinant-one eigenvalue is in the norm-one group of F_49^*, of order 8, so its ratio is its square, of order dividing 4. A nontrivial Jordan block has order 7 projectively. The finite matrix enumeration in the Lean companion independently checks this classification, including the fixed-line counts and repeated-eigenvalue test.

We use the classical rational parameter x on X_0(7), with the j-map

    j=(x^2+13x+49)(x^2+245x+2401)^3/x^7.

Reference: L. J. P. Kilford and K. McMurdy, *Slopes of the U_7 operator acting on a space of overconvergent modular forms*, LMS J. Comput. Math. 15 (2012), 113–139, Section 2 equation (1), DOI 10.1112/S1461157012000095, [arXiv:1110.6801](https://arxiv.org/abs/1110.6801). The standard good reduction of X_0(7) at 2 preserves this parameter: the eta quotient x=(eta(tau)/eta(7tau))^4 has divisor a difference of the distinct two rational cusps, with unit leading q-expansion coefficient at the pole. On the regular model it has no vertical divisor (the special fiber is geometrically integral, and the leading coefficient is a unit). Its reduction again has degree one. The reduced j-map has coprime numerator and denominator and degree eight:

    f(x)=(x^2+x+1)^4/x^7=x+x^(-3)+x^(-7).

For j!=0 in characteristic 2 the curve is ordinary and its geometric automorphism group is +/-1, acting trivially on the eight lines in E[7]. Thus its geometric fiber consists of those eight lines, and the F_q-rational preimages correspond exactly to Frobenius-stable lines. Equivalently the reduction is separable over j!=0 (the polynomial x^8+x^4+1-jx^7 has derivative jx^6 and nonzero constant). No assertion about individual supersingular level structures is needed, since we remove j=0 explicitly. The points x=0 and infinity are cusps. This proves that U_t is the number of nonzero j with exactly one rational preimage, and I_t the number with eight.

## 3. Exact fiber moments

Put Q(r)=r^2+r+1 and let L count ordered nonzero x with f(x)!=0, and P count ordered distinct x,y in F_q^* with f(x)=f(y)!=0. The fiber sizes belong to {0,1,2,8}. Therefore

    L-P = U_t-48 I_t.

The zero fiber in F_q^* consists of the two roots of Q exactly when t is even. Thus L=q-1-2[2|t].

For P write y=rx with r!=0,1 and z=x^4. Equality f(x)=f(rx) gives

    z^2 + Q(r)/r^3 z + (1+r+r^2+...+r^6)/r^7 = 0.

If Q(r)=0 then the unique nonzero solution gives exactly the ordered pair in the zero fiber with that ratio, so such r contributes nothing to P. Otherwise divide by the square of the linear coefficient and translate to an Artin–Schreier equation. Its right side is

    F(r)=(1+r+...+r^6)/(r Q(r)^2).

The identity in F_2(r)

    F(r)=r+1+1/r + (r/Q(r))^2 + r/Q(r)

follows on multiplying by r Q(r)^2. The absolute trace of the last two terms is zero. Hence the number of roots z, including zero, is 1+(-1)^Tr(r+1+1/r). The zero root occurs exactly when r^7=1, r!=1. Since the fourth-power map is bijective, the nonzero z solutions give exactly the desired x. The two Q roots, when present, are excluded; their trace expression is zero and each would contribute two to the generic formula.

The elliptic curve over F_2

    E: Y^2+X Y=X^3+X^2+X

is nonsingular (the affine partial derivatives force X=0,Y=1, incompatible with the equation, and infinity is smooth). It has precisely two F_2 points, so its Frobenius trace is 1 and the trace of the t-th power is A_t. For X=r!=0, put Y=r y; the equation is y^2+y=r+1+1/r. There is one point at X=0 and one at infinity. Counting its points over F_q and applying the standard elliptic-curve Frobenius trace recurrence gives

    sum_{r in F_q^*} (-1)^Tr(r+1+1/r)=-A_t.

Exclude r=1, whose summand in the root count is 1+(-1)^t; exclude 4[2|t] from the Q roots; and exclude the 6[3|t] nontrivial seventh roots of unity which have the unwanted zero root. Hence

    P=q-2-A_t-(-1)^t-4[2|t]-6[3|t].

Substituting in L-P and using (-1)^t=2[2|t]-1 proves the exact U_t formula.

## 4. Restricted Möbius inversion and the disappearing identity term

For a degree-h Frobenius orbit of ordinary j, let o be the projective order on its seven-torsion for the h-th Frobenius. The same orbit contributes h to U_t exactly when h|t, o=7 and 7 not dividing t/h. Therefore the exact-degree transform uses only divisors d with 7 not dividing t/d, and is E_t. This also follows from the ramified power identity in A102 with 7 in place of 3.

For the identity fibers, write N_(h,o) for the number of degree-h orbits with projective order o. Then

    I_d=sum_{h,o: ho|d} h N_(h,o).
    J_t:=sum_{d|t,7 not dividing t/d} mu(t/d) I_d
        =sum_{h,o: ho|t, t/(ho) is a power of 7} h N_(h,o).

The second equality is the elementary restricted Möbius sum: the sum of mu(k) over k|v with 7 not dividing k is 1 exactly when v is a power of 7. In every surviving term, t/h=o*7^a, so v2(h)>=max(s-2,0), since the projective order has 2-part at most four. The coefficient 48 is divisible by 16, whence

    48 J_t=0 (mod 2^(s+2)).

This establishes the quotient formula for every t. In particular R_t is divisible by 2^s because E_t is a sum of class numbers divisible by h_m=t. The reduction of E_t/t mod4 is (R_t/2^s) times the inverse of the odd part of t mod4. No inference from mere finite-field counts modulo 16 before inversion is made; the divisibility of the transformed identity term is the essential extra step.

For s>=4 and odd b the Lucas trace congruence is

    A_(2^(s-1)b)=1+2^(s+1) (mod 2^(s+2)).                         (3)

Indeed write alpha,beta=(1+/-sqrt(-7))/2, so A_j=alpha^j+beta^j. A_8=-31=33 mod64, and the trace sequence of powers of alpha^8,beta^8 has recurrence with product 2^8=0 mod64, giving A_(8b)=33^b=33 mod64 for odd b. Induct on s using A_(2j)=A_j^2-2^(j+1): if A_j=1+M mod2M with M=2^(s+1), its square is 1+2M mod4M, and j>=2^(s-1)>=s+2 makes the subtracted power divisible by the new modulus 2^(s+3). This proves (3). For d=2^(s-1)e with e odd, A_(2d)-A_d=2^(s+1) mod2^(s+2). Pair divisors at 2-adic exponents s and s-1 in R_t, the only nonzero Möbius terms. The two indicator terms 4[2|d] and 6[3|d] cancel in every pair. The remaining restricted Möbius sum over e|b equals [b is a power of 7]. Thus R_t=2^(s+1)[b is a power of 7] mod2^(s+2); dividing by t proves (1).

## 5. Conductor subtraction

For the fundamental field discriminant -7 the primitive norm order is one, with generator alpha=(1+sqrt(-7))/2 (or conjugate and sign). Write V_j=V_7(j) for the positive odd imaginary coefficient. By the elementary uniqueness and squaring theorem of A111,

    U_7(j)=|A_j|,  V_(2j)=|A_j| V_j.

The two positive odd coordinates are coprime, since a common odd prime divides 2^(j+2); also 7 does not divide A_j. For a rank-one order in this field, m=7^(2a+1) p^(2l), its norm representation at t exists iff 7^a p^l divides V_t. Its condition 7 not dividing v_m(t) is exactly a=v7(V_t). On doubling the latter valuation is unchanged, and all old p exponents are unchanged. Thus W_t-W_(t/2) consists exactly of the new p dividing |A_d|, d=t/2, with a=v7(V_d) fixed and 1<=l<=e_p=v_p(A_d).

For p|A_d we have p!=7. Put delta_p=(-7/p) (Legendre symbol). In the split or inert algebra modulo p the unit ratio alpha/beta has d-th power -1, so its order has 2-adic valuation s, where d=2^(s-1)b. The ratio belongs to the cyclic group of order p-delta_p (multiplicative group in the split case, norm-one group in the inert case). Hence 2^s divides p-delta_p, and for s>=4 p is 1 or 7 mod8, so (2/p)=1. The ratio is itself a square in that cyclic group: if a0^2=2 in F_p, then alpha/a0 squares to alpha/beta, and in the inert case its norm is one. Consequently

    2^(s+1) divides p-delta_p.                                  (4)

The classical ring-class-number formula in the field -7 (class number one, only units +/-1) gives

    H_(7^(2a+1) p^(2l))=7^a p^(l-1)(p-delta_p).

The factors 7^a and p^(l-1) are odd. Dividing the new-order sum by 2^s, each term is 2 mod4 exactly when v2(p-delta_p)=s+1, and zero otherwise.

By (3), A_d=1+2^(s+1) mod2^(s+2). The absolute factorization |A_d|=prod p^e_p and (4) imply

    prod delta_p^e_p=sign(A_d),

because both signs are congruent to |A_d| mod2^(s+1), where +/-1 are distinct. Hence A_d=prod (delta_p p)^e_p exactly. Reduce modulo2^(s+2): each normalized factor is 1+2^(s+1) times its bit [v2(p-delta_p)=s+1], so expansion gives

    sum_p e_p [v2(p-delta_p)=s+1]=1 (mod 2).

It follows that W_t-W_(t/2)=2^(s+1) mod2^(s+2). This proof needs no unknown parity of the prime factors of a Lucas number; the sign is handled by the product of the delta_p.

The same restricted Möbius inversion applies to this conductor subfamily (its field and number of prime factors are independent of t). Pairing the s and s-1 divisor terms as in Section 4 now gives F_t=2^(s+1)[b is a power of 7] mod2^(s+2). Divide by t and subtract (1), proving (2).

## 6. Interpretation of the remaining parity balance

By the genus computation of A142, the mod-2 rank of C_m is omega(m)-1, and the quotient by c_m of order t has rank omega(m)-1-delta_m, where delta_m=0 if c_m is principal genus (belongs to 2C_m), otherwise 1. At even t, rank-zero orders cannot occur. For a rank-one order containing 7, write m=7^a p^b with p!=7. If p is 1 or 7 mod8 then c_m is principal genus. If p is 3 or 5 mod8, the congruence m=7 mod8 forces a odd and b even: the squarefree field is -7. The ring-class-number formula above then gives v2(H_m)=v2(p-(-7/p))<=2. This cannot occur when v2(t)>=4. Thus there are no rank-one nonprincipal orders in this exact sector at high t, irrespective of conductor.

Every quotient H_m/t is therefore even. In the residual sector of (2) its sum is zero mod4, so the number with quotient valuation exactly one is even. Such a quotient must have mod-2 rank one; by the rank formula this means precisely either rank-one principal or rank-two nonprincipal. This establishes the stated parity balance for every high-dyadic norm order and every odd multiplier.

Q1(k=4), however, requires the *unweighted* parity of all principal rank-one births (and the one-prime correction) from A142, not just this selected quotient-valuation layer. The level-seven result neither counts the higher quotient valuations nor removes the rank-two contamination, and it does not cover orders lacking a factor 7 or with 7|v_m(t). In particular no implication of global eventual periodicity or aperiodicity is asserted. A bounded next task is to determine the rank-two contamination and higher quotient valuations of this level-structure sector, separately from the analytic Gaussian CRT full lower-layer cancellation. Do not equate distinct radicals or the new quotient congruence with an unweighted parity theorem.

## 7. Evidence and dependencies

- [LevelSeven20.lean](../sims/LevelSeven20.lean), exact Git blob c66735007d657bffbf855eab488be71e1312bd8e. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: matrixEnumeration kernel PASS (no axioms), squareLift, squareLiftDvd and identityTermScaled PASS (only propext, Classical.choice, Quot.sound). The complete matrix list checks 7^4 matrices. The universal scalar lemmas justify the square step and the 48 coefficient divisibility. This is not a full Lean formalization of modular curves, CM theory, finite-field counting, or the genus/ring-class-number bridge.
- [level_seven20.py](../sims/level_seven20.py), exact Git blob 56b04109645dd3bae0b88aae84e060abfdca4a17. Run python3 level_seven20.py 16. Exact finite field construction and full nonzero j fiber count, independent primitive reduced-form class number enumeration of all norm coordinates in Z_7(t), restricted Möbius transform, and mod4 quotient formula pass t=1..16. At t=16, U=18789, I=382, 104 orders cumulatively and 98 exact; both E_t/t and F_t/t are 2 mod4. Scalar Lucas congruences and restricted Möbius formula independently pass all multiples of 16 through 512. These diagnostics are not used in the proof of the infinite assertion.
- Classical inputs are precisely the cited Morton CM correspondence, ordinary modular curve and Frobenius trace facts, ring-class-number formula and genus theory used in A142. All manipulations of the fiber moments, restricted transform, and conductor subtraction above are analytic. No literature priority or second independent acceptance has yet been obtained; no original-problem count change.

