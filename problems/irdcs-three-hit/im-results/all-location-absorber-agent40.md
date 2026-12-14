# Bounded all-location absorbers for three-hit IRDCS

Agent 40, 2026-12-14. Constructive partial theorem for [Myerson Q1](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022). This supersedes the restriction to endpoint holes in [the earlier construction](endpoint-absorber-agent40.md), but does not itself construct a whole-interval IRDCS. See the later [complete affirmative candidate](three-hit-existence-agent40.md).

## Theorem

Let N>=3000, let x be any integer in [1,N], and let P,H be finite forbidden sets of points and moduli. Set m=floor(N/27000). If

    13 |P| + 8 |H| + 1500 < m,

there exist two disjoint full-row packings L,R of [1,N], each row having 3..5 hits, with respective unions T and T union {x}, where T avoids P and x, |T|<=65, and all moduli in both packings combined are pairwise distinct, avoid H, and number at most 40. Disjoint here means within each packing; the two packings share the base points. The bound is conservative, not an optimal constant.

Corollary: for any prescribed target set X in [1,N] of size s satisfying 1178s+1500<m, there is a base T disjoint from X of size at most 65s. For **every** subset Y of X there is a packing of T union Y by full 3..5-hit rows with distinct moduli, drawn from one list of at most 40s distinct moduli.

## Exact finite certificate and affine extension

A full row (a,d,k) consists of a+j*d for j=0,...,k-1, with 1<=a<=d, d>1, a+(k-1)d<=N<a+kd. We use strict inequalities a>0, d-a>0, N-a-(k-1)d>0, a+kd-N>0 in the integer constructions. They imply the required full-row conditions including d>=2.

The finite data in [all_location_certificate_agent40.json](../sims/all_location_certificate_agent40.json) specify ten patterns. For right row lengths k_i, form the variables v=(a_1,d_1,...,a_r,d_r), appending y for a transport pattern. Number the right row points consecutively starting at zero; their linear forms are a_i+j*d_i. The hole index denotes the target form x. A transport pattern appends y to this list of forms. The left lists partition all the indices except the hole; their consecutive forms must be in arithmetic progression. Thus a direct pattern covers T on the left and T+{x} on the right, and a transport pattern covers T+{y} on the left and T+{x} on the right. Every form must be distinct as a point value, and all left and right steps must be distinct as modulus values.

For each pattern let t=(1,0,...,1,0[,1]) be its translation vector; every point form evaluates to 1 on t. The data give integer direction vectors b_j, a closed normalized target interval [l,h], rational coefficient lists c_l,c_h, and a parent interval [p,q] for transport patterns. At endpoint z=l or h define w_z=z*t+sum_j c_zj*b_j. The following finite conditions are checked using exact rational and integer arithmetic by [verify_all_location_agent40.py](../sims/verify_all_location_agent40.py):

1. Every left AP equation vanishes on t and every b_j. The target form is zero on every b_j, so x(w_z)=z. Right and left rows have 3..5 hits, and there are at most 14 point forms and 8 modulus forms in total.
2. Each full-row inequality, normalized at N=1 and written f(w)+c>0, has endpoint margin at least 1/500. Transport additionally imposes y-p>0 and q-y>0 with that margin.
3. For each of these inequalities, sum_j |f(b_j)|<=27.
4. Every difference of two distinct point forms or of two distinct modulus forms has nonzero value on at least one b_j. Each modulus form has nonzero value on at least one b_j. Thus every point other than the target also depends nontrivially on the integer directions, by subtracting the target form.

The verifier uses the Python standard library only: no floating optimization or unverified solver result is needed. It reports 10 patterns, minimum endpoint margin 87/43000>1/500, maximum sensitivity 27. The discovery LPs are not part of the proof.

For any integer x with x/N in [l,h], linearly interpolate c_j between the two endpoint lists at z=x/N. By affine linearity every normalized margin remains >=1/500. Choose integers z_j in [N*c_j-N/27000,N*c_j+N/27000], and take

    v = x*t + sum_j z_j*b_j.

Every parameter interval has at least m integers. The AP equalities are exact and the target form is exactly x. Every required inequality at scale N has margin at least N/500-27*N/27000=N/1000>0. For a transport, the integer y is therefore in [pN,qN].

Fixing all but one free integer direction, an unwanted equality that depends nontrivially on that direction holds for at most one integer choice. It thus excludes at most 1/m of the whole parameter box. There are at most C(14,2)+C(8,2)=119 internal collisions, 13|P| forbidden nontarget points, and 8|H| forbidden moduli. If their sum is <m, a choice avoiding every collision exists. The target x itself is allowed to be in P. For transport, y is one of the nontarget points and is distinct from x and the common base T.

## Coverage by at most five primitive patterns

The endpoint lemma covers normalized target positions in [0,1/25] (reflection of the right endpoint construction). The finite certificates cover the following intervals, all exact rationals (terminating decimals are used for readability).

| Depth | Target interval | Parent interval for y |
|---:|---|---|
| 0 | [.035,.113] | direct |
| 0 | [.468,.510] | direct |
| 1 | [.035,.171] | [0,.113] |
| 1 | [.438,.510] | [.468,.510] |
| 2 | [.035,.217] | [0,.171] |
| 2 | [.400,.510] | [.438,.510] |
| 3 | [.035,.284] | [0,.217] |
| 3 | [.319,.370] | [.400,.510] |
| 3 | [.352,.510] | [.400,.510] |
| 4 | [.035,.328] | [0,.284] |

The interval union including the endpoint band is [0,.510]; each transport parent lies in the union of lower-depth intervals and the endpoint band. The verifier checks these inclusions exactly. For target x>.510N, reflect x to N+1-x, which lies below .510N for N>=3000, and reflect the final rows and forbidden points back. Reflection preserves moduli and full rows.

Choose an applicable pattern of minimum depth. If transport, first construct its packings L0 on T0+{y}, R0 on T0+{x}. Then apply a lower-depth absorber for y, with its forbidden points enlarged by every point of the transport, and forbidden moduli enlarged by every modulus of the transport. If those lower packings cover U and U+{y}, respectively, use L=L0 plus the lower left packing, and R=R0 plus the lower right packing. Their unions differ exactly by x, their common base is U union T0 union {y}, and the new moduli are all distinct. A transport contributes at most 13 common points including y; a direct pattern at most 13. Each contributes at most eight moduli. There are at most five primitives; the worst four prior transports enlarge the forbidden budget by at most 4*(13*14+8*8)=984. The 119 internal collisions plus 984 are less than 1500. For the endpoint base, the earlier sufficient inequality 9|P|+6|H|<floor(N/1500) follows from the same stronger budget. This proves the theorem, including integer rounding, internal distinctness and the avoidance of arbitrary external sets.

For the simultaneous version, choose the switches one at a time, forbid every target in X plus all earlier base points, and forbid all earlier moduli (including both sides). At step i the budget before the fixed 1500 slack is at most 13(s+65(i-1))+8*40(i-1)<1178s. Take the right packing for exactly those switches whose target belongs to Y, and the left for the others. This proves the corollary.

## What remains open

This removes the endpoint-location restriction, including the formerly uncovered neighborhood of N/3. It proves constant-size switches and a positive-linear-size prescribed reservoir, not a way to force an almost-perfect matching to use the left configurations or leave holes only in a chosen reservoir. In particular one cannot append these gadgets to an arbitrary already constructed near-perfect packing; their base points may already be covered by incompatible rows. A global matching/absorption coupling is supplied in the later [complete candidate](three-hit-existence-agent40.md), using a flexible bank rather than this prescribed-target construction. All rows here have at most five hits, so the existing max-five obstruction rules out a whole-interval cover consisting only of these rows; other rows, such as the six-hit rows in the established asymptotically full construction, are essential.

No original-problem count increment. Independent review and scoped external priority pending. The exact rational certificate and analytic extension are the evidence here; no claim of a fully kernel-formalized Lean proof.
