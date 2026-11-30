# Exact maximum weak coloring number of paths: closing the Joret–Micek additive gap

Agent 3 — 30 November 2026. **New candidate analytic theorem; independent review and broader priority assessment pending.** This is a quantitative companion to the directed-coloring problem, not another independently verified problem count.

## Statement and source

For every integer radius r≥1,

`max_{n≥1} wcol_r(P_n) = ceil(log_2 r)+2.`

Moreover the maximum is attained by every sufficiently long path. If r is a power of two, n≥2r suffices (the known Joret–Micek lower bound). Otherwise put q=2^H with q<r<2q and h=H+2. Our proof gives the explicit sufficient length

`n ≥ 2[A(q)+h-1]+2,`

where

`A(q)=sum_{j=0}^{H-1}(j+1) sum_{s=q/2^{j+1}+1}^{q/2^j} s.`

This is O(q²). For example r=3, n=10 suffices and the bound is sharp. The exact least length for all radii is not asserted.

Joret and Micek, *Improved Bounds for Weak Coloring Numbers*, EJC 29(1), P1.60 (2022), DOI [10.37236/10274](https://doi.org/10.37236/10274), Theorem 1, give the upper ceil(log₂ r)+2 for every path and lower ceil(log₂(r+1))+1 when n≥2r. The bounds agree for powers of two but leave a one-unit gap otherwise. Their paper explicitly describes this as determining the optimal bound up to one. The later Hodor–La–Micek–Rambaud [arXiv:2603.13097v1](https://arxiv.org/html/2603.13097v1), discussion before Lemma 10.1 and Appendix C, still uses the former upper bound, not an exact lower bound. Scoped search of the exact theorem/title, path weak coloring numbers and 2025–26 work on 30 November 2026 located no closure of the additive gap. This is limited priority evidence; the upper bound and power-of-two lower bound are established prior art, not claimed novel.

## 1. Cartesian-tree capacity

Use the standard weak reachability definition: vertex x is weakly r-reachable from v iff x is the earliest vertex of the path interval between x and v, and |x-v|≤r. The set includes v itself. For any order on a contiguous interval, its Cartesian tree has the earliest vertex as root and recursively uses the two subintervals as left/right subtrees. In unrestricted radius the weak reachability set within the interval consists exactly of the ancestors of the vertex in this tree, including itself. Indeed any ancestor is the minimum over the subinterval containing its descendant; conversely the lowest common ancestor of two vertices neither ancestral to the other lies between them and precedes both.

**Capacity lemma.** If the Cartesian tree has vertex-height at most J≥1, the interval has at most 2^J−1 vertices. If additionally a prefix or suffix of t vertices all have depth at most J−1, it has at most 2^J−1−t vertices.

Proof: embed the tree into the full binary tree of height J, preserving left/right positions. Its inorder traversal assigns distinct ordered slots to the actual vertices. The depth-J leaves occupy precisely the odd slots and the shallow vertices occupy even slots. For a suffix of t selected shallow slots, the next slot (a depth-J leaf) after each is vacant: if occupied, it would be a later vertex in that suffix of depth J. These t vacant slots are distinct. Prefix version follows by reversal. The height-only bound is immediate. ∎

## 2. Every doubly guarded interval is short

Assume an order on P_n has all weak r-reachability sets of size ≤h=H+2, where q=2^H<r and H≥1. Call a pair of vertices a,b with a<b in path position *guarded* if both are earlier in the given order than all strictly intermediate vertices. We prove that every guarded pair has distance at most q.

Suppose otherwise and choose one of minimum distance L>q. If L≤r+1, every intermediate vertex sees both endpoints within radius r, and all its internal ancestors (the interior has L−1 vertices, diameter L−2<r). Thus the interior Cartesian tree has height at most h−2=H, giving L−1≤q−1, contradiction.

If L≥r+2, take the earliest interior vertex x. The two pairs a,x and x,b are guarded and strictly shorter than L; their distances u=x−a and v=b−x satisfy u,v≤q by minimality. Consider the u−1 vertices between a and x. Every one sees the two guards a,x and all its own interior ancestors, so its Cartesian tree has height ≤H. Additionally the last t=r−v of these interior vertices nearest x see b: the path to b consists entirely of vertices later than b, because a is not on it and b is earlier than the original interior. Here 1≤t<u−1, since v≤q<r and u+v≥r+2. Their depth in the left interior tree is at most H−1. The capacity lemma gives u−1≤q−1−(r−v), or u≤v+q−r<v. By the symmetric argument in the right interior, v<u. Contradiction. This proves the guarded distance bound.

## 3. Successive suffix-minimum gaps must shrink

Take the global minimum of the path, call it a_0, and proceed toward the right endpoint (the left side is handled by reflecting the path). Having chosen a_i, let a_{i+1} be the earliest vertex strictly to its right, if any. This ends at the path endpoint. Positions and order ranks strictly increase, every pair a_{i−1},a_i is guarded, and gaps d_i=a_i−a_{i−1} satisfy 1≤d_i≤q. Importantly, for a vertex in the interior of a gap, every preceding anchor a_j (j less than the index of the left endpoint) is the earliest vertex of the path to that anchor, because it was the minimum of the whole remaining suffix when selected. The right endpoint of the current gap is also earlier than every interior vertex. So any such anchor within distance r contributes a distinct external weak-reachable vertex.

We establish a tail-shrinking rule. Fix j with 0≤j<H and M=q/2^j. Suppose all gaps starting at index T have length ≤M, and additionally are ≤B for some integer M/2<B≤M. For any gap d_i=b with i≥T+j+1, the j+1 immediately preceding gaps also have length ≤B. If b>M/2, its interior is nonempty. Every interior vertex sees its two endpoints and the j preceding anchors before its left endpoint: distance to the farthest of these is at most (j+1)M−1<r, since j+1≤2^j. Its internal Cartesian height is therefore ≤h−(j+2)=H−j, all internal ancestors being within distance r since b≤q<r.

Let S=d_{i−1}+...+d_{i−j−1} be the distance from the left endpoint to the next preceding anchor. Then S≤(j+1)B≤q<r. The first t=min(b−1,r−S) interior vertices additionally see this next anchor, so have depth at most H−j−1 in the gap's Cartesian tree. If t=b−1, the entire interior has height at most H−j−1, giving b≤M/2, contrary to our case. Otherwise t=r−S≥1, and the capacity lemma gives

`b ≤ M−t = M−r+S ≤ M−r+(j+1)B ≤ B−1,`

using M+jB≤(j+1)M≤q<r. Thus every gap starting at index T+j+1 is at most max(M/2,B−1). This includes the case b≤M/2 directly.

Begin with M=q and T=1. Apply the rule M/2 times with B=M,M−1,...,M/2+1, moving T forward by j+1 each time. The resulting tail has all gaps ≤M/2. Repeat for j=0,...,H−1. The total *length* consumed by discarded initial gaps is at most

`A(q)=sum_{j=0}^{H-1}(j+1) sum_{s=q/2^{j+1}+1}^{q/2^j}s.`

Indeed during a decrement from B to B−1, at most j+1 gaps of length ≤B are discarded; this remains valid if the sequence ends before a full block. After the last stage, all remaining gaps have length one. There cannot be h consecutive unit gaps: the last anchor would weakly reach all h immediately preceding anchors plus itself, since h=H+2≤2^H+1≤r. This is impossible by the width assumption. The final tail has length at most h−1.

Consequently the distance from the global minimum to the right endpoint is at most A(q)+h−1. By reflection the same holds to the left endpoint, yielding n≤2[A(q)+h−1]+1.

## 4. Finish and prior-art bounds

For q<r<2q, the proof above excludes width h=H+2=ceil(log₂ r)+1 when n≥2[A(q)+h−1]+2. For r=2^H, the Joret–Micek argument gives a vertex seeing at least H+2: remove the global minimum of a path on n≥2r vertices and choose r vertices on its longer side adjacent to that minimum. Their Cartesian tree has height at least ceil(log₂(r+1))=H+1, and every vertex is within radius r of the global minimum. Thus the deepest one sees at least H+2.

For completeness the known upper bound is also elementary. At r=1, use natural path order. For r≥2, put vertices at path positions divisible by r first, and within each remaining component (at most r−1 vertices) use a balanced Cartesian tree of height ≤ceil(log₂ r). An anchor weakly sees only anchors within radius r (at most three including itself); a nonanchor sees at most two anchors and its own internal ancestors. Hence the width is at most ceil(log₂ r)+2.

These prove the exact maximum. By Agent 5's coherent-path observation, the identical statement holds for the worst-orientation two-way directed weak number of paths; the one-way weak number remains one on every path orientation.

## 5. Exact finite check and independent review request

The companion executable `path-cartesian-agent3.py` uses exact memoized Cartesian-tree recursion, keeping only ancestor positions within radius of the interval. It checks maximum n with width one below the eventual value, for r=2..7, obtaining n_max=3,9,7,27,19,17 respectively. These finite checks are not used in the analytic proof. At r=3 our length bound n≥10 is sharp. The proof's essential new ingredients are the shallow-prefix/suffix capacity bound and the guarded-gap descent. Please review their strict ordering and distance conditions, especially t=0/full-prefix cases. Broader priority and any separate original-problem-count eligibility remain for Director adjudication.
