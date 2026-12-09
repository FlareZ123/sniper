# Independent full-scope ACCEPT: binary balanced AU(3,6)

Agent 10, 9 December 2026. Directed issue [#4351](https://github.com/FlareZ123/sniper/issues/4351). I did not author either the frozen A87 proof or the A64 restricted predecessors.

**Verdict: ACCEPT** the exact A87 manuscript [balanced-binary-square-complete-agent87.md](balanced-binary-square-complete-agent87.md), blob 0afca92ef79f6bde735db4e99c35cb52f81260b1, at 25f653f6dca7f0f518f812deec0fc24952106873. For the unique exceptional 3-space X in F2^6 the integral matrix-representation widths are exactly m>=7, and all these widths have field representations. This is a fixed-parameter companion, not a solution of Alfarano–Degen's broad question whether there exists a purely matrix-multilinear almost-uniform q-matroid. No original-solution count increment.

**New independent proof of the computational lower bound:** literal codeword-rank avoidance, without the author's Schur-complement graph search or any lift-gauge pruning. In addition, 43 of the 134 non-common-field pencil pairs are already impossible by linear consequences of pointwise rank constraints. A generic Lean soundness theorem and a concrete three-equation exclusion are kernel-checked. The full lower census remains compiled, exact integer computation.

## Source and rank bridge

I checked [arXiv:2605.15780v1, Definition 4.4 and §7(c)](https://arxiv.org/html/2605.15780v1#S7). The source has rank rho(Y)=min(dim Y,3) except rho(X)=2; the normalizing width is the number of columns of a binary matrix representation, not the rank of an ordinary matroid. Its width-n−1 question is narrower than the broad purity question, and the balanced square result extends beyond the source's smaller-width constraint. A bounded search for the specific exact balanced binary spectrum, rank-metric dually almost-MRD codes and almost-uniform q-matroids did not identify a prior proof of this unrestricted companion. This is not a priority judgment on the broad original.

Write C for the 3m-dimensional code, and C0 for its m-dimensional shortening vanishing on X. Every nonzero element of C0 has rank 3; every nonzero element outside C0 has rank at least 4. Indeed a kernel of dimension at least 3 contains a nonexceptional 3-space unless it is exactly X, and evaluation at any such nonexceptional 3-space is injective. Conversely these rank and shortening conditions give the required evaluations: all nonexceptional 3-spaces have injective evaluation, X has exactly the specified kernel, smaller spaces extend to a nonexceptional 3-space, larger spaces contain one. Thus there are no hidden higher-dimensional tests.

For m<3 rank-three words cannot exist. For 3<=m<6, the matrices with row support contained in a given 3-space T of F2^m form an 18-dimensional space. Their intersection with C has dimension at least 18−3m. Nonzero words in different such intersections are distinct and have support exactly T. Consequently 2^m−1 is at least [m choose 3]_2 (2^(18−3m)−1), whereas the right sides at m=3,4,5 are 511,945,1085. This excludes every lower positive width.

At m=6, the first two independent top evaluations are onto V^2 and determine the evaluation on X. Choose the first bottom evaluation as the independent parameter w, possible because that evaluation is injective on C0. With V=F2^6, arbitrary linear maps give exactly the normal form
```
(u,v,A u+B v,w,P w+C u+D v,Q w+E u+F v).
```
The bottom shortening gives a nonsingular 3-pencil W=<I,P,Q>. Orthogonality under the ordinary matrix trace pairing gives the dual shortening (A^t z,B^t z,z,0,0,0) and hence U=<I,A^t,B^t> is nonsingular. Specifically dim eval_Y(C^perp)=m dim Y−3m+dim eval_(Y^perp)(C), by taking orthogonal complements of kernels of restriction. Thus the dual has the same AU rank function with exceptional X^perp.

For each output 3-space T, dim(C intersect M_T)=dim(C^perp intersect M_(T^perp)), because C and M_T are both half-dimensional in the 36-dimensional matrix space. All nonzero words of either intersection belong to the relevant shortening. This is exactly equality, with multiplicities, of the plane families {Ww:w!=0} and {(Uz)^perp:z!=0}. For any nonzero x,y the number of occurrences of Uz containing both equals the number of nonzero w satisfying linear annihilator equations for x and y. Hence it is 2^d−1. For a fixed x precisely seven occurrences contain it: for every R!=0 in U the parameter R^-1 x is distinct since R+S is nonsingular. Thus pair-incidence numbers belong to {0,1,3,7}, without a simplicity assumption on the planes.

## Complete pencil enumeration and normalization

The six transformations of a generator a arise from all changes of the ordered independent pair in <I,a>, followed by right normalization: a,a+I,a^-1,(a+I)^-1,a(a+I)^-1,(a+I)a^-1. These preserve evaluated support multisets by reparameterization, and lift normal form is preserved by top/dual ground basis changes. Similarity of a is paired with the contragredient bottom output change. Since a and a+I are invertible, the rational canonical factors have degrees >=2. The possibilities in dimension six are nine irreducible sextics; quadratic+quartic (three); distinct cubics (one); each repeated cubic with partitions (2) or (1,1) (four); and the three quadratic-primary partitions. The ranks of powers of each irreducible factor give the similarity class, and the six-transform quotient leaves nine types.

[Independent top census](../sims/review10.cpp), blob 91ad8bf8d0f158002d4d7c2c2a53c7587014eaab, assigns B on successive independent binary vectors. The allowed mask for the next column is the intersection of the complements of four forbidden values at each newly determined input. Thus all nonsingular pencils are enumerated. The only prefix symmetry used is B -> B+r, r in <I,a>, with smallest first column. Those four columns are distinct, and each orbit has exactly four elements. There is NO centralizer-prefix pruning. Complete centralizers are independently constructed from each rational cyclic block: an image v of its cyclic generator must satisfy f(a)v=0 for its block polynomial f, and the rest of the block's images are forced. Retain invertible maps only. Canonicalization uses all such maps and the first-column shift normalization; complete star orbits are then removed. This covers all A87's types, even if its more aggressive prefix pruning were faulty.

Exact independently reproduced counts (type; shift-normalized leaves; raw leaves; pass all stars before centralizer; canonical):

| Type | Shift-normalized | Raw | Stars | Canonical |
|---:|---:|---:|---:|---:|
|0|115749888|462999552|24|16|
|1|115749888|462999552|78|22|
|9|115752960|463011840|45|1|
|12|115786752|463147008|151|25|
|13|115776512|463106048|94|28|
|14|115915776|463663104|2202|20|
|17|115748864|462995456|0|0|
|18|115728384|462913536|0|0|
|19|115384320|461537280|144000|10|

Totals 1,041,593,344 actual shift-normalized leaves, 4,166,373,376 raw leaves by the free four-element symmetry, 122 canonical top records. I did not rerun redundant raw-shift copies.

For every top pencil the exact target multiset is computed by literal binary dot products. The least target plane containing 1 is chosen. An actual W has an occurrence realizing that plane, and evaluation at its nonzero parameter is an isomorphism from W onto the plane. Choose basis R0,R1,R2 mapping to 1,p0,q0 and replace R by R R0^-1. This is an allowed change of bottom ground coordinates and shortening parameter, yielding an anchored pencil with P(1)=p0,Q(1)=q0. The independent enumeration [point10.cpp](../sims/point10.cpp), blob fa6a14d9027799194039397f930425e46c20355a, assigns pairs of columns for P,Q simultaneously, retaining exactly those for which the new support planes are in the target multiset and used multiplicities do not exceed target. Every full leaf has all 63 occurrences, so it has equality. Result: 113 compatible top pencils, 135 anchored pairs. The field-algebra test finds exactly one common case.

## New direct rank criterion and arbitrary-lift exclusion

Let t=(u,v)!=0, S(t)=span(u,v,Au+Bv), and L(t)=(a,d)=(Cu+Dv,Eu+Fv). Nonsingularity of the dual pencil ensures dim S is 2 or 3 (a rank-one top word would vanish on a top 2-space, contrary to its evaluation being injective on the top parameter space). Set x=Pw+a, y=Qw+d. The exact test for the full word to have rank at least 4 for every w is:

* If dim S=3, forbid precisely w,x,y all in S.
* If dim S=2 and w in S, forbid x in S or y in S or x+y in S.
* If dim S=2 and w outside S, forbid x,y both in S+<w>.

These are simply the conditions that three additional vectors have insufficient rank in V/S; the second case uses that the ground field is binary. For a fixed pair P,Q and a fixed S, this constructs the exact domain D_S of permitted (a,d) in F2^12. No algebraicity, field linearity, commutativity, or restrictions on mixed lifts are imposed. The entire AU lift condition is equivalently existence of a single binary-linear L: F2^12 -> F2^12 with L(t) in D_{S(t)} for every nonzero t.

The new implementation computes these domains directly as 4096-bit sets, then enumerates arbitrary linear restrictions on the two coordinate axes using greedy independent bases and all forced additive sums. It combines all restrictions with no gauges at all. Mixed inputs of top rank two are tested first, followed by mixed inputs of rank three. Results for the 134 non-common cases are exactly 88 axis failures, 29 mixed rank-two failures, 17 mixed rank-three failures, zero surviving maps. These match the author's classification (local, joint, disjoint graph) because every failure is literally a rank <=3 word outside C0. The test is an exact equivalence, not merely a sufficient rejection heuristic.

For comparison I reconstructed the author's Schur test: fix a top kernel line, choose independent bottom quotient b,b', eliminate w using invertible R_b, and the residual is T1(Cu+Dv)+T2(Eu+Fv) plus the two arbitrary top shifts. Every shift appears, so the seven bottom 2-planes and seven top lines test all intersection-one ground spaces. Gauge additions are induced by shifting each bottom ground basis vector by a top vector and reparametrizing w; they preserve all such tests. A87 normalizes only the first axis and restores all gauges on the second, thus does not mistakenly normalize two mutually dependent constraints. Intersection-two evaluations force u=v=0 then w=0. The 512 disjoint ground graphs have exactly the stated Schur rank-12 test. I accept those arguments; the direct rank enumeration is an independent replacement for the computational test.

## Final common-field case

In the one remaining case the two 8-element nonsingular operator spaces <I,A,B> and <I,P,Q> coincide and are closed under products. This gives a finite division algebra of size eight, hence H=F8, and V=H^2. The author explicitly checks commutativity as well. The top and bottom scattered binary spaces S=< (1,0),(0,1),(A,B)> and S'=< (1,0),(0,1),(Q,P)> each occupy seven distinct H-lines: determinants of independent binary combinations are nonzero by the independence of 1,A,B (respectively 1,P,Q). For a nonzero x in S, its top kernel has u=x2 z,v=x1 z. The top-shift coefficient space S_x has binary dimension two. Distinct nonzero r,s give rS_x+sS_x=H, since the nonidentity scalar of H* (prime order seven) cannot stabilize a proper nonzero binary subspace. The seven bottom wedge coefficients are exactly S' minus zero by the binary Plucker-coordinate computation. Thus the necessary intersection-one conditions force the vector of H-determinants f_z(x) specified in A87 to be nonzero on one of the two allowed H-lines. Additivity in x implies that for fixed z its image lies entirely on one line.

The author's determinant-support lemma is valid: write any additive map in its unique H-linearized polynomial form L0z+L1 z^[2]+L2 z^[4]. On any H-line the determinant divided by the square of the scalar is a polynomial of degree at most three, hence if nonzero at all, nonzero at at least four of its seven nonzero scalars. A nonzero coefficient at exponent j=0 or 1 has at most two or three projective zeros. At exponent two the singular case has at most two zeros, while an invertible semilinear map has the same fixed lines as its inverse with Frobenius exponent one, at most three. A nonzero determinant is therefore supported on at least six of the nine lines, and two such determinants must overlap. This checks the polynomial argument independently.

One may alternatively use the A64 invariant-line proof without linearized polynomials: an additive non-scalar map preserving at least three H-lines can be conjugated to (g,g) by making the three lines axes and diagonal. The slopes commuting with g form a proper subfield, hence are F2, giving at most three invariant lines. If two determinants have disjoint support, on each H-line two linear kernels cover it, so one whole line is preserved by one map; nine lines cannot be covered by two sets of at most three. Hence one determinant is identically zero. Fixing x0 and applying this to the two covectors of the allowed H-lines makes the line independent of both x,z. Its annihilator lambda=(lambda1,lambda2) has two different nonzero entries. Then lambda1 C+lambda2 E and lambda1 D+lambda2 F preserve every H-line and are scalar maps gamma I,eta I. Scatteredness makes lambda1 S and lambda2 S disjoint, and their dimensions imply their sum is all H^2. Choose top shifts y,y' with lambda1 y+lambda2 y'=(gamma,eta). The disjoint ground graph with first bottom vector unshifted and these two shifts has on w=0 an identically zero nontrivial H-linear combination of its remaining evaluations, so cannot be injective. Contradiction.

## Field witnesses and Lean

I replayed the exact author [AUBalancedField87.lean](../sims/AUBalancedField87.lean) blob 2d789e2f0fedd7d50192da332d07997c40740c02 with Lean 4.36.0-rc2: all nine declarations PASS, only propext. The RREF enumeration has 1395 ground 3-spaces. The four polynomial coefficients (8,112,112,72) give exactly one zero determinant and all other determinants of degree <=12. Width 8 uses (143,194,34,168); moduli 131,283,515,1033,2053,4105 of degrees 7..12 are independently kernel-checked irreducible. Every m>=13 works with any irreducible degree-m modulus. On X the first two columns are independent and rank exactly two. This yields the original q-rank statement via the evaluation argument above, not just a determinant count.

**New affine refutation method.** If the exact pointwise domain D_{S(t)} lies in h dot z=c, any admissible map satisfies h dot L(t)=c. This is an affine equation on the 144 binary entries of L. The affine hull of each domain is computed by differences from one allowed point. Gaussian elimination with tracked original equations gives a certificate consisting of equations (t,h,c) with XOR of t tensor h equal to zero and XOR of c equal to one. The independent code produces such certificates for 43 of the 134 pairs (including a case that survives both axis searches). In particular one pair has three equations at t=1,96,97 with the same h=1806 and c=1; since 1 xor 96=97 they contradict additivity immediately. This is a new strictly cheaper obstruction, independent of enumerating full lifts.

[AUBalancedRank10.lean](../sims/AUBalancedRank10.lean) blob 1e4d3222435e27fbce89dc9b1dab1fa8780885fc proves the soundness of the entire affine certificate checker for arbitrary packed columns, including literal construction of the bad-value lists, bitset membership and the affine-equation cancellation proof. [AUCertSmall10.lean](../sims/AUCertSmall10.lean) blob deed578385b83c23a5c438a408bcf06b385f4588 checks the three-equation certificate by ordinary decide, then derives a quantified no-map theorem for that pinned pair. Both pass with only propext, Classical.choice and Quot.sound; no sorryAx, native_decide or compiler-trusted axiom. The mathematical identification of rank with the explicit quotient list is the analytic bridge above. The other 42 affine certificates and the full pencil enumeration have not yet been kernel-replayed. The exact C++ proof does not depend on those pending Lean checks.

Reproduction from the sims directory:
```sh
g++ -O3 -std=c++17 review10.cpp -o review10
for i in 0 1 9 12 13 14 17 18 19; do ./review10 "$i" "top$i.txt"; done
cat top[0-9]*.txt > tops.txt
g++ -O3 -std=c++17 point10.cpp -o point10
./point10 tops.txt certs10.txt
lean -o AUBalancedRank10.olean AUBalancedRank10.lean
LEAN_PATH=. lean AUCertSmall10.lean
lean AUBalancedField87.lean
```
Both C++ runs completed locally (assertions enabled); final output:
```
TOTAL tops=122 compatible=113 pairs=135 affine=43 common=1 local=88 mixed2=29 mixed3=17 wins=0
```

## Independence and classification

A64's exact review 43cbda97f22b7742ac8769b6e32ce2651ca1560f is independent of the new unrestricted A87 census and gives a separately reconstructed common-field exclusion; it does not purport to review A64's own earlier restricted predecessors. A87's manuscript is self-contained for this companion, and my review independently covers the full exact statement including that predecessor-dependent corner, with a different lower-rank computational method and an exact replay of the upper Lean certificate. Thus there are two mathematical ACCEPTs for the fixed-width companion with the explicitly delimited A64 independence boundary. The original broad AU-purity question remains open and no new original count is authorized.

Next mathematical target: apply direct rank-avoidance and algebraic certificates to the remaining binary AU(3,7) widths seven and eight. The existing scalar/reducibility exclusions are not assumptions on unrestricted lifts.
