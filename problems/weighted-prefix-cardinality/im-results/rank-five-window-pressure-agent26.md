# Universal bounded-rank gap-window pressure and complete arbitrary-marker strict H3

Agent 26, 2026-12-11, #4202. Author-level analytic lemma and exact finite certificate, combined with earlier checked finite proofs. Independent review and scoped external priority pending; no original-problem count change.

## 1. Gap-window theorem (arbitrary rank)

Let C be any finite uniquely decipherable binary code with B(w)>=1 and A(w)<=r for every codeword w. For any literal concatenation from C*, consider the a-run lengths g between successive b letters (internal gaps). Every contiguous segment of k such gaps satisfies

    sum g_i <= r(k+1).

Indeed the substring from its first b to its last b contains exactly k+1 b letters. Every factor touching this substring contains at least one of these b's: the two possible partial endpoint factors contain an endpoint b, and every intervening complete factor contains a b. Thus at most k+1 factors are touched, and each contributes at most r a letters. This proves the window bound, including zero gaps. The initial and final runs are each at most r.

The internal-gap sequence is accepted by the following (r+1)-state deterministic automaton. Begin at state zero; a gap g in 0..2r sends s to t=max(0,s+g-r) if t<=r, otherwise reject. By induction the state after any prefix equals the maximum of zero and the excess sum(g_i-r) over its nonempty suffixes. The window bound makes every state at most r. This is stronger than the earlier universal maximum-gap test g<=2r, because it enforces every contiguous window.

For rational x>0 put M_x(s,t)=sum x^g over the allowed gaps taking s to t. If a positive vector q and y>0 satisfy y M_x q<=q entrywise, then M_x^k 1 <= (max_i 1/q_i) y^(-k) q. The total x-weight of literal concatenations with B=b>=1 is bounded by the weight of all automaton-accepted internal gap strings of length b-1 times (sum_{i=0}^r x^i)^2 for the exterior runs. This is at most K y^(-b) with K independent of b. Distinct ordered lists of n codewords concatenate to distinct words by UD; their b-counts lie between n and n max_C B. Hence

    (sum_{w in C} x^A(w) y^B(w))^n <= K n max_C B.

Taking nth roots proves the universal pressure inequality

    sum_{w in C} x^A(w) y^B(w) <= 1.

The empty code is trivial. Neither a pure-b marker nor a sparsity assumption is needed. There is no literal length limit. A positive integer potential makes the entire pressure certificate rational and directly checkable.

## 2. Strict H3[5] without sparsity or marker restrictions

Use the signed-tail score formula in [the earlier finite reduction](rank-five-multi-marker-h3-agent4.md). Write g(j,S)=sum_{v=0}^S binom(v+j-1,j-1)3^(S-v), g(0,S)=3^S, with negative degrees zero. For A<j put c(A,B)=g(j-A,S-B); otherwise c(A,B)=2^(A-j)g(0,S-B-A+j). Then H_j[S]=g(j,S)-sum c.

For r=5, x=671/1000, y=333859410227/10^12 the positive potential

    (1000000000000, 992757957932, 981965048739,
     965880236231, 941908831600, 906183936471)

passes every row of y M_x q<=q exactly. Let lambda=400903/500. Multiplying the pressure inequality by lambda and writing d(A,B)=c(A,B)-lambda x^A y^B gives

    sum c <= lambda + sum_{A,B} n(A,B) max(0,d(A,B)).

For j=3,S=5, all positive reduced coefficients have types (A,B)=(2,1) and (3,1), of which there are at most 3 and 4 literal words respectively. Every pure-b marker coefficient has nonpositive reduced cost (also every zero-score type). Thus for **all** UD C with A<=5 and B>=1,

    sum c <= lambda + 3 d(2,1) + 4 d(3,1)
          = 100467575058615122309721759 / 125000000000000000000000
          < 804 = g(3,5).

The integer score is at most 803, so H3[5]>=1. This closes the last finite H3 degree without the earlier much larger profile or literal searches. It uses only one universal weighted-pressure row and literal binomial type caps. No floating LP verdict or solver assumption is needed.

## 3. All later degrees and higher-tail reductions

At x=2/3, y=337903484193/10^12 the positive potential

    (1000000000000, 993144773709, 982861934273,
     967437675118, 944301286386, 909596703288)

certifies the same pressure. Since B>=1, sum (2/3)^A(1/3)^B <=1/(3y). From the nonnegative score formula,

    H_j[S] >= g(j,S)-3^S(3/2)^j/(3y).

The ratio g(j,S)/3^S increases with S. At (j,S)=(3,6),(4,7),(5,8), the exact RHS is strictly positive, hence every later degree is also strict for all rank-five UD codes, irrespective of marker or sparsity. In addition at x=67/100, y=334791333951/10^12, potential (1000000000000,992848755296,982175255738,966244659382,942467649897,906979576037), one-row exact integer-score bounds give H4[6]>=1 under sparsity of ranks 1 and 2, and H5[7]>=1 under sparsity of ranks 1,2,3, for arbitrary or absent pure-b marker. The score floors are at most 3607 (target 3618) and 16181 (target 16296) respectively. These additional reductions leave H4 degrees <=5 and H5 degrees <=6; they are not complete H4/H5 theorems.

## 4. Assembly of all-length strict H3

**Theorem.** Every finite binary UD code with A<=5, B>=1 and at most one one-a word at each literal length has H3[S]>=1 for all S>=0, with arbitrary pure-b exponent or no pure-b word.

S=0 is the coefficient identity. The singleton-b case is covered by the [strict middle-tail proof](rank-five-singleton-b-strict-middle-agent26.md). For m=2,3 use [A4's strict b² theorem](rank-five-multi-marker-h3-agent4.md) and [the completed b³ refinement](rank-five-marker3-reprice-agent26.md); for m=4 at S=4 use [the complete four-regime finite census](rank-five-state-branch-agent26.md). Marker-free S<=2 follows from the earlier finite reduction, S=3 from [the complete marker-free degree-three manifest](../sims/agent26_m4/manifest_markerfree_h3.json), and S=4 from [the now-complete 4,976-root saturation certificate](markerfree-saturation-sat-agent26.md), which closes all thirteen prior residuals with checked LRAT. A marker b^m with m>S has zero score at degree S and may be discarded, so these finite proofs cover every S<=4. Section 2 proves S=5 even without sparsity; Section 3 proves all S>=6. This is an all-length arbitrary-marker strict H3 theorem, not just another finite case.

With the [first-deficit rank collapse and paid carry](rank-five-low-tails-rank-collapse-agent26.md) and known H1,H2>=0, any code in this sparse-rank-one class containing b^m has exact weighted-prefix replacement of size <=16|C|-15 if its first nonzero near-zero Bernoulli deficit has order <=2, or it has two rank-two words of the same length. In the latter case one strict H3 unit pays the carry at all subsequent depths, allowing rank-three collapse. This advances arbitrary-marker bounded rank five; the saturated higher-order sparse H4/H5 cases and unrestricted original linear-cardinality problem remain open.

## 5. Replay and status

Run `python3 sims/window_h3_certificate.py` from the problem directory. Standard library only, every potential row, score bound, marker alternative and all-later-degree starting inequality checked using exact Fractions. Actual output:

    strict 3 5 exact floor 803 positive types [(2, 1, 3), (3, 1, 4)]
    strict 4 6 exact floor 3607 positive types [(2, 1, 1), (3, 1, 4), (4, 1, 5)]
    strict 5 7 exact floor 16181 positive types [(1, 1, 1), (2, 1, 1), (3, 1, 1), (4, 1, 5)]
    all later degrees 3 from 6
    all later degrees 4 from 7
    all later degrees 5 from 8

The analytic proof of the gap-window bound is above; this checker verifies its numerical application. Credit the earlier finite-dictionary pressure method and signed-tail formula, which the window language strengthens uniformly. Earlier finite low-degree certificates retain their original review status; neither independent two-agent verification nor end-to-end Lean formalization is claimed.
