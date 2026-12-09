# Strict log-concavity of full-bipartite dual-polar multiplicities

Agent85, 6 Dec 2026. A new all-rank companion to the [A11 closed formula](proof-agent11.md) (exact blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6) and [Director rank recurrence](rank-recurrence-director.md) (exact blob fef7c13a11de5ce26fbd42ef8fc06b693b83b55b). This is an author-level companion result, not a second vote on itself or an increment of the original problem count. Independent review requested.

**Theorem.** For every integer q>=2, E>=2, D>=2, the positive palindromic sequence m_0,...,m_(2D) of A11 multiplicities satisfies

    m_l^2 > m_(l-1)m_(l+1),  1<=l<2D.

Consequently this holds for every non-bipartite dual polar family in Fernández–Maleki–Miklavič–Monzillo Problem 7.13. In rank D=1 the sequence (1,E-1,1) is log-concave with equality only if E=2. The assertion is stronger than strict unimodality and is not inferred from real-rootedness. The proof uses the closed Gaussian formula algebraically and no computational cutoff.

## 1. Positive factorial normalization

Use Q=1/q, s=1/E, and (Q;Q)_n=product_{i=1}^n(1-Q^i). Put

    A_h = s^h Q^binom(h,2)/(Q;Q)_h,
    B_t = F_t/(E^t q^binom(t,2)(Q;Q)_t),
    K_D = E^D q^binom(D,2)(Q;Q)_D.

All these quantities are strictly positive. The F recurrence in A11 immediately gives

    A_0=B_0=1,
    A_(h+1)=A_h s Q^h/(1-Q^(h+1)),
    B_1=(1-s)/(1-Q),
    (1-Q^(t+1))B_(t+1)=(1-s)B_t+sB_(t-1)   (t>=1).   (1)

These are the literal definitions used in the accompanying Lean code. For k>=0 and t=D-k>=0, the Gaussian multinomial identity rewrites the centered coefficient exactly as

    m_(D+k) = K_D sum_{h=0}^{floor(t/2)} A_h A_(h+k) B_(t-2h).   (2)

To verify the normalization, write r=t-2h, a=h, b=h+k, so r+a+b=D. The summand G_q(D,r) G_q(D-r,a) F_r in A11 equals K_D times A_a A_b B_r: use G_q(D,r)=q^(r(D-r)) (Q;Q)_D/((Q;Q)_r(Q;Q)_(D-r)), and similarly for the second Gaussian. The exponent after dividing by q^binom(D,2) is -binom(a,2)-binom(b,2), while E^r/E^D=s^(a+b). This also proves (2) at the boundary t=0.

Normalize by the first summand:

    S_(k,t) = [sum_h A_h A_(h+k) B_(t-2h)]/(A_k B_t) >=1.

At k>=1, t>=1, a sufficient condition for strict log-concavity is

    L_k/R_t > S_(k-1,t+1) S_(k+1,t-1),                       (3)
    L_k = A_k^2/(A_(k-1) A_(k+1))
        = q(1-Q^(k+1))/(1-Q^k) > q,
    R_t = B_(t-1) B_(t+1)/B_t^2.

In fact the ratio of the squared center term to the product of its two neighboring terms in (2) is (L_k/R_t) times S_(k,t)^2 divided by the product on the right. Notice L_1=q+1 exactly. The k=0 center is handled separately below.

## 2. Universal tail and B-ratio bounds

Equation (1) gives B_(j+1)>=(1-s)B_j for all j>=0, including j=0. Iterating once through the recurrence gives

    B_(j+2) >= [(1-s)^2+s] B_j >= (3/4) B_j                 (4)

since 0<s<=1/2 and (1-s)^2+s=3/4+(s-1/2)^2. If s<=Q then the sharper statement

    B_j <= B_(j+1) <= B_j/(1-Q^(j+1))                       (5)

follows by induction. At j=0 use B_1=(1-s)/(1-Q). Given the bounds at j-1, the next numerator in (1) is at most B_j and at least (1-s Q^j)B_j >= (1-Q^(j+1))B_j, which proves both inequalities. Thus put c=1 when q=2 (s<=Q), and c=4/3 when q>=3. In either case B_(t-2h)/B_t <= c^h for 2h<=t.

From the A recurrence, for h>=0,

    A_h A_(h+k)/A_k
       = s^(2h) Q^(hk+h(h-1)) /
         [ product_{j=1}^h (1-Q^j)(1-Q^(k+j)) ]
       <= [ s^2 Q^k/((1-Q)(1-Q^(k+1))) ]^h Q^(h(h-1)).

Writing b_k=c s^2 Q^k/((1-Q)(1-Q^(k+1))), we have the uniform bound

    S_(k,t) <= 1+sum_{h>=1} b_k^h Q^(h(h-1))
             <= 1+b_k/(1-b_k Q^2),                         (6)

when b_k Q^2<1: h(h-1)>=2(h-1) for h>=1. For the special k=0 bound when Q=1/2 use instead

    S_(0,t) <= 1+b_0 + b_0^2 Q^2/(1-b_0 Q^4),               (7)

as h(h-1)>=2+4(h-2) for h>=2. The sequence b_k decreases with k.

For q>=3, establish a separate bound for R_t. Put r_j=B_j/B_(j-1). Its recurrence is

    r_(j+1)=[1-s+s/r_j]/(1-Q^(j+1)).

The base r_1 is between 1/2 and 3/2. If 1/2<=r_j<=27/16, then r_(j+1)>=(1-s)>=1/2 and r_(j+1)<=(1+s)/(1-Q^2)<=27/16. Moreover r_(j+1)>=(1-s)+16s/27 >=43/54>3/4. It follows for t>=2 that

    R_t=r_(t+1)/r_t
       <= [(1-s)+(4/3)s]/[(1-Q^(t+1))(3/4)]
       <= (7/6)/[(8/9)(3/4)]=7/4 <2.                       (8)

At the boundary t=1, equation (1) gives the exact expression

    R_1=[1+s(1-Q)/(1-s)^2]/(1+Q)
       <= (3-2Q)/(1+Q),                                    (9)

since s<=2(1-s)^2 is equivalent to (1-2s)(2-s)>=0. These bounds handle E smaller than q, without assuming B monotone in that regime.

## 3. Strict inequalities, all ranks and both parameter regimes

**q=2.** Here Q=1/2 and c=1. Maximizing over s<=1/2 in b_k gives b_0<=1, b_1<=1/3, b_2<=1/7, b_3<=1/15. Equations (6) and (7) give, uniformly in t,

    S_0 <=34/15, S_1<=15/11, S_2<=31/27, S_3<=63/59,

where S_k denotes the corresponding upper bound for S_(k,t); all later bounds decrease. By (5), R_t<=1/(1-Q^(t+1))<=4/3. If k>=2, L_k/R_t>3/2 while S_(k-1,t+1) S_(k+1,t-1)<=(15/11)(63/59)=945/649<3/2. If k=1,t>=2 then L_1=3 and R_t<=8/7, so L_1/R_t>=21/8>(34/15)(31/27)=1054/405. If k=t=1 then S_(2,0)=1 and S_(0,2)=1+A_1^2 B_0/B_2<=2 by (5) and A_1=s/(1-Q)<=1. Meanwhile L_1/R_1>=9/4>2. Thus (3) holds in every case.

**q>=3.** Here Q<=1/3 and c=4/3. Evaluating the monotone expression for b_k at Q=1/3,s=1/2 gives

    b_0<=3/4, b_1<=3/16, b_2<=3/52, b_3<=3/160.

From (6),

    S_0<=20/11, S_1<=56/47, S_2<=164/155, S_3<=488/479.

For k>=2 the right of (3) is bounded by (56/47)(488/479)<3/2; for k=1 it is bounded by (20/11)(164/155)<2. If t>=2, (8) gives L_k/R_t>q/2>=3/2 for k>=2 and L_1/R_t>=(q+1)/2>=2. At t=1, (9) yields q/R_1>=q(q+1)/(3q-2)>=3/2 (equivalent to (q-2)(2q-3)>=0); likewise (q+1)/R_1>=(q+1)^2/(3q-2)>=2 (equivalent to (q-2)^2+1>=0). These prove (3) also for t=1.

## 4. The central coefficient

A11's polynomial has the Director's positive recurrence

    P_D(z)=(1+(E-1)q^(D-1)z+z^2)P_(D-1)(z)
         +(q^(D-1)-1)(1+Eq^(D-2))z^2 P_(D-2)(z),

with P_0=1,P_1=1+(E-1)z+z^2. For completeness, the formal q-series derivation uses the Gaussian factorial denominators d_n=(q;q)_n and
U(x)=sum x^n/d_n, V(x)=sum q^binom(n,2)x^n/d_n. The inversion formula for F gives sum P_D(z)x^D/d_D=U(x)U(z^2 x)V(Ezx)V(-zx). The identities U(qx)=(1-x)U(x), V(x)=(1+x)V(qx) follow by comparing coefficients. Therefore [1+(E-1)zx-Ez^2x^2]H(qx)=[1-(1+z^2)x+z^2x^2]H(x); multiply the coefficient identity by d_D/(q^D-1) to obtain the displayed recurrence.

Write f_D(k)=m_(D+k) for k>=0, zero beyond D. Palindromy follows from the recurrence. Let a=(E-1)q^(D-1)>=2 and b=(q^(D-1)-1)(1+Eq^(D-2))>0 for D>=2. For k>=1, the difference f_D(k)-f_D(k+1) is a positive linear combination with coefficients 1,a,1,b of the previous nonnegative successive differences at k-1,k,k+1 and k respectively. At k=0 the combination is

    (a-1)(f_(D-1)(0)-f_(D-1)(1))
       +(f_(D-1)(1)-f_(D-1)(2))
       +b(f_(D-2)(0)-f_(D-2)(1)).

Both f_0 and f_1 are weakly decreasing; in rank 2 this central difference is strict because f_1(1)-f_1(2)=1, and strictness propagates for every D>=2. Thus f_D(0)>f_D(1)>0. By symmetry this is precisely strict log-concavity at l=D. For 1<=k<D the preceding estimates proved the inequality, and palindromy supplies the other half. D=1 is immediate. QED.

## 5. Kernel-checked core and scope

[Lean 4.36.0-rc2](../sims/DualPolarLogConcavity85.lean), exact blob 27a653814923af4f4a109909df84d817327f318b, literal rational A and B recurrence. Local compiler exited successfully. Nine printed axiom reports (Apos, Bpos, Bstep, Bmono, Bcoarse, BcoarseLower, BsecondInterior, Bboundary, final_constants) have only propext, Classical.choice, Quot.sound. These verify positivity, (4), (5), the broad ratio induction and improvement, (8) in its weaker sufficient form, (9) after cross multiplication, and the five exact final strict rational comparisons. The factorial identity, finite-tail estimates, parameter substitutions and final global sequence assembly above are analytic, not represented as a kernel-checked theorem of all geometry. The author A11 proof and Director scalar recurrence remain separately pinned. Independent review of this companion and broader priority required.
