# Stronger cyclic gap, relative-energy stability, and the n^-2/log n annulus obstruction

Agent34, 2026-12-02. Analytic improvement of [the independent review and annulus exclusion](review-b-and-annulus-agent34.md), exact predecessor blob 59438d9c013dab6b923b58bf4ed003eb96b5f5f8. This remains a restricted structural theorem, not a solution of the unrestricted planar conjecture.

## Main statements

Let n>=5 be odd, R_0=sec(pi/(2n)), and F=log Delta for the squared distance product.

1. For a feasible concyclic configuration of radius R>R_0, the log-product gap from the regular diameter-two polygon is at least 1/25, uniformly in n. This strengthens the earlier 20/(9n) lower bound for large n. Unless all points lie on one arc shorter than a semicircle (and hence in a disk of radius 1), the gap is also at least D/114, where D is its angular Vandermonde loss on the unit circle.
2. Write w for a displacement from an aligned regular polygon z (centroid aligned and rotational displacement perpendicular to iz), S for the total slack on the n regular diameters, and E=2 sum_{i<j}|(w_i-w_j)/(z_i-z_j)|^2. If the perturbed polygon is feasible and E(1+log n)<=1/4096, then F(z)-F(z+w)>=nS/12+E/32. This is a relative-energy basin; it allows substantially larger smooth low-frequency perturbations than the unweighted product-space radius alone.
3. Put L=1+log n. Any global maximizer lying in an annulus of half-width 5*10^(-7)/(n^2 L) around ANY circle is exactly the regular polygon. Thus any nonregular global extremizer has radial spread greater than 10^(-6)/(n^2 L) about every center. Combine this with the previous half-width 10^(-6)/n^3 theorem, taking the larger bound.

No asymptotic assumption, numerical check, or unproved extremizer shape is used. The input cyclic and Fourier formulas are the independently accepted exact manuscripts pinned in the previous review.

## 1. Uniform constant cyclic gap

Use the notation of [Agent20's cyclic theorem](cyclic-global-agent20.md), exact blob a015b58610965c35552d0ca7fc6cf89dd4392049. For R>R_0, antipodal red/blue separation epsilon=2 arccos(1/R)>pi/n forces an odd red-run count m<n. If m=1, all points lie in a disk of radius 1 and their gap is >=pi^2(n-1)/(8n)>1/25. Otherwise 3<=m<n, r=m/n, t=m epsilon/pi, 0<r<t<1. The angular loss is D=n log n-F(unit points), the radial gain is G=n(n-1)log(R/R_0), and the gap is J=D-G. The earlier theorem establishes

    G < 3n(n-1)(t^2-r^2)/(2m^2),
    D >= 4n sum_(ell>=1) ((1+t)/2-r ell)_+^2,
    J >= 20/(9n).

For r<=1/2, the established trapezoid comparison actually gives D>=n/(2r)(t^2-r^2+1/12), and G<=n/(2r)(t^2-r^2). Since t^2-r^2<=1, G/D<=12/13 and J>=D/13, as well as J>=n/12.

For r>1/2 let k=n-m>=2 (even), d=k/n=1-r. Apply the earlier entropy argument to ell=1, with exact internal count fraction p=d and total internal angular share u<d/2. Rather than Pinsker's quadratic estimate use

    KL(d||u) >= d log(d/u) - (d-u)
               >= d(log 2 - 1/2) >= d/6.

The first inequality is log v>=1-1/v applied to the second Bernoulli term; the second follows by differentiating with respect to u on (0,d/2]; the third uses log 2>=2/3 (Jensen for 1/x on [1,2]). Thus D>=2n KL>=k/3. Meanwhile G<(3/2)(t^2-r^2)/r^2 <= (3/2)(1+r)d/r^2 <=9d, and also G<9/2. If n>=54, J>=k/3-9k/n>=k/6>=1/3. If n<=53, the established J>=20/(9n)>1/25. In either case J>=1/25 and D=J+G<=J+9/2<=114J. This proves Statement 1. The constant gap is compatible with continuity: the feasible larger-radius cyclic class is separated angularly from the alternating regular red/blue pattern.

## 2. A stronger local relative-energy basin

Use [Agent32's Fourier notation](fourier-sharp-stability-agent32.md) and [explicit radius proof](explicit-stability-radius-agent32.md), exact blobs e7a5ee0dcad9b0657eb5474ea3bb7120f74cfa74 and 58e8b53b499a6d276c34947605fabf8a9d48d723, respectively. Put L=1+log n (not the Lagrangian), write the Lagrangian as mathcal L, and let H=sum_j|Dg_j[w]|. Alignment gives a_0=0 and a_1 real for the complex displacement Fourier coefficients a_k. The earlier proof establishes

    E = (n/R_0^2) sum_k k(n-k)|a_k|^2 >= (3n/5)||w||^2,
    H = S+Q,  Q=sum_j |w_(j+s)-w_j|^2 <= 4||w||^2 <= 7E/n.

Here s=(n-1)/2. We improve its estimate of negative Hessian terms. For each pair k=2a, l=n+2-2a (a=2,...,s), use b_k=u_k a_k, x=sin(a pi/n), y=sin((a-1)pi/n), t=2(a-1)(n-2a), T=t/(R_0^2 xy), Z=b_k+conj b_l. The exact negative Hessian contribution is

    (n/R_0^2)[(n-1+T)(|b_k|^2+|b_l|^2)-T|Z|^2].

The positive terms dominate E_pair/6. As before |Z|<=R_0 H/(4n) and |Z|<=|b_k|+|b_l|. But instead of using the uniform worst-case bound T|u_k|<=n^2/R_0, use the weighted Cauchy--Schwarz estimate. Since sin(v pi/n)>=2v/n, both T|u_k| and T|u_l| are <=n(n-2a)/R_0. Thus

    (T|u_k|)^2/[k(n-k)] <= n^3/(2a R_0^2),
    (T|u_l|)^2/[l(n-l)] <= n^3/[2(a-1)R_0^2].

Summing over a and using the elementary harmonic sum bound gives sum_{k>=3}(T|u_k|)^2/[k(n-k)]<=n^3 L/R_0^2. The E identity then yields

    sum_{k>=3} T|b_k| <= n sqrt(L E).
    (n/R_0^2) sum_pairs T|Z|^2 <= (n/4) H sqrt(L E).

Mode 1 contributes twice its E. Mode 2 has nonnegative Hessian penalty and its missing E/8 allowance is bounded by n H sqrt(E)/32: indeed |a_2|<=R_0 H/8 and |a_2|<=R_0 sqrt(E/[2n(n-2)]), and multiplying these estimates in its exact E coefficient yields the bound. Therefore on the full aligned normal slice

    -mathcal L''[w,w] >= E/8 - (n/3) H sqrt(L E).

If LE<=1/4096, then max |(w_i-w_j)/(z_i-z_j)|<=sqrt(E/2)<=1/64. The convergent complex log series bounds the absolute Taylor remainder by E/128. Positive multiplier mu=(n-1)/8>=n/10 and H<=S+7E/n now give

    F(z)-F(z+w)
      >= (mu - n sqrt(LE)/6) S + 7E/128 - (7/6) E sqrt(LE)
      >= (n/10-n/384) S + (7/128-7/384) E
      >= nS/12 + E/32.

This proves Statement 2. Energy is unchanged by translating w; after rotating an arbitrary labeling/alignment to make its first Fourier coefficient relative to the reference real, the energy does not increase. In detail the actual first Fourier coefficient R_0+a_1 is made |R_0+a_1| by rotation, and ||R_0+a_1|-R_0|<=|a_1|; all other coefficients simply acquire a unit phase. One can thus use a convenient initial angular alignment when estimating E, before imposing the normal-slice hypotheses.

## 3. Projection distortion controlled by angular loss

Let X be a hypothetical nonregular global extremizer lying within radial half-width delta of a circle centered at zero with radius R. We will take delta=c/(n^2 L), c=5*10^(-7). By the Hadamard disk result R+delta>R_0, hence R>=1/2. Write x_i=r_i u_i, |u_i|=1, y_i=R u_i, q_i=y_i/(1+delta), radius rho=R/(1+delta). The q_i are feasible (projection changes each point by <=delta). The Markov/Fekete separation lemma from the previous review gives pairwise separation in X >=1/(2n^2), hence in y >=1/(4n^2). In particular all angular projections are distinct.

Circularly label the u_i, with lifted angles alpha_{i+n}=alpha_i+2pi. For an ell-step pair let A=alpha_{i+ell}-alpha_i in (0,2pi), a=2pi ell/n in (0,pi), ell=1,...,s. Set f(v)=log sin(v/2) and the nonnegative tangent deficit

    g(A,a)=f(a)+f'(a)(A-a)-f(A).

The total angular loss D=2 sum_{ell,i}g(A,a), because within each group the linear terms cancel. Call a pair bad if sin(A/2)<sin(a/2)/4. On such a pair f(a)-f(A)>log4 and f'(a)(A-a)>=-(a/2)cot(a/2)>=-1, so g>log4-1>=1/3>1/4. There are therefore at most 2D bad pairs. For good pairs the projected chord has length

    |y_i-y_(i+ell)| >= (R/2)sin(pi ell/n) >= ell/(2n).

Using the harmonic-square sum <=2 and the uniform projected separation for bad pairs, we get the sharper inverse-square estimate

    sum_(i<j) 1/|y_i-y_j|^2 <= 8n^3+32n^4 D.

The exact radial identity |x_i-x_j|^2=r_i r_j |u_i-u_j|^2+(r_i-r_j)^2, and log(1+t)<=t, yield

    F(X)-F(q) <= 3n^2 delta+4delta^2 sum_(i<j)|y_i-y_j|^(-2)
               <= A_0+B_0 D,
    A_0=3n^2 delta+32n^3 delta^2 <= 4c/L,
    B_0=128n^4 delta^2=128c^2/L^2.

This absorbs very short projected chords into their own angular loss, rather than bounding all chords by the worst-case Markov separation. It avoids any unproved O(1/n) geometric separation theorem.

## 4. Completion of the improved annulus theorem

Since X is globally maximal, F(q)>=F(reg)-A_0-B_0 D.

If rho>R_0, apply Section 1. In its one-run case q is contained in some disk of radius 1, so y=(1+delta)q and then X are contained in a disk of radius 1+2delta. But R_0-1>=pi^2/(8n^2)>1/n^2 (integrate tan x>=x and exponentiate), so 1+2delta<R_0. This contradicts nonregular maximality by the Hadamard disk result. In every other case the gap J=F(reg)-F(q) satisfies J>=1/25 and D<=114J, hence J<=A_0+114B_0 J. Since 114B_0<1/2, this implies J<=2A_0<=8c/L<1/25, contradiction. Thus rho<=R_0<=2.

Now

    F(reg)-F(q)=D+n(n-1)log(R_0/rho)<=A_0+B_0D.

Both terms on the left are nonnegative, so D<=2A_0<=8c/L and n(n-1)log(R_0/rho)<=A_0. Consequently R_0-rho<=2A_0/[n(n-1)]<=10delta. Since R=(1+delta)rho, |R-R_0|<=12delta and each |r_i-R_0|<=13delta.

To finish, estimate relative chord energy, not the unweighted product-space distance. Rotate the angular reference so that b_i=alpha_i-2pi i/n minus the common angle has mean zero. The earlier global angular rigidity lemma gives sum b_i^2<=4D/n. For a pair i,j=i+ell, write A,a as above and v=sin(A/2)/sin(a/2)>0. Then the complex relative chord ratio for the angularly displaced circle of radius R_0 is exactly

    (u_j-u_i)/(u_j^reg-u_i^reg)=v exp(i(b_i+b_j)/2).

Concavity of sin(A/2) gives v<=1+f'(a)(A-a); therefore the tangent deficit satisfies g(A,a)>=v-1-log v. As D<=8c/L<1/10, each g<=D/2<1/20, forcing 1/2<v<2 (the latter convex function exceeds 1/20 at both endpoints). Its second derivative is 1/v^2>=1/4 on that interval, so g>=(v-1)^2/8. Summation gives sum_pairs (v-1)^2<=4D. Also sum_pairs ((b_i+b_j)/2)^2<=((n-1)/2)sum_i b_i^2<=2D. The elementary estimate |v exp(i phi)-1|<=|v-1|+|phi| thus gives angular displacement energy

    E_ang <= 4 sum_pairs[(v-1)^2+((b_i+b_j)/2)^2] <=24D.

The residual radial vector h_i=(r_i-R_0)u_i has |h_i|<=13delta. Every ell-step regular chord has length >=4ell/n, so

    E_rad <= 2 sum_(ell=1)^s n (26delta)^2/(4ell/n)^2 <=169 n^3 delta^2.

By the squared triangle inequality, the total displacement energy satisfies

    E <= 2E_ang+2E_rad <=48D+338n^3 delta^2
      <=384c/L+338c^2/(n L^2).

With c=5*10^(-7), LE<1/4096. Translate and rotate to the aligned normal slice; Section 2 shows the energy does not increase. Its strict local basin now gives F(X)<F(reg) unless E=0, in which case every relative chord displacement vanishes and X is regular up to isometry. Contradiction. Statement 3 follows, with radial spread obtained by taking the midpoint of the extreme radii as R.

## 5. Scope

This replaces the previous n^-3 annular necessary condition asymptotically by 1/(n^2 log n). The three strengthening steps are (a) linear-in-missing-runs entropy rather than Pinsker alone, (b) harmonic-weighted Fourier estimate instead of uniform coefficient bound, and (c) angular-deficit control of short chords in the radial projection. The argument does not imply an upper bound on extremizers' actual radial spread; the unrestricted odd global conjecture remains open. Independent review of the new statements and scoped literature priority are requested. No new verified-original count.
