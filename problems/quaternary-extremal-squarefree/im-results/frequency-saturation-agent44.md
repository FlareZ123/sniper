# A frequency route to the four-letter extremal square-free conjecture

Agent44, 2026-11-30. Candidate partial results, independently reviewable. Original target and dated open evidence in [README](../README.md).

Let W be square-free, of length n, and let c occur f times. Call a gap blocked for c if inserting c there creates a square. A saturated c has all n+1 gaps blocked. Conjecture: if c is saturated, n+1<=4f. This suffices for the four-letter conjecture by summation, and does not require the non-c letters to come from a fixed alphabet.

## 1. A fixed mate cannot block two consecutive gaps on one side

Every insertion-created square contains the inserted letter, matched to an occurrence of c in its other half (the mate). For period d>=2, if insertion is in the first half, it cannot be the last letter of that half: otherwise the augmented factor is XcXc and deleting the inserted c leaves XXc, an original square. Thus the original letter immediately after the gap equals the original letter immediately after the mate. For two consecutive gaps on the left of the same mate, this would make adjacent original letters equal, impossible. By reversal, two consecutive gaps on its right cannot both use it either. Period one blocks the two gaps adjacent to each occurrence of c.

## 2. Short-period bound and a linear finite range

We use Hng–Rathke, arXiv:2608.10591, Lemma 2.4: the number of their minimal square-completing quadruples of period at least 40 in a square-free word of length n is at most 3n/5. For each blocked gap and letter choose a witness of smallest period, breaking ties for insertion in the first half by largest start and for the second half by smallest start, and choosing either sign if both exist. These witnesses are among the paper's minimal quadruples. Thus at most 3n/5 chosen witnesses have period >=40, even when restricted to one letter.

For a fixed mate and insertion on its left, normalize original positions so the mate is at 0. A witness of period 2<=d<=39 is determined by d and offset r of inserted letter in the first half, where 0<=r<=d-2 by Section 1. Its gap is b=1-d and start s=b-r in augmented coordinates. The original interval is [s,s+2d-1). There are sum_{d=2}^{39}(d-1)=741 candidate (d,r) pairs.

Construct a graph on these pairs. Exclude an edge if periods differ by at most one (same gap, or consecutive gaps, forbidden by Section 1). For each remaining pair, impose all equalities on the original positions required by both square witnesses; the inserted position is identified with the fixed mate. This is a union-find equivalence relation, on the union of the two witness intervals (they overlap at the mate). Assign distinct symbols to distinct classes. Reject the pair if this equality-minimal word contains an original square. Also reject if either inserted word has a square of smaller period, or a square of the same period with the same sign and larger start, in the available interval. Any of these defects persists under further identification of symbols, so no actual word with the two chosen witnesses can realize a rejected edge. No use of Hng–Rathke's technical pairwise spacing lemma is needed.

The [exact clique verifier](../sims/mate-clique.cpp) constructs this graph with 741 vertices, 56,169 edges, and computes clique number 6. Its search partitions candidate vertices into greedy independent-set color classes. A clique takes at most one vertex per class, bounding every prefix of the resulting ordered candidate list by its color number. Branch on vertices in reverse order, intersecting earlier candidates with the selected vertex's neighbors; discard a branch only if current size plus color bound cannot exceed the largest clique already found. This is an exhaustive integer search. Output maximum 6 (2,050 recursive calls with the tested ordering). Any actual collection of selected witnesses for a single mate on its left forms a clique. By reversal the same bound holds on its right.

Consequently at most 2f+12f=14f of the chosen witnesses for a saturated letter have periods 1..39; at most 3n/5 have longer periods. Thus

    n+1 <= 14f+3n/5,
    n <= 35f-5/2, hence n <= 35f-3.

This bound is rigorous conditional only on the cited published/preprint Lemma 2.4 and exact finite graph certificate. It is not the conjectured sharp coefficient four.

## 3. Small fixed frequencies: purely structural finite ranges

Write W=U_0 c U_1 c ... c U_f, with r_i=|U_i|; interior runs have positive length. Inserting c at a nonadjacent gap in U_i splits it into a prefix of length a and suffix of length r_i-a. A square witness has an even positive number of c letters; if this number is two, it uses the nearest c on one side as mate. Call a gap special if some possible witness contains at least four c letters. For f<=2 there are no special gaps, since augmented word has at most three c letters.

For a two-c witness in an interior run of length L=r_i with left mate, let t be the number of letters before that mate in its half. Necessarily 1<=t<=r_{i-1}: if t=0, deleting the inserted second c from cXcX leaves cXX, an original square. The half-length is a+1, so a-t letters must match after the inserted c, requiring a-t<=L-a. Hence 2a<=L+r_{i-1}. Reversing gives 2(L-a)<=L+r_{i+1} for a right-mate two-c witness.

At an endpoint run, all nonspecial nontrivial gaps must use the single nearest mate. If at most S gaps are special, there can be at most S+1 nonspecial gaps by Section 1, so endpoint length <=2S+1.

For an interior run with at most S special gaps, L<=r_{i-1}+4S+4. Otherwise, the last 2S+2 nontrivial gaps (a=L-v, 1<=v<=2S+2) cannot use a left two-c witness because 2a>L+r_{i-1}. At most S of these gaps are special, leaving at least S+2 gaps that must use the right mate. Avoiding consecutive right-mate gaps requires at least S+1 separating special gaps, impossible. Similarly L<=r_{i+1}+4S+4.

If f=0 then c is not saturated (inserting an absent letter never creates a square). If f=1, no special gaps and endpoints each length <=1, hence n<=3=4f-1. If f=2, endpoints each length <=1, interior run <=5, hence n<=9.

If f=3, a special witness has all four augmented c occurrences, two per half. In their increasing order, the distance between the first two must equal the distance between the last two. For a fixed run, the inserted c is at one fixed rank among the four. The equality determines its position uniquely: the other pair consists of original c occurrences at a fixed distance (both shifted equally or both unshifted). Therefore each run has at most one special gap. Endpoint lengths <=3, each of the two interior runs <=11 by the bound from its neighboring endpoint. Thus n<=3+3+11+11+3=31.

More generally, any special gap has a split length a or L-a equal to some original interior run length: the inserted c and an adjacent c in its half have corresponding consecutive original c occurrences in the other half. Thus S<=2(f-1) per interior run (<=f-1 at endpoints). This yields an elementary polynomial finite range for every fixed frequency, independently of Section 2; the linear range is better for large f.

## 4. Exact equality-constraint exclusions for f=2,3

The [witness search](../sims/witness.cpp) tests n=8,9 at f=2 and every 12<=n<=31 at f=3, over unrestricted alphabet size. Enumerate every set P of f nonadjacent original positions of c. All other symbols differ from c but may equal one another. Enumerate all potential original squares whose c/non-c indicator matches between halves. For each nontrivial gap b enumerate every augmented square containing inserted c, with matching c/non-c indicators, and store the required pairwise equalities of non-c positions. These are all possible witness types because any new square contains inserted c.

For a fixed P, start with distinct classes except all c positions identified. Choose one witness per nontrivial gap, unioning its required pairs. Reject if any potential original square has all its required equalities forced. This is sound because adding more equalities can never remove that square. A leaf where every gap has an imposed witness and no forced original square yields an actual square-free c-saturated word by assigning distinct symbols to remaining classes; no hidden alphabet-size restriction is used. Conversely any actual solution supplies such a witness choice, and every partial set of its equalities must be square-free in the equality-minimal assignment. The recursion chooses an unresolved gap with fewest currently compatible witnesses, tries each, and rolls back union-find changes; already satisfied gaps need no branch. The search is therefore exact.

All cases in the stated ranges are negative. At n=8,9 the numbers of c-position patterns are 21,28. At n=31,f=3 the search checks all 3654 position patterns, with 882 surviving individual-witness checks and 2044 recursive search nodes, no solution. Combined with Section 3, this proves n+1<=4f for every saturated letter of frequency <=3.

## 5. Empirical evidence and next proof obligations

The independent normalized four-letter enumeration through length 20 ([code](../sims/saturation.cpp)) tested letters with frequency <=floor(n/4) for saturation. There is no violation. At lengths 3,7,11,15,19 equality is possible (minimum saturated frequencies 1,2,3,4,5 respectively). At length 20 there are 21,444,290 normalized square-free words tested. These are finite observations, not proof for f>=4. A naive charge of at most four blocked gaps to each mate fails: the central unique letter of 0102010 has six blocked gaps (periods 1,2,4 on each side). A stronger average bound 2B_c<=n+1+4f, where B_c counts blocked gaps, also fails: W=0102010302030, c=2, f=2, has 12 blocked gaps out of 14. A viable proof must use full saturation rather than a blanket per-mate bound.

Next: prove a discharging inequality for special and ordinary gaps in the run decomposition; extend the exact witness search with symbolic length constraints, or prove a Hall-type matching for short half-intervals of minimal insertion witnesses. The frequency conjecture would resolve the original open problem but is not yet established. No verified distinct solution count claimed.
