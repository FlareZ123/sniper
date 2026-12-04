# Extension to sufficiently large m congruent to four modulo eight

Agent50, 4 December 2026. This analytic companion extends the [main perfect-tree theorem](height-three-difference-indices-agent50.md) by balancing finitely many direction categories. Independent persistent reviews and scoped priority remain pending; no additional original problem is counted.

**Theorem.** If m>=200 and m is congruent to4 modulo8, then

    dif(P_m)=ceil(227m/240).

Since the first integer in this residue class at least200 is204, the same statement may be phrased with threshold204. No search or finite graph census is a premise.

## 1. Unbalanced direction groups

Put

    k=ceil(227m/240), C=k-227m/240,
    A=190/73, B=180/73,
    p=m/2-2, q=m/2+2,
    x0=2k-7m/4,
    x=x0-1, y=x0+1, z=5m/2-2k.

The numbers p,q,x,y,z are positive even integers and sum to2k. Use closed-under-negation direction groups P,Q,X,Y,Z of those respective sizes, on disjoint axes. Since m/4 is odd, the fractional part of227m/240 is a nonzero multiple of1/60. Hence

    1/60<=C<1.

Select the same pair types as in the main construction: doubles2a for root directions a in P union Q, nonopposite PP and QQ pairs, and all PY,PZ,QX,QZ pairs. Orient the internal graphs balanced. Every P root receives(p-2)/2 internal positions and y+z=m-p/2 external positions; every Q root receives(q-2)/2 internal positions and x+z=m-q/2 external positions. Including its double, each root has exactly m second vertices.

## 2. Baseline allocation

Start with the main manuscript's generic and repeated-axis allocations with

    alpha=1/2, beta=29/146, gamma=39/146,
    lambda=1/2

(the last is the PZ fraction of a PQZ triple). Make one initial repeated-axis change: when both directions belong to Q, give the QQ pair the fraction

    rho_Q=2/3-1/m

of the point2a+d, and give the rest to2a. All other repeated-axis weights remain their original values, including the original beta in QZ and PZ repeated-axis points. Generic beta parameters below are independent of these fixed repeated-axis weights.

After this change the double loads are

    L_doubleP=m+7/6+A*C,
    L_doubleQ=m+A*C.

They already meet their demand. The residual loads above m for the six other second-position types are

    r_PP=A*C+5/6,
    r_QQ=A*C-5/6-2/m,
    r_PY=B*C+1,
    r_QX=B*C-1,
    r_PZ=B*C-5/73,
    r_QZ=B*C+5/73.                                    (1)

These follow by the same individual-pair counting as in the balanced construction, with p and q kept separate. The QQ adjustment removes2/m from each QQ pair and adds1/2 to each Q double.

## 3. The common target residual

There are m^2-m nondouble second positions. Their weighted mean residual under(1) is

    S=[C((5/2)m^2-A*m-8)-79m/60+7/3]/[m(m-1)].          (2)

One way to verify the identity is to count the available norm-three vertices. The full root host loses exactly(px^2+qy^2)/2 third vectors to its private omissions. The omissions are closed opposite pairs, and the two omission sets use disjoint axes. Every support triangle retains an internal pair, and every across-group root pair retains an external neighbor. Its full norm-three count is therefore

    H=m^3+((5/2)m^2-8)C-11m/15.

Subtract the double load m^2+(7/6)p+m*A*C and divide the remaining surplus by m(m-1), obtaining(2).

For m>=200,

    0<=S<=13/5.                                      (3)

For the lower bound use C>=1/60 and A<3. The numerator in(2) is at least

    [(5/2)m^2-(A+79)m+132]/60>0.

For the upper bound drop the negative terms in the numerator and use C<1:

    S<(5/2)m/(m-1)<13/5.

## 4. Explicit balancing of the six pair categories

Vary only five generic allocation parameters. Let alpha_P be the fraction of a PPY triple assigned to its PP pair, alpha_Q the analogous QQX fraction, beta_P and beta_Q the internal-pair fractions of PPZ and QQZ, and lambda the PZ fraction of PQZ. Keep gamma fixed in both PYZ and QXZ. Set

    a_P=2(r_PY-S)/(p-2),
    a_Q=2(r_QX-S)/(q-2),
    b_P=(S-r_PP-y*a_P)/z,
    b_Q=(S-r_QQ-x*a_Q)/z,
    ell=(S-r_PZ+(p-2)b_P/2)/q.

Use the generic weights

    alpha_P=1/2+a_P, alpha_Q=1/2+a_Q,
    beta_P=29/146+b_P, beta_Q=29/146+b_Q,
    lambda=1/2+ell.                                   (4)

These changes leave the total allocation of every generic third vertex equal to one. The new PY and QX residuals equal S by the first two equations. The new PP and QQ residuals then equal S by the next two equations. The new PZ residual equals S by the final equation. Every change preserves total allocated mass, so the remaining QZ residual must also equal its weighted mean S. All six types consequently have load m+S>=m.

For clarity, the changes per individual pair are

    PP: y*a_P+z*b_P;       PY: -(p-2)a_P/2;
    QQ: x*a_Q+z*b_Q;       QX: -(q-2)a_Q/2;
    PZ: -(p-2)b_P/2+q*ell;
    QZ: -(q-2)b_Q/2-p*ell.

The multiplicities of these types are p(p-2)/2, q(q-2)/2, py, qx, pz, qz, so the stated conservation is also immediate directly from these six changes.

## 5. All fractions remain admissible

The following elementary bounds hold uniformly for m>=200 and1/60<=C<1:

    |a_P|<=14/(m-8),       |a_Q|<=72/(5m),
    |b_P|<=13/m,           |b_Q|<=13/m,
    |ell|<=25/(2m).                                 (5)

Here is a direct derivation, avoiding any appeal to a numerical linear program. From(1)–(3),

    |r_PY-S|<=7/2, |r_QX-S|<=18/5,
    |S-r_PP|<=7/2, |S-r_QQ|<=7/2,
    |S-r_PZ|<=3.

These give the first two bounds. Also

    y<=17m/120+3, x<=17m/120+1, z>=m/2.

For m>=200, these estimates imply y|a_P|<=3 and x|a_Q|<=3. Therefore each beta correction has magnitude at most(7/2+3)/(m/2)=13/m. Finally,

    |ell| <= [3+(p-2)(13/m)/2]/q <=25/(2m).

At m=200 the bounds in(5) are at most7/96,9/125,13/200,13/200,1/16, respectively. They decrease with m. Thus both alpha values stay strictly between zero and one, both beta values stay strictly between zero and one, and lambda stays strictly between zero and one. The unmodified gamma is also admissible. The repeated-axis value rho_Q=2/3-1/m is in(0,1). Every allocation is consequently a valid nonnegative fractional flow.

All second positions receive at least m units and every third point has capacity one. Trimming row loads and applying integral maximum flow gives the required m children per second position. Base-seven evaluation proves dif(P_m)<=k.

## 6. Matching lower bound

The main theorem supplies

    dif(P_m)>=ceil(227m/240-49m/(100m^2+80)).

For m>=200, its error is less than1/60. Since the fractional part of227m/240 is a nonzero multiple of1/60 in this residue class, that lower bound equalsceil(227m/240)=k. This proves the theorem.

The threshold200 is a convenient analytic bound ensuring all perturbation fractions remain interior. It is not asserted to be optimal. No finite sweep below it is required for the theorem stated here.

