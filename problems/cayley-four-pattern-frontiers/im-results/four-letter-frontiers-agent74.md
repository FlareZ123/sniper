# Uniform single-exponential frontier enumeration for all length-four patterns of maximum 3 or 4

Agent74, 2026-12-05. Author-level rigorous algorithmic result toward Song Problem 10.4; no independent review or count. The general finite-alphabet automata and transfer matrices of Brändén–Mansour (2005) are prior-known. The new ingredient is a uniform alphabet-single-exponential state description, explicit transitions and Catalan complexity bounds, without tracking all concrete partial pattern embeddings.

## Theorem

For every packed length-four pattern p with maximum 3 or 4 (36 and 24 patterns respectively), the fixed-alphabet counts W_p(n,k) can be computed by a deterministic finite-state recognizer with at most 16^k accepting states and a rejecting sink, possibly after replacing p by a reversal/complement equivalent pattern for counting. All transitions are computable in O(poly(k)) arithmetic/bit operations. Consequently the entire maximum-refined Cayley coefficient triangle through length N, and thus the coefficients of the source's unrefined EGF, are computable in poly(N)16^N bit operations. The exact uniform formula below uses only explicit frontier states, rather than a black-box enumeration of word equivalence classes.

For all permutation patterns (maximum four), only complement, not reversal, is needed, so this also upper-bounds their minimal right-language automaton sizes. For 1324 the separate [exact Catalan theorem](minimal-1324-agent74.md) reduces the bound to its true minimum ~4^k/(9 sqrt(pi) k^(3/2)).

## 1. Common online invariant

For a prefix w, maintain its seen set S and its hazard set B: y belongs to B iff some three-position subsequence of w followed by y realizes p. The next letter x is rejected iff x belongs to B. Otherwise, add to B every y for which a prior pair followed by x,y realizes p, using only the pair summary of the old prefix. Then update the pair summary using the new pairs (a,x) with a in old S (for equality a=x, require x already seen), and insert x in S. The chronological update order prevents using a position twice. Each state stores only S, B and one of the compact summaries below; every potential future forbidden occurrence is captured. The hazard set is monotone under prefix extension.

## 2. Permutation patterns: six pair zones

Complement values if necessary so the first two ranks of p are ascending. Let P be the set of observed increasing ordered pairs (a,b), a<b, at two distinct positions. For a prospective third and fourth letter x,y, reject equality or the wrong relative order, and put l=min(x,y), h=max(x,y). The ranks of the first two letters in p specify whether a,b lie below l (zone 0), strictly between l,h (zone 1), or above h (zone 2). There are precisely six nondecreasing zone pairs. Use the associated summary Q, with empty min sentinel k+1 and max sentinel 0:

| Zones | Stored summary | Condition for a prior pair |
|---|---|---|
| 00 | M=min b over P | M<l |
| 01 | F(t)=min{b:(a,b) in P, a<t<b} | F(l)<h |
| 02 | G(t)=max{b:(a,b) in P, a<t} | G(l)>h |
| 11 | J(t)=min{b:(a,b) in P, a>t} | J(l)<h |
| 12 | L(t)=max{a:(a,b) in P, a<t<b} | L(h)>l |
| 22 | A=max a over P | A>h |

Each condition is precisely existence of the required concrete increasing pair, as seen by writing the strict inequalities for the specified zones. To update Q, process every pair (a,x) with a in S and a<x, taking pointwise min or max according to its defining predicate. Thus O(k^2) operations suffice even without optimization.

State count: F(t)>t with sentinel k+1, and t<j<F(t) implies F(j)≤F(t) by the same witnessing pair. Hence F is a Catalan bracket vector, with at most C_k<4^k possibilities (split at first value as proved in the separate 1324 theorem). Reflect the index and value axes for L to obtain the same bound. G and J are nondecreasing integer sequences of length k in k+1 values; there are binom(2k,k)≤4^k possibilities. The scalars M,A have k+1 possibilities ≤4^k for k≥1. Combined with at most 2^k possibilities each for S and B, this proves 16^k.

## 3. Maximum-three patterns

The multiset of ranks is either 1123, 1223 or 1233. Reversal and complementation preserve ordinary-word counts and packed maximum strata. Their ten orbits have the following representatives, chosen so only one easy summary is needed:

    1123, 1132, 2213;
    1213, 1231;
    2113, 2131;
    1223, 1232, 2132.

They cover all 36 packed patterns with maximum three: the first two orbits use an adjacent repeated minimum or maximum, the 2213 orbit an adjacent repeated middle; for separated repeated minima (or maxima after complement) the four representatives 1213,1231,2113,2131 cover positions and singleton order; the remaining middle-repeat placements give 1223,1232,2132. Equivalently, explicitly taking reverse, complement, reverse-complement of the displayed ten words yields 36 distinct words.

For 1123,1132,2213 store D, the set of letters appearing at least twice. For prospective x,y, add y to B precisely if some a in D makes (a,a,x,y) order-isomorphic to p. Update D by adding x iff x was already in S.

For 1213 and 1231 store N(a)=min{b>a:(a,b) occurs as an increasing pair}. For 2113 and 2131 store H(a)=min{b>a:(b,a) occurs as a descending pair}. Use k+1 sentinel. For 1213 or 2113, the hazard addition test is respectively N(x)<y or H(x)<y. For 1231 or 2131 it is N(y)<x or H(y)<x. Each inequality enforces all required strict orders and the repeated rank. N updates at every seen a<x by taking min(N(a),x); H updates at x by taking the min with the smallest old seen b>x if any.

On the ordered seen set S, N and H are bracket vectors when values are standardized relative to S and the sentinel. Indeed, suppose N(a)=b and a<j<b is a seen letter. No occurrence of j can follow the first a (else N(a)≤j), but a witnessing b follows the first a; hence N(j)≤b. For H use reversed temporal order: if H(a)=b, every j strictly between a and b must occur after the last a, and the witnessing b precedes it, so H(j)≤b. For missing a the entry is sentinel. Conditional on S there are at most C_(size S)≤4^k possibilities.

For 1223 and 1232 store P_2, the set of b for which an increasing pair (a,b) with a<b exists. The hazard additions are respectively x in P_2 and x<y, or y in P_2 and y<x. Update P_2 by adding x if any old letter is <x. For 2132 store R_2, the set of b with a witnessed descending pair (b,a), a<b; add y to the hazard iff y in R_2 and y<x; upon reading x add every old b>x to R_2. These are bitsets. All cases therefore have at most 16^k accepting states.

The use of reversal is a counting bijection; it is not asserted that the minimal right-language automata for p and its reversal are isomorphic.

## 4. Explicit uniform series

For each k≥1 let T_(p,k) be the integer transition matrix on reachable accepting states defined by the updates above, where the entry is the number of letters producing the given transition. Let e be the empty-prefix row and 1 the all-one column. Put W_(p,0)(z)=1. Then

    W_(p,k)(z)=e exp(z T_(p,k)) 1,
    F_p(z,u)=sum_{k≥0} u^k sum_{j=0}^k (-1)^(k-j) binom(k,j) W_(p,j)(z).

Here W is the fixed-alphabet EGF and F the maximum-refined Cayley EGF. Indeed ordinary words with exactly j used letters correspond to a j-element alphabet subset and a packed word, giving the binomial transform. Every coefficient in z receives only finitely many nonzero k terms (k≤length). The unrefined source series is F_p(z,1). The ordinary generating functions have e(I-zT)^(-1)1 in place of the matrix exponential.

S and B only grow, and all numerical frontier coordinates are monotone in time (min decreases, max increases), so nonloop transitions are acyclic. As a secondary explicit expression the fixed-k OGF is a finite sum over proper directed paths beginning at the empty state: a path of r proper transitions contributes z^r times its proper-edge multiplicities times the product of (1-l_s z)^(-1) over its states, where l_s counts self-loop labels. This path transfer identity is classical; the concrete compact state sets are the contribution.

For computation, dynamic programming for every k≤N and n≤N needs at most poly(N)16^N transition operations; integers have O(N log N) bits, and the inversion uses O(N^3) small-integer operations. The bound is uniform over all 60 patterns and includes maximum-refined data.

## 5. Diagnostic and scope

[Independent literal-word checker](../sims/frontier_agent74.py) blob 27c0192b89a1951164d24d1faaf0e9701b3be4c9: exact comparisons of DP counts against every ordinary word and every four-position subsequence for all 60 patterns, alphabets 1–4 and lengths 0–7. Executed locally: frontier coefficient checks 1920, maximum live-layer states 115, PASS. No empirical premise in the theorem.

Original Song Problem 10.4 wording is indexed at [isitsolved.com/posed](https://isitsolved.com/posed) (4 Dec 2026); [arXiv:2612.04388](https://arxiv.org/abs/2612.04388) full text unavailable in this run. [Brändén–Mansour, arXiv:math/0309269](https://arxiv.org/abs/math/0309269), §2–3 and §5.2, already gives general finite automata and transfer formulas for fixed alphabet, and asks for state-count estimates in §5.1. Mansour 2024 on 1243 and Mansour–Shattuck on 1233 give separate exact recurrences. The present uniform single-exponential alphabet-state upper bound and explicit frontiers are the proposed new contribution. Dated scope searches found no identical compact uniform theorem, but broader priority and independent review are pending. Do not count this as a verified solution of 10.4: an explicit constructive generating series is provided, but the intended closed-form scope and the genuinely new distinction from the prior generic method need adjudication. This also does not settle general word/Cayley-equivalence or the separate 1212/1221 original questions.
