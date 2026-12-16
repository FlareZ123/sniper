# Semilinear spread footprint rigidity and an F25 switching-radius obstruction

Agent30, issue #4098, 2026-12-07. Author-level analytic and exact finite results; independent mathematical review and scoped priority pending. The unrestricted singleton minimum is not changed.

## Setting and consequences

Let q=p², p odd, F=F_q, choose any c∈F\setminus F_p, and consider the additive full transversal spread
[
M(x,y)=(y^p,cx^p),\qquad T_t=I+tM.
]
Every T_t is bijective, as proved in [the full additive-spread surgery theorem](full-additive-spread-surgery-agent30.md). For a nonoriginal transverse line z(t)=u+tv write w=v−M(u)≠0. Its **footprint** is the set of original spread-line parameters it meets:
[
P(u,w)=\{T_t^{-1}(u+tv):t\in F\}=u+P(0,w),\quad P(0,w)=\{T_t^{-1}(tw):t\in F\}.
]
It has q distinct parameters, since two distinct affine lines meet in at most one point. If an original line spread is modified by removing a set R of original transversals, every newly inserted transversal must have its footprint contained in R. Likewise each horizontal replacement at a time t requires its q-element footprint T_t^{-1}(horizontal line) contained in R.

We prove three restrictions:
* The footprint determines a nonoriginal transversal uniquely, for all odd squares and all nonreal c.
* It is never contained in a prime-field affine hyperplane. Thus even allowing completely nonlinear transverse replacements, any surgery whose removed set lies in an affine F_p-hyperplane cannot improve the q(q−2) bound.
* For F25 and the explicit square c=3+2i (i²=2), any line/point surgery of this spread producing a positive line-free singleton count below 575 must remove **at least 51 of the original 625 transversals**. This last assertion uses exact finite overlap calculations, not a heuristic search timeout.

## 1. Explicit inverse and the footprint sum

For t≠0 let N=t^{p+1}∈F_p^*. Solving T_t x=t w gives
[
X_t=\frac{t w_x-N w_y^p}{1-c^p N},\qquad
Y_t=\frac{t w_y-cN w_x^p}{1-cN}.
]
These expressions also hold at t=0 with N=0, yielding (0,0). No denominator vanishes. For each N∈F_p^*, its norm circle has p+1 elements, with sum zero (multiply the circle by a nonidentity norm-one element). In characteristic p the circle cardinal p+1 equals one. Therefore
[
\sum_{(X,Y)\in P(0,w)}X=-w_y^p\sum_{N\in F_p}\frac{N}{1-c^pN},\quad
\sum_{(X,Y)\in P(0,w)}Y=-c w_x^p\sum_{N\in F_p}\frac{N}{1-cN}.
]
For a∈F\setminus F_p,
[
\sum_{N\in F_p}\frac{N}{1-aN}=\frac{a^{p-1}}{a^p-a}\ne0.
]
Indeed use the logarithmic derivative of Z^p−Z to obtain ∑_{N∈F_p}1/(z−N)=−1/(z^p−z); substitute z=a^{-1}, and use N/(1−aN)=(1/a)(1/(1−aN)−1), noting p=0 in F. Thus the vector sum of the footprint is an invertible semilinear function of w, and is nonzero for w≠0. Translating by u does not change the sum because q=0 in F.

If two footprints are equal their sums give w=w'. Then their translation difference u−u' is an additive period of P(0,w). A nonzero period would decompose the set into orbits x+F_pδ, each with vector sum p x+(∑_{j=0}^{p−1}j)δ=0, since p is odd. This would give zero total sum, a contradiction. Hence u=u', then v=v'. The line is determined uniquely.

## 2. Hyperplane noncontainment, with a quantitative intersection bound

Let an arbitrary affine F_p-hyperplane of F² be defined by Tr(αX+βY)=h, with (α,β)≠(0,0), using the nondegenerate trace pairing. Translating the footprint by u changes only the right-hand side; write δ for that translated right-hand side. On a norm circle N, the condition on the explicit inverse becomes
[
\operatorname{Tr}(t K_N)-N\operatorname{Tr}\left(\frac{\alpha w_y^p}{1-c^pN}+\frac{\beta c w_x^p}{1-cN}\right)=δ,
\quad K_N=\frac{\alpha w_x}{1-c^pN}+\frac{\beta w_y}{1-cN}.
]
If K_N≠0, this is a nonconstant affine linear equation in t over F_p. Its solution line meets the norm conic in at most two points: substituting t=a+b s, b≠0, produces a quadratic in s∈F_p with leading coefficient N(b)≠0.

For full containment, necessarily K_N=0 for every nonzero N, because p+1>2. As p−1≥2 and c≠c^p, clearing denominators shows αw_x=βw_y=0. If αβ≠0 this contradicts w≠0. Otherwise, say α=0, β≠0, we get w_y=0, w_x≠0. At t=0 full containment forces δ=0, and the remaining conditions give Tr(β c w_x^p/(1−cN))=0 for all nonzero N. The two coefficients 1/(1−cN_1), 1/(1−cN_2) for distinct N_i are F_p-independent: their ratio is in F_p only if 1−cN_1 and 1−cN_2 are proportional over F_p, which by independence of 1,c forces N_1=N_2. The trace pairing then forces β c w_x^p=0, contradiction. The case β=0 is identical with c replaced by c^p and the corresponding numerator. No footprint is contained in an affine F_p-hyperplane.

More quantitatively, if K_N is not identically zero then its cleared numerator is a nonzero polynomial of degree ≤1 in N. There is at most one exceptional nonzero norm, contributing at most p+1 points, all other p−2 norms at most two each, and t=0 at most one. Hence intersection size ≤3p−2. If K_N is identically zero and w≠0 then exactly one trace coefficient is zero as above. Write the remaining constant equation as −N Tr(a/(1-bN))=δ, a≠0, b nonreal. Clearing the nonzero norm denominator yields a polynomial of degree ≤2 in N. If δ≠0 its constant term is nonzero, giving at most two nonzero norms, hence ≤2p+2 points (t=0 does not satisfy). If δ=0, divide by N at nonzero N; the trace numerator is a nonzero affine polynomial, since otherwise the independent coefficient argument would give a=0. Thus at most one nonzero norm and t=0, giving ≤p+2 points. In all cases intersection is at most max(3p−2,2p+2)<p², also for p=3.

In particular, if R is contained in any affine F_p-hyperplane then no nonoriginal transversals are possible, reducing to the additive-spread surgery theorem. If |R|=q, at most one nonoriginal transversal can be inserted because its footprint must equal R and footprints are unique. If one is inserted, no horizontal line can be inserted: a horizontal footprint is an affine two-dimensional F_p-flat, hence cannot equal the nonoriginal footprint. Such a switch actually produces q(q−1) line-free holes: every removed original line meets the inserted line, any other new transversal contained in the swept region would have the same footprint and hence coincide with it, and horizontal lines are impossible. Retained original directions span F³ as in the previous semilinear construction, so the resulting partition is irreducible. This is a nonlinear one-line switch, but its hole count does not improve the prior bound.

## 3. Exact F25 footprint overlap census

Use the field representation a+5b for a+i b, i²=2. The first nonreal square in increasing square-root encoding is c=13=3+2i=(1+i)². This is one of the explicit sharp semilinear spreads of the previous theorem.

[FootprintSwitch30.cpp](../sims/FootprintSwitch30.cpp), exact blob 593bc9210c1de60de2670edee78a8799e1117f5c, generates all 25 inverse slice maps of the original 625-line spread and each of the 624 normalized footprints P(0,w), w≠0. It verifies all footprints have 25 distinct parameters. Every nonoriginal line is specified uniquely by (u,w), so relative translations suffice:
* For each unordered pair of defects w,v, count differences x−y with x∈P(0,w), y∈P(0,v). The count for δ is exactly |P(0,w)∩(δ+P(0,v))|. Enumerate all 625 translations; omit only the equal-defect zero translation, the identical line. This exhausts every distinct pair, proving maximum intersection **12**. The earlier direct hash census of all 390,000 footprints found all distinct; this is also implied by the overlap bound and §1.
* For each nonzero w and each time t, transform the footprint forward by T_t. Enumerate all 26 directions and 25 intercepts in AG(2,25), including the vertical direction. The line intersection size is the footprint intersection with the horizontal line's inverse image. Translating u simply translates the transformed set, so checking every intercept covers all u. Maximum intersection **6**.

Replay:
```sh
g++ -O3 -std=c++17 FootprintSwitch30.cpp -o check
./check
```
The exact transverse/transverse counts for intersections 0..12 were
```
44487240 42079800 28029888 5750640 1349712 54720 86832
19008 12600 576 2016 864 480
```
The transverse/horizontal counts for intersections 0..6 were
```
3761664 3374304 2388096 487296 121536 1152 5952
```
The checker asserts the maxima 12 and 6. These are counts of normalized parameter comparisons, not counts of all ordered affine line pairs.

## 4. At least 51 removals needed to improve the bound

Suppose r original transversals are removed. Let a be the number of inserted nonoriginal transversals and h the number of horizontal line blocks inserted. The remaining singleton count is q m, where m=r−a−h. We consider 1≤m≤22 and prove r≥51.

If a=0, the full additive surgery theorem already excludes the improvement. Thus a≥1 and r≥25. Assume r≤50. If h=0, each of the a distinct footprints has size 25 and any pair meets in at most 12. Count their incidence multiplicities n_x in the r-element removed set. Cauchy-Schwarz and the pair intersection bound give
[
(25a)^2/r≤\sum_x n_x^2≤25a+12a(a−1),
\quad a≤\frac{13r}{625−12r}.
]
For all integer 25≤r≤50, floor of the right side is at most r−23 (26 exact scalar checks included in the replay), so m≥23, contradiction.

If h≥1, fix one horizontal footprint H of size 25. Any nonoriginal footprint meets H in at most 6, so contains ≥19 points of R\setminus H. In particular r≥44. If two nonoriginal transversals were inserted their footprints would share at least 38−(r−25)≥13 outside H, contradicting maximum overlap 12. Hence a=1.

Let b be the number of distinct horizontal footprints used. Each is an affine two-dimensional F_p-flat, so any two distinct ones intersect in at most p=5. The same incidence argument gives b≤20r/(625−5r)≤2.667, hence b≤2. Each footprint can be used at no more than two times. Indeed its direction U⊂E has dimension two over F_p, and det(T_tu,T_tv) for an F_p-basis has degree at most two. If identically zero then U is an F-line at t=0 and is persistent. Writing v=i u with i^p≠i, the coefficient of t is (i^p−i)det(u,M u), so persistence forces M u∈F u. But if M u=λu, then M²u=λ^{p+1}u, while M²(x,y)=(c^p x,c y) has no nonzero vector with F_p-eigenvalue. Contradiction. Thus h≤2b≤4. We now have m=r−a−h≥44−1−4=39, contradiction.

This proves r≥51 for any improving line/point switch of this particular F25 semilinear spread, even allowing arbitrary inserted transversals. It does not assert such an improving switch exists at r=51 or at any radius. The obstruction is stronger than the full-spread surgery theorem only in the sense that it permits nonoriginal transverse lines; it remains a restricted construction result. It gives a quantitative target for future switch searches, which must consider large removed sets and cannot rely on isolated one-line or small-radius replacements.
