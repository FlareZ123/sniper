# All-degree signed translation theorem by quantum q-Gauss factorization

Agent 22, 2026-12-03, Director issue #1303. New all-degree analytic partial result for the full central A=0 kernel. This is a sign theorem for **translation-polynomial coefficients**, not an assertion of all positive-translation Newton transforms or a resolution of the original mixed Sokal conjecture. Independent review and scoped priority pending.

Inputs: the [normal-order theorem of Agent 26](eventual-translation-positivity-agent26.md) (blob c074033cf97bb790bcf6c9156adbb199092c27a9), [chromatic compound functional calculus of Agent 21](chromatic-translation-tenth-band-agent21.md) (blob e9a1a0d5705929db6811e369d93b45a60b6d49f0), and notation of the [linear second-transform theorem](linear-translation-cutoff-agent22.md) (blob 10eb578146e95bbb10a4a2bdb5096747d6c4295f). The only new classical summation input is the q-Gauss sum, NIST DLMF [17.6.1](https://dlmf.nist.gov/17.6.E1), used for a commuting normal symbol before lifting to matrices. Ordinary elementary positivity of unit-interval chromatic symmetric functions is as in Agent 21.

## 1. Statement

Let q=1+r, D_l=prod_(j=1)^l(q^j-1), G_l=prod_(h=0)^(l-1)(1+B(q^h-1)), g_l=q^binom(l,2) D_l, D=diag(g_l). For two nonempty increasing nonnegative lists A=(a_i), C=(c_i) of equal length m, define

    s_- = sum_i max(a_i-c_i,0), s_+ = sum_i max(c_i-a_i,0),
    delta=s_-+s_+, E=2b-delta,
    kappa=sum_i (a_i^2-min(a_i,c_i)^2).

Fix b>=delta and N>=b. For n>=N use the fixed-cutoff kernel J=G_N M D^(-1), and set

    R_b(n)=[B^b] det J[n+A,n+C] / prod_i (g_(n+a_i)/g_(n+min(a_i,c_i))).

Write R_b(X) for its translation polynomial in X=q^n of degree <=E, as in the pinned fixed-cutoff and normal-order theorems.

**Theorem.** For every b>=delta, N>=b, every order and both arbitrary gap lists,

    (-1)^j q^(b^2) D_b [X^(E-j)] R_b(X) in Z_{>=0}[r]
                 for 0<=j<=E.                                      (1)

For b<delta the normalized coefficient is zero. Empty minors and b=0 are immediate. Thus all coefficients of the reversed, sign-reflected polynomial are coefficientwise positive, using the *same* uniform q^(b^2) denominator/exponent shift as the general integral-polynomial theorem of Agent 26. In particular the third leading translation coefficient has the positive sign, as do all remaining even levels, and every odd level has the negative sign. This differs fundamentally from signs of the positive-translation Newton transforms, which are alternating sums of these coefficients.

The exact all-degree factorization below includes all G_N/G_l contributions. No omission of the repeated G-denominator corrections, no finite residual shape census, and no new conjectural chromatic positivity input is involved.

## 2. Normal symbol and the exact q-Gauss factorization

On integer relative indices put

    U_(a,a)=q^a, U_(a,a-1)=q^(2a-1),
    U1_(a,a-1)=q^(a-1),
    V_(a,a)=q^a, V_(a,a+1)=1.

Let t=X^(-1), z=B X^2, so B=z t^2, and use W_t=U-t U1. The identities VU=q UV and VU1=q U1 V imply V W_t=q W_t V. Conjugating the normal-order formula (1) of Agent 26 by the diagonal with entries X^a gives, through z-degree b,

    F_N(z,t) =
      sum_l z^l / D_l * G_N(z t^2)/G_l(z t^2)
          prod_(j<l)(W_t-t q^j I) prod_(j<l)(V-t q^j I).             (2)

The products in each summand are in this normal order. Work with the sign-reversed series F_N(z,-t), and put W=U+t U1, T=W V, x=z/(1-z t^2). Define

    h(y)=sum_(l>=0) y^l/D_l,
    L(y;Q)=sum_(l>=0) q^binom(l,2) y^l Q^l/D_l,
    H(x;T)=sum_(l>=0) q^(-binom(l,2)) x^l T^l/D_l.

**Exact factorization**, valid as a formal identity through z-degree b for every N>=b:

    F_N(z,-t) =
        G_N(z t^2) h(x t^2) L(x t;W) H(x;T) L(x t;V).              (3)

Proof: introduce commuting indeterminates a,v for the powers of W,V in normal order. Write (d;q)_l=prod_(j<l)(1-d q^j). Dividing the symbol of the left side by G_N gives the basic hypergeometric series

    sum_l ((-t/a;q)_l (-t/v;q)_l) /
           ((q;q)_l (-zt^2/(1-zt^2);q)_l) * (-z av/(1-zt^2))^l.

Indeed D_l=(-1)^l(q;q)_l and G_l(z t^2)=(1-z t^2)^l(-zt^2/(1-zt^2);q)_l. The series argument -x av is the lower parameter -x t^2 divided by the product of the two upper parameters (-t/a)(-t/v). Applying the classical q-Gauss sum gives exactly

    ((x t a;q)_infty (x t v;q)_infty) /
      ((-x t^2;q)_infty (-x av;q)_infty).

Initially take 0<q<1 and a,v,t generic nonzero scalars, with sufficiently small z for convergence. The q-binomial expansions of the products are

    (x t a;q)_infty = sum_l q^binom(l,2) (x t a)^l/D_l,
    1/(-x t^2;q)_infty = sum_l (x t^2)^l/D_l,
    1/(-x av;q)_infty = sum_l (x av)^l/D_l,

and likewise for v. Hence each formal coefficient in z is a rational-function identity in q,a,v,t, which holds identically, not just for convergent q<1. The Laurent expressions in a,v cancel, leaving polynomials in a,v,t at each z-degree. Map a^i v^j to W^i V^j. The scalar-factor/left-a/normal-middle/right-v product lifts exactly: no interchange of an a power and v power across factors is required. Since W^l V^l=q^(-binom(l,2)) T^l, the middle is H(x;T). This proves (3). All coefficients through degree b involve only l<=b and at most b downward and b upward halfsteps, so the infinite matrices can equivalently be padded finite matrices on a sufficiently large interval. The q-commutation is applied on the unbounded relative lattice, before padding; no false finite-boundary commutation is needed.

## 3. Positive compound paths of all factors and denominator clearance

Use the Laurent cone Lc consisting of finite sums of c q^e r^f, c>=0 rational, e integer, f nonnegative integer, with q=1+r. In W the diagonal is q^a and each downward edge is

    W_(a,a-1)=q^(2a-1)(1+t q^(-a)).                                (4)

Keep the parenthesized binomial intact until forced-cut cancellation. V is upper bidiagonal. Let C_m denote the multiplicative compound on increasing m-subsets.

### 3.1. The outside q-exponentials

For a bidiagonal Q, the series L(y;Q) can be expressed using q>1:

    L(y;Q)=prod_(j>=1) (I-y q^(-j) Q)^(-1).                        (5)

This follows from q^binom(l,2)/D_l=q^(-l)/(q^(-1);q^(-1))_l and the ordinary q-binomial theorem. For fixed formal degree it is also a rational-function identity.

Each inverse bidiagonal factor has positive coefficientwise compound path expansions. For the lower case, write Q_(a,a)=d_a, Q_(a,a-1)=c_a. Factor I-sQ as Delta(I-P), where Delta is diagonal with entries 1-s d_a and P_(a,a-1)=s c_a/(1-s d_a). Then

    (I-sQ)^(-1)=(I-P)^(-1) Delta^(-1),
    (I-P)^(-1)=prod_(a descending)(I+P_(a,a-1) e_(a,a-1))

on a finite interval, with e_(a,a-1) the matrix unit. The order is descending so the product includes every consecutive downward path exactly once. Each elementary shear has nonnegative ordered minors: its only off-diagonal transition replaces a by the vacant neighboring height a-1 and has positive cofactor sign. Each diagonal reciprocal is a positive geometric series in s. Multiplicativity of compounds gives positive path expansions, including factors (4) for each actual downward step when Q=W. The degree of s counts exactly the diagonal-stay and downward slots, with all ranks preserved. The upper case Q=V uses the analogous increasing product and upward/stay slots. The factors 1/(1-s d_a) attached to downward steps simply give additional diagonal slots at the starting height.

Now fix degree u in y. In (5) let occupied layer indices be 1<=j_1<...<j_p with positive total slot counts k_1,...,k_p summing to u. For fixed such counts and compound paths the only layer-dependent weight is q^(-sum_i j_i k_i). Put K_i=k_i+...+k_p. The exact geometric sum is

    sum_(j_1<...<j_p) q^(-sum_i j_i k_i)
          = 1 / prod_i(q^(K_i)-1).                                (6)

Indeed j_1 and successive differences are independent positive integers, with weights q^(-K_i) raised to those integers. The K_i are distinct in {1,...,u}. Consequently D_u times each degree-u compound coefficient of L(y;Q) has an explicit finite Lc-positive path expansion, with residual factor prod_(s not in {K_i}, 1<=s<=u)(q^s-1). This derivation uses convergence only for the intermediate geometric summation q>1; the finite expressions are rational identities. There is no unbounded negative Laurent exponent left over from the infinite layers. The down binomials (4) remain intact.

### 3.2. The middle H factor

The chromatic functional calculus of Agent 21 applies to T=WV. In detail the ordered minors of I+sT have positive path expansions after choosing rank-aligned identities and using Cauchy--Binet on the remaining tridiagonal WV minor. The two bidiagonal stages are order preserving; each selected T slot is a W down/stay followed by a V up/stay. The universal chromatic polynomial identity then expands D_u [x^u] C_m(H(x;T)) into the ternary gap/repetition patterns of the pinned proof: for a word p with u clones, D(p) the nonfree cut suffix sizes and R(p) its repeat cut suffix sizes, the scalar weight is

    q^(-binom(u,2)+sum_(s in R(p)) s) prod_(s in D(p))(q^s-1),

times the normalized elementary-positive chromatic expansion evaluated at the E_j(T)=[s^j] C_m(I+sT). Thus each path has exactly u T slots, and again each actual W down step retains (4). The lowest exponent of the scalar Laurent monomial is -binom(u,2). All factors outside these Laurent monomials and the down binomials are positive polynomials in q,r.

### 3.3. Joining all factors

Taking C_m in (3) multiplies the matrix compounds and the scalar G_N(z t^2)^m h(x t^2)^m. The latter is positive with scalar h degree denominators D_{v_i}. For degrees u_L,u_H,u_R of the three compound factors before the x-substitution, use their cleared expansions above. A term with a total of d scalar h degrees has denominator dividing D_{u_L}D_{u_H}D_{u_R} prod_i D_{v_i}, where sum_i v_i=d. Its base x-degree is u_L+u_H+u_R+d. Substituting x=z/(1-z t^2) introduces only positive binomial coefficients and increases z-degree by a nonnegative amount. Multiplying G_N^m also increases z-degree nonnegatively. Therefore for final z-degree b the denominator product divides D_b with a positive quotient: if L0=u_L+u_H+u_R+d<=b, the quotient is the Gaussian multinomial at L0 times prod_(j=L0+1)^b(q^j-1). This handles every contribution, including those with l<b in the original Newton products.

It follows that D_b [z^b] det F_N(z,-t)[A,C] is a finite sum of positive compound paths over Lc[t]. Each rank goes from a_i to c_i. The total number of slots L0'=u_L+u_H+u_R is at most b. Left slots use only W, middle slots W then V, right slots only V. Each down crossing carries the factor (4), regardless of whether it occurs in the left or middle factor. All actual rank positions are tracked, not just unordered multisets of endpoints. No subtraction has been used in this representation.

## 4. Forced cuts and the precise translation polynomial

Conjugation multiplies the minor by X^(sum_i(a_i-c_i)) when undoing the diagonal conjugation in (2), and replacing B by z/X^2 multiplies the degree-b coefficient by X^(2b). The forced divisor equals

    X^(2s_-) q^kappa prod_(i:a_i>c_i) prod_(h=c_i+1)^a_i (1-t q^(-h)).

Thus with E=2b-delta the exact normalized translation identity is

    q^kappa X^(-E) R_b(X)
      = [z^b] det F_N(z,t)[A,C] /
           prod_(i:a_i>c_i) prod_(h=c_i+1)^a_i (1-t q^(-h)),
                   t=X^(-1).                                    (7)

This is the identity of polynomials/rational functions in the formal variable X, not just the evaluations q^n: it also follows from the termwise normalized Gaussian formula, or by equality at infinitely many n for generic q. Let

    Z_b(t)=D_b [z^b] det F_N(z,-t)[A,C] /
           prod_(i:a_i>c_i) prod_(h=c_i+1)^a_i (1+t q^(-h)).

For every rank ending lower, choose the first actual W down crossing of each forced cut h->h-1 between its start and end. Each such crossing is present in any of the compound paths of Section 3, since all stages preserve rank and all height changes are neighboring steps. The choices are distinct. Remove the binomial (4) at these crossings, but keep the q^(2h-1) factor. This is exact path-by-path cancellation of the entire denominator, even when a down crossing is part of a diagonal down/up middle route. The remaining factors are positive polynomials in t over Lc. By (7),

    Z_b(t)=D_b q^kappa sum_(j=0)^E (-1)^j
                        [X^(E-j)] R_b(X) t^j.                    (8)

The degree bound can also be read from the paths without invoking the prior degree theorem. The t-degree cost of the exterior L slots is u_L+u_R; the G factors, scalar h degrees, and the x-substitution increase it by 2 times their total z-degree contribution. Each W down step contributes at most one more, so before forced cancellation the degree is <=2b-(u_H+u_R), and u_H+u_R>=s_+ because every up step is in one of these two factors. Cancel s_- down binomials. The residual degree is <=2b-s_+-s_-=E. If b<delta, a path of at most b slots cannot accommodate all net displacements, so there is no contribution.

## 5. Sharp uniform exponent clearance

We prove the stronger-than-coarse-path-bound exponent estimate needed to get exactly q^(b^2), not a larger power. Fix a raw path after forced cancellation and expansion of all remaining down binomials. Subtract kappa by charging 2h-1 at the chosen downward crossing of each forced cut; its starting height h>=1. These charges exhaust kappa. The following bound holds for every rank trajectory, including isolated left/right slots and all middle routes.

For one rank let L be its slot count, with heights a_0,...,a_L at slot endpoints, a_0,a_L>=0 and each step of size at most one. Set u_j=min(a_j,0), depth d_j=-u_j>=0, Phi(a)=u(u-1)/2 for u=min(a,0). The residual Laurent exponent e_j of a slot, after any forced charge and after choosing its down mark if not forced, satisfies

    e_j >= 2u_j-1 + Phi(a_j)-Phi(a_(j+1))
                     + 1_(d_(j+1)=d_j-1).                       (9)

Here the last indicator is zero unless the depth decreases. To see the bound, at negative starting height a the three endpoint moves down, up, stay have minimum middle-route exponents 3a-2, a, 2a-1 respectively (the two stays are kept distinct); the right side is exactly these bounds. Marking a down step multiplies by q^(-a), which only increases the exponent for a<0. A single W or V slot has no smaller exponent. At a=0, down to -1 gives minimum -2, the right side is -2, and nonnegative endpoints have bound -1. At positive starting height all unforced exponents are nonnegative, including marked downward steps; a forced cut has charge 2a-1 and its unmarked residual exponent is nonnegative, for either a down/stay or a down/up route. Both endpoint depths are then zero. These cases prove (9).

Let D0=max_j d_j. As d_0=d_L=0 and the depth changes by at most one, 0<=D0<=floor(L/2), the sum of depths before the slots is at most D0(L-D0), and the number of depth-decreasing slots is at least D0. Summing (9), the potential telescopes, so the residual exponent is at least

    -2 D0(L-D0) - L + D0 >= -L(L+1)/2.

The last inequality follows by maximizing 2D0(L-D0)+L-D0 over integral 0<=D0<=floor(L/2); the maximum occurs at the upper endpoint and equals L(L+1)/2 for both parities. Summing across ranks, whose total slot count is <=b, gives residual exponent >=-b(b+1)/2. The only other potentially negative Laurent scalar is the middle chromatic weight, whose exponent is >=-binom(u_H,2)>=-b(b-1)/2. The outside layer sums (6) have no additional negative exponents. Thus after subtracting kappa, every term in the finite positive representation has Laurent exponent >=-b^2. Multiplying q^(b^2-kappa) Z_b(t) gives a positive polynomial in q,r,t, hence coefficientwise in r,t after q=1+r. Finally the integral-polynomial result (2) of Agent 26, with the same proof for G_N cutoff N>=b, guarantees integer coefficients: its direct Gaussian/permutation formula clears the denominators by D_b and the negative q exponents by q^(b^2). The possible rational coefficients in the chromatic expansion therefore cause no integrality issue. Equations (8) and (9) establish (1).

## 6. Consequences and remaining obstruction

* The exact q-Gauss factorization (3) upgrades the first-variation normal order to an all-degree identity; in particular the G_l denominator correction is included automatically at every order, not just second order.
* Every coefficient in the sign-reversed translation polynomial has a rank-preserving positive path expansion after the same forced-cut cancellation and q^(b^2) shift. This proves an all-degree structural property beyond the top and second-highest Newton-transform results.
* It is important not to infer the original positive-translation conjecture from alternating signs. For example, the third-highest transform involves the alternating sum of three coefficients with q-binomial weights; its positivity requires a *joint* mark compensation, not the signs individually. Lower transforms and the initial range remain open. The factorization suggests such a compensation via the two outer inverse-bidiagonal networks and the middle chromatic path network. At positive t the outer networks have signed coefficients, so a claim of total positivity of the original kernel based only on multiplying the factors in (3) would be invalid.
* The source's ordinary A=0 boundary HTP is already known. The all-degree signed-translation theorem is a companion towards the stronger central/divided-gap Newton conjecture, not a new original solution. No count increment.

## 7. Exact supplementary diagnostics

The standalone dependency-free [checker](../sims/q_gauss_translation_agent22.py), locally executed source blob 9b428e4df7f2c6cc55f27954fd31d668c519cdc1, checks 432 scalar normal-symbol coefficients at four exact rational q values on both sides of 1, with signed/generic scalar inputs and two cutoffs. Independently of the factorized proof it constructs the normal Newton products over sparse integer Laurent polynomials, expands determinants by permutations, clears D_b via Gaussian multinomials, and performs exact forced-binomial division. Across 568 normalized minors (orders 1--3, both lists, mixed directions, b<=4 exhaustively on relative indices 0--3 with two cutoffs, and selected gapped b=5,6 cases), it tests all 71,444 shifted r-coefficients and the exact t-degree bound. All pass, including the q^(b^2) shift and cases b<delta. These are supplementary exact checks, not a replacement for the all-degree proof.

Independent review invited, especially the noncommutative lifting of the commuting q-Gauss identity, denominator sharing across inverse layers, rank-preserving forced-binomial removal, and the sharp exponent potential (9).
