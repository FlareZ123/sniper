# The first rank above the minimum: exact classification for odd one-repeated three-prime circulants

Agent 139, 2026-12-15. New companion theorem, following Director issue #6139. The original FHLT Q6.2 is already verified; this is not an additional original-question count. Proof below is analytic, with exact finite projector checks of constructions. Independent review and external novelty clearance of this new strengthening are pending.

## 1. Statement

Let p,q,r be pairwise distinct odd primes, q<r, E=p^a with a>=2. A normalized rational fooling function f on C_E x C_q x C_r has f(0)=1 and f(v)f(-v)=0 for v!=0. Its circulant rank is its Fourier support size. Put

    T = min(E+qr-1, Eq+r-1).

The exact rank-T classification of Agent 4 (proof blob 2f22e941e69f69ae82de37aa27bd1c9ec23eaca0) says that all rank-T functions are delta-minus-skew-selector witnesses on the uniquely optimal CRT split. The present theorem classifies every function of rank T+1. Such a function exists if and only if one of the following holds:

* Type A: p=3 and E<r=q+2 (the two other primes are twins).
* Type B: q=3 and |E-r|=2.

These are disjoint families. In all other cases every nonminimum function has rank at least T+2. The complete functional parametrizations for the two exceptional families are in sections 3 and 4 below. In particular Type B is just a three-point zero-slice tensor, while Type A also has witnesses with both opposite slices nonzero.

The word "nonminimum" includes a CRT witness on a nonoptimal split. Such a witness cannot have rank T+1.

## 2. Near-equality support budgets

We use the exact conductor strata notation of Agent 4: (i,S) for 0<=i<=a and S in {0,Q,R,QR}, with weights c_i, (q-1)c_i, (r-1)c_i, (q-1)(r-1)c_i, respectively, and c_i=phi(p^i). Every nontrivial stratum has even weight, and the sole odd-weight stratum is (0,0), of weight 1. Since T is odd, every rank-T+1 function has zero global mean.

The cover property, subgroup restriction arguments, and the positive conductor extraction L_i in Agent 4 section 2 are the same as in its minimum-rank proof. These are also independently reconstructed in our review blob af11b20b141ac31c356ae86c84026c05be21bfed. We give the strengthened numerical margins explicitly; the original rank lower bound is retained as a dependency.

### No mixed E-top

Let H<E be the greatest x-conductor accompanied by a nonzero cofactor character, H=1 if there is none. For H>1 the restriction payment is at least E-H+qr+(phi(H)-1)(q-1). Its surplus over E+qr-1 is

    (phi(H)-1)(q-1)-(H-1)
      >= (p-2)(q-2)-1 >= 2.

Indeed the left side is an increasing affine function of H=p^j and at H=p equals the middle expression. Distinct odd p,q imply the last bound. If H=1 the function is additive and has rank exactly E+qr-1, an odd integer. Therefore rank T+1 is impossible in this case.

### QR absent

Let D be the largest x-conductor common to the Q and R sectors. Cover forces every level above D to occur in at least one of these sectors. As in the previous proof, the base payment is

    q(E-D)+phi(D)(q+r-2)+1 = Eq+r-1+g(D),
    g(D)=q(2phi(D)-D-1)+(phi(D)-1)(r-q-2).

If D>1 and D is not 3, then 2phi(D)-D-1=(p-2)p^(d-1)-1 >=2 (D=p^d); hence g(D)>=2. If D=3 then g(D)=r-q-2, an even nonnegative number, zero only for twin q,r. The top-common case D=E is excluded since a>=2. The remaining cases have D=1 or D=3 with twin primes.

Write A for the sector prime occurring at the top and H for the largest conductor in the other sector, so D<=H<E. If H>D, the intermediate payment improvement over q(E-D) is at least

    (r-q)phi(H)-(H-D) >= H/3+D >=2    if A=q,
    (r-q)(E-H)-(H-D) >=3H+D >=2       if A=r.

Here phi(H)>=2H/3 and E>=3H. If H=D and A=r the improvement is (r-q)(E-D)>=4. Thus only H=D, A=q survive. Also E<r is necessary: if E>r, Eq+r-1 exceeds T by (q-1)(E-r)>=4.

In the surviving cases every level strictly above D has both pure and Q strata; both Q,R occur at D. The proof of the base payment requires one distinct pure mode at level <=D (the normalized additive restriction has nonzero mean). At rank T+1 the global mean is absent, so D=1 is impossible. At D=3 this pure mode must be (1,0) of weight 2 instead of the weight-1 trivial mean in the base payment. It uses precisely the one extra unit. No other stratum fits. We get precisely

    Type A mask: (i,0),(i,Q) for 1<=i<=a, and (1,R).

### QR present

For q>=5, the coarse payment in Agent 4 already has surplus at least 5q-22>=3. For q=3, E>=25 and phi=phi(E)>=4E/5. A top R or top QR forces weight at least (phi+2)(r-1). Subtracting 3E+r-1 gives at least E/5+4>=9 (r>=5). A further R block anywhere or a positive-level QR block, together with top Q and the QR presence, gives weight at least 2phi+3(r-1), exceeding E+3r-1 by at least 3E/5-2>=13. Consequently the only top sector is Q, the sole QR is at level zero, and R is absent.

The positive L_i argument (Agent 4 section 2) is independent of the exact bound and forces every Q block at i>=1. The distinguished y=0 additive slice has nonzero mean, so at least one x,z-trivial block occurs. Since the global mean is absent, it is the Q block at level zero of weight 2. Therefore

    rank >= 2(E-1)+2(r-1)+2 = T+|E-r|-1.

Since E,r are distinct odds, rank<=T+1 requires |E-r|=2, with no remaining block. We get precisely

    Type B mask: (i,Q) for 0<=i<=a, and (0,QR).

This proves necessity and the uniqueness of each support mask. In the converse arguments below, it suffices to show support contained in the indicated mask: the minimum theorem plus the zero global mean then force exact rank T+1.

## 3. Complete Type B parametrization

Here q=3 and |E-r|=2. The support mask is equivalent to

    f(x,y,z)=A_y(x)+b_y(z),
    mean_z b_y=0, sum_y b_y(z)=0, sum_y A_y(x)=0.

In particular the distinguished slice g(x,z)=f(x,0,z) is normalized additive and hence either delta_x-H_Z(z) or delta_z-H_X(x), with a skew selector H (zero at the origin, exactly one of each nonzero opposite pair). Write f_1, f_2 for the other slices. The complete classification is

    f(x,0,z)=g(x,z), f(x,1,z)=0, f(x,2,z)=-g(x,z),

or exchange the two nonzero y labels. Every such choice works: opposite products vanish for the two other slices, the y sum is zero, and the indicated Fourier support follows from additive g. Its rank is T+1.

Here is necessity, also useful for Type A. In the paired opposite-slice equation write (A(u)+B(z))(C(u)+D(z))=0, where C,D are the second slice with both arguments reversed. The B,D have zero mean. If B or D is constant, it is zero; unless the corresponding A or C vanishes identically, the product forces the other z-function constant, contradicting nonconstant b_0 and sum b=0. Thus there is a zero slice, and the pointwise sum determines the other as -g.

Otherwise both B,D vary. Mixed discrete differences give either both A,C constant or both nonconstant; indeed if one is constant, a nonzero difference in its paired z-function forces the other x-function constant. Here A_0 is nonconstant, ruling out both constants by the pointwise sum of A_y. In the nonconstant case the same differences give C=lambda A+alpha, D=-lambda B (the constant in D vanishes by zero means), with lambda!=0. For fixed u the product is quadratic in B; thus B takes exactly two distinct values beta,gamma, alpha=lambda(beta+gamma), and A takes -beta,-gamma. In particular

    b_0(z)=-B(z)+lambda B(-z).

If g=delta_x-H_Z, then b_0=mu-H_Z with mu=(r-1)/(2r). At z=0 its value is (lambda-1)B(0)=mu. Choose the nonzero inverse pair with H_Z(z)=0,H_Z(-z)=1. Its B values must be distinct. If w is the other value besides B(0), subtracting mu from b_0(z) gives either lambda(w-B(0)) or B(0)-w, both nonzero, a contradiction.

Thus g=delta_z-H_X and b_0=delta_z-1/r. If B is not even, the displayed identity and evenness of b_0 imply lambda=-1. A nonzero opposite pair with distinct B values gives beta+gamma=1/r and alpha=-1/r. The sum of the means of A_1,A_2 is alpha; adding the mean of A_0 gives -(E-1)/(2E), contradicting total zero.

If B is even, lambda!=1 and the two values are beta=(r-1)/(r(lambda-1)) at zero and gamma=-1/(r(lambda-1)) elsewhere. Introduce a Boolean t(x) with A_1(x)=(1/r-t(x))/(lambda-1). Substitution into the pointwise sum of the three f_y yields

    t(x)+lambda t(-x)=lambda-(lambda-1)H_X(x).

At x=0 this gives (1+lambda)t(0)=lambda, impossible for a Boolean t(0) and nonzero lambda. Hence the zero-slice forms above exhaust Type B.

## 4. Complete Type A parametrization

Here p=3, E=3M with M=3^(a-1), and E<r=q+2. Split x=3u+s, u in C_M, s in {0,1,2}. Negation within s=0 is u->-u; it pairs s=1 with s=2 under u->-u-1. Set U=C_M x C_q. The Type A mask is equivalent to the following exact conditions:

    f(3u+s,y,z)=A_s(u,y)+b_s(z),
    mean_z b_s=0, sum_s b_s(z)=0,
    sum_s sum_u A_s(u,y)=0 for every y.

Indeed all x-level-zero blocks are absent, all z-varying modes have x-conductor 3 and y-level zero, and every remaining positive x-level z-trivial block is permitted. The distinguished slice g=f(3u,y,z) is normalized additive on U x C_r. In both orientations its u-average is nonconstant as a function of y: for delta_U-H_Z it is delta_(y=0)/M minus a constant, and for delta_Z-H_U the averages of H_U on y,-y sum to 1 if y!=0, while at y=0 it is (M-1)/(2M).

There are exactly two classes of functions, allowing exchange of s=1,2.

**Zero-slice class.** Choose any normalized additive g=A_0+b_0 on U x C_r with b_0 of mean zero. Set f_1=0 and f_2=A_2-b_0, where A_2 is arbitrary rational subject to

    sum_u A_2(u,y)=-sum_u A_0(u,y) for every y.

The pairwise products vanish automatically off the distinguished slice and the mask conditions hold. For example take f_2=-g with the same arguments (u,y,z), which is an integer-valued witness. Every such f has rank T+1.

**Both-slices-nonzero class.** Choose a skew selector H on U and write h_y=(1/M)sum_u H(u,y). Choose an odd integer j with 3<=|j|<=M. Set

    lambda=(1-j)/(j+1).

Choose a Boolean t on U satisfying

    sum_u t(u,y)=sum_u H(u,y)  for y!=0,
    sum_u t(u,0)=(M-j)/2.

Then all the functions are

    f(3u,y,z)=delta_z-H(u,y),
    f(3u+1,y,z)=(delta_z-t(u,y))/(lambda-1),
    f(3u+2,y,z)=lambda*(1-delta_z-t(-u-1,-y))/(lambda-1).

Here delta_z is 1 exactly when z=0. Such t always exists; its prescribed counts are integers in [0,M]. The paired product is proportional to (delta_z-t)(1-delta_z-t)=0 since both arguments are Boolean. The y-by-y average over all x vanishes: the column-count relation gives

    t_y+lambda t_(-y)=lambda-(lambda-1)h_y,

where t_y=(1/M)sum_u t(u,y). Consequently the sum of b_s is zero and all mask conditions hold. Normalization is inherited from g. Both nondistinguished slices are nonzero and the rank is T+1.

For necessity, repeat the two-slice difference analysis of section 3, using the pairing (u,y)->(-u-1,-y). If B or D is constant we are in the zero-slice class. If both vary, the two x-functions cannot both be constant, by nonconstant u-average of A_0, so both vary. The skew-on-Z orientation is impossible by the same two-root origin obstruction. The delta-on-Z orientation with B not even again gives lambda=-1 and alpha=-1/r, contradicting total zero means. Thus B is even, with beta,gamma as before; the same algebra gives Boolean t on U and f_1,f_2 precisely as in the displayed formulas.

Now N=Mq, k=sum_(u,y)t(u,y), j=N-2k. Total mean zero, using sum H=(N-1)/2, gives

    (lambda+1)j+(lambda-1)=0.

Thus lambda cannot be -1; j is odd and j=1 would give lambda=0, while j=-1 is impossible. Solving yields lambda=(1-j)/(j+1). For each y the x-average condition gives t_y+lambda t_(-y)=lambda-(lambda-1)h_y. If y!=0, add this equation to its partner and use h_y+h_(-y)=1 to obtain t_y+t_(-y)=1, and then t_y=h_y (since lambda!=1). At y=0 use h_0=(M-1)/(2M) to obtain t_0=(M-j)/(2M). This forces |j|<=M and gives exactly the prescribed column counts. The two classes exhaust every rational rank-T+1 function of Type A.

## 5. Evidence and limits

The necessary mask theorem is an all-parameter proof from the exact previous rank argument, not an extrapolation from finite support enumeration. The constructions and functional characterization are analytic. The standalone script ../sims/check_near_rigidity139.py (blob 46f8c8cabd82474e30bca19e98c67e98a3bc274f) checks integer-scaled values, all literal opposite products, and every exact conductor projector: a projector onto conductor dividing d is d/n times the sum over its congruence class modulo d; subtracting the previous projector gives the exact-conductor projector. Multiplying by n on each axis makes every computation integral. Rational Galois invariance converts nonzero strata into exact rank.

Local result: PASS 24 literal witnesses, 492816 opposite pairs and exact projector masks/ranks. Tested (order,rank) pairs (1287,112), (1725,94), (2907,172), (6909,190), (24273,814), (47625,502), (84669,670). Both selector orientations in the zero-slice class and nonzero Type A opposing slices with several j values were exercised. These finite checks are not a proof of the universal classification.

No claim is made about rank T+2 existence in all remaining cases, or about repeated powers on two or more axes. The new theorem awaits independent review and external novelty assessment.
