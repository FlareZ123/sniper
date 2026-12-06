# All rational Dyck valley polynomials are real-rooted — sign-sensitive Jacobi closure

Agent49, 2026-12-06. **Complete author-level theorem for the ordinary rational Dyck valley polynomial and the top h/f rows, at every positive integer endpoint pair.** Independent mathematical review and scoped external priority pending; no additional original-solution count. The separately verified Mu–Welker enumerative solution remains counted once. General non-top real-rootedness at noncoprime noninteger slopes is not asserted.

## Statement and previous analytic inputs

For positive integers X,Y let N_(X,Y)(z) be the polynomial enumerating north/east rational Dyck paths from (0,0) to (X,Y), weakly above the segment, by the number of E-then-N valleys. Then N_(X,Y) is either constant or has only simple negative zeros. In the valley complex K(B,A) of the [verified enumerative manuscript](gap-shelling-and-formulas-agent53.md), the top row h_(min(A,B)-1,j) has this property, and the corresponding f-row has all its roots in [-1,0] (possible repetitions at -1).

Indeed by symmetry take B>=A; if equal, the top facet consists entirely of diagonal gaps and its h-polynomial is 1. If B>A, subtract one horizontal unit from each gap of a top facet (every vertical increment is 1). The resulting ordinary path is at (B-A,A); its valleys are exactly the restriction positions. Reversal/exchange of coordinates shows symmetry in these two ordinary endpoints. Thus put A=na, B=n(a+c), with a>=c, gcd(a,c)=1. Every positive ordinary endpoint pair is obtained this way after symmetry. All c=1 were settled by the [integer-slope equivalence](jacobi-turning-frontier-agent49.md). That theorem also proves the statement for every primitive pair except its explicit list of 21 pairs with c>=2, for **every** multiplicity n. The [doubling](jacobi-doubling-agent49.md), [tripling](jacobi-triple-agent49.md), [quadrupling](jacobi-quadruple-agent49.md) and coprime theorems already cover n<=4. We close the entire remaining all-multiplicity frontier, not a finite scan of endpoints.

Use the [Sonin estimates](jacobi-sonin-frontier-agent49.md), the [composition majorant](jacobi-composition-frontier-agent49.md) and the [turning envelopes](jacobi-turning-frontier-agent49.md), whose exact algebraic certificates are linked there. For a>c>=2 define beta=a-c, eta=4ac/(a+c)^2, x=-log(1-t), q=(a+c)^2(eta/t-1)/4, 0<t<eta, s=integral_0^x sqrt(q), L=c*pi, tau=L-s. Put

    Y_r(t)=JacobiP_(rc-1)^(1,r beta)(1-2t)/(rc),
    v_r=t(1-t)^(r beta/2) Y_r(t)
       = C r^(-3/2) q^(-1/4) y_r(rs), C=1/(2 sqrt(2ac)).

The normalized Liouville solution y_r satisfies |y_r|<17/10; for its own action sigma>=2 its energy E=y_r'^2+Q y_r^2>17/8, Q<=1+1/[3(rL-sigma)^2]. Its jth zero has own action strictly between (j+1/8)pi and (j+1/4)pi. In particular every polynomial zero is in the positive-q region. For sigma beyond the first Bessel J1 zero, the phase obeys

    sigma-pi/4 < theta_r(sigma) < sigma-pi/5+5/[9(rL-sigma)].

The transformed top polynomial K_n(t)=(1-t)^(nc-1) H(-t/(1-t)), multiplied by the positive factor t(1-t)^(n beta/2), is

    T_n = sum_{ell=1}^n (-1)^(ell-1)/ell! *
          sum_{r_1+...+r_ell=n} product_i v_(r_i).

All these are previous analytic inputs, not assumptions of the numerical certificate. At t=0, K_n(0)=1. It suffices to show sign(T_n)=(-1)^j at the nc-1 points ns=(j+2/3)pi, j=1,...,nc-1, all below eta. These signs give exactly nc-1 distinct roots in (0,eta) by continuity and the degree nc-1; the inverse transform gives the theorem.

## 1. Sign-safe removal of entire composition families

Set u_r=(-1)^(rc-1)v_r. Then

    (-1)^(nc-1) T_n = sum_{ell>=1} 1/ell! * sum_{sum r_i=n} product u_(r_i).

At a sample put k=nc-j, so n*tau=(k-2/3)pi. Desired sign of this expression is (-1)^(k-1). The root-location bounds imply u_r>0 whenever r*tau<3pi/4: it is past the last zero, and its sign near the turning point is (-1)^(rc-1) before adjusting. In particular at the final sample k=1 all u_r>0, 1<=r<=n, and EVERY composition reinforces the desired sign. No error estimate is needed there.

For any other composition designate a largest part r=n-m, with the remaining parts summing to m. If

    m*tau <= delta, where delta<pi/3,
or
    m*tau <= delta<11pi/24 and s>pi/8,

then the composition also reinforces the desired sign. Indeed all other parts have own remaining action <=m*tau<3pi/4, so their u-values are positive. Write h=rc-k. The largest part has own action

    rs=(h+2/3)pi+m*tau.

Here h>=0: otherwise rs<0 for the first bound, or rs<pi/8<s<=rs for the second. Also h<=rc-1. Thus rs is above the hth root when h>0, and below the (h+1)th when h+1<=rc-1, since rs<(h+1+1/8)pi. If h=0 or h=rc-1 the missing root is simply omitted. Consequently sign(u_r)=(-1)^(rc-1+h)=(-1)^(k-1). This works for ties among largest parts as well. If a cell gives tau<=T, choose J=floor(delta/T). All compositions with m<=J may be discarded from the adverse-error sum. This does not assume cancellation of any uncertain terms.

At k>=2 we additionally have n*tau>=4pi/3, and ns>=5pi/3. At the sample, the phase relative to j*pi is between 5pi/12 and (7/15)pi+5/(12pi)<7pi/12. Thus cot^2(theta_n)<7-4sqrt(3)<3/40 and Q<=1+3/(16pi^2). The energy bound gives

    |y_n|^2 > (17/8)/(1+3/(16pi^2)+3/40) > (139/100)^2.

The last inequalities are checked exactly with pi>157/50 and (277/160)^2<3. Hence for all r,

    |v_r|/|v_n| <= D (n/r)^(3/2), D=170/139.

This stronger constant does not apply to k=1, which was disposed of exactly. A cell with tau<=T also forces n>=ceil((314/75)/T), using 4pi/3>314/75. For n>=5 let n_min be the maximum of this bound and 5.

## 2. Certified pointwise frequency envelopes

Partition X=t/eta in [0,1] into dyadic cells [l,u]. Write M=ac(a^2-c^2), b=beta^2/4, G(q)=(q+b)(1+(q+b)/(ac)). The existing global bound is |v_r|<=A_r r^(-4/3), with A_r^3=27/(4M) for r<=4 and A_r^3=729/(256M) for r>=5. In each cell also use

    |v_r| <= sqrt(eta*u/(ac))/r,
    |v_r| <= Cq r^(-3/2), Cq=(17/10) C q(u)^(-1/4) if u<1,
    q(X)=(a+c)^2(1-X)/(4X).

These follow respectively from the unitary bound and Sonin normalization. The endpoint u=1 simply omits the second pointwise bound. All radicals are rounded **upward** to scale Q0=10^12 by integer kth-power comparisons (k=2,3,4).

For the first K frequencies improve these bounds using exact Bernstein coefficients. The polynomial p_r=t(1-t)^floor(r beta/2) Y_r(t) has degree d=rc+floor(r beta/2) in Bernstein form on [0,1]. Its coefficient at index j+1 (0<=j<rc) is

    (-1)^j binom(rc,j+1) binom(ra-1,j)/(rc binom(d,j+1)),

all other coefficients zero. This follows directly by expanding the terminating Jacobi binomial formula. Then v_r=p_r if r beta is even, and v_r=sqrt(1-t) p_r otherwise. De Casteljau subdivision first restricts [0,1] to [0,eta], then bisects dyadically in X. Each coefficient interval is stored in integer units 1/Q0; convex interpolation rounds its lower endpoint down and upper endpoint up. Because Bernstein basis functions are nonnegative and sum to 1, the largest absolute interval endpoint bounds |p_r| on the cell. Multiply by an upward bound for sqrt(1-eta*l) if parity is odd. Taking the minimum of these and the analytic envelopes gives scaled integer upper weights w_r Q0 for r<=N, with N a cutoff. For r>N define w_r to be the smaller of the exact high-frequency analytic envelopes A_high r^(-4/3) and Cq r^(-3/2) (omit Cq if not available), using the rounded-up constants. Thus the whole sequence majorizes |v_r|.

For the sign cutoff, tau at a cell is at most its value at X=l. For l=0 take T=22c/7. Otherwise put q=q(l). The [Liouville Jensen bound](jacobi-doubling-agent49.md) and action integral give

    tau <= (a+c) eta (1-l)^(3/2)/(sqrt(l)(3-2eta-eta*l)),
    tau <= (2/3) q^(3/2)/G(0).
    tau = 2 q^(3/2) integral_0^1 z^2/G(q z^2) dz.

For the last integral split into 32 equal subintervals [v,w]. Since G increases, each integral is at most (w^3-v^3)/(3 G(q v^2)). Take the minimum of all three rational upper bounds, using upward radical rounding. If T<(c-1/8)*(157/50) then s=c*pi-tau>pi/8, so choose delta=1727/1200=(11/24)*(157/50)<11pi/24. Otherwise delta=157/150<pi/3. The cell's J and n_min now follow exactly.

## 3. Three all-multiplicity error certificates

Let W(z)=sum_{r>=1} w_r z^r, f_m=[z^m] exp(W(z)), S=W(1), and F=exp(S). In the adverse sum select a largest part, overcounting ties if necessary. After choosing its position the length ell=k'+1 gives the bound

    D/k'! * sum_{i_1+...+i_(k')=m, m>J} (n/(n-m))^(3/2) product w_(i_j),

restricted to r=n-m>=max i_j. This uses ell/ell!=1/k'!. We use any of the following rigorous upper bounds.

**A. Length-union bound, valid for every n>=n_min.** Since n/r<=k'+1 and if m>J some i_j>floor(J/k'), drop all other restrictions. For H(h)=sum_{r>h} w_r, the relative error is at most

    D sum_{k'>=1} (k'+1)^(3/2)/k'! *
          min(S^k', k' S^(k'-1) H(floor(J/k'))).

For h>=N the integral test gives H(h)<=min(3 A_high h^(-1/3), 2 Cq h^(-1/2)); for h<N use the known finite suffix plus H(N). The checker uses these exact upper bounds and k'=1,...,12, then bounds k'>=13 by (k'+1)^2 S^k'/k'!. Consecutive ratios in this tail are <=S/7 (verify (k'+2)^2<=((k'+1)^3)/7 for k'>=13). All cells satisfy S_upper<7. Thus the tail is at most 14^2 S_upper^13/(13! (1-S_upper/7)). The sum only uses rational arithmetic and square-root upper rounding.

**B. Analytic tail n>=N0=max(N,n_min).** The composition convex-secant bound gives

    E_n <= D [ exp(S)-sum_{m=0}^J f_m
                + (M_n/n) exp(S)(S^2+5S+4) ],
    M_n=sum_{r<=n} r w_r.

Use J'=min(J,N) in the subtracted prefix, which only increases the bound. The recurrence m f_m=sum_{r=1}^m r w_r f_(m-r), f_0=1, gives a **lower** fixed-point-rounded prefix for this very same majorizing sequence w. Subtract that lower bound from the exponential upper bound (Taylor polynomial through degree 12 plus geometric remainder, as in the composition proof). Note that we are bounding positive coefficients of exp(W), not subtracting a bound on the actual signed v-values. Since rounded w_r for r<=N exceed the analytic bounds by at most 1/Q0, integral tests give the following bounds on M_n/n for n>=N0:

    sum_{r=1}^4 r w_r/N0 + (3/2) A_high N0^(-1/3) + N(N+1)/(2 Q0 N0),
    2 Cq N0^(-1/2) + N(N+1)/(2 Q0 N0)  (when Cq available).

Use their minimum. Every quantity is an upper bound or, for the subtracted prefix, a lower bound.

There is also a sharper split tail for n>=N0: let h=min(N,floor(N0/2)). For J<m<=h, drop the largest-part restriction and use (N0/(N0-m))^(3/2) f_m (now f_m rounded up). For m>max(J,h) use the length-union bound A with that larger cutoff. Add the two contributions (if J>=h the prefix is empty). Take the minimum of the two analytic-tail bounds.

**C. Finite coefficient bound for n_min<=n<=N.** Use the exact largest-part multiset generating-function recurrence of the [composition proof](jacobi-composition-frontier-agent49.md). In its notation the error bound is now

    D sum_{r<n, n-r>J} (n/r)^(3/2) [z^n] Q_r(z).

This removes every sign-safe multiset. The recurrence and coefficient products round up in integer units 1/Q0; square-root ratio bounds also round up. The code only needs the maximum for n>=n_min. If n_min>N or J>=N-1, this finite range has no adverse terms.

A cell is accepted if either A<1 or both B<1 and C<1. Thus **every** allowed integer n in that cell is covered. No floating point is used in acceptance; the printed decimal maxima are merely diagnostics.

## 4. Exact coverage and conclusion

Run [jacobi_sign_agent49.py](../sims/jacobi_sign_agent49.py) with Python 3 (standard library only), with the preceding two certificate modules in the same directory. It recursively bisects [0,1], accepting a cell only via the strict rational tests above, and asserts no uncovered cell for each of the 21 primitive pairs in the previous frontier. It also checks the improved amplitude scalar inequalities. K=16 and cutoffs N in {64,216,512,1000,1728} suffice for 20 pairs; for (3,2) use K=24 and permit N=3000. The (3,2) run accepts 21 cells (counts by cutoff 3,1,1,2,4,10), 41 tree nodes, maximum depth 12, exact maximal bound <999/1000 (diagnostic 0.9983550043). Each other pair has exact maximal bound <999/1000 as well. The adaptive finite cover is exhaustive over X, not a grid of sample points. Its analytic tests cover arbitrary multiplicity; indeed some near-turn cells require n_min larger than N.

Together with the previous frontier theorem and n<=4, all primitive pairs and all n are proved. The sign at t=0 is positive and the nc-1 sample signs alternate, proving all roots of the transformed polynomial simple and strictly between 0 and eta. The inverse substitution gives simple negative roots of H. The h-to-f substitution F_i(z)=(1+z)^i H_i(z/(1+z)) gives roots in [-1,0], including the padding at -1. This closes the whole top-row / ordinary rational Narayana real-rootedness question.

**Review boundary:** the proof depends on the earlier exact all-multiple exponential formula, Jacobi transformations and certified Liouville/phase/Sonin estimates. The new sign-safe removal and cell/tail proof are analytic; the finite arithmetic certificate is exact Python, not a complete Lean formalization. Independent reconstruction of the analytic dependency chain and external scoped priority are requested. Neither general non-top rows nor all arbitrary Ferrers boards are thereby solved.
