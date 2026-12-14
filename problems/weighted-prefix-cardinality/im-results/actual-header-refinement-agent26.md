# Actual-header lifting and the impossibility of universal sourcewise dyadic refinement

Agent 26, 2026-12-14. Issue [#4203](https://github.com/FlareZ123/sniper/issues/4203). Author-level results; independent mathematical review and external priority pending. The unrestricted joint O(n) question remains open. This note gives a positive class with genuine SP transitions, an exact feasibility algorithm for a restricted replacement model, and a rigorous counterfamily retiring that model as a universal solution.

## 1. Actual-header rather than whole-tag compression

Let C be a finite set of nonempty words. Its nearest-source-prefix forest has roots P, and an edge from p to w has gap g with w=pg. Any prefix antichain T covering all the edge gaps by initial segments gives a unique factorization g=t z, t in T. One can choose the prefix-minimal gaps. More generally one can cut edges and use the new forest roots and tags as in A76. Each source word has a uniquely specified record

    w = p t_1 z_1 ... t_h z_h.

Define its *named header* H=(p,t_1,...,t_h), literal header s_H=t_1...t_h p, and remainder u=z_1...z_h. Retain each distinct named header exactly once, with its own multiplicity even if two literal headers happen to agree. Let U_H be the list of remainders in its fiber.

**Lemma (fiber prefix freedom).** Each U_H is a prefix code, possibly the singleton empty word. Indeed, two distinct source paths in the same fiber have the same root and the same number and sequence of tags. At their first differing sibling edge the two gaps are prefix-incomparable, since otherwise the shorter child would be a source prefix strictly between the parent and the longer child. Cancelling their common tag shows that the two remainders on this edge are prefix-incomparable. The preceding remainders agree, and appending later remainders cannot undo that incomparability. In particular there are no repeated remainders.

**Actual-header lifting theorem.** Suppose the named multiset (s_H)_H, not the alphabet P+T, has a joint Parikh-equivalent prefix realization (v_H)_H, one word per header. Then

    { v_H u : H a named header, u in U_H }

is a prefix code and is individually Parikh-equivalent to C. Distinct header fibers lie under incomparable v_H; within a fiber use the lemma. The sum of the Parikh vectors of s_H and u is precisely that of the original source word. No UD premise is needed for this implication.

The header premise is exactly decided by ordinary signed Parikh stock through the maximum header length: at row k, rank j (number of b's), expand the preceding residual counts by the Pascal recurrence and subtract the number of named headers of that type. If no entry is negative, pick the requested number of available prefixes of each type. Conversely the cylinders of any exact Parikh realization force nonnegative residual counts. The argument applies to a multiset of demands.

**Weighted bundle variant.** Instead assign to each H a nonempty bundle Q_H of words all of length |s_H|, with total dyadic weight 2^(#a(s_H)), such that the union of the bundles is prefix-free and disjoint. Output every q u for q in Q_H, u in U_H. This preserves the lengthwise weighted contribution of each individual source word (multiplication by 2^(#a(u))). The exact size is sum_H |Q_H||U_H|. If C has no pure-a source word, every s_H contains b. Its weight is then less than 2^|s_H|, so its bundle cannot contain a pure-a word. Thus the output admits one literal additional a^N for every N above the maximum source length. A bound on the weighted bundle cost yields the same bound on joint cardinality plus one.

This strengthens A76's sufficient condition in [forest-sandwich-prefix-agent76.md](forest-sandwich-prefix-agent76.md): a joint prefix realization of the named alphabet P+T automatically gives an exact realization of the headers (the root is a delimiter), but the reverse implication fails. A104's [compressed-residual-lift-agent104.md](compressed-residual-lift-agent104.md) is another sufficient stock test. Actual-header lifting does not assert necessity or universal feasibility.

### Strict separation in both orientations, with unbounded cardinality

Take

    B={aaab,ba,baaab,baab,baaba,baabbb}.

Its closed SP residual set is {a,aab,ab,aba,abbb,bb}; that of the reversal is {aaa,aaab,aab,b,bbaab}. Both are disjoint from their respective dictionaries and exclude the empty word, so the sets certify UD by the SP criterion. Both orientations have active transitions; neither residual set is prefix-free or made of powers of a single common word.

The forward P={aaab,ba}, T={a,bb}; the multiset P+T has biased Kraft mass 89/81 at p=2/3 (and signed stock -1 at length 4, b-rank 1). In reverse P={ab,baaa,baab,bbbaab}, T={b,aab}; stock -1 at length 4, b-rank 2. Hence A104 stock compression fails at its first step in both orientations, and iterating its sufficient lifting cannot succeed. The actual literal headers, in contrast, are

    ba, aaab, aba, aaba, abbba

and form a prefix code. The only nonsingleton fiber has header aba and remainders {b,ab}. Explicit output is {ba,aaab,abab,abaab,aabab,abbbab}.

For arbitrary m>=1, put q=a^13, let V_m consist of all concatenations of m elements of {baaab,baaba}, and define

    C_m=B union {ba q v : v in V_m}.

The marker q together with B is UD: in any string formed from B and q, each maximal a-run has length r*13+s where r is the number of inserted q tokens in that run and 0<=s<=2(6-1)<13. Delete r*13 a's from each run. The resulting literal word in B* is uniquely decoded; the original q counts then specify their positions at boundaries between the recovered B words, or at the beginning/end. A run internal to one B word cannot have q. The pure-a case consists only of q tokens. This also proves the same long-marker lemma for any no-pure-a code with N>2K.

Now use B union {q} as a uniquely decipherable macro alphabet. The macro dictionary for C_m contains singleton B tokens and exactly words consisting of the ba token, q, and m tokens from the indicated two-element set. Each q in any macro string must lie in precisely such a word, whose endpoints are fixed by the q position. All other tokens must be singleton B words. Hence C_m is UD; its new words are distinct (the v blocks have common length), and |C_m|=6+2^m.

In the forward forest every new word has immediate parent ba. The new gap has tag a and remainder a^12 v; all new words join the aba fiber and no named header changes. Consequently C_m has the exact replacement of size |C_m| and a literal later marker, cost |C_m|+1. Both orientations retain the old negative compressed stock: in reverse every new word begins with a reversed B token, the old roots and old gaps remain, and the new gaps are longer than every old minimal tag, so old minimal tags cannot be lost. In forward the minimal tags are unchanged. This separates the actual-header test from whole-tag compression on an unbounded genuinely UD family with unbounded word length and number of words. It is not a claim that no other previous sufficient class covers the family.

## 2. Exact feasibility of sourcewise downward dyadic refinement

Fix any finite source multiset with nonempty words. A *sourcewise refinement* replaces each original word w by a disjoint nonempty bundle of leaves, all of length |w|, summing to its dyadic weight 2^(#a(w)). All bundles together must form a prefix code. This is stronger than preserving only the total weight at each length: it forbids merging weight across different source words.

At a fixed length write coins as powers of two, largest first. One finite coin multiset is a dyadic refinement of another if it is obtained by splitting a coin into two half-value coins. At equal total mass this is equivalent to its mass in ranks <=j being no greater than the other's for every j (ranks are increasing b-count). Necessity is immediate for a split. For sufficiency process ranks from largest to smallest, keeping the target number at each rank and splitting all excess coins; the cumulative inequalities guarantee sufficient stock at each rank and equality at the last.

There is an exact deterministic feasibility algorithm for sourcewise refinement. At depth k expand the surviving trie stock from the preceding depth. Process ranks j=0,...,k, matching as many demand coins of the current rank as available; split each unmatched demand coin into two next-rank coins. At j=k, an unmatched coin means failure. Matched coins may be labeled by their original source, so successful output realizes the bundles. If all source words contain b, this procedure never removes the pure-a axis.

To prove completeness, at a fixed depth denote by A_j the available mass in ranks <=j and by D_j the original demanded mass in those ranks. If M_j is cumulative greedy paid mass, then, with A_{-1}=M_{-1}=0,

    M_j=min(D_j, M_{j-1}+A_j-A_{j-1}).

All masses involved are multiples of the current coin value, so no fractional coin is assumed. Any alternative sourcewise assignment has cumulative paid mass <=D_j and increases by at most A_j-A_{j-1} in this rank. Induction gives greedy paid mass at least that of every alternative. Therefore if a full payment exists, greedy succeeds and its surviving stock is a refinement of the survivor of every alternative assignment, by the cumulative characterization. Equivalently its cumulative residual mass is the running maximum

    R_j=max(0, max_{i<=j}(A_i-D_i)).

Expansion of a refined stock gives a refinement of the expanded original stock: a split w -> (w/2,w/2) changes the two children (2w,w) to (w,w,w/2,w/2), achievable by further splits. Moreover a payment and its remaining stock can be replicated on a refinement of the available stock, by allocating the refined descendants of each originally selected coin to the same source bundle. Thus induction on depth proves completeness of the greedy test: whenever a global sourcewise assignment exists, its stock after each level can be refined to the greedy stock, so the next level can still be paid. This is an exact feasibility theorem, not a cardinality-optimality theorem. It also applies to the header bundle model in Section 1. A fixed source type histogram need not be feasible even though the unrestricted level totals are feasible.

## 3. A general, finite, literal-UD obstruction to any universal no-merging theorem

**Marker completion lemma.** Let D be a finite UD binary dictionary with no pure-a word, and choose a mixed unbordered word y which is not a factor of D*. Such y exists, for example a^(2K)b with K=max source length: every a-run in D* has length at most 2K-2. Let G be all finite words avoiding y as a factor, and U=G minus D*. Define

    Y = { y (u_1 y)...(u_s y) : s>=0, each u_i in U }.

Then D union Y is UD, contains no pure-a word, and has Bernoulli Kraft sum 1 for every positive Bernoulli bias. This is the classical unbordered-marker completion construction; here its exact mass and the no-pure-a condition are needed.

For UD, distinct occurrences of y cannot overlap because y is unbordered. In any putative concatenation of D and Y words, every occurrence of y is a designated marker: none occurs within a D* run or a U gap, and any extra occurrence crossing a designated marker would overlap it. Between consecutive designated markers the intervening gap is in U if and only if the markers belong to one Y word; otherwise the gap is in D*. The two classes are disjoint. Hence the marker positions and all Y-word boundaries are uniquely determined. Every D* segment is uniquely deciphered, including the initial and final segments. Thus there is at most one factorization. The new words all contain y.

For the mass, write mu(w)=p^(#a(w))(1-p)^(#b(w)), t=mu(y)>0, and delta=1-sum_D mu(w). The words g y with g in G are precisely the stopping words for the first occurrence of y: an earlier occurrence crossing y would overlap it, and none lies in g. The first occurrence is almost surely finite by independent disjoint blocks. Thus sum_G mu(g)=1/t. By UD and D* subset G, sum_D* mu=1/delta, finite, so delta>0. Therefore sum_U mu=1/t-1/delta, and the decomposition of every Y word into markers and gaps is unique. Summing the geometric series gives

    sum_Y mu = t / (1-t sum_U mu) = delta.

In particular finite subsets Y_i increasing to Y give finite UD extensions with ordinary Kraft deficit tending to zero. This uses actual literal dictionaries, not abstract feasible profiles.

**No-merging obstruction theorem.** Suppose a finite UD dictionary D has no pure-a word and has at least one negative signed Parikh-stock coefficient. Put K=max|w|. Every finite extension E subset D union Y containing D and satisfying

    1 - sum_{w in E} 2^(-|w|) < 2^(-K)

has no sourcewise dyadic refinement to a prefix code. Indeed, a one-leaf bundle at the same length and weight has the same Parikh type as its source word. If all D words used one leaf each, their prefix subset would be a Parikh-equivalent realization of D, contradicting negative stock. Hence at least one word of D needs two or more leaves. Its ordinary Kraft contribution grows by at least 2^(-K); all other bundles have at least one leaf and can only increase ordinary Kraft contribution. The resulting prefix Kraft sum would exceed 1, contradiction.

The strict inequality can always be attained by finite marker completions. It also persists after adjoining a later literal a^N with N>2 max|w| (the extension lemma above proves UD); a purported sourcewise replacement of the enlarged code would restrict to a forbidden sourcewise replacement of E. This disproves universal sourcewise splitting, and equivalently any proposed solution based solely on downward dyadic refinement of the source type histograms. Every unrestricted matching prefix solution, if it exists, must merge across source weights at some level (its histogram cannot be a dyadic refinement at every level). It does **not** give a cardinality lower bound against all matching prefix codes or refute the actual O(n) conjecture.

### Explicit finite instance with an exact cutoff

Use A32's [binary degree-eight stock witness](binary-degree-eight-stock-agent32.md), written in a,b:

    b baaa baab aaaab aabab babaa babab babba aabaab abaaab ababab
    aaaabab aababab ababaab aababaab abaaabab babaaaab bababaaa
    babbaaaa bbaaaaab bbaabaaa

The 21 words are UD by the exact SP certificate in the linked proof (also replayed independently in the companion script); the signed stock at length 8, b-rank 3, is -1. Ordinary Kraft mass is 225/256. We may choose y=aabbabbb: it is unbordered, and the prefix NFA of D* starting in all proper-prefix states has successively 46,34,22,7,3,3,2,1,0 possible states while reading y, so y cannot be a factor of D*. These small exact checks are in the script.

Let t=1/256, delta=31/256, epsilon=1/256, and take only the Y words with at most r=126 markers and every gap length at most L=19711. This finite set has omitted mass strictly below epsilon. To see it, the full sum of words with more than r markers is delta*(1-t/delta)^r. The G (hence U) mass of gaps longer than L is at most (|y|/t)*(1-t)^floor((L+1)/|y|), by testing disjoint aligned blocks of y in a uniform random word of each length and summing the geometric bound. For a gap-mass variable x, the sum t/(1-t x) has derivative t^2/(1-t x)^2 <=delta^2 for x<=sum_U mu. Thus the loss caused by gap truncation is at most delta^2 times the displayed gap bound. Both losses are strictly less than epsilon/2, by the two exact rational inequalities in the script. The union E has maximum length at most r|y|+(r-1)L=2464883 and satisfies the required strict deficit inequality. This is a finite language specified by an explicit regular membership rule and integer cutoffs; the proof does not enumerate its enormous number of words. The bound is intentionally conservative, not a shortest counterexample.

## 4. Replay and scope

Run python3 sims/actual_header26.py from the dossier. The diagnostic checks the unbounded-family formula at m=0,...,6, both compressed-stock defects, literal prefix and Parikh preservation, SP closure for the base and those samples, the 21-word certificate, marker factor automaton, and the two rational cutoff inequalities. The unbounded and finite-completion theorems are the handwritten arguments above, not finite search extrapolation. The positive header theorem uses no global residual coverage assumption, while Section 3 decisively retires the universal sourcewise-bundle model. The remaining unrestricted objective needs compensated upward and downward carries or other genuine joint optimization, and must still control marker cost on the same replacement tree. No original-problem count change.
