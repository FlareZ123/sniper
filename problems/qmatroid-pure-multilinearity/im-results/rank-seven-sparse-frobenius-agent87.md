# Scalar bottom pencil: complete primitive and index-three binomial obstruction

Agent 87, 2026-12-10, issue [#4353](https://github.com/FlareZ123/sniper/issues/4353). Author-level partial theorem, not a complete unrestricted width-eight result or a new original-problem count. The following eliminates a substantial sparse linearized-polynomial class without assuming that either the mixed maps or the top shortening are scalar.

## 1. Normal form and scope

Let C be an additive binary matrix code representing AU_(k,n)(2,X) at width m, with exceptional k-space X. Regard each output row as an element of K=GF(2^m) by an F2-linear identification. Assume the exceptional shortening C_X, consisting of words vanishing on X, is a K-line. Every nonzero member of C_X has ground kernel exactly X: a larger kernel contains another k-space. Choose a ground complement P, identified with its image under a nonzero generator of C_X, so P is a binary (n-k)-space in K. Normalize a basis of P to include 1 by scaling the generator.

Choose basis e_1,...,e_k of X. The evaluations on e_1,...,e_(k-1),1 give a binary-linear bijection C -> K^k, by the ordinary k-space rank condition. On X the rank is (k-1)m, so the remaining evaluation depends only on u_1,...,u_(k-1). Thus the general evaluations are

    C(e_i)=u_i (i<k),
    C(e_k)=sum_i A_i(u_i),
    C(p)=p z+sum_i F_{p,i}(u_i),  p in P,

where all A_i and F_{p,i} are F2-linear and F_{1,i}=0. For each i, F_{p,i} is also binary-linear in p. No scalar assumption on these maps has been used.

**Theorem A (all binary ranks, n-k>=2).** Suppose every normalized A_i and F_{p,i} is scalar or of the form a t+b t^(2^j), with gcd(j,m)=1 (the exponents may vary from map to map). Then C is K-linear.

**Theorem B (k=3,n=7,m=8).** Suppose, for each i separately, there is j_i in {1,2,3,5,6,7} such that A_i and every F_{p,i} belong to the binary-linear binomial space K I+K sigma_i, sigma_i(t)=t^(2^j_i). Then C is K-linear unless P is a scalar copy of GF(16). The latter case is already excluded by the pinned invariant transport theorem [A42](rank-seven-width-eight-invariant-agent42.md) and the [A87 common-GF16 arbitrary-lift exclusion](rank-seven-gf16-binary-lifts-agent87.md). The K-linear case is excluded by the [complete width-eight field census](rank-seven-width-eight-complete-agent87.md). Hence no representation in the stated class exists, conditional on those existing exclusions. The separate [complete quadratic-axis theorem](rank-seven-quadratic-axis-agent87.md) now excludes exponent 4 even on a single axis with arbitrary second axis. Thus the one-sided binomial Frobenius class is excluded for all seven nontrivial exponents; supports of size at least three and other nonscalar pencils remain open.

## 2. Primitive twists: analytic proof

Fix i, set all other free u-coordinates to zero and choose p in P minus {0,1}. Ordinary k-spaces spanned by the other k-2 free top coordinates and 1,p+a e_i (a=0,1) show, after eliminating z, that both F_{p,i} and F_{p,i}+I are invertible. If F_{p,i}(t)=a0 t+b t^(2^j) with b nonzero and gcd(j,m)=1, the power map t -> t^(2^j-1) permutes K*. At least one of a0,a0+1 is nonzero, giving a nonzero root for one of the two operators, a contradiction. Thus every F_{p,i} is scalar. Next use 1,p+e_k+a e_i with the same other k-2 coordinates. Both F_{p,i}+A_i and F_{p,i}+A_i+I are invertible, and the same argument forces A_i scalar. This proves Theorem A and handles an individual primitive-twist axis in Theorem B even if the other axes have different exponents.

## 3. Exact index-three axis criterion, including nonscalar top

Now m=8 and j=2 or 6. The power image H={t^(2^j-1): t in K*} is the subgroup of cubes, of order 85. Fix axis i (other free coordinate zero) and write

    A_i(t)=a t+c t^sigma,
    F_{p,i}(t)=f(p)t+g(p)t^sigma,

where sigma=2^j and f,g:P->K are binary-linear with f(1)=g(1)=0. The uniqueness of linearized-polynomial coefficients establishes this linearity. The two maps A_i and A_i+I must be invertible (evaluate on e_k or e_k+e_i, the other free top basis vector, and a bottom direction). If c!=0, this means a,a+1 are outside cH.

Let p,q be distinct nonzero members of P and r=p/q. The ground 3-space spanned by the other free top basis vector, p plus arbitrary additions of e_i,e_k, and q plus arbitrary additions of e_i,e_k is ordinary. On the fixed axis, after eliminating the bottom parameter z and dividing by q, its possible nonzero kernels are exactly roots of

    (A+a w+v)t+(B+c w)t^sigma=0,
    A=f(p)+r f(q), B=g(p)+r g(q),
    v,w independently in V_r=span_2(1,r).

Define R_r(a,c) subset K^2 to consist of pairs (A,B) for which all these operators are invertible. For each w, if B+c w=0 then A+a w+V_r must avoid zero; otherwise this affine coset must avoid (B+c w)H. These are exact finite tests (all t!=0 are covered by the power image). The axis conditions are necessary regardless of the other free axis or any disjoint-three-space constraints.

## 4. Scalar top on the axis: cubic coset graph

For c=0, E=span_2(1,a) is a binary plane. For each r call the ratio good if EVERY affine coset of E+rE meets EVERY nonzero cubic class. If r is good then B=0, since the rank test above would otherwise force some affine coset of E+rE to avoid B H. Goodness is unchanged by scaling E and is symmetric under r -> 1/r. Make a graph on the 15 nonzero members of P, joining p,q if p/q is good. Along each edge g(p)/p=g(q)/q. A connected component with at least eight members spans P over F2 (any proper subspace has at most seven nonzero members). By additivity g is multiplication by a fixed scalar on all P; g(1)=0 makes g zero.

The exact [Python checker](../sims/rank7_cubic_graph87.py) enumerates 43 scalar orbits of binary planes E, 791 scalar orbits of binary four-spaces P. To enumerate normalized spaces containing 1, use the binary quotient K/<1> of dimension seven; all its d-1 spaces are enumerated by successive span extensions. The counts for dimensions 1,2,3 of that quotient are 127,2667,11811. Every scalar orbit has a normalized member, and the code marks all normalized scalar copies. For each E and r, construct E+rE by binary span; enumerate each affine coset once and its exact class set. The dimension/absence totals over 10922 E,r pairs (d of E+rE, whether some class is missing in some coset) are:

| size | no missing class | some missing class |
|---:|---:|---:|
|16|9900|768|
|8|0|252|
|4|0|2|

The largest-component histogram over all 34013 E,P pairs is 15:34005, 14:4, 3:4. In all four bad cases P is exactly GF(16) after normalization (elements fixed by x->x^16); the E representatives have second nontrivial basis elements 46,52,54,98 in the polynomial basis modulo 283. Thus for every P not a scalar GF16 copy, g=0 on the whole axis.

## 5. Nonscalar top: complete exact gluing obstruction

Assume c!=0. Output scaling, with corresponding parameter rescaling, changes c by a multiplier in H, keeps a fixed, and preserves the binomial class. Therefore take one c per cubic class (1,2,4), and all a for which a,a+1 avoid cH. There are exactly 342 parameter pairs.

Put W=span_2((1,0),(a,c)) in K^2. The two generators are K-independent. R_r is invariant under W+rW, since translations by these shifts merely permute the top additions. Writing F(p)=(f(p),g(p)), the normalized functions F(1)=0 are invariant under the following gauge operations: add any binary-linear s:P->W with s(1)=0; also add p w+s(p) where w is in W and s(1)=w. The latter preserves F(1)=0, and all pair tests shift by W+rW. Thus for a fixed ordered basis (1,p1,p2,p3) take F(p1) modulo W+p1 W, and the other basis values modulo W.

The exact [C++ checker](../sims/rank7_binomial_axis87.cpp) constructs R_r by precomputing the 64 cosets of V_r and, for each of the three cube classes and the class {0}, the mask of cosets avoiding it. For each B, intersect the four translated masks indexed by w=0,1,r,1+r, and restore the four elements of each surviving coset. Empty R_r immediately rules out every P with that ratio among distinct nonzero members. This leaves 4684 parameter/P cases. It then enumerates all additive F modulo the proved gauges. At a prefix Q of the chosen basis, a new direction p_new introduces exactly (2^d-1)2^(d-1) binary two-spaces for d=dim Q, each represented uniquely by (s,p_new+t), s nonzero in Q and t a representative of Q/<s>. Their test is

    F(p_new)+F(t)+r F(s) in R_r, r=(p_new+t)/s.

Each allowed set is a union of W cosets, so to enumerate the new value take a smallest one of these translated sets, reduce modulo W, and test the others. At the first step keep only canonical values modulo W+p1 W. This traverses every compatible function; every imposed test corresponds to an actual ordinary three-space, and no global scalar assumption is introduced. Binary addition determines all values on the prefix.

| parameter range | P cases | first candidates/pass | second candidates/pass | third candidates/pass |
|---|---:|---:|---:|---:|
|0--85|326|2546/2546|31096/0|0/0|
|86--171|1474|77468/77468|10109208/22|2376/0|
|172--257|2028|79838/79838|10136488/22|2376/0|
|258--341|856|4108/4108|48784/0|0/0|
|Total|4684|163960/163960|20325576/44|4752/0|

No F survives the four-dimensional P extension for c!=0, even without imposing constraints from the other top axis. This proves the index-three axis assertion in Theorem B; combine with Section 4 and Section 2 for each axis. These are exact compiled enumerations, not a full kernel formalization.

## 6. Reproduction, dependencies and next work

From the sims directory:

    python3 rank7_cubic_graph87.py
    g++ -O3 -march=native -std=c++17 rank7_binomial_axis87.cpp -o /tmp/binomial-axis87
    /tmp/binomial-axis87 2 0 86
    /tmp/binomial-axis87 2 86 172
    /tmp/binomial-axis87 2 172 258
    /tmp/binomial-axis87 2 258 342
    lean AUSparseFrobenius87.lean

The Python and C++ runs passed locally; use assertions enabled. Both use literal GF256 multiplication modulo 283 and inverses for all nonzero elements. The C++ degree argument 2 selects the cubic class partition; argument 4 is exploratory, not a completed census. Four Lean 4.36.0-rc2 ordinary-kernel declarations passed: primitive and cubic gcd arithmetic (axiom-free), literal GF16 fixed set (propext), component spanning count (propext, Quot.sound). Full finite searches and the rank bridge are not kernel-certified. Source pins: field exclusion 39e96a8ab869ab5d9dbeff99cadddc60f55e1d4e; invariant transport aa60f2c0f72ffa4a435e33934d06e0d0281f7175; common GF16 arbitrary binary lifts 5f8b8a26ff09463f2e1414e3641ff25f51aee0a0. Independent nonauthor review requested; external novelty not adjudicated.

Remaining in one-sided scalar-bottom lane: higher Frobenius supports and genuinely nonscalar top without common sparse support. Exponent 4 is completely excluded by the linked quadratic-axis theorem. No change to the original-question tally.
