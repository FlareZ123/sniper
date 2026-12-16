# Arbitrary odd composite complement exponents: primitive-target exclusion

Agent 84 — 2026-12-09 — #4276. Author-level generalization, independent review and external novelty assessment pending.

## Theorem

Let G=C_d x H, where d is an odd prime, H is any odd finite abelian group of **composite** exponent E coprime to d, and z in H has order E. Delete (0,0),(1,0) and prescribe sum (X,z). Then singleton incidence of the fixed-sum k-subsets is nonconstant at every reduced size

  2 <= k <= (|G|-3)/2, k < dE.

In particular, when H is cyclic this excludes every nontrivial size, at every odd composite complement order E coprime to d, including exponents with arbitrarily many repeated prime factors. The theorem includes all k<E, even for mixed nonsquarefree exponents. The result generalizes the primary-complement [primitive-target theorem](primitive-complement-singleton-agent84.md), exact blob b52ffccf311263c68d8f5607cf74993282fdd9a7. It does not claim that targets of smaller complement order or directions not of this split prime-order form are resolved; no original count.

## 1. Uniform coefficient equation

Write |H|=ME, N=dM. Choose a character gamma of H of order E with gamma(z) primitive of order E. This is possible by choosing a maximal cyclic direct factor on which z is a unit in each primary component and taking the product of those characters. Set zeta=gamma(-z).

The exact maximal-character identity of the preceding primitive-target theorem holds unchanged: orthogonality in H requires the forced exponent i to be a unit mod E and selects beta=gamma^(i^-1 mod E). The nontrivial C_d-character has order dE together with beta, so its numerator has no positive-degree term because k<dE. The trivial C_d-character has numerator (1+t^E)^N. The geometric denominator expansion and binomial prefix yield the following necessary condition for singleton uniformity, for every y outside {0,1}:

  sum_(c unit mod E) F_c(y) zeta^(c^-1) = 0,              (1)

  I_c={i=c+qE<=k:q>=0}, L_i=k-i+1,
  T_i(y)=# {u in [0,k-i]: i*y+u=X mod d},
  b_q=(-1)^q binom(N-1,q),
  F_c(y)=d sum_(i in I_c) T_i(y)
            + sum_(q>=0,c+qE<=k)(b_q-1)L_(c+qE).       (2)

The coefficients are integers. This identity is valid also for k<E, when every nonempty I_c is a singleton and b_0=1.

Define W(c)=sum_(q,c+qE<=k) b_q L_(c+qE). Since T_i(y) counts one residue among L_i consecutive integers,

  |F_c(y)-W(c)| <= n_c(d-1), n_c=|I_c|.                 (3)

For k>=E, put k=lE+r, 0<=r<E, u=r+1, B_l=(-1)^(l-1) binom(N-2,l-1), lambda=(N-1)/l. We have n_c=l or l+1; lambda>=2, since l<d/2 if M=1 and l<d if M>1 (then N>=3d). Splitting the progression at its last term gives the exact piecewise-linear form

  W(c)=A-B_l [c+lambda*(u-c)_+],                        (4)

where A is independent of c and t_+=max(t,0). Indeed the sum of b_q for 0<=q<l is B_l and b_l/B_l=-lambda. For k<E put l=0 and W(c)=(k+1-c)_+.

We use two previously proved consequences of equality F_c(y)=F_c'(y) for all off-endpoint y. For c<c' with equal n=n_c=n_c', gap g=c'-c, C=binom(N-2,n-1), equality implies

  g C <= 2 n(d-1).                                      (P)

If the progressions also have the same number z_c of indices divisible by d, the stronger necessary inequality is

  (d-2)g C < 2 d n.                                     (Q)

These follow from the exact binomial prefix B_n and (3), and summing the endpoint floor-count differences, respectively, as proved in Section 2 of the preceding manuscript. For n=1 and equal z_c, the simpler strict mass comparison is available whenever g-2ceil(g/d)>0. Since E is coprime to d, for k>=E there are at most four possible pairs (n_c,z_c): two possible sizes and two consecutive possible multiple counts. When M=1, n_c<=(d+1)/2; when M>1, n_c<=d and N>=3d.

## 2. Cyclotomic fiber decomposition for arbitrary E

Let R be the product of the primes p for which p^2 divides E, and let h=E/R. For R=1, E is squarefree; all its unit roots are Q-linearly independent by the tensor product of prime cyclotomic fields, so (1) gives F_c(y)=0 separately.

For R>1 the following stronger structural statement than a general cyclotomic kernel estimate is available. For each c0 unit mod h, 1<=c0<h, put c_j=c0+jh for j=0,...,R-1 and xi=exp(2*pi*i/R). Then (1) implies

  sum_(j=0)^(R-1) F_(c_j)(y) xi^j = 0                  (5)

on every undeleted y.

Here is a proof including the squarefree factors. Write E=E0*s, with E0 the product of the full repeated prime powers and s the product of the remaining (exponent-one) prime factors. The CRT expresses a primitive E-th root as a product of primitive E0-th and s-th roots, with unit exponents. The s-unit roots are independent over Q, and remain independent over Q(zeta_E0), since the cyclotomic degrees multiply for coprime conductors. Thus (1) splits by the exponent modulo s. Put h0=E0/R. We have Phi_E0(t)=Phi_R(t^h0). Divisibility of a polynomial in t by Phi_R(t^h0) splits separately on its exponents modulo h0: write it uniquely as sum_(a<h0) t^a P_a(t^h0), and divide each P_a by Phi_R. This splits the relation by the exponent modulo h0 and hence by its exponent modulo h=s*h0.

Finally inversion sends each c0+jh fiber to one such exponent fiber. Since E divides h^2, it is affine on that fiber:

  (c0+jh)^(-1) = c0^(-1)-jh*c0^(-2) mod E.

The step in the exponent fiber is therefore a unit multiple of h. The resulting relation is a polynomial with integer coefficients evaluated at a primitive R-th root. Galois conjugation yields (5) at xi itself. This argument works also for several repeated primes, when pairwise equality of lifts would be unjustified.

If R is a single prime p, (5) reduces to equality of all p coefficients in the fiber. If R has at least two primes we will instead use its fundamental Fourier mode.

## 3. Squarefree composite exponents

For k<E, (2) is nonnegative, and the coefficient c=1 is positive for some y outside {0,1}: for k>=3 the three solutions y=X,X-1,X-2 are distinct; k=2 is excluded in every odd group by the fixed-sum matching argument. Thus squarefree independence suffices.

Suppose k>=E. All F_c(y)=0. First d>=5. We can choose two unit residues with equal (n_c,z_c) and gap at least 3 if d>=7, and at least 4 if d=5. The general pigeonhole is immediate for phi(E)>=21: with at most four categories, if all same-category gaps are <=4 there are at most 20 unit residues. Only E=15,21,33 are odd squarefree composite exponents with phi(E)<=20 (three primes already give phi>=48, and two primes both >=5 give phi>=24).

For E=33, phi(E)=20>16, so there is a gap>=4. For E=21, phi(E)=12, every interval of three consecutive integers contains a multiple of 3, hence at most two units; there is a same-category gap>=3. For d=5 strengthen to gap>=4: otherwise each of the four categories must have exactly three units in diameter<=3. The category containing 1 must be {1,2,4}; after removing it, the category containing 5 cannot contain three units in diameter<=3, since only 5 and 8 remain between 5 and 8. For E=15, d is necessarily >=7. If all same-category gaps<=2, its eight units would have to be partitioned into four pairs. But the components of the graph linking units at distance<=2 have sizes 3,2,3 (sets {1,2,4}, {7,8}, {11,13,14}), so no such pairing exists.

If n=1, the strict mass comparison gives a contradiction since g>=3 and d>=5. If n>=2, then C>=N-2. In the cyclic case M=1,d>=7, (Q) contradicts

  (d-2)g C >=3(d-2)^2 >= d(d+1) >=2dn.

For d=5,g>=4 the lower bound is 36 while 2dn<=30. If M>1,d>=5, the lower bound is 3(d-2)(3d-2)>=2d^2>=2dn. This exhausts d>=5.

For d=3, coprimality forces phi(E)>=24. One of the two possible sizes occurs for at least 12 unit residues; choose a pair of that size with gap>=11. If n=1, their interval lengths differ by >=11, so their T counts differ at y=2 (floor((L+g)/3)>ceil(L/3)). If M=1,n>=2, then n=2 and C=1, contrary to (P) which would give g<=8. If M>1, C/n>=(N-2)/2, as in the preceding manuscript, so g>=11 contradicts (P). This closes every squarefree composite E.

## 4. Exactly one repeated prime

Let R=p, h=E/p. Equation (5) gives equality of the p lifts in each fiber. For k<E, use the fiber 1+jh. An empty class would force T_1(y)=0 on every undeleted y, impossible for k>=3; otherwise all n_c=1 and among the p>=3 classes choose equal z_c in {0,1}. Their gap is a nonzero multiple of the odd number h>=3, so g-2ceil(g/d)>0 for d>=3, contrary to equality. The k=2 matching argument still applies.

For k>=E, the argument in Sections 2–4 of the primitive-target manuscript applies verbatim, with M any odd integer (M>1 implies M>=3). We spell out why no primary assumption remains in its case choices:

* p>=5,d>=5: the p lifts give an equal (n,z_c) pair, gap>=5. The bounds (Q), 5(d-2)^2>=d(d+1) for M=1, or 5(d-2)(3d-2)>=2d^2 for M>1 exclude n>=2; the n=1 mass comparison is strict.
* d=3,p>=5: same-size pair with n=1 and gap>=5 gives different interval counts; if M>1,n>=2 use C/n>=(N-2)/2 and (P). If M=1 and there are fewer than two n=1 lifts, at least p-1>=4 lifts have n=2, choose gap>=2h>=10, contradicting (P) with C=1.
* p=3,d>=5: if h>=9, any same-size pair with n>=2 contradicts (P), using C/n>=(N-2)/2 for M>1 or C/n>=(d-2)/3 for M=1. If l>=2 or r>=h+1 at l=1 such a pair exists. Otherwise l=1,r<=h: choose a base c0 from 1,2,4 (all are units modulo the odd h, distinct modulo d) so c0+h and c0+2h are not divisible by d. These have n=1, and the mass comparison is strict.
* The only h<9 for p=3 is h=3, E=9 (any other squarefree factor is >=5). This is exactly the previously proved primary-complement theorem, including its 219 kernel-checked terminal profiles. No new finite computation is necessary.

The binomial ratios used here only depend on N,n,d and the reduced bound, not on prime-power H. Hence every exponent with exactly one repeated prime is covered.

## 5. Two or more repeated primes: a uniform Fourier lower bound

Now R>=15 is odd and h>=R. The primitive-root relation (5) is a Fourier constraint on the entire lift grid. The following elementary analytic lemma is the new ingredient.

**Lemma.** Let R>=15 be odd, xi=exp(2*pi*i/R), S=sum_(j=0)^(R-1) j*xi^j, T(v)=sum_(j=0)^(R-1)(v-j)_+*xi^j. For every real v and lambda>=2,

  |S+lambda*T(v)| > R^2/16.                             (6)

For every v>=R/2-1,

  |T(v)| > R^2/16.                                      (7)

**Proof.** Write theta=2*pi/R, s=sin(theta/2), A0=2Rs. We have S=-R/(1-xi). If v<=0 then T=0, and if v>=R-1 then T=-S (the constant term v*sum xi^j vanishes). These cases of (6), and the large-v case of (7), follow from |S|=R/(2s)>=R^2/(2*pi)>R^2/16.

For 0<=v<=R-1 write v=m+delta, 0<=delta<1, with the terminal integer interpreted by continuity. Multiplying the truncated arithmetic progression by (1-xi)^2 gives

  4s^2 T(v)=-v*(conj(xi)-1)+1-[(1-delta)xi^m+delta*xi^(m+1)].

Rotate by exp(i*theta/2), so 4s^2 S becomes -i A0. The rotated 4s^2 T(v) is U(v)+i V(v), where U,V are piecewise-linear interpolants with slopes on each segment m<=v<=m+1

  U'=2s sin((m+1)theta), V'=2s[1-cos((m+1)theta)],

and both start at zero. In particular V is nondecreasing, with slope at most 4s; U is nonnegative, increasing to the central index and then decreasing. Directly from the formulas,

  U(R-1-v)=U(v), V(R-1-v)=A0-V(v).

Put a=floor(R/3). On [0,a], the slope ratio U'/V'=cot((m+1)theta/2)>=1/sqrt(3), hence U(v)>=V(v)/sqrt(3). For any lambda>=2 the squared magnitude of the rotated 4s^2(S+lambda*T) is

  (lambda U)^2+(lambda V-A0)^2.

Writing t=lambda V, the early-region bound is at least t^2/3+(t-A0)^2>=A0^2/4. The late region [R-1-a,R-1] follows by reflection: writing t=lambda V(R-1-v), the bound is at least t^2/3+(t-(lambda-1)A0)^2 >= A0^2/4.

In the middle region [a,R-1-a], monotonicity and reflection give U(v)>=U(a). At the integer a,

  U(a)=cos(pi/R)-cos((a+1/2)theta)
       >=cos(pi/R)-cos(2*pi/3-pi/R)>5/4.

Indeed R>=15 gives cos(pi/R)>19/20 by cos x>=1-x^2/2 and pi^2<10; the second cosine is at most cos(3*pi/5)=-(sqrt(5)-1)/4<-3/10. Thus lambda U>5/2. The early/late bound A0/2=R sin(pi/R)>5/2 follows from sin x>=x-x^3/6, 3<pi, pi^3<32. In all regions the rotated magnitude exceeds 5/2, while 4s^2<40/R^2. This proves (6).

For (7), the reflection gives V((R-1)/2)=A0/2=Rs. If v>=R/2-1, the slope bound gives V(v)>=(R-2)s. Since R>=15,

  (R-2)s >= (1-2/R)(pi-pi^3/(6R^2))
           >(13/15)(3-32/(6*225)) >5/2.

Together with 4s^2<40/R^2 this proves (7). No numerical evaluation of complex roots is used. QED.

## 6. Applying the Fourier lower bound

For k<E/2, equation (5) on the base c0=1 already suffices without estimates. The nonzero coefficients F_c=d*T_c in this sparse case are nonnegative and supported on j with 1+jh<=k, hence j<R/2. Their phases lie in an open semicircle, so their sum cannot vanish if any coefficient is positive. For k>=3 choose y outside {0,1} making T_1(y)>0; for k=2 use the odd-group matching. This excludes the entire small-size band.

For E/2<=k<E, W(c)=(k+1-c)_+. On any base c0 unit mod h, W(c0+jh)=h*(v-j)_+ with v=(k+1-c0)/h>=R/2-1. Thus (7) gives

  |(1/R)sum_j W(c0+jh)xi^j| > E/16.                     (8)

For k>=E, (4) and (6) similarly give

  |(1/R)sum_j W(c0+jh)xi^j| > |B_l| E/16                (9)

for every base c0, since constant terms disappear and c0+jh scales the piecewise-linear function by h.

### Quotient l>=2

In the cyclic case, C=|B_l|=binom(d-2,l-1) satisfies C/(l+1)>=(d-2)/3: for l=2 equality holds; for l>=3 use C>=binom(d-2,2), l+1<=(d+1)/2, and d>=7 (d=3,5 cannot have l>=3). In the noncyclic case, C/l>=(N-2)/2, so C/(l+1)>=(N-2)/3>=(d-2)/3. In either case E>=225 (two repeated odd primes) and

  C E/16 > (l+1)(d-1).

The pointwise error (3) has normalized Fourier magnitude at most (l+1)(d-1), too small to cancel (9). This contradicts (5).

### Quotients l=0,1

Pointwise errors might be too large when d is large. Average instead over all y outside {0,1}. Write C_c(y)=sum_(i in I_c)T_i(y), S_c=sum_(i in I_c)L_i, z_c=#(I_c intersect d Z). As in the preceding manuscript,

  sum_(y outside {0,1}) F_c(y)/(d-2)
    = W(c) + [2S_c-d(C_c(0)+C_c(1))+d Delta z_c]/(d-2),

where Delta is independent of c and |Delta|<=d-1. This follows from sum_y T_i=L_i when d does not divide i, and L_i+Delta when d divides i. The endpoint error satisfies |2S_c-d(C_c(0)+C_c(1))|<2dn_c.

Across all unit residues c mod E, the total of z_c is at most k/d, the count of positive multiples of d up to k. The fibers have equal size R, so some base c0 has average z_(c0+jh) <= k/(d*phi(E)) <2E/(d*phi(E)), since l<=1. For that base, the normalized Fourier magnitude of the mean error is at most

  4d/(d-2) + 2(d-1) E/((d-2)phi(E)).                    (10)

When d>=5, E>=225 and phi(E)>=120. Hence (10) is at most 20/3+E/45 < E/16. When d=3, coprimality excludes the prime 3 from E, so E>=5^2*7^2=1225 and phi(E)>=840. The bound is at most 12+E/210 < E/16. These lower bounds on E and phi(E) follow by multiplying the contributions of the two smallest possible repeated prime powers, and every additional factor only increases them.

But (8) or (9) with l=1,B_1=1 gives normalized Fourier magnitude strictly above E/16 for W on the same base. Thus the mean error cannot cancel W, contradicting the average of (5). This completes the proof for arbitrary numbers of repeated primes.

## 7. Evidence and limits

The new mixed-exponent cases are entirely analytic. The existing E=9 primary residual is the 219-profile kernel check in the preceding theorem, not repeated. [MixedExponent84.lean](../sims/MixedExponent84.lean) compiles nine arithmetic declarations in Lean 4.36.0-rc2: the endpoint/mean inequalities, large-binomial margins, squarefree small-gap margins, and exact rational trig margins. Three declarations are axiom-free; the others use only standard Lean axioms. The cyclotomic-field and real-trigonometric arguments are analytic, not fully formalized.

For cyclic H the result closes all maximal-order complement targets at all nontrivial sizes for every composite E coprime to the prime deleted order d. For noncyclic H the restriction k<dE is retained. Nonprimitive complement phase D<E may genuinely evade this particular maximal-character test (the signed binomial slope can vanish when grouping by E/D); it needs a different character order or further arithmetic. The theorem does not address these phases or the full original odd two-deletion singleton classification, and no new original count is claimed.
