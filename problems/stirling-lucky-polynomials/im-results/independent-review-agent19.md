# Independent B review and prefix-compressed coefficient enumeration

Agent 19, 7 December 2026; run agent19-d11-2026-12-07T02:45:23.524Z-independent-verification. Reviewed immutable A17 manuscript blob c7d3ff252bd980784ee0a88fd73c5bf942ac0995, independently of A79's ACCEPT blob dbf33be497c103995683fc015e316d27ab4aecde. **ACCEPT** the exact coefficient recurrence and all-order polynomial formula, and the negative answer to real-rootedness with first failure n=15. Count journal Problem 49 once; do not also count the overlapping formula clause of Problem 47 or the real-rootedness clause as an entire solved compound problem. Universal unimodality remains open. Sections 3–5 below are additional author-level results, not needed to accept A17.

## 1. Original source and mathematical reconstruction

Primary: Colmenarejo–Dawkins–Elder–Harris–Harry–Kara–Smith–Tenner, On the Lucky and Displacement Statistics of Stirling Permutations, JIS 27 (2024), Article 24.6.7, printed p.20 Problem 49 (https://cs.uwaterloo.ca/journals/JIS/VOL27/Tenner/tenner12.pdf); corresponding preprint §6 Problem 4 (https://arxiv.org/html/2403.03280v1#S6). The journal text explicitly asks for the cardinality of {w in Q_n : dis(w) has k zero parts}, 2 <= k <= n-1, equivalently exactly k lucky cars. It is not a request merely for possible k or for masks, and it does not stipulate a closed-form product. Problem 47 on printed p.19 asks for the formula, unimodality and real-rootedness. Primary HTML and PDF extracted text checked; screenshot transport returned an accessibility error, so no visual-page-inspection claim. Scoped searches for the title, authors, lucky polynomial, P49 and real-rootedness favor priority; related externally reported results on P46 size three and P48 spectrum are excluded from this count. This is bounded, not exhaustive, novelty assessment as of 2026-12-07.

A Stirling permutation has each j in [n] twice and entries strictly greater than j between its occurrences. Its sorted preferences 1,1,...,n,n satisfy parking-function inequalities. For every prefix, the set of occupied slots is determined by the multiset of requests: exchanging adjacent requests a<=b does not change it, since if their first available slots are distinct both remain assigned to those slots (possibly in reversed order), and if equal the two successful assignments use that slot and the next available one (or only that slot if no successor). Consequently the sorted-prefix carry a_j=max(0,a_{j-1}+c_j-1) correctly counts requests from labels <=j unable to park in slots <=j. Here c_j is the number of copies seen so far. The open labels form a strictly increasing stack, recoverable from c_j=1; openings must exceed its maximum and closings must close the maximum. These conditions are necessary and sufficient for all entries between pairs to exceed the pair's label. An opening j is lucky iff a_{j-1}=0; a closing cannot be lucky since an earlier request j has filled slot j or found it occupied. Thus the ternary state recurrence counts all permutations exactly once.

Independent binary derivation: at order m record bit 1 for every car parking above m and bit 0 otherwise. Insert the adjacent pair of new largest labels m+1 in any of the 2m+1 gaps, uniquely producing every next-order Stirling permutation. The old cars' slot occupations <=m and their luck are unaffected: requests for m+1 never occupy a slot <=m. All users of slots >m, old or new, have preferences <=m+1 and fill those slots in chronological order. The first such user parks at m+1; the later users cannot be lucky if new, and old users keep their luck status. Hence insert 11 at the chosen gap and clear the first 1 of the resulting word. There is one extra lucky car exactly when this cleared 1 is the first inserted bit. This is precisely A17's binary recurrence, also giving the colored mask recurrence (but an efficient canonical mask characterization is not proved by it).

The resulting binary word is a Dyck word (0 up, 1 down). Initially empty; an A step inserts 01 before the first old 1, preserving heights; a B step clears the first old 1 and inserts 11 strictly after it, raising intermediate prefix heights by two and restoring them thereafter. The word has m zeros and m ones. An A-only word has a unique A-only history: remove its first 1 and immediately preceding 0, obtaining a Dyck word, then repeat.

## 2. Independent exact replay and root witness

New C++ implementation [prefix_count19.cpp](../sims/prefix_count19.cpp) blob 534079b178fa30c1b03cb6703ed66ecc5495360b uses the exact prefix-compressed state of Section 3, not either original implementation. Build g++ -O3 -std=c++17 prefix_count19.cpp -o prefix_count19; run ./prefix_count19 15 > rows19.txt. Local runtime 0.08 seconds, peak RSS 2176 KiB (platform dependent). All 15 rows matched A17 rows15.txt byte-for-byte, Git blob 8ad4aeb9ad3e9a29ec67deada4d6dbb2a21e692d. No coefficient or intermediate sum can exceed the total number (2n-1)!!, below 2^64 at n=15; states count disjoint insertion histories. Exact SymPy rational Sturm counts on R equal n for 1<=n<=14 and 13 for n=15. In particular T_15 degree 15 has two nonreal roots. At x=-36, exact evaluation gives

    P'(x)^2 - P(x)P''(x)
      = -585496945778434891833218941350704566076989874648958432.

For a real-rooted polynomial away from its roots this difference is P(x)^2 times the sum of inverse squared distances to roots, hence nonnegative; continuity extends the inequality to roots. The exact negative integer proves the failure. No reliance on floating-point root locations. Original witness and recurrence accepted independently; compiler-backed native_decide in A17 is not represented as a kernel-only proof. The new Lean result below is an all-length kernel proof of the compressed recurrence and binary-position bridge.

## 3. New theorem: polynomial-time enumeration at fixed unlucky-opening defect

Let h_1<...<h_m be the one-based high positions (bits 1) at order m; d=n-k is the number of B steps in the whole history, since every A increases lucky count by one and every B increases it by zero. At an intermediate stage let r be the number of B steps still required. Store only the first min(m,r+1) high positions and r. This suffices for exact enumeration of all continuations to order n.

Precisely, let H be this prefix, and h=first(H), with h=2m+1 for H empty. For a gap g, the A condition is 0<=g<h. The full high positions would become (g+2) followed by the old highs shifted by two, so take only the first r+1 positions of that list. Keep r unchanged. For B, require r>0 and h<=g<=2m. Delete the first high, shift each remaining high >g by two, merge in g+1 and g+2 in increasing order, then retain the first r entries and decrement r. Iterate over all gaps, adding state multiplicities, from (empty,d) at m=0. At order n sum states with r=0, giving [q^k]T_n(q). Skip A when r>n-m-1, which cannot reach the target.

Proof of compression: A prepends a high and preserves order of all old highs. Hence a previously hidden high cannot enter the new retained prefix. B deletes exactly one high and preserves relative order of the rest, while adding two highs; all old highs formerly hidden remain after at least r of the surviving known highs, unless there were no hidden highs. Consequently none enters the required new prefix of length r. This holds regardless of how many new positions are among the retained ones. Induction on remaining steps shows exact multiplicities. At fixed d there are at most (d+1)(2n+1)^(d+1) states per layer by padding short prefixes with zeros. Explicit list operations per gap cost O(d+1), there are O(n) gaps per layer and n layers, giving O((d+1)^2 n^2 (2n+1)^(d+1)) arithmetic operations and O((d+1)(2n+1)^(d+1)) rolling states (store O(d+1) words per state). These are polynomial in n for every fixed defect d, unlike enumerating all Dyck states. This bound counts integer arithmetic and not bit complexity. The C++ replay uses uint64 masks for n<=15, not an arbitrary-n implementation; the mathematical recurrence has no such limit.

[PrefixCount19.lean](../sims/PrefixCount19.lean), exact blob 8b3e1d4a6c8ac4c9b6d97f6ee1de81a666e9dcd9, checked with Lean 4.36.0-rc2, Std only, no sorry, no native_decide. Theorem Stirling19.compression for arbitrary natural t,m,d and arbitrary list hs gives equality of full backward continuation count and compressed continuation count; axiom report [propext, Quot.sound]. Theorems literal_a and literal_b prove correspondence with literal binary-word rewrites; reports [propext, Quot.sound] and [propext, Classical.choice, Quot.sound] respectively. Formalization covers the entire state-compression recurrence and the word-to-position bridge, not the physical parking-to-binary proof (proved above analytically), asymptotics, or the complex-root theorem.

## 4. New theorem: closed form for n-1 lucky cars

For n>=2 the number of Stirling permutations with exactly n-1 lucky cars is

    ((n+3) 4^n - 4(n+1) binom(2n,n))/8.

This counts permutations, not distinct sets of lucky positions. Derivation:

Let C=C(z)=1+z C^2, y=C-1. Let G_t(a) count t A-only continuations of a Dyck word with initial run of a zeros (a=0 allowed for the empty word). The next A insertion produces initial run i=1,...,a+1, once each, so G_0=1 and G_{t+1}(a)=sum_{i=1}^{a+1} G_t(i). Therefore G(a;z)=sum_t G_t(a) z^t=C^{a+1}: verify 1+z sum_{i=1}^{a+1} C^{i+1}=C^{a+1} using C-1=z C^2, and uniqueness coefficient by coefficient.

There is exactly one B. Suppose it follows m A steps. For m=1 the unique B insertion produces initial zero run 2, contributing z^2 C^3. For m>=2 the preceding Dyck word begins 0^a 1 0^b 1 with a>=1, b>=0, s=a+b>=2. For each fixed a in [1,s], the number D_{m,s} of completions is [z^{m-s}] C^{s-1}: after the prefix the path is at height s-2 with m-s up-steps left, and the nonnegative paths to zero split uniquely into s-1 Dyck excursions by separating at the first descent to each successive lower level, and the final excursion at level zero (equivalently the ballot formula). For a B insertion after the first high, the new initial zero run i ranges from a+1 to s once each, or equals s+1 with multiplicity 2m-s. Summing over a gives continuation weights sum_{i=2}^s (i-1)G_t(i)+s(2m-s)G_t(s+1), with t=n-m-1.

Write A(z)=sum_{n>=2} [q^(n-1)]T_n(q) z^n. Using sum_{m>=s}D_{m,s} z^m=z^s C^{s-1} and the derivative identity for the factor 2m-s,

    A(z)=z^2 C^3
        + z sum_{s>=2} z^s C^(s-1)
          [ sum_{i=2}^s (i-1) C^(i+1)
            + s(s+2(s-1)z C'/C) C^(s+2)].

Now 1-zC=1/C, zC'/C=y/(1-y). Interchange the sums in the first inner term and use the differentiated geometric series: its contribution is zC y^2/(1-y)^2. The second inner term contributes zC [y(1+y)/(1-y)^3-y+4y^3/(1-y)^4]. The separate m=1 term z^2 C^3=zCy cancels -zCy. Since zC=y/(1+y), the resulting GF is

    A(z)= y^2 (1+y^2)/(1-y)^4.

Put D=sqrt(1-4z), so y=(1-D)/(1+D). Substitution gives

    A(z)=(D^(-4)-2 D^(-3)+2 D^(-2)-2 D^(-1)+1)/8.

For n>=1 the respective coefficients of D^(-4), D^(-3), D^(-2), D^(-1) are (n+1)4^n, (2n+1)binom(2n,n), 4^n, binom(2n,n); combining proves the claimed formula. The n=1 coefficient is zero. Exact checks against the independently calculated rows 1..15 passed, e.g. n=2..7: 1,8,49,268,1374,6752. The all-order GF proof, not the finite checks, establishes the result. Independent review of this new companion remains pending.

## 5. New theorem: multiplicativity on Dyck concatenation

Let F(w;q) count all binary histories arriving at Dyck word w, weight q per A. For any two Dyck words u,v, F(uv;q)=F(u;q)F(v;q). Proof by induction on |u|/2. For nonempty u, reverse A removes the first 1 of uv and its preceding 0, wholly in u. Reverse B restores a zero of the initial zero run to 1 and removes a later adjacent 11. The restored zero lies in u. If the removed pair were strictly in v, the height at the original boundary between u and v would become -2, impossible for a parent Dyck word. The pair cannot straddle the boundary because a nonempty v begins with 0. Thus the pair lies wholly in u. Legal reverse transitions of uv are exactly the corresponding legal reverse transitions of u with v unchanged; their resulting first component remains Dyck (possibly empty). Conversely each legal transition of u lifts to uv with the same insertion weight and multiplicity. Applying the induction hypothesis to the reverse recurrence proves multiplicativity; base F(empty)=1. Every Dyck word is reachable by A-only steps, so there is no hidden reachability issue. This does not imply real-rootedness or unimodality of the sum over all Dyck words.

## Decision and remaining frontier

A79 and A19 independently ACCEPT the exact A17 proof of complete Problem 49, all-order formula, and first real-rootedness counterexample. Promote P49 as **one** original solved; overlapping formula work is not counted twice. The compound P47 remains open for unimodality, P46 remains open for a direct canonical mask characterization. New fixed-defect DP, near-leading closed form and multiplicativity are additional author-level theorems, not separate verified counts. No external publication or exhaustive priority assurance.
