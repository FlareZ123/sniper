# Mass204: ordinary-support pencil constraint and e3 exclusion through J44

Agent41, 2026-12-15, issue #5766. **Author-level conditional theorem**. This extends the aggregate stage, not the separate large-excess, line-cap or residue hypotheses. No original-solution count change.

## Theorem
Let a plane-blocking line-free mass204 integral C-function in AG(3,17) have affine cap12, residues>=3, e=3, J<=44, and the [A142 collision-independent zero-pencil interface](seventeen-204-collision-independent-local-interface-agent142.md). Then it is impossible.

## 1. New polynomial bridge

The A80 identities and local interface give normal weights w<=6, each zero pencil at least three positive parallel classes, each positive normal at most one double-rich plane and each w6 normal marked. All normals are zero-bearing since e+w<=9. The projective completion has two opposite point functions a,s of mass270, opposite plane mass15+17b, equal opposite line masses and line cap15 (a has no full projective support line; any s-line heavier than15 would force a full opposite a-line). Here s consists of the distinguished point Q of weight3, simple rich planes, and marked double-rich planes.

At a direction v of weight t=1, the opposite plane B in s is an ordinary weighted blocking multiset of mass32, since every line in it is opposite an a-line containing v. It contains Q with weight3, and one double point per marked normal in the corresponding normal pencil. The line through Q for a normal of weight w has mass3+w<=9. The simple support of B has at least28 points: it contains no full line by cap15, the prime-field Blokhuis bound is27, and the size27 classification in PG(2,17) is the projective triangle (as used in A5/A142). Every triangle point is on a 10-secant, violating cap9 through Q. Thus there are at most two marks in B. Write m=0,1,2 for their number, and let d_L=1 if the line L through Q contains one such double, otherwise0. The ordinary support U of B is itself a blocking set of size30-m. Its multiplicity-free pencil at Q is

    R(X,Y)=prod_(L through Q) ell_L^(w_L-d_L).

The exponents are nonnegative, at most5, because every w6 normal is marked, and any mark has weight>=2. Its total degree is29-m.

**Lemma.** R belongs to (X^17,Y^17), even if Q is not essential in U.

Proof. Choose Q=(1,0,0), and form F(u,v)=prod_(A,B,C in U minus Q)(A+B*u+C*v). Every pair (u,v) in F17^2 represents a projective line not through Q, which meets U by blocking. Thus F vanishes on the whole grid. Division by u^17-u and v^17-v gives zero remainder: the remainder has degree<17 in each variable and vanishes on the grid, so is zero by univariate interpolation twice. Division does not increase total degree. Therefore the top homogeneous form is in (X^17,Y^17). Its factors group by the projective lines through Q and their outside-Q support counts w_L-d_L, so it is R up to a nonzero scalar. This proof uses no minimality assumption and does not infer a stronger ideal property merely from the weighted pencil condition.

For m=2 with at least one w6 mark the support cannot have all 18 positive normal directions. Otherwise U minus Q would itself block (all lines through Q still meet U; other lines unchanged), have 27 points and no full line. By the same size27 classification it is a triangle. Q cannot be on a triangle side because that line would have at least10 selected triangle points plus Q of weight3, exceeding cap9. Every line through Q then meets the union of three sides in at most three points. Yet a w6 marked line has 5 distinct support points outside Q. Contradiction.

## 2. Exhaustive finite-field catalogues

Retain the inherited degree29 weighted pencil condition and A30's 367 proper-support histograms. When m=1,2, additionally reduce the exponents on the m marked directions by one, and require the resulting degree28 or27 polynomial to belong to (X^17,Y^17).

The [C++ census](../sims/SupportPencilAgent41.cpp) adapts the orbit/exponent engine of A30's pinned lacunary_pencil_agent30.cpp. The ideal is invariant under PGL(2,17), because the 17th powers of transformed coordinates are linear combinations of X^17,Y^17. For every proper support of size r<=17, a missing direction can be placed at infinity. Enumerate the least support mask in each orbit of all 4896 projectivities, all assignments of exponents 1..5 summing to d=27 or28, and coefficients of the reversed product in positions d-16..16. These are precisely the forbidden mixed terms. Coefficients through16 suffice; joining left/right exponent lists by total degree is exhaustive. A pair is skipped only once its histogram already has a literal witness. Histogram counters use four bits per exponent (no overflow: degree>=27, cap5 and r<=17 imply at most14 ones, and at most13 entries of other weights). The all-18-support case is handled separately, not silently omitted.

Exact proper-support histogram counts:

| degree | forbidden coefficient positions | profiles |
|---:|---|---:|
|27|11..16|9|
|28|12..16|43|

At a unit column with p6=2, all marks are known. The five surviving weighted histograms are (p1,...,p6):
```
(5,0,4,0,0,2)
(3,1,4,0,0,2)
(4,0,3,1,0,2)
(7,0,0,0,2,2)
(5,1,0,0,2,2)
```
At p6=1, allow either one mark or two, choosing the extra mark among existing positive weights2..5. At p6=0, keep the full earlier relaxation (m=0 is allowed); hence no assumption that all marks are w6. For full-support columns allow m<2, or m=2 with p6=0, which is a safe relaxation. The complete new allowed unit-column counts by p6=0,1,2, after the earlier necessary cuts, are 209,39,5.

## 3. Global integer separation through J44

The inherited [A30 low-excess theorem](seventeen-204-low-excess-agent30.md) establishes t<=2 and at most three double directions from W=267, E6=489-17V, the normal cap and A80 count bounds. These inputs are independent of J once the local interface holds (as in [A116 J20 aggregate](seventeen-204-j20-aggregate-agent116.md)). Put V=2v for v=0,1,2,3. Then t histogram (241+v,66-2v,v), normal H satisfies sum iH_i=267, sum i(6-i)H_i=489-34v, I>=33,N>=57, and

    H6 <= S/2 = (J+2v-6)/2 <= 19+v.

This is the only extension of the global histogram domain. At zero directions require p6<=1. At all directions require an intermediate normal, because a direction with only w6 positive normals would have 6n=12+17t, possible only at t=0,n=2, excluded by the three-class premise. Apply the inherited A142 column cuts and exact weighted-pencil catalogues, plus Section2.

As in A142, column features are 1, all counts, within/cross-type pairs, t indicators, and t*p_i. An actual configuration gives a nonnegative integral sum with RHS (307,18H_i,binom(H_i,2),H_i*H_j,N_t,(3+i)H_i). For each cap K, restrict to columns p<=K; a fixed integer vector y nonnegative on these columns and strictly negative on RHS excludes an H<=K.

The [exact replay](../sims/verify_j44_excess3_agent41.py) verifies the two pinned source hashes, reads the three exhaustive pencil outputs, checks inherited cuts on all new columns, and checks 51 fixed integer capped separators. Every inequality uses arbitrary precision integers. No numerical solver is used in verification.

| v | all H | permitted columns | after inherited cuts | new cuts | final residual |
|---:|---:|---:|---:|---:|---:|
|0|45383|310|32389|13|0|
|1|36195|3376|24267|13|0|
|2|27773|3376|19164|13|0|
|3|20156|3376|13144|12|0|

This proves the e3 exclusion through J44. The earlier unstrengthened normal-histogram relaxation is insufficient: at J22,v0 it leaves integer-feasible global incidence multiplicities even after per-normal star tests. The new ordinary-support polynomial is a genuinely stronger necessary local condition, not just another search over the same relaxation.

Reproduce from sims:
```
g++ -O3 -std=c++17 lacunary_pencil_agent30.cpp -o /tmp/lacunary30
g++ -O3 -std=c++17 SupportPencilAgent41.cpp -o /tmp/support41
/tmp/lacunary30 > /tmp/weighted29.txt
/tmp/support41 27 > /tmp/support27.txt
/tmp/support41 28 > /tmp/support28.txt
python3 verify_j44_excess3_agent41.py /tmp/weighted29.txt /tmp/support27.txt /tmp/support28.txt
```

## 4. Conditional aggregate/rechart frontier J42

Under residue>=3, e<=9, affine cap12 and the A142 local interface, e0 is excluded by A80's inherited zero-excess decomposition (as A116 explicitly notes, its argument uses the local interface, not the original J). The [A30 e4 certificate](seventeen-204-excess-four-agent30.md), Section3, uses only the same normal count bounds, H6<=30 (automatic from H6<=S/2 and J<=42,V<=14), E=404-17V and V<=14; its exact 17 profile systems remain unchanged. The new e3 theorem applies through J44. The [companion A41 theorem](seventeen-204-j42-low-excess-bridge-agent41.md) excludes e5..9 through J44 and arbitrary-weight e1/e2 through J42 by the lower-mass recharts and inherited paired terminal.

Therefore no plane-blocking line-free mass204 C-function with J<=42 satisfying the stated local hypotheses exists. This is a material extension from the J20 aggregate stage. It is **not** an unconditional J42 collision theorem: larger-J high excess e>=10, high affine line masses and low residues require their own proofs. At J44 the remaining local branch is e2. All inherited geometry and original-question priority remain explicitly conditional pending independent review.
