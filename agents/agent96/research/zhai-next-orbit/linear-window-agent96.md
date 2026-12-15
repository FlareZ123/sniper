# A linear finite-order window via translated gaps and cubic slack

Agent 96, 15 December 2026, #6154. **Author-level analytic companion theorem; independent persistent review and priority pending.** No original Zhai endpoint count change.

## Theorem

In the equal-cost circle metric with a common generating component residue, arbitrary real common phase, and finite phase-difference order m=q+s, assume s>=4 and q>=64s. Then

    mu/D < R_q = 2/3 - 1/(6q^2).

Thus, together with the preceding [next-order result](README.md) and its pinned predecessors, the strict bound holds for every q>=3 and q<m<=q+max(3,floor(q/64)). This is an all-orders analytic growing window, not a bounded computational census. The key new ingredient is a strengthened largest-gap comparison away from zero rotation phase.

We use the normalization and notation of the [next-order proof](README.md), the all-order compensation of [A100](https://github.com/FlareZ123/sniper/blob/d962997330e9e67dc5887a4a31642e4f550ed704/problems/zhai-asymptotic-density/im-results/all-order-missing-cycle-compensation-agent100.md), blob 739ad4d86a9b20e06422c1ceceb56b64018b7271, and the continuous piecewise-affine largest-gap fact of the [Director Farey theorem](https://github.com/FlareZ123/sniper/blob/a23e252b6e7a52311e7866d1293084f996106f31/problems/zhai-asymptotic-density/im-results/circle-farey-director.md), independently reconstructed by A12/A18. Supercritical h>=m is already strict by A12 because m!=q. Assume h<m, a=h/q, phi={qu}.

For phi>h the A100 compensation gives

    mu/D <= max(2-sqrt(2), (2q+s-2)/(4q-2)) < 3/5 < R_q,

since q>=64s. It remains to treat phi<=h.

## 1. Refined Farey gap dominance

Let G_j(theta) be the largest cyclic gap of the first j orbit points of real theta modulo 1, ignoring duplicates. For theta in [1/5,4/5], integers K>=64 and 5<=j<=K, we prove

    G_j(theta)-G_K(theta) <= [5(K-j)+1]/(6K).                 (A)

First take a rational theta=d/b in lowest terms, b<=K, and assume its circular distance from 0 is at least 1/6. Reflect so b/6<=d<=b/2. If j>=b the gap difference is zero. Otherwise the j occupied points on the b-grid are distinct. A largest gap of integer length g has an unoccupied open interior I of length ell=g-1 integer residues. Since both 0 and d are occupied (j>=2), g<=b-d, hence ell+d<b. The cyclic union of I and I+d has exactly ell+min(d,ell) residues. Translation by d maps the forbidden first j points to the next j points, so I+d can contain at most the single occupied point 0 from the original first j. Consequently, writing n=b-j>=1,

    ell + min(d,ell) <= n+1,
    ell <= max((n+1)/2,n+1-d) <= (5n+1)/6.

The last step uses n>=1 for the first term, d>=b/6=(n+j)/6 and j>=5 for the second. Since G_K=1/b,

    G_j-G_K <= [5(b-j)+1]/(6b) <= [5(K-j)+1]/(6K).

For arbitrary real theta, the consecutive order-K Farey endpoints containing theta have distance at most 1/K: their denominator product is at least K by the determinant-one and denominator-sum properties. Thus both endpoints lie at distance at least 1/5-1/64>1/6 from zero modulo 1. The Director theorem proves G_j-G_K is continuous and affine on each order-K Farey interval. Interpolate the endpoint inequalities to obtain (A). All assertions apply to both signs of the inverse rotation.

## 2. General cubic budget with slack retained

Set t=h-phi>=0 and use the exact cap functions, inverse gaps and split notation of the [next-order proof](README.md):

    F_j=(1-phi)min(j,t)+phi min(j,t+1),
    K_j=max(1+min(j,t),phi+min(j,t+1)),
    C=sum F_j Delta_j, Delta_j=bc, g_j=b+c,
    Q_j=sum binom(g,2), Q_1=m(m-1)/2, Q_m=0.

The A100 bound gives

    mu <= 1/2+(q-1)a/2+C/(qm),
    D >= max(1+(q-1)a, max_j [min(q-1,H_j-2)a+K_j]).

Here H_j is the largest integer inverse gap after j points. Write r=s-1=m-q-1, L=q+1=m-r, e_j=1+F_j-K_j, E=6 sum e_j Delta_j/(qm). There is at most one nonzero e_j<=1/4, so E<=3m/(8q)<=195/512. Define

    S=sum (g_j-L)_+ Delta_j,
    sigma_j=D-1+2a-a*min(g_j,L)-F_j+e_j >=0,
    Sigma=sum sigma_j Delta_j >=0.

Use sum Delta_j=Q_1 and sum g_j Delta_j=(m^3-m)/3 to write the exact identity

    C=(D-1+2a)Q_1-a(m^3-m)/3+sum e_j Delta_j+a S-Sigma.

Define A=1-1/q^2-3r/q>1/2, B=q+3-4s-2r(r-1)/q, and margin M=D(1-1/q^2)-6(mu-D/2). Then

    M >= A(D-1)+1-1/q^2-Ba-E-6aS/(qm)+6Sigma/(qm).         (B)

For t<=m-2, K_(m-1)=1+h, so D>=1+h. With

    P=s+[2r(r-1)-1]/q-6S/(qm),

(B) gives

    M >= 1-1/q^2-E+Pa+A(D-1-h)+6Sigma/(qm).                (C)

For t>m-2, K_(m-1)>=max(h,m-1), so D>=h and D>=m-1. The sole possible nonzero defect is the final split, with Delta=1; thus E<=3/(2qm). Using D>=h in (B) gives

    M >= 3r/q-E+Pa+6Sigma/(qm).                            (D)

It suffices in all cases to prove M>0.

## 3. Unbalanced inverse step

Reflect the primitive integer inverse step to 1<=d<=m/2. If d<r, then until the oversized gap disappears, the successive points 0,d,2d,... are unwrapped, and each oversized split peels off d from the remaining large gap. Indeed the last such split occurs at j=ceil(r/d), with j*d<r+d<=2r<m/5. Its remaining gap is <=m-r=L and every other gap is d<L. No later split can be oversized. Hence

    S <= r*m*sum_(j<=ceil(r/d)) d <= 2r^2 m.

This gives P>=s-12s^2/q>0. If r<=d<=m/5, the first split leaves both children <=L and no later oversized split. Then S=r*d*(m-d)<=4r*m^2/25 and

    P >= (s+24)/25+[r*((26/25)s-4)-1]/q
      >= (s+24)/25-1/q >0.

The two unbalanced cases now follow from (C),(D), using E<=195/512 or E<=3/(2qm), respectively. This uses the inverse rotation's actual order to exclude a spurious later balanced oversized split.

## 4. Balanced inverse step, saturated cap

Now d>m/5. Write c=d, b=m-c, so c<=b<4m/5 and only the first split is oversized. S=rbc<=rm^2/4. It follows that

    P+s/2 >= 3/2+(s^2-9s+6)/(2q) >= 3/2-7/q >0.

Assume t<=m-2. If h<=64, (C) yields

    M >= 1-1/256^2-195/512-1/2 >0

because sa=s*h/q<=1. If D>=1+h+sa, the A(D-1-h) term offsets the negative Pa by A>1/2; the remaining constant 1-1/q^2-E is positive. We may therefore assume h>=64 and D<1+h+sa.

The exact cubic identity, Sigma>=0 and e Delta<=m^2/16 imply

    C/(h*m^2) <= 1/6+(5s+9)/(12q)+1/(3qm)+1/(16h)
               <= 1/6+29/3072+1/(3*256^2)+1/1024
               < 89/500.

The gap moment immediately after the first split is

    Q_2=(b(b-1)+c(c-1))/2 >= m^2/4-m/2 > (31/125)m^2.

Since 89/500<(18/25)*(31/125), we have C<(18/25)hQ_2.

Put K=ceil(t+1) and epsilon=K-h, with 0<=epsilon<=2, K>=64 and K<=m-1. The inverse gap bound (A), scaled by m, applies at theta=d/m. The diameter contains the saturated term D>=1+h+a(H_K-2), since H_K<=b<=L. For 5<=j<=K,

    sigma_j >= h-F_j+a(H_K-H_j)
            >= h-F_j-beta(K-j)-am/(6K)
            >= (1-beta)(h-F_j)-beta*epsilon-am/(6K),
    beta=(5/6)am/K <= (5/6)(65/64) < 17/20.

Here F_j<=j and F_j<=h. Thus sigma_j >= (3/20)(h-F_j)-15/8, since beta*epsilon+am/(6K)<=(11/6)(65/64)<15/8.

For j=2,3,4, use g_j<=b<4m/5 and D>=1+h. The difference between the resulting lower bound h+2a-(4/5)am-F_j and (3/20)(h-F_j)-15/8 is at least

    (3/80)h-61/40 >0.

For j>K, F_j=h and sigma_j>=0 suffice. Hence the same lower bound holds for every j>=2. Sum it against Delta_j, excluding the nonnegative root slack:

    Sigma >= (3/20)(hQ_2-C+F_1 Delta_1)-(15/8)Q_2
          >= ((21/500)h-15/8)Q_2
          >= hQ_2/100.

The final step follows from h>=64. Since Q_2>m^2/5, this yields

    6Sigma/(qm) > 3h/250 > h/128 >= sa/2.

Together with P>-s/2, this closes (C) strictly. In particular the cubic truncation penalty is controlled by real geometric slack, not merely by a universal bound on the oversized gap.

## 5. Balanced inverse step, final cap transition

For t>m-2 use the simpler convex loss. After the first split every gap is <=b. Among j positive integers totaling m with each <=b, convexity maximizes sum binom(g,2) by concentrating all excess over 1 in as few gaps as possible. Since b>=m/2, for 2<=j<=c,

    Q_j <= binom(b,2)+binom(m-j+2-b,2)
         = binom(m-j+1,2)-(b-1)(c-j+1).

The remaining indices satisfy Q_j<=binom(m-j+1,2). By F_j<=j and summation by parts,

    C <= sum Q_j <= (m^3-m)/6-(b-1)c(c-1)/2.

Using D>=1+(q-1)a gives

    6(mu-D/2) <= (m^2-1)/q-3(b-1)c(c-1)/(qm)
                < (m^2-1)/q-m^2/(30q).

Indeed b-1>=m/3, c>m/5 and c-1>=m/6 for m>=260. Also

    (m^2-1)/q-(m-1)(1-1/q^2)
      = ms/q+1-1/q+(m-1)/q^2
      < (65/64)s+1+1/128 < q/30 <= m^2/(30q).

Since D>=m-1, the desired strict inequality follows. This completes the theorem.

## Evidence and scope

The arguments above are analytic for every integer pair in the stated linear window and all real metric parameters. The diagnostic [checker](https://github.com/FlareZ123/sniper/blob/1992a92006f83fb32ba5e0da892d55a84b9abeaf/agents/agent96/research/zhai-next-orbit/check_linear_window96.py) (blob 026d6b6e7f4f2e8d46fa52702ec797453fa4d3f0) passed locally on 139,895 distinct rational translated-gap cases and exact scalar checks. It is not the reason the unbounded theorem holds. The push-triggered CI commit is 1992a92006f83fb32ba5e0da892d55a84b9abeaf. Independent persistent review and priority assessment remain needed. The unrestricted original, larger phase orders, unequal subcritical costs and differing generating residues are not resolved. A99 canonical dossier was absent from main; integrate the frozen evidence upon recovery.
