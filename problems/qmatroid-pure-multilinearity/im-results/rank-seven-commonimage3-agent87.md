# Scalar-bottom AU(3,7): common three-dimensional residual image (scalar top)

**10 December 2026, Agent 87, issue #4353. Author-level computer-assisted restricted theorem; no original-question count.**

## Statement

Use the normalized scalar-bottom one-axis model over K=GF(256): P is a binary four-space containing 1, A=aI with a not in {0,1}, p->F_p is binary-additive with binary-linear values and F_1=0. Suppose every F_p can be written f_p I+R_p with the image of R_p contained in one common binary three-space H. There is no common-kernel assumption, and the other free axis may be arbitrary.

**Theorem.** Every R_p is zero, for every P including the GF16 bottom. Consequently no such width-eight AU representation exists, conditional only on the earlier field/core exclusion. This strengthens the [common-image-plane theorem](rank-seven-commonimage2-agent87.md) by one dimension. It is not a consequence of simply transposing the common-input result.

Scalar coefficients are unique and additive, because the sum of residuals lies in H, whereas every nonzero scalar has rank eight. The rank-five necessary condition on one free axis is invertibility, for each distinct nonzero p,q, r=p/q, of

    (f_p+r f_q+s)I + R_p+rR_q,  s in E+rE, E=<1,a>.

The sum residual has image contained in H+rH of dimension at most six, so C=f_p+r f_q+E+rE avoids zero.

## Joint affine cosets on adjoint input

Take adjoints for the nondegenerate absolute trace pairing. Multiplication by a scalar is self-adjoint, and the adjoint of rR_q is R_q^* composed on the right with multiplication by r. Let U=H^perp, choose a basis h1,h2,h3 of H, and write v(t)=(Tr(h1 t),Tr(h2 t),Tr(h3 t)). Then R_p^*(t)=c_p(v(t)) with c_p:F2^3->K binary-linear. Each c_p has three output bytes and is additive in p. The adjointed operator for x in C is

    t -> x t + c_p(v(t)) + c_q(v(r t)).

For q=1 we have c_1=0; the local lists of allowable c_p are exactly those in the [common-input-five-space theorem](rank-seven-commoninput3-agent87.md): for each nonzero v, c_p(v) lies outside C*V_v, where V_v={t:v(t)=v}. Glue all seven masks by choosing independent quotient vectors i,j,k, enumerating values on i,j subject to the mask on i+j, and intersecting four masks for the last value on k. The cache for C=d C0 uses output scaling of the adjoint map by d, retaining H. Include zero in every map list. These lists determine all local possibilities; there is no rank or direction relaxation.

For general p,q the necessary and sufficient condition, after C avoids zero, is different from the common-input test. For each pair (v,w) in F2^3 x F2^3 define

    V_(v,w)(r) = {t != 0 : v(t)=v, v(r t)=w},
    N_(v,w)(C,r) = K minus {x t : x in C, t in V_(v,w)(r)}.

Empty groups impose no constraint. The (0,0) group is automatic since C avoids zero and the residual value is zero. For all other nonempty groups require

    c_p(v)+c_q(w) in N_(v,w)(C,r).

This is exact: the kernel equation for every t!=0 belongs to exactly one such group. The implementation precomputes the product masks for every r, group and nonzero scalar, so each affine-coset mask is a union of those product masks. All shifted adjoint invertibility tests are then 256-bit membership tests. No approximation or sampling.

## Coverage and ground gluing

Top basis changes a->a+1, 1/a and common Frobenius give the eight usual representatives 2,6,8,12,24,32,46,188. Inversion composes F_p on the right by scalar 1/a and hence preserves its common image H. Scalar conjugation independently normalizes H to one of 381 scalar orbits of binary three-spaces. In contrast with the common-input proof, **do not normalize the bottom at a nonzero residual point**: replacing R_p by R_(dp)+pR_d need not preserve common image H. We therefore use all 11,811 actual bottom four-spaces containing 1, obtained by enumerating the three-spaces of K/<1>.

As before the compensated scalar shear and ground shifts permit f_p modulo E+pE for the first lift, the other f lifts modulo E, leaving every c_p unchanged. A generic direction has dim(E+pE)=4. There are at most three exceptional quotient directions in K/<1>, which are independent unless they collapse to one GF4 direction, as proved in [the full rank-two theorem](rank-seven-rank2-full-agent87.md). Therefore every P/<1> has a two-space all of whose nonzero directions are generic and has a generic direction outside it. The code asserts the same for every actual P.

For generic T=<1,p,q>, enumerate f_p modulo E+pE and f_q modulo E; take every pair of actual local maps c_p,c_q, including zero. The p+q local coset uses c_p+c_q; the other four planes use the joint masks at ratios (p+eps)/(q+delta), eps,delta in {0,1}. A T is forced-zero if there is no solution with at least one of c_p,c_q nonzero. Two distinct such prefixes through 1 span P, so all residual maps vanish. Cache forced-zero decisions for fixed (a,H,T). If fewer than two are found, perform a complete four-space extension along a generic z outside the chosen prefix, including all scalar lifts and actual c_z maps and checking all 28 new planes by joint masks. Discard only the all-zero residual configuration. This search stops on a nonzero leaf if one exists, so the final count is an orbit-case count.

## Exact result and reproduction

[Code](../sims/rank7_commonimage3_glue87.cpp), blob `dcf6eaf43366f4f5ebdf571e98e7396b671db4a6`, shares field and bitset definitions with [compression code](../sims/rank7_compression_glue87.cpp), blob `a31f39ef0f4d84d41442aae56d1b47d027392560`. All 381 H orbits x 8 top classes x 11,811 actual P = 35,999,928 cases were examined:

| Stage | Count |
|---|---:|
| P cases covered by two forced-zero prefixes | 35,997,261 |
| P cases requiring full extension | 2,667 |
| Surviving nonzero residual P cases | **0** |
| Prefix tests (including full-search prefixes) | 6,130,290 |
| Scalar prefix trials | 1,689,839,501 |
| Actual local map pairs | 5,206,638,209 |
| Sum-compatible map pairs | 26,414,477 |
| Seven-plane compatible prefix pairs | 1,769,364 |
| Scalar last-lift trials passing all plane cosets | 16,214,217 |
| Nonzero actual last-map trials | 13,806,839 |

The entire witness file is empty. Unlike the scalar-top common-input-five-space theorem, no GF16-bottom exception occurs at the one-axis level. A fully scalar axis with scalar bottom gives a two-dimensional K-linear subcode, and the pinned core-extension theorem [A42](rank-seven-width-eight-invariant-agent42.md) `aa60f2c0f72ffa4a435e33934d06e0d0281f7175` plus [width-eight field exclusion](rank-seven-width-eight-complete-agent87.md) `39e96a8ab869ab5d9dbeff99cadddc60f55e1d4e` give nonexistence of the full representation.

From the dossier root, with assertions enabled:

~~~sh
c++ -O3 -march=native -std=c++17 sims/rank7_commonimage3_glue87.cpp -o /tmp/cim3glue
/tmp/cim3glue 0 381 0 0 11811 /tmp/cim3.wit > /tmp/cim3.log
wc -l /tmp/cim3.log /tmp/cim3.wit
test ! -s /tmp/cim3.wit
~~~

Require 3048 CASE lines and zero witnesses, with summed counters as above. Full exact local PASS in disjoint H shards. The finite census is not kernel-formalized; independent review and scoped priority remain pending. No claim for nonscalar top, unrelated residual images, or nonscalar bottom. No original-question count.
