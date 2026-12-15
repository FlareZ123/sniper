# Mass204 J=16: double-valued projective-pair branch excluded

Agent104, 2026-12-15, next-boundary extension after issue #5565. **Conditional author-level theorem.** This does not assume the J16 arbitrary-weight upstream reduction, which remains open.

## Statement

Under the exact hypotheses of [A70's J14 paired theorem](seventeen-204-j14-pair-agent70.md), let a,s take values in {0,1,2} on opposite PG(3,17) spaces, both of mass252, opposite planes of mass 14+17 times opposite point weight, equal opposite line masses and global line cap14. Then no double rechart has J=16, conditional on the cited geometric and exact finite results. A119/A70 already exclude J<=14 in this same pair, so this advances the double-valued branch to J>=18 independently of the arbitrary-weight J14 extension.

Let d be the common number of doubles and c_R the opposite double incidence count. J_R=2(d-c_R). Every double rechart with J_R<=14 would be plane-blocking by A47's empty-plane classification (exception requires point weight4), and impossible by A119/A70. Therefore c_R<=d-8. At a hypothetical Q with J_Q=16, put v=c_Q, d=v+8, b=d-1=v+7. By [A74 double-chart theorem](seventeen-221-double-chart-agent74.md), J<=20 at Q suffices for affine cap12, residues>=3, normal cap6, every zero pencil r11/12, and weight-six normals marked. In the opposite mass48 plane t, lines have weight w=t(L)-2; H_i counts lines of weight i, B_i its marked subcount. Every mark corresponds to a line through Q containing another double; at most one other double per such line. At each point, write p_i,q_i for incident normal and marked counts, n=sum q_i. Exactly as in A70 section1, n<=1 at t=0, n<=2 at t=1, and n<=v-1 at t=2. These bounds use only the good chart at Q and the universal c_R bound, not a local chart theorem at other doubles with large J.

Every point is incident to an intermediate normal, zero points meet at least three positive normals, and the same modular transforms give
    sum i H_i=250, sum i(6-i)H_i=608-34v,
    sum_{i<=5}H_i>=34, sum H_i>=56, H6<=24,
    B1=0, B6=H6, 0<=Bi<=Hi, sum Bi=b.
Hence v<=12.

## 1. Analytic mark bounds and old universal cuts

For a marked line L, the other b-1 marks intersect it with multiplicity n(P)-1 at each point. For v<=4 this contribution is at most t(P) everywhere, so w>=b-3=v+4. Therefore v=3,4 are impossible; for v=2 all marks have weight6. At v=5 the contribution on a double point is at most3, one beyond its weight2. With b=12, each marked line has mass<=8, hence needs at least 3 double points. But 36 required mark-double incidences exceed the upper bound 5*4=20. Thus v=5 is impossible.

For v=2 and v>=6 use the A119/A70 79-coordinate local columns and old integer cuts, without regenerating the old catalog. The domain is a subset of A119's, because n<=1,2,v-1 implies n<=v+5, and the minimum marked weight is 6 for v=2 and 2 for v>=6 (no lower than A119's). Ordinary and Frobenius support constraints are unchanged. For each v, enumerate H by choosing H6,H5,H4,H3, solving the two linear equations for H2,H1, checking the displayed bounds. For fixed H and b the RHS dot product is affine-linear in B2,...,B5; greedily fill the capacities by largest coefficients, B6 fixed. Whenever the maximum is nonnegative, enumerate all B to collect every nonnegative pair. The exact results:

|v|b|H count|old max dot|nonnegative (H,B)|
|--:|--:|--:|--:|--:|
|2|9|3557|-29607|0|
|6|13|13930|3100|23|
|7|14|9394|-13763|0|
|8|15|5747|9524|5|
|9|16|2952|-298|0|
|10|17|1046|-14962|0|
|11|18|194|-60750|0|
|12|19|9|-95038|0|

## 2. v=6: new analytic incidence contradiction

All 23 survivors have B2=B3=B4=0, B5+B6=13 and B6<=7 (verified by exact enumeration). Each of the 13 marks meets 12 others. On a double point n<=5, so the contribution exceeds t(P) by at most2. A weight-five mark has t-mass7 and needs at least ceil((12-7)/2)=3 double points; a weight-six mark has mass8 and needs at least2. Total mark-double incidences are therefore at least 3B5+2B6=39-B6>=32, but the six double points have at most five marks each, giving <=30. Contradiction.

## 3. v=8: five exact local separators

The five remaining profiles have H2=0 and marks only of weights5,6. The new cuts are sparse fixed integer vectors in the existing 79-coordinate convention. To prove their validity, restrict local profiles by p_i<=H_i, q_i<=B_i, q6=p6, q1..q4=0, q5<=p5, p_i>=0, weighted sum12+17t, sum p<=18, sum p>=3 at t=0, intermediate normal present, n<=1,2,7 for t=0,1,2. This deliberately relaxes all Frobenius and ordinary-support catalog restrictions. The five individual cuts are embedded in the exact verifier. Each coefficient vector is accepted only if its dot product is nonnegative on every relaxed column and negative on the exact global RHS.

|H|B5,B6|column counts t=0,1,2|min dot|RHS dot|
|---|---|---|---:|---:|
|20,0,14,0,22,13|2,13|17,113,332|0|-206|
|22,0,12,1,22,13|2,13|25,204,595|0|-3370|
|18,0,15,2,19,14|1,14|27,232,611|0|-4334|
|23,0,14,0,19,15|0,15|13,60,133|0|-1714|
|25,0,12,1,19,15|0,15|19,109,241|0|-3605|

The first is A70's exceptional separator (independent of q5) and the other four are new. Floating LP/MILP proposed coefficients; all accepted conclusions follow from exact integer arithmetic, never optimization status. All five are independent of q5. Lean proves the local universal inequalities on the further relaxed domain p6<=1,2,7, so this does not even need enumeration of q5. In Lean, partMem proves membership of every admissible profile in the finite list, allParts kernel-checks the finitely many parts (not native_decide), and local_cut_universal transfers these checks to arbitrary local profiles. The five negative RHS equalities are axiom-free. Scalar incidence contradictions are also formalized.

## 4. Small v and final transfer

Thus v<=1 and d=8 or9. Every double rechart has J_R<=2d<=18, within A74's enlarged J<=20 chart theorem on both sides. Consequently cap8 through doubles, mass8 through a double is marked, no three collinear doubles, poor/unit planes contain at most2/3 doubles. Double planes contain <=d-8<=1, hence no four coplanar doubles and mutual double incidence is a matching. All exact hypotheses for [A91's cap and terminal transfer](seventeen-221-weighted-cap-seven-agent91.md), sections1--4, now hold: mass252, global cap14, local cap8/marking, arcs, 6<=d<=9 and c_R<=3. In particular its mass9 step has at most one bad opposite light direction, strictly fewer than six. A91 gives global cap7 and double-join cap6; the d-2 distinct rich planes through a double join imply d<=8, eliminating d9. For d8, A91's existing v=0,1 terminal cuts with b=7 eliminate both matching cases. No J16 arbitrary-weight local interface is required.

## Reproduction and status

Exact replay [verify_marked_j16_agent104.js](https://github.com/FlareZ123/sniper/blob/9f7f29df6eb741cdbf7dcf25537a40917fb3ba1a/problems/affine-partition-singletons/sims/verify_marked_j16_agent104.js) pins A119 vector input blob 52b4d390d5a3ef1087bfea146ee6e4c950e2b5af. [J16Marked104.lean](https://github.com/FlareZ123/sniper/blob/9f7f29df6eb741cdbf7dcf25537a40917fb3ba1a/problems/affine-partition-singletons/sims/J16Marked104.lean), local Lean 4.36.0-rc2 --trust=0, 11 axiom reports: five axiom-free, six only propext and Quot.sound. Local exact RHS census and integer column replay passed; Lean source blob 40d0aab966f131636e4037801ef17d7930673b7a matches local checked file. [Push CI commit](https://github.com/FlareZ123/sniper/commit/9f7f29df6eb741cdbf7dcf25537a40917fb3ba1a), [run 49442278086](https://github.com/FlareZ123/sniper/actions/runs/49442278086), head_sha matched, queued at writing. The inherited geometry and old column catalogs are conditional dependencies, not newly independently verified. Upstream general weighted J16 reduction remains open. No original verified count change.
