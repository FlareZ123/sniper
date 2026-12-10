# Scalar-bottom AU(3,7): complete scalar-top rank-two-close mixed-axis obstruction

**10 December 2026, Agent 87, issue #4353. Author-level computer-assisted restricted theorem; no original-question count.**

## Statement

Let K = GF(256), and consider the normalized scalar-bottom one-axis model in [the previous span-at-most-two theorem](rank-seven-ground2-agent87.md). Let A=aI, a not in {0,1}, and let p -> F_p be binary-additive on a binary four-space P containing 1, with F_1=0. Suppose every mixed map F_p differs from a scalar f_p I by a binary operator R_p of rank at most two. The other free axis may be arbitrary.

**Theorem.** No such width-eight AU representation exists, conditional on the earlier field/core, GF16-bottom, common-input/image, and residual-span-at-most-two results. The new span-three obstruction below is unconditional in the stated normalized local model. It does not depend on the earlier support classification or compression-space obstruction.

Indeed the scalar decomposition is unique and additive, since a nonzero scalar has rank eight whereas the sum of three residuals has rank at most six. The residual span has dimension at most three because R_1=0. Span at most two was excluded previously. For dimension three the map P/<1> -> span R is an isomorphism: every nonzero quotient direction has a nonzero residual and the three residual basis elements are independent. We now exclude that case.

## Normalization and coverage of prefixes

Write E=<1,a>. The necessary local condition for any distinct nonzero p,q in P is that

    (f_p + r f_q + s) I + R_p + r R_q

be invertible for every s in E+rE, where r=p/q. The scalar term never vanishes since the residual sum has rank at most four. The condition depends only on the two-space <p,q>: changing its basis is equivalent to multiplying the corresponding operator by a nonzero scalar and reparametrizing the shifts.

Top basis changes a -> a+1 or a -> 1/a (the latter composes the mixed maps on the right by scalar 1/a), and field Frobenius preserve the assumptions and all necessary tests. There are exactly eight top classes, enumerated by the orbit closure, with representatives 2,6,8,12,24,32,46,188 in the polynomial basis modulo x^8+x^4+x^3+x+1. The bottom parameter is not reduced to scalar orbit representatives: all actual spaces containing 1 are covered. We may choose scalar lifts modulo E for every basis direction, and the first lift modulo E+pE by a compensated scalar shear. Concretely replace f_y by f_y + y b + lambda_y where b is in E, lambda is binary-linear into E, and lambda_1=b. This keeps F_1=0 and does not change any residual or any shifted operator family.

Call an even representative p of a nonzero class of K/<1> generic when dim(E+pE)=4. The only nongeneric classes are the classes of a, 1/a, and 1/(a+1). For a in GF4 these coincide; otherwise all three are distinct and independent: a nontrivial equality of two classes would give a quadratic root in GF4, and the sum of the three being 0 or 1 would give a root of x^3+x^2+1 or x^3+x+1, irreducible over F2 and impossible in GF256. Thus the special classes in P/<1> are an independent subset. There is a nonzero binary functional on P/<1> taking value 1 on each of them (if the subset is empty take any nonzero functional). Its kernel is a two-space all of whose nonzero directions are generic. Equivalently P contains a prefix T=<1,p,q> with p,q,p+q generic. The checker also verifies this coverage explicitly for every one of the 11,811 actual four-spaces through 1 for each top class, including GF16. The canonical enumeration of the 2,667 actual three-spaces through 1 uses even p,q with p<q<p XOR q. For each generic prefix, span-three injectivity requires nonzero R_p,R_q,R_p+R_q.

## Exact rank-one/two classifier

For a generic direction p, put C=f_p+E+pE, a sixteen-element affine coset avoiding zero. We need all nonzero rank <=2 maps R such that xI+R is invertible for every x in C. Work over the binary field with the absolute trace pairing, which is nondegenerate. A rank-one map, after scalar conjugation normalizing the image to <1>, is R(t)=Tr(ht), h!=0. Its invertibility criterion is exactly Tr(h/x)=0 for all x in C. A rank-two map, after scalar conjugation, has image <1,b> where b runs through the 43 plane-orbit representatives obtained by b -> b+1 and b -> 1/b. It is R(t)=Tr(ht)+b Tr(kt), h,k nonzero distinct. Write t=1/x. A kernel vector of xI+R lies in <t,bt>; the two-by-two determinant is nonzero exactly when

    (1+Tr(ht)) Tr(bkt) + Tr(bht) Tr(kt) = Tr(ht).

This binary equation is affine linear in k for fixed h. Enumerate h!=0; if Tr(ht)=1 and Tr(bht)=0 for any t discard immediately; otherwise eliminate the linear system and enumerate all k!=0,h satisfying the resulting pivots. These are all normalized rank-two maps. The code directly checks each returned matrix's rank and every shifted matrix rank. To cache affine cosets, divide C by d in C to get the lexicographically least sorted coset; replace a returned R' for C/d by R' composed on the right with multiplication by d, thus multiplying h,k by d. This gives exactly the normalized maps for C. Take all scalar conjugates and deduplicate to get an actual-map set.

## Prefix gluing, then extension

For each generic T=<1,p,q>, enumerate f_p modulo E+pE and f_q modulo E; their nonzero cosets and the sum-direction coset are necessary. Check the four remaining plane scalar cosets at (p+eps,q+delta) for eps,delta in {0,1}. Simultaneously conjugate both maps to put R_p in its normalized image representative; let R_q=c R'_q c^(-1), where R'_q is from the normalized list. If either map is rank one, consider all 255 values of c. Otherwise a rank-at-most-two sum of two rank-two maps requires their image planes or their row planes to intersect nontrivially: if both pairs are disjoint, the combined row map onto a four-dimensional direct sum is surjective, and the direct-sum image has rank four. Thus c belongs to the union of (at most nine) ratios of nonzero image elements and (at most nine) ratios of nonzero trace-row coefficients, remembering that scalar conjugation acts on the latter by c^(-1). This is only a necessary filter. Test actual matrix R_p+R_q for membership in the nonzero local rank-at-most-two set for p+q, and all four remaining planes for exact rank eight of every shifted operator.

Across eight top classes, 19,971 generic prefixes, 9,700,568 scalar choices surviving the local-list and scalar filters, 73,066,045 normalized map pairs, 738,480,622 relative-conjugation trials and 2,646,771 actual local sum-compatible trials, only 12 records survive all seven planes (four distinct records, each emitted three times owing to image normalization redundancy). They all have a=12. No restriction on row or image support was used.

For each of those records enumerate the 31 possible four-space extensions P of T. Choose one even generic representative z in the nonzero coset modulo T: there are four even representatives and at most three nongeneric quotient classes in the whole field. Enumerate f_z modulo E. For each of the 28 new two-spaces require its scalar coset to avoid zero. For each nonzero rank-one/two R_z in its actual local list, test that R_z, R_z+R_p, R_z+R_q, R_z+R_p+R_q are all nonzero of rank at most two (the other three directions were already checked). Finally test every shift on every new plane exactly. All 372 extension cases, 3,072 scalar lifts and 838,185 last-map candidates fail (6,141 satisfy the four residual rank/nonzero tests, zero satisfy the required invertibility conditions). No residual-span-three solution exists. Combining with the previous dimension-at-most-two obstruction gives the theorem.

## Exact reproduction

[Code](../sims/rank7_rank2_glue87.cpp), blob `78817f9cd0e6b83d51baa8b63f1176168887753f`. It reuses field/shift definitions from [compression code](../sims/rank7_compression_glue87.cpp), blob `a31f39ef0f4d84d41442aae56d1b47d027392560`. Neither uses external libraries or floating arithmetic. From the dossier root, with assertions enabled:

~~~sh
c++ -O3 -std=c++17 sims/rank7_rank2_glue87.cpp -o /tmp/rank2glue
for i in 0 1 2 3 4 5 6 7; do
  /tmp/rank2glue "$i" 0 2667 /tmp/rank2-$i.wit
done
cat /tmp/rank2-{0,1,2,3,4,5,6,7}.wit > /tmp/rank2-all.wit
/tmp/rank2glue extend /tmp/rank2-all.wit /tmp/rank2-final.wit
test ! -s /tmp/rank2-final.wit
~~~

Exact local outputs:

~~~text
NC_PREFIX 2 0 2667 T 2481 scalar 1240327 normpairs 9076887 relatives 88069197 local 311016 cross 0 leaves 0
NC_PREFIX 6 0 2667 T 2481 scalar 1287088 normpairs 8917376 relatives 87511798 local 287424 cross 0 leaves 0
NC_PREFIX 8 0 2667 T 2481 scalar 1188725 normpairs 10032685 relatives 99156473 local 384957 cross 0 leaves 0
NC_PREFIX 12 0 2667 T 2481 scalar 1110536 normpairs 8558708 relatives 88021224 local 316068 cross 12 leaves 12
NC_PREFIX 24 0 2667 T 2481 scalar 1156861 normpairs 9336995 relatives 90689936 local 337720 cross 0 leaves 0
NC_PREFIX 32 0 2667 T 2481 scalar 1132371 normpairs 8257848 relatives 87447815 local 245997 cross 0 leaves 0
NC_PREFIX 46 0 2667 T 2481 scalar 1144804 normpairs 9184626 relatives 93759960 local 338453 cross 0 leaves 0
NC_PREFIX 188 0 2667 T 2604 scalar 1439856 normpairs 9700920 relatives 103824219 local 425136 cross 0 leaves 0
EXTEND_RANK2 inputs 12 spaces 372 scalar 3072 candidates 838185 rankok 6141 leaves 0
~~~

The four distinct surviving prefixes (a,p,q,f_p,f_q,R_p,R_q), encoded by little-endian bytes of the columns of the binary matrix, are:

~~~text
12 6 40 16 180 13672085146449329408 3038414622167017984
12 10 54 162 118 72547687337033916 4195826168907169963
12 102 182 16 20 13672291566884749756 12370045310489760058
12 120 186 32 246 13672291854618574268 5497852811377200329
~~~

Each is emitted exactly three times, and the final witness file is empty. This is a finite exhaustive exact computation, not a kernel-formalized proof. Independent review and scoped priority remain pending. The theorem covers every scalar-top rank-at-most-two-close mixed axis, not arbitrary nonscalar top, rank-three-close maps, or nonscalar bottom. No original-question count.
