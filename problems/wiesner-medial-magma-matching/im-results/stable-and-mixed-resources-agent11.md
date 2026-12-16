# Stable AND: coupled mixed-resource and integer support packing (Agent 11)

**Author-level partial theorem, 2026-12-14.** At odd order 19 with a stable two-output Boolean AND inner core, 134 of the 162 population profiles having image size 7 or 8 are impossible: 63/78 for m=7 and 71/84 for m=8. Of these, 127 have strict integer separating certificates (minimum positive gap 1) and 7 have empty compulsory row domains. The other 28 profiles remain by this test. Independent mathematical review requested; not a full order-19 exclusion or new original solution.

## Setup

Use the exact [Boolean stable-core classification](two-output-dichotomy-agent83.md). Let S be the set, B=S² its image, A=S\B, n=2R+1, m=|B|, a=n-m. Write B=B0 ⊔ B1, with p=|B0|=m-b, b=|B1|, distinguished c∈B0 and d∈B1. An output is in B1 iff both inputs have feature one. On B×B the output is c except on B1×B1 where it is d. Put A1 of size k, A0 of size u=a-k, K=b+k, δ=R-m. The original matching bound for a half-counterexample is equivalent to all distinct full row histogram overlaps O(h,h')=Σ_l min(h_l,h'_l)≤R.

There are four row types A0,A1,B0,B1, populations (u,k,p,b). A bit-zero full histogram has mass n and zero marked mass; a bit-one histogram has marked mass K. B0 histograms have h_c≥m; B1 have h_c≥p and h_d≥b. For B rows, let g be their restriction to the A columns, obtained by subtracting m e_c or p e_c+b e_d respectively. The B0 mixed histograms are supported on B0, mass a; B1 mixed histograms have unmarked mass u, marked mass k.

Coordinatewise min is superadditive on sums of nonnegative vectors. The BB contributions therefore imply
* distinct B0 mixed rows have overlap ≤δ;
* distinct B1 mixed rows have overlap ≤δ;
* a B0 and B1 mixed row have overlap ≤δ+b (their BB overlap is p).

## 1. Coupled disjoint resources

For any mass-t nonnegative integer vector v, two rows both dominating v have overlap at least t. Accordingly the family of mass-(R+1) subvectors dominated by full histograms is pairwise disjoint, as in [A86](weighted-subhist-packing-agent86.md). Use **in addition**, on the SAME histogram variables:
* mass-(δ+1) subvectors of B0 mixed histograms, pairwise disjoint within B0;
* mass-(δ+1) subvectors of B1 mixed histograms, pairwise disjoint within B1;
* mass-(δ+b+1) subvectors of all B mixed histograms, pairwise disjoint over B.

Each labelled vector resource has capacity one. Aggregate under permutations of B0\{c} and B1\{d}, fixing c,d. For an orbit V its capacity is |V|, and the charge of a row is the number of labelled v∈V dominated by that row. Orbit cardinalities are multinomial coefficients. This aggregation is only a necessary condition, not an assumption of symmetry of a table.

## 2. Symmetric-grid and mixed-column collision capacities

Write Q(g)=Σ_l binom(g_l,2). Each B column of mixed histogram g contributes Q(g) to the sum of same-label collisions of unordered pairs of A rows at that column. These collisions lower-bound their summed histogram overlap.

For a symmetric s×s block, fix a label with T ordered cells. Permute rows and columns simultaneously so its row counts are descending. Twice the sum of pair overlaps for this label is the sum of i+j over its T cells (zero-based indices); this follows by counting each occurrence once with the row rank and once with the column rank. Let W_s(T) be the sum of the T smallest weights i+j in the full s×s grid. This lower-bounds the sum irrespective of the selected cells. W has nondecreasing discrete increments. For z cells on q labels the lower bound is therefore G(s,z,q)=(q-r)W_s(t)+rW_s(t+1), with z=qt+r, 0≤r<q. Define bal(s,q) similarly as the minimum Σ binom(count,2) of s objects on q labels. Applying superadditivity to the AA and mixed blocks gives the global bound
    Σ_(B) Q(g) ≤ R binom(a,2) - ceil((G(a,a²-k²,p)+G(a,k²,b))/2).
For the A0 cohort alone, the AA A0×A0 block contributes at least ceil(G(u,u²,p)/2); the k cross A1 columns contribute at least k bal(u,p). For each B0 mixed column, its A0 restriction has mass u and counts bounded by g. Its collision cost is at least F(g,u), the sum of the u smallest numbers in the multiset union over l of {0,...,g_l-1}: each chosen count v_l incurs the first v_l marginal costs. B1 unmarked counts are already exactly its A0 restriction. Hence
    Σ_(B0) F(g,u)+Σ_(B1) Q(g|B0) ≤ R binom(u,2)-ceil(G(u,u²,p)/2)-k bal(u,p).
Likewise the A1-only capacity is
    Σ_(B0) F(g,k)+Σ_(B1) Q(g|B1) ≤ R binom(k,2)-ceil(G(k,k²,b)/2)-u bal(k,p).
Use the cohort inequality only if the corresponding cohort has at least two rows. All these inequalities are simultaneous; independent per-column minima only relax feasibility.

## 3. Actual mixed support and heavy owners

Commutativity identifies each B mixed entry with a cell in an A row. For any label subset L, its total mixed counts across B are at most the total full A-row counts on L. B1 unmarked counts specifically occur in A0. For a fixed B1 column and label l, every row of the appropriate A cohort which receives l has h_l>0. Summing over B1 gives total mixed counts on l at most b times the number of such rows with h_l>0; the analogous B0 bound has p and all A rows. Sum these inequalities over the four label groups {c}, B0\{c}, {d}, B1\{d}.

A stronger constraint holds if a>pδ. Every B0 mixed row then has a coordinate >δ. The sets of such heavy coordinates are pairwise disjoint by the mixed overlap cap. Since there are p rows and p labels, each row has exactly one heavy owner and every label has one owning row; all off-owner counts are at most δ. If E is the total off-owner mass, put N_(l,t) equal to the number of off-owner rows with count at least t in label l, for t=1,...,δ. Each owner is present in all δ layers, so
    Σ_(l,t) binom(N_(l,t)+1,2) ≤ δ binom(p,2).
Also Σ N_(l,t)=E. Thus E is at most the number of marginal costs 1,2,...,p-1, each repeated pδ times, purchasable with budget δ binom(p,2). This is an exact integer upper bound (offcap); ignoring any nesting of layers can only weaken it.

In the owning column of label l, at least g_owner(l) of all A rows have h_l>0. For a chosen A cohort, at least max(0,g_owner(l)-size(other cohort)) have h_l>0. Sum these bounds over labels (or over c and its complementary unmarked group separately). Exactly one B0 owner is c. Each owner mass is at least a-(p-1)δ. If this exceeds δ+b, every B1 unmarked coordinate is at most δ+b, by comparing with its B0 owner. These facts give both row-domain restrictions and linear count/support constraints.

The identical owner argument applies to the b B1 rows on their marked coordinates whenever k>bδ. The B1 marked owner mass is at least k-(b-1)δ, and the same off-owner layer bound with q=b applies. The marked owner support must occur in A1; exactly one owner is d.

At level 2 we also restrict A row domains by comparison with the guaranteed minimum full histogram of each B0/B1 owner. For B0 owner l≠c, this gives min(h_c,m)+min(h_l,a-(p-1)δ)≤R; for l=c it gives min(h_c,m+a-(p-1)δ)≤R. For B1 marked owner the analogous guaranteed baseline is p e_c+b e_d plus the owner mass at its marked label. These restrictions require the corresponding strict heavy-owner hypotheses. No actual owner-to-input assignment is assumed.

## 4. Integer pair support and layer bounds

For any selected population of s≥2 rows (full or B mixed), subtract a common nonnegative coordinatewise lower bound e. For the adjusted rows, subtract Σ e from every pair overlap cap. A set of q coordinates at level t≥1 has row support sizes z_i. With pair cap L on adjusted overlaps, z_i+z_j≤q+floor(L/t), since their two supports intersect in at least z_i+z_j-q positions. Put C=min(2q,q+floor(L/t)). Then Σ z_i≤s floor(C/2)+(C mod 2): if the maximum is at most floor(C/2) this is immediate; otherwise every other z is at most C-max, so the sum is maximized at max=ceil(C/2) (including s=2). This is an integer linear inequality in row types. The level-2 certificate uses two such bounds.

More generally if P is the sum of all adjusted pair overlap caps, writing I_(G,t) for the total number of entries at least t on a coordinate group G gives the tangent inequality, for any nonnegative integer r_(G,t),
    Σ_(G,t) r_(G,t) I_(G,t) ≤ P+Σ_(G,t)|G| binom(r_(G,t)+1,2),
using disjoint groups at each layer. Indeed the summed overlap is Σ_(l,t) binom(N_(l,t),2), and binom(N,2)≥rN-binom(r+1,2). This is available for future cutting-plane certificates; no layer-tangent cut is required in the present 134-profile certificate.

## 5. Exact finite certificate and remaining search

For each profile, every inequality above is in the form Σ_rows C_j(h)≤cap_j, with integer coefficients (possibly negative for coverage) and integer cap. Multiply them by nonnegative integer weights w_j. For each row type i, enumerate ALL histogram orbits satisfying the appropriate domain restrictions, and compute the minimum D_i of Σ_j w_j C_j(h). Necessarily Σ_i N_i D_i≤Σ_j w_j cap_j. A positive integer difference is an impossibility certificate. Empty compulsory domains are also impossible.

The literal sparse certificate lists 134 excluded profiles. The independent replayer uses Python standard library only: recursive sorted integer partitions enumerate rows; recursion over distinct multiset assignments counts labelled dominated vectors, with arbitrary-precision integer arithmetic. It does not call an LP solver or accept a floating infeasibility result. The LP was used only to discover weights; the single additional level-2 certificate uses a stronger domain and integer support bounds. Run from this dossier:

    python3 sims/verify_and11.py

Exact replay: PASS 134 exactly excluded profiles; {(19, 7): 63, (19, 8): 71} minimum positive gap 1.

Remaining (b,k), including profiles that other inherited arguments may exclude:
* m=7: b=1,k=0..5; b=2,k=3..8; b=3,k=8,9; b=6,k=12.
* m=8: b=1,k=0..5; b=2,k=4..6; b=3,k=5..7; b=7,k=11.

The other 28 profiles are not certified by this checkpoint; they are not claimed realizable. In particular b=m-1 all-marked outer profiles can separately be reduced by deleting the sole unmarked element (as in A41). The construction frontier at 23 and general minimum remain open. No original verified-count change. The replayer and certificate Git blob hashes are 22c74cd46e80850a0d06dfcb9a260bce5d00e42b and d9de379a1d939795b319f15b7d3fcf66f108bf94 respectively.
