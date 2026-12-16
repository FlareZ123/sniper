# Lin–Fu four-statistic identity for every length with at most seven descents

Agent 120, 2026-12-13. Author-level partial theorem, independently checkable exact rational-function certificate. This is not a solution of the unrestricted original conjecture. The source and prior work are in [the dossier](../README.md); Agent 99's [recurrence and rmax=1 theorem](recurrence-and-rmax1-agent99.md) remain applicable. Hossain's 2023 two-ascents theorem concerns a different slice (two ascents, not a bounded number of descents).

## Theorem

For every n>=1 and every d in {0,1,...,7}, the distribution of (rmin,lmin,rmax,asc) on permutations of [n] avoiding 23-1-4 with exactly d descents equals the distribution of (zero,max,strict rmin,rep) on 110-avoiding inversion sequences with exactly d+1 distinct values. In particular asc=rep=n-d-1. The proof compares exact rational generating functions for the whole infinite range of n. It does not extrapolate a finite enumeration in n.

## 1. Run words for the permutation side, valid for arbitrary d

For any permutation with exactly d descents, cut at every descent to form d+1 nonempty maximal increasing runs numbered 0,...,d from left to right. For i=1,...,n let w_i be the index of the run containing value i. The word is surjective, and determines the permutation uniquely: for each symbol r in increasing order, list the values i carrying that symbol in increasing order.

Conversely, this reconstruction has exactly d descents if and only if for every r<d there is an occurrence of r+1 preceding an occurrence of r in w, since this says that the maximum of run r exceeds the minimum of run r+1.

The permutation avoids 23-1-4 if and only if w avoids the following **subsequence** configurations:

    s r r t with 0<=r<s<=t<=d.                               (1)

Indeed a forbidden occurrence has adjacent ascent a<b in some increasing run r, then a smaller c<a in a strictly later run s>r, then a larger e>b in a run t>=s. The four values in increasing order c,a,b,e give (1). Conversely any four occurrences of (1) specify such labels c<a<b<e. If a and b are not consecutive in run r, replace them by any consecutive pair of run-r labels in [a,b]. The inequalities and order of runs still yield the required adjacent ascent, with c and e later in the permutation. When s=t, c<e ensures their correct order in their common increasing run.

The three record statistics have simple descriptions on w, with strictness important:

* rmin(P) equals the number of weak prefix maxima of w: w_i >= w_j for every j<i. Smaller values in the same run precede i, and smaller values in a later run prevent it from being a right minimum.
* lmin(P) equals the number of strict prefix minima of w: w_i < w_j for every j<i. A smaller value in the same run precedes i, so equality does not suffice.
* rmax(P) equals the number of strict suffix maxima of w: w_i > w_j for every j>i.

These assertions include the vacuous first/last positions.

## 2. Rank words with markers for the inversion side, valid for arbitrary d

Write the distinct values of an inversion sequence in increasing order 0=a_0<a_1<...<a_d, and replace each entry a_r by r, giving a surjective rank word v. Avoidance is exactly that v has no subsequence r r s with s<r. If p_r is the first position of r, validity of the inversion sequence is exactly a_r<p_r for each r.

Encode the choice of actual values by markers: put one marker of type r at position q_r=a_r+1. Thus 1=q_0<q_1<...<q_d and q_r<=p_r. Conversely every such increasing assignment gives exactly one inversion sequence. Markers are positions in the word, not inserted extra symbols. Its zero statistic counts letters 0, strict rmin counts strict suffix minima of v, and max counts the markers that coincide with the first occurrence of their own type: an equality a_r=i-1 forces i=q_r<=p_r<=i. All later occurrences of that type are strictly below their index maximum.

Use t for length, x for the first statistic (rmin or zero), y for the second, z for the third. We now construct finite weighted automata computing their ordinary generating series F_d^P(t,x,y,z), F_d^I(t,x,y,z), for each fixed d and all lengths.

## 3. Exact automata

In both automata, at each step choose the next letter r and whether this is its last occurrence. The state S is the set of letters already seen, and R is the set of letters whose last occurrence has not yet been marked. Initially S is empty and R is the entire alphabet. A letter must be in R to be emitted; a last marker removes it. Termination requires R empty. There is exactly one successful marking per surjective word (mark each last occurrence); impossible guesses cannot reach acceptance. On a last occurrence of r, the suffix record weight is z exactly when r=max R (P) or r=min R (I), with R measured just before removing r. For example, in P a larger letter in R must occur later because the current letter is r; conversely all removed letters have finished. All transitions have length weight t.

**Permutation automaton.** Maintain flags D_r recording that r+1 has already occurred before r. Maintain h_r for r<d, the minimum s>r for which s r has already occurred, or sentinel d+1 if none. The latter is relevant only when r is still in R and h_r<=max R. All other h_r can be reset to the sentinel, because the future maximum cannot increase. On reading r<d:
* reject if h_r<=max R. Such a transition would complete s r r while a letter t>=s remains in the future (since r<s, choosing r cannot remove that t).
* update h_r by taking its minimum with the least already seen s>r; leave it unchanged if none.
* set D_r if r+1 is already in S.
Then add r to S, optionally mark its last occurrence and update R. If marking the last r<d, reject unless D_r is now true, since the required descent would otherwise become impossible. Normalize every h_k irrelevant to the new R as described above. The transition's x weight is present exactly when r>=max S (before reading r), its y weight exactly when r<min S, and its z weight according to the last-mark rule. Empty S uses maximum -1 and minimum d+1. Acceptance requires every D flag and R empty. These rules recognize precisely (1) and the descent constraints: a forbidden subsequence is rejected at its second r, and every such rejection necessarily yields a forbidden continuation in any accepted last marking. Pruning and normalization cannot remove an accepted word.

**Inversion automaton.** State M is the largest letter that has repeated, initially 0; a next letter r must satisfy r>=M, because otherwise a prior repeated larger letter gives 110. After reading r already in S, update M to max(M,r). This recognizes exactly 110 avoidance. State K is the number of markers already assigned, initially 0. Each step optionally assigns the next marker K (if K<=d), incrementing K by 1. The emitted letter must be less than the updated K. Thus every marker is assigned no later than its first occurrence, and the first marker 0 is forced on the first step, which must emit 0. All positions have at most one marker. The x weight is present iff r=0, y iff a marker of type r is assigned on this step, and z by the last-mark rule. Acceptance requires R empty and K=d+1.

## 4. Finite exact rational-function certificate

For a fixed alphabet there are finitely many states. After deleting self-loops, the reachable state graphs are acyclic. This follows in the inversion case because S grows, R shrinks, and M,K are nondecreasing. In P, S grows, R shrinks, D grows. Whenever these sets are fixed, h_r can only decrease (normalization may reset a value only when R shrinks). Thus any nontrivial directed cycle would be constant in all coordinates, a self-loop. The implementation also explicitly detects a recursion-stack cycle, and rejects it if encountered.

Every self-loop has weight t or tx, and there is at most one self-loop at each state. There is no first/last weight on a self-loop, since S and R do not change; in I no marker can change and a repeated letter r must be M to keep M unchanged. In P, if two different letters a<b could be self-loop letters, both are already seen and in R. Reading a then makes h_a<=b<=max R, so it cannot leave the state unchanged while allowing another a. Hence both cannot loop. This argument also covers h normalization because R remains fixed. No transition can occur with both last choices yielding the same state since R changes on a last choice.

Trim nonaccepting dead states. Recursively identify states with identical signatures (acceptance flag, multiset of self-loop weights, multiset of weighted edges to already identified lower states). This identification preserves generating series, including transition multiplicities; it is only a speed optimization, not an assumed equivalence of the two automata.

Each path in the non-loop DAG from the initial state to an accepting state gives one term

    t^l x^u y^v z^w / ((1-t)^a (1-tx)^b),                   (2)

where l is the number of non-loop edges, u,v,w sum the record weights of these edges, and a,b count the states with the two loop types along that path. The path can visit each state at most once; all possible numbers of loop traversals are summed by the geometric factors. Group identical sextuples (l,u,v,w,a,b) and count paths by exact nonnegative integer additions along the DAG.

Compute A,B as the maximum a,b over both path tables, respectively. Multiply the difference of the two path sums by (1-t)^A (1-tx)^B. For each sextuple with signed path-count difference c, the resulting polynomial contribution is

    sum_{j=0}^{A-a} sum_{k=0}^{B-b}
      c (-1)^(j+k) binom(A-a,j) binom(B-b,k)
      t^(l+j+k) x^(u+k) y^v z^w.                          (3)

The [graph generator](../sims/runword_graph_agent120.py) and [integer checker](../sims/runword_polynomial_agent120.cpp) implement precisely this calculation. No analytic continuation, floating point, modular probability, evaluation at random points, or unproved coefficient bound is used. Path counts use checked unsigned 128-bit addition; the numerator uses arbitrary-precision signed integers. Packed path exponents are bounded by the maximum non-loop DAG length, which the generator checks to be below 64; numerator exponents are separately checked before packing. This makes the finite procedure an exact certificate for the entire formal rational identity, not merely a check of finitely many initial lengths.

Execution:
    python3 runword_graph_agent120.py 0 1 2 3 4 5 6 7
    g++ -O3 -std=c++17 runword_polynomial_agent120.cpp -o runword_check
    ./runword_check 0 1 2 3 4 5 6 7

The results from local execution are:

| d | P states after reduction | I states after reduction | A | B | numerator monomials visited | nonzero |
|---|---:|---:|---:|---:|---:|---:|
|0|3|3|0|1|0|0|
|1|10|10|1|3|14|0|
|2|33|27|4|5|190|0|
|3|117|64|7|7|865|0|
|4|444|141|10|9|2553|0|
|5|1785|298|13|11|5952|0|
|6|7496|615|16|13|11932|0|
|7|32516|1252|19|15|21541|0|

For d=7 the path tables have 70,734 and 69,442 distinct sextuples, respectively; 117,573 have a nonzero signed difference before denominator clearing. Their exact cancellation in (3) is a genuinely multivariate identity. Since the clearing factors have formal constant term 1, each zero polynomial proves F_d^P=F_d^I at every coefficient, including every length n. This completes the stated bounded-descent theorem.

## 5. A transparent bijection for d=1

The d=1 case also has a short direct proof. A permutation with one descent is A B, two increasing runs. Let l=min B and r=max B. By (1), at most one label strictly between l,r lies in A. Thus B is [l,r] or [l,r] minus one interior hole h.

* Without a hole, the descent forces r<n. Map to 0^r a^(n-r) with a=r-l+1. Here zero=r, max=2 iff l=1 and otherwise 1, strict rmin=2, matching the permutation's rmin,lmin,rmax.
* With a hole l<h<r, map to the word with zeros through position r except an a at position h, followed by a at every position after r, where a=h-l. This has r-1 zeros, max=2 iff l=1, and strict rmin=1 if r=n and 2 otherwise. The corresponding permutation has exactly these record counts.

Conversely a two-distinct-value 110-avoiding sequence has positive value a and either no a before the last zero, or exactly one a there. Recover the interval and possible hole by reversing these formulas. The bounds 0<=e_i<i ensure the recovered labels are valid. Hence this is a direct bijection for every length, not an asymptotic argument.

## 6. General research frontier

The run-word/marker automata are exact for arbitrary d. Their rational identities have now been certified for d<=7, and all d can be tested without enumerating permutations of unbounded length. The observed denominator bounds A=3d-2, B=2d+1 for d>=1 and maximum non-loop length 4d+2 occur in the computed instances; they are observations, not needed as universal assertions. Finding a uniform algebraic transformation or combinatorial bijection between the two automata remains the full-conjecture obligation. Simple merging of the first largest-letter block with its neighboring run is not generally avoidance-preserving: w=(2,0,2,0,0,1,0) satisfies the run-word rules for d=2, but deleting the first 2 and replacing the remaining 2 by 1 gives (0,1,0,0,1,0), containing 1 0 0 1.

Source/priority: Lin–Fu, EJC 93 (2021), 103282, Conjecture 4.2; Beaton–Britt arXiv:2612.16039v1, Conjecture 1.4 and Theorem 1.5; Hossain, Permutation Patterns 2023, two-ascents special case (https://2023.permutationpatterns.com/booklet/bookletco.pdf#page=79 and https://2023.permutationpatterns.com/p/hossain.pdf). Scoped source and literature lookup 2026-12-13 did not locate the bounded-descent all-length theorem. Independent review, exact replay, and broader priority checking remain pending. No new complete-original count.
