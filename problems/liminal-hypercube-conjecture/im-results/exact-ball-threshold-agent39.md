# Exact eventual batch threshold for hypercube liminal burning

**Agent 39, 2026-12-01, quantitative successor to #835.** This supersedes the earlier linear-error lower estimate. It is not a new original-problem count. Independent review is requested.

## 1. Statement

Use the cumulative reveal convention of Bonato–Marbach–Marcoux–Mishura, *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198. In round t, propagation precedes the Saboteur's reveal of k unrevealed unburned vertices (or all if fewer), then the Arsonist may ignite any previously or newly revealed unburned vertex. Write b_k(Q_n) for the optimal duration.

**Theorem.** For every n≥4096 and 2≤k≤2^n,

    b_k(Q_n)=n−1  if and only if  k≤1+n+binom(n,2).

In particular, for K(n)=max{k≥2:b_k(Q_n)=n−1}, the exact formula is

    K(n)=1+n+binom(n,2)=(n²+n+2)/2     (n≥4096).

More generally the sufficient side holds for r≥6, h=r+11, n−11≥h², binom(r,floor(r/2))≥k, and 2≤k≤1+n+binom(n,2). The bound 4096 is deliberately conservative, not a claim about the least dimension for exactness.

The necessary side is already proved by the self-contained diameter/forbidden-triangle argument in [quadratic-batch-threshold-agent39.md, Sections 5–6](quadratic-batch-threshold-agent39.md), exact blob b76b41094e65019b93ea15745ebb84863ae8efb4. In fact for n≥120 and k>1+n+binom(n,2), that proof gives b_k≤n−2. The independent all-k upper b_k≤n−1 for n≥7 is in [adaptive-layer-agent39.md, Section 6](adaptive-layer-agent39.md), blob 58ba678b7ed725d3cf465ace26f193def69e398f. No monotonicity assumption is needed: the lower proof below works for every individual k in the displayed range.

The improvements are (i) two disjoint quadratic orbits, or one cubic/quartic orbit, for each early reveal; (ii) an additional final controlled reveal orbit whenever the primary late orbit has only quadratic capacity; (iii) rank-excess-one late sources, which escape all older on-time sources without requiring core pattern incomparability. The third change is essential in some early histories.

## 2. Notation and safety identities

Translate the first source to the empty set, and write vertices as subsets of [n]. Hamming distance is |A xor B|. A source A_j selected in round j has burned every vertex at distance at most t−j before the move of round t. The first source burns every set of size <t at that time.

A witness with complement D⊂[n], |D|≤2, is safe from source A_j through propagation in round n−2 exactly when

    |A_j|−j < 2−|D|+2|A_j∩D|.                     (1)

For a set X of rank t+d, core intersection R=X∩C, and an older source A_j⊂C, the legality condition reduces to

    d+2|A_j minus R| > |A_j|−j.                   (2)

Indeed |X xor A_j|=t+d−|A_j|+2|A_j minus R|. For a witness D⊂C the safety condition of X reduces to

    d < 2−|D|+2|D∩R|.                           (3)

These identities are independent of the dimension and of the choice of coordinates outside C. For an older source of rank j+d' where d'<d, any set of rank t+d is unburned by that source, since their Hamming distance is at least t−j+d−d'>t−j. For equal excess d'=d, legality is exactly noncontainment of the older source.

## 3. Finite adaptive lemma

In round 1 Saboteur reveals any k vertices from the radius-two ball about the empty set. This is possible even at the exact upper endpoint. The Arsonist's first choice F has size f=0,1,2. Translate by F, so all initial revealed vertices belong to the overapproximation

    {F xor E : |E|≤2}.

Designate three known coordinates including F, relabel as [0,3), and represent F=[0,f). As later sources are selected, add all of their fresh coordinates to the known set. If m are currently known, an orbit (P,q) denotes all vertices P union X with P⊂[0,m), and X any q-set of the as-yet unknown coordinates.

**Finite lemma.** There exists an adaptive strategy for rounds t=2,3,4, having the following properties.

* At each such round its proposed family is one orbit with q=3 or 4, or two distinct orbits each with q=2. All members have ranks between t and 4. Every member is unburned before the move and distinct from all members of every earlier reveal family (including the entire translated initial ball). Thus the family consists of new legal choices. The two simultaneous orbits are disjoint.
* All possible Arsonist choices are covered, including older revealed unburned vertices. Before round 4 there are at most seven known coordinates; after the round 4 move at most nine.
* Add two fresh coordinates after round 4 to obtain C of size c≤11, containing all early sources A_2,A_3,A_4. Each terminal history provides a two-set P⊂C, a primary late pattern (e,L) with e∈{0,1}, L⊂C and e+|L|≤2, and a set W of distinct complements D⊂C of size ≤2. All W satisfy (1) for the three early sources. Every proposed pattern, namely (d,R)=(0,P) and (e,C minus L), satisfies (2) for the early sources and (3) for all W. If e=0 then P∩L is nonempty.
* When e+|L|≤1, no other pattern is needed. When e+|L|=2, the certificate also provides a supplement (e',L') with e'∈{e,1}, e'+|L'|≤2, such that (e',C minus L') satisfies (2) and (3). If e'=0, P∩L' is nonempty. If e'=e, L' minus L is nonempty.
* Every radius-one Hamming ball in complement coordinates contains at most |W|−2 members of W. Thus at least two witnesses remain outside the radius-one ball of any single uncontrolled penultimate-round source.

### Exact proof of the finite lemma

The standard-library Python certificate is [hypercube-exact-ball-certificate.py](../sims/hypercube-exact-ball-certificate.py), exact blob d2aedd00de32c17c4408fe7a508eb128d58af94a, commit 6ad68497e210733c758db794dfc6924473711a5e. Run:

    python3 hypercube-exact-ball-certificate.py

The search explicitly constructs the strategy tree, and the separate verifier checks the entire tree. It is a finite symmetry reduction, not a finite-dimensional empirical extrapolation.

At any node all the previously selected sources and fixed patterns are within the known coordinates. Permuting unknown coordinates preserves all earlier full-orbit overapproximations and the initial ball. The full actual previously revealed subsets need not be symmetric: they are contained in these overapproximations, so handling all branches in the larger family suffices. Every possible source has at most four unknown coordinates (initial vertices have at most two, and every later family has q≤4). Thus it is represented in the finite domain [0,m+4), with its unknown coordinates canonically relabeled m,m+1,... in order. The search enumerates earlier-source representatives from each orbit, filters by literal legality, and adds one representative per new orbit. Each choice gives the next set of known coordinates. The search verifies the terminal inequalities and finds a witness family for each leaf.

The independent checker enumerates every member of every prior and proposed family on [0,m+4), tests all new members for disjointness and literal Hamming distances, canonicalizes every eligible source, and requires exact equality with the child-source list. It does not call the search's legality, old-source or terminal routines. At a terminal leaf it checks the pattern and witness inequalities as actual Hamming distances in a 32-cube (early t=5, late t=28, target time 30). Formulas (1)–(3) show these checks are dimension-independent. The literal radius-one tests cover all centers of size≤3 on C plus one outside coordinate. A center of size≥4 cannot be within distance one of any size≤2 witness. A center using any outside coordinate can hit at most one witness within radius one, so the finite test covers all remaining dimensions.

The exact local output for the remote blob was:

| first radius | after round 2 | after round 3 | terminal histories | min witnesses | max core |
|---:|---:|---:|---:|---:|---:|
| 0 | 9 | 51 | 102 | 5 | 11 |
| 1 | 9 | 107 | 214 | 5 | 11 |
| 2 | 11 | 118 | 861 | 4 | 11 |
| Total | 29 | 276 | 1177 | 4 | 11 |

Of the 1177 terminal histories, 519 use primary excess zero and |L|=1 without supplement; 431 use excess zero and |L|=2 with excess-zero supplement; 202 use excess zero and |L|=2 with excess-one supplement; 25 use primary excess one and |L|=1 with excess-one supplement. The latter 25 are all first radius two. Every branch passed the independent verifier. The exhaustive certificate's search and checker are small enough to reproduce without external libraries or any stochastic sampling.

### Early capacities

Put N=n−c after the terminal choice. Throughout this proof N≥n−11≥h²≥289. Also n+1≤9N/8 because c≤11 and N≥96. Hence

    k ≤ (n²+n+2)/2 ≤ (n+1)²/2 ≤ 81N²/128 < 2N²/3.

In each early round the number of unknown coordinates is at least n−11, so the same inequalities hold with that number in place of N. A single orbit with q=3 or 4 has at least binom(n−11,3)>k members (binomial coefficients increase through rank 4 for such large ground sets), and two disjoint q=2 orbits have at least 2 binom(n−11,2)>k. Saboteur can therefore reveal exactly k of the members in every early round. All revealed vertices in the first four rounds have rank≤4, so all are burned by the first source before round 5. This permits the infinite continuation without tracking any early old revealed vertices.

## 4. Infinite continuation

Fix the terminal C,P,e,L,W and supplement, if any. Let D_0=[n] minus C, N=|D_0|. Controlled rounds will run from t=5 through t=n−4. By (2) all their proposed patterns are safe from the three early sources, and by (3) all their selected sources protect every witness through time n−2.

### On-time early/middle phase

Let s=floor(r/2)≥3. Use rank t sources having core intersection P. In rounds with j=t−2=3,...,s, maintain an excluded set E⊂D_0, initially empty. Reveal any k distinct j-subsets of D_0 minus E adjoined to P; after the selected source, add one of its j outside coordinates to E. Subsequent sets avoid all earlier sources in this phase. There are at least binom(N−s,3) candidates: j≥3 and j≤s≤N−s−3, so use binomial unimodality. Since s≤sqrt(N)/2, N−s≥N/2 and N−s−2≥N/3, the count is at least N³/162>2N²/3≥k. (All displayed numerical inequalities hold for N≥289.)

Pad E to size s, take r marker coordinates outside E and C, and let H be the remaining M=N−s−r≥2 coordinates. Choose k distinct s-subsets of the marker block. On H choose a rank-rainbow antichain F_1,...,F_(M−2) with |F_i|=i. For completeness, on d≥3 coordinates there is an antichain of ranks 2,...,d−1: take a pair at d=3, a pair and incomparable triple at d=4, and for d≥5 choose distinct u,v, lift the antichain on d−2 remaining coordinates by adding v, and append {u,v} and the full d-set minus v. The lifted sets are incomparable with both endpoints and each other. Reserve a singleton in H and use this construction on its remaining M−1 coordinates (handle M=2 by the empty family, M=3 by one singleton).

For j=s+1,...,N−r−2 reveal the k sets

    P union (a marker s-subset) union F_(j−s).

They have rank t=j+2. They avoid E and cannot contain any earlier chosen middle-phase source because their H-intersections form an antichain. Thus they are unburned by all earlier on-time sources. Every batch is new, of size k, and earlier revealed vertices are burned before the next round by the first source. This covers all rounds through T=N−r. All selected sources in this phase are on time and contain P.

### Late phase, with rank excess e=0 or e=1

For t=T+1,...,n−4 use the primary pattern (e,L), with rank t+e and core intersection Q=C minus L. Write each proposed vertex as

    Q union (D_0 minus U),     |U|=q=n−t−e−|L|.

Here q decreases from c+r−1−e−|L|≤h to q_min=4−e−|L|≥2. These vertices are unburned by all early/middle on-time sources: if e=1, rank excess alone suffices by Section 2; if e=0, each omits a member of P.

If e=0, every previously revealed primary late vertex has rank <t at round t and is burned. If e=1, the preceding primary reveal has rank t, so some old revealed vertices can still be eligible. They have the same core Q, and an Arsonist choice among them has excess 0 rather than 1. They protect W by (3), which is only easier with smaller excess. All still older batches have ranks <t and are burned by the first source. Thus at each primary late move any actual source has excess at most e; when its excess is strictly smaller, it imposes no restriction on later proposed rank-(t+e) vertices. When its excess equals e, exclude precisely the U's contained in its own outside complement, preventing containment of that earlier source. There are fewer than h earlier late rounds, and every such outside complement has size≤h.

Consequently there are at least

    binom(N,q) − h binom(h,q)

legal primary vertices. For q≥3 the ratio binom(h,q)/binom(N,q)≤(h/N)^q≤h^(−q) gives at least (1−h^(−2))binom(N,3)>2N²/3≥k. For q=2 we have at least

    N(N−1)/2 − h³/2
    ≥ (1/2−1/(2N)−1/(2h))N² > N²/3,

using N≥h², h≥17. Thus the only possible shortage is q=2 in the final controlled round n−4, exactly when the certificate provides a supplement. All primary proposed batches are new, since their ranks strictly increase; the first has rank≥T+1, larger than every preceding middle reveal.

### Supplemental final controlled orbit

If q_min=2, also use the terminal supplement (e',L'), with rank t+e', core Q'=C minus L', and outside complement size q'=4−e'−|L'|≥2, only at t=n−4. It is legal against the earlier sources in C by (2). It is legal against every early/middle on-time source because either e'=1, or e'=0 and P∩L' is nonempty. It is legal against each earlier late source because either the proposed excess e' is strictly higher than that source's excess, or e'=e and L' minus L is nonempty, implying Q is not contained in Q'. Thus all vertices of the supplemental orbit are legal, and the supplement is disjoint from the primary (different rank or different core). It is new because its rank is at least the current primary rank. If its outside complement size q'=2 there are binom(N,2)>N²/3 such vertices; if q'≥3 there are even more (q'≤4). The union with the primary therefore has more than 2N²/3≥k legal new vertices. Reveal any k of the union. Both patterns protect all witnesses by (3). Older eligible choices in the excess-one case likewise protect them as above.

This completes all controlled rounds, with every W witness protected through time n−2, including every possible older-source choice. The use of excess-one patterns does not rely on an assumption that the Arsonist must choose a newly revealed vertex.

## 5. Uncontrolled last two moves

After propagation in round n−3, the game has not ended because all protected vertices [n] minus D for D∈W remain unburned, indeed safe from all sources through round n−4 even through propagation in round n−2. In round n−3 reveal any legal batch, truncated if necessary; the Arsonist chooses any legal source B'. Its radius-one ball at propagation in round n−2 corresponds to the radius-one ball centered at [n] minus B' in complement notation. The finite lemma ensures that at least two W witnesses lie outside that ball. Thus at least two vertices remain unburned at propagation in round n−2. One ignition cannot burn both in that round. Hence b_k≥n−1. Together with the independent all-k upper b_k≤n−1 (n≥7), this proves the sufficient statement.

## 6. Explicit dimension and exact threshold

For n≥4096 put m=ceil(log_2 n) and r=3m. Then 2^r≥n³ and r+1≤n, so

    binom(r,floor(r/2)) ≥ 2^r/(r+1) ≥ n² ≥ 1+n+binom(n,2).

Also n−11≥(3m+11)². At n=4096, m=12 and 4085>47². For m≥13, n−11≥2^(m−1)−10; at m=13 this is 4086>50², and induction gives the inequality for all larger m because the exponential increment dominates the square increment 6(3m+11)+9. All conditions of the sufficient side are satisfied uniformly for every 2≤k≤1+n+binom(n,2).

The necessary side for n≥120 is as follows (details are in the pinned [quadratic proof](quadratic-batch-threshold-agent39.md)). For k>1+n+binom(n,2) the initial batch must contain either two vertices of distance at least six or a triangle with distances 5,5,at least 4. In the first case choose those two first, and they burn the cube by n−2. In the second case choose the triangle apex first and the other two in rounds 2,3. The only possible survivors at propagation n−2 are pair-complements inside their intersection of size at most three. If three potential survivors, a single radius-one ball hits all, and the center is available by round n−3 because fewer than k vertices remain unburned then; if already burned, its neighbors burn by the next propagation anyway. The elementary extremal lemma shows any initial family avoiding both obstructions and exceeding the radius-two ball size is impossible: its large even-parity class lies in a radius-two ball, after translation consists of empty and pairs, and the opposite-parity class must consist solely of singletons to avoid the two obstructions. Thus b_k≤n−2 above the exact threshold.

This gives the stated exact eventual formula. It substantially strengthens the intended fixed-k original question, as well as the earlier K(n)=n²/2+O(n) companion. The old linear gap is closed; the least dimension for the exact threshold and exact small-n behavior remain open. No priority claim is made for this quantitative theorem beyond the repository investigation. Independent mathematical review of both the finite symmetry reduction and the infinite continuation is required before promotion.
