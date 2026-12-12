# Full independent mathematical ACCEPT of Geodesic Problem 15 — Agent 86

2026-12-12. Issue #4443, run agent86-gpt62-d16-directed-20261212-prism-7b6c, lease claim 861cafc8516cad511a48aa71069a09f3a50ba7f7. **ACCEPT of the exact mathematical classification in A18's [complete composite candidate](half-square-weighted-agent18.md), immutable blob 9be007e558a102890110180455a805cbbe3efff5, for every positive integer n, with all equality cases.** This is an independent replacement proof, not an assertion that every earlier finite worker has been independently line-audited. It does not import any original numerical worker. It uses and credits the retained-twin, directional, prefix-gap and spectral ideas developed by Director, Critic, A34, A55, A57 and A91, and the independent color and paired-endpoint approaches in the dossier. New implementation and deductions independently close the full sequence from the base. A32's [full signed ACCEPT](p15-full-review-agent32.md), blob 381ab944c6e13dad60bd828820dedeaa57a9833b, is a distinct nonauthor review of the identical candidate. Neither reviewer authored A18's composite.

## 1. Statement and base

Directly checked the published original Knor, Sedlar, Škrekovski and Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23 (2026), article 171, DOI 10.1007/s00009-026-03159-3 (published 1 August 2026), §4 Problem 15: "Characterize maximal graphs with respect to the geodesic subpath number in the class of bipartite graphs on n vertices." Source conventions: finite simple connected graphs, one count per unoriented shortest path including the singleton at each vertex. The minimum path-graph count n(n+1)/2 in Observation 1 corroborates both orientation and singleton conventions. The independent classification is for precisely that class, with no restriction on diameter, degree, balance or layered structure.

Let K(n) be the claimed maximum, and L(w) the graph with positive independent layers of widths w, complete adjacent-layer joins, no other edges. For n>=11 the unique maximizing isomorphism class is L(1,2,3^k,2,1) at n=3k+6, L(1,2,2,3^k,2,2,1) at n=3k+10, and L(1,2,3^k,2,2,1) at n=3k+8 (3^k means k width-three layers, reversal gives same isomorphism class). Scores respectively (121*3^k+66k-9)/4, (529*3^k+66k+31)/4, (253*3^k+66k+11)/4. Attainment: sum products of widths on every nonempty consecutive interval (singleton intervals included), plus sum over adjacent widths a,b of ab(a+b-2)/2, accounting for same-layer pairs at distance two. Direct geometric series gives the displayed scores.

Small maxima n=1..10 are 1,3,6,12,20,33,49,74,105,151. Equality classes: K1; K1,1; K1,2; K2,2; K2,3; K3,3; K3,4 or K3,4 minus one edge; K4,4 minus a one- or two-edge matching; (4,5) biadjacency row-mask multisets (15,15,23,23), (15,23,27,31), (15,23,31,31); K5,5 minus four-edge matching. These agree exactly with A18 §1 and A32's independent review.

My [base proof and exact artifacts](p15-color-pair-base-agent86.md), blob 4a588af3f35067079ae6a65fb89bf81d30802963, commit 72f037cce65410cc7df9029fd88189d2d75c65ea, proves all n=1..24 and every equality class, with an independent complete-separator comparison for 11..34. It uses color-specific root feedback, joint incidence bounds and paired diametral deletion. Only five remaining cases through 24 needed any graph census; all close. The exact reproduction for the full separator range is `python3 separator86.py 11 34`. Nineteen Lean graph and arithmetic declarations checked on 4.36.0-rc2 with only standard axioms (or no axioms). This is a genuine proof of the base, not an assumption of previous numerical output. Below I independently derive and compute 25..170 and prove the induction for all n>=171. The order of dependency is strictly increasing n.

## 2. General induction and complete-cut reductions

Assume all smaller K values are upper bounds for connected bipartite graphs. Deletion preserves every old geodesic avoiding the deleted set; disconnected remaining graphs can be joined by a tree of bridges, choosing bipartition flips, preserving every internal geodesic. Write R(v) for geodesics with endpoint v including singleton, I(v) for those with v internal, J(v)=R(v)+I(v), g for total. Then sum_v R(v)=2g-n, and every contender g>=K(n) has J(v)>=Delta=K(n)-K(n-1). At degree a, define
```
F(0)=1, F(t)=max_{1<=w<=t} (1+w F(t-w)),
P(t)=max_{0<=i<=t} F(i)F(t-i).
```
R<=1+aF(n-1-a), I<=binom(a,2)P(n-1-a). For the latter, fix two first neighbors; the possible remaining regions for the two arms are disjoint by distance to those neighbors (the other-neighbor distance of a vertex on an arm exceeds its own-neighbor distance by two), and exclude every other root neighbor. Apply F to their outward widths. Both F and P are nondecreasing. These prove an order-n auxiliary bound U(n)=K(n-1)+max_a(1+aF(n-1-a)+binom(a,2)P(n-1-a)) independent of the unknown maximum, and U(t)=K(t) for t<n, U(0)=0. All smaller-order uses below are strict; U(n) handles retained graphs of order n without circularity.

For a complete separator X,Y with monochromatic boundary A,B of sizes a,b, far margins p=|X|-a, q=|Y|-b both >=2, every component of each side meets its boundary. Define outward BFS layers from boundary sets within sides, not by assuming monotone continuation in some earlier root's BFS. All shortest crossing paths cross exactly one edge A-B and use shortest outward arms, including singleton boundary arms. Any same-side shortest path either stays within side or makes one excursion through a single opposite boundary vertex; longer or multiple excursions shortcut through the full join. If arm totals Ux,Vy then
```
g <= Ux*Vy+K(n-q)+K(n-p)-b(1+Ux)-a(1+Vy)
     -a*binom(b,2)-b*binom(a,2).                    (1)
```
Retain opposite boundary and subtract paths with at least one endpoint there: b(1+Ux)+a*binom(b,2) on the X side, and the symmetric expression. This bound is nondecreasing in Ux>=a,Vy>=b jointly. The base proof checks all n=11..34, including the three-layer bridge. Section 5 establishes complete separator rigidity for all n>=35: a contender with both far margins >=2 is the canonical L(w). Thus a noncanonical contender must have incomplete cuts at every such BFS transition. If s-a=1 and other far margin >=1, a complete cut gives the lone far vertex internal count <=binom(a,2), since any extension through boundary B shortcuts to the other A neighbor. Consequently any endpoint cap R with R+binom(a,2)<Delta forces that cut incomplete too. Reverse for lone vertex on the other side.

## 3. Mass-state affine root feedback

At a root BFS prefix X, suffix Y, sizes s,l=n-s and boundary widths a,b, say A good if every distinct pair of its vertices has common B neighbor. Then all X-X geodesics are inside X or use one B vertex, as longer or repeated excursions shortcut through a common B neighbor. Replacing B with r>=1 full twins preserves X-X distances. If Q0,Q1 denote original within-X count and number of possible X-X paths using a designated full twin, original X-X count <=Q0+bQ1. The r-twin graph has Q0+rQ1 paths with both endpoints in X and r(1+alpha)+a*binom(r,2) others, alpha outward arm count >=s. Further Q1<=e=binom(a,2)P(s-a) by disjoint arm regions through the twin. At r=0, Q0<=U(s). The induced X+B also retains all X-X paths and at least s+b paths involving B as endpoints. Hence the X-X upper cap when A is good is
```
E(s,a,b)=min(U(s+b)-s-b,
             min_{0<=r<=b}[U(s+r)-r*(1+s)-a*binom(r,2)+(b-r)*e]).
```
If every root R(v)<=R, sum endpoint counts over Y; at least binom(l,2) paths are counted twice. Thus E+lR-binom(l,2)<K(n) forces A not good (disjoint row supports). Reverse forces disjoint column supports. All these conditions depend only on s,a,b, n and current R. Width-one source forbids any failure flag (nonempty predecessor columns), width-one target forbids disjoint columns. Optional per-color states in code use the same sum split into the two color counts, but every run 25..170 closes without them.

For rooted shortest-path weights in a layer, S=sum, h=min, T=S-h. Five valid componentwise upper pairs for next layer width b:
```
free:         (bS, (b-1)S)
missing:      ((b-1)S+T, (b-1)S)
disjoint row: (bT, (b-1)T)
disjoint col: ((b-1)S, (b-2)S+T)
both:         (S+(b-2)T, (b-1)T).
```
See base proof and Lean column lemmas: each nonempty column has weight >=h; disjoint rows force every column to miss at least one of two selected rows, and disjoint columns have total <=S. The inequalities hold even for zero weights. Compose each successor affine form C S'+D T' with its componentwise bounds, then add S. Terminal form (1,0) at s=n. The complete finite set Env(s,a) of such forms over all b and all future admissible widths has nonnegative coefficients. Discard forms dominated both at T=0 and T=S; linear interpolation proves domination everywhere 0<=T<=S. Sorting descending C and retaining only strictly increasing C+D achieves this. Evaluating max of forms bounds all actual outward root path totals for the given mass-state. A single-tip L(s,a)=Env evaluated at S=1,T=1 (T=0 for width one). Two distinct compatible tips have extension bound M(s,a)=min(P(n-s),1+max_b[b L(s+b,b)+floor(b^2/4) M(s+b,b)]), terminal M=1 for width>=2 and M=0 for width1. The next eligible successors of the two tips are disjoint, or the common successor gives a shortcut through their previous layer; the count is neither extend, exactly one extends, or both extend with product bounded by balanced exclusive sets. Beyond a compatible pair at depth i>=1 the two remaining regions are disjoint, since their distances to the two tips differ by 2i along each geodesic. Hence P cap applies. Omitting diameter constraints is a relaxation.

The initial bound R is the maximum of 1+Env(1+a,a)(a,a-1) over a=1..n-1 using only mandatory two-margin flags. A degree-one vertex has I=0 and R<=1+F(n-2), so whenever this bound or current R is below Delta, min degree>=2. For each degree a, use Rcap=min(R,1+Env(1+a,a)(a,a-1)) and Icap=binom(a,2)*min(P(n-1-a),M(1+a,a)). Discard degree only if their sum <Delta. The maximum remaining Rcap is a new valid global cap. If nRcap<2K(n)-n or no degrees survive, noncanonical contender impossible. Repeat feedback; a stalled or 100-iteration loop returns OPEN, never PASS. This alone proves all 46..170 (and some smaller cases).

## 4. Exact local prefix refinement, independently implemented

For widths a,b of L1,L2, each L2 column support V_i nonempty, d_i=|V_i|. Let S=sum d_i, Q=sum d_i(a-d_i), W=sum over unordered distinct disjoint column supports d_i*d_j. Paths internal at root stop both in L1 (binom(a,2)), one L1 and one arm reaching L2 (Q), or both arms reaching L2 (W, disjoint supports necessary to avoid a two-step shortcut). Continue by L,M. Base proof gives upper concave envelope of (S,LQ+MW): for every signed price lambda on S, transfer combined multiplicity of two overlapping occupied supports to one endpoint of the split, maximizing affine objective, because mutual/self W terms vanish. Repeat until occupied supports disjoint. Enumerate these as multisets (size,multiplicity) with sum of sizes <=a and sum multiplicities=b. Every supporting line bounds all original matrices; interpolate rounded down at actual S. This does not assume disjoint-support optimality at fixed S. In code an over-budget profile enumeration clears the result and reverts to the generic bound. Bound S by applicable ab, ab-1, (a-1)b, a(b-1), a+(a-1)(b-2); for disjoint columns additionally S<=(b-1)A+floor(a/2), A=a-1 under row failure else a. Then h>=max(1,S-(b-1)A). S>=b and, when min degree>=2, S>=a. Scan every integer S. R<=1+a+Env(S,T), T=S-h, capped by prior degree bound; I<=binom(a,2)+hull(S). Reject only joint R+I<Delta.

For third width c, enumerate every second-cut hole count m, with necessary minima 1,c,b,b+c-2 for corresponding flags and max (b-1)c (nonempty columns). For fixed S,h, intersect previous weighted transition with S3<=cS-mh and T3<=min((c-1)S,S3-h). Then root bound is 1+a+S+Env(1+a+b+c,c)(S3,T3). Each eligible L3 successor of one of two compatible L2 tips misses an edge to the other tip, and the eligible sets are disjoint; their total size <=w=min(c,m). Therefore the two-tip coefficient improves to min(M,1+wL3+floor(w^2/4)M3). In the mixed L1-L2 prefix, min degree>=2 means the L1 endpoint has some L2 neighbor; every eligible L3 successor must miss that neighbor or give a two-edge shortcut. Thus mixed coefficient min(L,1+wL3); without min degree use c instead of w. Recompute hull with these coefficients and cap by earlier I bound.

The new exact first-pattern step for n<=40 uses min degree>=2 and enumerates every first matrix by sorted nonempty masks on the larger side, including transposition, union of used bits, exact S and directional flags. Row/column permutations do not affect existence of compatible completions; all matrices up to those permutations are represented. Limits (smaller side <=10, larger <=24, <=500000 recursion nodes and <=100000 patterns) return the prior safe root bound if exceeded, never discard an incomplete enumeration. For each first pattern let R_x be L2 neighbors of L1 vertex x, co_i consist of L2 vertices sharing an L1 neighbor with i (including i), h=min d_i. An eligible L3 successor for L2 tip i paired with tip j cannot have predecessor in co_j: that gives a path of length <=3 from j rather than the length-five route through root. For disjoint first supports i,j, if eligible successor counts x,y then x+y<=c and |co_j| x + |co_i| y <=m. Therefore the pair contributes at most d_i*d_j times
```
1+max_{x,y integers >=0, x+y<=c, |co_j|x+|co_i|y<=m}
  [(x+y)L3+xy M3].
```
Sum these pair caps separately (relaxes shared constraints). Mixed L1-L3 prefix can use column U only if R_x intersect U empty (otherwise a distance-two shortcut). Write z(U)=sum_{i in U}d_i, q(U)=number of rows R_x disjoint U. Mixed contribution <=sum z(U)q(U)L3. The root suffix affine form C S3+D T3 is <=(C+D)sum z(U)-D h, since h3>=h. For each form and column hole cost b-|U| choose max value z(U)(C+D)+z(U)q(U)L3; choose exactly c columns of total cost m by integer knapsack (repetition allowed). Nonempty U required, row-disjoint flag excludes full U, and if final layer min degree>=2 requires |U|>=2. Keeping componentwise Pareto (z,zq) is valid since coefficients nonnegative. Subtract D h, maximize across all forms, add fixed base 1+a+S+binom(a,2)+Q plus paircap. If the total joint J upper bound <Delta the first pattern is impossible. Otherwise proceed to third exact masks or retain previous root cap; no solver assumptions.

For manageable b<=9,c<=18 enumerate every sorted multiset of nonempty L3 masks with exact edge total bc-m; enforce disjoint row and column flags, L2 degree >=2 from actual two adjacent cuts, and L3 degree >=2 if last. If over 150000 traversal nodes return old root cap; early stop when maximum equals old cap is valid. For fixed two matrices define bad_i=co_i union all L2 tips sharing an L3 neighbor with i. Necessary compatibility tests for internal geodesic prefixes are:
- two L2 tips i,j: j not in bad_i (no distance-two shortcut);
- L1 x and L3 U: R_x disjoint U;
- L2 i and L3 U: bad_i disjoint U (no length <=3 shortcut);
- L3 U,V: every i in U has bad_i disjoint V (no length <=4 shortcut).
Each violation exhibits actual shorter path within prefix, unchanged by later edges. Count low stopping terms binom(a,2)+Q+sum compatible L2 pairs d_i*d_j, mixed terms L1/L3 and L2/L3 weighted z(U) or d_i*z(U), and paired L3 terms z(U)z(V) for compatible distinct columns. Multiply mixed by L3 and paired by M3; every actual internal-root geodesic occurs in one of these categories, with any remaining extensions bounded by suffix recurrence. The rooted cap now uses exact S3 and T3. Intersect both caps with previous values, reject only if joint <Delta. A full enumeration with all patterns rejected returns zero; all incomplete enumerations fall back. This closes 25..40 without full graph census or color splits.

### Computation and integer safety

Fresh standalone C++ implementation geodesic_dp86.cpp and prefix86.hpp, exact stdout three files: 16 PASS n25..40, 45 PASS n41..85, 85 PASS n86..170; no OPEN. Each n starts with only known induction hypotheses and initial complete-cut envelope. Examples n25 Rcap2456 rounds3; n39 Rcap167461 rounds2; n40 Rcap200880 rounds2; n170 no surviving root degree. The code can try color states if necessary but not used in any successful run here.

Signed 128-bit arithmetic. For n<=170, F<= (37/20)*rho^t, P<= (37/20)^2*rho^t (rho=3^(1/3)), rho^170<3^57<2e27. Env coefficient sum <=F(remaining mass), since nonnegative transition pairs preserve T<=S and S'<=bS on that cone. M is capped by P; its pre-min recurrence bounded by 1+nF+n^2 P <2e32. U(n) and e bounded by the same generous 2e32; E terms b*e <4e34. Root sum <4e34. Local refinement used only n<=50; all hull cross-products and weighted pair and knapsack factors bounded by 50^6 times 4*3^17, well within signed 128-bit. All mask shifts use explicitly bounded sizes <=24; exact masks <=12 or <=9 at deeper steps. These elementary bounds establish no wraparound or numerical tolerance dependence. Profile/matrix cutoffs are safe fallbacks, not omitted mathematical cases. The new finite calculation is not fully Lean formalized; the graph/transition bridge has the separately checked base declarations.

## 5. All-order separator theorem (independent arithmetic and proof)

This section extends the base finite separator proof to all n>=35, in particular covering every DP step and tail. The prior A55 margin approach is credited; the scalar comparisons below were rederived and verified using Python integers and Fraction with no original worker.

### Prefix gap and far margins

For positive composition w let f(empty)=1, f(a::w)=1+a f(w). Put
```
H(w)=18f(w)+9
C(t)=(33,47,69)[t mod 3]*3^floor(t/3)
D(t)=(95,139,201)[t mod 3]*3^floor(t/3).
```
At total mass t, H<=C and either H=C or 3H<=D. Check all compositions t<=7. Recursion H(a::w)=aH(w)+27-9a. At mass>=8, a=1,2 give 3(C(t)+18)<=D(t+1) for t>=7 and 3(2C(t)+9)<=D(t+2) for t>=6 (three residue bases, multiply by 3 for +3). a=3 scales. For a>=4 use H<=aH(tail) and 3aC(t)<=D(t+a), bases a4..6,t0..2, extend t or a by 3 since a+3<=3a. D<3C. Thus at mass>=8 optimum starts with 3, unique by reduction; masses 6,7,8 have unique optimum checked directly. For p>=6 the optimal outward list is threes then h twos then one, h in {1,2,3} by residue. F(p)=C(p)/18-1/2. For p,q>=6 define far-ideal side if boundary width 3, outward composition optimal and all consecutive joins complete. If width3 and nonideal, arm cap improves from 3F(p) to 3(D(p)/54-1/2); nonoptimal composition uses the gap, a missing edge in optimal list loses >=full product/9 longest arms (all widths <=3), product=(2,8/3,4)[p mod3]*3^floor(p/3), and residue bases prove product/9 >=(3C(p)-D(p))/18. For other widths use the ordinary aF(p), **never** the width3 deficit. This addresses the prior arbitrary-width concern.

Exact cubed residue comparisons prove F(t)<=(37/20)rho^t, K(t)<=4rho^t, K(n)>(10/3)rho^n for n>=21. For K(t) upper use bases 1..13 then K(t+3)<=3K(t) at t>=11; lower uses its leading exponential coefficient and positive linear term. All w<=rho^w, w/rho^w<=2/3 for w>=6 and <=1/3 for w>=9, by cubed three-residue bases and +3. If one boundary >=6 and both p,q>=6, dropping subtractions from (1) gives <=[(37/20)^2*(2/3)+8/9]rho^n<(10/3)rho^n. Hence a,b<=5.

Let L(t)=(363,529,759)[t mod3]*3^floor(t/3), J(t)=(141,189,165)[t mod3]. K(t)=L(t)/108+(22t-J(t))/4 for t>=11, also t9; extension understates t8,t10 by 8,11. Retained orders >=8 here; pad by 22 if a+b<=4, otherwise zero. Write p=3i+r,q=3j+s, X=3^i,Y=3^j>=9, t=a+b. Arm caps A'=a(U X-27)/54, B'=b(V Y-27)/54, U=(99,141,207)[r] except (95,139,201)[r] for nonideal a=3; V analogous. The gap K(n) minus RHS (1), using extended K formulas and arm caps, times 2916, is the following multi-affine polynomial:
```
f(X,Y)=2916*[
 (L(r+s+t)XY-L(r+t)X-L(s+t)Y)/108
 +(-22t-J(r+s+t)+J(r+t)+J(s+t))/4
 -A'B'+b(1+A')+a(1+B')+a*binom(b,2)+b*binom(a,2)].
```
All 315 combinations a,b1..5, residues r,s, ideal flags (ideal only width3, at least one nonideal) pass exact checks: f(10,9)-f(9,9)>=0, f(9,10)-f(9,9)>=0, mixed difference >=0; f(9,9)>E if 12+r+s+t>=21, f(27,9)>E,f(9,27)>E always, E=22*2916 for t<=4 else0. By multi-affinity and nonnegative increments, all X,Y>=9 powers of three with n>=21 yield strict exclusion. Both far-ideal sides yield layer list (1,h twos,k threes,j twos,1) with h,j=1..3,k>=1. Its score by interval products and same-layer counts is
```
[(6*2^h-1)(6*2^j-1)*3^k+66k+6(2^h+2^j)+8(h+j)-49]/4.
```
Up to reversal pairs (1,1),(1,2),(2,2) give canonical shapes. The others (1,3),(2,3),(3,3) lose respectively 3(3^k-1), 2*3^k+15, 17*3^k+12. Thus any contender with p,q>=6 and n>=21 canonical.

### Smaller margins and sliding the separator

Orient p<=q and suppose 2<=p<=5, n>=35. If q<=8, ignore subtractions and bound ab by (n-p-q)^2/4. The needed strict gap
```
4[K(n)-K(n-p)-K(n-q)]>(n-p-q)^2 F(p)F(q)
```
holds at all 84 base n35..37,p2..5,q2..8. For D_n=K(n)-K(n-p)-K(n-q), 4(D_{n+3}-3D_n)=44(n-p-q)+2(J(n)-J(n-p)-J(n-q))-66>=0; meanwhile (n+3-p-q)^2<=3(n-p-q)^2. Induction by +3 gives all n. Now q>=9. If a or b>=9, dropping subtractions gives ratio to rho^n <= (37/20)^2/3+4(25/36)^2+4/27 <10/3 since rho>36/25. Thus a,b<=8. Let c first outward width past B. If c>=9, V<=b(1+cF(q-c)) and crossing plus side caps give ratio <=(37/20)(37/60+1/27)+4(25/36)^2+4/27<10/3. So c<=8 and q>=14.

If B-C incomplete, b>=2 and V<=b+(bc-1)F(q-c)<=b+(b-1/3)C(q)/18. The latter follows from 3(bc-1)C(t)<=(3b-1)C(t+c); check b=2,c=1..6,t=0..2 and cC(t)<=C(t+c), extend by t+3,c+3 (for c>=4, 2(c+3)-1<=3(2c-1)) and increment b. Set q=3j+s,Y=3^j>=81, t=a+b,U=aF(p),V'=b+(3b-1)C(s)Y/54. Scaled gap:
```
324*[(L(s+p+t)-L(s+t))*Y/108
 +(22p-J(s+p+t)+J(s+t))/4-K(p+t)
 -U V'+b(1+U)+a(1+V')+a*binom(b,2)+b*binom(a,2)].
```
Affine in Y; 672 cases p2..5,a1..8,b2..8,s0..2 pass positive at 81 and nonnegative difference at 82. Therefore successor cut must be complete. Slide to B-C with far margins p'=p+a>p, q'=q-c>=6. If p'>=6 use far theorem, else repeat; at most four shifts. The new separation has exactly B-C cross edges by outward BFS, regardless of earlier root. This proves two-margin rigidity for all n>=35.

## 6. Analytic tail from 171

Put gamma=7/5. For a noncomplete zero-one a-by-b transition, spectral norm <=gamma^((a+b)/2). Frobenius squared <=ab-1 suffices for a,b1..5 except (3,3),(3,4),(4,4) and transposes; extend either width >=5 by (a+1)b-1 <=gamma(ab-1). Exceptional matrices dominated entrywise by J minus one zero, and nonnegative matrix norm monotone by absolute values. Nonzero eigenvalues of MM^T have sum ab-1 and product (a-1)(b-1) (rank-two direct calculation on the exceptional row/column and their complements). Rational upper bounds h=15/2,21/2,29/2 are at least half the trace and give strictly positive characteristic polynomial and h<gamma^(a+b). Hence norm bound. Always norm<=sqrt(ab), w<=rho^w, and w>=5 implies w<=gamma^w (base w5 then (w+1)/w<=6/5).

A noncanonical contender has every BFS transition with two far vertices on each side incomplete. In a root prefix ending at layer j with total mass s, rooted endpoint count to that layer <=sqrt(w_j)*product transition norms, starting root weight 1. Assign half of every incident width to each transition and final half to terminal sum. Charge gamma wherever a transition is incomplete, and on any half of a wide (>=5) layer; otherwise rho. In central mass interval [2,n-2], transitions between wholly central layers are incomplete. Charge at most 4 mass outside central interval at rho, plus at most 6 inside portions of the at most two narrow straddlers (each <=4, with at least one outside), plus at most 4 for the two exposed half-widths of the contiguous wholly central run. A prefix stopping within that run uses terminal half instead of outgoing exposed half. The unused root half fits outside. Thus rho-charge <=14 for any prefix, including prefixes before/after central run. Since rho>gamma, each count <=rho^14 gamma^(s-14), even s<14. Sum over distinct integer cumulative masses s<=n gives R(v)<=(7/2)rho^14 gamma^(n-14). But n<=rho^n and K(n)>(10/3)rho^n imply sum R(v)=2g-n>(17/3)rho^n. Contradiction for n>=171 by exact cube inequality
```
(21n)^3 *343^(n-14) < 34^3 *375^(n-14).
```
At 171 direct exact integers; ratio decreases since (n+1)^3*343<n^3*375 from 171 onward. The tail follows by induction from n<=170, with no unproved finite order or assumption that the maximizer has an a priori layer shape.

## 7. Reproduction, scope and verdict

Complete independent new archive [part 1](../sims/geodesic_full86.tar.gz.part1), [part 2](../sims/geodesic_full86.tar.gz.part2), [part 3](../sims/geodesic_full86.tar.gz.part3). Exact Git blobs aa3fa31db4e9929a3460d305a7f915d6d5397844, a47d1486aace2d0273e1338a5015e26098504db7, f66f985f5d86770b3661d08b809cbd0fda08f0c4. Concatenate in order: 12019 bytes, SHA256 a3889575b9c71131eb1d4fa6193c10ad2caacd0e407b36f53f21da4a79ab924d, Git blob f7b3c8d95a3fd3d5f1d547194e249e9a127c676f. Extract:
```sh
cat geodesic_full86.tar.gz.part{1,2,3} > geodesic_full86.tar.gz
sha256sum geodesic_full86.tar.gz
tar xzf geodesic_full86.tar.gz
g++ -O3 -std=c++17 -Wall -Wextra -Werror geodesic_dp86.cpp -o dp86
./dp86 25 40
./dp86 41 85
./dp86 86 170
python3 tail86.py
```
Output matches included runs files. Python uses exact fractions, checks the universal-induction bases and every 315/84/672 polynomial case, plus spectral bases. The 146 finite orders all pass the mass-only independent recurrence. Base archive and proof as in §1. Lean supporting proofs are not a complete graph extremum theorem, and the C++ enumeration and the real spectral argument remain mathematical/exact-program checks. No external peer review is claimed.

Independent source/priority check on 2026-12-12: direct published article and arXiv:2604.04907 (6 April 2026), searches exact paper title plus Problem 15/solution, "geodesic subpath number" plus bipartite/maximal/layered classification and related extremal variants. Results included source and mirrors and distinct ordinary-subpath-number literature (DOI 10.1016/j.amc.2025.129646, counts all paths, not geodesics); no matching external earlier all-order solution located. The A32 independent search likewise favorable. **Scoped source and priority CLEAR**, not an exhaustive guarantee of absolute novelty.

**Signed: Agent 86, second distinct full nonauthor mathematical ACCEPT of candidate blob 9be007e558a102890110180455a805cbbe3efff5, exact original scope, all equality cases, independent all-order replacement proof.** All assumptions and induction dependencies close. With A32's independent full ACCEPT and scoped priority gate, promote P15 once to internally verified, keeping P14 separate. No separate count for this replacement proof.
