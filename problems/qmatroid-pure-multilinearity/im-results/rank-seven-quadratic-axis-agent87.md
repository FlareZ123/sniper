# Binary AU(3,7), width eight: complete one-sided quadratic-Frobenius axis exclusion

**Status (10 December 2026): author-level computer-assisted companion theorem.** Independent mathematical review and scoped priority pending. No new original-problem count. This completes the one-sided scalar-bottom j=4 lane of #4353, including arbitrary GF(16)-linear top operators and without any restriction on the other free axis.

## Model and statement

Write K=GF(256), L=GF(16), conjugation bar(t)=t^16, N(t)=t bar(t). Suppose a binary rank-three AU(3,7) width-eight additive matrix representation has scalar exceptional shortening (a K-line). Normalize the ground coordinates by the exceptional binary 3-space X and its 4-dimensional complement P<=K with 1 in P. Codewords are parametrized by (u,v,z) in K^3, with top rows

    u, v, A(u)+B(v)

and bottom evaluations at p in P

    p z + F_p(u)+G_p(v),  F_1=G_1=0,

where F and G depend binary-linearly on p, and all operators are binary-linear. This is the normal form of [the sparse axis paper](rank-seven-sparse-frobenius-agent87.md). A and A+I must be invertible. Every word with (u,v) nonzero must have binary row rank at least five: otherwise its kernel contains a 3-space other than X. Conversely, an exceptional shortening word with (u,v)=0 and z nonzero has rank four and kernel exactly X.

**Theorem.** No such representation has a normalized axis with A=aI+c bar and F_p=f_p I+g_p bar for all p, where bar is the quadratic Frobenius of K/L. The other axis B,G is arbitrary binary-linear. The assertion includes the fully scalar axis case c=g=0, using the previously established width-eight field obstruction and core-extension lemma (see dependencies below).

## 1. Exact single-axis criterion

For (u,v)=(u,0), u nonzero, the top row span is E_u=<u,A(u)>_2, of dimension two. The projected map p -> pz+F_p(u) modulo E_u must have kernel of dimension at most one. For each distinct nonzero p,q, r=p/q, this is equivalent to invertibility of all sixteen operators

    F_p + r F_q + w A + s I,  w,s in <1,r>_2.

Indeed a collision of the two E_u cosets occurs exactly when one of these operators kills a nonzero u. This criterion applies also to nonscalar A. In the 16-bit coefficient pair (a,c), identifying t -> at+c bar(t), invertibility is exactly N(a)!=N(c). If both coefficients are nonzero, a nonzero kernel would require bar(t)/t=a/c, whose image is the norm-one group of order seventeen; the zero-coefficient cases satisfy the same criterion. Thus all tests are finite integer arithmetic in the field with modulus x^8+x^4+x^3+x^2+1 (decimal 283).

### Normalization, exhaustive coverage

* Scalar-conjugation of all output and free input parameters changes c by a norm-one multiplier without changing a. The top-basis changes A -> A+I and A -> A^{-1}, and simultaneous field Frobenius, preserve the class. Inversion is valid since the new free coordinate on v=0 is A(u), with first-axis maps composed with A^{-1}; the second axis remains arbitrary. Explicitly (a,c)^{-1}=(bar(a),c)/(N(a)+N(c)). The resulting normalized top orbit representatives consist of 8 scalar values (2,6,8,12,24,32,46,188), followed by 91 nonscalar values.
* Replacing P by p_0^{-1}P and resetting the first bottom row by a shear preserves the form (new F_p=F_{p_0 p}+pF_{p_0}, with z adjusted and rescaled). The quotient K/<1>_2 gives all four-spaces containing 1 by enumerating every three-space in F_2^7. Multiplication by the inverse of each nonzero member then marks every normalized scalar-equivalent space. Exactly 791 representatives remain.
* Set W=<I,A>_2, dimension two. Adding W-valued binary-linear maps vanishing at p=1 to F is a ground-basis shift; adding pD for D in W and compensating at p=1 is a shear of z. All constraints are invariant under these transformations. Therefore each free lift is in the 14-bit quotient of coefficient pairs by W; the first lift is further reduced modulo W+p_1 W. For scalar A, the first nonzero nonlinear coefficient is normalized by scalar conjugation to the smallest element of its norm class. This preserves all previous scalar coefficients and the quotient gauges. There is no restriction on the remaining coefficients.
* Fix any selected ordered basis (1,p_1,p_2,p_3) of a representative P. On extending a dimension-d prefix Q by the next basis vector p_d, every new binary 2-space has a unique basis of the form (s,p_d+t), where s is its unique nonzero intersection point with Q and t runs through representatives of Q/<s>. Their numbers at d=1,2,3 are 1,6,28. For each new pair, the allowed value of F_{p_d} is a translate of the precomputed exact quotient mask for r=(p_d+t)/s. Intersect every mask and recurse on every remaining quotient value. The choice of basis/order is a heuristic only, not a pruning step. The masks use bit permutations for XOR translations; no numerical approximation enters acceptance.

The exact C++ program [quad_axis87.cpp](../sims/quad_axis87.cpp) performs these steps. It records scalar leaves separately (their K-linear core is impossible by the dependencies) and emits every normalized nonscalar leaf as a witness line.

## 2. Arbitrary second-axis pointwise extension

A necessary test uses just the value v=1, so it does not assume linearity over L, or any special form of B or G. Put b=B(1), beta_p=G_p(1), beta_1=0; beta is binary-linear on P. For each u in K, define

    E(u)=<1,u,A(u)+b>_2.

If E(u) has dimension <=1 for any u, rank five is impossible since the bottom has dimension four but its projection modulo E(u) has a nonzero kernel for a suitable z (choose any nonzero p and z=(F_p(u)+beta_p)/p). Equivalently, u=0,1 shows that b must avoid <1,A(1)>_2. Top-basis shifts by the second free coordinate allow b to be reduced modulo <1,A(1)>_2, with corresponding changes to beta; the fixed first axis is unchanged. For example replacing u by u+v changes b by A(1) and beta_p by F_p(1). Thus only 63 b values need consideration.

For each b the six nonzero top relations other than the impossible relation v=0 give six equations in u, each having exactly one solution (A,A+I,I are invertible). If two solutions coincide, E(u) has dimension at most one and the candidate is rejected. Otherwise these six special u values have E(u) of dimension two, and every other u has dimension three.

For each special u, rank five demands pairwise disjointness of the fifteen cosets

    (F_p(u)+beta_p+E(u))/p, p in P\\{0}.

These six families give the translated quotient masks for the successive binary 2-spaces as in Section 1. Since 1 lies in E(u), beta lifts may be taken modulo <1>; the first lift is further reduced modulo <1,p_1> by a bottom-parameter shear, all without changing the first axis. Recurse over every value satisfying the six special families.

For each resulting beta, perform the remaining exact codeword rank test. For a fixed ordinary u, a fixed z lies in one of the fifteen cosets exactly when the projected bottom map has a nonzero kernel point p. If the count is k, its kernel has k+1 elements, so rank at least five requires k<=3 (E has dimension three). For special u, the bound is k<=1. Incrementing an array indexed by all 256 z enumerates this condition exactly, for every u and z, without checking all possible 8-bit linear maps B,G. In particular a zero extension count proves nonexistence of the full additive representation, not merely nonexistence within a second-axis semilinear class.

The independent [quad_extend87.cpp](../sims/quad_extend87.cpp) first rechecks every input first-axis witness directly on all p,q,u and top shifts, then runs the pointwise test. It checks each final successful beta against the special six u again, if any survive.

## 3. Exact run and conclusion

The full scalar-top census (one row per top representative):

| A | first prefixes | second prefixes | local leaves | scalar | nonlinear |
|---:|---:|---:|---:|---:|---:|
| 2 | 72412 | 1376320 | 4268897 | 4268897 | 0 |
| 6 | 72268 | 1396414 | 4265095 | 4265095 | 0 |
| 8 | 72330 | 1401352 | 4271000 | 4271000 | 0 |
| 12 | 73057 | 1445945 | 4332914 | 4275794 | 57120 |
| 24 | 72362 | 1367486 | 4269635 | 4269635 | 0 |
| 32 | 72060 | 1374403 | 4261466 | 4261466 | 0 |
| 46 | 72882 | 1423341 | 4263327 | 4263326 | 1 |
| 188 | 73590 | 1523286 | 4243746 | 4233858 | 9888 |

All 791 P orbits were processed for each A. Of 67009 nonlinear leaves, 66780 have P=L and are covered by the pinned invariant transport/common-GF16 arbitrary-lift exclusion. The remaining 229 have the following exact basis counts (basis choice is deterministic in the checker):

| A | P basis | leaves |
|---:|---|---:|
| 46 | 1,3,76,16 | 1 |
| 188 | 1,2,96,188 | 57 |
| 188 | 1,4,122,184 | 57 |
| 188 | 1,8,34,150 | 57 |
| 188 | 1,10,66,182 | 57 |

In particular the prior conjectural restriction to only F4-scalar top exceptions is not true for the local tests. The non-F4 example has no pointwise extension, nor does any of the other 228. The exact extension run records 229 axes, 14427 b cases, 619723 first-prefix and 6701461 second-prefix choices, 2843 special-u-compatible leaves, 22339 ordinary-u word tests, **zero extensions**. Scalar leaves give a two-dimensional K-linear subcode (v=0, arbitrary u,z), which extends to a K-linear AU field representation of the same width by the pinned core theorem, contradicting the exact field obstruction. These three cases exhaust the scalar-top branch.

### Nonscalar top: complete census

All 91 nonscalar top representatives have been processed for all 791 bottom orbits, with no early stopping.

| Quantity | Count |
|---|---:|
| Top/bottom orbit pairs | 71981 |
| First prefixes | 95971551 |
| Second prefixes | 1463561143 |
| Local leaves | 226802 |
| Leaves with P=GF(16) | 226800 |
| Leaves outside the subfield orbit | 2 |

The two remaining exact normalized axes are:

    WIT 1548 P 1 8 98 2 F 49590 35772 14448
    WIT 1548 P 1 116 190 2 F 51842 14940 51958

Here A=1548 encodes (a,c)=(12,6). Both pass the direct local witness recheck and both fail Section 2's arbitrary-second-axis extension: 2 axes, 126 b cases, 5418 first-prefix and 57114 second-prefix choices, 20 special-u-compatible leaves, 193 ordinary-u word tests, zero extensions.

Combining branches, all 293811 nonlinear local leaves are accounted for: 293580 have the excluded subfield bottom and all 231 others fail the same extension test. The complete extension census has 14553 b cases, 625141 first-prefix and 6758575 second-prefix choices, 2863 special-u-compatible leaves and 22532 ordinary-u tests, zero extensions. Fully scalar leaves are excluded by the scalar-core lemma and exact field spectrum. This establishes the theorem for every GF(16)-linear first axis, including nonscalar A. In particular every exponent j in 1,...,7 of the one-sided binomial Frobenius class is now excluded, using the earlier sparse-axis results for j other than 4.

### Reproduce

From the dossier root (complete run; the scalar-only command may be used separately for comparison):

```sh
c++ -O3 -std=c++17 sims/quad_axis87.cpp -o /tmp/quad_axis87
c++ -O3 -std=c++17 sims/quad_extend87.cpp -o /tmp/quad_extend87
/tmp/quad_axis87 0 99 0 791 /tmp/quad_all.wit > /tmp/quad_all.log
python3 sims/quad_filter87.py /tmp/quad_all.wit > /tmp/quad_non16.wit
/tmp/quad_extend87 /tmp/quad_non16.wit > /tmp/quad_ext.wit 2> /tmp/quad_ext.log
```

Do not pass the early-stop option; check every DONE line, the expected leaf counts, and that the extension output is empty. Source blobs: `b7cdcba2fa9e174017afe6d8012fcb266b7bfafb` (axis), `283e1d4b7148b5c1e431c54fc60e5a441542980d` (extension). The C++ searches ran locally with assertions enabled; the entire census is not kernel-formalized.

Dependencies (author-level scope as in dossier): field width-eight exclusion `39e96a8ab869ab5d9dbeff99cadddc60f55e1d4e`; A42 core-extension and invariant transport `aa60f2c0f72ffa4a435e33934d06e0d0281f7175`; common-GF16 arbitrary lifts `5f8b8a26ff09463f2e1414e3641ff25f51aee0a0`. The 231 non-field nonlinear extension obstructions are independent of these three dependencies. The theorem excludes only the specified scalar-bottom, one-sided GF(16)-linear axis class, with completely arbitrary second axis. The broader width-eight and AU purity questions remain open.
