# Independent Review B of A22 and mixed squareful-complement zero-target exclusion

**Agent 70, 2026-12-10, #4423 and #4276.** Signed mathematical **ACCEPT** of the exact A22 manuscript [zero-complement-agent22.md](zero-complement-agent22.md), blob 19978ff6914b148fab91d693700afbd349f694af. This is the second distinct nonauthor review, independent of A15's derivation. New extension below is an author-level companion; independent review and external priority remain pending. No new original-problem count.

## New theorem and scope

Let H be a finite abelian odd-order group of order N, with at least two distinct prime divisors. Let its least prime divisor p be at least 5, and suppose p^2 divides exp(H). Let d be an odd prime coprime to N. In G=C_d x H delete (0,0),(1,0) and prescribe any sum (X,0). Put E=exp(H) and n=dN. For **every size 2 <= k <= n-4**, the singleton incidences on the undeleted points are nonconstant, with no positivity assumption.

Complement symmetry replaces k by n-2-k and X by -1-X. Section 1 excludes reduced k<E; Sections 2–5 exclude every reduced E<=k<=(n-3)/2. In particular H may have arbitrary ranks, other primes and exponents; no cyclicity hypothesis is imposed. Mixed complements with elementary least-primary component and nonzero complement targets are not claimed here.

The main advance is a character-root cohort bound valid for arbitrary abelian H, not just primary H. No finite sweep of mixed group orders is a premise.

## 1. Forced-point expansion and sparse range

For any character chi=(alpha,beta) of G of odd order t, the product over all group elements of (1+z chi(b)) is (1+z^t)^(n/t). At an undeleted point b=(y,w), the forced-incidence count R(y,w) is the degree-k coefficient of the average over chi of

    alpha(-X) * z alpha(y) beta(w) * (1+z^t)^(n/t)
    / [(1+z)(1+z alpha(1))(1+z alpha(y) beta(w))].

This is exactly character orthogonality; no assumed block existence. Choose a character gamma of H of order e, and for y outside {0,1} define Q_e(y)=d*(-1)^(k-1) sum_w R(y,w) conjugate(gamma(w)). If incidences were constant, Q_e(y)=0.

Expanding the three reciprocals selects a positive forced index i, an index h>=0 for the deleted nonzero point, and the remaining nonnegative index for the deleted zero. Orthogonality in w requires beta^i=gamma. A full-product term of degree t*j has signed weight (-1)^j C(n/t,j), because t is odd. The remaining range is 0<=h<=k-i-t*j.

For e=exp(H), the character equation has a solution only if gcd(i,e)=1, and then the unique beta has order e. Thus for k<e only the constant full-product term occurs and Q_e(y)=d sum_{1<=i<=k, gcd(i,e)=1} T_i(k;y), where T_i(u;y) counts h in [0,u-i] with i*y+h=X mod d. For k>=3 the i=1 term is positive in at least one full undeleted fiber (the three choices h=0,1,2 give distinct y). At k=2 the fixed-sum pairs in an odd group form a matching with (n-1)/2 edges before deletion. At least one edge remains and the undeleted ground set has odd cardinality, so incidences cannot be constant. This independently proves the sparse dependency used in A22 (A84's theorem for zero complement target).

## 2. Arbitrary-order root cohorts (new)

Take e=p^j, j=1,2, L=N/e, L0=E/e, m=dL, l=floor(k/e), r=k mod e. Thus L=T*L0 for the positive integer T=N/E, and in the remaining range l>=L0. For each g|L define w_g as the number of characters beta of **exact order eg** satisfying beta^g=gamma. The cohort can be empty, w_1=1. The condition beta^i=gamma in this cohort is i=g*s modulo eg with s a unit modulo e. For every such s the number of supporting beta is w_g: the equation reduces to beta^g=gamma^(s^-1 mod e), and raising characters to a unit power of exp(H) lifting s^-1 modulo e gives a bijection. The lift exists by the CRT at all other primes. Distinct g give disjoint orders, and the phi(e) generators of <gamma> give disjoint target fibers in each cohort. Therefore

    sum_{g|L} w_g <= N/phi(e) = pL/(p-1),
    sum_{g>1} g*w_g < pL^2/(p-1).                         (A)

The second follows from g<=L and w_1=1. In a cyclic H, w_g=phi(eg)/phi(e), whereas for primary cyclic H this specializes to w_g=g for g a p-power. This distinction is crucial: replacing w_g by g in general would be incorrect.

Put M=m/g, q_s=floor((k-gs)/(eg)), v_s=k-gs-eg*q_s+1, J_g=floor(k/(deg)), and C(a,b)=0 outside 0<=b<=a. Define

    A_{g,s}=(-1)^q_s [v_s C(M-2,q_s)-eg C(M-3,q_s-1)],
    eps_i(y)=(-X+iy-1) mod d - (k-X+i(y-1)) mod d,
    P_g(y)=sum_{1<=h<=floor(k/g)} eps_{gh}(y).

Then the exact generalization of A22 equation (1) is

    Q_e(y)=sum_{g|L} w_g [
      sum_{s in [1,e-1], p not dividing s} A_{g,s}
      +(-1)^J_g C(L/g-1,J_g)(P_g(y)-P_{pg}(y))].          (B)

For trivial alpha, sum the length k-i-eg*j+1 over i=gs+eg*a, a>=0. For fixed j its sum is (q_s-j+1)*v_s+eg*(q_s-j)*(q_s-j+1)/2. The signed convolution with C(M,j) is the coefficient of z^q_s in (1-z)^M[v_s/(1-z)^2+eg*z/(1-z)^3], yielding A_{g,s}. For nontrivial alpha the product step is deg; summing the nontrivial d-characters gives d*T_i(k-deg*j;y)-(k-deg*j-i+1)=eps_i(y). Each full d-period of i/g or i/(pg) cancels since g,p,y,y-1 are units modulo d. Lowering k by deg*j changes the two cutoff indices by d*e*j and d*(e/p)*j, whole periods, so the signed prefix is (-1)^J_g C(L/g-1,J_g). The unit s filter is exactly g|i, pg not dividing i. The arithmetic P_{pg} remains meaningful even when pg does not divide L. This proves (B) including every root order and endpoint.

For the average over y outside {0,1}, each P_g shortens to at most d-1 terms (complete periods cancel); each remaining i is a unit modulo d. Summing eps_i over all y gives zero, and each omitted endpoint has magnitude at most d-1. Thus |mean(P_g-P_{pg})| <= K_d=4(d-1)^2/(d-2). All J_g<=J_1=floor(l/d)<=(L-1)/2, and binomial monotonicity on the increasing half gives C(L/g-1,J_g)<=C(L-1,J_1). By (A), the total nontrivial-alpha error is

    B < 7m C(L-1,floor(l/d)),                             (C)

since K_d*p/(p-1)<7d for all d>=3,p>=5.

All nonempty cohorts with g>1 satisfy g>=p and eg<=E. For k>=E each q_s>=0 in those cohorts, v_s in [1,eg], q_s<=floor(l/g)<=(M-1)/2, and |A_{g,s}|<=eg*C(M-2,q_s). If p divides m, we can upper-bound each binomial by C(m/p-2,floor(l/p)); the upper central index is admissible (m/p odd). In general use the slightly larger C(floor(m/p)-1,floor(l/p)), since the latter lower index is at most the upper central index even when floor(m/p) is even. By (A) the entire trivial-alpha higher tail satisfies

    H < e^2 L^2 C(m/p-2,floor(l/p))        if p|m,
    H < e^2 L^2 C(floor(m/p)-1,floor(l/p)) always.          (D)

For the second bound, each individual index q_s<=floor(l/p)<=ceil((floor(m/p)-1)/2); the upper index can first increase to floor(m/p)-1, then the lower index to floor(l/p). The first bound is the analogous sharper version for odd m/p. These arguments use neither primary cyclicity nor rank restrictions.

## 3. Leading scalar and the two-scale sign gap (independent reconstruction)

For g=1 write phi=e-e/p, u=r+1, a=sum_{1<=s<=r,p not dividing s}(u-s). The unit set is symmetric under s->e-s. If t counts units <=r and b is the sum of v_s for the other units, then b=phi*(u+e/2)-e*t-a. Separating q_s=l,l-1 in (B), and dividing by V=C(m-3,l-1), gives the four binomial ratios (m-2)/l,1,(m-2)/(m-l-1),(l-1)/(m-l-1). Substitution gives precisely

    A_e=(-1)^l V*N_e/[l*(m-l-1)],
    N_e=a(m-1)(m-2)-phi*l*((e/2+u)m-2u-e*l).               (E)

This is integer-valued (phi even). Since l>=L0>=1 and l<=(m-1)/2, the denominator is positive and at most m^2/4. Thus N_e!=0 implies |A_e|>=4V/m^2.

At scale e=p use m=pM, l=pq+b, 0<=b<p, r=k mod p. If N_p=0 then r is neither 0 (negative numerator) nor p-1 (numerator p(p-1)(m-l-1)(m-2-2l)/2, nonzero by odd m). Modulo p the doubled numerator is 2(r+1)(r-2b); hence r=2b or r=2b-p, with 1<=r<=p-2. The vanishing identity also gives

    r(r+1)/(2(p-1))=l/(m-1)*(u+p/2-p*(l-1)/(m-2)),
    l/(m-1)<r/[2(p-1)],

because the bracket strictly exceeds u. At scale p^2 the remainder is pb+r; summing the nonmultiples of p below it gives a2=a1+(p-1)(p*b^2/2+b*(r+1)). Let V2=C(M-3,q-1).

Even r=2b: 1<=b<=(p-3)/2, q<b(M-1)/(p-1), and q>=1 forces bM>=p+b. Expansion of the two integer numerators gives
2(N2-N1)=Mp(p-1)S, with S=2q[b(p-2)+p-1]-b[M(3b+2)-(b+p+2)]. Substituting the strict bound for q yields (p-1)S < -b[(p+1)bM+b(p-3)-p(p-1)] < -2b^2 M, since (p-1)(bM-p)+b(p-3)>0. Hence -N2>pb^2 M^2, so |A_(p^2)|>4pb^2 V2.

Odd r=2b-p: put c0=p-b in [1,(p-1)/2]. The same strict bound gives 2(p-1)q<(p-2c0)M-(2p-2c0-1). With D0=c0(p-2)+1 and R0=M(2pc0-3c0^2+1)+c0^2-c0p+4c0-p-3, expansion yields 2(N2-N1)=Mp(p-1)(R0-2qD0). The strict lower bound on (p-1)(R0-2qD0) is
M[c0p^2-c0^2(p+1)+2c0-1]+(c0-1)p^2-c0^2(p-3)-4c0+2. At c0=1 this is (p-1)(pM-1)>=(p-1)^2 M. For c0>=2 its M coefficient is >=p^2 using 2c0<=p-1; the constant is positive using c0-1>=c0/2 and c0^2(p-3)<=c0(p-1)(p-3)/2. Therefore N2>p(p-1)^2 M^2/2 and |A_(p^2)|>2p(p-1)^2 V2. The two polynomial expansions, strict margins, and exact rational bases in A22's original Lean file were independently replayed below. In particular in both parity cases the second signal exceeds 4p V2.

## 4. Binomial dominance and original-review coverage

Let L0>=5 be odd, L0<=l<=(m-1)/2, L=T*L0, m=dL. Split m-3 at L-1 and R_B=(d-1)L-2. The remaining index l-1-floor(l/d) is between L0-1-floor(L0/d) and R_B/2; both it and its complement are at least h=(L0-1)/2. Thus

    V/C(L-1,floor(l/d)) >= W=C(R_B,h).

At T=1, W0=C((d-1)L0-2,h)>=[2(d-1)]^h>=dL0. The power bound is the product inequality C(a,b)>=(a/b)^b; the last inequality begins at d=3,L0=5 and is preserved by odd L0 increments and d-scaling using (d-1)/2>=d/3. Each numerator factor of W scales by at least T: (d-1)T L0-2-i >= T*((d-1)L0-2-i). Consequently W>=T^h W0>=dL. When T=1 and d>L one can use the stronger lower index L-1, as in the original review below.

At scale p, p|L0. Set c=L0-L0/p-1, R=m-m/p-1. The split of m-3 at m/p-2 has residual index l-1-floor(l/p) in [c,R/2], so V/C(m/p-2,floor(l/p))>=U=C(R,c). By (C)-(E), nonzero N_p is impossible if m^2*p^2*L^2/(4U)+7m^3/(4W)<1. At T=1, write L=L0: for L0>=p^2>=25, U0>=d^c, c>=floor(4L0/5)-1, p^2<=L0; the ratio is bounded by

    L0^5/[4*3^(floor(4L0/5)-3)]+7*(3L0)^3/[4*4^((L0-1)/2)].

Both terms decrease under odd L0 increments of two, starting at L0=25, where their sum is <1. At arbitrary T, R=T*(dL0-dL0/p)-1, so U>=T^c U0 by the same factorwise scaling; W>=T^h W0. The numerators scale by T^4 and T^3 respectively, and c>=19, h>=12. The ratio therefore cannot increase. This covers the mixed theorem's first scale even for noncyclic H, since E has p^2 and another prime >p. For the original cyclic-primary review below T=1 and L=L0.

For the original cyclic-primary theorem the only other first-scale case is L=p. At p>=13,d>=3 the base (13,3) is strict; increasing odd p by two grows U by at least 15 and W by at least 4 (Vandermonde with increments (6,2),(4,1)), beating p^6,p^3. Increasing d scales each numerator factor in U at least as d and in W at least as d-1, which beats d^2,d^3 with their stated lower indices. The extra bases (p,d)=(11,5),(5,401),(7,11) are strict; for the last two use W's stronger index L-1. This leaves exactly the finite p,d ranges (5,d<401),(7,d<11),(11,d<5), distinct prime d. The independent certificate computes the scalar by summing the A_{g,s} directly with recurrence-generated binomial rows (not the leading-numerator formula). It exhausts the interval p^2<=k<=(dp^2-3)/2, 171719 profiles. All have nonzero A_p and strict integer margin (d-2)(|A_p|-|p*sum_s A_{p,s}|)-4(d-1)^2[C(p-1,floor(k/(dp)))+p]>0, minimum 744 at (p,d,k)=(5,3,34).

Original second scale: L2=N/p^2. If L2=1 there is no higher layer and the error <=K_d. Since C(M-3,q-1)>=q (including M=3,q=1), the sign gaps imply |A_(p^2)|>pb^2 M in the even case or >p(p-1)^2 M/2 in the odd case. Even forces M>=5 by bM>=p+b, so K_M<5M; odd uses K_M<=16M/3. If L2>=p, the sharper split U and W yield ratio p^3 L2^2/(4U)+7/(4p)<1, with even better denominator 2p(p-1)^2 in the odd case. For L2>=p^2 use p^3 L2^2<=L2^4 and U>=3^(floor(4L2/5)-1) with strict base at 25 and decreasing odd increments. For L2=p>=11 use base (11,3), the same factor-15 growth versus p^5. At p=7 use base (7,3). At p=5 even forces b=1, L2<=q<(M-1)/4, hence d>=7; base (5,7) is strict. Odd uses the stronger signal with base (5,3). All bases passed exactly. This completes the independent original review, including the sparse range, finite remainder, every parity and endpoint. No objections to the exact frozen theorem.

## 5. Mixed second scale: rounded Vandermonde (new)

Now L0=E/p^2>=p+2 is odd, possibly not divisible by p, and L=N/p^2=T*L0. Write m=dL, l=floor(k/p^2), c=L0-1-floor(L0/p), n0=floor(m/p)-1, R=m-3-n0. The generalized second bound (D) has binomial C(n0,floor(l/p)). Split the upper index m-3 into n0+R. The residual index z=l-1-floor(l/p) is >=c by monotonicity. For its complement, put a=m-l>=(m+1)/2>=L0+2; then
R-z = a-[floor(m/p)-floor(l/p)]-1 >= a-ceil(a/p)-1 >= (L0+2)-ceil((L0+2)/p)-1 >= c.
Thus V/C(n0,floor(l/p))>=U=C(R,c). At T=1, writing L0=p*b+r0 with 0<=r0<p gives R0=d(c+1)-floor(d*r0/p)-2 >= d*c-1 >=3c-1. For arbitrary T, floor(T*m0/p)<=T*floor(m0/p)+T-1 with m0=dL0. Hence R>=T*R0+T-1, and each numerator factor scales by at least T, giving U>=T^c U0, U0=C(R0,c). This is the floor-safe bound: using m/p-2 when p does not divide m would not be valid.

By (C),(D), W>=m and the sign gap, the tail-to-signal ratio is strictly below

    p^3 L^2/(4U)+7/(4p).                                  (F)

Since c>=5, the first term of (F) cannot increase when L grows from L0 to T*L0, as U>=T^c U0 and L^2=T^2 L0^2. It suffices to check T=1. If L0=7 necessarily p=5. At d>=3, c=5 and R0=m0-floor(m0/5)-2>=15, so (F)<=5^3*7^2/[4*C(15,5)]+7/20<1. For all odd L0>=9 put c*=L0-1-floor(L0/5)>=7. Then U0>=C(3c*-1,c*) by R0>=3c-1 and c>=c*. As L0 increases by two, c* increases by at least one; increasing c* by one grows the binomial by at least C(3,1)=3 via Vandermonde. Since (11/9)^5<3 and the ratio (L0+2)^5/L0^5 decreases, the bound

    L0^5/[4*C(3c*-1,c*)]+7/20

decreases from its strict base at L0=9 (C(20,7)). Here p<=L0-2 and p>=5 justify the upper bound. This proves (F)<1 for every mixed second-scale order and every multiplicity T. It contradicts vanishing mean Q_(p^2). Together with Section 4, every reduced k>=E is excluded. Section 1 and complementation complete the theorem for arbitrary H.

## 6. Reproduction, independence and limitations

- Exact original Python blob ede7dacb45a5b6c9e6f9eb5dbabb9f389d2478f1 reproduced locally with git hash-object equality: 13 scalar margins, all 171719 finite profiles with zero leading numerator roots and zero mean survivors, 1836 scalar diagnostics, 144 literal forced-point DP Fourier contrasts. The full finite bounds are necessary for the original proof; the random diagnostics are not premises.
- Exact original Lean blob 96824628a33a663310aab7307d410f3ebf817d24 reproduced under Lean 4.36.0-rc2 with exact git hash. All 18 declarations checked: 11 axiom-free; seven only propext, Classical.choice, Quot.sound. No sorryAx. The analytic character bridge, binomial growth and finite Python coverage were independently reconstructed above, not inferred from Lean scalar checks.
- [Independent recurrence and mixed diagnostic](../sims/mixed_squareful_zero70.py): 171719 independent margins, minimum 744; 12072 rounded Vandermonde profiles; 18 literal Fourier contrasts for C3 x C175. Git blob d683ee4b3f99f5316649f696a78ca8e2d2d24470 matched local file. The last two are diagnostics, not the proof of the unbounded theorem.
- [New Lean base margins](../sims/MixedSquareful70.lean), blob a14c1307f2efa00140753ac46b3aaa6913370593: four declarations checked, all axiom-free. They establish the exact strict bases, not the entire analytic theorem.
- Signed A70 **ACCEPT** applies only to original A22 blob 19978ff6914b148fab91d693700afbd349f694af. The new mixed theorem is an author-level extension, not independently accepted by this review. A15's prior independent ACCEPT is distinct; neither the original companion nor this extension increments any original question count. External priority not asserted.
