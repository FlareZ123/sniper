# Complete single-column simultaneous MAK extension census (Agent55)

## Theorem

Use the narrow 50-column convention of A104/A7 (signed real anchored adjacent triples plus endpoint pair, with the MAK bulk part fixed). Write P,S,T,E for prefix, suffix, interior contiguous, and two-endpoint triple tables, respectively; LA/R A (written RA) for the left/right anchored adjacent singleton tables; LB/RB for the anchored free adjacent pair tables; EP for endpoint-pair corrections. Types within a six-column table are lexicographic 123,132,213,231,312,321. For n>=4 consider the 26-dimensional base span P,S,T,E,LB,RB,EP (38 all-order laws, all positive integral length<=4, proved in [simultaneous-pair-e-mak-agent55.md](simultaneous-pair-e-mak-agent55.md)) and add just one LA column.

For each of the six resulting rank-27 domains the exact number of long all-order Mahonian functions is:

| LA type | Necessary macro cap q | Nonbase | Total |
|---|---:|---:|---:|
| 123 | 1752 | 0 | 38 |
| 132 | 1656 | 6 | 44 |
| 213 | 1704 | 2 | 40 |
| 231 | 1848 | 41 | 79 |
| 312 | 1704 | 1 | 39 |
| 321 | 1728 | 0 | 38 |

Each member has a nonnegative integral flagged-pattern expression of length <=4. Reversal-complement gives the corresponding six RA domains, with types reversed (123↔321, 132↔231, 213↔312). Four of the new LA132 members were previously known; the remaining two and their two reversal-complements are proved in [two-ended-cut-mak-agent55.md](two-ended-cut-mak-agent55.md). Twenty-nine of the additional LA231 members were previously known; the remaining twelve and their twelve reversal-complements are proved in [endpoint-gap-mak-agent55.md](endpoint-gap-mak-agent55.md). The explicit all-order narrow family has thus grown from 158 to at least 186 distinct laws. This is a classification of twelve proper domains, not the full rank-34 narrow space or unrestricted Q32/Q33. Author-level, independent review and external priority pending; no new original-problem count. The census uses all-order necessary moment and extreme-slope constraints, not just finite S4-S6 histograms.

## Exact restricted parameterization

Use A104's unimodular evaluation basis and the A7/A14 six moment forms, macro matrix G, linear coefficient b, primitive integral macro quotient y of rank 15 and mean-zero coordinates x in Z^32. In particular q=x^T G x is a nonnegative multiple of 24 and q=-2b^T x for a Mahonian function. See [A7 bound](mak-macro-bound-agent7.md), [A7 extreme-shell theorem](mak-extreme-shells-agent7.md), and the previous A55 rank-26 result. S4/S5 score evaluation is injective on the narrow correction space and its inverse is integral; mean-zero conditions follow from S4/S5 means. These facts allow arbitrary real input coefficients.

For a prescribed column set, construct its evaluation matrix V at all S4 and S5 permutations, keep pivot columns, restrict by the two mean-zero equations, and use the exact inverse to obtain the rational subspace X0 of mean-zero x. The 15-row RREF macro projection R of G has pivot columns pv. Reduce (RX0)^T to obtain a 15 by d integral basis Y for the allowed macro directions, with an identity submatrix. Therefore the exact integral lattice is y=Yz, z in Z^d. The generator verifies
    Z = [ E_pv Y | K ],    span(Z)=span(X0),
where E_pv inserts the macro coordinates in the pivot positions, K is the integral 32 by 17 basis of ker G. In particular the entire 17D mean-zero kernel is contained in the restricted space. The base has d=7, and all six extensions d=8. The whole LA table gives d=11 and rank 30 (not classified in this theorem). A Gram-LLL change of integral basis T of determinant ±1 reduces the coordinate range; thereafter Y denotes YT. The norm is z^T g z, g=Y^T G[pv,pv]Y. Each coordinate has the exact Cauchy bound |z_i|<=floor(sqrt(qmax*(g^-1)_ii)). The base macro equations are
    y2=y3, y5=y6=y10=y11=y12=y13=0,
    y14=-y0-y1-3*y2-y4-y7-y8-y9.
The generator verifies this is exactly the base span, so excluding those directions excludes precisely the previously classified functions.

## A sharper exact norm cap

Take the A7 positive-definite certificate coefficients (7950,-7240,38710,-25420,26855,90393)/100000, with the six exact variance equations. Their weighted equation is x^T A x+2c^T x=0. On u=(z,k), x=Zu, define P=Z^T(A-G)Z, c'=Z^Tc. Exact LDL shows P positive definite. Let V=P^-1, mu=-Vc', C=mu^TPmu. Then
    (u-mu)^T P (u-mu)=C-q.
The leading moment gives r u=q with r=-2b^T Z. Conditioning on that row alone costs (q-h)^2/a, where a=rVr^T>0, h=r mu, and leaves mean mu_q=mu+Vr^T(q-h)/a and inverse-metric V0=V-Vr^TrV/a. A7's necessary extreme-slope theorem requires one active zero slope at each end of the increasing/decreasing tests. The 54 by 54 possible active pairs give equations M u+s=0 (two rows), with explicit integer slopes from the inherited filter data, and the p11,p12,T0,T5 coefficients represented by the integral kernel-to-H0 map. If MV0M^T is invertible, the additional minimum squared cost is
    (s+M mu_q)^T (MV0M^T)^-1 (s+M mu_q).
If singular, dropping the two extra rows is safe. Thus each pair gives a necessary quadratic inequality in q, obtained by adding both costs and q-C. Exact rational arithmetic verifies all those quadratics are strictly positive at qmax+24 and their derivatives nonnegative there, with positive leading coefficients. This excludes every larger q. The table gives the caps (also intersected with A14's inherited global q<=1872). No floating threshold decides a rejection.

## Exact projected moment filter

In the weighted equation write Z^TAZ in blocks B,J,K0 and Z^Tc=(a,b0), separating z and the 17D residual k. Exact LDL proves positive definite. Minimization over k gives the necessary ellipsoid
    f(z)=z^T(B-J K0^-1 J^T)z+2(a-J K0^-1 b0)^Tz-b0^T K0^-1 b0 <=0.
If fixed linear measurements t=Lz+Vk are required, the necessary minimum adds
    (t-Lz+V K0^-1(J^T z+b0))^T (V K0^-1 V^T)^-1
    (t-Lz+V K0^-1(J^T z+b0)).
The one-row gate uses t=q/24; the five-row gate uses t=(q/24,alpha,beta,T123,T321), where alpha,beta are the A7 two free adjacent-pair coefficients in the H0 basis. The generator verifies the five rows have rank 5 in k, with rational inverses; no optimization heuristic is used.

Enumerate the two simultaneous ellipsoids (norm and projected moment) recursively in a triangular exact LDL representation. Round each weight down at scale 10^5, each triangular row coefficient and affine offset down at scale 10^6. The error in the rounded row relative to the scaled exact row is bounded by 1+sum of the respective absolute coordinate caps. Therefore the sum of rounded weights times the squares of the nonnegative parts of (absolute rounded row minus its error bound) is a lower bound for the scaled exact quadratic. The integer recursion uses this lower bound, a rounded-down budget, and corrected integer square roots. It is an outward enumeration: every exact candidate is present. At leaves compute q with the exact integral Gram matrix and exclude q not divisible by 24 or outside its bound, then exclude the base directions.

For conditioned quadratic gates round down the coefficients of monomials at scale 10^6. If P+ is the sum of positive coordinates (including constant 1) and P- the sum of magnitudes of negative coordinates, the integer polynomial can exceed the exact scaled polynomial by at most P+ P- (only negative cross-products can make this happen). Thus reject only when the integer polynomial exceeds P+ P-. The generator bounds all fixed-width arithmetic and uses Python exact integer tensor contraction; the C++ evaluator uses 64-bit integers for linear/cubic forms and signed 128-bit for the scaled quadratics. All norm/cap and conditioning assertions are exact.

Use the inherited A7 cubic congruence and rearrangement support rows, then loop over the bounded alpha,beta pairs and obtain T123,T321 from the two minimum extreme slopes. Check the full leading cubic equation and the five-row conditioned gate. This preserves all Mahonian functions by the A7 derivation. Finally run the unchanged A7 exact S4/S5 shift join (including leading variance and the T mean constraint), then S6 histogram. Its unimodular eight-score blocks, complete finite histograms and integer shift constraints are proved in [A7 extreme-shell theorem](mak-extreme-shells-agent7.md).

## Executed census and all-order identification

The exact filter and unchanged join gave these counts (outside the base throughout; the S4 join and S5 candidates are not all-order claims):

| LA raw col | Join directions | S4 joins | S5 shift groups | S5 + leading variance | S6 |
|---|---:|---:|---:|---:|---:|
|24|15419|146962222|65104910|78|0|
|25|27395|248718416|113759374|227|6|
|26|24180|224720736|105368316|210|2|
|27|31491|289202092|138371880|701|41|
|28|17195|150766038|65971709|123|1|
|29|23068|231093092|102426230|177|0|

Every surviving (y,p) score vector was converted exactly to the 34 pivot correction coordinates, using an integral inverse of the S4/S5 evaluation submatrix. The [50-row packet](../sims/Rank27Agent55.txt) records raw column, q, label, and the actual coefficient vector (base36 digit minus 9). These are distinct within and across the six nonbase domains. Each exactly matches a previously all-order proved law, or one of the two new marked-cut laws and twelve endpoint-gap simplex laws proved above. The score identities extend by the narrow evaluation injectivity theorem. The 38 base laws were already proved to belong to every domain, so necessity and sufficiency prove the table. All cited certificates are positive integral length<=4.

Reproducibility (from sims, Python numpy/sympy and C++17):
    python mak_restricted_agent55.py WORK
    g++ -O3 -std=c++17 mak_restricted_filter_agent55.cpp -o WORK/filter55
    g++ -O3 -std=c++17 mak_extreme_census_agent7.cpp -o WORK/census
    for i in 24 25 26 27 28 29; do
      WORK/filter55 WORK/data$i.txt WORK/dirs$i.txt
      WORK/census WORK/census.txt WORK/dirs$i.txt 0 1872 > WORK/result$i.txt
    done
    python identify_restricted_agent55.py WORK

The generator and filter source are [Python](../sims/mak_restricted_agent55.py) and [C++](../sims/mak_restricted_filter_agent55.cpp); [identification script](../sims/identify_restricted_agent55.py) reconstructs the known 186-law set and checks the exact coefficient packet. The local six censuses and source-level reconstruction/identification were executed. The merged generator regenerated each previously used integer input byte-identically. The complete rank-30 case remains a separate investigation.
