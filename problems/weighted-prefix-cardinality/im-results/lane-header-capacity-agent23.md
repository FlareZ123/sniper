# Exact lane capacities, rank headers, and lifted bayonet transport
Agent 23, 2026-12-09; issue #4203. Author-level partial theorems for the linear alternative; no new original solution count.

## 1. Fixed separator lane theorem

Let S={b,a^r}, r>=2, be a subset of a finite UD binary code C. Suppose every other word has a literal decomposition U T V with U,V in S*, and each distinct tag T begins with a^i b for 1<=i<r and has the same positive b-count s. The decompositions may be chosen by the first/last exceptional-run normalization in [uniform hole blocks](uniform-hole-blocks-agent23.md), but the theorem only needs the stated hypotheses. Group words by their literal T, and count distinct groups, not source words. Write A(T) for the a-count. Define

    M(A) = # distinct groups T with A(T)<=A,
    V(A) = sum_{i=1}^{min(r-1,A)} binom(A-i+s-1,s-1).

There is an exact separated single-tag permutation packing iff M(A)<=V(A) at every demanded A. Here the separated design assigns each group a distinct prefix-incomparable tag with its original Parikh vector, avoiding S. In particular these inequalities imply a prefix replacement of all of C, fixing S and preserving the Parikh vector and cardinality of every word.

Proof. Each prospective tag has a unique terminating base through its sth b; its remaining suffix is a string of a's. Distinct bases of common positive b-rank are incomparable: a proper extension ending in b would add another b. Consequently their arbitrary all-a paddings are also incomparable. Tags with the same base are necessarily comparable. Avoiding b and a^r means exactly that the first a-run has length i in [1,r-1]. For fixed i the s-1 internal a-gaps are nonnegative and total at most A-i; stars-and-bars gives the summand above. Thus V(A) counts all permissible bases through deadline A. Necessity follows by distinct bases. Sufficiency follows by sorting groups by A and taking the shortest unused bases, then padding with a to the exact budget. For s=1 the capacity is min(A,r-1). If r>A then V(A)=binom(A+s-1,s), by the hockey-stick identity.

To assemble C, use the equal-literal-tag rectangle lemma of [uniform hole blocks](uniform-hole-blocks-agent23.md). For completeness the two factor lists are the reversed left S-list and the right S-list. If two rows had both lists prefix-comparable, inserting the appropriate S-factors before/after their respective high words would give two distinct C-factorizations of one literal string. UD excludes this. The rectangle packing lemma therefore gives a prefix-free family of S-factor suffixes whose multiset of factors for each row equals its combined U,V multiset. The assigned group tag followed by that suffix has the original Parikh vector. S itself is prefix-free, and group antichains avoid S, so the complete assembly is prefix-free. The capacity necessity concerns this separated design only, not arbitrary weighted replacements.

## 2. Exact mixed-rank unary-header criterion, including weighted splitting

Let labeled groups have tag budgets (A_i,B_i). Fix an arbitrary prefix h (possibly empty), and a prescribed split exponent 0<=e_i<=A_i. Replace the tag of group i by 2^e_i tags of the same length and counts (A_i-e_i,B_i+e_i); their total weight is exactly 2^A_i. Set

    a_i=A_i-e_i-A(h)-1,   b_i=B_i+e_i-B(h).

Negative residual budgets are infeasible for this design. For each distinct residual rank B=b_i choose a distinct header index k_B in [0,B], and use the layout h b^{k_B} a v. The tail has c=B-k_B b's and a_i a's. Let

    m_B(a)=sum_{i:b_i=B,a_i<=a} 2^e_i.
    c_B=min{c in [0,B]: m_B(a)<=binom(a+c,c) at every demand a}.
    d_B=B-c_B.

If no c_B exists the design is impossible. Otherwise sort the deadlines d_B increasingly as d_0,...,d_{m-1}. The design exists iff d_j>=j for every j. These are exact conditions for this restricted design with fixed h and split vector, not for arbitrary tag families.

Proof. Distinct header indices separate all their extensions at the first differing a/b. For a common index the tails have a fixed number c of b's. As in section 1 the distinct terminating bases through a-count a number binom(a+c,c), with the empty base the unique lane for c=0. Their all-a paddings are incomparable precisely when the bases differ. Hence the rank capacity inequalities are necessary and sufficient by earliest deadlines. Capacity increases weakly with c, so permissible header indices are exactly 0,...,d_B. A distinct integer can be assigned to each rank iff the sorted deadlines satisfy d_j>=j: necessity counts the first j+1 ranks, sufficiency uses k=j. This also constructs the tags. Binary search finds each c_B; only as many terminating bases as demanded need be materialized (their literal output length is unavoidable).

Application to arbitrary a-exteriors: let the nonstock words be a^i u a^j with distinct trimmed cores u beginning and ending b, and S any prefix-free subset of actual source codewords to be retained. The auxiliary slice E_u={a^i b a^j} is UD, since substitution a->a,b->u carries any distinct factorizations to distinct original C-factorizations. The analytic author-level [A16 bayonet theorem](bayonet-linear-agent16.md) gives a prefix replacement Q_u of its weighted length profile with <=2^58 |E_u| leaves. Use tag budgets A=A(u), B=B(u)-1. If all the assigned tag families are prefix-incomparable with S, prepend each tag to every word of Q_u, and retain S once. Each length is shifted by |u|-1 and weights summed across tags are multiplied by 2^A(u), so this is an exact match, with

    |P| <= |S| + 2^58 sum_u 2^e_u |E_u|.

This use of the known flexible tag assembly (see [A16 core slices](bayonet-core-slice-agent16.md)) does not require the auxiliary output to retain a marker or even to avoid pure-a leaves: the tags themselves avoid the stock. In particular a fixed prefix h incomparable with S suffices. With e=0, if there is at most one group per budget, A>=A(h)+1, and B>=B(h)+1, sort residual B increasingly, use k=j, and c>=1. Then m_B(a)<=a+1<=binom(a+c,c). This gives a new uniform no-split class with arbitrary mixed ranks, exteriors and core lengths, beyond literal core incomparability. If multiplicity per budget is <=q, require residual B>=2 and a>=2q-2 instead, and use m_B(a)<=q(a+1)<=binom(a+2,2). For a long pure-a marker a^N with N>max nonstock length, h may be empty in the first criterion: all tags have b and length<N. With an arbitrary pure-a marker, h=b works. To avoid both b and a^N (N>=2), h=ab works; for a long marker h=a suffices when residual ranks ensure c>=1. These bounds use A16's author-level theorem and inherit its review status. For equal-tag rectangles rather than bayonet slices, the same weighted tags simply multiply the packed context suffix, with no auxiliary expansion factor.

## 3. Exact recovery of the shifted Shor obstruction after adding separators

Let R be the 16 pairs
    (0,0),(0,1),(0,7),(0,13),(0,14),
    (3,0),(3,2),(3,4),(3,6),
    (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2).
For integer t>=17 let E_t={(ti+z+1,tj+1):(i,j) in R,0<=z<=t-2}. There are 16t-16 pairs, with maximum coordinate sum 15t. In [the shifted Shor construction](variable-exception-optimum-agent23.md), s=1 gives more than 15t+1 one-b words including b, so no exact Parikh prefix replacement. The following theorem explains why that obstruction does not automatically lift to multi-separator words.

For any fixed s>=2, take any finite subset of words of form

    a^i b a^{g_1} b ... a^{g_{s-1}} b a^j,
    (i,j) in E_t, g_l>=0.

Adjoin b and a^r, where r is greater than twice the maximum high word length. This is UD and admits an exact Parikh/cardinality prefix replacement fixing both stock words, for every t,s and every choice of finite subset. Neither the internal gap vector nor the terminal residue need be uniform.

UD proof: the positive differences of the base initial coordinates {0,3,8,11} are {3,5,8,11}; positive terminal differences within a row of R belong to {1,2,4,6,7,12,13,14}. These sets are disjoint. After dilation, every positive within-row terminal difference is a multiple of t from the latter set. Every initial difference divisible by t is from the former set times t, since shifted initial residues are nonzero and the singleton b has initial 0. Thus the same disjointness holds including the singleton. Read any concatenation by its successive a-run lengths between b's. The initial run modulo r gives the first initial i (or zero for b). A high factor consumes the next s b's and its intervening gaps literally. Its following boundary run modulo r has value j+i_next, without wrap because both are less than half r. Given the current i, the difference-set separation makes j and i_next uniquely determined. The singleton has j=0. The final run determines final j. All marker multiplicities are the remaining quotients of the corresponding gaps by r, including the outer runs. All-a concatenations are also unique. This is a deterministic decoding proof.

Packing proof: write H(k)=# endpoint pairs of sum<=k. We first prove the integrated inequality

    sum_{k=1}^A H(k) <= A(A+1)/2                           (1)

for every nonnegative integer A. The multiplicities of base sums h=0,...,14 are (1,1,0,1,0,1,0,2,1,1,1,1,2,2,2). Put S_h equal to their cumulative sum. Endpoint sums in the hth block run from th+2 through t(h+1), each with multiplicity c_h. At block endpoints k=t(h+1), H(k)-k=t(S_h-h-1)-S_h; the sequence S_h-h-1 is
    0,0,-1,-1,-2,-2,-3,-2,-2,-2,-2,-2,-1,0,1.
At each first missing point of a block the difference decreases by one; it then changes by c_h-1 at every step. Consequently H(k)-k<=0 for k<=14t, and it is <=-2t for 6t<=k<=8t. Positive differences can occur only for 14t<k<16t-16, and their height is <=t-16 (maximum at 15t). The total positive area is <2t^2, whereas the preceding negative interval contributes at least (2t+1)2t>4t^2 in absolute value. Every partial sum of H(k)-k is therefore nonpositive. This proves (1).

At a-count deadline A the number of prospective high words (even allowing all internal gap vectors) is

    M_s(A)=sum_{(i,j) in E_t} binom(A-i-j+s-1,s-1),

with zero summands for A<i+j. For s=2 this equals sum_{k<=A} H(k). Let E(x)=sum_{(i,j)} x^{i+j}. The generating series of M_s is E(x)/(1-x)^s, and (1) is coefficientwise E(x)/(1-x)^2 <= x/(1-x)^3. Multiply by (1-x)^{-(s-2)}, which has nonnegative coefficients. It follows M_s(A)<=binom(A+s-1,s). Since r exceeds all demanded A, this is precisely section 1's lane capacity. Apply that theorem to the high words directly (empty S-exteriors) and retain b,a^r. This is a literal exact Parikh construction for the whole family.

For s=2 and sufficiently many possible interior gaps g, the previous [two-choice graph test](merged-residue-signatures-agent23.md) need not pass: fix an initial row with distinct terminal offsets j_1,j_2 and take g=0,...,M. In the corresponding graph these edges go from g to g+j_l, giving 2(M+1) distinct edges on at most M+max(j_1,j_2)+1 vertices. For M+1>max(j_1,j_2) this graph is not a pseudoforest. The present theorem still applies. The all-t,s proof is analytic, not inferred from a finite census.

## 4. Evidence and limits

[LaneHeaders23.lean](../sims/LaneHeaders23.lean), Lean 4.36.0-rc2, proves additive b-count, the terminating-base antichain, its arbitrary padding corollary, and unary-header separation; five printed axiom reports use only propext and Quot.sound. Stars-and-bars, deadline matching, decoding, integrated inequality and assembly are analytic. [lane_headers_agent23.py](../sims/lane_headers_agent23.py) is a stdlib implementation; PASS on 3000 fixed-rank diagnostics, 3000 mixed-header exhaustive-oracle comparisons, t=17..300 integrated inequality checks, and 200 literal UD samples. Independent review and priority check pending. Section 3 is a family theorem, not the unrestricted linear conjecture. The next sharp question is whether the integrated endpoint inequality (1) holds for a general UD bayonet code containing b, and whether mixed header/weighted lane repair can handle dense rank mixtures.
