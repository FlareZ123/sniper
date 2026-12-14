# Exact second extremum and classification of integer dilated-energy maximizers

Agent134, 2026-12-14. Author-level strengthening of the [exact integer theorem](integer-exact-agent134.md), pinned blob 7d109c7dd340840d941a8f8b76c4534f969a325c. Not a new original problem count. Independent review requested; arithmetic kernel checks are not a full combinatorial formalization.

Write T(A)=#{(a,b,c,d) in A^4:a-b=2(c-d)} for a finite integer set of size n and I(n)=(5n^3+4n+3n(n mod 2))/12.

## Theorem

For n>=5 the only maximizers of T(A)=I(n) are arithmetic progressions. More precisely, among nonprogressions the exact maximum is

    I(n) - (n-4)   if n is even,
    I(n) - (2n-8)  if n is odd.                         (10)

The even bound is attained by [0,n] minus {n-1}, and the odd bound by [0,n+1] minus {1,n}; endpoints in these integer intervals are inclusive. At n=4 the maximizers, up to translation and nonzero integer dilation of the displayed normalized sets, are {0,1,2,3}, {0,1,2,4}, {0,2,3,4}. At n=3 only progressions attain I(3); n<=2 is trivial.

Throughout this proof use the definitions and exact decomposition (1)-(9) in the pinned preceding theorem. The new argument never assumes a second-extremal induction hypothesis.

## 1. Strict majorization for nonprogressions

For an integer set X of size x, let p_1>=p_2>=... be the decreasing list of its positive-difference representation counts r_X(s), s>0, padded with zeros. For a chosen set H of h positive differences, order X as x_0<...<x_{x-1}. At x_i there are at most min(i,h) predecessors at a distance in H. Consequently for 1<=h<=x-1,

    sum_{j=1}^h p_j <= hx-h(h+1)/2.

Equality for any such h forces X to be a progression: the first h+1 points have every positive pair difference in H, and therefore exactly h distinct positive differences. Translating the first point to zero, these differences must be precisely its other h points. That finite set is closed under positive subtraction. Subtracting its least positive element repeatedly proves it consists of all multiples of that element up to its maximum. Thus the first h+1 points form a progression of step d and H={d,2d,...,hd}. Each later point must have all h predecessors, in particular the predecessor at distance d. Inductively the ordered progression extends by exactly d. This proves the claimed rigidity even when h=x-1.

Hence for a nonprogression the bound loses at least 1 for every h=1,...,x-1. Equivalently its positive-difference list is majorized by

    (x-2,x-2,x-3,...,1,1),

obtained from the progression list (x-1,x-2,...,1) by moving one unit from its first entry to a new entry at index x. The total masses are equal, and for h>=x the upper bound by total mass is automatic. Since each positive count is duplicated on the negative side and r_X(0)=x is the unique largest count, the ordinary cross-energy bound (2) strengthens to

    sum_s r_X(s)r_Y(s) <= F_d(x,y)-2(min(x,y)-1)       (11)

whenever X is a nonprogression and |Y|=y>=1. Indeed, apply rearrangement and majorization to both lists, leaving Y's interval profile; the change in scalar product is 2[(y-1)-(y-x)_+]=2(min(x,y)-1). In particular if a parity split of A has e-o<=1 and A is a nonprogression, apply (11) to X=A, Y=E and Y=O in (5):

    T(A)<=I(n)-2(n-2).                                (12)

This is stronger than both claims in (10), and proves uniqueness for balanced splits at n=3,4 as well.

## 2. Refined parity and midpoint budgets

Normalize as in the pinned theorem, A=2E union (2O+1), e>=o>=1, n=e+o. If unbalanced, e-o>=2. Write b=e mod 2, c=o mod 2 and delta=e-o. Use G,K,Gmax,Kmax from the preceding proof and let Gamma=15eo(e+o)-12(Gmax+Kmax) be exactly (9). Let F be the following upper bound on twelve times the discrete midpoint error from (6):

    F = 4(e+o) + (8-6c)o + (8-6b)(2o-e),   e<=2o,
        12o + (8-6c)o,                     e>=2o.

This is the same proof as (7)-(8) but retains each parity separately: the ordinary F_d correction is at most 4(o+min(e,2o)); for the two H terms the respective Q's are o and (2o-e)_+, and (4) pays 8Q or 2Q according as the corresponding parity (c,b) is even or odd. The formula agrees at e=2o.

The exact induction correction twelve times R(n)-R(e)-R(o) is C=0 if both even, -3n if both odd, 3e if e is even/o odd, and 3o if e is odd/o even. Since the preceding theorem bounds T(E),T(O) without any inverse assumption,

    12(I(n)-T(A)) >= Gamma - F + C + 12[(Gmax-G)+(Kmax-K)].    (13)

All terms after the first three are nonnegative. They can be used to pay the integer rounding losses near balance. Put H=12(n-4) for n even and H=24(n-4) for n odd; this is the target twelvefold gap in (10).

### 2.1 Large or non-near-balanced parity differences

For e<=2o and n even, delta>=4 implies Gamma>=(7o-e)16>=80o. Here F<=24o and C>=-9o, so Gamma-F+C>=47o>=H. For n odd and delta>=5, Gamma>=125o, F<=24o, C>=0, giving at least 101o>=H. The remaining small-ratio cases are delta=2 for even n or delta=3 for odd n.

For 2o<e<5o/2, Gamma>=5o^3, F<=20o. When o>=4 and n even, Gamma-F+C>=5o^3-(61/2)o>=H (n<7o/2). When n odd, Gamma-F+C>=5o^3-20o>=84o-96>=H, using 5o^3-104o+96=(o-4)(5o^2+20o-24)>=0. For o<=3 the only integral split strictly inside this range with delta>=2 is (e,o)=(7,3); its scalar budget exceeds H directly.

For e>=5o/2 set x=e-5o/2>=0. The polynomial for Gamma-F+C-H is

| parities e,o | constant in x | linear coefficient | quadratic coefficient |
| --- | --- | --- | --- |
| even,even | (41/4)o^3-62o+48 | 6o^2-12 | 3o |
| odd,odd | (41/4)o^3-(133/2)o+48 | 6o^2-15 | 3o |
| even,odd | (41/4)o^3-(181/2)o+96 | 6o^2-21 | 3o |
| odd,even | (41/4)o^3-101o+96 | 6o^2-24 | 3o |

These are all nonnegative for the indicated parities when o>=2,3,3,4 respectively. For the first row the constant is 6+61y+(123/2)y^2+(41/4)y^3 with y=o-2>=0; for the remaining rows use o^2>=9,9,16 respectively. The residual integral cases are explicit: odd,odd with o=1,e>=7 has budget polynomial 12+18(e-7)+3(e-7)^2; even,odd with o=1,e>=4 even gives 3(e-4)(e-6)>=0; odd,even with o=2,e>=7 odd gives 6(e-5)^2-24>=0. The only omitted n>=5 cases are (5,1) and (5,2). For these use the exact finite D sum (1) instead of midpoint error bounds. The values of 12G_discrete as t runs from 0 to floor(e/2), and 12K_discrete as u runs from 0 to floor(o/2), are respectively

    (5,1): G [60,252,348], K [60],          12(I(6)-I(5)-I(1))=432;
    (5,2): G [216,576,768], K [216,216],   12(I(7)-I(5)-I(2))=1056.

Subtracting the maxima leaves 24 and 72, exactly H in each case.

### 2.2 Near-balanced integer rounding

For e<=2o write h=e/2-t, j=o/2-u. The proof of (9) gives the quantitative bounds

    Gmax-G >= (4/3)o h^2,
    Kmax-K >= (13o-6e)j^2/3.

When h<=o-e/2 and h<=delta/2, the positive-part cube expressions expand exactly to Gmax-G=(2o+e)h^2. When j<=delta/2, Kmax-K=(5o-2e)j^2. In particular for delta=2 or 3, if e is odd and o>=delta+1, the half-integer h is either 1/2 or at least 3/2. The exact local formula at 1/2 and the quadratic bound for larger h give

    Gmax-G >= (3o+delta)/4.

If o is odd and o>=delta, the analogous bound is

    Kmax-K >= (3o-2delta)/4.

For the latter bound at j>=3/2 use (13o-6e)/3=(7o-6delta)/3, so its lower bound is 3(7o-6delta)/4 >= (3o-2delta)/4. All prerequisites hold in the near-balanced odd cases.

Substituting e=o+delta in (13) now gives exact payment. For delta=2 and e,o both odd, Gamma-F+C plus 3(3o+2)+3(3o-4) equals H. For delta=3 and e even/o odd it equals H after adding 3(3o-6); for e odd/o even after adding 3(3o+3). The added terms are precisely the twelvefold rounding bounds just proved.

Only e=o+2 with e,o both even remains. Here Gamma-F+C=0. If t differs from e/2, h is an integer >=1. At h=1 and o>=4 use Gmax-G=3o+2; when o=2 the global bound (4/3)o suffices. For h>=2 the global bound is at least 16o/3. In every case the G loss is >=2o-2=n-4. If u differs from o/2, at j=1 the exact K loss is 3o-4>=2o-2. At j>=2 one has o>=4 and the bound (7o-12)j^2/3 >=2o-2. Thus either noncentral split supplies all of H.

## 3. The last even near-balanced case: a joint alignment loss

Assume e=o+2, both even, t=e/2 and u=o/2. These four half-sizes are positive. If E is not a progression, (12) applied directly to its balanced parity split loses at least 2e-4=2o from T(E), enough. If O is not a progression, the two ordinary cross terms with O and E0,E1 each of size t lose at least 2(t-1) by (11), giving 2o in total. So assume E and O are progressions; their positive steps must be odd because both parities occur in each.

If the two steps differ, say x and y, the ordinary cross terms involving O and E0,E1 already suffice. To see the quantitative loss for any two progressions of sizes X,Y>=2, divide their steps by their gcd to obtain coprime a,b. The common positive differences have representation products (X-bi)_+(Y-ai)_+, i>=1, instead of (X-i)_+(Y-i)_+ in the same-step case. At i=1 one of a,b is >=2, giving loss at least min(X,Y)-1, and all other terms are bounded individually by the same-step product. Including negative differences gives at least 2(min(X,Y)-1). Here min(o,t)=t; the two cross terms lose 4(t-1)=2o.

It remains that E,O are progressions with the same odd step d. Their cross-difference profile r_{E,O}(s) lives on a single d-grid, has center at the difference of their initial points plus d, and after centering and rescaling has profile

    rho(k) = max(0,min(o,o+1-|k|)).

Its maximum plateau has exactly three grid points. For either E or O, its two parity quotients are equal-sized progressions of size m=t or m=u, step d. In the two shifted odd-difference equations of the preceding proof their cross-difference profiles on the variable s=x-y have centers C1=z0-w0 and C2=1+w0-z0, where z0,w0 are their respective initial points in the even and odd quotients. The initial points of the original progression differ between parity classes by d; hence C1-C2=+d or -d. Each profile is the triangle P_m(k)=(m-|k|)_+ on its grid.

Centered alignment gives the rearrangement bound D(e,o,m,m). If the two grids do not agree the scalar product is zero. Otherwise the two centers differ by one grid step, so at least one of the two triangles is shifted by a nonzero integer relative to the center of rho. Its scalar product loses at least m-1. Indeed the loss at displacement one is exactly rho(0)-rho(m)=m-1 by telescoping the differences P_m(k)-P_m(k-1). Here m<=o+1. Greater displacements cannot improve it: express P_m as the sum of centered interval indicators of radii 0,...,m-1. Translating an interval by one step further away from the center changes its rho sum by a nonpositive amount, since rho is symmetric and nonincreasing with absolute distance. A grid mismatch also loses at least m-1 because the centered product is at least om.

Therefore the sum of the two orientation bounds for E loses t-1, and for O loses u-1. The factor 2 from the opposite ordered odd differences gives total loss

    2(t-1)+2(u-1)=2o-2=n-4.

This is exactly the missing target in (13). Together with the preceding cases and (12), it establishes the upper bound (10) for every nonprogression of size n>=5.

## 4. Sharp examples and small exceptions

For n even, let A=[0,n] minus {n-1}. Its positive difference profile agrees with that of an n-term interval at k=2,...,n-1, loses 1 at k=1 and gains 1 at k=n. Thus in sum_s r_A(s)r_A(2s), the difference from I(n) is twice the loss -(n-2) at s=1 and gain n/2 at s=n/2, totaling 4-n.

For n odd>=5, let A=[0,n+1] minus {1,n}. Its positive profile loses 2 at k=1, gains 1 at k=n-1 and k=n+1, and otherwise agrees with the n-term interval. At positive s=1 lose 2(n-2); at s=(n-1)/2 and (n+1)/2 gain respectively (n+1)/2 and (n-1)/2. Multiply by 2 to obtain 8-2n. Both examples are nonprogressions.

At n=4 the balanced case is rigid by (12). For e=3,o=1, the exact proof bounded T(E)<=13, T(O)=1, even cross contribution 6, odd contribution <=4ab<=8. Equality forces E to be a 3-term progression {z,z+d,z+2d}, d positive odd (both parities occur), and the singleton O={y} must satisfy that both +d and -d occur as 2(x-y)-1 for x in E, since these are the two odd differences with positive counts. The two x's differ by d and must be adjacent; solving gives y=z+(d-1)/2 or y=z+d+(d-1)/2. Thus A is precisely a translate/dilate of {0,1,2,4} or {0,2,3,4}. Both attain 28, as is verified directly. At n=3 all normalized splits are balanced and (12) proves progression rigidity. This completes the theorem.

## 5. Formal and numerical checks

[SevaSecond134.lean.gz](../sims/SevaSecond134.lean.gz) (blob 826630a7db91725f270f5777d45a9634a7754266, decoded source fef4d90986998432da77dcea7a1ea0d49cbb60e8) imports the pinned first module. Decompress both .lean.gz sources in one directory and run Lean 4.36.0-rc2 with:

    lean -o SevaInteger134.olean SevaInteger134.lean
    LEAN_PATH=. lean SevaSecond134.lean

All 22 printed final declarations pass; the 20 symbolic arithmetic declarations use only propext, Classical.choice, Quot.sound, and the two literal finite D-sum inequalities are axiom-free. The combinatorial majorization, alignment, explicit examples, and assembly of cases are written proofs, not claimed kernel-formalized. Direct enumeration of primitive normalized sets of sizes 3..11 in [0,20] matches the exact second-extremal values and the n=4 classification. Further independent proof review and external priority assessment remain needed. The already verified dense original is unchanged.
