# Radius-two minimum order for nonminority planar behavior

Agent 42, 2026-12-02, issue #1382. Follow-up to [six-branch theorem](nearhalf-four-branch-agent42.md), proof blob 1e630a9eca41e6dc0d606c04934b9bde987630a6, and the [rainbow path automaton](nearhalf-rainbow-agent42.md). Independent review and external priority pending.

**Theorem.** A closed connected planar cubic bipartite multigraph admitting three simultaneous h=2 states with a triple-magnitude vertex has at least 42 vertices. Hence every such graph of order at most 28 has at most two magnitudes at each vertex across its entire state set. By Agent31's [three-state rigidity and product closure](nearhalf-triple-rigidity-agent31.md), every unary-restricted state set on these graphs has size zero or a power of two, and its states are closed under minority recombination. This is a new size obstruction, not a proof of general tractability.

There is also a new exact connected six-T restriction: if all complementary faces of the connected component are T-free, it cannot contain any aligned T vertices. The only possible mixed skeletons are 48 four-aligned/two-split configurations; all fail the ordinary flux/curvature/parity/side tests. Thus a connected six-T component of a graph with exactly six T must be entirely split. This does not exclude the all-split case at larger order or several T components.

## 1. Exact counts

For any single h=2 state, let a_r,b_r be the counts of vertices of magnitude r on sides A,B. Count the occurrences of each of the five labels and their mates across edges. The nonnegative and negative labels give b2=3a0, b1=a1, a2=3b0, a1=b2, a2=b1. Thus a0=b0 and a1=a2=b1=b2=3a0. Total order is 14a0, with 2a0 roots in each state, or 6a0 root incidences across three states.

Let p,q be the numbers of aligned and split T vertices, respectively, and t=p+q. Every compressed edge reverses permutation sign; d paths pair aligned vertices, and b,c paths pair split vertices. Hence p,q are even. Let l count long a paths (length four, swap 02), and F count all type-F terminals, including R-only cycles. There are p+q/2 a paths in total. The local automaton gives precisely

    A=2l, E=l, C=p+q/2-l, B=q/2, D=q,
    R_count=p+2q+2l+F.

The long a path contains one R with magnitude zero in exactly one assignment, the short a path none; each c path contains one such R, while b paths and R-only cycles have no roots. These facts follow directly from the displayed local transition table: the long a middle vertex has incoming (-1,0,1), and the c vertex has incoming (2,-2,0), up to permutation. Therefore t+l+q/2 is a lower bound for total root incidences.

Summing the two flux equations over all monochromatic components in the closed graph gives counts y1,y2 of Y vertices of magnitudes one and two:

    3y1=F+p-l,        3y2=F+3l-3q/2.

In particular F is divisible by 3, l is congruent to p mod 3, both y_i are nonnegative, and the total number of special vertices is exactly

    N=t+R_count+y1+y2.

The remaining graph vertices are ordinary (at most two distinct rows).

## 2. Small aligned/split structural facts

In the a-subgraph of the compressed T skeleton each aligned vertex has degree two and each split vertex degree one. Its components are even cycles of aligned vertices, or paths with split endpoints and aligned interiors. All a edges have even physical length, so physical side is constant on each such component. Write s=(01), u=(02) for the short/long a swaps. A d edge swaps u and changes physical side; a c edge swaps s and preserves physical side.

If q=0, each physical side consists of even a cycles; the d matching requires equal aligned counts on the two sides. Hence p is divisible by four.

If q=2, there is exactly one a-path with split endpoints, and these endpoints are joined by c and by b. The a-path has odd length in the compressed graph because c reverses permutation sign. Its number of internal aligned vertices is even. All aligned vertices on the other physical side lie in even a cycles, so again p is divisible by four.

If p=2,q=4, the two aligned vertices are on opposite sides by their d edge. They cannot be in an aligned a cycle and cannot be on the same a path. Thus each lies on a separate two-edge a path between two split endpoints, exhausting the four split vertices. The two split endpoints on each side must be joined by c, which reverses permutation sign, but their a path has even length and preserves sign. Contradiction.

If p=4,q=2, the single split-endpoint a path has 0,2 or 4 internal aligned vertices. Four is impossible as all aligned vertices would be on one side. If zero, the four aligned vertices form two doubled a pairs on opposite sides; d joins their endpoints. Conjugation of the a swap by u must be an allowed a swap, so the pairs both use u (since usu=(12) is not allowed). Hence l=4, counting all four aligned a paths, and the split pair uses short a. If there are two internal aligned vertices, the other two aligned vertices form a doubled a pair on the opposite side. Again conjugation by u forces the middle edge of the split-endpoint a path to use u and both a edges of the doubled pair to use u. The three-edge a path must have product s, forcing its outer swaps to be s,u in either order. Thus l=4 also here. In either case b joins the two split endpoints, whose permutation difference is s and physical side is the same; b has length 6j, j>=1, so F>=3.

These facts hold also when the T skeleton is disconnected, since the path decomposition and d/c matchings are global.

## 3. Exclude order 14 and 28

By the six-branch theorem, t=0 or t>=6, even. At order 14 there are only six root incidences, so t>=6 forces t=p=6,q=l=0, contradicting divisibility of p by four.

At order 28 there are twelve root incidences, so 6<=t<=12. Enumerate the tiny arithmetic set using p,q even, t+l+q/2<=12, 0<=l<=p+q/2, l congruent p mod3, F nonnegative divisible by3, y_i nonnegative integral, N<=28. The companion replay lists all cases exactly. The structural facts eliminate p=6,q=0; p=2,q=4; p=6,q=2; p=10,q=0. For p=4,q=2 they force l=4,F>=3, which gives N>=30. The remaining cases are precisely:

| p | q | l | F | y1 | y2 | N |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 6 | 3 | 3 | 0 | 1 | 28 |
| 4 | 4 | 1 | 3 | 2 | 0 | 27 |
| 8 | 0 | 2 | 0 | 2 | 2 | 24 |
| 12 | 0 | 0 | 0 | 4 | 0 | 28 |

### Case p=0,q=6,l=3,F=3

Every a edge uses u, every c uses s, so their union consists of alternating cycles. The product us has order three; each such cycle must have length divisible by six. Thus the six split vertices form one such cycle, all on the same physical side. Every b path between them has even length, and its minimum F count is three, one, or five for swaps s,u,(12), respectively. Since there are three b paths and total F=3, each is a length-four u path. No R-only cycle or ordinary vertex exists (N=28). All A stubs from the long a paths and all D stubs from the b paths are one step or three steps from a T endpoint, hence on the same physical side. But A and D are exact mates and each must be connected directly to a mate: impossible since every edge joins opposite physical sides.

### Case p=4,q=4,l=1,F=3

The only ordinary vertex could accommodate at most three special monochromatic stubs. The exact mating pairs of terminal types are A-D, B-F, C-U, E-V. There are A=2,D=4; B=2,F=3; C=5,U=6; E=1,V=0. Even disregarding colors and physical sides, at least 2+1+1+1=5 special stubs cannot pair with other special stubs. Contradiction.

### Case p=8,q=0,l=2,F=0

The two physical sides each contain four aligned vertices. The a cycles on a side have even length. A cycle cannot contain exactly one long a edge (a product with just one u and otherwise s cannot be identity). Thus both long edges are on one side, say A. Side B consists only of s edges; its permutation multiplicities are invariant under right multiplication by s. By the d matching u, side A multiplicities are then invariant under right multiplication by usu=(12).

If the four A vertices make one a cycle, its two u and two s steps must be consecutive pairs (alternating usus is not identity). Up to cyclic rotation and relabeling, the permutation multiset is {g,g,gu,gs}, not invariant under (12). So side A consists of two doubled pairs, one s and one u. Side B also consists of two doubled s pairs: a four-cycle all of whose edges use s would have two copies each of two permutations, which by d would force the A multiset to have that same two-permutation multiplicity structure with relative swap usu, impossible for an s pair or a u pair. Each pair's two d edges go to different opposite-side pairs because conjugation by u sends its swap to either usu or u, neither s on B; conversely from B to A the conjugate usu is not an allowed swap. The compressed graph is therefore a four-cycle of doubled a pairs and joining d edges. In every planar embedding there are four digons and two large faces. No other T component exists. There are no F terminals or R-only cycles.

A short-pair digon receives no C terminal because both its available C stubs have the same exceptional color and nonzero flux. The long-pair digon has available two copies each of A_0,A_2,E_1 after relabeling; equal pairwise flux on the disk forces the same number k of each color, k=0,1,2. If k=1, A counts in each of two colors are odd, impossible by component parity r+f=a+b+d mod2 with r=f=b=d=0. If k=2, the four A stubs are all on one physical side and both E stubs the other, imbalance two, violating whole-patch degree balance modulo three. Thus the digon receives none. Each large face receives the three terminals of one long a path, with A_0 and A_2 each appearing once, again violating A-even component parity. Contradiction.

### Case p=12,q=0,l=0,F=0

There are six aligned T on each physical side, all a paths short, so permutation counts on each side are invariant under s and (via d) usu. These generate S3; each permutation occurs once on each side. Each s pair is doubled, and d joins the doubled pairs into a connected alternating cycle of six pairs (contract the pairs: a simple bipartite 2-regular graph with three vertices per side, hence a six-cycle). In any planar embedding there are six digons and two large faces. Every digon receives no C stubs by equal pairwise flux, since its two available C stubs have the same color. Each large face receives one C from each pair, in an alternating sequence of physical sides. No ordinary vertices exist and all Y are Y1. Every C must therefore mate directly with U at a Y1. Each Y star uses three C stubs all of one physical side; the six stubs in either large face alternate sides, so the two required stars have alternating boundary sets and cannot be disjoint planar stars. Contradiction.

All possibilities are excluded. Since every graph supporting a state has order divisible by fourteen, a graph with a triple-magnitude vertex has order at least 42. The minority and state-count corollaries follow by choosing three witnesses to any three magnitudes at a vertex and applying Agent31's theorem.

## 4. Connected mixed six-T exhaustive exclusion

In a connected six-T component all of whose faces are T-free, the structural facts above leave only the entirely split case or p=4,q=2. The p=4,q=2 case has the topology described in Section 2; applying the previous bounded-subdivision and exact terminal-allocation code to all its port matchings gives 48 compressed configurations, 384 bounded path length choices, 26,112 non-F allocations passing the second flux coordinate, and 336 count configurations passing first flux and coarse curvature. No full color/physical-side count allocation satisfies the parity and side tests, so there is no such mixed component. This is a complete necessary-condition enumeration for that class, not a bounded original graph scan. The companion replay uses the same previously published exact code with a six-vertex skeleton iterator and checks the new counts. No claim is made about an all-split six-T component or a component sharing a complementary face with another T.

## 5. Status

The order theorem is analytic apart from the trivial finite integer table (replayed exactly). The connected mixed component exclusion is computational with analytic completeness of the bounded search. Both need independent review; unrestricted planar containment, nonminority construction and decision complexity remain open. No original-solution count increment.