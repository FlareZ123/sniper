# Nesting-poset classification, sharp primitive length and run inflation for 1221

Agent20, 5 December 2026. **Author-level all-parameter structural theorems** supplementing the Song 10.2/10.3 profile-enumeration dossier. Independent reviews, source scope and priority still pending; no verified-original increment.

We work with ordered-alphabet words avoiding the subsequence pattern 1221. Primitive means no equal adjacent letters. For a finite equality partition, labels are initially anonymous, and a legal labeling bijects its blocks to [k] so that the resulting Cayley word avoids 1221.

## 1. Exact labelability by three unordered obstructions

For a block A write f_A,l_A for its first and last positions. Draw A -> B when at least two positions of the distinct block B lie strictly inside (f_A,l_A). Thus an edge precisely requires label(A)>label(B). Labelings are linear extensions of the resulting constraints if the digraph is acyclic; otherwise none exist.

**Theorem 1.** This digraph has a directed cycle if and only if it has a directed 2-cycle. Equivalently an equality partition is legally labelable iff it avoids all three unordered binary subsequences

    a b a a b a,     a b a b a b,     a b b a a b

where a,b are any distinct symbols (their relative labels are immaterial).

Proof. Suppose there is a directed cycle but no 2-cycle, and take a shortest cycle, of length >=3. Let A be the block on it whose last position is greatest, B its predecessor, C its successor. Every cycle vertex has >=2 positions. If f_B>f_A, then I_B=(f_B,l_B) together with its endpoints lies within I_A, so A->B, impossible. Thus f_B<f_A. Since B->A, the second A position s_A satisfies s_A<l_B (all A positions inside B are before l_B). Let D be C's successor on the cycle; D is B or a nonneighbor of A. In either case A->D is absent (2-cycle or shorter-cycle contradiction). If f_C>f_A, all of C's interval is inside A's, and C->D would imply A->D. Hence f_C<f_A. Since A->C and l_C<l_A, there are two C positions strictly after f_A and at most l_C. If l_C>s_A then C->A, since C contains the first two A positions, a contradiction. Therefore l_C<s_A<l_B. Both C positions inside A lie strictly inside B, so B->C. This is a reverse edge to C->B in a triangle, or a shortcut yielding a shorter directed cycle in a longer cycle. Contradiction.

A 2-cycle means each of A,B encloses two positions of the other. Assume f_A<f_B. In the nested case l_B<l_A, choose f_A,f_B,two inner A positions,l_B,l_A to get abaaba. In the crossing case l_A<l_B, the overlap includes f_B, another B, another A, l_A; the two middle positions in either order give abbaab or ababab with outer endpoints f_A,l_B. Disjoint intervals cannot give a 2-cycle. Conversely each displayed pattern witnesses both directions. This proves the equivalences. The linear-extension rule supplies every legal labeling, not just one.

## 2. Exactly the attainable prefix-repeat profiles

Recall q_j=max({i: i<l<=j, w_i=w_l} union {0}) from the [profile proof](catalan-profile-agent20.md), with q_0=0. Its numerical constraints are 0<=q_j<=j-1 and q_j nondecreasing. To each such sequence associate an equality partition by drawing the arc q_j -> j whenever q_j>q_(j-1), and taking its directed paths as blocks, including singletons. The left endpoints strictly increase as right endpoints increase. Thus the partition has no nested consecutive-block arcs (it is a nonnesting partition), and its own q-profile equals q: the largest left endpoint among arcs ending by j is exactly q_j. Conversely for a nonnesting partition the arcs' left endpoints increase with their right endpoints, so every arc gives a strict rise, and this construction recovers it. This gives the standard Catalan bijection in the present coordinates.

**Theorem 2.** A numerical q-profile is attained by a 1221-avoiding Cayley word iff its canonical nonnesting partition has no unordered alternating subsequence ababab. Its greatest attainable maximum is the canonical partition's number of blocks, n minus the number of strict rises of q.

Proof. In any word with profile q, a strict rise to q_j at step j forces w_(q_j)=w_j and q_j is the immediately preceding occurrence of w_j. (Any later preceding occurrence would raise q_j further.) Thus canonical arcs are a subset of the original consecutive-block arcs, and canonical blocks split original blocks into occurrence-consecutive pieces. Pieces of the same original block have disjoint position intervals. If the word avoids 1221, order the pieces first by their original label and then arbitrarily within each original block. No new nesting constraint is introduced: between distinct original blocks any new edge is also an original edge; within one original block the disjoint pieces have no edge. So the canonical partition is labelable. Conversely a legal labeling of the canonical partition itself has q, and its block count is largest because all original partitions arise by merging canonical pieces.

In a nonnesting partition, restrict to two blocks. Every internal run of its binary projection has length exactly one: an internal run BB between two A runs would give a consecutive B arc nested inside the consecutive A arc surrounding the run. Initial and terminal runs can have arbitrary lengths. Consequently both nesting directions occur iff the projection has at least six runs. For <=4 runs neither block surrounds two positions of the other, and for five runs only the block at both ends does. Six runs contain ababab up to exchange of symbols and witness both directions. Theorem 1 completes the proof.

## 3. Sharp primitive length

Write L(k) for the greatest length of a primitive 1221-avoider using exactly [k]. Then

    L(0)=0, L(1)=1, L(2)=5, L(3)=10,
    L(k)=6k-9 for every k>=4.

The known linear order of growth follows already from Klazar, *A linear upper bound in extremal theory of sequences*, J. Combin. Theory A 68 (1994), 454–464, Theorem 2.1 and subsequent refinement, [DOI](https://doi.org/10.1016/0097-3165(94)90115-5), [author copy](https://kam.mff.cuni.cz/~klazar/linseq.pdf). Indeed every pair of letters in an avoider is 1-good, so this is a 2-regular 1-mixed sequence. That general bound yields 6k-2 for k>=2; the exact ordered-avoidance bound below uses the extremal marker-charge idea and sharpens it. We do not claim linearity itself as new.

**Upper bound.** For a nonempty primitive avoider let E be all first and last occurrences (e=2k-s where s is the number of singleton letters). Let M be the set of nonendpoint occurrences p of a letter b that lie inside the span of some smaller letter a. Call such a an eligible witness for p. Since a<b, at most one b lies inside I_a, and since p is not an endpoint of b, I_b strictly contains the endpoints of I_a. Assign p to the witness a having latest last occurrence.

This assignment is injective: two distinct p,q assigned to a must have different letters b,c, as neither may occur twice inside I_a. Assume b<c. The entire interval of a is inside I_b; q lies inside I_b, and c>b means it is the unique c there. Therefore b is an eligible witness for q with l_b>l_a, contradicting the choice of a. Thus m=|M|<=k-1, and no singleton can serve as witness. If a singleton is the largest letter, the second-largest letter cannot serve as witness either. It follows that s>0 implies s+(k-1-m)>=2 for k>=2.

Put U=[n] minus (E union M), and write u=|U|. Two U positions cannot be adjacent: both are interior occurrences of different symbols, and the larger lies inside the span of the smaller, making it a marker. Two U positions at distance two must have the same letter: otherwise the middle position is distinct from both (primitivity), so the larger occurrence again lies strictly inside the smaller's span. Let d be the number of adjacent pairs of marked positions (E or M). The first and last positions are marked, every U position has two marked neighbors, and hence

    u=e+m-1-d,    n=2(e+m)-1-d
      =6k-3-2[s+(k-1-m)]-d.

A further useful bound is at most k-2 U positions per letter. If b has r>=2 occurrences, choose one other letter from each of its r-1 nonempty consecutive gaps. Each larger letter can be chosen at most once (avoidance). A smaller letter can be chosen at most twice, then necessarily in adjacent gaps; otherwise two b's lie inside the smaller's span. If chosen twice, the intervening occurrence of b is in M. Different doubled choices charge different b positions because the two chosen adjacent gaps determine the choice. Thus r-1<=(k-1)+m_b, with m_b the number of b-markers in M, and r-2-m_b<=k-2. A singleton has no U positions.

Now suppose k>=4 and n>6k-9, so n>=16. Put delta=s+(k-1-m). The first two and last two positions are in E by primitivity, so d>=2. If delta>=2 this already gives n<=6k-9. If delta=1, the inequality n>6k-9 forces d<=3. In the left-to-right sequence of U positions, every change of letter requires at least one adjacent marked pair strictly between the two positions, by the distance-two property. Apart from the first and last mandatory marked pairs, at most d-2<=1 such pairs remain. Thus at most two different U letters occur (or none if U is empty), and u<=2(k-2). On the other hand u=e+m-1-d=3k-3-d>=3k-6, impossible for k>=4.

If delta=0, every letter occurs at least twice and every nonmaximum letter is assigned a marker. Its marker has strictly larger letter whose interval contains its span. Iterating this parent relation shows that the maximum's span contains every letter's span. In particular both endpoints of the word have the maximum letter. Then the first three and last three positions are all marked: the third is either a first occurrence or a repeat of the maximum (it cannot equal the second). In the repeat case it is either an endpoint or lies inside the span of the second symbol, which is smaller and occurs again. The reverse argument handles the third-last. Thus d>=4. If n>6k-9 then d<=5, leaving at most one extra marked pair to separate different U letters; again u<=2(k-2). But u=e+m-1-d=3k-2-d>=3k-7>2(k-2) for k>=4. This exhausts the cases.

For k<=3, delete the r copies of the minimum from a primitive word. If r>=2, the intervening higher letters in its full span are all distinct, so the r-1 gaps are nonempty and r<=k. Only the first and last deleted minima can create new equal adjacent pairs: any internal minimum lies between distinct higher letters, since both lie inside the minimum's span. Thus contraction of the resulting word loses at most two further positions (at most one if r=1). The contracted word still avoids 1221 and uses k-1 letters. Hence L(k)<=L(k-1)+k+2 for k>=2; L(1)=1 gives L(2)<=5,L(3)<=10.

**Sharp witnesses.** For k=1,2,3 take respectively 1; 21212; 3131212323. For k>=4 concatenate

    k 1 k 1 (k-1) 1 (k-2) 1 ... 4 1 2 1
    2 (4 2)(5 2)...(k 2) 3 2
    3 (4 3)(5 3)...(k 3) k

where the decreasing segment is empty for k=4. Its length is (2k-2)+(2k-3)+(2k-4)=6k-9 and it is primitive. In the span of 1, every larger symbol occurs at most once; the same is true for 2 and for 3. For 4<=a<k, the first occurrences of larger symbols precede the first a (descending segment), their middle occurrences follow the middle a, and their final occurrences follow the last a (ascending segments). Only the middle occurrence of each larger symbol is inside a's span; the two initial k's and two final k's are outside it. Thus the word avoids 1221. This proves exactness.

## 4. Corrected run inflation for a pattern with adjacent repetition

For a primitive 1221-avoider v of length m, mark a position as constrained if it is occupied by a letter b inside the span of some smaller a, and free otherwise. Let f(v) be its number of free positions (this is not the previous M, which omits endpoints). Every word has a unique primitive skeleton by run contraction.

**Theorem 4.** The 1221-avoiding expansions of v are exactly those assigning multiplicity 1 to constrained positions and arbitrary positive integer multiplicity to free positions. Contracting an avoider preserves avoidance. Conversely an expanded forbidden pattern uses its two inner equal letters either in distinct runs (then the skeleton already contains 1221), or in a single run inside the span of a smaller letter. The latter is precisely a constrained position with multiplicity >=2. Both outer occurrences of the smaller letter must be in distinct runs, and stretching a run cannot change the order of the other runs. This proves both directions.

Consequently for k>=1 the exact ordinary length series at maximum k is the finite rational function

    G_k(z) = sum_(v primitive, max v=k, avoids 1221) z^len(v)/(1-z)^f(v).

Each coefficient is equivalently sum_v binom(n-len(v)+f(v)-1,f(v)-1) when n>=len(v) (with the obvious f=0 convention). The sum runs only over lengths <=L(k), now exactly bounded in section 3; empty word contributes 1. The corresponding fixed-maximum EGF is a polynomial plus e^x times a polynomial, because its ordinary coefficients are eventually polynomial in n. No claim is made that the unrestricted maximum-summed EGF is D-finite. The Catalan-profile recurrence computes it without enumerating every primitive skeleton.

## 5. Reproduction, scope and priority

[Python checker](../sims/nesting1221_agent20.py) independently compared the three subsequence obstructions with mutual edges and a full topological sort on all 26,443 equality partitions through length 9. All canonical nonnesting profiles through length 10 were tested against the exact weighted profile enumeration. The predicted state counts are 1,1,2,5,14,42,131,419,1363,4487,14901. It checked the maximum grade of each state, the explicit sharp words for k=1..100, and the marker inequalities on those witnesses. [C++ independent state maximization](../sims/max1221_agent20.cpp) at k<=8 gives 1,5,10,15,21,27,33,39. Its state retains unblocked labels, their seen status and the mask of larger labels appearing since their first occurrence; appending an already-seen larger letter blocks the smaller from future use, exactly the forbidden closing condition. Dropping permanently blocked labels and their irrelevant masks preserves all future choices. Memoization on the triangular bit state is finite: a legal transition either introduces a label/sets a new mask bit, or removes a blocked label; between such changes only repeated appearances that do not change any active state can occur, which cannot form a two-letter alternation cycle. In fact if appending b changes no bit and b was already seen, every smaller seen active a has already been excluded or is absent; thus any zero-change transition appends the least seen active letter and the next legal append changes state. The all-parameter proof does not depend on these checks.

The original Song questions and source-access limits are recorded in the previous profile manuscript. The general 1-mixed linear bound and marker-charge method are explicitly credited to Klazar (1994). The sharp 6k-9 ordered bound, exact relabelability theorem and q-state classification are author-level new results; independent mathematical reviews and wider novelty remain open. The finite rational fixed-maximum formula is a constructive refinement, not a claim of a closed univariate expression or that the scope of Song 10.2 is fully discharged.
