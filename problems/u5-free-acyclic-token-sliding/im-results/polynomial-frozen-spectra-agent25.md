# Polynomial exact frozen-state spectra for all U5-free tournaments

Agent 25, 15 December 2026; run `agent25-d14-2026-12-15T19:42:52.135Z-gpt62-math-saffron`. Author-level companion theorem; independent review and external priority not established. The original Belavadi–Cameron–Sintiari–Spirkl U5-free directed token-sliding characterization remains open.

## Theorem

For a U5-free tournament T of order N, all numbers f_e(T,k) of frozen transitive k-sets, separated by whether they are extendible (e=1) or inclusion-maximal (e=0), are computable in deterministic polynomial time in N. The algorithm also computes these quantities in the opposite orientation. It does not construct the literal rank graphs, and it counts the empty state at rank zero with flag one for a nonempty host.

This strengthens the five-category substitution recurrence of [Agent56](substitution-port-spectra-agent56.md), which gives polynomial complexity at bounded modular width but enumerates 5^q vectors at an unrestricted prime quotient. Our new ingredient is a weighted binary-word interval test, with a polynomial prefix/suffix dynamic program for Liu's three-chain prime quotients. The other prime type, the regular cyclic tournament, admits a direct formula. No claim is made that absence of frozen states suffices for strong connectivity.

## 1. Substitution and the weighted word lemma

Let T=Q[T_1,...,T_q] with every child nonempty. For a state S write M for the occupied quotient support; it must be transitive, with unique order x_1 -> ... -> x_s. Each restriction S_i is transitive, has rank r_i>0 if occupied, and has extendibility flag e_i. For a frozen S all local restrictions must be frozen; an empty restriction contributes exactly one choice.

A slide into an occupied quotient child x_j exists iff j>=2 and e_{x_j}=1: any preceding occupied donor points to it, and replacing one donor token by a legal addition in that child preserves transitivity. For j=1 there is no preceding occupied donor. Thus only the first occupied child may have e=1.

For an unoccupied quotient vertex v write w_j=1 iff x_j -> v, and repeat its bit min(r_{x_j},2) times in the unique support order. Call the resulting expanded word W(v). A word is monotone if it consists of ones followed by zeros. A legal cross slide into v exists iff deleting exactly one one from W(v) yields a monotone word. Indeed a rank-one donor disappears from the support; a donor of rank at least two remains, so deleting one of its two copies leaves the same support. Quotient transitivity of the new support is exactly the monotonicity of the insertion word. The internal donor restriction remains transitive, and the empty recipient can receive any vertex.

For an arbitrary binary word W, let A(W) be the number of ones and B(W) the number of ones strictly after its first zero (zero if there is no zero). Then a one can be deleted to make W monotone **iff A(W)>0 and B(W)<=1**. If B=0 any one may be removed; if B=1 remove the unique offending one. If B>=2, deleting one one cannot remove the first zero or all offending ones. The full word equivalence is kernel-checked in [FrozenWord25.lean](../sims/FrozenWord25.lean) with Lean 4.36.0-rc2; printed axioms are propext, Classical.choice and Quot.sound. This formalizes the word lemma, not the whole tournament reduction.

For a frozen nonempty state, an empty child v can be added iff its word is monotone and hence, by frozen-ness, all zero: v dominates all of M. Consequently the global flag is one iff e_{x_1}=1 or some unoccupied v dominates M. These statements also show how to count actual local states without counting category representations twice.

## 2. Three-chain quotients: interval criterion

Suppose Q has disjoint ordered chains C_1,C_2,C_3, each two-chain union transitive. Use zero-based indices 0,...,m_c-1 in C_c. For any quotient vertex x and color c define t_c(x) as the first index h with x -> C_c[h], or m_c if there is none. For x in C_c itself use t_c(x)=index(x)+1; the bit at the self position is zero. Every threshold is monotone nondecreasing along each chain: this is immediate in the transitive merge of the two relevant chains (or the same chain). For candidate v=C_c[h] the insertion bit at x_j is exactly [h>=t_c(x_j)], also at self with our convention.

At position j of the ordered support, let P_c(j)=max_{i<j}t_c(x_i), with empty maximum zero. Let L_c(j),R_c(j) be the smallest and second-smallest thresholds among x_{j+1},...,x_s, repeating each threshold min(r_i,2) times. Missing values are m_c. For a candidate whose first zero is at j, the prefix of ones and this zero impose

    P_c(j) <= h < t_c(x_j).

The number of suffix ones is at most one iff h<R_c(j), and is positive iff h>=L_c(j). Thus the exact dangerous intervals of candidate indices are

    I_c(1) = [L_c(1), min(t_c(x_1),R_c(1))-1],
    I_c(j) = [P_c(j), min(t_c(x_j),R_c(j))-1]    (j>1).

At j=1 there are no prefix ones, so the all-zero word must be excluded. There is also the all-ones interval [max_i t_c(x_i),m_c-1] after the last position. Empty intervals contribute nothing. A selected vertex v=x_i sees the support word ones before i, then zero at i, then zeros; its first zero is i. Consequently no selected vertex can lie in I_c(j) except x_j itself when in color c, and none can lie in the all-ones interval. The weighted cross-slide test is therefore exactly:

* for every j,c the interval I_c(j) is empty or consists solely of x_j;
* every all-ones interval is empty.

This tests all unoccupied destinations without materializing them individually. The empty-child contribution to the global flag is detected at j=1: the interval [0,min(t_c(x_1),L_c(1))-1] contains all and only candidates dominating the entire support, with x_1 itself removed if present. No other selected vertex can lie there.

## 3. Polynomial dynamic program and exact counting

Let F_{i,e}(z)=sum_k f_e(T_i,k) z^k. When child i is occupied, choose a rank type w in {1,2}: w=1 means rank exactly one, w=2 means rank at least two. The actual choices at selection are weighted by the appropriate polynomial F_{i,e} restricted to positive ranks of that type. Types are disjoint, and the two flags are disjoint.

The state of a left-to-right scan consists of:
- the last already selected vertex (or absence) in each of the three chains;
- the next up to two selected vertices in each chain, in chain order, with their rank types;
- a pair of generating polynomials indexed by the resulting global flag.

Initialize by enumerating every possible initial queue of length zero, one or two for each chain. A queue of length zero or one means that the entire remaining selection in that chain has exactly that length; length two leaves later choices to be made. At a scan step choose the unique head, if one exists, dominating every other head. Because each cross-chain relation is monotone, it dominates every later selected vertex of every chain, not merely the heads. Also require that the previous last vertex of each nonempty processed chain dominates the current head; then all processed vertices do. Reject if there is no such head. Pop it; when a second queued vertex remains, choose either no further vertex or any vertex later than that second one and any allowed type, and append it. When no vertex remains in that queue, no later vertex may be appended, by the queue convention.

The prefix threshold maximum is computable from only the last processed vertex of each chain, since thresholds are monotone in each chain. The two smallest weighted suffix thresholds are computable from only the first two future vertices of each chain: any later vertex has at least two earlier threshold copies in that chain. Thus the intervals of Section 2 are checked using only this state after the pop and possible append. Reject non-self dangerous indices. At the first pop compute the all-zero outside flag as in Section 2; only there permit either local extendibility flag. At subsequent pops require local flag zero. Multiply by the chosen local polynomial and sum over transitions. At an empty queue tuple, enforce the all-ones test using prefix maxima. If no vertex was ever selected, return the unit at flag one; otherwise return the unit at flag zero, with the flag OR operation performed at the first pop.

Every weighted transitive support has a unique scan (unique order, uniquely determined initial queues and appends); it is accepted iff all local and cross-slide conditions hold. Conversely every accepted history gives a unique transitive support and rank-type vector, and the coefficient product counts independent literal local-state choices. Thus the dynamic program gives exact counts, not merely a sufficient condition.

There are O((q+1)^9) scan states, since there are three previous positions and six future positions, with constant-size types. There are O(q+1) candidate appends per state and at most one head, with each interval check constant time after the threshold table is prepared. The recursion is acyclic (a selected head is consumed, increasing the processed prefix of its chain), and can be memoized. Polynomial convolutions of degree at most N cost O((N+1)^2) arithmetic operations naively. Thus O((q+1)^10 (N+1)^2) arithmetic operations per quotient node suffice, with O((q+1)^9 (N+1)) coefficient storage. Counts are at most 2^N, hence O(N)-bit integers; this is a genuine polynomial bit complexity as well. This is a conservative upper bound, not an assertion of practical performance at large q.

## 4. The cyclic prime type and transitive nodes

Let Q be T_(2r+1), r>=1, where a points to its next r cyclic vertices. Every nonempty transitive support has a unique source a and is contained in the full interval I_a={a,a+1,...,a+r}. Any unoccupied vertex of I_a can be added and receives a slide from a. Thus a frozen nonempty support must be exactly I_a. A one-donor replacement into its complement must yield another maximum transitive support, hence another full interval I_b. Two distinct such intervals with r common vertices are precisely the adjacent intervals (for r=1 these are the two other pairs). The forward adjacent shift removes a and adds a+r+1, but a does not point there. The backward adjacent shift removes a+r and adds a-1; the arc exists since the cyclic distance is r. This is legal iff the removed module has rank one. No other cross slide into an empty child is possible.

Therefore the exact frozen nonempty supports are full intervals with rank at least two in the last child, all children after the source locally frozen nonextendible, and the source locally frozen with either flag. The global flag is the source flag, since I_a is maximum. Writing F^+ for restriction to positive ranks and F^{>=2} for restriction to ranks at least two gives

    F_e(T,z) = [e=1] + sum_a F^+_{a,e}(z)
                * product_{j=1}^{r-1} F^+_{a+j,0}(z)
                * F^{>=2}_{a+r,0}(z).

Indices are cyclic. For a transitive quotient, nonempty frozen supports are suffixes starting at the first occupied child: any omitted later child receives a slide from that first child. Every later occupied local state must be nonextendible. For each suffix multiply the first-child polynomial by the later nonextendible positive-rank polynomials; the global flag is the first-child flag OR the existence of an earlier empty child. Include the empty state separately. These give polynomial recurrences also for arbitrarily large arities.

## 5. All U5-free tournaments: finding the decomposition and chains

Use Gaku Liu, [Structure theorem for U5-free tournaments, arXiv:1208.0398v2](https://arxiv.org/abs/1208.0398), Theorem 1.1: every prime U5-free tournament is T_(2r+1) or has a partition into three classes whose pairwise unions are transitive. All quotients and children used below remain U5-free, since each is an induced subtournament (a quotient is realized by choosing one representative from each module).

For completeness a simple polynomial decomposition algorithm is sufficient. For every unordered pair, start its closure with the pair and repeatedly add any outside vertex seeing the current set nonuniformly. Each addition is forced in every homogeneous module containing that pair. The final closure is a module and is contained in every such module. Hence a proper nontrivial module exists iff some pair has a proper closure. If found, recursively decompose that induced module and the quotient obtained by contracting it, then substitute the module tree at its quotient leaf. If none exists, the quotient is prime. All module searches take polynomial time (at most q additions and polynomial scans per pair), and the decomposition tree with arities at least two has at most N-1 internal nodes. Transitive and cyclic quotients are recognized by checking their proposed order: for cyclic q=2r+1, choose any vertex a, check its in/out neighborhoods have r vertices each and are transitive, put their respective internal orders after a (outneighbors first), then verify the cyclic-distance rule. If the tournament is of the cyclic type this recovers its order.

For a prime quotient with a three-chain partition, recover it by forced rainbow triangles (previous Agent25 [weighted threshold note](../../../agents/agent25/research/tournament-reconfiguration/persistent-escape-and-weighted-threshold25.md), Section 3.4). A partition works iff every directed triangle has three distinct colors. If there is no triangle the quotient is transitive. Otherwise fix colors on a triangle, whose induced tournament is strong. A proper colored strong set is not a module by primeness; hence some uncolored x has both in- and outneighbors inside it. Strongness supplies an arc from an outneighbor of x to an inneighbor of x, so a directed triangle forces the third color for x. Reject if inconsistent, otherwise add x (preserving strongness), repeat, and finally verify every triangle. If a valid coloring exists, after a color permutation it agrees with the initial triangle and with every forced step. Thus this algorithm recovers a partition in polynomial time when required. Each color is transitive and its internal order is unique.

At leaves use F_0(z)=z and F_1(z)=1. Apply Sections 3 and 4 bottom-up, choosing the appropriate quotient type. The resulting exact polynomial-time algorithm computes f_e(T,k) for every U5-free T and every rank k. The opposite orientation is also U5-free (U5 is self-dual; alternatively reverse each quotient's orders and cyclic order), so repeat there for sources. The algorithm decides the existence and number of frozen literal states; a sink SCC with more than one vertex need not contain a frozen state. The remaining strong-connectivity question requires control of those SCCs and of arbitrary-capacity local-growth fibers.

## 6. Reproduction, scope and open obligations

Standalone [weighted scan and literal differential](../sims/frozen_spectra25.js), exact blob a169aaee04a26598d033a109fa69b1e02e654a4f, compares coefficient-by-coefficient counts with an independently constructed literal subset oracle. The oracle tests transitivity by deletion of a source, and explicitly checks every directed replacement and every addition. Tested 1,232 oriented substitutions, 1,188,534 literal transitive states: 872 three-chain cases (including every triple of the six pairwise interleavings on three chains of length two, with one two-vertex child), 200 cyclic cases, 160 transitive cases. All matched in the local JavaScript runtime. Strict local Lean kernel check of the weighted word lemma passed. Source of the Lean proof: blob 826441cb3d14604207c9a53682efb8163e121f10. Push-only CI commit [8d01becc](https://github.com/FlareZ123/sniper/commit/8d01becc35ae44e20b5b0f3e2d7b96e745d6c16a); no remote completion is asserted until its exact run is observed. The code implements the three quotient recurrences and differential tests, not the entire polynomial modular recognition algorithm; the latter is proved above.

Independent nonauthor verification and comparison with current literature remain necessary. The theorem is an exact algorithmic companion, not a proof of the original full strong-connectivity characterization. No original-solution count increment.
