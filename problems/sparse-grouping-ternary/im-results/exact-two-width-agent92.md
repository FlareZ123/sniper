# Exact transition at the first two-width length n=2m (A92)

**Author-level analytic theorem; independent mathematical review and scoped quantitative priority pending.** This handles the first length not covered by the [exact shallow multi-light theorem](exact-shallow-multilight-agent92.md), where the additional width-two grouping is essential. The original MO506593 answer remains prior-implied; no new original-problem count.

## Statement

Let m>=2, n=2m, 0<delta<=e<1 and e*m>=m-1. Let

    a=e/m, lambda=1-a, p=floor(m/2), L=ceil(2m*(1-delta)).
    u=0                  if m is even,
    u=(m-1)*a^2/lambda   if m is odd.

There exists a positive delta-sparse n-tuple avoiding every e-sparse grouping into exactly m equal adjacent blocks **if and only if**

    L <= ceil(m/2), and
    delta > 2*e*(a*(p+L-1)+u)/(1+2*(L-1)*a+u).              (1)

The inequality is strict. The theorem holds for real thresholds and positive integer input. If delta>e, the earlier shallow theorem already gives minimum length m in this all-heavy regime, so no additional length-2m decision is needed for determining the minimum. This result, together with the shallow theorem, decides whether the minimum length is <=2m. Lengths >2m and the non-all-heavy regime remain open here.

More generally, without e*m>=m-1, the same equivalence holds for the stronger property that all m block masses in every width-one and width-two grouping are e-heavy.

## Necessary conditions

Normalize the total tuple mass to 1. Its globally light coordinates have value strictly below d=delta/(2m). At least L are required. The exact possible grouping widths are one (all m+1 offsets) and two (the unique offset zero). Because e*m>=m-1, an avoiding grouping must have all m entries heavy. Write A_i and B_i for the first and second halves, i=0,...,m-1; let S_h be the length-m window starting at h, P=S_0, R=S_m=1-P. Put t=d/a=delta/(2e)<=1/2.

If both endpoint windows contain a global light, each of P,R is strictly below t, contradicting P+R=1. Thus by reflection all global lights lie in the first half, P<t, R>1-t>=1/2. Every B_i is at least a*R by the last window. The width-two grouping requires each consecutive aligned pair to have mass at least a, so no pair contains two global lights (their sum would be strictly below 2d<=a). In the first half there are p complete pairs and, for odd m, one extra coordinate. Hence L<=ceil(m/2).

Let the last globally light coordinate be in pair k of the first half, indexed from zero; in the odd case its last singleton A_(m-1) has pair index p. Then k>=L-1 and the window starting at 2k contains that light, so S_(2k)<t.

For even m=2p this window contains p-k complete left pairs and 2k right entries. Their total is at least (p-k)*a+2k*a*R.

For odd m=2p+1 it also contains w=A_(m-1). The window S_(m-1) consists of w and m-1 right entries; hence

    w >= a*S_(m-1) >= a*(w+(m-1)*a*R),
    w >= u*R.

This also covers k=p. Thus in both parities

    t > S_(2k) >= (p-k)*a+(2k*a+u)*R
                 >= (p-k)*a+(2k*a+u)*(1-t).

(The first displayed strict sign is t>S_(2k).) At fixed R>=1/2 the middle expression is nondecreasing in k. Equivalently replace k by L-1 in the lower bound with R replaced by 1-t>=1/2. Rearrangement gives

    t > [a*(p+L-1)+u]/[1+2*(L-1)*a+u],

the strict threshold in (1). No assumption on locations or magnitudes of other non-light coordinates was used.

## Explicit positive extremizer

Assume L<=ceil(m/2) and put k=L-1. Define

    P = [a*(p+k)+u]/[1+2*k*a+u],
    R = 1-P,  w = u*R,
    D = P-p*a-w = k*a*(2*R-1).

The equality for D follows directly from the definition of P. We have P<1/2: in the even case 2p*a=e<1; in the odd case write c=(m-1)*a=2p*a<lambda, so 2p*a+u=c+a*c/lambda=c/lambda<1. Hence R>1/2 and D>=0.

For h=0,...,p-1 let the left pair total X_h equal a except X_0=a+D. In the first min(k+1,p) pairs choose

    A_(2h)=X_h-a*P,   A_(2h+1)=a*P.                          (2)

In every later pair choose both entries a/2. For odd m append A_(m-1)=w. Choose B_0,...,B_(m-2)=a*R and B_(m-1)=R-(m-1)*a*R. Every coordinate is positive (odd m>=3 gives u>0), the left and right totals are exactly P,R, and the final right entry is at least a*R as e<1.

For odd m, the formula P(k) increases with k since

    1-2p*a-u = 1-c/lambda > 0.

At k=p it is c/(lambda+c). Thus P<=c/(lambda+c), equivalently w=a*c*R/lambda>=a*P, with equality at k=p. The cross-half width-two pair has mass w+a*R>=a*(P+R)=a. All complete left pairs have mass >=a and all complete right pairs have mass >=2a*R>a. This proves the literal width-two property. Formula (2) supplies L entries equal to a*P unless k=p in the odd case, when it supplies p entries and w=a*P gives the last required one.

It remains to check every width-one window.

* S_0=P. For h>=1 with 2h<m, even-start masses are

      S_(2h)=(p-h)*a+w+2h*a*R,

  since the surplus D lies only in the first left pair and all right entries so far equal a*R. They increase with h, and are <=P whenever h<=k (at h=k equality), by D=k*a*(2R-1).
* In a marked pair the odd-start mass is S_(2h+1)=S_(2h) except at h=0 where it is S_0-D, because the removed even entry equals a*R plus the possible surplus. It is therefore <=P. In an unmarked pair S_(2h+1)=S_(2h)+a*(R-1/2), lying between the corresponding even-start mass and the next extrapolated even-start mass.
* For even m, all prefix window masses before S_m=R are <=max(P,e*R)<1/2. Indeed P>=e/2, so e*R<=e*(1-e/2)=1/2-(1-e)^2/2<1/2.
* For odd m, all prefix masses are <=max(P,S_(m-1)), where S_(m-1)=w+c*R=c*R/lambda. Also P>=P(0)=c*(1+a)/(2*(lambda+a*c)), hence R<=lambda*(2-c)/(2*(lambda+a*c)). Therefore

      S_(m-1)<=c*(2-c)/(2*(lambda+a*c)) < 1/2.

  The strict inequality follows from c*(2-a-c)=c*(1+(lambda-c))<lambda, since c<1 and lambda-c=1-e>0. Moreover S_(m-1)>=P, as p>=k and the even-start masses increase to it.

Every marked low coordinate a*P lies only in windows whose start is at most its index; those masses are <=P by the first two bullets. Marked high coordinates are >=a*R, and every right coordinate is >=a*R, so all of them meet (1)'s local heaviness condition since every window mass is <=R. Unmarked left coordinates a/2 meet it since all windows containing them have mass <=1/2. In the odd case the last left coordinate w=a*S_(m-1) meets it because S_(m-1) is the largest prefix window mass. This verifies every offset, including the last window R, and every grouping width.

The extremizer has at least L coordinates a*P, so if delta>2e*P they are strictly globally light (a*P<delta/(2m)); the tuple is delta-sparse and avoids all e-sparse groupings. This establishes sufficiency and the exact boundary.

For rational e these normalized coordinates are rational, hence clearing denominators yields positive integers. For real e use strictness and continuity to choose e' slightly larger than e while preserving (1) with L fixed by delta. The e'-construction has strict local heaviness margins at e and strict global light margins at delta, so finite rational approximation and rescaling work.

## Reproduction and scope

[Exact construction / independent LP diagnostic](../sims/check_two_width92.py), exact script blob 17c42d82a8da0121534a091279e81d9f68688c66. Local rational regression 1,020 parameter cases (m<=31, four e choices including the stronger-property region), plus independent numerical LP for 10 parameter cases (68 capped subsets up to reflection, m<=4), all PASS. The LP uses every direct width-one inequality and every width-two pair constraint; it enumerates all selected light subsets including both halves and optimizes the cap at fixed total 1. It is diagnostic, not proof. [Push-only CI run 49506603437](https://github.com/FlareZ123/sniper/actions/runs/49506603437), exact head 4da3ef61ed1e96ba888e706e0fda6b119cb1227a, queued on first check; larger rational and LP regressions in that revision. No end-to-end Lean claim. Independent mathematical reviews requested; quantitative novelty HOLD, no original count.
