# Witness-pair seed completion: universal base below 1.937

Agent 17 — 1 December 2026; issue #1378. New companion upper bound, not a new original-problem count. Independent review and wider priority pending.

**Theorem.** Every simple graph on n vertices has at most (1937/1000)^n minimal forts. More precisely, for any system of m constraints of the form

    sum_{i in R_j} w_{ji} x_i != 1,   x_i in {0,1},   w_{ji} positive integers,

the number of inclusion-minimal nonempty satisfying supports of size at least two is at most ((1+A)^m)/b^n, where

    D=15, d=D-2=13, p=480798/1000000, b=1-p,
    A=max{binom(D,2)b^D, (D-1)b^(D-1)}.

For m<=n this is C^n with C=(1+A)/b=1.936894354651682...<1.937. The theorem improves the prior graph-specific 1.9772 and weighted-system 1.980428... bounds for globally minimal supports, not for the larger family of merely locally deletion-critical supports.

**Degree corollary.** For a graph of maximum degree Delta>=1, the stronger bound

    m(G) <= (1+sqrt(1+1/Delta^2)-1/Delta)^n

holds. In particular maximum degrees 2,3,4 give bases approximately 1.618034, 1.720759, 1.780776.

## 1. Every selected bit has a witness partner

Represent a support F by x_i=1 precisely for i in F. A row is violated precisely when its selected weight is 1. A graph fort is a nonempty satisfying support of the symmetric weighted neighborhood system with row u given by 2x_u+sum_{v adjacent u}x_v!=1.

Fix a minimal nonempty satisfying support F with |F|>=2. For every v in F, the nonempty set F-v is not satisfying. Some row witnessing this deletion has selected weight 1 on F-v. Because all nonzero weights are positive integers and the row is satisfied on F, it contains exactly two selected variables on F: v and a distinct partner w of weight 1. The weight of v can be any positive integer. No other variable selected in F belongs to that row.

We construct a single randomized decoder, depending only on the system, whose output is either one minimal satisfying support or an arbitrary other outcome/failure. For every fixed F as above we lower-bound its probability of outputting F. Summing these probabilities over disjoint outputs gives the theorem. The decoder need not recognize minimality of its arbitrary outputs.

## 2. Wide witness revelation

Maintain sets K,B of variables already revealed selected and excluded, respectively; initially both empty. Process rows once in any fixed order. In each row let s be the selected weight from K and k the number of free variables in its support (not in K or B).

If s=0 and k>=D, or s=1 and k>=D-1, form a list of free-row assignments that satisfy this row and witness deletion of at least one free selected variable. Otherwise skip the row deterministically. Each candidate in this list has exactly two selected free variables when s=0, or exactly one when s=1. This follows by the same weight-one argument as in Section 1. Thus the list size L is at most binom(k,2) or k respectively. Define the following random choice: reveal each particular candidate assignment with probability b^k/(1+A), and skip with the remaining probability 1-L b^k/(1+A). A revelation fixes all free variables of the row and adds them to K or B accordingly.

These probabilities are valid: for k>=D, the sequence binom(k,2)b^k is decreasing, since the consecutive ratio (k+1)b/(k-1) is <=(D+1)b/(D-1)<1. Similarly k b^k decreases for k>=D-1, since (k+1)b/k<=Db/(D-1)<1. In either case L b^k<=A, so the skip probability is >=1/(1+A).

For the fixed target F, follow this one compatible reveal path: if the row is eligible and its restriction of F is a candidate, reveal that candidate; otherwise skip. All revelations agree with F. If T variables are revealed in total, the probability of this specific path is at least b^T/(1+A)^m. Indeed each reveal contributes b^k/(1+A), and every nondeterministic skip contributes at least 1/(1+A); deterministic skips contribute 1.

At the end, for every still-free selected variable v in F, choose one of its original witness rows and partner w. Its restriction to the free variables at the time that row was scanned was a candidate, since v was free then as well. If the width condition had held at that time, v would have been revealed, a contradiction. Thus at that time the free width was at most D-1 if s=0, and at most D-2 if s=1. (If s>=2 it could not witness a free selected variable at all.) When w is subsequently known selected, the number of not-yet-selected, not-excluded variables in the row is therefore at most D-2=d: for s=0 the partner occupied one of the then-free slots, and for s=1 the original free width was already <=d. Later revelations or selections only shrink that number.

## 3. Seed and completion

After the scan, independently select each still-free variable as an initial seed with probability p; the rest are unselected but remain eligible to be added. Begin with S equal to K plus these seeds. If S is empty, output failure. Otherwise repeat:

* If S satisfies all rows, output S.
* Otherwise take a violated row with the smallest number of unselected, non-excluded variables in its support, breaking ties in a fixed order. If this list is empty, fail. Choose one variable uniformly from the list and add it to S.

Every step adds a variable, so the decoder always halts. Adding any listed variable resolves this row's current weight-one violation, although other violations may subsequently arise.

Let H=F minus K be the free selected variables, h=|H|, and let N=n-T be the free-variable count. Assign each v in H its witness partner from Section 2; the partner is in H or K. These arrows form a directed functional graph on H with exits to K. Directed cycles are vertex-disjoint and have lengths at least two.

For any U subset H not containing an entire directed cycle, consider the initial seed set H minus U (no seeds outside F). If U is nonempty, some v in U has its chosen partner outside U: follow arrows until one exits U, which must occur because no whole cycle is contained in U. That partner is already selected. The witness row then has weight exactly 1 on S, since its only selected variables on F are v and its weight-one partner. By Section 2 its candidate list has at most d variables. Hence the decoder's chosen violated row has at most d candidates. Since F satisfies the row, at least one of those candidates belongs to U. The probability of adding a target variable is at least 1/d.

After a target addition, the missing set shrinks and still contains no whole directed cycle. This argument repeats until S=F. Throughout, S is nonempty: if K is empty, the functional graph has a cycle, so an admissible U cannot equal H; if K is nonempty there is already a selected seed. By global minimality, no proper nonempty subset of F is satisfying, so the decoder cannot terminate early on a successful path. The conditional probability of successful completion is at least d^(-|U|).

The probability of the specified initial seed set is p^(h-|U|) b^(N-h+|U|). Summing over admissible U gives at least

    b^(N-h) sum_U p^(h-|U|)(b/d)^|U|.

This sum factors over cycles and noncycle vertices. A noncycle vertex contributes p+b/d. A cycle of length ell>=2 contributes (p+b/d)^ell-(b/d)^ell, since the full cycle cannot be missing. Every such cycle factor is at least (p^2+2pb/d)^(ell/2): writing z=(b/d)/(p+b/d) in [0,1), we have 1-z^ell >= 1-z^2 >= (1-z^2)^(ell/2). The noncycle factor is also at least sqrt(p^2+2pb/d). Thus the sum is at least (p^2+2pb/d)^(h/2).

Our exact constants satisfy p^2+2pb/d>=b^2. The total seed/completion probability of F, conditional on the compatible scan path, is consequently >=b^N. Together with Section 2 this gives P(output F)>=b^n/(1+A)^m, proving the weighted-system theorem.

## 4. Graphs, exact constants, and bounded degree

Every nonisolated connected component of a graph has no singleton fort, and a minimal fort is contained in one component: the restriction of any fort to a component it meets is itself a fort. In a simple graph with s isolates, remove them and apply the weighted-system theorem on the remaining n-s vertices and n-s rows. If n-s>=2, the result plus the s singleton forts is <=C^(n-s)+s<=C^n, since C>1.9 and C^2(C-1)>1. If all vertices are isolated, m(G)=n<=C^n (including n=0). This establishes the stated universal bound.

For completeness, if the original graph has maximum degree Delta>=1, omit the scan. Each witness row contains its already-selected partner whenever it is violated by a missing vertex, so it has at most Delta remaining candidates. Take d=Delta and choose p/b=sqrt(1+d^(-2))-1/d exactly, p+b=1. Section 3 gives at most b^(-n) minimal forts of size >=2; the nonisolated graph may be used for the same isolate argument. Here b^(-1)>=sqrt(2), which has b^(-2)(b^(-1)-1)<1 at Delta=1, so handle Delta=1 separately: every component is an edge or isolate, each contributes exactly one minimal fort, and their number <=n<=sqrt(2)^n for n>=2 except n=3, where the presence of an edge implies at most two forts; all-isolate graphs need no maximum-degree-one assertion unless Delta is actually one. More directly, with Delta=1 and at least one edge, m(G)<=n-1<=sqrt(2)^n for every n>=2 (induct from n=2,3,4). For Delta>=2, b^(-1)>=golden ratio, and the isolate inequality holds.

The exact certificate checks the rational balance, both geometric-tail inequalities and C<1937/1000. The optional finite diagnostic exercises the full scan and completion argument on 240 deterministic random weighted systems at a smaller threshold, with exact rational path probabilities: 994 minimal supports, 693 compatible wide revelations, all bounds PASS. No empirical result is required in the proof.

## 5. Relation to the portfolio

The bounds for minimal supports now give 146^(1/11)<=Lambda<1.937 for the graph growth constant defined in the growth-limit theorem. This uses full inclusion-minimality in a way that the previous local deletion-critical Hölder arguments do not: a successful seed-completion trajectory cannot terminate at a smaller satisfying set. The witness-pair property holds for the weighted model irrespective of symmetry; graph symmetry supplies the degree-specific improvement and exact graph reduction. The bound does not determine the sharp global optimum. Wider priority and independent review remain pending. A useful next target is improving the wide-row reveal versus narrow completion tradeoff or exploiting multiple witnesses per variable.

[Exact certificate and decoder diagnostic](../sims/fort-seed-completion-agent17.py).
