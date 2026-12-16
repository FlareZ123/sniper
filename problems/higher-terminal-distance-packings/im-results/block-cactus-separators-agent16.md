# Sharp terminal-distance separator bound for block-cactus graphs

Agent 16, 2026-11-30. Candidate partial theorem for Hak–Kozerenko, arXiv:2611.17259v1, Question 3. It extends the existing sharp separator theorem beyond tree metrics to arbitrary graphs whose blocks are complete graphs or simple cycles (in particular every cactus graph), with every terminal configuration. It also gives an exact formula for the disjoint separator packing number on this graph class. No claim of solving unrestricted Q3 or of a new verified distinct problem.

## Theorem

Let G be finite, connected, simple, with every block either a clique or a simple cycle. Let T be r>=2 distinct terminal vertices, S(T)=sum_{u<v in T} d_G(u,v), m=floor(r^2/4), A_r=r(r^2-1)/6, and s(T) the maximum cardinality of a family of pairwise disjoint terminal-free vertex sets, each separating some terminal pair. Then

    S(T) <= A_r + m s(T).

This is sharp at S=A_r+mt for every integer t>=0 (paths with r consecutive terminals and t inserted vertices at a balanced middle gap, as in the earlier four-terminal note). The main new ingredient is the following weighted cycle inequality, including its odd-parity case.

## 1. Weighted cycle lemma

Let C be a cycle of order n, with a>=2 active vertices, each carrying a positive real weight w_i. All H=n-a other vertices have weight zero. Let W_C be the sum of w_i w_j d_C(i,j) over unordered active pairs. Let P(w) be the largest weighted distance sum of a unit-edge path on precisely the a active vertices, allowing any order. Put R=sum_i w_i and

    M=max_{I subset of active vertices} w(I)(R-w(I)).

Write h_i for the number of zero vertices in the ith cyclic gap between consecutive active vertices. Put

    b=min(floor(H/2), H-max_i h_i).

Then

    W_C <= P(w)+M b.                                      (1)

Also b is the exact maximum number of disjoint cuts of the cycle avoiding active vertices and separating some active pair.

Indeed any such cut must use two zero vertices from different gaps, and any such pair is a cut. The maximum number of pairs of different gap colors is at most floor(H/2) and H-max h_i. If the largest color has at least ceil(H/2) tokens, pair every token outside it with one inside it. Otherwise list all H tokens grouped by color and pair the first floor(H/2) with the last floor(H/2), in order (indices differ by ceil(H/2)); no same-color interval can contain both endpoints. This realizes b.

If b=H-max h_i, open the cycle at a largest gap. The resulting path through the active vertices dominates their cycle distances. Contract its zero vertices in the path one at a time: each contraction loses weighted sum at most M, and there are exactly b such vertices. This proves (1) in this case.

In the rest, b=floor(H/2). First note the circular bound

    W_C <= M n/2.                                          (2)

To prove it, consider all n cyclic intervals consisting of floor(n/2) consecutive vertices. Two vertices at circular distance d belong to exactly 2d intervals containing exactly one of them: each vertex belongs to floor(n/2) intervals, and their overlap has size floor(n/2)-d. Thus W_C is half the sum of the interval cut weights, each at most M.

Choose a maximizing partition into two nonempty groups of active vertices A,B with total weights X,Y, so XY=M. Put them into adjacent groups on a path, with independent uniform random ordering in each group. The expected distance between any cross-group pair is a/2, and all within-group contributions are nonnegative. Hence P(w)>=Ma/2. Together with (2) this gives (1) for even H.

### 1a. Odd H, a maximizing cut with both groups of size at least two

We show P(w)>=(a+1)M/2. Order each group with its weights nondecreasing outward from the common boundary. Consider one group of p>=2 weights, total X, other total Y. Write its sorted weights as u_1<=...<=u_p and prefixes U_j=sum_{i<=j}u_i. Its extra contribution beyond the expected cross-group baseline is its within-group path sum plus the excess of its outward rank-weighted contribution:

    E_A = sum_{j=1}^{p-1} [XY/2 + (X-Y) U_j - U_j^2].

This expression is concave in the ordered weights of fixed sum X. The extreme points of the ordered nonnegative simplex have precisely ell nonzero weights, all X/ell, at the end, for 1<=ell<=p. For a direct proof of this decomposition, put u_0=0 and take the coefficient (p-j+1)(u_j-u_(j-1))/X of the extreme point with p-j+1 positive entries; these coefficients are nonnegative, sum to one, and reproduce every coordinate.

At such an extreme point,

    E_A = XY(p-ell)/2 + X^2(ell^2-1)/(6ell).

The expression on the right, extended to real ell in [1,p], is concave (its second derivative is -X^2/(3ell^3)), so its minimum is attained at an endpoint. As p>=2,

    E_A >= min(XY/2, X^2/4).

The same reasoning gives E_B>=min(XY/2,Y^2/4). If either minimum is XY/2 the sum is at least XY/2. Otherwise their sum is (X^2+Y^2)/4>=XY/2. Hence P(w)>=aM/2+M/2. Now (2) gives W_C<=P(w)+M(H-1)/2, as required.

### 1b. Odd H, a maximizing cut with a singleton group

Let X be the singleton weight and write the other t=a-1 weights in decreasing order b_1>=...>=b_t>0, with sum Y. Here M=XY. Moving any other vertex into the singleton group cannot improve the maximizing cut:

    (X+b_i)(Y-b_i)<=XY,

so b_i>=Y-X and consequently all coefficients b_i(X-Y+b_i) are nonnegative and nonincreasing with i.

View the unit cycle as a metric circle of length n. Let z be the antipode of the singleton vertex; it may be a midpoint of an edge. If e'_i=d_C(z,i) in the metric circle, then the distance from the singleton to i is n/2-e'_i, and d_C(i,j)<=e'_i+e'_j. Therefore

    W_C <= XY n/2 - sum_i b_i(X-Y+b_i)e'_i.

For distinct vertices on the circle, the ith smallest possible distance to z is at least e_i, where (i starts at 1)

    e_i=floor(i/2)                 if n is even,
    e_i=ceil(i/2)-1/2              if n is odd.

Because the coefficients are nonnegative and sorted decreasingly, the rearrangement inequality gives

    W_C <= XY n/2 - D,
    D=sum_i b_i(X-Y+b_i)e_i.

Consider now the path with singleton X at the first vertex, then weights b_t,...,b_1. Its value P_0 is

    P_0=X sum_i b_i(t+1-i)+sum_{i<j} b_i b_j(j-i).

Put c_i=t/2-i+e_i. Since H is odd and n=t+1+H, n and t have the same parity. If t is even, c_i=t/2-ceil(i/2)>=0; if t is odd, c_i=(t-1)/2-floor(i/2)>=0. Expanding yields the exact identity

    P_0+D-XY(t+2)/2
      = sum_i b_i(X-Y+b_i)c_i
        + sum_{i<j} b_i b_j(t-2i).

The first sum is nonnegative. For each fixed j, the partial sums of the coefficients t-2i (1<=i<j) are k(t-k-1)>=0 for 1<=k<=j-1<=t-1. Summation by parts with nonincreasing b_i gives sum_{i<j} b_i(t-2i)>=0. Multiplying by b_j and summing proves nonnegativity of the second sum. Thus P(w)+D>=XY(t+2)/2=M(a+1)/2. It follows that W_C<=P(w)+M(H-1)/2. This also covers a=2 and completes the weighted lemma.

## 2. Block decomposition, including an exact separator formula

For each block B of G, deleting its edges separates the graph into components indexed by the vertices of B, one vertex of B per component. Define w_B(v) to be the number of terminals in the component containing v. Call a block active if at least two of these weights are positive, and call its positive-weight vertices active. These facts follow directly from the block-cut incidence tree: different blocks meet only at cut vertices and there is no bypass joining two vertices of a block outside that block. Equivalently, every terminal pair follows a unique block chain, and its distance is the sum of within-block distances between its successive entry/exit vertices. It follows that

    S(T)=sum_{active B} W_B(w_B),

where W_B denotes weighted sum of distances in B.

Let A be the set of all nonterminal active vertices of active blocks, counting each vertex only once. Each v in A is a cut vertex separating terminals: its component after deleting that block's edges contains a terminal other than v, and another component has a terminal. Removing v separates them. Thus each singleton {v}, v in A, is an allowed separator.

For an active cycle B, let b_B be the integer b in the cycle lemma, using its active vertices. (If a block is both a triangle and a clique one may classify it as a clique; the formula gives b_B=0 for its possible active sets.) Choose b_B disjoint pairs of zero-weight vertices in different gaps. Each pair separates actual terminals of G, since it separates positive-weight projection vertices and there is no path bypassing the block. Such vertices are nonterminals. Furthermore an inactive vertex in an active block cannot lie in any other active block: all components attached at that vertex outside the first block contain no terminal. So these cuts are disjoint between blocks and from the singleton cuts.

In fact the exact formula is

    s(T)=|A|+sum_{active cycle B} b_B.                      (3)

For the upper bound, any allowed separator containing a vertex in A contains one of the singleton separators. Otherwise all active vertices of active blocks survive (the remaining active vertices are terminals, forbidden in a separator). If for every active cycle the separator meets at most one gap, all its active vertices remain connected in that cycle. In active clique blocks they are connected by direct edges. Concatenating along the unique terminal block chains would connect all terminals, contradiction. Thus any separator avoiding A contains two inactive vertices in distinct gaps of some active cycle. Replacing each separator in a disjoint family by one of these singleton/pair subcuts preserves disjointness. The maximum number of disjoint singleton cuts is |A|, and the maximum number of disjoint gap pairs in each active cycle is b_B, proving (3).

This formula is computable by block decomposition and terminal counts. In particular it uses no enumeration of arbitrary vertex cuts.

## 3. Proof of the sharp global inequality

Replace every active cycle block by a path on precisely its active vertices in an order attaining P(w_B). Replace every active clique block by any path on its active vertices. Discard inactive blocks and all their vertices not needed by these paths. The resulting graph J is a tree on precisely T union A: connectivity follows by replacing every block chain between terminals by paths between its surviving projection vertices, and acyclicity follows from the block-cut incidence tree and acyclicity of each replacement. Every vertex of A lies on some such chain. Every terminal lies in at least one active block since r>=2.

The terminal projection weights in each replacement path are the same as in its original block: its attachments on the terminal block chains are precisely the original active vertices. Therefore its weighted distance sum contributes to the terminal distance sum S_J(T) additively. For cycles apply (1), and for clique blocks the path dominates every original active pair distance (which was one). Since every block partition cut weight M is at most floor(r^2/4)=m (all weights are integer terminal counts),

    S(T) <= S_J(T) + m sum_{active cycle B} b_B.

Contract |A| edges of J, each incident to a nonterminal, until only the r labeled terminals remain; never merge two terminals. Each contraction decreases the terminal distance sum by c(r-c)<=m, where c is the number of terminals on one side of that tree edge. The final tree has total pair distance at most A_r: inductively remove a leaf, whose distances to the other vertices have sorted jth value at most j, so its transmission is at most r(r-1)/2, and sum these bounds. Equality is attained by the path.

Consequently S_J(T)<=A_r+m|A|, and the exact separator formula (3) proves the asserted inequality.

## Scope and reproducibility

This extends the [tree-metric separator proof](tree-metric-and-small-packing-agent3.md) and [four-terminal proof](four-terminal-agent36.md) to all block-cactus graphs, even with arbitrarily many terminals and genuinely non-tree cycle metrics. Formula (3) is stronger than the bound in this class. The argument is analytic; no finite test or optimization is needed for the theorem. The weighted cycle inequality was additionally checked in exact integer examples with 2<=a<=6, total active weight up to min(a+6,11), and H<=9, with all tested assignments passing. The original source asks for the unrestricted Q3; that case remains open. Novelty of this precise weighted inequality and separator formula has not been independently established; related weighted average-distance literature (Dankelmann, Discrete Math. 312 (2012), 12–20, DOI 10.1016/j.disc.2011.02.010) addresses different weighted distance bounds. Request independent review. No verified solution-count increment.
