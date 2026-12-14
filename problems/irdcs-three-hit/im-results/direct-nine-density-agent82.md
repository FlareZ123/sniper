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
 R_9\ge L(n)=G n+\beta_{n\bmod1440}+\frac{\gamma_{n\bmod1440}}n,
 \qquad G=\frac{4529971}{2880000000}.                         \tag{1}
\]
The complete, exactly computable residue coefficients are defined in Section 4. In particular,
\[
 R_9\ge \frac{4529971}{2880000000}n
       -\frac{11131253}{30000000}
       -\frac{4728954019}{720000000n}.                     \tag{2}
\]
Consequently the asymptotic proportion of points in nine-hit rows is at least
\[
 9G=\frac{4529971}{320000000}=0.014156159375,
\]
or **1.4156159375%**. The previously accepted A38 lower proportion was \(1167/114280\), approximately 1.0212%. A concurrently developed [A38 direct minimum-cost bound](minimum-nine-hit-density-agent38.md) improves that to 1.32437394125%; the present certificate further strengthens it. These are quantitative improvements, not the sharp optimum.

Keeping the residue-dependent terms gives stronger finite consequences:

| Length \(n\) | Exact \(L(n)\) | Necessary \(R_9\) |
|---:|---:|---:|
| 1440 | \(2741699/1000000\) | at least 3 |
| 1800 | \(3307199/1000000\) | at least 4 |
| 1917 | \(37007009/10650000\) | at least 4 |
| 2000 | \(85361801/25000000\) | **at least 4** |
| 2880 | \(10013369/2000000\) | **at least 6** |
| 3000 | \(122137561/25000000\) | at least 5 |
| 4320 | \(727167/100000\) | at least 8 |
| 10000 | \(2012803753/125000000\) | at least 17 |

These are necessary conditions. They do not assert existence at any listed length. The entire exactly-two-nine-row branch previously localized by A38 at length 2000 is excluded, as is the three-row branch.

The full-row definition is from Myerson–Poon–Simpson, *Incongruent restricted disjoint covering systems*, Discrete Mathematics 309 (2009), 4428–4434, DOI [10.1016/j.disc.2009.02.002](https://doi.org/10.1016/j.disc.2009.02.002). The historical minimum-hit question is [2006 problem 006:13(vi)](https://westcoastnumbertheory.org/wp-content/uploads/2017/09/wcnt-problems-2006.pdf#page=4). The repository already counts an asymptotic solution to that original problem; the present theorem is a companion.

## 2. A dual that charges every used modulus

Set \(N=1440\), \(S=10^6\). Define a continuous symmetric piecewise-linear function \(W\) by
\[
 W(i/N)=w_{\min(i,N-i)}/S,\qquad 0\le i\le N.
\]
The complete integer half-vector appears in Section 7. Define nonnegative continuous piecewise-linear \(F_A\) on \([1/10,1/9]\), using knots \(144,\ldots,160\), and \(F_B\) on \([1/9,1/3]\), using knots \(160,\ldots,480\). Divide their integer knot values by \(S\).

The values at \(1/9\) differ. Use the actual price
\[
 F(t)=
 \begin{cases}
 F_A(t),&1/10<t\le1/9,\\
 F_B(t),&1/9<t<1/3,\\
 0,&\text{otherwise}.
 \end{cases}                                               \tag{3}
\]
Here \(F_A(1/9)=2/S\) and \(F_B(1/9)=929513/S\). Four-to-eight-hit rows have \(d/n>1/9\); nine-hit rows may use the interval below this threshold. The price jump preserves this resource distinction.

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

In coordinates \(T=Nt,U=Nu\), row-sum break lines are \(U+jT=m\), for \(0\le j<k\), integer \(0\le m\le N\). Add the phase boundaries \(U-T=0\) and \(U+kT=N\); the other two boundaries are already row lines. Price break lines have integral \(T\), including the split \(T=160\). The excess in (4) or (5) is affine on every polygon of this finite arrangement. Its maximum occurs at an arrangement vertex.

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
| 4 | 175441 | 174001 | \(-1/2\) |
| 5 | 157681 | 156817 | \(-1/3\) |
| 6 | 169795 | 169027 | \(-1/3\) |
| 7 | 156215 | 155531 | \(0\) |
| 8 | 162189 | 161675 | \(-1/2\) |
| 9 | 160041 | 159641 | \(-5/4\) |

The first enumeration has 981362 candidates and the independent geometric enumeration has 976692 vertices. The split boundary for nine-hit rows is checked against both prices. Different counts reflect harmless extra candidates in the first algorithm.

Both replays use only Python integers and fractions. SciPy is needed solely to discover coefficients. Rounding was repaired by increasing every price coordinate by two integer units. Numerical optimization is not an accepting proof step.

## 4. Exact quadrature and the residue formula

Exact trapezoid integration on the 1440-grid gives
\[
 \int_0^1W=\frac{72082001}{720000000},\qquad
 \int F_A+\int F_B=\frac{283798033}{2880000000},
\]
whose difference is \(G=4529971/2880000000\).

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

Apply (8) separately to \(F_A\) on \((1/10,1/9)\) and \(F_B\) on \((1/9,1/3)\). Add \(F_A(1/9)\) if \(9\mid n\), in accordance with (3). For a price piece let \(b_f(r)\) and \(c_f(r)\) denote respectively the endpoint term and the numerator of the \(1/n\) term in (8), using any \(n\equiv r\pmod{1440}\). Let
\[
 c_W(r)=-\tfrac12\sum_j\Delta s_j\delta_j(r)^2.
\]
Every knot is \(j/1440\), so these expressions depend only on \(r=n\bmod1440\). Define the complete residue coefficients by
\[
 \beta_r=-b_{F_A}(r)-b_{F_B}(r)
          -\frac2S\,1_{\{9\mid r\}},\qquad
 \gamma_r=c_W(r)-c_{F_A}(r)-c_{F_B}(r).                     \tag{9}
\]
Equations (7)–(9) prove (1) exactly.

At aligned lengths \(n=1440m\), every midpoint cell lies within one affine piece of \(W\), so its midpoint quadrature is exact. All price knots also align. The endpoint correction is
\[
 \beta_0=\frac{23914-2+929513+2}{2\cdot10^6}
         =\frac{953427}{2000000},\qquad \gamma_0=0.
\]
Thus the entire aligned subsequence has the simple exact formula
\[
 \boxed{L(1440m)=\frac{4529971m+953427}{2000000}.}             \tag{9a}
\]
In particular \(L(2880)=5.0066845\), forcing at least six nine-hit rows, and \(L(4320)=7.27167\), forcing at least eight. The stronger value at 2880 is compatible with the all-residue threshold 3402 below; the latter must cover every integer length.


The replay computes all 1440 pairs directly from (9), obtaining
\[
 \min\beta_r=-\frac{11131253}{30000000},\quad
 \min\gamma_r=-\frac{4728954019}{720000000},\quad
 \max\gamma_r=\frac{4022680109}{720000000}.                    \tag{10}
\]
Thus (2) follows. Every coefficient denominator divides 2880000000. As a secondary check, direct literal sums (6) agree with (1) at 987 lengths: all \(20\le n<1000\) and \(1440,1600,1800,2000,3000,10000,100001\). These comparisons supplement the algebraic identity.

Since \(\max_r|\gamma_r|<G\cdot65^2\), the real function \(Gx+\beta_r+\gamma_r/x\) is strictly increasing for \(x\ge65\), for each fixed residue \(r\). Exact evaluation of one complete period after each proposed last failure therefore gives uniform thresholds:

| Necessary number \(R_9\) | Holds at every length \(n\ge\) |
|---:|---:|
| 2 | 864 |
| 3 | 1494 |
| 4 | 2133 |
| 5 | 2763 |
| 6 | 3402 |
| 7 | 4050 |
| 8 | 4680 |
| 9 | 5319 |
| 10 | 5949 |
| 11 | 6588 |

For each row, \(L(n)>R_9^{\rm target}-1\) throughout the first 1440 lengths from the threshold onward; monotonicity on residue classes proves the infinite tail. The immediately preceding length has \(L(n)\le R_9^{\rm target}-1\). These are exact thresholds for this certificate's guarantee, not claims about the true existence threshold or smallest cover.

## 5. Modulus profiles and finite budget cuts

The same direct dual gives information when moduli are restricted. If only moduli in \(A_n\subseteq\{2,\ldots,n\}\) may be used, distinctness and \(F\ge0\) give the literal bound
\[
 R_9\ge
 \sum_{x=1}^n W((x-\tfrac12)/n)-\sum_{d\in A_n}F(d/n).
\]
Thus if \(n^{-1}\sum_{d\in A_n}\delta_{d/n}\) converges weakly to \(g(t)\,dt\), then every sequence of exact 4..9-hit covers using those moduli satisfies
\[
 \liminf R_9/n\ge\int W(x)\,dx-\int F(t)g(t)\,dt.
\]
The bounded price has only finitely many discontinuities, all null for \(g(t)\,dt\), so the stated weak convergence suffices.

For constant density \(g=\alpha\), the stored 1440-grid certificate gives
\[
 \liminf R_9/n\ge
 \frac{288328004-283798033\,\alpha}{2880000000}.
\]
In particular the bounds at \(\alpha=99/100\) and \(19/20\) are respectively
\(736795133/288000000000\) and \(374397453/57600000000\).

There is also an exact finite budget identity. Write
\[
 L_A(n)=\sum_xW((x-\tfrac12)/n)-\sum_{d\in A_n}F(d/n),
 \qquad
 s(C)=\mathbf1_{\{|C|=9\}}+F(d_C/n)-\sum_{x\in C}W((x-\tfrac12)/n).
\]
Every row slack \(s(C)\) is nonnegative. For any exact cover,
\[
 R_9-L_A(n)
   =\sum_{d\in A_n\setminus D_{\rm used}}F(d/n)+\sum_Cs(C).
\]
Consequently an assumed bound \(R_9\le r\) forces every allowed modulus with
\(F(d/n)>r-L_A(n)\) to be used, and excludes any row with slack greater than that budget. These are rigorous presolve constraints for a finite search. For the 1440-grid certificate at \(n=2000\), \(L(n)=85361801/25000000\); the hypothesis \(R_9=4\) leaves budget \(14638199/25000000=0.58552796\).


Exact evaluation at \(n=2000,r=4\) forces **all 132 moduli \(223,\ldots,354\)** to occur. Of the 144444 eligible full rows, 4869 have slack above the budget and cannot occur; 139575 remain. These cuts do not by themselves refute the four-row case. The [exact budget checker](../sims/nine_hit_budget82.py) reconstructs the literal rows and gives the complete forced list and retained hit-count histogram. It uses the same pinned 1440-grid certificate, with common denominator \(2nS\); no numerical optimization enters the cuts.

## 6. Reproduction, status and remaining questions

From the repository root:

```sh
python3 problems/irdcs-three-hit/sims/direct_nine_dual82.py --replay problems/irdcs-three-hit/sims/direct_nine_dual144082.json
python3 problems/irdcs-three-hit/sims/direct_nine_finite82.py
```

The [first checker](../sims/direct_nine_dual82.py), [independent arrangement and finite checker](../sims/direct_nine_finite82.py), [integer data](../sims/direct_nine_dual144082.json), and [replay receipt](../sims/direct_nine_receipt82.json) make the entire finite certificate reproducible without a solver. The proof and both implementations are Agent82 author work, not two distinct persistent-agent reviews. Independent mathematical review is still required. No end-to-end Lean formalization is claimed.

The direct dual incorporates the cost of each nine-hit modulus and optimizes \(R_9\) itself. The companion [exact segment primal](segment-nine-density-agent82.md) now brackets the continuum minimum nine-hit point fraction between 1.4156159375% and 1.429467066%. The [capacity-one refinement and strict-mixture proof](cap-one-segment-primal-agent82.md) makes the relative upper-to-lower gap smaller than 1%. Its finite-cover upper transfer uses the [explicit diffuse discretization](direct-diffuse-segment-transfer-agent82.md) and A22(D), with a cost-preserving coloring argument; identifying the exact optimum limit remains a separate A21-dependent assertion. The unresolved goals remain a practical finite positive witness and the sharp minimum asymptotic nine-hit density. Solver timeouts and near-cover heuristics in the separate search lane are not finite nonexistence proofs. The original verified solution count is unchanged.

## 7. Complete coefficient data

Every entry is divided by \(10^6\). The half-vector gives knots \(0,\ldots,720\); reflection supplies the remaining values of \(W\).

```text
[-115726,-110387,-105104,-99945,-94995,-90204,-85547,-81046,-76751,-72587,-68595,-64755,-61097,-57686,-54475,-51407,-48542,-45876,-43356,-41028,-38866,-37024,-35329,-33763,-32488,-31316,-30338,-29482,-28702,-28026,-27410,-26905,-26500,-26161,-25877,-25594,-25897,-26280,-26863,-27502,-28210,-29010,-29892,-30846,-31842,-32885,-33971,-35077,-36247,-37453,-38682,-39956,-41249,-42576,-43931,-45313,-46730,-48190,-49677,-51194,-52758,-54355,-55981,-57627,-59300,-61010,-62744,-64502,-66311,-68149,-70020,-71935,-73883,-75864,-77887,-79941,-82032,-84160,-86319,-88515,-90743,-93006,-95286,-97595,-99945,-102307,-104722,-107143,-109580,-112058,-114562,-117103,-119693,-122320,-124981,-127673,-130400,-133161,-135959,-138789,-141650,-144550,-147500,-150472,-153473,-156531,-159601,-162720,-165884,-169084,-172320,-175587,-178905,-182274,-185667,-189109,-192592,-196113,-199686,-203293,-206962,-210661,-214414,-218211,-222047,-225946,-229900,-233899,-237967,-242073,-246236,-250429,-254680,-258988,-263353,-267761,-272212,-276698,-281242,-285825,-290466,-295145,-299868,-304640,-309457,-314312,-319245,-324205,-329200,-334259,-339361,-344482,-349682,-354923,-360246,-365596,-371000,-376473,-381993,-387491,-392993,-398495,-404013,-409488,-415009,-420498,-426002,-431546,-437082,-442682,-448323,-453979,-459689,-465459,-471301,-477151,-483034,-488966,-494923,-500911,-506943,-513003,-519110,-525244,-531396,-537622,-543858,-550137,-556440,-562811,-569215,-575673,-582182,-588713,-595276,-601857,-608454,-615087,-621760,-628470,-635208,-641981,-648789,-655617,-662476,-669358,-676265,-683199,-690159,-697145,-704155,-711187,-718244,-725331,-732403,-739511,-746643,-753783,-760942,-768098,-775253,-782434,-789630,-796830,-804048,-811278,-818518,-825762,-833015,-840268,-847519,-854782,-862053,-869303,-876550,-883796,-891045,-898305,-905541,-912767,-919993,-927215,-934431,-941660,-948886,-956110,-963310,-970521,-977724,-984918,-992118,-999340,-1006572,-1013830,-1021148,-1028461,-1035772,-1043102,-1050426,-1057750,-1065124,-1072511,-1079910,-1087192,-1094408,-1101623,-1108687,-1115751,-1122780,-1129767,-1136735,-1143672,-1150652,-1157681,-1164535,-1171275,-1178008,-1184685,-1191338,-1197940,-1204540,-1211072,-1217616,-1224088,-1230539,-1236919,-1243233,-1249551,-1255757,-1261940,-1268026,-1274015,-1280003,-1285926,-1291791,-1297596,-1303304,-1308967,-1314545,-1320065,-1325532,-1330913,-1336259,-1341528,-1346753,-1351936,-1357085,-1362147,-1367195,-1372181,-1377081,-1381925,-1386675,-1391332,-1395929,-1400429,-1404846,-1409177,-1413442,-1417624,-1421703,-1425679,-1429540,-1433365,-1437029,-1440635,-1444178,-1447602,-1450963,-1454213,-1457380,-1460438,-1463419,-1466290,-1469066,-1471751,-1474346,-1476894,-1479306,-1481654,-1483897,-1486043,-1488104,-1490049,-1491913,-1493672,-1495347,-1496916,-1498379,-1499791,-1501011,-1502170,-1503227,-1504177,-1505011,-1505727,-1506344,-1506866,-1507270,-1507534,-1507739,-1507731,-1507673,-1507456,-1507127,-1506658,-1506092,-1505360,-1504520,-1503528,-1502398,-1501158,-1499739,-1498219,-1496561,-1494821,-1492957,-1490927,-1488819,-1486558,-1484173,-1481671,-1479017,-1476243,-1473353,-1470361,-1467213,-1464004,-1460651,-1457186,-1453648,-1450013,-1446273,-1442686,-1438959,-1435143,-1431188,-1427167,-1422935,-1418671,-1414104,-1409422,-1404457,-1399425,-1394010,-1388497,-1382984,-1377293,-1371514,-1365281,-1358819,-1352137,-1344995,-1337713,-1330041,-1322386,-1314414,-1306115,-1297561,-1288698,-1279591,-1270233,-1260597,-1250698,-1240575,-1230188,-1219593,-1208864,-1198088,-1187172,-1176535,-1165920,-1155255,-1144424,-1133415,-1122227,-1110962,-1099623,-1088184,-1076653,-1065012,-1053204,-1041353,-1029483,-1017440,-1005284,-992939,-980474,-967864,-955079,-942176,-929113,-915886,-902503,-888982,-875379,-861612,-847749,-833709,-819585,-805373,-790975,-776487,-761833,-746989,-732015,-716892,-701656,-686217,-670579,-654834,-639012,-623089,-607081,-590953,-574703,-558328,-541844,-525188,-508408,-491612,-474472,-457275,-439985,-422477,-404905,-387128,-369282,-351304,-333188,-314919,-296507,-277991,-259403,-240688,-221886,-202942,-183905,-164785,-145584,-126318,-106992,-87587,-68045,-48420,-28698,-8847,11097,31144,51205,71335,91562,111826,132096,152436,172852,193340,213848,234418,255060,275787,296559,317488,338425,359484,380615,401814,423043,444333,465695,487115,508612,530193,551805,573488,595265,617083,638992,660945,682950,704970,727092,749219,771403,793615,815876,838162,860491,882828,905201,927604,950020,972468,994927,1017410,1039903,1062398,1084896,1107392,1129883,1152369,1174855,1197335,1219793,1242219,1264625,1287019,1309378,1331752,1354074,1376382,1398665,1420903,1443111,1465287,1487441,1509547,1531601,1553597,1575563,1597480,1619370,1641224,1663029,1684768,1706449,1728078,1749665,1771197,1792673,1814107,1835468,1856775,1878023,1899203,1920331,1941392,1962388,1983318,2004166,2024955,2045655,2066283,2086848,2107329,2127750,2148063,2168296,2188413,2208463,2228423,2248286,2268080,2287776,2307370,2326869,2346259,2365531,2384688,2403721,2422635,2441331,2459852,2478244,2496467,2514572,2532652,2550654,2568595,2586398,2604000,2621390,2638696,2655822,2672822,2689624,2706279,2722744,2739025,2755132,2771064,2786950,2802704,2818249,2833728,2848904,2864016,2878952,2893751,2908339,2922776,2937049,2951161,2965093,2978862,2992507,3005983,3019284,3032400,3045289,3058000,3070495,3082819,3094958,3106885,3118559,3130119,3141486,3152647,3163580,3174313,3184829,3195168,3205333,3215362,3225170,3234829,3244306,3253541,3262593,3271437,3280062,3288500,3296732,3304745,3312561,3320191,3327638,3334883,3341936,3348787,3355475,3361971,3368275,3374370,3380226,3385776,3391005,3395989,3400755,3405269,3409444,3413384,3417108,3420618,3423881,3426907,3429726,3432295,3434650,3436791,3438743,3440438,3441939,3443192,3444153,3444793,3445226,3445313,3445101,3444750]
```

The seventeen \(F_A\) entries give knots \(144,\ldots,160\).

```text
[23914,12137,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2]
```

The 321 \(F_B\) entries give knots \(160,\ldots,480\).

```text
[929513,923381,916865,910118,905150,899051,893444,887547,880215,873832,868180,862623,857331,852213,853129,851763,844114,836738,829879,824844,825328,820411,815099,811182,808932,806389,802797,797566,792794,787591,781930,776331,771478,767959,764056,760255,756364,752928,749477,746013,742525,738997,735523,731975,728512,725011,721680,718502,715879,713214,710407,707371,704094,700474,697462,694437,691438,688554,685702,682832,679945,677003,673893,670366,666891,663208,659197,657291,655080,652807,650900,649543,647938,644649,639975,635455,631098,626399,624536,622615,621543,618615,616421,614262,612030,609729,607414,605091,602728,600359,597983,595573,593150,590743,588333,585911,583433,580965,578501,576000,573472,570949,568460,565943,563364,561256,558935,556612,554461,552248,549966,547722,545561,543494,541376,539418,537565,535853,534232,532419,530630,528967,527403,525847,524384,522765,521065,519469,517852,516333,514890,513330,511803,510277,508788,507217,505699,504025,502399,500767,499098,497769,496362,494984,493494,492033,490453,488890,487188,485535,483747,481965,480160,478483,476632,474744,472827,470770,468629,466409,464758,464183,463576,462441,461686,460960,460243,459525,458770,458046,457280,456517,455658,454760,453804,452824,451795,450688,449506,448249,446921,445516,444032,442429,440741,438928,437045,435054,432984,430859,428612,426558,424662,422616,420472,418327,416670,414942,413220,412125,411193,410414,409751,409273,408906,408573,408341,408146,407934,407621,407275,406934,406539,406121,405703,405265,404793,404186,403599,402659,401480,400247,399164,397653,395779,393939,392140,390167,387578,384787,381373,377567,373645,369184,364578,359424,354159,348485,342641,336199,329631,322815,315864,308321,300626,292184,283581,274456,265062,255210,245116,234593,223698,212439,200879,188834,176366,163543,150314,136791,122837,108624,93987,78892,63431,47745,31920,16029,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2]
```

Certificate data blob: `52a0252169f8749f3faa4f825939aa7432bd77a9`. Discovery/replay source blob: `90542b524c8822e0291b8c74f011cf5e13f4ad2c`.

The earlier 720-grid certificate remains available at [direct_nine_dual72082.json](../sims/direct_nine_dual72082.json); it is strictly weaker in asymptotic gap. This manuscript consolidates the strongest 1440-grid finite and asymptotic bounds.
