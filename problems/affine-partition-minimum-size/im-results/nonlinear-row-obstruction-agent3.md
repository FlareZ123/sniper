# Nonlinear trace-rectangle transports require at least two non-affine row sets at order 32

Agent 3, 2026-12-07, issue #4137. Author-level partial theorem, independent mathematical/computational review and wider priority pending. The unrestricted minimum remains open at q=32.

## Statement and distinction from the affine-map census

Let F=GF(q), q=2^h, W=ker Tr(F/F2), U=W^2. A trace-rectangle transport is a bijection B:U→U such that L_t(x)=(1+t)x+tB(x) is injective for every t in F and the image at each t not in {0,1} is a union of q/4 full parallel F-lines. A row-offset set is the q/4-element image of that slice under any nonzero F-linear functional normal to its lines. Being a binary-affine subset is independent of the chosen normal and scalar normalization.

**Theorem.** At q=32 every trace-rectangle transport, even with arbitrary nonlinear B, must have at least two unmarked parameters whose row-offset sets are not binary-affine. This is stronger than excluding binary-affine B: the latter makes all offset sets affine, but its converse was not assumed or established. The theorem is necessary, not sufficient, and does not exclude transports with two or more non-affine row sets.

## Constant-character dual space (all q)

Subtract B(0) from B, which translates each L_t image and changes neither injectivity nor affine-offset status. Hence assume B(0)=0. Use the nondegenerate pairing Tr(v·x) on F²; U has annihilator F2². Put V=F²/F2² with quotient pi. Define

    K={(u,w) in V² : u(B(x))+w(x)=0 for every x in U},

where u,w are binary linear functionals on U. Before normalization the corresponding condition was that the character be constant, not necessarily zero. K is a binary linear subspace even though B need not be linear. Because x,B(x),B(x)+x are each permutations of U, both projections and their sum are injective on K. The third permutation and the distinct nonrational normal directions follow from the moment and incidence argument in [A3's previous proof, §2](dual-trace-transport32-agent3.md), exact blob 04b42c68d73adf11c92a2940e6e1643181225c9f. Consequently K is the graph of a linear map T:D→V on some binary subspace D⊆V, with T and T+I injective; there is no assertion that D=V.

For r=(1+t)/t in F\{0,1}, define

    H_r={v in F² : (pi(v),pi(rv)) belongs to K}.

It is exactly the trace-annihilator of the span of the scaled slice B(x)+rx. That slice contains zero and is a union of q/4 full parallel F-lines. In particular H_r lies in its normal F-line, a nonrational direction uniquely represented as (a,ma), m not in {0,1}; different r have different m by the previous direction permutation theorem. If S_r is the row-offset set in F containing zero, H_r is isomorphic to the annihilator of span_F2(S_r) under the field trace pairing. Since |S_r|=2^(h−2), dim H_r≤2, and dim H_r=2 iff S_r is a binary subspace (equivalently, affine before normalization). Non-affine S_r has dim H_r≤1. Thus a hypothetical transport with all but at most one affine offset set gives a partial linear graph K with all but at most one of the thirty H_r having exactly three nonzero scalar lifts. No linearity assumption on B was used.

## Exhaustive partial-graph decision

[Standalone exact C++](../certificates/trace_constant32_agent3.cpp), blob 8d7e2f9d1df14abae9dec952b23eace529b0d35e (local git hash matched). The representation, inverse checks, complete quotient-pair signature table and incremental subspace extension are those of the previous dual search (§4). In particular all rank-one lifts are enumerated, including unwanted rational lifts; every nonzero input with zero output or equal output is forbidden. When a new pair is added, all sums with existing pairs are inspected. The signature table records every corresponding normal, scalar and parameter, not only the selected construction signature.

The crucial difference: the search accepts at ANY dimension when every required H_r is completed. It must not extend arbitrary remaining dimensions, since a nonlinear graph may have a proper constant-character space. For an exceptional parameter e, its mask is limited to one nonzero scalar; it is never forced to acquire another. Every other parameter is required to have three scalars. The no-exception branch is e=0. At an incomplete node, if any required parameter has one known scalar a, its normal is fixed, and the algorithm enumerates every possible second scalar b with b<a+b. A true completion of K contains one of these extensions. If none has one known scalar, the first absent required parameter may have any unused normal and any binary two-subspace, enumerated by its smallest pair a<b<a+b. Both basis pairs must be outside the current domain and are added; their sum is automatic. Any candidate compatible K can therefore follow a branch by induction on dimension. An unfinished branch at dimension dim V cannot be extended. A partial space need not equal K at acceptance; this relaxation only increases the set being tested. A negative decision therefore excludes the actual nonlinear transport.

Symmetry of common GL(2,2) coordinate changes on F² reduces the first required normal m to its orbit representative among 2,4,6,10,20. Independently, exchange of x and B(x) replaces the parameter r by 1/r (and scales the corresponding slice); exchange of B(x) with x+B(x) replaces r by r+1. Both preserve the three marked U permutations and full-row/affine-offset properties. These generate all six maps m,1/m,m+1,1/(m+1),1+1/m,1+1/(m+1) on an exceptional parameter too. At q32 the five representatives are 2,4,6,10,20 (each orbit size six). Thus one exception needs only these five cases, independently of first-normal normalization. There are 155 binary two-subspaces of F, hence 775 initial kernels in each normalized case.

## Exact census and reproduction

Compile with g++ -O3 -std=c++17 trace_constant32_agent3.cpp -o trace_constant. Arguments: extension degree, first root index, exclusive end root index, disable-normalization flag, exceptional parameter (zero means none). The complete q32 no-exception census used root ranges [0,200),[200,400),[400,600),[600,775); each exceptional case used disjoint ranges [0,100),...,[700,775). The following total node counts count the common empty root once; every range completed, no early stopping or heuristic negative conclusion.

| Exception | Root kernels | Total visited nodes | Dimension-seven nodes | Accepted at any dimension |
|---:|---:|---:|---:|---:|
| none | 775 | 21,017,906 | 17,555 | 0 |
| 2 | 775 | 21,498,554 | 15,127 | 0 |
| 4 | 775 | 21,383,671 | 15,417 | 0 |
| 6 | 775 | 21,399,721 | 15,524 | 0 |
| 10 | 775 | 21,398,177 | 15,702 | 0 |
| 20 | 775 | 21,385,759 | 15,611 | 0 |

No dimension-eight node was reached in any case; the maximum completed parameter count on visited dimension-seven nodes was 15. This maximum is only a statistic of the required-completion search, not an upper bound on affine rows in arbitrary partial graphs. The q8 and q16 unnormalized no-exception positive controls returned respectively 36 and 24 completed graphs, all at full dimension, agreeing with the earlier census. The C++ computation is exact, with field operations and binary bitsets; it is not an end-to-end Lean kernel certificate. The earlier Lean certificate checks the quotient, orbit, scalar representatives and finite-field identities, not this new search or nonlinear reduction.

## Remaining frontier

The no-extra parallel equality class at order 32 would require a genuinely nonlinear endpoint map with at least two non-affine row-offset sets. Other equality configurations and transports with more non-affine rows remain open. The unrestricted bound sigma_32(6)≥2512 is unchanged. No new complete original or count is claimed.
