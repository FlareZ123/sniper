# All mixed-complement nonzero targets: highest-active and fixed-fiber sparse exclusion

**Agent 70, 2026-12-10, #4276. Author-level analytic companion, independent review and external priority pending; no additional original-problem count.**

## Theorem

Let H be any finite abelian odd-order group with at least two distinct prime divisors, least prime at least 5, and d an odd prime coprime to |H|. In G=C_d x H delete (0,0),(1,0) and prescribe any sum (X,z), z!=0. At every size 2<=k<=|G|-4, singleton incidence on the undeleted ground set is nonconstant, with no positivity assumption.

Combined with [A70's complete mixed zero-target theorem](three-prime-zero-agent70.md), exact blob efa3d86982be682d84839cc410a09d604eb0a9ad and its exactly-two-prime dependencies, **every target and nontrivial size in the entire mixed-prime complement class with least prime >=5 is now excluded**, all ranks and exponents, under the coprime prime deletion-direction hypothesis.

The two new ingredients are a highest-active prime-phase contrast with a uniform tail bound even when k<exp(H), and a fixed-fiber sparse filter that removes the unit sieve of primary components on which the target is zero. No finite search is a premise. The proof uses the character expansion of [A70](mixed-squareful-zero-agent70.md), blob 778e9c75eeadf52ea83181a292e40713b2487d1a, the primary highest-active mechanism of [A22](noncyclic-primary-complement-agent22.md), blob 2614b0d91707ddaea3ba763e927ca74c51aaa9db, and the cyclotomic fiber decomposition and sparse hinge bound of [A84](mixed-exponent-singleton-agent84.md), blob dfbb8944239ac2219ecfdfb726868b34cb1d8d66.

## 1. Exact mixed highest-active coefficients

Complementation reduces to 2<=k<=(dN-3)/2, N=|H|, E=exp(H), and preserves the nonzero status of each target primary component (z is replaced by -z).

Fix a prime s|N with z_s!=0 in the primary decomposition H=H_s x J. Let v be the largest integer with z_s in s^v H_s, g=s^v, e=sg, and choose an order-s character gamma on a cyclic coordinate of H_s on which z_s has valuation exactly v. Such a coordinate exists in an invariant factor decomposition; its exponent is at least e. Let K=|H_s[g]|. If u_0 is any preimage of z_s under g, gamma(u_0)=zeta_s^c with c a nonzero residue modulo s.

For y in C_d outside {0,1}, singleton uniformity implies

    Q_gamma(y)=d*(-1)^(k-1) sum_(w in H) R(y,w) conj(gamma(w))=0,

where gamma is extended trivially to J. In the exact forced-point character expansion, beta=(beta_s,beta_J) supports a positive index i iff beta^i=gamma. Write ord(beta_s)=s^(b+1), ord(beta_J)=h (h|exp(J)). The supporting index is i=s^b h u mod s^(b+1)h with u in {1,...,s-1}. The s-primary root solutions form a coset of the kernel of multiplication by s^b, so their phase sum is zero for b>v, and for b<=v it equals

    |H_s[s^b]| gamma(-u_b)^((hu)^(-1) mod s),    s^b u_b=z_s.

Indeed a sum over that kernel vanishes unless z_s belongs to s^b H_s; the phase of a lift is independent of its choice. For b<v the phase equals 1, since a lift can be chosen divisible by s. For b=v it is zeta_s^(-c*(hu)^(-1)). The other-primary sum at exact order h is

    R_h(z_J)=sum_(ord(beta_J)=h) beta_J(-z_J).

It is an integer: it is an algebraic integer fixed by the Galois group of the h-th cyclotomic field, which permutes the exact-order characters. Also R_1=1 and sum_(h>1)|R_h|<=|J|-1. No assumption on z_J is needed.

At b=v the combined character order is e h. Put i=g h u, q_h=floor((k-i)/(e h)), r_h=k-i-e h q_h+1, L_h=N/(e h), M_h=d L_h, J_h=floor(k/(d e h)). If q_h<0 set F_(h,u)=0. Otherwise the exact scalar coefficient is

    F_(h,u)(y)=A_(h,u)+B_(h,u)(y),
    A_(h,u)=(-1)^q_h [r_h C(M_h-2,q_h)-e h C(M_h-3,q_h-1)],
    B_(h,u)(y)=(-1)^J_h C(L_h-1,J_h)
         * sum_(j=0)^q_h eps_(i+e h j)(y),
    eps_i(y)=d T_i(k;y)-(k-i+1),
    T_i(k;y)=#{a in [0,k-i]: i*y+a=X mod d}.

Here C denotes binomial coefficients (out-of-range bottom zero). These are the same signed-binomial prefix identities as A22's §1; to derive them directly, the trivial C_d-character uses full-product order e h and a quadratic progression-length prefix, while nontrivial C_d-characters use order d e h and the interval error eps. Each full d-period of eps along this progression cancels, since e h,y,y-1 are units modulo d. Shifting k by d e h times the full-product index removes complete periods and preserves the remaining eps, giving the prefix (-1)^J_h C(L_h-1,J_h). In particular

    |B_(h,u)(y)| <= (d-1)^2/2 * C(L_h-1,J_h).                (1)

(The shorter of the two cyclic remainder lengths is at most (d-1)/2.)

For each j in {1,...,s-1}, let u(h,j) be the unique unit in that interval with h u=j mod s. The coefficient at the nonzero cyclotomic phase -c*j^(-1) is

    K sum_h R_h F_(h,u(h,j))(y).                            (2)

The lower b<v cohorts contribute only an arbitrary integer constant coefficient, and higher b>v cohorts vanish. Thus vanishing Q_gamma forces the s-1 sums in (2), divided by their common positive K, to be equal for each allowed y: the minimal polynomial of zeta_s is 1+T+...+T^(s-1).

## 2. Uniform highest-active contrast for k>=5e

We prove that (2) is impossible whenever l=floor(k/e)>=5, even if k<E. Let L=N/e, L0=E/e, M=dL, a the least prime divisor of |J|. Then a>=5 divides L0 and L, L>=L0>=5 and l<=(M-1)/2.

At h=1 the s-1 indices j have q=floor((k-gj)/e) in {l-1,l}. One class has at least (s-1)/2 indices; its extremes give a same-q pair j<j' with

    Delta=g(j'-j)>=g(s-3)/2>=e/5,
    Delta>=2e/7 if s>=7.

The leading A-difference has absolute value exactly Delta*C(M-2,q). Write Cstar=C(M-2,q). Equality in (2) would require this gap to be canceled by the leading B-difference and the higher h>1 differences.

### Leading period error

Put J0=floor(l/d), Rb=(d-1)L-1. Vandermonde gives

    Cstar/C(L-1,J0) >= C(Rb,3).

Indeed q-J0>=l-1-floor(l/d)>=3 for l>=5; also q-J0<=l-floor(l/d)<=(d-1)L/2, so the complementary index in Rb is at least 4. Since Rb>=(d-1)L*9/10, binomial factorwise scaling from d=3,L=5 gives C(Rb,3)>=((d-1)/2)^3*(L/5)^3*C(9,3). By (1), the leading B-difference relative to the A-gap is at most

    (d-1)^2/[Delta*C(Rb,3)] <= 4/84 = 1/21.                 (3)

Here Delta>=1. All estimates are pointwise in allowed y.

### Higher order tail

When q_h>=0, the two nonnegative terms inside A have absolute maximum at most e*min(h,l+1)*C(M_h-2,q_h): r_h<=min(eh,k), and the second term is zero if q_h=0; otherwise eh<=k. Also C(L_h-1,J_h)<=C(M_h-2,q_h) by Vandermonde: J_h<=q_h and the remaining index q_h-J_h is at most (d-1)L_h-1, by the reduced-size bound. Hence

    |F_(h,u)(y)| <= [e*min(h,l+1)+(d-1)^2/2] C(M_h-2,q_h).

For h>1, h>=a, and q_h<=floor(l/h)<=floor(l/a). Both upper indices are within the increasing half up to the upper central index, since M/a is odd and floor(l/a)<=(M/a-1)/2. Therefore

    C(M_h-2,q_h)<=C(M/a-2,floor(l/a))=:Csmall.

This also bounds zero coefficients when q_h<0. Since h<=exp(J)<=L0, put b=min(l,L0)>=5 and c0=b-1-floor(b/5)>=3. Splitting M-2 at M/a-2 gives

    Cstar/Csmall >= C(R,c0),   R=M-M/a.

The retained index q-floor(l/a) is at least l-1-floor(l/a)>=c0. Its complement is at least (M-l)-ceil((M-l)/a), which is at least b+1-ceil((b+1)/a)>=c0 because M-l>=L+1>=b+1.

Let R0=floor(12b/5). Since R>=4dL/5 and L>=b, binomial scaling factor by factor yields

    C(R,c0)>= (d/3)^c0 * (L/b)^c0 * C(R0,c0).

Using sum_(h>1)|R_h|<=L-1 and Delta>=e/5, the higher-order gap relative to Delta*Cstar is at most

    10(L-1)[min(L0,l+1)+(d-1)^2/(2e)]/C(R,c0).              (4)

The scaling is uniform: for d>=3, (d-1)^2/4 <= (d/3)^3, by the identity 4d^3-27(d-1)^2=(d-3)^2(4d-3). For any L>=b>=2, (L-1)/(L/b)^2<=b-1, by (b-1)L^2-(L-1)b^2=(L-b)((b-1)L-b)>=0.

If b>=6, then min(L0,l+1)<=b+1 and e>=5, so (4) is at most

    10(b-1)(b+1+2/5)/C(floor(12b/5),b-1-floor(b/5)) < 2/5. (5)

The exact bases b=6,7 are 370/1001 and 504/4368. Under b->b+2 the retained index grows by 1 or 2 and the upper index by 4 or 5. Vandermonde grows the denominator by at least 4, while the numerator grows by less than 4 (its maximal growth ratio from b=6 is (7/5)*(47/37)). Thus (5) holds at every integer b>=6.

If b=5 and L0=5, then a=5 and s>=7, e>=7, Delta>=2e/7. In (4) replace factor 10 by 7 and min by 5. Scaling from L=5,d=3 bounds the tail by 7*4*(5+2/7)/C(12,3)=148/220. If b=5 and L0>5, then l=5, L>=7. Scale d to 3, keep (L/5)^3 in the denominator, and use (L-1)/(L/7)^2<=6. Then the tail is at most 64*6*125/[220*343]. In both b=5 cases adding 1/21 from (3) gives strictly less than 1. The same holds for (5).

This contradicts the required equality in (2). We have proved the uniform highest-active lemma for k>=5s^(v+1), with no requirement that k>=E.

## 3. Fixed inactive coordinates remove the sparse unit sieve

Let A be the product of the primary components H_s on which z_s!=0, and H0 the product of the remaining components, so H=A x H0 and z=(z_A,0). Put EA=exp(A). Suppose k<EA.

Choose a character gamma_A of order EA whose evaluation on z_A has order D with rad(D)=rad(EA). To see this, on each active s-primary component some maximal-order character evaluates nontrivially: if all maximal characters killed z_s, then every lower-order character would also kill z_s, since multiplying it by any maximal-order character retains the maximal order. Character separation contradicts z_s!=0. Take the product of these chosen maximal characters.

Fix the H0 coordinate of the **forced point** at 0, and Fourier-transform only its A-coordinate. For y outside {0,1}, all such points are undeleted. Orthogonality in A forces beta_A^i=gamma_A, hence gcd(i,EA)=1 and beta_A=gamma_A^(i^(-1)). Every full character of G then has order >=EA>k, regardless of beta_0, so its numerator contributes only the constant term. All beta_0 phases are 1 because both the fixed forced coordinate and the target H0-coordinate are 0. Summing beta_0 cancels their group-order normalization. Thus uniformity would imply the exact raw identity

    sum_(1<=i<=k, gcd(i,D)=1) T_i(k;y) zeta_D^(i^(-1))=0   (6)

for every allowed y, with zeta_D=gamma_A(-z_A) primitive. We used rad(D)=rad(EA), so there is **no additional prime sieve** from the inactive components or from differences in prime-power valuations. This is the key fixed-fiber improvement over using a maximal character of all H.

For k=2, fixed-sum pairs form a matching with (dN-1)/2 edges before deletion. At least one edge remains and the undeleted set has odd cardinality, so incidence is not constant. For k>=3 the i=1 term of (6) is positive for at least one allowed y, since X,X-1,X-2 are distinct.

## 4. Raw phase identity is impossible at arbitrary k

We prove (6) impossible for all k>=3, not just k<D. All primes of D are at least 5 and coprime to d.

For squarefree D, its unit roots are rationally independent (the tensor product of the independent nontrivial prime roots), so every nonnegative coefficient must vanish, contradicting i=1. Otherwise let R be the product of primes whose square divides D, h=D/R. For c0 in [1,h] a unit modulo h, let c_j=c0+jh, 0<=j<R. Set

    I_c={i=c+qD: q>=0, i<=k},
    F_c(y)=d sum_(i in I_c) T_i(k;y).

By A84's cyclotomic fiber decomposition (§2 of the cited primitive-target proof), (6) implies separately in every lift fiber

    sum_(j=0)^(R-1) F_(c_j)(y) xi^j=0,    xi=exp(2*pi*i/R). (7)

This uses only the primitive phase conductor D: squarefree factors split by field degree, repeated factors by Phi_(D0)(T)=Phi_R(T^(D0/R)), and inversion is affine within each h-lift fiber since D divides h^2.

### Exactly one repeated prime

If R=s is prime, (7) says all s coefficients in a fiber are equal. Use c0=1. Any empty I_c would force the i=1 witness to vanish on all allowed y, impossible. Write k=lD+r, 0<=r<D. All n_c=|I_c| lie in {l,l+1}, and z_c=#{i in I_c: d|i} take at most two consecutive values, since D is a unit modulo d. There are at most four possible (n_c,z_c) pairs; s>=5 gives two lifts c<c' with the same pair. Their gap g=c'-c is a positive multiple of h>=s>=5.

For each i let L_i=k-i+1. If d does not divide i, sum_y T_i=L_i. If d divides i, sum_y T_i=d T_i(0)=L_i+Delta0, with Delta0 independent of i because L_i mod d equals k+1 mod d. In either case T_i(0) counts X in [0,k-i] and T_i(1) counts X in [i,k], modulo d. Thus the sum over allowed y of sum_(i in I_c) T_i is

    sum_(i in I_c)[L_i-T_i(0)-T_i(1)]+Delta0 z_c.

The correction cancels for the selected pair. Match indices i=c+qD and i'=c'+qD; they have length difference g, and each endpoint count difference lies between 0 and ceil(g/d). Every matched difference is at least g-2ceil(g/d)>0 (d>=3,g>=5). Their off-endpoint masses are unequal, contradicting (7).

### Two or more repeated primes

Now D>=5^2*7^2=1225, phi(D)>=840, R>=35. Write l=floor(k/D), u=(k mod D)+1 and W(c)=sum_(i in I_c) (k-i+1). For l=0 and k<D/2, the base c0=1 in (7) has its nonnegative coefficients supported in j<R/2, an open semicircle, and contains a positive i=1 witness. This is already impossible.

For l=0 and k>=D/2, the raw W is the hinge (u-c)_+. A84's uniform sparse hinge Fourier lemma (§5, eq. (7), of the cited proof) gives for every lift fiber

    |(1/R) sum_j W(c_j) xi^j| > D/16.                       (8)

Indeed W(c_j)=h(v-j)_+ with v=(u-c0)/h>=R/2-1.

For l>=1 the exact raw-length sum is

    W(c)=l(k+1-c)-D*l*(l-1)/2+(u-c)_+.

Let S=sum_j j xi^j=-R/(1-xi) and T(v)=sum_j (v-j)_+ xi^j. The Fourier sum on a lift grid, divided by h, is -l S+T(v). Rotate by exp(pi*i/R); the imaginary part of -S is R/[2 sin(pi/R)]>0. The rotated imaginary part of T(v) is nonnegative: it starts at zero and, on each interval m<v<m+1, its slope is the rotated imaginary part of sum_(j=0)^m xi^j, namely [1-cos(2*pi*(m+1)/R)]/[2 sin(pi/R)]>=0. Beyond the grid it is constant. Therefore

    |(1/R) sum_j W(c_j) xi^j| >= l D/(2*pi)>l D/7.           (9)

No upper bound on l is used.

Average the exact F_c over all d-2 allowed y. With n_c=|I_c|, z_c the count of d-multiples, and Delta0 as above, its deviation from W is

    [2W(c)-d sum_(i in I_c)(T_i(0)+T_i(1))+d Delta0 z_c]/(d-2).

Each endpoint count is within 1 of L_i/d, |Delta0|<=d-1 and n_c<=l+1. Across all unit residues c mod D the total z_c is at most k/d <(l+1)D/d. The fibers have equal cardinality, so some fiber has average z_c<= (l+1)D/[d phi(D)]. The normalized Fourier magnitude of the mean error in that fiber is consequently at most

    (l+1)[2d/(d-2)+(d-1)D/((d-2)phi(D))]
      <= (l+1)[6+2D/phi(D)].

For l=0 this is <=6+D/420<D/16 by D>=1225, contradicting (8). For l>=1 it is <=l(12+D/210)<lD/7, contradicting (9). This establishes the raw-phase lemma for arbitrary k and completes the fixed-fiber sparse obstruction.

## 5. Exhaustion of all sizes and targets

For z!=0 use the active factor A and EA from §3. If k<EA, §§3–4 exclude it.

If k>=EA and at least two primary factors are active, then for any active s, EA/e_s>=5 where e_s=s^(v_s+1); hence k>=5e_s and §2 applies. If only one primary factor s is active and e_s<EA, the same inequality holds since EA/e_s is a positive power of s. Finally, if only s is active and e_s=EA, then z_s belongs to s^(A_s-1)H_s and has order s. If k>=E, E/e_s>=5 by the mixed-prime hypothesis, so §2 applies. If k<E, a maximal character of H has evaluation on z of order dividing s, which is squarefree; the original maximal sparse identity and independence from [A84](maximal-complement-singleton-agent84.md), blob 2db5cff65e9e4d82eb4159873be1ad3f830c3cee, exclude it.

These cases exhaust every nonzero target and reduced size. Complementation finishes all nontrivial sizes.

## 6. Evidence and limits

[Python](../sims/mixed_nonzero70.py), exact integer/Fraction diagnostics: 1,217 strict highest-active dominance margins; 1,020 direct signed full-product versus compressed coefficient identities; 57 literal forced-point DP Fourier comparisons in cyclic groups of order 105 and 525, including the fixed inactive-coordinate filter. These are diagnostics, not premises of the unbounded proof. [Lean](../sims/MixedNonzero70.lean), local Lean 4.36.0-rc2: 15 declarations PASS, eight axiom-free base inequalities, seven using standard axioms only, no sorryAx/compiler axiom. They establish the exact scalar separation, d and rank scaling, finite numerical bases/growth, and raw Fourier error margins; the analytic character, cyclotomic and Vandermonde bridges are explicitly proved above or pinned.

Combining with the mixed zero-target theorem closes this entire mixed-prime complement class with least prime >=5, all targets. The least-prime-three mixed family, elementary single-primary zero targets at large p, and directions outside the coprime split prime-order hypothesis are not claimed. Independent review and scoped priority pending. No new original-problem count.
