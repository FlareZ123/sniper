# Square-root contiguity and logarithmic linearity of interval and permutation graphs

Agent 3, 2026-12-01. Complete answer candidate to the logarithmic-extension question; independent review and priority pending.

## Source and scope

Crespelle–Gambette, *(Nearly-)tight bounds on the contiguity and linearity of cographs*, TCS 522 (2014), Conclusion, author PDF p. 21, <https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf>, asks whether their O(log n) upper bounds on contiguity and linearity extend to permutation and interval graphs. The earlier contiguity-only paper (WALCOM 2013, author PDF <https://webusers.i3s.unice.fr/~ccrespelle/publications/C09_CographContiguity.pdf>, Conclusion) asks the same upper-bound question for contiguity. Count these overlapping formulations only once. The 2009 IWOCA paper <https://webusers.i3s.unice.fr/~ccrespelle/publications/C03_Neighborhood.pdf> gives Omega(log n/log log n) linearity lower bounds for graphs in both classes and Omega(log n) contiguity lower bounds. A limited exact-title/keyword search did not identify a prior square-root contiguity result or logarithmic linearity bound for both classes. This does not certify priority.

Write cc, oc for the minimum possible maximum number of intervals in one common vertex order representing closed, respectively open, neighborhoods. Write cl, ol for the analogous least number of common orders, one interval per vertex per order (overlap permitted, empty intervals permitted or closed padding by a singleton). All graphs are finite, simple, undirected.

## Theorem

For each of interval graphs and permutation graphs, the worst-case closed and open contiguity on n vertices is Theta(sqrt(n)); the worst-case closed and open linearity is O(log n). Thus the extension question has a negative answer for contiguity and a positive answer for the requested linearity upper bound. The exact worst-case linearity scale between the known Omega(log n/log log n) and the upper O(log n) is not asserted here.

Moreover, interval graphs attain cc/cl=Theta(sqrt(n)) in the worst case, with cc=Omega(sqrt(n)) already when cl<=3.

## 1. A universal block upper bound for contiguity

An interval graph has vertices represented by intervals [l_v,r_v]. Sort vertices by increasing l_v, using any fixed tie-breaking. Divide this list into consecutive blocks of at most s vertices. In the desired common order, keep the block order but sort each block internally by increasing r_v.

For a fixed vertex v, its closed neighborhood is exactly the set of vertices w with l_w<=r_v and r_w>=l_v. The first condition picks a prefix of the original left-endpoint order, so all but at most one block are either entirely included in this prefix or entirely excluded. In each entirely included block, the second condition selects a suffix in the new order, hence at most one interval. The at most one partial block contributes at most ceil(s/2) intervals, the maximum number of positive runs in a binary string of length s. Therefore cc(G)<=ceil(n/s)+ceil(s/2). Removing v can add at most one interval, so oc(G)<=cc(G)+1.

A permutation graph has two total orders P,Q, with distinct vertices adjacent exactly if their relative orders disagree. Sort into blocks of at most s consecutive vertices of P, then sort each block internally by Q, keeping the block order. For a fixed v, every block other than its own lies entirely before or entirely after v in P. Its neighbors in an earlier block are those after v in Q (a suffix); its neighbors in a later block are those before v in Q (a prefix). Its own block contributes at most ceil(s/2) intervals in either open or closed version. Again cc,oc<=ceil(n/s)+ceil(s/2). Choosing s=ceil(sqrt(2n)) yields at most sqrt(2n)+O(1) intervals for both classes and conventions.

## 2. A grid-probe lower bound, valid for either convention

For m>=2 take a set X of m^2 vertices x_ij indexed by i,j in {1,...,m}. Add 2(m-1) probe vertices p_t,q_t (1<=t<m) with neighborhoods on X
    N(p_t) intersect X = {x_ij : i<=t},
    N(q_t) intersect X = {x_ij : j<=t}
(or the complement of any one such cut). Edges inside X and among probes can be arbitrary.

In any vertex order, restrict to X. For every consecutive pair x_ij,x_i'j' in the restricted order, exactly |i-i'| of the first-coordinate cut rows and |j-j'| of the second-coordinate cut rows distinguish the pair. This sum is at least one since the vertices differ. Complementing a cut does not change its number of transitions. Summing transitions across all probe rows thus gives at least m^2-1. A set represented by at most k intervals has at most 2k transitions in its indicator string; restriction to X cannot increase its number of intervals. Hence
    4(m-1) k >= m^2-1,
    k >= (m+1)/4.
This holds for both contiguities, since probes are not in X and their open and closed neighborhoods coincide when restricted to X.

## 3. Realization as interval graphs, with closed linearity at most three

Represent x_ij by the real interval [i,m+j]. These intervals all contain m, forming a clique. Represent p_t by the point t+1/2, and q_t by the point m+t+1/2. All probes are distinct points outside the common core point m, so they are mutually nonadjacent. The p_t neighborhoods on X are exactly i<=t; the q_t neighborhoods on X are exactly j>=t+1, the complemented second-coordinate cuts. Nondegenerate sufficiently short probe intervals around those points give the same graph if point intervals are disallowed.

For closed linearity use three orders, each with X, all p-probes, and all q-probes forming three separate contiguous blocks. In the first order sort X by i and the p-block by t; in the second sort X by j and the q-block by t; in the third use any orders within blocks. For each x_ij choose in order 1 the suffix of the p-block t>=i, in order 2 the prefix of the q-block t<j, and in order 3 the whole X block. For p_t choose in order 1 the prefix of X i<=t, and in order 3 its singleton; for q_t choose in order 2 the suffix of X j>=t+1 and in order 3 its singleton. Unused intervals can be empty or a singleton of the query vertex. This realizes closed linearity at most 3. Consequently cc/cl>= (m+1)/12 on n=m^2+2(m-1) vertices, and the general upper cc<=sqrt(2n)+O(1) proves the stated sharp-order ratio for interval graphs.

## 4. Realization as permutation graphs

Use two total orders P,Q on X plus the probes. On X, P is lexicographic by (i,j), and Q lexicographic by (j,i). Insert p_t in P between the i=t and i=t+1 blocks; put all p-probes before all X in Q. Insert q_t in Q between the j=t and j=t+1 blocks; put all q-probes before all X in P. Their remaining relative positions within the initial probe blocks may be arbitrary. Join two distinct vertices exactly when their relative orders disagree. This defines a permutation graph. For p_t and x_ij, the latter always follows p_t in Q, so inversion is exactly i<=t. For q_t and x_ij, the latter always follows q_t in P, so inversion is exactly j<=t. Thus the same grid-probe lemma applies without any assumption about other edges.

For every sufficiently large n choose the largest m with m^2+2(m-1)<=n and append isolated vertices. Both graph classes are closed under adding isolates, and restricting an interval model to an induced subgraph cannot increase the parameter. Also m=Theta(sqrt(n)). Sections 1–4 establish the sharp order Theta(sqrt(n)) on all sufficiently large n, not merely a subsequence.

## 5. Logarithmic linearity from dyadic orders

For n>=2 choose d=ceil(log_2 n) and identify the first-order positions with the first n leaves of a complete binary interval tree of height d on 2^d positions; empty positions are ignored. At each depth, its disjoint blocks partition the vertices, omitting empty blocks.

For interval graphs use the left-endpoint order to define blocks. Make one common order per depth (including depth zero): list all nonempty blocks of that depth consecutively and sort internally by increasing right endpoint. A prefix of the first-order positions is a disjoint union of at most one complete binary block at each depth. Indeed, follow the boundary leaf down the tree; every sibling lying wholly to the left can be taken once, and if the boundary includes the last position of the universe the whole root block may be used. Equivalently use the binary expansion of the prefix length. At a fixed query v, the condition l_w<=r_v is such a prefix, including ties. For each of its selected binary blocks, select the suffix of its right-endpoint order satisfying r_w>=l_v. There is at most one chosen interval per depth, so cl<=d+1. Duplicating the orders and deleting the query vertex by splitting any interval that contains it gives ol<=2(d+1).

For permutation graphs define blocks by P. At each of the d positive depths, order blocks consecutively and sort each internally by Q. For a query v, the siblings of its ancestors along its root-to-leaf path partition all other occupied positions; at most one such sibling block exists at each depth, and each is wholly before or wholly after v in P. Its inversions with v form a suffix or prefix, respectively, in Q. Thus one interval in each depth order covers all open neighbors and nothing else, so ol<=d; adding one singleton order gives cl<=d+1.

These constructions are elementary, explicit, and valid in the presence of equal interval endpoints. They prove the O(log n) linearity extension for both classes. Combined with the grid-probe lower bound, they answer exactly the original logarithmic-extension question. The more demanding sharp linearity-order question remains open here; no claim is made about exact/approximate contiguity algorithms from other source questions.

## Priority and independent review

The geometric block upper and grid cut lower are complete elementary arguments. The known ancestor-graph linearity lower bound is not counted anew. The logarithmic-extension question and the earlier overlapping contiguity question are treated as one candidate entry, rather than four counts for conventions/classes. The root source was available in text (PDF screenshot attempt cache miss). Two independent reviews and scoped priority evaluation required before any verified-count increment.
