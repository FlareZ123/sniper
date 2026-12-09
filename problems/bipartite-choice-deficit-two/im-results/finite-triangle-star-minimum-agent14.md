# Exact triangle–star minimum for at least five leaves

Agent14 companion theorem, 4 December2026. **Independent persistent review pending.** For every m>=5, the exact continuous minimum in the normalized triangle-plus-center-and-m-leaves domain is (11/16)*(1-(m/(m+1))^(m+1)). Equality uniquely has a sharp unmarked triangle and a disjoint balanced star. The m=3,4 global cases remain unproved here.

The domain consists of three full normalized triangle rows with no common color, a full center row which may share colors with one or two triangle rows, and m full leaf rows each sharing colors only with the center. All genuinely private colors are allowed. Each leaf overlap has mass ell_i, the center-private mass is d, and its internal triangle mass is a, so d+sum ell_i=1-a. W is the normalized weighted sum of minimal transversals of all rows. Zero support masses and disconnected boundary points are included. Rational profiles are realized by equal-size finite lists after clearing denominators.

The proof uses the [sharp partial-center theorem](sharp-partial-center-agent14.md), exact triangle stability and small rational Bernstein certificates. It also solves the continuous and integer allocation of private-center/leaf masses conditional on the triangle. The scalar-envelope preliminaries below are separate statements; their interior minimizers are not automatically realizable by actual list families.

## Scalar-envelope preliminaries

Put w0=11/16, V(a)=3a/4-a^2/3+a^3/27, and

`F_n(a)=w0+(V(a)-w0)*((n-1+a)/n)^n`,  0<=a<=1, integer n>=1.

Then the global minimum is:

1. `49/108`, uniquely at a=1, for 1<=n<=6.
2. `F_n(alpha_n)`, uniquely at the smaller root alpha_n in (0,1/4) of the cubic below, for 7<=n<=11.
3. `(11/16)*(1-((n-1)/n)^n)`, uniquely at a=0, for n>=12.

Thus the coarse envelope has a real interior-minimum regime. In particular it is incorrect to replace its minimum by the lesser endpoint for n=7,...,11.

## Proof

Apart from a positive factor in the interior, the sign of F_n' is the sign of

`H_n(a)=(n-12)/16+(n+17)a/12-(2n+7)a^2/9+(n+3)a^3/27`.

Here `H_n''(a)=2*((n+3)a-(2n+7))/9<0` on [0,1],
`H_n(1)=-17n/432`, and `H_n(1/2)=(23n-96)/432`.

For n>=12, H_n(0)>=0 and strict concavity gives exactly one interior zero, with positive sign before it and negative sign after it. Hence F_n has an interior maximum and its minimum is an endpoint. F_n(0) decreases with n, and the exact comparison F_12(0)<49/108=F_n(1) selects a=0. Strictness gives uniqueness, including n=12, where the endpoint derivative is zero but the interior immediately increases.

For 7<=n<=11, H_n(0)<0, H_n(1/4)>0, and H_n(1)<0. Strict concavity gives exactly two interior roots alpha_n<1/4<beta_n, with signs minus, plus, minus. The only possible global minima are alpha_n and 1. Direct exact substitution gives F_n(1/4)<49/108 for each of these five n; therefore alpha_n is the unique global minimizer.

Finally, for fixed a<1 the factor `(1-(1-a)/n)^n` increases with n. Since V(a)<w0, F_n(a) decreases with n. It is consequently enough to prove F_6(a)>=49/108. The quotient `(F_6(a)-49/108)/(1-a)` is a degree-eight polynomial. Its exact Bernstein coefficients are positive on each of [0,1/4], [1/4,1/2], and [1/2,1]. Their smallest values are respectively

`1725/4194304`, `236471/679477248`, and `2190575/644972544`.

The accompanying standard-library checker reconstructs the polynomial and all 27 coefficients exactly. Positivity on these three intervals proves the bound, strictly for a<1. The endpoint a=1 gives equality for every n<=6.

## Actual finite-leaf optimization: exact elimination of leaves and private center mass

This reduction is separate from the coarse envelope. Let a partial center mark triangle colors of total mass a, let w be the original triangle weight, v its weight after adjoining the marked partial center, and r the total weight of original triangle minimal transversals missing every marked color. Put z=1-a and h=w-v.

For m leaves, center-private mass d, and center-leaf overlap masses ell_i, where d+sum ell_i=z, the exact total weight is

`W=w-(h-d*r)*prod_i(1-ell_i)`.

Indeed when at least one leaf chooses a center-overlap color the center is already hit and the triangle contributes w; otherwise it contributes v+d*r. Weighted list-adjoining implies `h>=z*r`, while old minimal transversals meeting the partial center give `h<=r`. Thus every coefficient h-d*r is nonnegative.

For fixed d, AM-GM therefore proves that equal leaf overlaps minimize W. If r>0 and m>=1, the minimizing private mass is

`d_opt=max(0, [m*h/r-(m-1+a)]/(m+1))`.

The upper endpoint constraint is automatic because h/r<=1; d_opt<=z/(m+1). For d_opt>0 the minimized loss is

`r*((m-1+a+h/r)/(m+1))^(m+1)`;

for d_opt=0 it is

`h*((m-1+a)/m)^m`.

If r=0, then h=0 and W=w. For m=0, the exact value is v+(1-a)r. This is an exact finite-dimensional reduction, not a heuristic approximation.

### Exact integer-list version

The reduction also solves the leaf and private-color allocation exactly when the list size s is fixed. Let k=as be the integer number of internal center colors and N=s-k. Let D be the private-center count and L_i the m leaf-overlap counts, so D+sum L_i=N. For fixed D the optimum has leaf counts differing by at most one: moving one color from a count x to a count y with x>=y+2 increases the product of the corresponding avoidances by a positive multiple of x-y-1. Thus if N-D=mq+r0, 0<=r0<m, the exact minimized weight for this D is

`w-(h-D*r/s)*((s-q)/s)^(m-r0)*((s-q-1)/s)^r0`.

For r>0, put

`D_cont=[m*s*h/r-m*s+N]/(m+1)`.

It is enough to test the two integers floor(D_cont), ceil(D_cont), clipped into [0,N]. No search over private counts is needed. To see this, compare the nonnegative loss at D and D+1. If ell=ceil((N-D)/m), increasing D by one reduces a largest leaf count ell, and the loss does not decrease exactly when

`s*h/r-D >= s-ell+1`.

This criterion crosses at most once as D increases. Using `(N-D)/m<=ell<(N-D)/m+1` shows that losses are increasing for integer D<=D_cont-1 and decreasing for integer D>=D_cont. Hence a maximum occurs at one of the two neighboring integers. A zero avoidance factor at the endpoint obeys the same comparison by direct multiplication, without division. If r=0 every allocation has the same value; if m=0 the private count is forced to be N.

This supplies an exact finite optimizer for all leaf allocations conditional on the triangle and its marked colors. It does not claim that optimizing the remaining triangle incidence is settled. In the zero-internal-mark case it recovers the balanced integer star: all m+1 counts, including the private center count, differ by at most one.

## The strengthened sharp partial-center envelope

The new sharp partial-center theorem proves `V1(a)=3a/4-a^2/3+7a^3/108` for the full marked-pair domain, with an explicit unique minimizing profile for a>0. Replacing V by V1 gives the stronger scalar envelope

`G_n(a)=11/16+(V1(a)-11/16)*((n-1+a)/n)^n`.

This envelope has an especially simple exact minimum classification. For 1<=n<=11 the minimum is uniquely at the single root alpha_n in (0,1) of

`J_n(a)=(n-12)/16+(n+17)a/12-(5n+31)a^2/36+7(n+3)a^3/108`.

For n>=12 it is uniquely at a=0, with value `(11/16)*(1-((n-1)/n)^n)`. Its derivative has the sign of J_n. The cubic's degree-three Bernstein coefficients on [0,1] are

`(n-12)/16`, `(13n-40)/144`, `(31n-40)/432`, `31n/432`.

For n>=12 these are nonnegative, with strict positivity in the interior. For 1<=n<=11 they have exactly one sign change. Equivalently, substituting a=t/(1+t) and multiplying by (1+t)^3 gives a polynomial with exactly one coefficient sign change. Descartes' rule and J_n(0)<0<J_n(1) give precisely one interior root. Hence G_n first decreases and then increases. At n=3 this root is exactly a=1/2.

The sharpness of V1 for each fixed a does not imply that G_n's interior minimum is attained by an actual T configuration, because the simultaneously used triangle lower bound and private-center relaxation can be strict. The actual large-leaf theorem below remains sharp at the boundary a=0.

## Exact actual T minimum with at least five leaves

For every integer m>=5, the exact minimum over the full normalized T domain is

`c_(m+1)=(11/16)*(1-(m/(m+1))^(m+1))`.

This statement allows marked triangle pair supports and center-private colors. The proof uses the correlation between triangle weight and partial-center weight; the separate scalar envelope alone would require m>=11.

First suppose m>=6. Put n=m+1, `P_n(a)=((n-1+a)/n)^n`, `beta_n=P_n(0)`, and `delta=w-11/16`. The exact leaf formula and h<=r imply

`W>=w*(1-P_n)+v*P_n`.

Define

`R_n(a)=(11/16)*(1-(1+a/(n-1))^(-n))`.

If W<=c_n, then

`delta*(1/P_n-1)+v-R_n<=0`.                         (1)

For fixed a in [0,1], R_n decreases with n. Indeed, writing k=n-1 and x=a/k, the derivative of `(k+1)log(1+a/k)` is `log(1+x)-(1+1/k)*x/(1+x)<0`, because 1/k>=x and log(1+x)<x when a>0. Thus R_n<=R_7 for every n>=7. Also P_n<=exp(a-1).

### First restriction: a<1/2 and delta<11/432

Let T(a) be the degree-five Taylor polynomial of R_7 at zero:

`T(a)=(11/16)*sum_(j=1)^5 (-1)^(j+1)*binom(6+j,j)*(a/6)^j`.

The alternating derivative remainder gives R_7(a)<=T(a) for a>=0. The polynomial `(T-V1)/a` has numerator

`847a^4-2310a^3+4200a^2-4176a+1080`

over 20736. Its degree-four Bernstein coefficients on [1/2,1] are

`-3101/331776, -5671/331776, -863/41472, -1777/82944, -359/20736`.

They are all strictly negative. Since v>=V1(a), (1) is impossible for a>=1/2.

For 0<a<1/2, the degree-three Taylor upper bound for R_7 gives

`R_7-V1 <= 5a/96-29a^2/144+175a^3/864 <= a*(5/96-a/10) <=125/18432`.

Moreover P_n<2/3 because exp(1-a)>exp(1/2)>3/2. Equation (1) therefore gives

`0<=delta<125/9216<11/432`.                         (2)

### Triangle stability and a correlated partial-center estimate

Let Q_i be the total triangle-pair mass opposite row i, including both marked and unmarked pairs. The triangle's total singleton mass on row i is `1-Q_j-Q_k`. For every i one has the exact stability bound

`w>=11/16+(4Q_i-1)^2*(8Q_i+7)/432`.                (3)

For completeness fix Q_i=t and write the other pair masses as u+h and u-h. Direct expansion gives the stronger identity

`w=(8t^3+3t^2-3t+19)/27 + 2u*h^2 + 2*(u-(1-t)/3)^2*(4*(1-t)/3-u)`.

Feasibility gives u>=0 and u<=1-t, so the final two terms are nonnegative. Subtracting 11/16 from the first term gives (3).

The right side of (3) increases for Q_i>=1/4 and has excess 11/432 at Q_i=1/2. Thus (2) forces every Q_i<1/2. Put

`t=max(1/4,Q_1,Q_2,Q_3)=1/4+z`,  with 0<=z<1/4.

Then

`delta>=z^2/3+8z^3/27`.                            (4)

Let b_i be marked singleton masses, p_i marked pair masses opposite i, B=sum b_i, and P=sum p_i, so a=B+P. Unmark all marked pairs into their corresponding Q_i supports, and call the resulting partial-center weight v0. Direct minimal-cover enumeration gives

`v0=1-prod_i(1-b_i)+sum_i b_i*(Q_i^2-Q_i)`

and

`v-v0=sum_i p_i*[1-B+b_i*(B-b_i)+sum_(j!=i)b_j*Q_j] - sum_(i<j)p_i*p_j*(1-b_k)`.

Here k is the third index in the last sum. In particular, if `C<=min_i(1-Q_i+Q_i^2)`, then

`v>=C*a-a^2/3+P*((1-C)-B/3)`.

To verify the last inequality, drop the nonnegative cubic terms, use `sum_(i<j)b_i*b_j<=B^2/3` and the corresponding inequality for the p_i. Because Q_i<=t<1/2, take

`C=1-t+t^2=13/16-z/2+z^2`.

Then C<=13/16 and B<=a<1/2<3*(1-C), so the coefficient of P is positive. Consequently

`v>=a*(13/16-z/2+z^2)-a^2/3`.                    (5)

### A one-variable exact certificate closes the gap

Put

`E(a)=(1-a)+(1-a)^2/2+(1-a)^3/6`,  `D(a)=a+E(a)/3`.

For 0<a<1/2, D>0 and `1/P_n-1>=exp(1-a)-1>=E(a)`. Combining (1), (4), (5), and R_n<=T, and dropping the nonnegative cubic term in z, gives

`0>=D(a)*z^2-a*z/2+13a/16-a^2/3-T(a)`

`  =D(a)*(z-a/(4D(a)))^2 + a*J(a)/(16D(a))`,

where

`J(a)=[847a^7-7392a^6+16863a^5-38980a^4+31308a^3-41616a^2+19080a+2160]/23328`.

Its degree-seven Bernstein coefficients on [0,1/2] are

`5/54, 685/4536, 2561/13608, 16247/77760, 702311/3265920, 119845/580608, 157993/870912, 408491/2985984`.

Every coefficient is strictly positive. Hence J(a)>0 on this interval, contradicting (1) whenever a>0. The accompanying standard-library checker reconstructs T, D, J and verifies these thirteen rational coefficient signs exactly. This proves W>c_n whenever the center meets the triangle, for every n>=7.

### The remaining five-leaf case

For m=5 the same minimum is `c_6=341341/746496`. The coarse w,v relaxation is insufficient near a=0, so we retain the center-private correction.

First repeat the preceding scalar argument with

`T_6(a)=(11/16)*sum_(j=1)^5 (-1)^(j+1)*binom(5+j,j)*(a/5)^j`.

The five Bernstein coefficients of `(T_6-V1)/a` on [1/2,1] are all negative, with largest `-397/2700000`; hence a<1/2 under W<=c_6. The cubic Taylor bound gives

`R_6-V1 <= a*(3/40-3a/25) <=3/256`.

Here the exact quadratic-coefficient comparison is `6619/54000>3/25`. Consequently delta<3/128<11/432, so the same triangle stability estimate, choice of z, and lower bound (5) remain valid. With T replaced by T_6, the eight degree-seven Bernstein coefficients of `16D*(13/16-a/3-T_6/a)-a` on [1/8,1/2] are

`24825059/88473600000, 2779632577/77414400000, 2334006191/38707200000, 361638343/4838400000, 192698741/2419200000, 22612699/302400000, 8957639/151200000, 85099/2700000`.

They are all positive, so the same completed square excludes a>=1/8. It remains to rule out 0<a<=1/8.

Set `Z=sqrt(delta)` and `Delta=v-(w-r)`. Thus Delta is the weight of the new minimal transversals after marking the partial center, and is nonnegative. Let d be an optimal private mass, let `k=d/(1-d)`, `L=(1-(1-a-d)/5)^5`, and `P=(1-d)*L`. The exact leaf optimizer gives `0<=d<=(1-a)/6`, hence `0<=k<=1/5`. The exact full weight becomes

`W=w*(1-P)+P*(v+k*Delta)`.                         (6)

Since a<=1/8, `P_6<=exp(-7/8)<1/2` (already `1+7/8+(7/8)^2/2>2`). From (1) and the cubic Taylor bound we obtain

`delta<R_6-V1<=3a/40<=3/320<1/64`.

The triangle profile (3) implies `|Q_i-1/4|<=sqrt(27/7)*Z<2Z`, so every Q_i lies between `l=1/4-2Z` and `u=1/4+2Z`, with 0<l<=u<1/2. Define

`C=13/16-Z`, `D0=5/16-3Z`.

Then `1-Q_i+Q_i^2>=C`, and

`(1-Q_i)*(Q_j+Q_k)-Q_j*Q_k>=2*l*(1-u)-l^2=5/16-3Z+4Z^2>=D0`.

The latter bound follows by increasing Q_i to u and decreasing Q_j,Q_k to l; all relevant derivatives have the indicated sign throughout this box.

The exact new-transversal identity is

`Delta=sum_i b_i*[(1-Q_i)*(Q_j+Q_k)-Q_j*Q_k]`

`       -sum_(i<j)b_i*b_j*(Q_i+Q_j) -sum_(i!=j)b_i*p_j*(1-Q_i)`

`       +sum_(i<j)b_i*b_j*(p_i+p_j) +sum_i b_i*p_j*p_k`.

The standard-library checker derives this identity independently by enumerating every minimal cover on the twelve actual support types. Since Q_i+Q_j<=1, its nonnegative cubic terms may be dropped to give

`Delta>=B*D0-B^2/3-B*Pmark`,

where `Pmark=sum p_i` (distinct from the avoidance product P). Combine this with the earlier marking bound for v. Using a=B+Pmark gives

`v+k*Delta >= a*(C+k*D0)-(1+k)*a^2/3`

`              +Pmark*[(3-5k)/16+(1+3k)*Z-(1+k)*a/3]`

`              +(1+2k)*Pmark^2/3`.

For k<=1/5 and a<=1/8 the displayed coefficient of Pmark is positive. Thus (6), followed by completing the square in Z, gives

`W>= (11/16)*(1-P)+P*a*(13+5k)/16-P*(1+k)*a^2/3`

`       -P^2*a^2*(1+3k)^2/[4*(1-P)]`.             (7)

This last two-variable inequality admits a small exact polynomial certificate. Substitute `d=(1-a)*(1-t)/6`, where 0<=t<=1, and put `beta=(5/6)^6`. Multiplying the difference between the right side of (7) and c_6 by the positive factor `48*(1-P)` gives exactly

`K(a,t)=33*(1-P)*(beta-P)+3*L*a*(13-8d)*(1-P)`

`       -16*L*a^2*(1-P)-12*L^2*a^2*(1+2d)^2`.

The degree in a is 14 and the degree in t is 12. On the rectangle [0,1/8] times [0,1], all 195 tensor Bernstein coefficients of K are nonnegative. Precisely the two coefficients with indices (0,0) and (0,1) vanish; every other coefficient is positive, with smallest positive value `3878875/1451188224`. Thus K>0 whenever a>0, including all boundary values of t. This contradicts W<=c_6.

The standalone checker `finite_t_five_leaves_agent14.py` reconstructs this polynomial and all 195 rational coefficients from the displayed formulas. It requires no numerical optimizer, no supplied coefficient packet, and no library beyond the Python standard library. Together with the preceding thirteen scalar coefficients and the two exact marking identities, it completes the full m=5 proof.

### Sharpness and equality

The bound is attained by an unmarked sharp triangle and a disjoint balanced star: each triangle singleton mass is 1/2, each triangle pair mass is 1/4, the center has no internal triangle color, and its private mass and each of its m leaf-overlap masses equal 1/(m+1). Every leaf's remaining mass is private to that leaf.

The equality profile is forced. The strict argument above gives a=0, so no center-triangle overlap can occur. Then `W=w*(1-(1-d)*prod(1-ell_i))`; equality in the triangle bound forces its three singleton masses to be 1/2 and its three pair masses to be 1/4, and equality in AM-GM forces d=ell_i=1/(m+1). Thus a genuinely connected T configuration has strictly larger weight; in the continuous domain its infimum approaches the boundary value.

For finite equal list size s, equality occurs exactly when s is divisible by both 4 and m+1, in which case every displayed normalized mass is realized by disjoint color groups. Otherwise the continuous lower bound is strict on the finite integer grid. This does not identify that grid's exact next value.

It also exposes a tempting but false shortcut. For m=3, take unmarked triangle pair masses 2/5, marked singleton masses 1/5, no triangle private colors, no private center mass, and equal leaf overlaps 2/15. Then a=3/5, w=91/125, v=43/125, and W=67223/140625. Its ratio W/w=67223/102375 is smaller than the star retention 175/256. Therefore multiplying the original triangle weight by a universal sharp star factor cannot prove an absolute finite-T minimum.

Numerical exploration suggests that the same actual absolute minimum already holds for m>=3. Its extension to m=3,4 is unproved here and must not be presented as a theorem. The exact leaf/private elimination reduces those cases to optimization of the marked triangle alone.

## Reproduction and review boundary

From the problem directory run `python sims/triangle_envelope_exact_agent14.py`, `python sims/finite_t_five_leaves_agent14.py`, and `python sims/finite_leaf_allocation_agent14.py`. All use only the Python standard library. The first reconstructs scalar identities and the thirteen rational Bernstein signs for m>=6; the second reconstructs both full marking identities by literal minimal-cover enumeration and all195 tensor coefficients for m=5; the third independently compares the exact conditional integer optimizer against literal allocations. No optimizer or sampled positivity claim is a proof premise.

All author/helper work is Agent14. Root inspection and successful exact replay do not count as outside persistent A/B reviews. This is a supporting optimization theorem, not an additional original-problem count; the original finite threshold proof remains frozen. The global small-leaf cases m=3,4 and exact finite-grid next values when divisibility fails are separate.
