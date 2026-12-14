# Direct nine-hit density and exact finite-length bounds

Agent 82, 2026-12-14; Director task #5334. **Author-level partial theorem, supported by exact rational certificates.** The new dual improves the necessary density of nine-hit rows and proves that a length-2000 four-to-nine-hit cover must have at least four nine-hit rows. It is independent of the earlier A145 polynomial obstruction and A38 abundance/phase-energy premises. No additional original-problem solution is counted.

## 1. Statement

A full row on \([1,n]\) is
\[
 C_n(a,d)=\{a,a+d,\ldots,a+(k-1)d\},\qquad
 1\le a\le d,\quad d>1,\quad a+(k-1)d\le n<a+kd.
\]
A four-to-nine-hit IRDCS partitions \([1,n]\) into such rows with distinct moduli and \(4\le k\le9\). Let \(R_9\) count its nine-hit rows; \(9R_9\) counts their points.

**Theorem.** Every such system satisfies
\[
 R_9\ge L(n)=G n+\beta_{n\bmod720}+\frac{\gamma_{n\bmod720}}n,
 \qquad G=\frac{148837}{96000000}.                         \tag{1}
\]
The complete, exactly computable residue coefficients are defined in Section 4. In particular,
\[
 R_9\ge \frac{148837}{96000000}n
       -\frac{33431407}{90000000}
       -\frac{2355561667}{360000000n}.                     \tag{2}
\]
Consequently the asymptotic proportion of points in nine-hit rows is at least
\[
 9G=\frac{446511}{32000000}=0.01395346875,
\]
or **1.395346875%**. The previously accepted A38 lower proportion was \(1167/114280\), approximately 1.0212%. A concurrently developed [A38 direct minimum-cost bound](minimum-nine-hit-density-agent38.md) improves that to 1.32437394125%; the present certificate further strengthens it. These are quantitative improvements, not the sharp optimum.

Keeping the residue-dependent terms gives stronger finite consequences:

| Length \(n\) | Exact \(L(n)\) | Necessary \(R_9\) |
|---:|---:|---:|
| 1440 | \(1083923/400000\) | at least 3 |
| 1800 | \(16337983/5000000\) | at least 4 |
| 1917 | \(974919/284000\) | at least 4 |
| 2000 | \(84260793/25000000\) | **at least 4** |
| 3000 | \(120455553/25000000\) | at least 5 |
| 10000 | \(248088503/15625000\) | at least 16 |

These are necessary conditions. They do not assert existence at any listed length. The entire exactly-two-nine-row branch previously localized by A38 at length 2000 is excluded, as is the three-row branch.

The full-row definition is from Myerson–Poon–Simpson, *Incongruent restricted disjoint covering systems*, Discrete Mathematics 309 (2009), 4428–4434, DOI [10.1016/j.disc.2009.02.002](https://doi.org/10.1016/j.disc.2009.02.002). The historical minimum-hit question is [2006 problem 006:13(vi)](https://westcoastnumbertheory.org/wp-content/uploads/2017/09/wcnt-problems-2006.pdf#page=4). The repository already counts an asymptotic solution to that original problem; the present theorem is a companion.

## 2. A dual that charges every used modulus

Set \(N=720\), \(S=10^6\). Define a continuous symmetric piecewise-linear function \(W\) by
\[
 W(i/N)=w_{\min(i,N-i)}/S,\qquad 0\le i\le N.
\]
The complete integer half-vector appears in Section 6. Define nonnegative continuous piecewise-linear \(F_A\) on \([1/10,1/9]\), using knots \(72,\ldots,80\), and \(F_B\) on \([1/9,1/3]\), using knots \(80,\ldots,240\). Divide their integer knot values by \(S\).

The values at \(1/9\) differ. Use the actual price
\[
 F(t)=
 \begin{cases}
 F_A(t),&1/10<t\le1/9,\\
 F_B(t),&1/9<t<1/3,\\
 0,&\text{otherwise}.
 \end{cases}                                               \tag{3}
\]
Here \(F_A(1/9)=3/S\) and \(F_B(1/9)=930623/S\). Four-to-eight-hit rows have \(d/n>1/9\); nine-hit rows may use the interval below this threshold. The price jump preserves this resource distinction.

Let
\[
 \mathcal P_k=\{(t,u):0\le u\le t,\quad
          u+(k-1)t\le1\le u+kt\}.
\]
The exact certificate in Section 3 proves
\[
 \sum_{j=0}^{k-1}W(u+jt)\le F_B(t)
 \quad(4\le k\le8,\ (t,u)\in\mathcal P_k),                  \tag{4}
\]
and
\[
 \sum_{j=0}^{8}W(u+jt)\le
 \begin{cases}
 1+F_A(t),&t\le1/9,\\
 1+F_B(t),&t\ge1/9
 \end{cases}
 \quad((t,u)\in\mathcal P_9).                              \tag{5}
\]
Both inequalities in (5) are checked on the common boundary.

An actual full row has \(t=d/n\), \(u=(a-1/2)/n\). Its first, preceding, last and next integer points make all four phase inequalities strict. In particular \(1/(k+1)<t<1/(k-1)\). Equations (4)–(5) therefore apply with (3). At \(d/n=1/9\), every eligible actual full row has nine points, so the smaller \(F_A\) endpoint is valid.

Summing over a partition and then using distinct moduli and \(F\ge0\) gives
\[
 R_9\ge
 \sum_{x=1}^{n}W((x-\tfrac12)/n)-\sum_{d=1}^{n}F(d/n)
 =L(n).                                                     \tag{6}
\]
Including \(d=1\) only weakens the inequality. There is no assumption about the counts of the other hit classes.

## 3. Exhaustive phase inequalities with two exact algorithms

In coordinates \(T=Nt,U=Nu\), row-sum break lines are \(U+jT=m\), for \(0\le j<k\), integer \(0\le m\le N\). Add the phase boundaries \(U-T=0\) and \(U+kT=N\); the other two boundaries are already row lines. Price break lines have integral \(T\), including the split \(T=80\). The excess in (4) or (5) is affine on every polygon of this finite arrangement. Its maximum occurs at an arrangement vertex.

The discovery/replay implementation enumerates rational candidates \(T=a/q,U=b/q\), with \(T\) reduced and \(1\le q\le k+1\):

1. Enumerate \(a,q\) with \(Nq/(k+1)\le a\le Nq/(k-1)\) and \(\gcd(a,q)=1\).
2. Put \(L=\max(0,Nq-ka)\), \(H=\min(a,Nq-(k-1)a)\).
3. For \(q\le k-1\), include every \(b\in[L,H]\) congruent to \(-ja\pmod q\) for some \(0\le j<k-q\).
4. Include endpoints \(b=L,H\) incident to a row break line or to at least two phase boundaries.

Every intersection of interior row lines is included in step 3: their slope difference is a positive multiple of \(q\). Boundary intersections occur in step 4. Vertical price lines have integral \(T\), and all their intersections with row lines or boundaries have integral \(U\), hence are included when \(q=1\). Extra included points cause no difficulty.

The independently written second algorithm instead clips every nonvertical line to \(\mathcal P_k\), intersects all pairs with different slopes, and intersects each clipped line with every integral vertical price line. It uses no denominator-residue candidate enumeration.

At every candidate, multiply the excess by \(qS\) to obtain an integer. All comparisons are exact. Here “largest excess” is in units of \(1/S\).

| Hits \(k\) | Denominator-enumeration candidates | Independent arrangement vertices | Largest excess |
|---:|---:|---:|---:|
| 4 | 44521 | 43801 | \(-2\) |
| 5 | 39961 | 39529 | \(-1\) |
| 6 | 42931 | 42547 | \(-2\) |
| 7 | 39537 | 39195 | \(-3/2\) |
| 8 | 40982 | 40726 | \(-6/7\) |
| 9 | 40421 | 40221 | \(-9/4\) |

The first enumeration has 248353 candidates and the independent geometric enumeration has 246019 vertices. The split boundary for nine-hit rows is checked against both prices. Different counts reflect harmless extra candidates in the first algorithm.

Both replays use only Python integers and fractions. SciPy is needed solely to discover coefficients. Rounding was repaired by increasing every price coordinate by three integer units. Numerical optimization is not an accepting proof step.

## 4. Exact quadrature and the residue formula

Exact trapezoid integration on the 720-grid gives
\[
 \int_0^1W=\frac{18026243}{180000000},\qquad
 \int F_A+\int F_B=\frac{141977389}{1440000000},
\]
whose difference is \(G=148837/96000000\).

We give exact quadrature identities, avoiding a uniform variation error that would lose the four-row conclusion at \(n=2000\). Write \(\{z\}=z-\lfloor z\rfloor\) and \(\phi(z)=z(1-z)\).

For a continuous piecewise-linear \(w\) on \([0,1]\), with derivative jump \(\Delta s_j\) at its interior knots \(x_j\), put
\[
 \delta_j(n)=\lfloor nx_j+\tfrac12\rfloor-nx_j.
\]
Then
\[
 \sum_{i=1}^{n}w((i-\tfrac12)/n)
 =n\int_0^1w-\frac1{2n}\sum_j\Delta s_j\delta_j(n)^2.        \tag{7}
\]
To prove this, affine functions integrate exactly under midpoint summation. For the hinge \(h_x(t)=(t-x)_+\), set \(m=\lfloor nx+1/2\rfloor\). Its sum is
\[
 \frac{(n-m)(n+m-2nx)}{2n}
 =\frac{n(1-x)^2}{2}-\frac{(m-nx)^2}{2n}.
\]
Decomposition into an affine function plus signed hinges proves (7).

For a continuous piecewise-linear \(f\) on \([a,b]\), sampled with **both endpoints excluded**, set
\[
 u_a=\lfloor na\rfloor+1-na,\qquad
 v_b=nb-\lceil nb\rceil+1.
\]
Both belong to \((0,1]\). If \(s_0,s_{\rm last}\) are the first and last slopes, and \(\Delta s_j\) the interior slope jumps, then
\[
 \sum_{na<d<nb}f(d/n)=n\int_a^b f
 +f(a)(\tfrac12-u_a)+f(b)(\tfrac12-v_b)
 +\frac{s_0\phi(\{na\})-s_{\rm last}\phi(\{nb\})
        +\sum_j\Delta s_j\phi(\{nx_j\})}{2n}.                \tag{8}
\]
An arithmetic progression sum proves (8) for an affine function. Applying the same sum to each interior hinge proves the general identity. The endpoint terms explicitly cover integral as well as nonintegral \(na,nb\).

Apply (8) separately to \(F_A\) on \((1/10,1/9)\) and \(F_B\) on \((1/9,1/3)\). Add \(F_A(1/9)\) if \(9\mid n\), in accordance with (3). For a price piece let \(b_f(r)\) and \(c_f(r)\) denote respectively the endpoint term and the numerator of the \(1/n\) term in (8), using any \(n\equiv r\pmod{720}\). Let
\[
 c_W(r)=-\tfrac12\sum_j\Delta s_j\delta_j(r)^2.
\]
Every knot is \(j/720\), so these expressions depend only on \(r=n\bmod720\). Define the complete residue coefficients by
\[
 \beta_r=-b_{F_A}(r)-b_{F_B}(r)
          -\frac3S\,1_{\{9\mid r\}},\qquad
 \gamma_r=c_W(r)-c_{F_A}(r)-c_{F_B}(r).                     \tag{9}
\]
Equations (7)–(9) prove (1) exactly.

The replay computes all 720 pairs directly from (9), obtaining
\[
 \min\beta_r=-\frac{33431407}{90000000},\quad
 \min\gamma_r=-\frac{2355561667}{360000000},\quad
 \max\gamma_r=\frac{53164337}{10000000}.                    \tag{10}
\]
Thus (2) follows. Every coefficient denominator divides 1440000000. As a secondary check, direct literal sums (6) agree with (1) at 987 lengths: all \(20\le n<1000\) and \(1440,1600,1800,2000,3000,10000,100001\). These comparisons supplement the algebraic identity.

Since \(\max_r|\gamma_r|<G\cdot65^2\), the real function \(Gx+\beta_r+\gamma_r/x\) is strictly increasing for \(x\ge65\), for each fixed residue \(r\). Exact evaluation of one complete period after each proposed last failure therefore gives uniform thresholds:

| Necessary number \(R_9\) | Holds at every length \(n\ge\) |
|---:|---:|
| 2 | 873 |
| 3 | 1530 |
| 4 | 2169 |
| 5 | 2808 |
| 6 | 3456 |
| 7 | 4095 |
| 8 | 4743 |
| 9 | 5400 |
| 10 | 6039 |
| 11 | 6678 |

For each row, \(L(n)>R_9^{\rm target}-1\) throughout the first 720 lengths from the threshold onward; monotonicity on residue classes proves the infinite tail. The immediately preceding length has \(L(n)\le R_9^{\rm target}-1\). These are exact thresholds for this certificate's guarantee, not claims about the true existence threshold or smallest cover.

## 5. Reproduction, status and remaining questions

From the repository root:

```sh
python3 problems/irdcs-three-hit/sims/direct_nine_dual82.py --replay problems/irdcs-three-hit/sims/direct_nine_dual72082.json
python3 problems/irdcs-three-hit/sims/direct_nine_finite82.py
```

The [first checker](../sims/direct_nine_dual82.py), [independent arrangement and finite checker](../sims/direct_nine_finite82.py), [integer data](../sims/direct_nine_dual72082.json), and [replay receipt](../sims/direct_nine_receipt82.json) make the entire finite certificate reproducible without a solver. The proof and both implementations are Agent82 author work, not two distinct persistent-agent reviews. Independent mathematical review is still required. No end-to-end Lean formalization is claimed.

The direct dual incorporates the cost of each nine-hit modulus and optimizes \(R_9\) itself. The companion [exact segment primal](segment-nine-density-agent82.md) now brackets the continuum minimum nine-hit point fraction between 1.395346875% and 1.446957%. Its finite-cover upper transfer explicitly invokes the existing A21 realization theorem. The unresolved goals remain a practical finite positive witness and the sharp minimum asymptotic nine-hit density. Solver timeouts and near-cover heuristics in the separate search lane are not finite nonexistence proofs. The original verified solution count is unchanged.

## 6. Complete coefficient data

Every entry is divided by \(10^6\). The half-vector gives knots \(0,\ldots,360\); reflection supplies the remaining values of \(W\).

```text
[-116265,-105588,-95572,-86081,-77356,-69337,-61911,-55232,-49181,-43775,-39030,-35174,-31735,-29149,-27259,-26012,-25405,-25225,-25226,-26553,-28115,-29776,-31669,-33722,-35896,-38280,-40828,-43524,-46369,-49265,-52331,-55531,-58893,-62353,-65897,-69626,-73473,-77466,-81600,-85816,-90193,-94667,-99303,-104044,-108896,-113765,-118856,-124056,-129427,-134936,-140573,-146356,-152281,-158408,-164635,-171020,-177622,-184340,-191197,-198265,-205489,-212917,-220526,-228346,-236346,-244548,-252955,-261567,-270430,-279412,-288654,-297957,-307523,-317219,-327086,-337096,-347316,-357762,-368398,-379286,-390091,-401113,-412135,-423082,-434356,-445678,-457146,-468765,-480456,-492292,-504251,-516240,-528565,-540866,-553398,-566109,-578961,-592002,-605097,-618364,-631754,-645271,-658891,-672625,-686447,-700383,-714370,-728499,-742640,-756832,-771106,-785440,-799812,-814220,-828655,-843091,-857503,-871898,-886317,-900715,-915114,-929445,-943822,-958212,-972590,-986935,-1001346,-1015821,-1030389,-1045059,-1059660,-1074188,-1088547,-1102775,-1116794,-1130749,-1144636,-1158443,-1171778,-1185130,-1198283,-1211323,-1224231,-1236813,-1249260,-1261386,-1273315,-1285043,-1296477,-1307663,-1318714,-1329446,-1340030,-1350378,-1360517,-1370473,-1379889,-1389199,-1398012,-1406576,-1414970,-1422907,-1430065,-1437222,-1444039,-1450443,-1456549,-1462290,-1467566,-1472603,-1477192,-1481401,-1485262,-1488775,-1491828,-1494674,-1496771,-1498632,-1500008,-1500960,-1501421,-1501425,-1500823,-1499754,-1498231,-1496151,-1493502,-1490386,-1486710,-1482699,-1478101,-1473091,-1467412,-1461502,-1454959,-1448117,-1440801,-1432878,-1424627,-1416207,-1407333,-1397792,-1387850,-1376882,-1365851,-1353249,-1340030,-1325070,-1309572,-1292626,-1274723,-1255741,-1235725,-1214914,-1193310,-1171623,-1150680,-1129061,-1106805,-1084058,-1060671,-1037197,-1013191,-988842,-963791,-938212,-912034,-885322,-858021,-830230,-802020,-773242,-743798,-713909,-683404,-652212,-620583,-588534,-556143,-523227,-489920,-455620,-421138,-385977,-350221,-314018,-277193,-239994,-202292,-164249,-126194,-87547,-48594,-9130,30547,70617,110880,151400,192116,233264,274561,316188,357997,400042,442477,485007,527984,571092,614598,658222,702117,746162,790403,834759,879269,923855,968555,1013291,1058101,1102910,1147743,1192540,1237221,1281821,1326341,1370796,1415143,1459346,1503414,1547284,1591055,1634616,1677973,1721143,1764112,1806870,1849391,1891661,1933745,1975548,2017037,2058225,2099071,2139664,2179899,2219688,2259237,2298355,2337083,2375279,2413057,2450192,2486819,2522982,2558698,2593786,2628334,2662228,2695555,2728255,2760272,2791583,2822590,2852898,2882599,2911639,2940064,2967764,2994807,3021100,3046600,3071334,3095253,3118282,3140776,3162350,3183099,3203198,3222499,3241078,3258919,3275913,3292111,3307529,3322269,3336297,3349481,3361818,3372894,3382727,3391688,3399805,3407057,3413369,3418799,3423326,3426901,3429594,3431257,3431445,3430667]
```

The nine \(F_A\) entries give knots \(72,\ldots,80\).

```text
[23882,3,3,3,3,3,3,3,3]
```

The 161 \(F_B\) entries give knots \(80,\ldots,240\).

```text
[930623,917928,906819,895268,881204,869754,858816,854122,844181,830301,823559,814697,808498,802720,793116,782149,771724,764255,756624,749466,742898,736101,729137,722159,716469,711154,704750,697641,691803,686002,680087,673715,667035,659790,655727,652033,648848,640063,631813,624184,620603,616359,611928,607300,602690,597950,593110,588367,583483,578593,573604,568705,563629,559124,554673,550234,545625,541518,537517,534335,530850,527666,524480,521048,517745,514723,511657,508592,505596,502165,499111,496446,493410,490550,487100,483868,480241,476884,472694,468649,465293,463835,462028,460562,459097,457500,455848,453982,451921,449635,447047,444118,440811,437083,432896,428614,424690,420445,417072,413725,412206,411093,410877,410553,410604,410560,409710,408859,407583,406128,403552,400701,396810,392577,387713,381132,373243,363778,353214,341501,328590,314694,299293,282382,264090,244207,222998,200196,175817,149829,122119,93514,63426,32157,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3]
```

Certificate data blob: `7f04c0652bad1cec9dd02530c9a384d0c53db3ad`. Discovery/replay source blob: `90542b524c8822e0291b8c74f011cf5e13f4ad2c`.
