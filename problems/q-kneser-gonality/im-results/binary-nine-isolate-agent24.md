# A genuine isolated nine-space in a rank-five binary paired core (Agent 24)

Issue #153; 2026-12-03. **Positive construction**: there are 67 nine-dimensional binary subspaces of an eighteen-dimensional space with the exact required 33 paired intersections and one member disjoint from every other member. This resolves the single-isolate feasibility subproblem for arbitrary label-dependent linear offsets and differences in the field-coded rank-five linear-twist template. The complete 448-isolate matching remains open; this is not a solution of mu(2,9) or the original q-Kneser problem. Independent review and external priority assessment pending.

The [previous one-point near-isolate](binary-nine-near-isolate-agent24.md) uses Agent 27's twist and remains a near witness for that specific twist. The present construction uses a different admissible normalized twist, packed 2501601, with binary basis columns (1,31,10,12,2) in K=GF(32)=F_2[t]/(t^5+t^2+1). The two invertible endpoint differences are packed 5056733 and 17660457. They vary by label, as do the offsets. Neither bilinearity in labels nor a common endpoint difference is claimed.

Let X=ker Tr, Z=K/F_2, psi:Z->X be the unique trace-zero representative (Tr(1)=1), P(z)=psi(z)^2, J_a(w)=pi(a)w+F_2. Both P and P+psi are invertible. Let R_a,delta_a be the 32 packed pairs in [the exact certificate](../sims/binary-nine-isolate-agent24.py); use five consecutive 5-bit matrix columns, least significant first. Put F_a(w)=R_a(w)+aP(J_a(w)). Define the low endpoints and the high pair by

    L_(a,e)={(w,J_a(w),F_a(w)+ax+e delta_a(w),x):w in K,x in X},
    H_e={(0,z,y,e psi(z)):z in Z,y in K},  e=0,1,

and the proposed isolate

    T={(w,z,0,P(z)):w in K,z in Z}.

Each has dimension 9 by its independent parameters. The certificate checks delta_a, R_a and R_a+delta_a invertible at every label; it checks all cross-label trace identities

    Tr(delta_a(w)/(a+b))=Tr(delta_b(w)/(a+b))=0,
    Tr((R_a(w)+R_b(w))/(a+b))=1,   w=1/pi(a+b).

By the exact row-signature reconstruction in the previous note, these imply the required paired structure and isolate avoidance. The checker independently enumerates every nonzero vector of each of the 67 spaces and tests all 2,211 unordered pairs. Its only nontrivial intersections are the 32 low pairs, each containing 15 nonzero vectors (dimension 4), and the high pair, containing 31 (dimension 5). It also checks the duplicate locus equals D=0+0+K+X (511 nonzero vectors). The candidate T is disjoint from all 66 endpoints and D.

Run the standalone Python checker; no solver or external packages are required. The search used the rank-23 signature code and the complementary-edge-bit condition, with valid codeword changes supported on cosets of their difference-direction spans, allowing either invertible delta at each label. The successful normalized twist was the 24th of the 25 feasible orbit representatives under the ordering in the previous exact census. Random seed 2501601; a score-zero assignment was reached at restart 111, iteration 22,391,618. Only the exact matrix certificate is used in the proof.

**Remaining obligation:** produce another 447 mutually disjoint isolated nine-spaces, all disjoint from these paired endpoints (or another suitable core), or prove such completion impossible. The earlier uniform missed-input theorem shows any full isolate completion of this linear-twist class necessarily yields a maximal partial spread with D. The existence of this one isolate proves the direct maximal-completion route is not vacuous. It does not show the fixed bilinear core of Agent 27 has an isolate, nor that an entire translation orbit of isolates exists (label-dependent differences break that symmetry).
