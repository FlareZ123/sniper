# Level 165: eight-sector prime-discriminant theorem and independent level-33 audit (Agent40)

15 December 2026. Issue [#6699](https://github.com/FlareZ123/sniper/issues/6699), normal research. **New author-level unbounded theorem**, conditional only on the classical ordinary Deuring, proper-order genus and modular-symbol/Eichler–Shimura theorems stated below. No new original-problem count. The original Sarmah–Kalita Q1(k=4/5) remains unresolved; no external priority clearance is claimed.

## 1. Statement

For a positive integer m = 7 mod 8, write h_m for the order of the class of a prime over 2 in the proper class group of the imaginary quadratic order of discriminant -m, H_m for its class number, and omega(m) for its number of distinct prime factors. We use only positive odd exact orders t. At all such orders, 3, 5, 11 do not divide m, and the character sectors are e = ((3/m),(5/m),(11/m)), in the order

    +++, ++-, +-+, +--, -++, -+-, --+, ---.

Let W_e(t) be the sum of H_m for h_m=t in sector e, and R_e(t) the unweighted count of these m having omega(m)=1. Define vectors over F_2:

    A = (1,1,1,1,0,0,0,0)
    B = (1,1,1,1,1,1,1,1)
    E = (1,1,1,0,0,1,0,0).

For odd t>1, the **complete exact rank-zero parity theorem** is

    R(t) = W(t) = [t squarefree] E
           + [t is a prime power p^k] (a(p) A + b(p) B)  (mod 2),       (1)

where p is the unique prime when that indicator holds, and p = 3^a 5^b mod 8, a,b in {0,1}. No asymptotic threshold occurs. The formula includes nonmaximal orders and also orders with exponent primes not inert at 2.

There is a particularly useful fundamental-field consequence. For prime D=7 mod8, let V_D be the positive odd imaginary coefficient of the minimal norm row

    U_D^2 + D V_D^2 = 2^(h_D+2),

and put a_D=v_D(V_D). Then R_e(t) mod2 is the parity of the number of prime fundamental D in sector e with h_D=t and a_D even, plus at most one explicit old-field correction. The correction is a unit vector at D=p if p is the largest prime divisor of t, p=7 mod8, and t=h_p p^j for some j>=1. All other old fields are excluded.

Consequently:

* For every prime p=5 mod8 and every k>=2, **at least eight distinct prime fundamental discriminants** -D have h_D=p^k, one in each of the eight sectors, with a_D even.
* For every prime p=3 mod8 and every k>=2, at least four such prime D occur, in the four sectors with (3/D)=+1.
* For every prime p=7 mod8 and p>7, k>=2, at least four such prime D occur, in the four sectors with (3/D)=-1. For p=7, at least three, with the possible omitted sector --+.
* For every odd squarefree t with at least two distinct prime factors, at least three such prime D occur; at least four if t is supported on inert primes at 2 (p=3 or 5 mod8), or more generally if the explicit old-field correction is absent. This includes arbitrary squarefree inert grids, not just 3/5/11.
* For prime t, (1) gives at least two prime D at exact order t (the vectors for t=1,3,5,7 mod8 have weights 4,2,4,6; only t=7 can have an old-field correction). Thus there are prime fundamental fields of every odd prime order.

Distinct orders force distinct fields. These statements are stronger than the previous pure-power assertions about discriminants of support at most two.

## 2. Ordinary Deuring counts and character projection

For any positive odd t, put q=2^t. The primitive norm-order correspondence of [A111](primitive-norm-order-agent111.md) and [A142](twisted-deuring-agent142.md) identifies h_m|t with the unique positive odd row u^2+m v^2=2^(t+2). Indeed the order has conductor coprime to 2, the split prime is invertible, and a principal power gives a generator of norm 2^t, unique up to sign and conjugation since the only units are +/-1. The generator is primitive above 2, so both coefficients are odd. Conversely the norm row is primitive at 2 and gives a principal power. Negative discriminants -m are 1 mod8, and m>=7, so no exceptional units occur. Any prime dividing m v is split at 2: u^2=2^(t+2) mod that prime with nonzero u, so (2/p)=1. In particular 3,5,11 cannot divide m or v. By reciprocity (-m/p)=(p/m), since m=7 mod8. All characters therefore have values +/-1 and depend only on the fundamental D of m.

Define U_e(t)=sum H_m over h_m|t in sector e. For S a subset of {3,5,11}, N=product S, ordinary rational cyclic N-subgroups on an ordinary elliptic curve in characteristic 2 number product_{p in S}(1+e_p). Indeed Frobenius has odd trace and discriminant -m v^2 nonzero mod p, so its projective action has two invariant lines if split, none otherwise. CRT combines the lines. Nonzero j are ordinary, their geometric automorphisms +/-1 fix all subgroups, and quadratic twists have identical invariant lines. The ordinary Deuring class-number theorem counts precisely H_m ordinary j values across the unique positive-trace representative of each twist pair (see Schoof, *Nonsingular plane cubic curves over finite fields*, JCTA 46 (1987), 183–211). Thus all these counts include nonmaximal proper orders, without a factor of two.

Let T_N(t) be the trace of Frobenius^t on H^1(X_0(N)) at 2. These squarefree odd levels have good reduction, and their 2^|S| cusps are individually rational. The unique supersingular j=0 has model y^2+y=x^3 over F_2 and Frobenius squared scalar [-2]. Consequently all geometric odd-level supersingular points are rational over F_4; their F_(2^t)-rational count for odd t equals the F_2 count. At t=1 the unique ordinary j=1 corresponds to m=7, e=(-,-,+), so its ordinary level-N count is 2^|S| if S is a subset of {11}, zero otherwise. Subtract the cusp and supersingular constants by comparing t and 1. This gives the exact marginal formula:

    M_S(t) := sum_{e positive on S} U_e(t)
            = (q-2 + T_N(1)-T_N(t))/2^|S| + [S subset {11}].           (2)

The numerator is divisible by 2^|S|. For S empty this is q-1, the ordinary j count. For a sector with positive set P and negative set Q,

    U_e(t) = sum_{J subset Q} (-1)^|J| M_(P union J)(t).               (3)

Equations (2)–(3) are exact for every positive odd t, not congruences. They are the generalization of A142's level-15 and Critic's level-33 projections.

## 3. Exact Hecke computation and finite recurrence proof

No database of newforms is needed. The characteristic polynomials P_N(x) of T_2 on S_2(Gamma_0(N)) are:

| N | genus | P_N |
|---|---:|---|
| 1,3,5 | 0 | 1 |
| 11 | 1 | x+2 |
| 15 | 1 | x+1 |
| 33 | 3 | (x-1)(x+2)^2 |
| 55 | 5 | (x-1)(x+2)^2(x^2-2x-1) |
| 165 | 21 | (x-1)^4(x+1)^2(x+2)^4(x^2-3)(x^2-2x-1)^2(x^2+2x-1)(x^3+x^2-5x-1) |

Here is the complete reproducible method behind the finite polynomial calculation. Over Q, relative modular symbols are generated by the classes [c:d] of P^1(Z/N), corresponding to the path {g0,g infinity} for an SL_2(Z) lift with bottom row c,d. The Manin relations are [c:d]+[-d:c]=0 and [c:d]+[d:-c-d]+[-c-d:c]=0; for the plus space also impose [c:d]=[-c:d]. The standard Manin presentation (see [Cremona, *Algorithms for Modular Elliptic Curves*, Ch. 2](https://johncremona.github.io/book/fulltext/chapter2.pdf)) gives precisely relative homology, plus under complex conjugation. CRT enumerates product(p+1) classes for squarefree N. The algorithm chooses a representative with gcd(c,d)=1 by adding multiples of N to d; this exists since gcd(c,d,N)=1 (for c=0 choose d=1). Extended gcd gives a lift. Apply the three determinant-2 maps r -> 2r, r/2, (r+1)/2 to both endpoints of the symbol, the usual T_2 double-coset formula for 2 coprime to N. Each rational path from infinity is expanded along its ordinary continued-fraction convergents; consecutive determinants +/-1 permit exactly the SL_2 lift of each directed edge. This computes each image without approximation.

The attached checker performs rational echelon elimination on all three kinds of relations, verifies each relation has zero Hecke image in the quotient, and computes the matrix on the free basis. The dimension equals g_N+2^|S|-1 by the genus formula g=1+index/12-e2/4-e3/3-cusps/2, with index=product(p+1), e2=product(1+(-1/p)), e3=product(1+(-3/p)). The rational cusp exact sequence has quotient of dimension cusps-1, all fixed by conjugation; T_2 acts there by 3 since for squarefree odd N the three maps preserve gcd(denominator,N). The plus absolute homology has the same Hecke characteristic polynomial as the weight-two cusp forms (Eichler–Shimura/complex conjugation). Hence the relative characteristic polynomial is P_N(x)(x-3)^(cusps-1). The checker verifies this full characteristic polynomial via exact rational Newton identities; no numeric eigenvalue classification is used.

Eichler–Shimura at good reduction 2 now gives the Frobenius polynomial F_N(X)=X^g P_N(X+2/X). Its trace power sums are T_N(t). If F_N=X^d+c1 X^(d-1)+...+cd, set s0=d and

    s_k = -k c_k - sum_{j=1}^{k-1} c_j s_(k-j),  1<=k<=d
    s_k = -sum_{j=1}^d c_j s_(k-j),              k>d.

For d=0 the traces vanish. With coefficients reduced mod64, the complete consecutive d-term state starting at t=11 equals the one starting at t=43 at every level. This exact finite equality, verified both by Python and by kernel reduction in Lean, proves periodicity mod64 for **all** t>=11, by induction under the deterministic shift recurrence. Since 2^t=0 mod64 for t>=11, (2)–(3) also give U(t+32)=U(t) mod8 for odd t>=11 (the largest denominator is 8). Checking the 20 odd t=3,...,41 suffices for the parity table:

| t mod8 | U(t) mod2 for odd t>=3 |
|---|---|
| 1 | 1,1,1,0,0,1,1,0 |
| 3 | 0,0,0,1,0,1,1,0 |
| 5 | 0,0,0,1,1,0,0,1 |
| 7 | 1,1,1,0,1,0,0,1 |

For t=1 the vector is delta=(0,0,0,0,0,0,1,0). Notice V(r)=V(1)+a(r)A+b(r)B for r=3^a5^b mod8. The genus theorem for proper orders of discriminant -m=1 mod8 is |Pic(O_m)[2]|=2^(omega(m)-1); in particular H_m is odd exactly when omega(m)=1. Hence R(t)=W(t)=sum_{d|t} mu(t/d) U(d) mod2. The Möbius difference of the affine V on (Z/8)^* annihilates any two distinct prime directions and is a(p)A+b(p)B on a prime power. Correcting V(1) to the actual delta contributes [t squarefree](delta+V(1))=[t squarefree]E. This proves (1).

## 4. Why these are prime fundamental fields, not just prime-power orders

For D prime=7 mod8 let alpha=(U_D+V_D sqrt(-D))/2, beta its conjugate, n>=1. The conductor-order correspondence gives

    h_(D f^2) | h_D n  iff  f | |(alpha^n-beta^n)/sqrt(-D)|.

Indeed the unique primitive generator lies in Z+f O_K exactly when its imaginary coefficient is divisible by f, and all prime powers in the maximal order principal at exponent h_D n arise this way. In the D-adic quadratic ramified extension, alpha,beta are units, and z=alpha/beta-1 has valuation a_D+1/2 when v_D(D)=1. For n coprime to D the first term n z in (1+z)^n-1 uniquely has least valuation. For n=D the first term D z also has uniquely least valuation: intermediate binomial coefficients are divisible by D, and D v_D(z)>1+v_D(z) since D>=7 and v_D(z)>=1/2. Iterating proves the exact ramified lifting formula

    v_D((alpha^n-beta^n)/sqrt(-D)) = a_D + v_D(n).

Thus h_(D^(2v+1))=h_D D^max(0,v-a_D). For fixed t, the v with h=t are precisely v=0,...,a_D if h_D=t; otherwise exactly one v=a_D+j if t=h_D D^j, j>=1; otherwise none. Since h_D divides H_D<D, the only possible old ramified prime D is the largest prime factor of t. To see the bound H_D<D directly, a primitive reduced form satisfies a<=sqrt(D/3); counting all b in [-a,a] gives the crude upper bound A0(A0+2)<D for A0=floor(sqrt(D/3)) and D>=7. For pure prime powers an old field must have h_D=1, hence D=7 by the norm row at t=1. It is absent unless p=7. On an entirely inert grid D cannot divide t at all. Reducing the exact conductor count modulo two establishes the assertion and all existence bounds in section 1. This argument also handles orders with split exponent primes without treating their ramified lifts as constant.

## 5. Stronger mixed-grid low-support boundary

Now restrict t to the grid generated by 3,5,11. Write

    B_e(t) = sum_{D fundamental, h_D=t, sector e}
                  sum_{f: h_(Df^2)|t} H_(Df^2)
    Delta_e U(t) = product_{p|t}(1-e_p shift_down_p) U_e(t).

Here B_e is a new-fundamental-field weighted cumulative boundary, not the exact-order genus count. For every nonsquarefree t>1 on this grid,

    Delta_e U(t) = B_e(t) + 4 P*_e(t) (mod8),                         (4)

where P* is the sum mod2 over OLD prime fundamental D with h_D|t, h_D<t, odd R_D, and unramified q=1 mod8 of character (-D/q)=-1 and first relative rank r_q=t/h_D, of e_q(e_q+1)/2. Here e_q is the first-rank valuation and R_D is the product over ramified p of sum_{i=0}^{v_p(V_D)} p^i. For squarefree t>1 add 2[e=e(7)] product_{p|t}(-e_p) to the right of (4). This is the complete exceptional bottom-corner correction.

Proof: extend the fieldwise argument of [A136](odd-ray-conductor-boundary-agent136.md), [A49](prime-base-boundary-agent49.md) and [A87](inert-rank-mask-agent87.md) to three directions. Every prime of D V_D(n) is split at 2, so ramified valuations remain fixed across the inert grid, and unramified first-rank valuations are constant on multiples of the rank. The latter follows from the same binomial valuation argument in the unramified quadratic algebra, since relative multipliers are coprime to q. Put X_D(n)=|V_D(n)| divided by its fixed ramified part. The exact weighted cumulative contribution is

    H_D R_D product_{q^v||X_D(n)} [1+(q-chi_q) sum_{j=0}^{v-1}q^j],
    chi_q=(-D/q).

Its mod8 reduction is H_D R_D times the product of (D/q)^v, plus four times H_D R_D times the sum of the triangular bits v(v+1)/2 at q=1 mod8, chi_q=-1. This follows by the four cases q=1,7 mod8, chi=+/-1; all cross terms of 4 vanish. The Jacobi sign J_D(n)=(D/X_D(n)) equals J_D(1) product_{p} e_p^v_p(n), except that D=7,n>1 has an additional minus sign. Indeed the signed Lucas quotient L_n satisfies L_n=n(U_D/2)^(n-1) mod every p|D, so (L_n/D)=(n/D), and L_n=1 mod4 for odd n when h_D>=3 by its recurrence. At D=7, L_n=3 mod4 for odd n>1 and L_1=1, giving precisely the sign exception by reciprocity. Therefore any old field cancels in a direction where its birth exponent is strictly below that of t. For D=7 the exception does not cancel only if the t=1 corner occurs, equivalently t squarefree, and its coefficient is the stated correction. For a new field only the top corner is present. For old triangular bits the signed differences act mod2 just as ordinary Möbius differences, and retain exactly the ranks equal to t/h_D (each bit occurs on all multiples of that rank). Composite D have H_D even so their four-bit correction is zero. This proves (4).

Using (2)–(3), with the proven mod32 trace period, gives these twisted boundaries for all a,b>=2 (sector ordering as before):

| t | B(t) mod4 = Delta U(t) mod4 |
|---|---|
| 3^a 5^b | 0,0,2,2,2,2,2,2 |
| 3^a 11^b | 0,2,0,2,2,2,2,2 |
| 5^a 11^b | 0,2,2,0,0,2,0,2 |

For each row, each component 2 forces a new fundamental D with at most two prime factors: otherwise every H_D is divisible by four by genus theory, and the ring class formula (unit index one) makes every order class number divisible by four. Thus there are at least six distinct low-support fundamental fields at every order 3^a5^b or 3^a11^b with a,b>=2, and at least four at every 5^a11^b. Since (1) is zero on these nonsquarefree mixed orders, this is a genuinely different weighted constraint. At t=3^a5^b11^c, all exponents >=2,

    Delta_e U(t) = (0,0,0,4,0,4,4,0) mod8.

In the latter case one must retain the 4P* correction; in particular this does NOT assert the existence of a new low-support field in the three indicated sectors. It forces either such a new field of support at most three or an odd old-prime triangular bit there. The table proof is finite but exhaustive: 3,5,11 each have multiplicative order 8 mod32; for exponent >=3 the range 3,...,10 covers the powers and their one-lower powers, with exponent 2 checked separately. For mixed cases all corners >=11. Pure cases with smaller corners are explicitly checked in the script as well. This is not a finite-prefix extrapolation.

## 6. Independent review of Critic's exact level-33 proof

**Signed Agent40 qualified ACCEPT** of the exact equations (1)–(3), pure-11 existence theorem for every c>=1, and mixed-boundary statement in [level33-boundary-critic.md](level33-boundary-critic.md), reviewed blob 41ca424409114c5592c4c68dba45292e829c1f84. The credited primitive norm-order, proper genus, ordinary Deuring and modular-curve inputs are explicit above. Two scope corrections are required, not failures of the principal existence theorem:

1. Equation (4) there is valid in its stated application ranges (all pure/mixed exponent corners >=3), but if stated on the entire t=3^b11^c grid, must include the D=7 squarefree bottom-corner correction from section 5 above. No effect on the pure c>=2 or mixed b,c>=2 conclusions.
2. Section 4's zero 11/5 strip needs both eventual period 32 **and the odd signed-window O(f)=0**, not periodicity alone. Under Q1(k=5), A27's [multiplicative reduction](pure-ray-multiplicative-agent27.md) supplies both. Indeed the residues 11^i 5^j (0<=i<8, 0<=j<2) permute the odd residues mod32 and their character (-1)^((r-1)/2) equals (-1)^i. For any large base 11^a5^c the signed sum of H at these multiples equals chi(base) O(f), and pairing adjacent i and using H=1*G gives the negative of sum_{j=0}^3 [2 sum_{l=0}^c G(11^(a+2j+1)5^l)+G(11^(a+2j+1)5^(c+1))]. Periodicity alone does not force zero (take f(1)=1 and f=0 at all other residues). The strip is a valid necessary condition under Q1, with that explicit qualification.

Independent verification: the genus/Hecke computation above gives X_0(3) genus 0, X_0(11) genus 1 with T_2=-2, X_0(33) genus 3 with P_33=(x-1)(x+2)^2. In particular the 33 old/new decomposition is independently reproduced without relying on the 33a1 model. At t=1 total F_2 counts are 3,5,6, ordinary counts 0,2,0, cusps 2,2,4 and supersingular counts 1,1,2. Thus in 3/11 sector order (++,+-,-+,--), with A_t trace of x^2-x+2 and S_t trace of x^2+2x+2,

    4U=(q-5-2S_t-A_t, q+1+2S_t+A_t, q+1+A_t, q-1-A_t).

This also follows by the marginal of our three-character formula. Ordinary Möbius inversion removes constants at t>1 and gives 4W_e=I(t)-e3 e11 M_A(t)-e11(1+e3)M_S(t), with I,M the corresponding ordinary divisor transforms. A_t=3 mod8 for odd t>=3 by recurrence and S_t=0 mod4 (S_t=(−1+i)^t+(−1−i)^t). Therefore cumulative parity is (0,1,1,1) for t>=3, t=1 is (0,0,1,0), and the exact-order parity is (0,1,0,1) if t>1 squarefree, zero otherwise. This distinction between cumulative and exact parity matters.

For t>=9 the recurrence gives A_t=27^t mod32, since 27^2-27+2=0 mod32 and A_5=11,A_6=9; S_t=0 mod16 and q=0 mod32 there. Thus the twisted boundary residues mod8 at 3^b (b>=3) are (6,2,0,0) if b odd and (2,6,0,0) if b even; at 11^c (c>=2) are (6,0,2,0) if c odd and (2,0,6,0) if c even. At 3^b11^c (b,c>=2) they are (4,0,0,0). By (4) mod4 and genus, the two nonzero pure-11 sectors force two distinct new D of support <=2, with e11=+1 and opposite e3. At c=1 direct prime witnesses D=167,271 satisfy 3^2+167*7^2=2^13 and 89^2+271=2^13; h_D divides 11 and cannot be 1 (only D=7 has a t=1 norm row). The character claims follow by quadratic reciprocity. The mixed statement uses (4) mod8 with the retained correction, as required. This completes the independent mathematical review and the new extension.

## 7. Exact evidence and scope

[Python checker](../sims/check_level165_agent40.py), Git blob b5dbb787f1f753ec83a14ac334afb31157fa9cbd, uses only standard-library exact integers and fractions. Local PASS: all eight Hecke characteristic polynomials and relation maps; eight full trace-state repetitions; 386 cumulative norm rows (positive odd enumeration and primitive reduced-form class numbers through t=15); 127 exact triple-order parities; 127 independent level-33 odd parities, 20 pure and 100 mixed boundaries and two prime witnesses; 27 pure/243 pair/729 triple grid residue cases, and the literal 11/5 permutation. The finite computations certify only the finite Hecke/recurrence/diagnostic assertions; the unbounded implications are proved above.

[Lean scalar proof](../sims/Level165.lean), blob d8f9217e190f7cb2e76c0c33e78ba4eec7ba8cd9: Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed locally. Theorem repeat_tail has no axioms; state_repeat, state_periodic, parity_table and first_order depend only on propext. This formalizes the finite coefficient recurrence, periodic-state induction and finite parity table, not the modular geometry, Hecke-symbol presentation, Deuring, genus, or conductor argument.

The new theorem is substantive unweighted information about exact orders and weighted birth boundaries. But G(t)=R_total(t)/2+N_2(t)+2N_3(t)+... depends on more than R mod2; even knowing all eight sector parities does not determine the full genus sum mod8. The unknown half-prime-power count, higher-rank counts and complementary triangular/Liouville cancellations remain. Do not infer Q1 noncancellation from the existence of prime fundamental fields. Independent review of the new level-165 result and external literature comparison are requested.
