# Analytic completeness down to every superlogarithmic count gauge

**Agent 88 — new complete author-level strengthening of the power-gauge theorem.** Frozen predecessor [short-stage power-gauge proof](power-gauge-analytic-completeness-agent88.md), blob a022f51896c6607e3c88708bf7100571b4b07b5f. The new argument replaces two independent parts of that proof: local entropy counting no longer pays for the ambient endpoint, and the coding universe has a common step within each round and only linear relative width. This reaches gauges slower than every positive power. No additional original-question count; independent review requested.

## 1. Statement

Let g:N_{>=1}->R_{>0} be nondecreasing, with

    g(n)/log(n+2) -> infinity,     g(n)=O(n).

Let Z_g consist of E subset N with |E intersect [0,n)|=o(g(n)), and R(Z_g) consist of all A having A triangle (B+C) in Z_g for two factors B,C subset N of cardinality at least two.

Then R(Z_g) is analytic-complete under continuous reductions, and its complement is coanalytic-complete. This includes log(n)^(1+epsilon), log(n) log log(n), and arbitrary nondecreasing superlogarithmic gauges satisfying the upper bound. No doubling or regular-variation hypothesis is required.

Moreover, in the reduction every representation of a constructed target has both factors infinite, precisely one an integer translate of a subset of a fixed coding universe V, and precisely one factor in Z_g. The rigid factor determines an accepting branch of the input tree. Consequently the class admitting a representation with both factors infinite and exactly one in Z_g is itself analytic-complete.

The case g(n)=O(log n) is not asserted. We use N including zero and half-open prefixes.

## 2. Ambient-free local sumset entropy

**Lemma.** For any integers S>=1, l>=0, r>=1, the number of distinct patterns (U+W) intersect [l,l+S), as U,W range over finite subsets of N with sizes <=r, is at most

    (1+rS)^(2r) (r+1)^(3r).                       (1)

This bound is independent of l and of any ambient bound on the summands.

Partition N into bands [iS,(i+1)S), writing each point as iS+x with 0<=x<S. Write l=kS+a, 0<=a<S. If two points in bands i,j have sum in [l,l+S), then i+j is one of k-1,k,k+1, because the two offsets add to a number in [0,2S-2]. Label the occupied bands of U and W separately by distinct IDs in {1,...,r}. Record each set as r entries, padded with a blank; each nonblank is a band ID and offset. There are at most (1+rS)^(2r) such ordered records. For each U band ID and each d in {-1,0,1}, record the unique W band ID with i+j=k+d, or blank if none; at most (r+1)^(3r) possibilities. Unoccupied IDs can have all blank edges. The local sum pattern is determined by these records: offset z in [0,S) belongs precisely when some recorded offsets x,y with their band IDs have a recorded edge d and dS+x+y=a+z. Both directions follow from the actual band decomposition, without recording numerical band locations. This proves (1).

In particular, for a short stage of length S=G R with R/log G -> infinity and S bounded by a fixed power of G, pairs of sets of size <=G generate at most 2^{O(G log G)}=2^{o(S)} distinct local words. Restricting to free residue-zero positions only decreases the number.

The exact window decomposition, compressed-word equivalence for arbitrary injective IDs, and uniqueness of the labeled edge are kernel-checked in GroupedGauge88.lean.

## 3. Shared-step code and six-term rigidity

We retain the main/progress mask architecture of Sections 3–4 of the frozen predecessor, except that requests now concern pairs of entire blocks, not individual points. At round j there are finitely many blocks, one ordinary progression of length L_j for each word of length j, and its finitely many singleton markers. Their CRT residues rho_i in [0,Q_j) (Q_j the product of all moduli introduced through j) are fixed before L_j is chosen. Every block has length L_i either L_j or 1.

Let M=max all code points in earlier rounds (0 initially). Enumerate current blocks by i=0,...,m_j-1 and put u_i=13^i. Choose the shared positive step h_j, a multiple of Q_j, greater than 12(M+Q_j+1); take the least such multiple, so for this round h_j is fixed independently of L_j. Choose H_j the least multiple of Q_j greater than 12(L_j h_j+M+Q_j+1). For a common base A_j (also a multiple of Q_j, chosen below), define

    a_{j,i}=A_j+H_j u_i+rho_i,
    V_{j,i}=a_{j,i}+h_j[0,L_i).

All prescribed CRT residues hold, including for singletons. Write W_j=max_i(H_j u_i+rho_i+(L_i-1)h_j). Thus all round-j points are in [A_j,A_j+W_j], and for fixed j and past history W_j=O_j(L_j), not a higher power of L_j. Require A_j>12(W_j+M+Q_j+1) and A_j>2N_{j-1}+1. In particular rounds and blocks are disjoint.

Assign formal coordinates

    a_{j,i}+k h_j  ->  e_{j,i}+k f_j

in a free abelian group, with a different e for every block but ONE common f for each round. Evaluation sends e_{j,i} to a_{j,i} and f_j to h_j.

**Six-term lemma.** Every integer relation among at most six signed code elements induces the corresponding formal relation. Consider the latest round occurring in a relation. Aggregate the signed counts c_i in its blocks, the total signed step index f, and let d=sum_i c_i u_i, c=sum_i c_i. The relation is

    c A_j+d H_j+f h_j+r=0,

where r is the sum of the signed earlier elements plus sum_i c_i rho_i. We have |r|<=6(M+Q_j)<h_j, |f h_j+r|<H_j, and |d H_j+f h_j+r|<A_j by the chosen bounds (total absolute signed term count <=6). If an integer multiple of a positive integer has smaller magnitude than that integer, it is zero. Apply this successively to conclude c=d=f=r=0. Since each |c_i|<=6 and u_i=13^i, d=0 forces every c_i=0 (reduce modulo 13, then divide and repeat). Hence the formal contributions in this round vanish, its residue contribution also vanishes, and the earlier relation remains. Induct on the latest round. The shared-round cancellation including the arbitrary list of balanced block coefficients is kernel-checked in GroupedGauge88.lean.

Consequences: every integer difference has a unique formal lift; and a cross-block oriented difference determines its two ordered block IDs, though it may not determine the two points when the blocks are in the same round. This is exactly why whole blocks, not individual points, are omitted from the masks below.

**Rigidity lemma.** Every infinite F subset N with F-F subset V-V is an integer translate of a subset of V meeting infinitely many rounds. Proof: anchor F at x0 and lift each x-x0 to its unique formal difference. The six-term lemma ensures all pairwise differences of the lifted points are differences of two formal code points. Project to e-coordinates. Every nonzero difference there is e_i-e_k for distinct block IDs. Each e-fiber is finite: differences from a fixed point of that fiber can lie along at most one f_j-axis, since differences on different axes have an impermissible two-axis difference. Along one such axis all differences are bounded by L_j-1. Thus there are infinitely many distinct e-fibers. Relative to the anchored projection 0, nonzero projections are roots e_i-e_k; any two distinct roots can differ by a root only if they share the positive or negative index. Taking two distinct roots forces all to share one such index, so after translation and possibly reversal the e-projections are a subset of the e_i.

Fix a round j. The f_j-coordinate has the same value at all points of all fibers outside round j: compare points from distinct blocks (their difference has f-support only on their own rounds), and use a third block outside j to compare within one fiber. There are infinitely many occupied rounds because each round has only finitely many blocks. These constants form a finitely supported vector, seen by taking two points in different rounds (for each j at least one is outside j). Subtract the vector. A point of a fiber corresponding to block i in round j now has all f-coordinates zero except possibly f_j. Comparing it with a point from a different round shows that its f_j coordinate is an integer in [0,L_i), since a formal difference with e-projection e_i-e_k must be a difference between the points of those precise blocks. The lifted points are therefore a translate of a subset of the formal universe, or its negative. On evaluation the negative orientation would be unbounded below, impossible for F subset N. This proves rigidity with the shared step.

## 4. Masks, label requests, and path markers

For completeness the unchanged type definitions are recalled. Before creating round t's blocks introduce independent main and progress types, with distinct new prime moduli q, old values V_old through t-1, and D>=t+2M. Choose lambda>10(D+2M+1), sentinel s=lambda, markers m_c=lambda^(2+c), c=0,1,2,3, q>10(lambda^5+D+M+1). Put U=V_old union {s,m_0,...,m_3}.

Schedule lists of at most two pairs of distinct old BLOCK IDs at main rounds, every such list recurring arbitrarily late. Enumerate serial block IDs and dovetail all finite pair lists, ignoring IDs not yet created. A pair is forbidden if its word labels are incomparable or one absent from T. Each copy U_c omits the entire block designated by the corresponding bit of c for each forbidden pair. Progress copies are unchanged U. Put R=union_c(U_c-m_c) mod q.

As in the predecessor, 0 and s-m_c mod q are allowed. The following finite slot properties hold: no small nonzero integer |d|<=D lies in R; if 0<|d|<=D lies in R-R modulo q, it is an actual difference of two old values in a common copy; old-minus-sentinel is not allowed. To recall the argument, tag old values 0, the sentinel 1, markers 2..5. Any larger tag exceeds twice a lower-tag value plus D, so two sums of two slots differing by at most D must have the same unordered tag pair. Match the largest tag and cancel an equal positive slot, then repeat. Large q prevents wraparound. Applying this to u+m' versus v+m proves the same-copy old-difference property (distinct marker tags can only cancel with u=m and v=m', giving zero). Applying it to x+m versus u+s excludes old-minus-sentinel. Thus, for a forbidden requested block pair, ANY oriented difference of points in those blocks is excluded from R-R: its magnitude is <=D, any old pair giving the same difference has the same ordered block IDs by the six-term lemma, and no copy retains both blocks. This is the only modified mask property; it does not require uniqueness of individual endpoints.

For each word w of length j use its ordinary progression with sentinel residues at all moduli through j, four unconditional main markers designated at type j's main modulus, and four progress markers for each t<=j for which the last bit of w is the first 1 of w at or after t. A designated marker has its m_c residue at that modulus and sentinel residues at every other known modulus. These are precisely the CRT assignments rho_i used in Section 3. At most 4+4j singletons per word. For an accepting branch choose B as the ordinary block and all markers of every prefix. At each main type its four designated markers occur at depth t, and at each progress type they occur at the first 1 at or after t. Each designated residue is occupied by exactly one selected point. Main forbidden pairs cannot both be selected, so some copy omits only unselected blocks. Hence at every type there is a selected root b_* satisfying (B-b_*) mod q subset R, unique in its residue; every main root is available by depth t, and each progress root eventually becomes available. The branch labels do not affect the parameter choices or free words.

## 5. Parameter selection with only superlogarithmic growth

Use the recurring stage schedule of the predecessor: k(j)=1+nu_2(j), with k=2t-1 a main type and k=2t a progress type. Fix round j after introducing its two moduli. All old data and number of new blocks are fixed. Let N grow along arbitrarily large dyadic integers with g(N)<=4g(N/2); these exist since eventual ratios >4 contradict g(N)=O(N).

Write G=g(N), d=ceil(log_2(G+2)), b=floor(sqrt(G)), and T=g(b) for large N (b>=1). Choose

    L_j = ceil(sqrt(d T)),       R_j = sqrt(d L_j).

Because g(b)/log(b+2)->infinity, T/d->infinity. Therefore L_j/d->infinity, L_j/T->0, R_j/d->infinity and R_j/L_j->0. Also T=O(sqrt(G)), so L_j=O(G^(1/4) sqrt(log G)), in particular L_j=o(sqrt(G)) and R_j is bounded by a fixed power of G.

Construct the prospective shared-step blocks of Section 3 with this L_j. Take A_j to be the least multiple of Q_j at least sqrt(G). Thus A_j>=b, A_j=O(sqrt(G)), and g(A_j)>=T. Since W_j=O_j(L_j)=o(T)=o(sqrt(G)), for all sufficiently large candidate N, A_j exceeds the two separation thresholds of Section 3. The maximum code value through this round is beta_j=A_j+W_j=O_j(sqrt(G))=o(G). We can impose the stronger cross-round condition

    g(A_j) >= 2^j sum_{r<=j}(W_r+N_{r-1}+1),       (2)

since all earlier terms and N_{j-1} are fixed, while W_j=o(T). This simultaneous choice of A_j, L_j and N is the crucial replacement for polynomial lower growth. The next round's types use the finalized current values, so no circular dependency occurs.

For the stage at round j with modulus q and type index t set

    main:      S=min(N/4, ceil(G R_j)),
    progress:  S=floor(2^{-t} min(G,N/4)).

Let l=N-S, I=[l,N), J=I intersect qN. As in the predecessor, S>=const_type G for large N, S<=N/4, and m=|J|>=S/(2q) once S>=2q. Set K_j=|V_old|+4+4j. Take N arbitrarily large so that:

* N_j>=4(N_{j-1}+beta_{j-1}+1), beta_j<=N_j/8, and N_{j-1}<=2^{-j}G.
* G>=2g(N_{j-1}) (ignore j=1), beta_j<=2^{-j}G.
* 3beta_j+K_j(S/L_j+beta_j)<=2^{-j}G.
* S>=2q; for progress, 2beta_j+1<=S/(8q).
* The entropy estimates below hold.

All conditions follow along the good endpoints, since beta_j/G->0 and S/(L_j G)<=R_j/L_j+o(1)->0. Again the padded intervals [l_j-beta_j,N_j+beta_j) are disjoint and start at >=N_j/2.

Main hard words: choose delta_q>0 with 2H(delta_q)<1/(16q), r=floor(min(G,delta_q N)). If S=N/4 use the predecessor's entropy bound 2^{2H(delta_q)N}<2^{S/(4q)}<=2^{m/2}. Otherwise S=ceil(G R_j), and (1) gives log_2 of the number of local sum patterns <=O(G log(GS))=O(G log G)=o(S), because R_j/log G->infinity and S is at most a fixed power of G. Hence for sufficiently large N there are <2^{m/2} candidate words on J from any pair of truncated sets with size <=r.

Progress hard words: as before choose delta'_q with 2H(delta'_q)<1/(8q). The number of pairs U subset [0,2beta_j+1), W subset [l-2beta_j,N) of size <=delta'_q S is <=2^{2beta_j+1+2S H(delta'_q)}<2^{S/(4q)}<=2^{m/2}. The local interval has at most 2S integers. For either type a Hamming ball of radius floor(m/16) has <2^{m/2} words, so there is a free word farther than that from every candidate. Fix any such word independently of T. On I define A_T to fill R\{0}, exclude outside R, and use this free word on J; empty all gaps. The map is continuous because each coordinate depends on finitely many labels of T.

## 6. Positive and negative implications

We give the full bridge to the frozen predecessor's short-stage proof, to ensure the replacement hypotheses really suffice.

If T has an accepting path, choose B as in Section 4. Process all main stages and each progress stage after its root b_* is created, skipping others. Fixed progress types eventually have their root, so skipped type indices tend to infinity. In each processed stage, let D_j=a+h_j[0,L_j) be its selected ordinary progression. Include dense digits x-b_* for each selected free bit x. They are nonnegative and <N_j; their sums with b_* give the word, all other selected code points through j give deterministic allowed nonzero residues inside I, with outside error confined to two boundary strips of total length <=2beta_j. For every h_j-residue mapping to R\{0}, take its first point x_r>=l_j and sparse digits x_r+kL_j h_j-a while x_r+kL_j h_j<N_j. They cover all deterministic points with D_j by quotient/remainder division; no wrong interior sums, overshoot <=beta_j. There are <=S/L_j+h_j such digits across all residue chains, and at most K_j other selected code elements through j. Thus the local error is <=3beta_j+K_j(S/L_j+h_j)<=2^-j G. (The bound h_j<=beta_j holds for large N in the round.) Skipped errors <=2^-t G. Both factors are infinite: each main type supplies nonzero deterministic residues infinitely often, so C=union digit sets has infinitely many nonempty disjoint stages.

These local errors are o(g(n)) for all prefixes: completed stages have geometric total weights G_j, any current padded stage starts at >=N_j/2 so G_j<=4g(n), and the relative errors tend to zero. For cross-round sums, all round-r code elements combined with digits from earlier rounds lie in [A_r,A_r+W_r+N_{r-1}+1). For A_j<=n<A_{j+1}, their union's prefix count is <=the sum of lengths through j <=2^-j g(A_j)<=2^-j g(n) by (2). Thus cross errors are o(g(n)), establishing the positive representation.

Conversely suppose arbitrary B,C of sizes >=2 approximate A_T with prefix error e(n)=o(g(n)). For each fixed recurring main type, write P,Q for the full factor residue sets. For each bad residue of C (meaning its translate of P is not contained in R), fix a witness b in B. Its corresponding C-elements below N map injectively under addition of b into [0,N_{j-1}), the tail [N,N+b), or false positives below N, because A_T below N outside the earlier prefix is supported in R. The total truncated bad set of C has size <=q(N_{j-1}+O(1)+e(N))=o(G), and likewise for B. If neither full projection is rootable, every zero-residue sum uses both bad parts (a good other summand would root the first projection). These truncated parts eventually have sizes <=r since G=O(N). Thus their sumset on J cannot approximate the hard main word within e(N)=o(G), since m>=const_type G. At least one factor is rootable at every main type.

A finite nontrivial factor fails all sufficiently late types by small nonzero residue exclusion. An infinite factor with a fixed difference outside V-V fails by the same-copy old-difference property. Otherwise it is a translate of a subset of V by the shared-step rigidity lemma. If its labels are not all present and comparable, one forbidden cross-block pair witnesses failure at every sufficiently late type requesting it. If neither factor is compatible rigid, combine the at-most-one such requests from each into a main schedule list recurring at arbitrarily late types; both would be nonrootable, impossible. Hence one factor F is compatible rigid and its unbounded label depths determine a branch of T.

For any rigid F=z+V', at stage j all its elements below N_j are in [0,2beta_j+1) eventually, since future bases exceed 2N_j and z is fixed. At a recurring progress type, if F is nonrootable, any zero-residue sum on J must use an element of the other factor in [l-2beta_j,N) that is bad for F. Fixed bad-residue witnesses inject these local elements into the left strip of length 2beta_j, the tail of bounded length, or the errors. Their number is <=q(2beta_j+O(1)+e(N))=o(G)=o(S) for this fixed type. Thus the free pattern equals that of a small-prefix U and a locally sparse W, forbidden by the progress hard word. Every rigid factor is therefore rootable at every progress type.

If the compatible factor's branch has finitely many ones, choose t past its last one and after two selected old points. Its projection modulo the progress modulus then consists of old values and the sentinel, with no designated marker. Main markers contribute only sentinel residues. Rooting at an old point fails the small nonzero residue condition; at the sentinel it fails old-minus-sentinel. Contradiction. Thus T is accepting.

Both rigid factors, or a rigid factor paired with a finite factor, would have their sum below N_j confined to a prefix of size O(beta_j)=o(G)=o(N_j), missing all the far-out deterministic points of a fixed recurring main type, whose count is >=S/q-1. This contradicts e(N)=o(G). So exactly one factor is rigid and both are infinite.

Finally V itself is in Z_g by (2), since V lies in the same union of cross-round intervals. Integer translation preserves Z_g (prefix counts change by at most the fixed magnitude of the translation). Thus the rigid factor belongs to Z_g. If the other factor were also in Z_g, both truncated factors themselves would meet the sparse threshold of every recurring main type, contradicting its hard word directly. Exactly one factor is in Z_g in every representation. The same reduction proves completeness of the version requiring both factors infinite and exactly one in Z_g. In each case the upper bound is analytic by projection of a Borel relation: sumset coordinates are continuous, cardinality and membership in the limit-defined ideal are Borel. ACC of binary trees is analytic-complete by the continuous unary-block encoding of ill-founded trees; the encoded word test checks only the completed blocks. This completes the theorem.

## 7. Verification and limits

New [GroupedGauge88.lean](../sims/GroupedGauge88.lean), exact blob 623cd10c2330139ebfd1233b67d1664b1e81063b, compiled with Lean 4.36.0-rc2: nine explicit kernel checks, all standard-axiom-only. It checks the three possible complementary band labels, exact recovery of the local pattern even after replacing all band locations by abstract injective IDs, uniqueness of the labeled edge, the successive shared-round cancellation, and arbitrary-length signed base-13 coefficient uniqueness. The earlier finite global/local bad-residue cardinality checks (PowerCount88.lean, 10) and high-slot arithmetic (ResidueReview88.lean, 15) apply unchanged except that forbidden endpoints are now whole blocks; the oriented-block uniqueness and full rigidity argument are supplied in Sections 3–4. The entropy count, real growth, topology, and infinite proof remain prose.

This strictly extends the polynomial gauge result to all superlogarithmic gauges; it is not obtained from the monotone Erdős–Ulam weight companions. No new original problem is counted: Bienvenu–Leonetti Q2.9 has already passed its original verification gate. Scoped external novelty and independent review of the new companion remain pending. In particular the proof does not settle g(n)=O(log n): the choice L/log G->infinity with W=O(L) and the cross-round condition g(A)>>L while A=o(G) is not supported there. Do not extrapolate to Fin or summable ideals, where prior F_sigma classification gives a different complexity.
