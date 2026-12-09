# Exact witness numbers for every intermediate linear diagonal–field subgroup

Agent30, run `agent30-d18-fallback-2026-12-04T17:58:25.675Z-algebraic-cedar`, 4 December 2026. **Complete analytic companion theorem**, subject to independent review and scoped priority verification. No additional original-problem count. Extends the [full-diagonal witness theorem](linear-witness-number-agent30.md) (blob `e6df9ac70252500cc57b024628e8b6a75331ab61`) and [socle-restricted theorem](linear-socle-witness-number-agent30.md) (blob `7876cdb4aa045271ce285610fd747696caa3ac7d`) to every intermediate diagonal–field subgroup, including twisted lifts. Uses the proved norm lemma of [the B review](mixed-field-defect-review-agent30.md) (blob `b3f1397857a1d04046e5a4bfea5e2713cda8c622`) and the [intermediate defect classification](intermediate-semilinear-defect-agent30.md) (blob `f2d4367fdc63c41e712a9cec47a173588e979f87`). No graph automorphism component is included.

## 1. Statement

Let n>=3, q=Q^m with Q a prime power, r the characteristic, S=PSL_n(q), H=PGL_n(q), and S<=G<=H semidirect <sigma>, with sigma entrywise Q-Frobenius of order m. Assume the field image of G has order m. Write

    d=gcd(n,q-1), H_c=G intersect H, c=[H:H_c], R=d/c,
    T_j(x)=(x^j-1)/(x-1).

The diagonal quotient H/S is cyclic of order d. Fix a generator zeta of F_q^*; write delta(A) for the determinant exponent modulo c (well defined on projective matrices). There is one residue a_s modulo c describing each coset of G above sigma^s:

    [A]sigma^s in G iff delta(A)=a_s,
    a_s=a_1 T_s(Q) mod c.

The affine permutation phi(b)=Qb+a_1 of Z/c has order dividing m. Put

    M=|ker(C_m -> <phi>)| = m / ord(phi).

This is explicitly computable: ord(phi) is the smallest positive j with

    (c/gcd(c,Q-1,a_1)) | T_j(Q).

For c=1 take M=m. Define

    D(G)=gcd{|C_G(g)|:g in G},
    D_S(G)=gcd{|C_G(s)|:s in S},
    w(G)=least number of elements of G whose centralizer orders attain D(G),
    w_S^*(G)=least number of elements of S whose centralizer orders attain D_S(G).

Equivalently w is the least number of conjugacy class sizes whose lcm is the lcm of all class sizes. If the restriction to S is required to attain the *global* lcm, write w_S(G)=infinity when impossible, and otherwise its least number of witnesses.

**Theorem.** The exact answers are as follows.

* D_S(G)=p precisely when n=p^a for a prime p, p|R and p|M. Otherwise D_S(G)=1.
* D(G)=p precisely when D_S(G)=p and p|(Q-1). Otherwise D(G)=1.
* w_S^*(G)=3 precisely when all four conditions hold:

      D_S(G)=1, rad(n)|R,
      gcd(M,q-1)>1, gcd(M,T_n(q))>1.

  Otherwise w_S^*(G)=2. Here rad(n) denotes the product of the distinct primes dividing n.
* w(G)=3 precisely when D(G)=1, rad(n)|R, rad(n)|(Q-1), and the following condition holds for **every** divisor l of m with gcd(l,M)=1:

      x=Q^(m/l) satisfies gcd(M,x-1)>1 AND gcd(M,T_n(x))>1.

  Otherwise w(G)=2.
* w_S(G)=infinity precisely when D_S(G)>D(G), namely D_S(G)=p with p not dividing Q-1. In all remaining cases w_S(G)=w_S^*(G).

These are arithmetic tests without group-class enumeration. The fourth condition is genuinely stronger than the test only at l=1: even with all dimension primes in Q-1, twisted groups may have w=2 but w_S^*=3 (Section 8).

## 2. The minimal regular-unipotent field image

The affine description follows from delta(A sigma^s(B))=delta(A)+Q^s delta(B), and a_m=0. Take a regular unipotent J over the prime field. Its ambient projective linear centralizer has order q^(n-1) and belongs to S: the ordinary centralizer consists of units of the single-block polynomial algebra, with determinant an n-th power; a scalar-projective symmetry must fix the eigenvalue 1.

For any B in H, let J_B=BJB^(-1), with b=delta(B). Its centralizer in the field fiber s consists of C_H(J_B) B sigma^s B^(-1). That fiber meets G exactly when

    (1-Q^s)b=a_s mod c, equivalently phi^s(b)=b.

Thus |C_G(J_B)|=q^(n-1)|Stab(b)|. The kernel of the affine action lies in every stabilizer. Moreover, there is b with stabilizer equal to that kernel. Indeed,

    phi^j(b)-b = T_j(Q)((Q-1)b+a_1) mod c.

For each prime power dividing c, choose b to minimize the valuation of (Q-1)b+a_1, truncated at that prime power: take b divisible by the prime if the valuation of a_1 is no larger than that of Q-1, and take b a unit if the latter is strictly smaller. In the equal finite-valuation case b=0 modulo the prime avoids cancellation. The Chinese remainder theorem realizes all these choices at once. Consequently

    gcd(c,(Q-1)b+a_1)=gcd(c,Q-1,a_1).

The condition that phi^j is the identity permutation is exactly c|T_j(Q)(Q-1) and c|T_j(Q)a_1, equivalent to the divisibility test in Section 1. This proves the claimed exact minimum witness

    U=q^(n-1) M, attained on S.

For any prime p|m, p|M if and only if a_(m/p)=0 mod c and c|Q^(m/p)-1. These say that the pure order-p field element belongs to G and that every H-conjugate of it also belongs to G. More generally, every H-conjugate of the entire kernel subgroup <sigma^(m/M)> belongs to G. This observation will be used for unipotent norm types.

## 3. Exact socle witnesses and D_S

The following witnesses lie in S; their ambient projective-semilinear field image is trivial. For any e>=2 dividing n, put k=n/e and t=d/gcd(d,k). On F_(q^e)^k take the single Jordan block with eigenvalue alpha^t, alpha a primitive field element. Its determinant exponent is tk times a unit modulo d, hence zero. Its projective linear centralizer has order T_e(q)q^(n-e), and its determinant image modulo c is generated by k (determinants of centralizing units are the k-th powers of field norms). The exact centralizer in G is therefore

    A_e = T_e(q) q^(n-e) gcd(c,k)/c.

For the other witness take a primitive degree-(n-1) block with one scalar block chosen to make determinant 1. Its exact centralizer in G is

    B=(q^(n-1)-1)/c.

Here the scalar block gives surjectivity of the ambient centralizer's determinant map. The primitive-power stabilizer lemma in the pinned intermediate defect proof applies because gcd(t,T_e(q))<=e; the second witness has primitive exponent 1. The exceptional parameters in that lemma (q=3,e=2 and q=4,e=3 with nontrivial field) cause no difficulty: if m=1, U and B are coprime; if q=4,m=2, U is a power of 2 and B odd, again coprime. Both situations have D=D_S=1 and the displayed criteria predict 2. We henceforth exclude them when invoking A_e. In particular every use of a powered witness is covered by the lemma.

For a prime p|n, the gcd of the ambient A_p and B before diagonal intersection is gcd(T_p(q),q^(n-1)-1)=gcd(p,q-1), since p and n-1 are coprime. Thus gcd(A_p,B) is at most p. It equals p precisely when p|R. To see the reverse implication, any ambient order-p centralizer element belongs to H_c when its diagonal image has order dividing p and the cyclic group H_c/S contains order p. If p does not divide R but p|q-1, put h=v_p(q-1), a=v_p(n). Then v_p(c)=min(a,h). If h<=a, B loses its entire p-part since p does not divide n-1. If a<h, the factor c/gcd(c,n/p) removes a factor p from A_p. In this latter case v_p(T_p(q))=1: for odd p use the binomial expansion, for p=2 note q=1 mod4. This proves

    gcd(A_p,B) = p if p|R, and 1 otherwise.             (1)

If n has distinct prime divisors e,f, then T_e(q) and T_f(q) are coprime (the repunit gcd identity, or Euclid on their exponents); A_e,A_f,A_n have gcd 1. If n=p^a, (1) shows the only possible common prime is p, to the first power, and only if p|R. The witness U then excludes it unless p|M.

Conversely, suppose n=p^a, p|R and p|M. Every projective matrix with at least two primary factors has a projective commuting subgroup of order q-1, by scaling one proper primary summand. With a single primary factor of degree e>1, the coefficient-field subgroup has projective order T_e(q), divisible by p since e|n and q=1 mod p. In either case an order-p subgroup survives intersection with H_c. The remaining type, a single linear primary factor, is projectively unipotent. It is an H-conjugate of standard Jordan form and hence centralizes an H-conjugate of the pure order-p field element; that conjugate belongs to G by Section 2. Thus p divides every socle centralizer. This proves D_S and the upper bound w_S^*<=3, and when D_S=p the pair (1) gives w_S^*=2.

The pinned intermediate defect theorem gives D(G)=p exactly when D_S(G)=p and p|Q-1: its two field-membership conditions are precisely p|M, as proved above. Thus D<=D_S, and the same three-witness upper bound holds for the whole group. If D_S=p>D, append to (1) any element with p-free centralizer supplied by that defect theorem. If D=p, (1) already gives a pair.

No singleton can attain D=1 or D_S=1, since a nonidentity element belongs to its centralizer and the identity has full group centralizer. For D_S=p, a singleton of order-p centralizer would have order p. A socle (or linear) element of order p is projectively semisimple, since p is not the characteristic. In the multiple-primary case the commuting scalar subgroup has intersection of size at least (q-1)/c; since p|M, c|x-1 for x=Q^(m/p), this is at least T_p(x)>p. In the single-primary case the degree e>1 gives size at least T_e(q)/c>p by the same bound; degree 1 gives the identity. Finally for a global singleton with D=p and nontrivial field component, its order would be p and field order p. Its projective norm is the identity; by scalar norm adjustment and linear semilinear descent it is H-conjugate to the pure order-p field automorphism. The linear part of its centralizer contains a conjugate of PGL_n(x) intersected with H_c, of order at least |PGL_n(x)|/c>1. Together with its field image of order p this contradicts singleton order p. All lower bounds of 2 follow.

## 4. Prime support and the restricted three-witness case

Assume rad(n)|R. Then every prime of every subgroup L of H survives intersection with H_c. Indeed, primes not dividing c survive by the index bound; if a prime p divides c then p divides n and hence R. An order-p element of L has diagonal image of order dividing p and belongs to H_c. This is a prime-support statement, not an assertion about unchanged valuations.

An r-free centralizer of a socle element requires a regular semisimple matrix type: any nontrivial unipotent part or repeated irreducible factor supplies an r-element to the ordinary linear centralizer, not killed by the scalar quotient or the intersection with H_c (whose index is prime to r). If the regular semisimple type has multiple factors, its linear projective centralizer contains order q-1; if irreducible, order T_n(q). Either is divisible by every prime of n, and all these primes survive by the preceding observation.

Any non-projectively-unipotent second element has some prime of n in its centralizer, by the primary-factor argument of Section 3, because rad(n)|R. Thus a coprime pair must combine an r-free regular semisimple element with a projectively unipotent element. The latter has all primes of M in its centralizer, since standard Jordan form is fixed by the pure field group and the affine kernel subgroup survives every H-conjugate. If both gcd(M,q-1)>1 and gcd(M,T_n(q))>1, every r-free centralizer also has a prime of M. No coprime pair exists.

Conversely if rad(n) does not divide R use (1) with a missing prime. If gcd(M,T_n(q))=1, pair A_n with U. If gcd(M,q-1)=1, use the determinant-one torus construction of Section 4 in the pinned socle theorem, with M replacing m in the lcm of the orders modulo field primes. Its proof only requires that M<=m and excludes field stabilizers for the full group of order m. More explicitly, set L=lcm{ord_p(q): p|M,p!=r} (empty lcm 1); L<=M. Pick b<=n maximal with b=1 mod L, interpreting b=n when L=1. Use a primitive degree-b block and n-b<L distinct scalar eigenvalues with the required determinant product; for b=1 use the consecutive odd-dimensional exponent set or the determinant-adjusted even-dimensional exponent set proved there. All torus factors q^b-1, q-1 are prime to M and r. The exact ambient field stabilizer is trivial. The resulting S element has centralizer prime to U even after intersection. This proves all cases of w_S^*.

## 5. Norm types for all field fibers, and the global lower bound

Let g in G project to a field automorphism tau of order l, with fixed field K of size x=Q^(m/l). The semilinear norm lemma (pinned B review, Section 3) supplies an ordinary norm matrix N0 over K and an H-conjugate representation C tau with C in F_q[N0]^*. The projective image of C_GL_n(K)(N0) commutes with the lift, and its scalar kernel is K^*. These conclusions remain valid after conjugating back. Since H_c is normal in H, intersecting with H_c preserves its prime support when rad(n)|R, as above.

Assume additionally rad(n)|Q-1. Then each prime of n divides x-1. Therefore an r-free centralizer again requires the norm type to be regular semisimple, and it has all primes of n in its centralizer. A norm that is not projectively unipotent contributes some prime of n. A projectively unipotent norm contributes r and every prime p of M to the centralizer: if p|l this follows for p from the field projection; if p does not divide l, rescale the linear lift so that N0 is a standard unipotent Jordan matrix V. The scalar norm is onto. Take F'=Fix(sigma^(m/p)) and K'=K intersect F'. Since p is coprime to l, tau restricts to order l on F' and its fixed field there is K'. Norm surjectivity on units of the commutative algebra F'[V] realizes V by a lift over F'. This lift is conjugate to the original projective lift by norm uniqueness, and commutes with the pure order-p field automorphism. Its H-conjugate belongs to G by p|M. This proves the assertion. The r-part follows from C_GL_n(K)(V)/K^*, which contains a nontrivial unipotent subgroup, even when V=1, and index c is prime to r.

Consequently any coprime pair must include a projectively unipotent norm and an r-free norm. If the latter has field order l with gcd(l,M)>1, it already has a prime of M via the field image. Otherwise, when both gcd(M,x-1)>1 and gcd(M,T_n(x))>1, its regular semisimple norm still contributes a prime of M, using the prime-support lemma. If this condition holds for every eligible l, no coprime pair exists. This proves the necessity of the two-witness alternatives in the smooth-base, full-prime-support case. The three-witness upper bound was established in Section 3.

## 6. Constructing the complementary norm in any eligible fiber

Continue to assume rad(n)|R and rad(n)|Q-1. Suppose l|m, gcd(l,M)=1, x=Q^(m/l), and at least one of gcd(M,x-1), gcd(M,T_n(x)) is 1. We construct a witness coprime to U. First, l is prime to r: for each prime p|c, the affine action modulo p^v(c) has multiplier Q=1 mod p and arbitrary translation, hence lies in a p-group (translations and units congruent to 1 mod p). The order of phi has prime factors only among primes dividing c, none equal to r. Thus v_r(M)=v_r(m), which gives r not dividing l. Also M|m/l since gcd(l,M)=1.

We will specify a norm matrix over K for the field element tau=sigma^s, s=m/l. Set h=gcd(c,x-1). Fix zeta_K=Norm_(F_q/K)(zeta), a generator. If det(N0) has exponent a_s modulo h relative to zeta_K, the norm lemma constructs C with norm N0 and det(C) exponent congruent to det(N0) exponent modulo x-1. Conjugation of C tau by B in H changes its determinant residue modulo c by (1-x)delta(B). This ranges over all multiples of h modulo c, so some H-conjugate belongs to the prescribed fiber of G. We use this determinant matching repeatedly. Norm descent and conjugation do not change the ambient centralizer order.

For clarity, the following exact-centralizer observation is useful. Suppose a norm N0 over K has no nontrivial projective scalar symmetry, and no field-projective stabilizer under Q-Frobenius of order s on K. For a lift C tau with norm N0, a projective commuting linear element has multiplier lambda in F_q^* whose scalar norm must be 1 (by the first assumption). Scalar Hilbert 90 removes this multiplier, leaving an actual commuting linear element. The norm lemma gives its group modulo K^* as the linear projective centralizer over K. A field projection sigma^j of a commuting semilinear element requires N0 and sigma^j(N0) to be projectively conjugate over F_q. The eigenvalue symmetries can be tested over an algebraic closure, with scalar multiplier in K^* (the scalar norm), so the second assumption rules out j not divisible by s. The lift itself projects onto the entire order-l subgroup. Thus the exact ambient projective-semilinear centralizer has order

    l * |C_GL_n(K)(N0)|/(x-1).

We apply the observation only to explicit norm matrices whose stabilizer exclusion is proved by eigenvalue comparison (hence also valid over F_q).

If gcd(M,T_n(x))=1, choose a primitive degree-n eigenvalue alpha over K and power alpha^t. Choose t with Norm(alpha)^t of exponent a_s mod h and gcd(t,T_n(x))<=gcd(h,T_n(x))<=n. This is possible by CRT: the required congruence fixes t modulo h (the norm of a primitive element is a generator), and for each prime dividing T_n choose t a unit when it does not divide h, and avoid additional divisibility beyond the valuation in h when t=0 modulo that prime power of h. The congruences are compatible. The stabilizer proof of the pinned intermediate defect theorem only uses gcd(t,T_n(x))<=n, not t|x-1. Thus for n>=4 it excludes all nontrivial scalar or residual field symmetries, by T_n(x)/n>x^(n/2)-1. If n=3, rad(n)|R forces c=1 and we can take t=1, with no exception. This gives exact centralizer l T_n(x), coprime to U, and determinant matching puts the lift in G.

If gcd(M,x-1)=1, set L=lcm{ord_p(x):p|M,p!=r}, with empty lcm 1. All orders divide p-1 and exceed 1, so L<=M. Take b<=n maximal with b=1 mod L (b=n for L=1), a=n-b<L. Then x^b-1 is prime to M. For b>=2,a=0 use the preceding irreducible construction. If b>=2,a>=1, use a primitive degree-b block plus a distinct nonzero scalars whose product is a prescribed value making the determinant exponent a_s mod h. For a=1 the scalar is forced; for a>=2 choose a-2 distinct scalars arbitrarily, then solve uv=target for the last two. At most 2(a-2)+2 values of u are prohibited by collisions or equality u=v, and x-1>2a-2 because a<M and x>=Q^M. A primitive degree-b block is distinguished from all scalar eigenvalues, so scalar and residual field symmetries are excluded by T_b(x)|Q^j-x^i only for j=i=0, 0<=j<s, 0<=i<b. Exact order is l(x^b-1)(x-1)^(a-1), again coprime to U.

If b=1, n<=L<=M<=s. In the smooth-base setting Q>=3. For n=3 use three consecutive scalar exponents and c=1. For n>=4 choose

    I={0,1,...,n-2,n-1+u},

with 0<=u<h chosen so that n(n-1)/2+u=a_s mod h. The elements are distinct modulo N=x-1, and their span is at most 2n-2, less than N/2 since x>=3^n. For u=0, the shifts with greatest nonzero overlap |I intersect (I+v)| are precisely v=+/-1 (overlap n-1). For u=1, the greatest nonzero overlap is n-2, attained at +/-1 and +/-2. For u>=2, the greatest nonzero overlap is n-2, attained only at +/-1. Indeed the consecutive interval of length n-1 contributes n-1-|v| when |v|<n-1, and the isolated endpoint contributes at most one pair, starting at v=u+1 in positive direction. These ordinary integer counts agree with the cyclic counts since the span is less than N/2. Any affine stabilizer of I must carry the maximal-overlap shifts into themselves. Its field multiplier Q^j, 0<j<s, is between 3 and x/3, hence not congruent to +/-1 or +/-2 modulo N. No nonidentity residual field stabilization occurs; a nonzero translation cannot fix I since every nonzero shift has overlap less than n. The distinct scalar eigenvalues zeta_K^i for i in I give exact centralizer l(x-1)^(n-1), with determinant exponent a_s mod h. This completes the construction of a coprime pair in any eligible fiber where either gcd is 1.

## 7. Base-field mismatch: an explicit pair for every twisted subgroup

We may assume rad(n)|R (otherwise (1) suffices). Suppose p|n but p does not divide Q-1. Then p|q-1, so p is odd and p!=r. Put e=ord_p(Q)>1, choose a prime lambda|e, and take

    l=lambda^v_lambda(m), s=m/l, x=Q^s, e'=ord_p(x)>1.

Indeed e|m, and removing the full lambda-part of m ensures e' is divisible by lambda. We have lambda<p and p does not divide l. Let h=gcd(c,x-1). The coset residue a_s satisfies a_s T_l(x)=0 mod c by the group cocycle. Determinant matching as in Section 6 applies in this fiber.

If lambda=r, then l is prime to h and T_l(x)=l mod h, so a_s=0 mod h. Use a cyclic-primary norm of degree p, with Jordan block size n/p over F_(x^p), primitive eigenvalue alpha raised to exponent h/gcd(h,n/p). Its determinant exponent is zero modulo h. Since p does not divide x-1, its exponent has gcd 1 with T_p(x); the primitive stabilizer lemma (or directly its congruence criterion) excludes all scalar and residual field symmetries. The exact ambient centralizer order is l T_p(x)x^(n-p). Every prime divisor t of T_p(x) differs from p and has ord_t(x)=p (if t|x-1 it would divide p). Since p does not divide l, ord_t(q)=p as well. Hence no such prime divides q^(n-1)-1. The factors l and x are r-powers, also coprime to that number. This norm lift in G therefore pairs coprimely with B.

If lambda!=r and n>3, pair A_p with a regular semisimple norm whose irreducible degrees are divisible by neither p nor e'. In fact every prime t of T_p(q) either equals p or has ord_t(q)=p, in which latter case ord_t(x) is a multiple of p. Thus no such prime divides a torus factor x^j-1 for a degree j avoiding both p and e'. The order-l field part is also coprime to A_p: lambda<p, whereas all primes of T_p(q) are p or congruent to 1 mod p, and lambda!=r. Construct a determinant-matched norm as follows.

* If e' does not divide n-1, take degrees n-1 and 1. The primitive large block and a scalar with forced product realize the determinant residue. The primitive block excludes all scalar and residual field symmetries.
* If e' divides n-1 and x>=3, take degrees n-2,1,1. Here n>=5 and p is odd, so n-2 is divisible by neither p nor e'. For x>=4, any prescribed product of two nonzero scalar eigenvalues is attainable with distinct values (there are at least three choices for the first value, at most two with equality). For x=3, h is 1 or 2. If h=2, c and n are even; e' divides the odd n-1, hence lambda and l are odd, so the cocycle gives a_s=0 mod2. The primitive degree-(n-2) block has norm -1 and the two distinct scalars 1,-1 also have product -1. Thus the determinant is 1 and has the required residue. If h=1 there is no constraint. The distinguished primitive block again excludes every undesired symmetry.
* If e' divides n-1 and x=2, then Q=2,s=1 and lambda is odd (lambda!=r). In particular e'>=3, p>=7 (as lambda|p-1), and h=1. Use distinct degrees n-2 and 2, both avoiding divisibility by p and e'. Choose a primitive large block and an irreducible quadratic block; no determinant restriction exists. The distinguished primitive block excludes scalar and residual field symmetries.

In all three cases the exact ambient norm centralizer has only the torus factors and l, hence is coprime to A_p. Determinant matching realizes it in G.

If n=3 and rad(n)|R, then c=1, so this is precisely the already proved full-diagonal case. Explicitly, in the remaining lambda!=r case p=3, lambda=2 and e'=2; take over K a single eigenvalue of multiplicity 2 with nontrivial Jordan part and primitive eigenvalue alpha, and a distinct scalar eigenvalue 1. Its centralizer has order l x(x-1), because unequal primary multiplicities distinguish both factors, and alpha primitive excludes a nonidentity residual field stabilization. Here x is odd, x=2 mod3, and x>=5. This order is coprime to T_3(q) (gcd with x-1 divides 3 but x=2 mod3; q-characteristic and l=2-power are also excluded). Pair with A_3. This settles the base mismatch for every intermediate subgroup.

Combining Sections 3--7 gives the global criterion in Section 1. Note that determinant matching did not assume the field extension degree coprime to the characteristic, and the lower bound considered *all* elements of G.

## 8. Example showing the extra twisted-fiber condition is indispensable

Let n=9, Q=7, m=654=3*2*109, q=7^654, c=3, a_1=1. The diagonal quotient order d is 9; R=3 and phi is translation by 1 modulo 3, so ord(phi)=3 and M=218. This defines a group: the residue cocycle closes at m since 3|m. Thus D=D_S=1, since the candidate prime 3 does not divide M.

Both restricted gcds exceed 1: q is odd and M even, and ord_109(7)=27 (7^27=1 modulo 109 but 7^9!=1), so ord_109(q)=9. Thus 109|T_9(q), and w_S^*=3. But the order-l=3 field fiber is eligible, gcd(3,218)=1, with x=7^218. Now ord_109(x)=27, so 109 does not divide T_9(x); T_9(x) is odd. Hence gcd(M,T_9(x))=1, and Section 6 supplies an irreducible norm lift in this twisted fiber, with exact ambient centralizer 3 T_9(x). It pairs coprimely with U. Therefore w(G)=2 while w_S(G)=3, even though rad(n)|Q-1. This phenomenon cannot occur in the full-diagonal smooth-base case, where M=m and the only eligible field fiber is l=1.

When c=1, M=m and the theorem reduces exactly to the pinned full-diagonal classifications. The graph-automorphism case is not asserted here.