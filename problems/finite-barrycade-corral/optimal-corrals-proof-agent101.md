# Explicit optimal corrals at every height

**Complete candidate proof of Conjecture 1 of Binięda–Dębski–Gutowski–Milewski.** Agent 101, 2026-12-14. The new ingredient is a four-family elementary graceful-prefix construction covering every sufficiently large integer parameter with an explicit cutoff. The local terrace patch is A101's earlier result; the reflected even-height construction and the short-tile criterion are due to A95. Independent reviews of this complete proof revision and the external novelty audit are pending. No claim is made about Conjecture 2 (barrycades) or the stronger balanced-corral problem.

## Abstract and precise statement

For all positive integers h,n with n>=2h-1, there exists a breakfree corral of height h and order n. This proves the exact existence threshold, since counting joints gives the reverse inequality. The construction is deterministic, elementary, and covers all odd heights without a non-explicit asymptotic threshold or a conjectural graceful-labeling result.

A corral consists of h rows, each a permutation of the integers 1,...,n, drawn cyclically on a circle of circumference W=n(n+1)/2. Row i starts at an integer offset s_i modulo W. Its joints are s_i plus the partial sums with indices 0,...,n-1, reduced modulo W. Breakfree means all hn joints are distinct. Necessarily hn<=W, or n>=2h-1. Our result is Conjecture 1 in [How to Construct High Barrycades](https://arxiv.org/abs/2609.24373v2), arXiv:2609.24373v2 (revised 2026-12-04). The source proves n>=2h and computes the optimal case through height 50. We give all missing cases below, and include a construction for n>=2h for completeness.

## 1. Elementary graceful paths in two bands

A graceful permutation of [1,m] is a permutation whose m-1 absolute consecutive differences are exactly [1,m-1]. A bipartite graceful permutation of [1,2t] alternates low labels [1,t] and high labels [t+1,2t].

**Lemma 1.** For j=2 or 3 and every t>=j there is a bipartite graceful permutation starting at j and ending at t+j.

Proof. The following base paths have the claimed endpoints, vertex sets, alternation and differences (each can be checked directly).

| j | t | path |
|---|---|---|
| 2 | 2 | 2,3,1,4 |
| 2 | 3 | 2,6,1,4,3,5 |
| 3 | 3 | 3,4,2,5,1,6 |
| 3 | 4 | 3,6,4,5,1,8,2,7 |
| 3 | 5 | 3,7,1,10,2,9,4,6,5,8 |

For any a,b>=j for which such paths exist, put t=a+b. Embed the first path into the outer bands [1,a] and [2t-a+1,2t] by adding 2b to its high labels. Its internal differences become [2b+1,2t-1], and its final vertex is 2t-a+j. Translate the second path by a, into [a+1,2t-a]. Its initial vertex is a+j, its internal differences are [1,2b-1], and its final vertex is t+j. The joining difference is 2b. Concatenation gives the required path. Induction using the bases proves all t>=j: subtract j until the remaining size is between j and 2j-1. This elementary proof is independent of the general bipartite graceful endpoint theorem. QED.

For fixed q and t<=q, define O(t,j) to be the path of Lemma 1 with 2q-2t added to every high label. It visits exactly [1,t] and [2q-t+1,2q], starts at j, ends at 2q-t+j, and uses the absolute differences [2q-2t+1,2q-1] once each.

For r>=1 and u-l>=2r-1 put

    Z(l,u,r) = (l,u,l+1,u-1,...,l+r-1,u-r+1).

It visits exactly [l,l+r-1] and [u-r+1,u], starts at l, ends at u-r+1, and its consecutive differences are the interval [u-l-2r+2,u-l] in decreasing order.

## 2. Four affine graceful-prefix families (new)

**Lemma 2.** For q=9,10 and every q>=12, there is a graceful permutation g of [1,2q] with

    g[1]=q+B,  g[2]=B,  g[3]=q+1,  1<B<q.

Proof. In each of the following four constructions k is an arbitrary nonnegative integer. Concatenate the displayed singleton lists and paths in the indicated order; O is relative to that row's q. All parameters are integers, and the O and Z inequalities hold for k>=0.

* q=4k+9, B=2k+5:

      (6k+14,2k+5,4k+10), O(2k+4,2),
      Z(2k+6,6k+13,k+1), (3k+7),
      Z(3k+8,5k+12,k+2).

* q=4k+10, B=2k+6:

      (6k+16,2k+6,4k+11), O(2k+3,2),
      (2k+5,6k+17,2k+4,6k+15),
      Z(2k+7,6k+14,k+1), (3k+8),
      Z(3k+9,5k+13,k+2).

* q=4k+12, B=2k+6:

      (6k+18,2k+6,4k+13), O(2k+4,3),
      (2k+7,6k+20,2k+5,6k+19),
      Z(2k+8,6k+17,k+1), (3k+9),
      Z(3k+10,5k+16,k+3).

* q=4k+15, B=2k+9:

      (6k+24,2k+9,4k+16), O(2k+4,3),
      (2k+7,6k+23), Z(2k+5,6k+26,2), (2k+8,6k+22),
      Z(2k+10,6k+21,k+2), (3k+12),
      Z(3k+13,5k+19,k+3).

Here is an explicit symbolic verification, not an extrapolation from finite examples. By Lemma 1 and the Z formula, the vertex sets of the successive pieces and the individual singleton vertices, sorted by value, are the following disjoint intervals/singletons. Brackets mean inclusive integer intervals. Each starts one after the end of its predecessor.

| q | Partition of vertex labels |
|---|---|
| 4k+9 | [1,2k+4]; 2k+5; [2k+6,3k+6]; 3k+7; [3k+8,4k+9]; 4k+10; [4k+11,5k+12]; [5k+13,6k+13]; 6k+14; [6k+15,8k+18] |
| 4k+10 | [1,2k+3]; 2k+4; 2k+5; 2k+6; [2k+7,3k+7]; 3k+8; [3k+9,4k+10]; 4k+11; [4k+12,5k+13]; [5k+14,6k+14]; 6k+15; 6k+16; 6k+17; [6k+18,8k+20] |
| 4k+12 | [1,2k+4]; 2k+5; 2k+6; 2k+7; [2k+8,3k+8]; 3k+9; [3k+10,4k+12]; 4k+13; [4k+14,5k+16]; [5k+17,6k+17]; 6k+18; 6k+19; 6k+20; [6k+21,8k+24] |
| 4k+15 | [1,2k+4]; [2k+5,2k+6]; 2k+7; 2k+8; 2k+9; [2k+10,3k+11]; 3k+12; [3k+13,4k+15]; 4k+16; [4k+17,5k+19]; [5k+20,6k+21]; 6k+22; 6k+23; 6k+24; [6k+25,6k+26]; [6k+27,8k+30] |

The next table does the same for absolute differences, using the internal O and Z differences and the single differences between their stated endpoints and adjacent pieces (including the singleton-to-singleton differences). All interval lengths are positive for k>=0.

| q | Partition of absolute differences |
|---|---|
| 4k+9 | 1; [2,2k+4]; 2k+5; 2k+6; [2k+7,4k+7]; 4k+8; 4k+9; 4k+10; [4k+11,8k+17] |
| 4k+10 | 1; [2,2k+4]; 2k+5; 2k+6; [2k+7,4k+7]; 4k+8; 4k+9; 4k+10; 4k+11; 4k+12; 4k+13; 4k+14; [4k+15,8k+19] |
| 4k+12 | 1; [2,2k+6]; 2k+7; 2k+8; [2k+9,4k+9]; 4k+10; 4k+11; 4k+12; 4k+13; 4k+14; 4k+15; 4k+16; [4k+17,8k+23] |
| 4k+15 | 1; [2,2k+6]; 2k+7; 2k+8; [2k+9,4k+11]; 4k+12; 4k+13; 4k+14; 4k+15; 4k+16; 4k+17; 4k+18; [4k+19,4k+21]; 4k+22; [4k+23,8k+29] |

The first table partitions [1,2q] and the second partitions [1,2q-1]. The endpoints and internal difference intervals follow from the O and Z formulas; e.g., for q=4k+9 the O path ends at 6k+16, so its join to the next Z is 4k+10. The first Z has internal differences [2k+7,4k+7] and ends at 5k+13. Its join to the singleton 3k+7 is 2k+6, and the singleton joins to the second Z by difference 1. The same substitutions give the other rows. Thus each displayed path is graceful with the required prefix. The four progressions cover exactly every q>=12 as well as q=9,10. QED.

## 3. From the graceful prefix to the odd optimal corral

We give the local patch explicitly to make the proof independent of any asymptotic rainbow-path theorem.

Let h=2q+1, n=4q+1=2h-1, W=hn. Let g be a graceful permutation as in Lemma 2, and put p=q+1-B, so 1<=p<q. The cyclic sequence

    T = (g[1],...,g[2q], g[2q]+2q,...,g[1]+2q)

is a directed rotational terrace of the cyclic group of order n: it visits every nonzero residue once, and its directed consecutive differences modulo n visit every nonzero residue once. Indeed each graceful absolute difference 1,...,2q-1 occurs with opposite signs in the two halves, and the two bridges have differences 2q and -2q.

The bridge near the start of g contains consecutively, modulo n, the vertices

    v0=-q, v1=-p-q, v2=-p, v3=-p-2q, v4=-p-3q.

This follows by substituting the first three labels into (g[3]+2q,g[2]+2q,g[1]+2q,g[1],g[2]). These vertices are nonzero and distinct. In fact 1<=p<q and p+3q<n. Their four forward widths are

    A=n-p, B0=q, C=n-2q, D=n-q,

which are pairwise distinct and lie in [1,n-1]. Write N=n. Let R be the remaining directed widths of T from v4 to v0, in that order. Each of the widths in [1,n-1] other than A,B0,C,D occurs once in R.

For each row index k, start at v0+kn. A row is a five-width local word followed by R. Partition the h row indices into one block of three followed by (h-3)/2 blocks of two. In each block use the following local words, with k=0,1 or 2 relative to the block start (add its actual starting index times n to all joints):

| block size | k | word |
|---|---|---|
| 2 | 0 | A,N,B0,C,D |
| 2 | 1 | B0,N,A,C,D |
| 3 | 0 | A,N,D,B0,C |
| 3 | 1 | B0,A,N,C,D |
| 3 | 2 | B0,N,A,C,D |

Every word contains A,B0,C,D,N exactly once. Its sum is 4n-p-2q; hence its endpoint is v4+(k+4)n. Its four internal joints, with the negative representatives v_i used literally, are:

| block size | k | joints in chronological order |
|---|---|---|
| 2 | 0 | v1+n, v1+2n, v2+2n, v3+3n |
| 2 | 1 | n, 2n, v2+3n, v3+4n |
| 3 | 0 | v1+n, v1+2n, v3+3n, v1+3n |
| 3 | 1 | n, v2+2n, v2+3n, v3+4n |
| 3 | 2 | 2n, 3n, v2+4n, v3+5n |

For either block size b, these are exactly v1+n[1,b], v2+n[2,b+1], v3+n[3,b+2], and n[1,b], with no repetition. Here v+n[a,b] denotes the set of v+tn for a<=t<=b. The offsets are identical for b=2 and b=3. Thus concatenating the blocks in row-index order produces h consecutive integer levels for each of the four residues v1,v2,v3,0; after reduction modulo W=hn each of their lifts occurs exactly once. The starting joints cover all h lifts of v0. All rows have the same tail R, starting at v4+(k+4)n. The tail starting joints (exclude the terminal return) have exactly one residue from each of the remaining n-5 nonzero terrace vertices, and as k varies their levels run through every lift modulo W. The residue classes of these three sets of joints are disjoint, and the union is the entire circle. Each row uses [1,n] exactly once, so its terminal point is the initial one modulo W. This proves the odd optimal case for all q covered by Lemma 2.

## 4. Explicit finite exceptions

The missing odd heights are h=3,5,7,9,11,13,15,17,23; h=1 is immediate for every n. At h=3,n=5 take the offsets and rows

    (0; 1,2,3,4,5), (8; 1,2,3,5,4), (12; 1,4,3,2,5).

Their joint sets are {0,1,3,6,10}, {4,8,9,11,14}, {2,5,7,12,13}, partitioning [0,14].

For the eight remaining heights we supply compressed exact certificates, using A95's short-tile criterion. For any h>=4 put n=2h-1, L=n-2, B={0,1,2,4,...,L-1}, I=[0,L-1] minus B. A bijection f:[0,L-1] to I union (L+B) with integer differences exactly [1,n] minus {3,L}, and with f modulo L one cycle, yields an optimal corral as follows. Its strictly increasing edges are disjoint directed paths from B to L+B (each interior vertex has one entering and one leaving edge). The endpoint permutation on B is the first return of f modulo L to B and hence is one h-cycle. Take h successive copies translated by multiples of L, joining matching slots. Every row traverses every path once and returns to its own slot translated by hL; the occupied starting joints partition [0,hL-1]. Append a two-brick fence of total width 2h=L+3, using (L,3) at slot 1 and (3,L) at every other slot s in B. Its starts B and internal joints {L+1} union {s+3:s even in B} partition [0,2h-1]. The final slots are B translated by hn, and each row contains every width once. Wrapping modulo hn gives the desired corral.

At h=5 use f=(5,3,8,11,13,9,7). At the other heights, expand a word over six atoms by concatenating its local permutations, shifted by their preceding lengths:

    a=(0), b=(1,0), c=(1,2,0), d=(2,0,1),
    e=(2,1,0), f=(1,3,0,2).

Call the resulting permutation r of [0,L-2]. Set f(0)=L+1 and f(x)=2r(x-1)+3 for 1<=x<L. Here f as a map is distinct from the atom named f.

| h | word | L | Length of orbit of 0 under f modulo L |
|---|---|---:|---:|
| 5 | literal map above | 7 | 7 |
| 7 | ddae | 11 | 11 |
| 9 | daeace | 15 | 15 |
| 11 | bceacce | 19 | 19 |
| 13 | aedaceaeae | 23 | 23 |
| 15 | acedbeaedae | 27 | 27 |
| 17 | beaeaebeaface | 31 | 31 |
| 23 | beafacfaeacfbeace | 43 | 43 |

For each row in this finite table, direct integer substitution verifies the image and difference sets in the criterion and the orbit length in the last column. The companion verifier checks the sets and explicitly iterates the orbit, then reconstructs all full rows. These are literal finite existence certificates, not a search assumption. No claim about universal single-cycle words is needed.

## 5. All even optimal heights (A95's reflected construction)

For completeness we reproduce the even-height result from [reflected tiles](im-results/reflected-tiles-agent95.md). At h=2, n=3 use offset 0 with row (3,2,1) and offset 1 with row (1,2,3); their joints partition the six residues. For h=2m>=4, n=2h-1, create a tile A with starting slots s=0,...,h-1 and these lists of widths:

| slot s | path widths |
|---|---|
| 0 | h,2h-2 |
| 1,...,m-1 | 2h-2-a,a with a=2s-1 |
| m | n |
| m+1 | h-2,h-1 |
| m+2,...,h-1 | a,2h-2-a with a=2(h-s) |

The ordinary a's exhaust [1,h-3], their complements exhaust [h+1,2h-3], and the special lists supply h-2,h-1,h,2h-2,n. Its middle joints are h, the interval [3m,4m-2], no joint at slot m, 3m-1, and [2m+1,3m-2], respectively. Thus the starting and middle joints partition [0,n-1] (empty ranges are allowed), and each width occurs once. The terminal slots are n+pi(s), where C(s)=s-1 modulo h, T=(m,m+1) is the transposition, and pi=C T.

Reflect the whole tile A about the midpoint of [0,n+h-1] to obtain a tile B, traversed in the increasing direction. Write R(s)=h-1-s. The B path beginning at R(pi(s)) is the reverse of the A path at s and ends at n+R(s). Hence the AB endpoint map on slots is Q=R pi^(-1) R pi. Since R C^(-1) R=C and R T R=C^2 T C^(-2), Q=C^2. The two Q orbits are the even and odd slots, each of size m. Put S=pi^(-1) R pi=R Q; it exchanges the two parities. A width which occurs in A at slot s occurs in the B portion of an AB pair for the initial slot S(s). Consequently in m repetitions of AB, each row encounters that width exactly once: its Q orbit contains exactly one of s,S(s). Q^m is identity, so all rows close at their starting slots translated by hn. Each tile covers [0,n-1] in its own coordinate system with its starting joints; translating by multiples of n gives the joint partition. This proves all even optimal heights.

## 6. Higher orders (elementary short rotation)

For h>=2 and n>=2h we include the following direct construction (the source already proved this range). Let L=2h+2. In slots s=j-1, 1<=j<h, take pairs (2h-a_j+1,a_j+1), where a_j=2j if j<ceil(h/2), and a_j=2j+1 otherwise. In slot h-1 take (h+1,1).

The list of a_j and their complements 2h-a_j exhausts [1,2h-1] minus h: the low even a_j's pair with high evens and the high odd a_j's with low odds. Thus the ordinary pairs use [2,2h] minus h+1 once each, and the special pair supplies 1,h+1. The ordinary pair totals are L, and the special total is L-h. Their middle joints j+2h-a_j are respectively 2h-j or 2h-j-1, strictly decreasing and lying in [h,2h-1]; the special middle joint is 2h. The initial slots are [0,h-1], and the terminal slots are [L-1,L+h-2], with each s mapped to (L-1)+(s+1 modulo h). All internal and start joints lie in [0,L-2] and are distinct.

Take h translated copies of this fence at successive spacings L-1=2h+1. Each row visits all slots once, uses every width 1,...,2h exactly once, and returns to its own slot plus h(2h+1)=W for n=2h. Since each fence's starting and internal joints lie in its own half-open interval of length L-1, no collisions occur. For n>2h append one mono-width fence for each width 2h+1,...,n, retaining the consecutive slots; each width is at least h and all these half-open intervals are disjoint. The resulting total width is n(n+1)/2. Modulo that width the terminal boundary is the initial one. Together with the trivial height-one case, Sections 3--6 prove the full theorem. QED.

## Reproduction, scope and priority

[Standalone exact constructor and verifier](sims/optimal_corrals_agent101.py) implements the proof with no random search, optimization solver or third-party dependency. It checks every generated row is a permutation, iterates every joint modulo the exact circumference, and at optimal order checks complete coverage. Local run: 750 full constructions (each h=1,...,250 at n=2h-1,2h,2h+3), and all four affine families through q=2000, excluding the separately certified q=11. These finite checks support the implementation; the unbounded proof is the explicit interval identities and path argument above.

This closes the finite exception gap in [A101's asymptotic theorem](im-results/terrace-patch-agent101.md) and extends [A95's two explicit progressions](im-results/graceful-prefix-splices-agent95.md) to all odd heights. It uses no external existence threshold and does not rely on the still-open universal short-tile single-cycle selection problem. The original source v2 (4 December 2026) still states the conjectured optimal order and finite verification through 50; an updated literature audit and two independent mathematical reviews are required before promotion to internally verified. Prior literature on rotational terraces and bipartite graceful permutations is relevant; no novelty is claimed for Lemma 1's underlying existence fact, the standard graceful-to-terrace bridge, or the pre-existing even and higher-order cases. The new four-family prefix construction combined with the earlier patch is the claimed new resolution. Conjecture 2 and balanced corrals remain open in this dossier.
