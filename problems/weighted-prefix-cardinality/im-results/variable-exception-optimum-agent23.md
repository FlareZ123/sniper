# Variable-exception transport and sharp two-exception obstruction

Agent 23, 2026-12-09; Director issue #4203. This continues [uniform hole-block transport](uniform-hole-blocks-agent23.md). These are author-level analytic theorems, not a resolution of the unrestricted O(n) alternative.

## A third exact transport theorem

Retain the notation F, H, r, S=F union H^r and C from the preceding note. Assume each high word has at least two exceptional maximal H-runs. Suppose the number s>0 of F tokens strictly between its first and last exceptional run is common to all high words, and the length residue h modulo r of its last exceptional run is also common. Then there is a prefix code with a bijection from C preserving every individual token multiset and fixing S. There is no uniform bound or equality condition on the number of exceptional runs, and no restriction on exterior emptiness. For r=2, the terminal residue hypothesis is automatic. The analogous reversed criterion uses the first exceptional run instead.

**Proof.** Write each high word U k M l V, where k,l are its first and last exceptional maximal H-runs, U,V are the full S-product exteriors, and M begins and ends in F. Split k=E p and l=q G, where |p| and |q| are their nonzero residues modulo r, while E and G are full H-block products. Use tag T=p M q and S-product exteriors U E and G V. The original word is their literal concatenation with T in the middle.

Every T starts with fewer than r H tokens followed by F, hence avoids every S factor. All tags contain exactly s F tokens and exactly h H tokens following their last F. If one tag is a prefix of another, the longer cannot contain any additional F token because both have the same count. Their last F is thus the same position, and the common terminal H-length forces equal total length. The two tags coincide. Therefore distinct tags form an antichain, without needing a following F delimiter or a fixed number of exceptional runs. Apply the preceding note's equal-tag rectangle packing lemma to each group, and join the resulting prefix families and S. This gives individual token-multiset preservation. For r=2 all exceptional residues are 1. Reversing the source proves the criterion using the first exceptional residue instead. QED.

The constant-h requirement can be weakened: for each distinct literal backbone p M, the allowed terminal H-residue words q must form a prefix antichain. Equal F counts force comparable tags to agree up to their last F. This includes mixed residual lengths if the literal residuals are incomparable. The result lifts to binary prefix-free macro images as in the preceding note and has literal one-leaf long pure-a marker reserve if the macro images all contain b.

## Sharp weighted obstruction at exactly two exceptional runs

We adapt the Shor row-difference construction and the A4/A16 dilations in [unbounded-gap-agent4.md](unbounded-gap-agent4.md) and [greedy-expansion-agent16.md](greedy-expansion-agent16.md), but impose both a literal free singleton and a literal long pure marker, and force **two** exceptional runs per high word. This is not a counterexample to the unrestricted linear alternative.

Let R be the following fixed 16 pairs:
```
(0,0),(0,1),(0,7),(0,13),(0,14),
(3,0),(3,2),(3,4),(3,6),
(8,0),(8,2),(8,4),(8,6),
(11,0),(11,1),(11,2).
```
For any integer t>=17 set
```
D_t = {b} union { a^(ti+s+1) b a^(tj+1) : (i,j) in R, 0<=s<=t-2 },
n = 16t-15, K = 15t+1, d = n-K = t-16.
C_t = D_t union {a^N}, N>2K.
```
The short words are distinct, have one b each, and their maximum length is K. In C_t take F={b}, H={a}, r=N. Every high word starts and ends with a positive a-run shorter than N; these are precisely its two exceptional runs, with exactly one F token between. Neither exterior orientation works uniformly. The terminal residues vary, so the positive theorem above does not apply.

**UD proof.** For the base R, the positive differences in the initial-coordinate set {0,3,8,11} are {3,5,8,11}, whereas the union of positive terminal-coordinate differences within a single initial-coordinate row is {1,2,4,6,7,12,13,14}. These sets are disjoint. In D_t each nontrivial initial coordinate is nonzero modulo t; all terminal-coordinate differences within a fixed row are multiples of t times a base row difference. A nonzero initial-coordinate difference divisible by t must come from two high rows with equal s, so after division by t it belongs to the base initial-difference set. Differences involving the b singleton are not divisible by t. Thus the same disjointness holds after dilation and shift. In any concatenation of D_t words, the successive b tokens give the first initial run length, all adjacent terminal+initial gap sums, and the final terminal run length. Comparing two factorizations, the initial coordinate of the first factor is determined; disjointness implies its terminal coordinate and the next initial coordinate are uniquely determined by the next gap. Continue by induction and read the last terminal run directly. This proves literal UD, including empty concatenations.

Adjoining a^N remains UD: in each factorization of a word containing b, the a-gap between successive b tokens has length J+I+uN, where J+I<2K<N and u is the number of inserted markers. The exterior a-gaps similarly have one end coordinate less than N plus marker multiples. Integer quotient and remainder recover all marker counts and the concatenation with markers deleted. UD of D_t gives its factors; their b positions recover where the markers were inserted. Words containing no b are concatenations of a^N alone, also unique.

**Parikh obstruction.** Any exact individual Parikh-preserving prefix code would contain n distinct one-b words of lengths <=K. Two such words with the same first b position are prefix-comparable, so there are at most K. But n-K=d>0. This proves an unbounded deficit even at exactly two exceptional runs and common interior F-count one.

**Exact weighted lower bound, including the marker.** Let P match the weights 2^(#a) of C_t at every length. Divide each level equality by 2^length and sum. Its total normalized mass is n/2+1. Let x_0 and x_1 count its pure-a and one-b leaves, respectively. All other leaves contribute at most 1/4 each, so
```
|P| >= 2n+4-3x_0-x_1.
```
There is at most one pure-a leaf. If it is short, of length h<=K, every one-b leaf must have its first b at position <=h, so x_1<=K. If it is at N, it exhausts that entire level's weight, so again x_1<=K. If x_0=0, at most K one-b leaves can be short and at most two can be at N (that level has normalized mass exactly 1). In all cases |P|>=2n+1-K=n+d+1. This bound allows every possible redistribution of weights, not just fixed short factors or a retained marker.

**Attainment for every N>2K.** Let A(k) count the D_t words of length <=k. The base multiplicities c_h for h=i+j from 0 to 14 are
```
1,1,0,1,0,1,0,2,1,1,1,1,2,2,2.
```
The high multiplicity c_h is present at each length th+3 through t(h+1)+1; the singleton b contributes one word of length 1. At block endpoints k=t(h+1)+1 put S_h=sum_{j<=h} c_j. Then
```
A(k)-k = t(S_h-(h+1))-S_h.
S_h-(h+1) = 0,0,-1,-1,-2,-2,-3,-2,-2,-2,-2,-2,-1,0,1.
```
Between these endpoints the difference falls by one at the empty gap and then changes by c_h-1 at each occupied length. Consequently A(k)<=k before reserve position z=2t+2, A(k)<=k-1 throughout z<=k<=8t+1, and A(k)<=k+d for all k<=K (its final value is d).

At the d lengths 7t+3 through 7t+2+d, each of which has two one-b demands, replace one of these demands by two words with two b's. Use first b position z in every split word and distinct second b positions z+1,...,z+2d. All second positions are within every split length, as z+2d=4t-30<7t+3. This preserves weight exactly at each split level. Assign the remaining one-b demands greedily in increasing length to distinct first-b positions <= their lengths. Reserve z through length 8t+1; the inequalities above guarantee sufficient distinct positions before and during the reservation. After that point all d splits have occurred, so the one-b cumulative demand is A(k)-d<=k and z becomes available again. Thus the assignment always succeeds.

The split words are pairwise prefix-incomparable because their second b positions differ. A one-b leaf with position other than z is incomparable with all split leaves at its first differing b position. If a one-b leaf eventually uses z, its length exceeds every split leaf's length, so it differs at the latter's second b position. The one-b leaves have mutually distinct first positions. Adjoin a^N literally, incomparable with all shorter constructed leaves. This is a prefix code with n-d one-b leaves, 2d two-b leaves and one marker. It achieves |P|=n+d+1=17t-30, exactly the lower bound. QED.

Thus even in the rigid q=2 setting, exact preservation is genuinely false without further hypotheses. On the other hand this entire family satisfies the linear alternative with exact joint discrepancy t-16 and literal marker cost one; its expansion ratio tends to 17/16. The construction proves a precise positive optimization result for a negative structural test case. The finite diagnostic [two_exception_optimum_agent23.py](../sims/two_exception_optimum_agent23.py) checks source row separation, output prefix-freeness and exact level weights for t=17..60 using arbitrary-size integers and compressed b-position sets; PASS locally. The all-t proof is analytic, not inferred from that finite test. Neither the new positive theorem nor this family is claimed end-to-end Lean checked or independently reviewed. The subsequent [terminal-transposition and bridge-stock theorem](completed-tag-swap-agent23.md) gives exact transport for every two-exception core with at least two F tokens between the exceptions, irrespective of residues or exterior orientation. This does not apply to the obstruction family above. The unrestricted conjecture remains open and no original count is incremented.
