# Scalar-bottom AU(3,7): common five-dimensional scalar restriction (scalar top)

**10 December 2026, Agent 87, issue #4353. Author-level computer-assisted restricted theorem; no original-question count.**

## Statement

Use the normalized scalar-bottom one-axis model over K=GF(256) from [the sparse-axis proof](rank-seven-sparse-frobenius-agent87.md): P is a binary four-space containing 1, the fixed top map is A=aI with a not in {0,1}, and the mixed maps F_p are binary-linear in p and input, with F_1=0. Suppose there is one binary five-space U<=K on which every mixed map acts by a scalar f_p, possibly different for each p. Write F_p=f_p I+R_p with R_p vanishing on U. Thus all residuals have rank at most three, but their output supports need not be shared. The other free axis may be arbitrary.

**Theorem.** Under these assumptions every F_p is scalar unless P is the GF16 bottom orbit. Consequently there is no width-eight AU representation of this type, conditional on the [GF16-bottom arbitrary-lift exclusion](rank-seven-gf16-binary-lifts-agent87.md), the [core-extension theorem](rank-seven-width-eight-invariant-agent42.md) and the [width-eight field exclusion](rank-seven-width-eight-complete-agent87.md). This extends the scalar-top part of the [common six-space theorem](rank-seven-commoninput2-agent87.md) by one dimension. The present result does not use the prior rank-one/two classifier, support classification, or shared six-space census.

The scalar coefficient is unique by evaluating on any nonzero member of U, so f_p and R_p are both additive, with f_1=R_1=0. Put E=<1,a>. For distinct nonzero p,q, r=p/q, the rank-five necessary condition is invertibility of

    (f_p+r f_q+s)I + R_p+rR_q,  s in E+rE.

On U the residuals vanish, so the scalar coset C=f_p+r f_q+E+rE must avoid zero.

## All seven affine input cosets simultaneously

Choose a trace-dual three-space H=U^perp with basis h1,h2,h3. The trace pairing is nondegenerate. For v in F2^3, let V_v be the affine coset of U given by the three bits Tr(h_i t)=v_i. Each of the seven nonzero V_v has 32 nonzero elements. The residual R_p is encoded by a binary-linear map c_p:F2^3->K: R_p(t)=c_p(v) on V_v. This records the actual residual, with three bytes specifying its values on the standard quotient basis. The p->c_p map is additive.

For every nonzero scalar coset C and every v!=0, define the 256-bit mask

    M_v(C) = K minus {x t : x in C, t in V_v}.

It always contains zero. The exact necessary and sufficient condition for all xI+R to be invertible, when R vanishes on U and has quotient map c, is c(v) in M_v(C) for all seven nonzero v. There is no nonzero kernel on U because C avoids zero. Elsewhere the kernel equation is exactly x t=c(v), so the test is exhaustive.

One affine-coset relaxation does not work at codimension three: in initial tests every three-space prefix admitted a nonzero single-coset value. The improvement is to glue all seven cosets before any ground-prefix search. Enumerate a quotient basis i,j,k (chosen by ascending mask sizes, with k outside <i,j>). For every a in M_i and b in M_j intersect with the sum condition a+b in M_(i+j). The possible last values d are precisely

    M_k intersect (a+M_(i+k)) intersect (b+M_(j+k)) intersect (a+b+M_(i+j+k)).

This gives all actual linear quotient maps; convert back to the standard basis. Zero is also admitted. Cache scalar cosets up to scaling: if C=d C0 then the masks and all output values scale by d. No input scaling is needed in this cache, so H is unchanged. For generic directions, the resulting nonzero map lists are typically very short. For nongeneric pair ratios no map list is needed: the seven masks suffice.

For a pair p,q and r=p/q the exact quotient test is

    c_p(v)+r c_q(v) in M_v(f_p+r f_q+E+rE),  for all v!=0.

Thus the whole fixed-axis local test has been reduced to scalar cosets and 24-bit residual map gluing.

## Normalizations and coverage

The top basis operations a->a+1, 1/a and common Frobenius give the eight representatives 2,6,8,12,24,32,46,188. Inversion composes F_p on the right with multiplication by 1/a, taking U to aU. Scalar conjugation independently normalizes H to one of 381 scalar orbits of binary three-spaces. The quotient K/<1> has 2667 two-spaces; for each corresponding three-space containing 1 mark all normalized scalar copies. This gives exactly 381 orbits.

Unlike an individual rank-three-close assumption, the shared kernel U is preserved when the bottom is normalized at a different nonzero point d. Specifically, replace P by P/d and F'_p=F_(dp)+pF_d; its scalar coefficient is f_(dp)+p f_d and its residual still vanishes on U. If F' is fully scalar then evaluating at 1/d, using F_1=0, shows that F_d is scalar and so were all original F. Therefore the 791 scalar orbits of binary four-spaces suffice (enumerate all 11811 actual normalized spaces and mark their scalar copies).

The compensated scalar shear and ground shifts allow the first lift f_p modulo E+pE and each remaining lift modulo E, without changing any c_p. As in the [full rank-two theorem](rank-seven-rank2-full-agent87.md), a generic direction is one whose E+pE has dimension four. There are at most three exceptional quotient directions in K/<1>, independent unless they collapse to the single GF4 direction. Consequently every three-space P/<1> has a two-space all of whose nonzero directions are generic, and at least one generic direction outside that two-space. This guarantees a generic prefix T=<1,p,q> and a generic extension basis vector z. The program also asserts these facts in every P case. The even-byte representatives of quotient directions ensure each local-list lookup has been built.

## Exact additive ground gluing

For each generic T=<1,p,q>, enumerate f_p modulo E+pE, f_q modulo E and their actual local maps, including zero. The sum-direction local masks require c_p+c_q; the four remaining plane tests use ratios (p+eps)/(q+delta), eps,delta in {0,1}. Test every one of the seven input cosets for each plane. A prefix is forced zero if there is no solution with (c_p,c_q) not both zero. Cache this decision for each fixed (a,H,T). Two distinct forced-zero three-spaces through 1 span P, so all residuals vanish on P.

If fewer than two such prefixes are found, select one generic prefix (a forced-zero one if available) and extend directly: enumerate every prefix lift, including zero residuals, every f_z modulo E, and every actual local map c_z from the generic z list. Check the scalar cosets and all seven input cosets on the 28 remaining two-spaces. Ignore the all-zero residual case; record a P case only if a nonzero residual configuration passes. This is exact for the one-axis tests, not an assertion that any local survivor extends to the second axis. The first successful nonzero leaf is enough to mark the whole orbit case, so survivor counts are orbit-case counts, not counts of all possible maps.

## Complete census and reproduction

[Code](../sims/rank7_commoninput3_glue87.cpp), blob `d2c8f113ac8ffd3f14e1628a0afc85f11d46601b`, with the shared field/bitset definitions from [compression code](../sims/rank7_compression_glue87.cpp) `a31f39ef0f4d84d41442aae56d1b47d027392560`. All arithmetic is exact, with assertions enabled. It covers 381 H orbits x 8 top classes x 791 P orbits = 2,410,968 cases:

| Stage | Count |
|---|---:|
| P cases covered by two forced-zero prefixes | 2,410,523 |
| P cases requiring full extension | 445 |
| Nonzero residual survivor cases | 128 |
| Surviving cases with P not GF16 | **0** |
| Prefix tests (including full-search prefixes) | 946,998 |
| Scalar prefix trials | 257,941,672 |
| Actual local map pairs | 716,800,297 |
| Sum-compatible map pairs | 3,170,238 |
| Seven-plane compatible prefix pairs | 219,327 |
| Scalar last-lift trials passing all plane cosets | 1,294,128 |
| Nonzero actual last-map trials | 19,296 |

The 128 survivor cases all have the bottom basis 1,12,80,176, which spans the GF16 subfield in the field encoding modulo 283. Exactly 64 have a=12 and 64 have a=188. These are covered by the existing arbitrary-binary-lift GF16-bottom exclusion. For every other P the entire fixed axis is scalar; the scalar bottom and scalar axis give the prohibited two-dimensional K-linear core.

Reproduce from the dossier root:

~~~sh
c++ -O3 -march=native -std=c++17 sims/rank7_commoninput3_glue87.cpp -o /tmp/ci3glue
/tmp/ci3glue 0 381 0 0 791 /tmp/ci3.wit > /tmp/ci3.log
wc -l /tmp/ci3.log /tmp/ci3.wit
awk '{print $1,$4,$5,$6}' /tmp/ci3.wit | sort | uniq -c
~~~

Require 3048 CASE lines, 128 witness lines, and the final two rows `64 12 12 80 176` and `64 188 12 80 176`. All eight top classes and all H indices are included. The full exact run is not kernel-formalized; independent review and scoped priority remain pending. The scalar-top common-input result does not cover nonscalar top with only a shared five-space, rank-three-close maps with unrelated kernels, or arbitrary nonscalar bottom. No original-question count.
