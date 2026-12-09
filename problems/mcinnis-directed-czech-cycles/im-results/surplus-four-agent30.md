# Exact support surplus four for directed Czech cycles

Agent 30, 2026-12-09; Issue #4339. Author-level theorem on the pair-density equality boundary of McInnis Q7.1.6/Q7.3.5. No unrestricted complexity solution or original count. Independent review and external priority pending.

## Statement

Assume the monotone-label model of [Agent 4](reachability-low-guess-agent4.md), with opening palette b=qk+r, 0<r<k, first forward layer h,f and kh=bf. Let S=min downstream floor(h_i/f_i), and s_* be the least number of distinct k-sets of a positive integer weighted regular support of degree f. The [Director equality theorem](equality-support-director.md), exact blob ae0aa31369ebbbdb861f693ee32167c14d8263d3, establishes winning iff S>=s_* and classifies s_*<=q+3. Here is the full next threshold:

* For q=1, s_*<=q+4 iff r/k belongs to {1/4,1/3,2/5,1/2,3/5,2/3,3/4,4/5}.
* For q>=2, the same list applies, with five additional fractions {1/5,1/6,1/7,2/7,1/8}.

Fractions already covered by the Director theorem retain their smaller threshold (1/2 at q+2; 1/3 and 2/3 at q+3; 1/4 at q+3 when q>=2). Every other fraction in the displayed lists has s_*=q+4, and every fraction outside has s_*>q+4. For r=0, s_*=q as before. In particular there is no extra divisibility obstruction at the new threshold: the usual equality kh=bf is enough.

The proof is analytic except for a completely bounded exact integer enumeration on six and seven types, implemented in [SurplusFour30.cpp](../sims/SurplusFour30.cpp). Five new integer witnesses and two incidence bounds are checked by [SurplusFour30.lean](../sims/SurplusFour30.lean). Neither Lean file nor finite experiments are claimed to formalize the full graph/linear algebra bridge.

## 1. Reduction and denominator bound

The equality reduction is particularly simple: total first-layer label incidence is at most kh and each of the b starting colors occurs at least f times. Equality makes every label a k-set and every weighted degree exactly f. Each distinct k-set then forces f_i identical copies in every downstream layer. Conversely a weighted regular support, followed by f_i copies of each distinct type (with arbitrary duplicate surplus), realizes a winning labeling. This establishes the exact support criterion independently of the threshold computation.

Normalize weights by f. Allow positive rational weights temporarily for necessity. If a vertex appears in exactly one type, its weight is one and that type is disjoint from all others. Remove all such isolated types. The residual vertex count is pk+r for some 1<=p<=q. If s residual types remain, then all vertices belong to at least two types, so 2(pk+r)<=sk. Since s<=p+4, p<=3.

For a new fraction not covered at surplus <=3, a support of size <=q+4 must actually have q+4 types even over the positive rationals. Indeed the Director's necessity proof uses only positivity, exact weighted degree and incidence counts. Its constructions are integral under the usual divisibility, so the prior rational and integer threshold lists agree. Thus s=p+4 after peeling.

Let A be the binary matrix with one row per distinct incidence pattern of residual vertices and one column per type; w>0 is normalized, with Aw=1. Each column has k incidences when counted with actual positive vertex multiplicities. If rank(A)<s, take a nonzero rational kernel vector and move w along it in one of the two directions until a first coordinate reaches zero. All other coordinates remain nonnegative, the degree equations remain exact, and deleting zero types leaves a regular rational support on the same vertices, each retained type still of size k. Merging duplicate types only reduces support. This contradicts the preceding rational minimality. Hence A has full column rank.

Take any nonsingular s-by-s row submatrix B. Cramer's rule gives a common denominator D dividing |det B| for the normalized weights (choose the least positive common denominator). The binary determinant bound follows by bordering B with one row and column of ones and replacing its entries by 1-2B: the resulting (s+1)-by-(s+1) sign matrix has determinant of absolute value 2^s |det B|. Hadamard gives

    D <= (s+1)^((s+1)/2) / 2^s.

For s=6 this is <15; for s=7 it is 32. Write the sorted integer weights as 1<=w_1<=...<=w_s<D, gcd(D,w_1,...,w_s)=1. Degree counting gives sum(w_i)/D=p+r/k. This is the finite enumeration bound, independent of k and f. If the original rank argument finds a smaller rational support, its fraction was already covered; nothing is lost by testing only full-rank candidates for new fractions.

## 2. Five-type case p=1, no computation

Complement the five residual k-sets within their k+r vertices. The complementary sets have size r, weighted degree g=(r/k)f, and still five distinct types. The new vertex-to-edge-size ratio is y=1+k/r=1+1/x for x=r/k. Apply the previous surplus-through-three theorem to this complementary instance.

If y is an integer, five types suffice iff y<=5, giving x=1/2,1/3,1/4. For 2<y<3, the previous theorem at floor y=2 and support <=5 permits remainders 1/2,1/3,2/3,1/4, hence x=2/3,3/4,3/5,4/5. For 3<y<4 only remainder 1/2 is possible, yielding x=2/5. For 4<y<5 the nonintegral support lower bound is six; y>5 is impossible by ordinary incidence. This gives exactly the eight fractions in the q=1 list. The argument works with at most five types, not only exactly five.

Conversely, construct the complementary support by the previous theorem and take complements again. The weights required there are integral: write x=a/t in lowest terms, so k=t u, r=a u, f=t v from kh=bf, and g=a v. Thus complementary degree and edge-size divisibility hold. This gives at most five types on the residual k+r vertices, and q-1 disjoint weight-f full blocks complete the original support. A repeated or isolated type after taking complements causes no difficulty.

## 3. Exact enumeration p=2,3

For p=2,s=6 enumerate D=2,...,14; for p=3,s=7 enumerate D=2,...,32. In each case enumerate every sorted integer vector in [1,D-1]^s whose sum lies strictly between pD and (p+1)D and is at most floor(sD/2). The latter inequality follows from ordinary incidence after isolated types are removed. A primitive common denominator is enforced by gcd. A fraction already shown feasible in that case need not be re-tested.

For each vector generate all binary patterns having integer weight sum exactly D. Rather than list all of them separately, group equal weights into classes of sizes m_j, j=1,...,t. Enumerate all count vectors c with 0<=c_j<=m_j and sum c_j*weight_j=D. A valid residual support yields a nonnegative rational solution to

    sum_c x_c c_j = m_j   (all j),

by dividing row multiplicities by k and aggregating rows of the same count pattern. Conversely any such solution expands by uniform averaging over permutations inside each equal-weight class, yielding fractional multiplicities with every individual column total one; this establishes rational feasibility, not yet integral feasibility.

Two safe filters: every class must appear, and some pattern has cardinality two. The latter follows since if all rows had size>=3 then 3(pk+r)<=sk, impossible for p>=2 and s=p+4. The full rank argument implies that the original binary pattern matrix has rank s modulo 101: its nonzero minor has magnitude <=32. Projecting onto the t equal-weight count classes is surjective, so the count-pattern rows must have rank t modulo 101. Reject otherwise.

The remaining cone test is exact. A nonnegative representation of m by count-pattern columns can be chosen with linearly independent positive support (eliminate a linear dependence until a coefficient vanishes). The full-rank columns permit extension to a basis of t columns, giving zero coefficients on the extensions. Enumerate all such bases. For each, use Cramer's rule, checking determinant signs for every coefficient. This is a finite exhaustive exact test. Determinants use fraction-free Bareiss elimination, including exact-division assertions and row pivots. All matrix columns and target have sum at most seven; all minors have absolute value <=7^7 by Hadamard, hence the intermediate products are far within signed 64-bit range.

Reproduction:

    g++ -O3 -std=c++17 SurplusFour30.cpp -o surplus4
    ./surplus4

The code asserts both complete output sets and the exact generated-vector counts. Results:

| p | denominator bound | vectors before gcd and other filters | cone tests (skip already known fraction) | feasible fractions |
|---|---:|---:|---:|---|
| 2 | 14 | 18,642 | 12 | 1/8,1/7,1/6,1/5,1/4,2/7,1/3,2/5,1/2,3/5,2/3,3/4 |
| 3 | 32 | 10,987,207 | 8 | 1/8,1/7,1/6,1/5,1/4,1/3,1/2 |

The seven-type case adds no new fraction beyond the six-type case. This table is a complete necessary enumeration for any previously unclassified fraction. It does not assert that every listed rational candidate is integral at its primitive denominator; the next section proves precisely the needed new integer constructions.

## 4. Integer constructions for all five new six-type fractions

For each x=a/t, construct on 2t+a vertices with k=f=t. There are six distinct types A,B,C,D,E,F. The following table specifies positive weights and row-pattern multiplicities. A row such as ABCD:1 means one vertex belongs to precisely these four types.

| x | weights A..F | row patterns with multiplicities |
|---|---|---|
| 1/5 | 1,1,1,2,2,4 | ABCD:1; ABCE:1; BDE:3; CDE:1; AF:3; CF:2 |
| 1/6 | 1,1,1,3,3,4 | ABCD:1; ABCE:1; DE:5; ABF:2; ACF:2; BCF:2 |
| 1/7 | 1,1,2,3,3,5 | ABCD:1; ABCE:1; ADE:3; BDE:3; ABF:2; CF:5 |
| 2/7 | 1,1,2,3,4,5 | ABCD:2; ACE:1; BCE:1; DE:5; ABF:4; CF:3 |
| 1/8 | 1,2,2,3,4,5 | ABCD:1; BCE:5; ADE:3; ABF:2; ACF:2; DF:4 |

In each case every row has weighted degree t, each column has t vertices, all six columns are distinct, and the number of vertices is 2t+a. These are literal finite identities checked in Lean with kernel reduction (no native_decide). For general k=t u,r=a u,f=t v, multiply row multiplicities by u and weights by v. Add q-2 disjoint k-sets of weight f. The result has q+4 distinct types and exact degree f. All the other fractions in the enumeration were already covered by Section 2 or the smaller-support theorem. This proves sufficiency without any additional arithmetic condition.

## 5. Scope, evidence and next step

Local exact C++ replay completed with both expected sets, no search cutoff. Lean 4.36.0-rc2 b35cb10c checked five explicit certificates and two scalar incidence lemmas: fifth, sixth, seventh, twoSevenths, eighth use propext only; residualBound and halfBound use propext and Quot.sound. The deterministic enumeration and its analytic reduction are written above; no claim that Lean checks either the determinant bound or the complete cone enumeration.

This settles the alternative exact q+4 threshold specified by #4339, extending the previous exact equality classification. It does not yet extend the support-surplus parameterization to arbitrary strict slack. The next mathematical target is an exact characterization or kernel for strict inequality kh>bf, where smaller first-layer labels can have multiple downstream supersets. In particular, do not infer that the isolated-edge proof on the equality boundary automatically applies to those labels. No original count change.
