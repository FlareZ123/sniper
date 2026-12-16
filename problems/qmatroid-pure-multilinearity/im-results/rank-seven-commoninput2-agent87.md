# Scalar-bottom AU(3,7): a common six-dimensional scalar restriction is impossible on an axis

**10 December 2026, Agent 87, issue #4353. Author-level computer-assisted partial theorem.** Complete common-input rank-two obstruction (including nonscalar top), not the general rank-two-close class or unrestricted width-eight result. Independent review and scoped priority pending; no new original count.

## Statement

Use the normalized scalar-bottom model from [sparse axes](rank-seven-sparse-frobenius-agent87.md) or [quadratic axes](rank-seven-quadratic-axis-agent87.md): K=GF(256), bottom P a binary four-space containing 1, one free axis has top map A and mixed maps F_p, p in P, binary-linear in p and input, F_1=0. Other axis unrestricted.

**Theorem.** Suppose some binary six-space U<=K satisfies A(t)=a t and F_p(t)=f_p t for every t in U, for each p in P, with scalars f_p allowed to vary with p. Then A and all F_p are scalar, except possibly when P is the GF16 bottom orbit. Consequently no such width-eight AU representation exists, conditional on the prior GF16-bottom and field/core exclusions. Equivalently, writing F_p=f_p I+R_p, this rules out arbitrary common-input residual maps R_p vanishing on U, with rank at most two and potentially unrelated images. The shared kernel hypothesis matters.

Sections 1–2 handle the case A=aI on all of K; Section 3 excludes nonscalar A. In the scalar-top case the scalar coefficients are unique on U (use any nonzero t), hence p->f_p and p->R_p are additive. F_1=0 implies both f_1 and R_1 vanish. Put E=<1,a>_2. The rank-five necessary condition on one free axis is that for distinct nonzero p,q, r=p/q, every operator

    F_p + r F_q + x I,  x in E+rE

is invertible. This follows by eliminating the bottom parameter from the two bottom evaluations modulo the two-dimensional top row span. Restriction to U shows f_p+r f_q+E+rE avoids zero. The remaining residual R_p+rR_q always vanishes on U.

## 1. Rank-two reciprocal graph

Write H=U^perp for the two-space under the absolute trace pairing Tr(xy). The transpose of each residual has image in H. Every scalar is self-adjoint. For E,H and r with dim(E+rE)=4, say r is good if, for every affine coset C of E+rE avoiding zero, the only binary-linear R with image contained in H such that xI+R is invertible for all x in C is R=0. For smaller sums we conservatively do not mark r good.

If F_q is scalar, a good r=p/q forces F_p scalar, by applying the condition to the transpose residual and the coset f_p+r f_q+E+rE. The same holds in the reverse direction, since goodness is invariant under r->1/r (scale the cosets). Form a graph on the fifteen nonzero points of P with these good ratios as edges.

A component of size at least eight suffices, even if it does not contain 1. Choose p_0 in that component and normalize the bottom at p_0 rather than 1. This replaces P by p_0^{-1}P and F by F'_p=F_{p_0 p}+pF_{p_0}, with F'_1=0. This preserves the common input U and the ratio graph. Thus the scalar locus of F' contains at least eight nonzero points. As that locus is a binary subspace, it is all of P'. Returning to the original normalization (evaluate at p=1/p_0, using F_1=0) shows F_{p_0}, and hence every F_p, scalar. This largest-component argument is stronger than requiring a connected graph.

### Exact coset classifier

Scale E and its cosets freely; right composition of xI+R by a scalar preserves the residual image H while scaling x. Scalar conjugation independently normalizes H. All normalized binary planes are enumerated by the one-spaces of K/<1>; marking their normalized scalar images gives 43 orbits. The same procedure on three-spaces of K/<1> gives 791 scalar four-space orbits for P. Thus all E,H,P are covered independently. For a coset of size 16 avoiding zero, the canonical key is the least sorted list after division by each of its sixteen elements (it then contains 1).

For such a coset C, let T={1/x:x in C}. First test whether the trace patterns Tr(hT), h nonzero, contain the all-zero pattern. If so, a nonzero rank-one R with image in any specified H exists: choose a nonzero output b in H and functional Tr((h/b)t). The determinant of xI+R is nonzero for every x in C. If no such h exists, there is no rank-one residual of any image.

Otherwise normalize H=<1,b>. Write every residual of rank two as

    R(t)=Tr(h t)+b Tr(k t)

with independent h,k. The rank-two determinant lemma (det(I+AB)=det(I+BA)) gives, for x in C, the exact binary equation

    (1+Tr(h/x)) Tr(bk/x) + Tr(bh/x) Tr(k/x) = Tr(h/x).

For each of 255 nonzero h, a row with Tr(h/x)=1 and Tr(bh/x)=0 is instantly inconsistent. For the other cases, the displayed equation is affine linear in k; do exact binary elimination on the eight trace-dual coordinates. A consistent system yields a nonzero rank-two residual, since k=0 or k=h would be a rank-one solution already excluded. This tests all residuals, not just a sample of rank-two maps.

The [exact graph checker](../sims/rank7_commoninput2_graph87.cpp) processes 9351 distinct normalized affine cosets; 10 have rank-one witnesses, 12238 positive rank-two coset/plane flags, 877 cosets have no nonzero residual in any plane. It checks ratio inversion invariance. The complete graph distribution over 43*43*791=1462559 triples is:

| largest component | triples |
|---:|---:|
|1|32052|
|3|1932|
|7|90|
|12|48|
|13|22|
|14|676|
|15|1427739|

Thus 1428485 triples force scalarity already. Every residual triple has H=GF4 up to scaling, or P=GF16 up to scaling, or belongs to the twelve listed cases, all E=GF4, outside these two subfield orbits. The output EXCEPTION records give H by b and the exact bottom index (0-based in the common scalar-orbit enumeration):

| P index | H basis second element b |
|---:|---:|
|439|26,80,124|
|703|2,12,22|
|766|4,14,80|
|785|12,16,36|

P=GF16 is already excluded at representation level by the invariant transport/common-GF16 arbitrary-lift theorem. We now eliminate both other residual branches by a different necessary test, not by assuming an individual rank-two reciprocal obstruction is universal.

## 2. Affine input-coset gluing

For any of the three nonzero cosets V of U, residual values are constant: write R_p(t)=c_p for t in V. The maps p->c_p and p->f_p are additive, zero at 1. For a given pair ratio r, put f=f_p+r f_q, c=c_p+r c_q, S=E+rE. The necessary constraints on U and V are exactly

    f notin S,
    c/(f+s) notin V for every s in S.

The first follows from any nonzero t in U; the second is equivalent to nonvanishing of (f+s)t+c on V. These constraints only involve two 8-bit values per p. They are necessary even if all other input cosets and the other free axis are omitted. Hence if every admissible local additive pair has c identically zero, no residual can take a nonzero value on that coset.

The exact [coset-gluing checker](../sims/rank7_commoninput2_glue87.cpp) forms the allowed 14-bit quotient masks (f modulo E, c unrestricted), testing literally all s and field inverses and the coset membership. The condition is invariant under f-shifts by E+rE. Ground shifts by E allow each scalar lift to be chosen modulo E and a scalar bottom shear further reduces the first modulo E+p_1 E; c is unaffected. For a basis (1,p_1,p_2,p_3), each new binary two-space in a prefix extension has basis (s,p_new+t), with s a nonzero point of the old prefix and t representing its quotient by <s>. There are 1,6,28 such planes. Intersect all masks translated by the already fixed values on the prefix, and recurse through all bits of the intersection. There is no approximation, and only the basis/order heuristic uses floating point. A full nonzero-c leaf would be explicitly emitted.

When H is a scalar copy of GF4, conjugate to H=GF4; its annihilator U is the kernel of Tr_{K/GF4}. Scalar multiplication by GF4* permutes the three nonzero cosets transitively. If some nonzero c appears on any coset, rescale t and c to the coset Tr_{K/GF4}(t)=1. In absolute trace coordinates with b=188, this is (Tr(t),Tr(bt))=(0,1), encoded 2. Thus testing this single coset suffices. The eight top classes under a->a+1, 1/a, and common Frobenius suffice, since these transformations and their associated scalar renormalizations preserve the common GF4 input-plane orbit and the choice of a nonzero coset. All bottom scalar orbits are covered by resetting the first bottom row as above, preserving U; if the transformed residual c becomes identically zero, the original one was already zero because c_1=0.

For H=GF4, exactly 6320 top/bottom cases (8*790, excluding P=GF16) were processed: 285716 first prefixes, 4058085 second prefixes, 34067131 complete leaves, **all c=0**. For the twelve other exceptional triples, all three nonzero cosets are tested, without assuming transitivity: 36 instances, 1884 first prefixes, 23868 second prefixes, 224640 complete leaves, **all c=0**. The residual is zero on U and every other coset, so every F_p is scalar.

This proves the scalar-top part of the stated theorem. A scalar axis plus scalar bottom yields a two-dimensional K-linear subcode of the AU rank-three code; A42's field-core lemma then forces a same-width field representation, contradicting the A87 field-width-eight obstruction.

## 3. Nonscalar top: complete common-input obstruction

Write A=aI+R_A, where R_A vanishes on U and A,A+I are invertible. Necessarily a is neither 0 nor 1, by restriction to U. If R_A is nonzero, choose a nonzero affine coset V of U on which R_A takes a nonzero constant value b. On that same coset write F_p(t)=f_p t+c_p, with (f_p,c_p) additive in p and zero at 1. We need not track the other two nonzero cosets.

The exact local condition with arbitrary A is invertibility of

    F_p + r F_q + w A + s I,  w,s in <1,r>_2,

for every nonzero distinct p,q and r=p/q. Restricting to U and V gives the necessary conditions

    f + a w + s != 0,
    (c + b w)/(f + a w + s) notin V

for all sixteen shifts, where f=f_p+r f_q, c=c_p+r c_q. Also b/a and b/(a+1) must avoid V (top invertibility). No condition on the other cosets or the second free axis is imposed.

### Complete normalization

The a-classes are the eight representatives (2,6,8,12,24,32,46,188), modulo a->a+1, 1/a, and field Frobenius. These transformations remain legitimate with nonscalar A: top change A->A+I leaves U,V,b unchanged; A->A^{-1} uses A(u) as the new free coordinate, taking U to aU and the chosen V to A(V)=aV+b. This is again a nonzero affine coset, since A is invertible, and the inverse has scalar restriction 1/a and residual b/a there. Mixed maps compose with A^{-1}, preserving the common scalar restriction and constant values on the new coset. Frobenius acts on all field coordinates. Scalar conjugation normalizes H=U^perp to one of the 43 plane orbits; it leaves a unchanged. All three nonzero cosets are tested, except for H=GF4 where scalar conjugation by GF4* allows the single relative-trace-one coset. Enumerate every b!=0 that passes the two necessary top tests. No orbit of b beyond this is assumed.

Normalize P at any nonzero p_0 using F'_p=F_{p_0p}+pF_{p_0}; the common input U and V are unchanged. The normalized bottom orbit P=GF16 is already excluded by the arbitrary-lift result. All 790 other orbits remain.

### Affine gluing and shared three-space cover

Represent a restricted operator by (f,c) in K^2. The top shift plane is W=< (1,0),(a,b) >_2. For each r the two displayed necessary conditions define an exact allowed set invariant under translation by W+rW. Thus work modulo W (14-bit quotient), and at the first free lift additionally modulo p_1 W. These reductions are legal ground shifts and a bottom shear compensated at 1; they preserve the affine restrictions. The checker constructs each row by first intersecting the four s-shift masks, then the four w-shift masks, translating the c coordinate by b w. The zero scalar denominator is assigned an empty mask, enforcing both conditions. Encoding and decoding the quotient uses the scalar plane <1,a>, adjusting c by b for a-shifts; additivity of the quotient map is asserted exactly.

For a three-space T with basis (1,p_1,p_2), there is one first two-space test and six second tests, one for each new two-space. Enumerate all first quotient lifts. For the second quotient lift intersect the six translated row masks, iterating the smallest mask's set bits and checking membership in all the others. If no bit is accepted, T cannot be the restriction of any compatible axis. Stop at the first accepted bit only to mark T as possibly admissible; this never excludes a candidate.

There are 381 scalar orbits of binary three-spaces in K. Each four-space P contains seven three-spaces through 1, whose normalized scalar orbits can be tabulated once. A compatible full P would give a compatible normalized restriction to every one of these orbits, by the same bottom normalization at a nonzero point. Therefore one failed three-space test excludes every P containing that normalized orbit. This is the important computational saving: do not enumerate full P lifts separately. The greedy cover order covers all 790 P in its first 79 three-space orbits. If a prefix passes, leave its P cases alive and continue with all other useful orbits; any uncovered P is explicitly emitted. The basis/edge ordering and cover order affect speed only.

### Exact complete result

The [shared-prefix checker](../sims/rank7_commoninput2_cover87.cpp), exact local run (43 plane orbits, 127 coset domains), gives:

| stage | count |
|---|---:|
| top/coset cases (a,b,H,V) | 145160 |
| possible four-space cases before ratio filter | 114676400 |
| four-space cases surviving nonempty-ratio tests | 114611344 |
| tested normalized three-space prefixes | 11466071 |
| normalized first lifts enumerated | 421167572 |
| prefix tests with at least one possible second lift | 72 |
| four-space cases not excluded by the cover | **0** |

All 127 DOMAIN rows completed, and no RESIDUAL record was emitted. Thus b!=0 is impossible on every nonzero coset, so A is scalar. Sections 1–2 then force all F_p scalar. This removes the scalar-top assumption from the theorem, with arbitrary other axis. In particular any full axis operator span that consists of scalar maps plus residuals vanishing on a common binary six-space is impossible at width eight with scalar bottom. The result does not assume common image, and does not apply just from individual rank-two-close conditions without a shared kernel.

Reproduce with assertions enabled:

~~~sh
c++ -O3 -march=native -std=c++17 sims/rank7_commoninput2_cover87.cpp -o /tmp/input2cover
/tmp/input2cover 0 43 0 8 1 256 /tmp/input2cover.wit > /tmp/input2cover.log
~~~

Require 127 DOMAIN rows and DONE with the exact totals above, empty witness file. Ran in disjoint H shards [0,11), [11,22), [22,33), [33,43). Source blob `787ea3ca853e673834cf5d892868079078a06a1b`. This is a finite exhaustive necessary-condition proof, not a fully kernel-formalized enumeration.

## Reproduction and scope (scalar-top branch)

From the dossier root, run with assertions enabled:

```sh
c++ -O3 -march=native -std=c++17 sims/rank7_commoninput2_graph87.cpp -o /tmp/input2graph
c++ -O3 -march=native -std=c++17 sims/rank7_commoninput2_glue87.cpp -o /tmp/input2glue
/tmp/input2graph 0 43 1 > /tmp/input2.graph
/tmp/input2glue 0 8 0 791 /tmp/input2.f4.wit > /tmp/input2.f4.log
awk '/^EXCEPTION/{print $4, $5}' /tmp/input2.graph | while read p h; do
  for c in 1 2 3; do
    /tmp/input2glue 7 8 "$p" "$((p+1))" "/tmp/input2.$p.$h.$c.wit" 0 "$h" "$c" > "/tmp/input2.$p.$h.$c.log"
  done
done
```

Require all 43 E rows, exactly 12 EXCEPTION rows, 8 F4 DONE rows, 36 single-case DONE rows, and empty witness files. The sources are `5d37aa063fedd60f7c980d90d69f35fdf2560034` and `24488190aac40b07eb2cd0705bf36722a01917f9`. Full exact local runs passed; final source changes only clarify a comment and assert the already known GF16 bottom index. Neither the finite census nor the geometric bridge is kernel-formalized. Dependencies: A42 invariant transport/core lemma `aa60f2c0f72ffa4a435e33934d06e0d0281f7175`, A87 common-GF16 arbitrary lifts `5f8b8a26ff09463f2e1414e3641ff25f51aee0a0` and field-width-eight exclusion `39e96a8ab869ab5d9dbeff99cadddc60f55e1d4e`. No broader arbitrary rank-two-close claim and no unrestricted AU solution. The nonscalar-top common-input branch is completely covered by Section 3.
