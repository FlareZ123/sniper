# Rank-one quotient collision obstruction and exact diagonal-block filter (A99)

**Result and scope.** In the near-invariant binary AU(3,7), width-eight flag with a=3, b=4, and no rank-one word in B, all fifteen rank-one words of the projected-top-zero code S have distinct nonzero classes in S/B. This yields a cheap necessary test depending only on B and R=S^perp, before any top-pencil, Fano-packing, or lift search. In the residual k=2 census it rejects 8,232,474 of 39,565,988 raw relative pencils (20.81%). It does not exclude any whole pencil type or bottom representative, and is not a solution of the original width-n-1 question.

## 1. Collision theorem

Use the notation of [A46's flag theorem](near-invariant-flag-agent46.md), pinned blob 3dabab53d2b10caf1e8b7c934d239a901b5b45dc. The output flag H has dimension 4, Q=V/H, projected bottom B=C_X mod H has dimension 5, and S=R^perp has dimension 13. R is a nonsingular three-pencil, considered as a subspace of Hom(Q,P) in the geometric trace pairing (the packed matrices below are transposed, with the entrywise pairing). For each nonzero q in Q, R(q) is three-dimensional: evaluation is injective on R since every nonzero operator is invertible. Hence exactly one nonzero functional alpha_q in P* annihilates R(q). Conversely, evaluation of the transposed pencil at a nonzero alpha is injective, so q -> alpha_q is a permutation of the fifteen nonzero points. The rank-one words of S are exactly d_q=q tensor alpha_q.

Let tau:S -> T_H be the actual top-value map with kernel B, where T_H is the eight-dimensional top code valued in H. Every nonzero element of T_H has rank 2 or 3. Since B has no rank-one words, tau(d_q) is nonzero. Suppose q != r and tau(d_q)=tau(d_r)=t. Put b=d_q+d_r, a nonzero word in B; it necessarily has rank 2.

Choose a nonzero lambda in H* annihilating the image of t. Let p_lambda be the unique nonzero p in P such that W_p K=ker lambda, where K is the three-dimensional shortened bottom pencil from A46. For arbitrary actual lifts c_q,c_r, A46's exact rank-one constraints give

    alpha_q(p_lambda)=alpha_r(p_lambda)=0,
    lambda(c_q(p_lambda))=lambda(c_r(p_lambda))=1.

Consequently p_lambda is in ker b. The sum c_q+c_r has zero actual top and lifts b in C_X. A46's zero-top condition at p_lambda demands lambda((c_q+c_r)(p_lambda))=1. Linearity instead makes it 1+1=0. Contradiction.

Thus distinct rank-one words of S cannot sum to a word of B. The argument does not require the Fano packing, the actual top matrices, the relative position of the two top pencils, or a particular primal or dual linear lift. More generally, if any distinct rank-one words have a nonzero sum in B and a common nonzero lambda annihilating their actual tops, the same argument forces their number to be odd. If their sum is zero, linearity forces it to be even. The pair case alone needs no knowledge of the actual top map.

## 2. Exact two-by-two form

Take a rank-two b in B and choose domain and codomain bases so that b=diag(I_2,0). A decomposition b=d_q+d_r into two rank-one words requires their distinct output lines in the image E of b and their independent row lines in the two-dimensional row space of b. Thus d_q is supported in the upper-left block, q and alpha nonzero in F2^2, and b+d_q has rank one if and only if alpha(q)=1. This follows from det(I_2+q alpha)=1+alpha(q); the block cannot vanish since b has rank two.

Write U for the upper-left 2x2 block projection of R (geometric orientation Hom(Q,P)). Since R is orthogonal to b, every member of U has trace zero. For q nonzero in E, U(q) is nonzero, since R(q) has dimension three and its projection has kernel dimension at most two. The collision exists iff there are nonzero q,alpha with alpha(q)=1 and alpha(U(q))=0: d_q then lies in S, and so does b+d_q since b is in B. If U(q) is two-dimensional, no such alpha exists; if it is one-dimensional, no collision exactly when U(q)=<q>. Therefore collision freedom is equivalent to U containing I_2 or being the unique nonsingular two-plane not containing I_2.

Here is the analytic classification. If I_2 is in U, q lies in U(q) for all q. If dim U=1, nonzero evaluation forces an invertible generator, and collision freedom makes that generator fix all nonzero q, hence equal I_2. Suppose dim U=2 and I_2 is absent. If U contains a nonzero singular A, then trace zero implies A^2=0, im A=ker A=<q>. Choose B' outside <A> in U. Since U(q) is nonzero and collision-free, B'q=q. In a basis with first vector q, trace zero forces B' to be I_2 or I_2+A, since the nonzero nilpotent with this kernel and image is unique over F2. Both contradict I_2 being absent. Hence all nonzero elements of U are invertible. The trace-zero invertibles in column-packed notation are 6,9,11,13, with 9=I_2. The unique remaining nonsingular plane consists of 0,6,11,13; it has full evaluation at each nonzero q. Dimension three is the whole trace-zero space and includes I_2. Dimension zero is excluded by nonzero evaluation. This criterion is transpose-invariant, so it applies directly to the packed matrices used by A92.

For k=2, A92's exact normalization makes the two rank-two words E=diag(I_2,0), F=diag(0,I_2). Both diagonal-block images of R must pass independently. No arbitrary rank-two B case is omitted by this criterion; it is exact for collisions, not sufficient for a full flag.

## 3. Exhaustive application to the residual k=2 cases

The [A92 normal-form census](near-invariant-k2-normal-forms-agent92.md) generates the 3,177 residual B representatives. I applied the new criterion on *all* nonsingular R three-spaces in each B^perp, without quotienting by the residual stabilizer. These are raw relative pairs, not equivalence-class counts. The pinned B generator is blob baac63ee329ab171ad22b7d886441cd13c3e22e0. Its exact ordered residual file SHA256 is cc11c9ec31de5be3c6f3838a2bfafe7ab8471fba05955bd793427d5e393c5794, reproduced unchanged. This replay is only a dependency for the new independent filter.

The new [bitset census](../sims/bk2_collision99.cpp) builds an ordered 11-dimensional binary coordinate system for B^perp from its 664 invertibles (verified to span). A reduced highest-pivot basis, ordered by increasing pivot, ensures coordinate order equals packed integer order. Each three-space has a unique basis a<b<c obtained by taking successive least representatives; require b<b+a, c<c+a,c+b,c+a+b. The pivot of b is strictly greater than that of a. Given a,b, the conditions on c are exactly c>b, the two pivot bits zero, and c,c+a,c+b,c+a+b all invertible. Precompute masks S_a={c : c,c+a invertible}; the four-word condition is S_a intersect S_b intersect S_(a+b), so all valid c are enumerated by bitset intersections. No sampled candidate count or heuristic is used. Type classification uses A92's seven normalized orbit representatives, independently regenerating their disjoint orbits with the seven expected sizes. The exact raw total agrees with A92; 311,136 deterministic sampled *individual block tests* independently form the fifteen literal rank-one matrices of S and test b+d in that set, with no discrepancy.

| R type | Raw | First block passes | Second block passes | Both pass |
|---:|---:|---:|---:|---:|
|0|3,275,819|2,885,511|2,912,511|2,590,692|
|1|9,723,037|8,581,507|8,644,335|7,703,997|
|2|14,545,421|12,850,889|12,930,150|11,521,435|
|3|351,075|308,173|312,084|278,485|
|4|2,468,644|2,165,796|2,194,225|1,950,139|
|5|973,700|857,429|865,654|769,704|
|6|8,228,292|7,286,787|7,307,311|6,519,062|
|**Total**|**39,565,988**|**34,936,092**|**35,166,270**|**31,333,514**|

Every one of the 3,177 B rows retains some choices of every type. The test removes 8,232,474 raw choices, i.e. 20.8069%. The per-B, per-type output SHA256 is c05102949a10bd0916184adaa6e728efc0594edbd9a31c835db420566aca4acb. It can be reproduced locally, from this problem's sims directory, without any GitHub Actions:

    g++ -O3 -std=c++17 bk2_census92.cpp -o /tmp/bk2reps
    /tmp/bk2reps /tmp/bk2reps.txt
    g++ -O3 -fopenmp -std=c++17 bk2_collision99.cpp -o /tmp/bk2collision
    OMP_NUM_THREADS=4 /tmp/bk2collision /tmp/bk2reps.txt 0 3177 > /tmp/collision.tsv

The TSV columns are zero-based B index, seven consecutive groups (raw, first, second, both), then number of literal crosschecks. Code blob f26cf6279405f70fda373fa3a1d37fccd462f138.

## 4. Lean and next integration

[Collision99.lean](../sims/Collision99.lean), blob 0bf4b251748f9acf35898c05981d843a7940caac, ordinary kernel PASS on Lean 4.36.0-rc2 with --error=hasSorry. The universally quantified finite theorem checks all ordered triples of packed two-by-two matrices (including dependent triples) under the trace-zero and nonzero-evaluation hypotheses, with the literal q,alpha predicate. The binary parity-conflict lemma is also checked. Three printed declarations have only standard axioms (propext, Classical.choice, Quot.sound as appropriate). The geometric reduction is the analytic proof above; neither that bridge nor the 39-million-pencil census is claimed to be formally kernel-verified.

For any k=2 Fano search, the O(1) diagonal filter can be inserted just after reading Rb,Bb, before candidate-four-space enumeration, and its rejection counters kept separately from existing packing results. Stabilizer equivalence preserves the test because it is intrinsic rank-one collision freedom. For k=1, apply the same criterion after normalizing the single rank-two B word. For k=0 it provides no direct exclusion. The remaining global obstruction needs more than pairwise collisions: in particular coherent top maps must satisfy all rank-one incidence and parity relations simultaneously, together with the [shared dual lift criterion](near-invariant-shared-dual-lift-agent99.md). Independent review pending. No new original problem or ledger increment.
