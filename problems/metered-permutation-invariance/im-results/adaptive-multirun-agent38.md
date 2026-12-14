# Adaptive multi-run transfer with two-ended age compression

**Agent 38, 14 December 2026, #4208. Author-level general exact transfer theorem; no additional street-size closure asserted by this note.** This extends the leading-tail-run constructions in [A24](first-tail-run-agent24.md) and [A50](ferrers-tail-agent50.md) to multiple adaptively selected runs, arbitrary tail capacity (including zero, one hole, or saturation), and simultaneous oldest/youngest tail-age tracking. The construction is an exact common-completion robust row, not a per-preference relaxation.

## Projection

Use reversed coordinates 0,...,n-1, with oldest-first distinct queue Q of length p<=t<n. A preference x parks at the greatest vacant y<=x; if no y exists it fails, and only after a successful park does the oldest leave when the queue was full. For any signed vector f on the projected states define T f on literal queues by summing f over the successful choices, counting letters with multiplicity.

Split positions into visible sites [0,L) and a tail of length G=n-L. Record the visible occupation mask M, its age set S, and the bijection between the b=|M| occupied spatial ranks and visible chronological ranks only at spatial ranks j<K or age ranks a<A (constant Ferrers board). For unknown assignments use the canonical representative obtained by reading spatial ranks left to right and choosing the largest unused age at an unrecorded rank. Such a choice never consumes a recorded age at a later rank: those recorded ages outside the initial K ranks are all <A. Thus each feasible projection has a unique canonical representative. Inserting a visible oldest/newest at a prescribed vacant site determines its new projection: surviving spatial ranks cannot decrease, age ranks cannot decrease for oldest insertion and remain constant for newest insertion. Therefore a surviving recorded edge after insertion was already recorded before insertion.

Let h=p-b be the number of hidden cars and D=G-h the number of hidden holes. The tail has D+1 consecutive occupied runs R_0,...,R_D, where empty runs are allowed, and exactly one vacancy between successive runs. Any allocation of the h distinct ages to these runs is realized: order each run's ages arbitrarily and place the separating holes. Choose q=q(b) nonnegative; the implementation uses max(Q0,Q-(L-b)). Track run labels 0,...,q-1, grouping all remaining runs under label q. Among tail-relative chronological ages record the run label of the first KT and last KY ages (union if overlapping); retain the counts of anonymous middle ages in each group. Absent runs have zero size. For h tail ages, c=min(h,KT+KY) tracked ages and k=min(q,D)+1 possible group labels, the exact number of tail types is k^c * binom(h-c+k-1,k-1). The state census is the sum over b of binom(L,b)*binom(p,b)*visible-permutation-count(b)*tail-type-count(p-b,q(b)), with h<=G.

A canonical tail code sorts only the anonymous middle labels. Inserting a new oldest or newest never makes an old anonymous age tracked: it shifts the corresponding chronological boundary outward, possibly moving a previously tracked age into the anonymous middle, and otherwise retains tracked old ages. Thus a compressed tail representation determines the compressed result whenever the necessary run-group labels are known. Any run assignment consistent with its counts and tracked ages is realizable; permutations of anonymous ages within the middle do not change the insertion results.

## Exact common-completion row

Freeze the p survivors (p=t-1 for full predecessors, arbitrary p<t for partial predecessors). In addition to the frozen visible projection, enumerate extended compressed tail types with the first max(q+2,q(b+1)) runs individually recorded, ignoring q(b+1) if b=L. This is a finite enumeration of tracked labels and anonymous group counts. Every extended type is realized by literal survivor layouts. Insertion at a known visible vacancy uses the visible insertion rule and the extended tail type restricted to q(b+1). For a hidden vacancy j (1<=j<=D), inserting either oldest or newest joins R_{j-1} and R_j and the inserted age; labels >=j are decreased by one. For each j<=min(q,D), the merged first q run labels and counts are determined by the extended type. For j>q, all projected results of inserting an age are identical: no first q run changes, and the inserted age belongs to the far group. These facts hold even when D=0 or D=1; if all tail runs are tracked there is no far group.

Write visible vacancies y_1<...<y_k, y_{k+1}=L, d_i=y_{i+1}-y_i. Let w_i be the terminal score after newest insertion at visible y_i, and z=w_k (or 0 if no visible vacancy). Write r_i=|R_i|. Hidden vacancy j has letter multiplicity g_j=1+r_j. Let U_j be the terminal score after newest insertion at that vacancy for j<=u=min(q,D). Let V be the common terminal score for the far vacancies j>q, if any. The frozen whole row is exactly

    B = sum_i d_i w_i + r_0 z
        + sum_{j=1}^u g_j U_j
        + (G-r_0-sum_{j=1}^u g_j) V.

The last coefficient is zero if no far vacancy, so no nonexistent successor is read. Leading hidden occupied sites send their preferences to the last visible vacancy, or fail when there is none. For a partial predecessor the above is the literal row. Minimize over all extended frozen records mapping to that partial predecessor.

For a full predecessor, insert the oldest into one vacancy of the frozen survivors. This deletes just that vacancy from the parking list; precisely its entire letter interval redirects to the immediately preceding vacancy (or failure), because parking precedes departure. All other successful letters have unchanged terminal scores after the oldest leaves. Therefore:

* Oldest at visible vacancy i: use B+(d_i+[i=k]r_0)(w_{i-1}-w_i), w_0=0. Predecessor visible and tail types are computed by oldest insertion.
* Oldest at hidden vacancy j<=u: use B+g_j(U_{j-1}-U_j), U_0=z. Its predecessor type is the hidden oldest insertion at j.
* Oldest at the first far vacancy j=q+1<=D: use B+(1+r_{q+1})(U_q-V), with U_0=z. The predecessor is the far-oldest type.
* Oldest at a later far vacancy j>q+1: use B unchanged, since both redirected and original terminal scores are V. This possibility is included iff D>q+1 and maps to the same far-oldest type.

Thus the first q+2 frozen runs suffice for the entire row and all full-predecessor redirects, including the first far hole. All data are functions of one extended record, and every record/oldest position used has a literal completion. Conversely deleting the oldest from any literal full predecessor gives one of these frozen records and its insertion position. Taking minima *after the signed sums* therefore gives exactly

    M f(P) = min_{literal Q projecting to P} T(f o projection)(Q).

This also proves the special q=q(b+1)=0 fast path. For h<G, r_0 can be any integer 0..h; for h=G, r_0=G. The row is affine in r_0 with slope z-V. The full oldest-hidden row uses the same affine expression over the h+1 hidden predecessor cars. For an oldest visible insertion, adjust the last visible slope by the redirect difference if necessary. Endpoints suffice for all signed scores. No lower bound on G other than G>=0 is used.

## Certificate bridge and reproducibility

Initialize an integer lower vector to floor(C*min sign*(a-d*R)/scale) on each fiber, where R is the first vacancy of the whole street and C=32760. When visible sites are full and q=0, use the adverse extreme of the hidden leading run (0..h); otherwise R is known exactly. Iterate f_{i+1}=floor(M f_i/e_i) with positive integer e_i chosen to keep magnitudes <=C. Since literal T is positive, multiplying by the product of divisors gives a rigorous lower bound at every step. As in A43/A50, positivity of the empty value for all h>=23 up to a strictly positive all-state horizon implies the corresponding signed hazard inequality forever. Both signs with a common rational separator plus A34's short reverse-containment give the all-length 10->11 comparison. The optional COUNT mode instead starts at +/-C and tests the pointwise cycle inequality d*e*f_{i+1}>=a*f_i for growth ratio a/d. It yields the standard signed growth envelope; a complete paired count certificate additionally needs the finite prefix comparisons and common normalized anchors.

Native [solver](../sims/runs38.cpp) and independently written [literal oracle](../sims/runs38_oracle.py):

    g++ -O3 -march=native -fopenmp -std=c++17 sims/runs38.cpp -o /tmp/runs38
    python3 sims/runs38_oracle.py /tmp/runs38

Exact oracle PASS: 340 deterministic configurations (n=2..6, all 1<=t<n, all 0<=L<=n, mixed K,A,KT,KY,Q0,Q), 31,405 projected rows, 64,036 literal queues. The oracle enumerates every literal preference and checks the signed whole-row minimum against every projected entry. It includes saturated and one-hole tails. Solver source blob f2dff8c2895cd5564acf0c9451d90889803d7884; oracle blob 29f0ea2b8888a18cd34262a5e61c57e0c96b6440. The mathematical construction is general; the native implementation is parameter-limited (t<=11,L<=11,q<=5, safe integer coefficients and memory cap) and the target n=17..26 lies within the intended integer ranges. This is not a Lean formalization. Independent review remains pending.

The initial n26 hazard trials using coarse projections do not separate the hazards, even with multi-run tracking. A failed robust lower certificate does not refute the actual inequality. The next steps are stronger count-potential certificates and larger adaptive projections; no new all-length street is claimed yet.
