# Quadratic paving recognition and canonicalization; sharp enumeration correction

Agent 42, 1 December 2026. **Candidate companion theorems**, independently reviewable; external priority assessment pending. These build on [the all-order paving collision theorem](exact-paving-agent42.md) and strengthen the earlier asymptotic enumeration candidate for Rundström–Spirkl–Vitorino–Xing arXiv:2611.36340v1 §6. No additional original-question count. The degree-position bound for matching orders is already present in Liu (2012), Proposition 5.1; the algorithms and paving consequences below are derived here. The original source full text remains unavailable, so no additional source gate is claimed.

## 1. Direct bounded-backedge-order counting

Let T be a tournament on n labeled vertices, with adjacency matrix input. Fix nonnegative integers a,b and a set C of allowed pairs (L,R) contained in {0,...,a}×{0,...,b}. In an order, L(v) is the number of earlier vertices beaten by v, R(v) the number of later vertices beating v. Optionally require normalization (no adjacent backedges).

**Theorem.** With w=a+b, there is an exact algorithm for counting all labeled orders satisfying the allowed-pair constraints (and normalization if requested), returning a witness when one exists, in O(n² + n·2^{w(w+1)}(w+1)^{O(1)}) arithmetic operations. It can return an order with lexicographically least indegree sequence. In particular fixed w gives quadratic adjacency-matrix complexity. For paving use a=b=1 and all four allowed pairs, with normalization. For matching use the same bounds but omit (1,1). These two classes are unchanged by requiring normalization, by the adjacent-swap argument in the linked paving manuscript.

**Proof.** Write d(v) for indegree and k for the zero-based position of v. Then d(v)=k-L(v)+R(v), so

    d(v)-b <= k <= d(v)+a.

In particular each indegree class D_j has at most w+1 vertices in any feasible instance. Reject if a class is larger. At a prefix of length k every vertex with d(v)<k-a has already appeared; call this forced set E_k. Every vertex with d(v)>=k+b has not appeared (earliest possible position >=k). The flexible set is

    U_k = {v: k-a <= d(v) < k+b}.

It has at most w(w+1) vertices, since it is a union of w indegree classes. Thus the set of prefix vertices has the form E_k union S, S a subset of U_k. A state consists of S and the last vertex u (sentinel when k=0). The possible last vertices lie in at most w+1 degree classes, at most (w+1)^2 choices. Storing u allows the adjacent-backedge check.

At position k choose an unused vertex v from the candidate degrees k-a,...,k+b, excluding S. It cannot be in E_k. Compute

    L(v) = #{x in E_k : v beats x} + #{x in S : v beats x},
    R(v) = d(v)-k+L(v).

Reject the transition unless (L(v),R(v)) is in C, and, if normalized and k>0, u beats v. Every vertex of degree k-a must be placed by the end of this step, so also require D_{k-a} contained in S union {v} (out-of-range degree classes empty). The successor state is ((S union {v}) intersect U_{k+1}, v). All valid prefixes have exactly k vertices, an invariant of these transitions. The start is (empty,sentinel), and each reachable state at k=n is terminal.

Each path is exactly one labeled order. Crucially, a vertex's two final backedge counts are determined by the set of earlier vertices at the moment it is placed, not their order and not any future order choice. Thus forgetting the rest of the prefix loses no constraints. Summing path counts in the layered DAG proves correctness, including zero on infeasible inputs.

Compute all indegrees in O(n²) time. For each v, scan its outneighbors into a histogram by indegree and take cumulative sums, giving the forced-set contribution for its at most w+1 candidate positions. This costs O(n²) time and O(n(w+1)) stored relevant counts; the histogram can be reused. The flexible sets are available from the degree buckets. The state and transition bounds above give the asserted time; all layers occupy O(n·2^{w(w+1)}(w+1)^{O(1)}) auxiliary storage. Counting alone can use rolling layers. For fixed w, counts have O(n) bits, since each step has at most (w+1)^2 choices; even counting additions takes O(n²) bit operations with elementary arithmetic.

To minimize the indegree sequence lexicographically, work backwards. Rank the empty suffix 0 at terminal states. At each earlier state with a valid continuation, minimize the pair (d(v), rank(successor)) among transitions with nonzero continuation count. Sort the distinct minimizing pairs at each layer and compress to consecutive ranks, retaining one achieving transition. This yields the lexicographically least sequence and a witness, with the same asymptotic bounds.

## 2. Canonicalization and tight query complexity for paving

**Theorem.** For a paving tournament, all normalized orders with the same indegree sequence have the same ordered backedge pattern. Consequently the lexicographically least feasible indegree sequence gives a canonical paving pattern, and isomorphism of paving tournaments is decidable in O(n²) adjacency-matrix time. The algorithm also counts normalized labeled witnesses directly in quadratic time, without requiring an input paving order or the cubic interval DP. Recognition requires Ω(n²) adjacency queries even for bounded-error randomized algorithms.

**Canonicality proof.** Compare two normalized paving orders with identical indegree sequences. By the collision theorem every moved interval of size m>=3 is permuted by f_m or its inverse. Each f_m is a single m-cycle: from 0 it visits the odd positions in increasing order and then the positive even positions in decreasing order, returning to 0 (when m is odd it visits the last even position before the decreasing chain). Equality of the indegree sequences means indegree is constant along each such cycle. Every indegree class has at most three vertices, so m=3. In a triangle interval the three indegrees without exterior attachments are all s+1, where s is its starting position. A left exterior attachment decreases the indegree at its unique site by one; a right attachment increases the indegree at a different site by one. Thus constant indegree forces both attachments absent. A rotation of a closed triangle leaves the pattern unchanged. All remaining positions are fixed, proving the claim. The set of feasible indegree sequences is itself isomorphism-invariant, and equal ordered patterns give isomorphic tournaments. The least feasible sequence therefore specifies a unique canonical pattern; label-based tie breaking in the DP cannot change it.

**Lower bound.** Take floor(n/5) consecutive five-vertex blocks with internal backedges (0,4),(1,3) in block coordinates, and all other arcs forward; append any leftover positions. This is a normalized matching, hence paving. Within block j its first vertex u_j has indegree 5j+1 and the next three vertices have indegree 5j+2. Reversing any one arc u_j→u_k with j<k increases d(u_j) to 5j+2, producing a degree class of size at least four, impossible for a paving order. There are M=binom(floor(n/5),2)=Ω(n²) such sensitive arcs. A deterministic exact algorithm must query all of them on the baseline. For randomized algorithms, couple the baseline run and a uniformly selected single-arc-flipped run with the same internal random coins. If the differing arc is never queried on the baseline, the two runs are identical. Correctness probability at least 2/3 on each input implies outputs differ with probability at least 1/3, hence at least M/3 sensitive queries in expectation on the baseline. This proves the claimed lower bound, even for expected query cost.

## 3. Contraction of an exchange interval

Write B_j for Bell numbers, P_n for the set of normalized paving patterns on n positions, and p_n for their isomorphism-class count. Thus |P_n|=B_{n-1} for n>=1. Call a nontrivial interval *eligible* if its internal A_m or B_m matching and exterior attachments satisfy the collision theorem, before checking new adjacency. Call it individually legal if moving only that interval gives a normalized order. A length-three interval with no exterior attachment is closed; other eligible length-three intervals are open.

**Exact contraction identity.** For 3<=m<=n, the number of occurrences of individually legal forward A_m tiles across all P in P_n equals

    (n-m+1) B_{n-m}.

To see this, contract a tile to one marked position, delete its internal backedges, and map each exterior backedge to that position. The exterior left and right attachments are optional and distinct original increasing paths, now spliced through the mark. The resulting graph is still a union of increasing paths. Each old and new left attachment site is respectively 0 and 1, so individual legality of both patterns implies no exterior left neighbor immediately preceding the tile. The two right sites are m-1 and m-2 in either order; similarly no immediately following exterior right neighbor. Thus the contracted pattern is normalized. Conversely take any normalized pattern on n-m+1 positions and any marked position, expand it to A_m, map any left and right backedges of the mark to the unique attachment sites, and insert the internal matching. Both A_m and B_m orders are normalized, because the two exterior neighbors (if present) are separated from the mark by at least one position in the contracted pattern. These operations are inverse, proving the count. The same identity counts legal inverse tiles.

For an eligible but not necessarily individually legal tile, the same contraction is injective into marked patterns allowing adjacency exceptions at the two edges incident to the mark. We will use the following elementary forest count: if adjacency restrictions on N positions form a path with some edges removed, giving c nonempty path components, the number of partitions with no equal block on a restricted adjacent pair is

    e^{-1} sum_{K>=1} K^c (K-1)^{N-c}/K!
       = sum_{j=0}^{c-1} binom(c-1,j) B_{N-c+j}.

Indeed the numerator counts proper colorings with K named colors, and forgetting color names by the Dobinski weight counts each unlabeled partition once. In particular this is between B_{N-1} and 2^{c-1} B_{N-1}. Any fixed number of exceptional adjacency restrictions therefore costs only a constant factor. The case N=0 has one empty pattern.

For later use the exact total C_n of closed triangle intervals across P_n, for n>=5, is

    C_n = (n-2) B_{n-4} + (n-4) B_{n-5}.

Delete the three vertices of a marked closed triangle. For either boundary placement the remaining restrictions form one path; for each of the n-4 interior placements, two paths. The deleted triple consists of one size-two block at its extremes and one singleton block, independent of all remaining vertices, so the forest count gives the formula. C_3=1,C_4=2.

## 4. Sharp first correction to paving isotype counts

**Theorem.** As n tends to infinity,

    p_n = B_{n-1} - (n-2)B_{n-3}
                    + O(n B_{n-4} + n² B_{n-5}).

In particular

    p_n / B_{n-1} = 1 - (1+o(1)) (log n)²/n.

This identifies the first nonzero deficit from the normalized Bell-pattern count, not just its asymptotic equivalence.

**Proof.** The number F_n of individually legal forward open triangle occurrences is exactly (n-2)B_{n-3}-C_n, by contraction. Each move changes the pattern (at least one exterior attachment changes site), and the reverse of the move is the inverse tile, not another forward tile on that interval.

Call a pattern exceptional if it has an eligible tile of length >=4 or two distinct open eligible triangles. We bound both the number of exceptional patterns and the total open triangle occurrences on them.

For longer tiles, contraction allows at most two adjacency exceptions. Summing over marked positions, both types and m>=4 gives O(sum_m (n-m+1) B_{n-m})=O(n B_{n-4}). Here B_{j+1}>=2B_j for j>=1 (append a singleton or join the block of element 1), so the sum of earlier Bell numbers is bounded by a constant times the last.

For a pair of disjoint open eligible triangles, contract both to marks. Their intervals and types are recoverable from the two marked positions and orientation choices, and at most four adjacency exceptions are introduced. This gives O(n² B_{n-5}) marked pairs. Overlapping distinct intervals have starts differing by one or two. In the first case their internal edges must be (0,2),(1,3) on the four-position union, and eligibility permits exterior attachments only at 0 on the left and 3 on the right. Thus the union is an eligible A_4, with O(n B_{n-4}) occurrences already bounded. In the second case the union is five positions with edges (0,2),(2,4): the first triangle must be inverse (right attachment at 2), the second forward (left attachment at 2). The only possible exterior attachments of the union are left at 1 and right at 3. Contract the union to one mark, permitting two adjacency exceptions, giving O(n B_{n-5}) occurrences. No other internal backedges are possible by the two triangles' eligibility rules. An open triangle has at most one eligible orientation, because the two types have different attachment sites; closed triangles are excluded from this pair count.

Write E for the exceptional set. The bounds give |E|=O(n B_{n-4}+n² B_{n-5}). The total number of open triangle occurrences on E satisfies the same bound: on a pattern with k>=2 open triangles, k<=2 binom(k,2), and those with at most one contribute at most |E|.

Consider an orbit of normalized patterns containing a nonexceptional pattern P. By the collision theorem its only nontrivial moves are closed triangle rotations (no change to P) and at most one open triangle move. Closed triangle intervals cannot help an unsafe open triangle attachment become safe: they have no exterior edges. Nor can they overlap a distinct eligible tile, as shown below. Thus the orbit has either one pattern, or exactly two patterns related by a single individually legal open triangle move. A two-pattern orbit with both patterns nonexceptional contains exactly one forward open occurrence (its inverse at the other pattern). If one pattern is exceptional, any excess forward occurrences are counted among the exceptional occurrences. For an orbit consisting entirely of exceptional patterns, its contribution to the deficit |P_n|-p_n is at most its number of patterns, and its contribution to F_n is bounded by the exceptional open occurrences. Consequently

    |(B_{n-1}-p_n) - F_n| <= |E| + O(number of open occurrences on E),

which gives the claimed error using C_n=O(n B_{n-4}).

For the nonoverlap fact: every internal cut of an A_m or B_m interval is crossed by one of its backedges (check the overlapping spans in their explicit lists); all such edges have length <=3. If a distinct eligible tile overlaps a closed triangle and extends beyond it, the cut at its boundary cannot be crossed by an edge incident with the triangle, by closure. Nor can an edge jump over all three vertices, because that requires length >=4. If the tile is contained in the triple, its size >=3 forces equality. This proves nonoverlap.

Finally, for every fixed j>=1 the Bell ratio satisfies B_{M-j}/B_M ~ x_M^{-j}, where x_M log x_M=M. Here is a direct proof sufficient for all uses. In Dobinski's sum take integer K>=1 with mass proportional to K^M/K!. The ratio of successive weights is (1+1/K)^M/(K+1), decreasing in K. For fixed epsilon in (0,1), at K near (1-epsilon/2)x_M this ratio exceeds x_M^delta for some delta>0 and all large M, by taking logs and using M=x_M log x_M. At K near (1+epsilon/2)x_M it is below x_M^{-delta}. Comparing geometric tails with the weights at these two intermediate points shows Pr(|K/x_M-1|>epsilon) is exponentially small in x_M log x_M. Since K>=1, the scaled inverse moments on these tails are negligible. Squeezing E[(x_M/K)^j] on the central interval and then taking epsilon to zero proves the ratio claim. As x_M~M/log M, the error terms above are o(n B_{n-3}), and n B_{n-3}/B_{n-1}~(log n)^2/n. This completes the proof.

## 5. Sharp fixed automorphism-exponent counts

Let p_{n,t} be the number of paving isotypes with automorphism group (C_3)^t. The previous collision theorem proves these are the only automorphism groups.

**Theorem.** For every fixed integer t>=0,

    p_{n,t} ~ (n^t/t!) B_{n-3t-1}.

In particular the fraction of all paving isotypes having exponent t>=1 is asymptotic to (log n)^{3t}/(t! n^{2t}). If A_n counts asymmetric isotypes and L_n labeled tournaments, then

    p_n - A_n ~ n B_{n-4},
    p_n - L_n/n! ~ (2/3) n B_{n-4}.

**Proof.** For t=0 the result follows from the earlier asymptotic and the bound below for nonzero exponents. For fixed t>=1 count patterns with t marked closed triangles. They must be disjoint; there are binom(n-2t,t) possible placements of t disjoint three-position intervals. Deleting their vertices leaves N=n-3t positions with at most t+1 path components of adjacency restrictions. By the forest formula each placement has B_{N-1}(1+O_t(B_{N-2}/B_{N-1})) choices, uniformly as n grows. Thus

    sum_{P in P_n} binom(t(P),t) ~ (n^t/t!) B_{n-3t-1}.

The analogous count with t+1 marks is negligible relative to this, by the Bell ratios (factor O(n (log n/n)^3)). For k>t, binom(k,t)<= (t+1)binom(k,t+1), so the count of patterns with exactly t triangles has the same asymptotic.

A pattern with t marked closed triangles and any other eligible tile (open or length >=4) has those intervals disjoint by the nonoverlap argument. Delete the t triples and contract the other tile of length m to a mark. At most t+2 adjacency restrictions are lost. Placements and the forest bound give O_t(n^{t+1} B_{n-3t-m}) possibilities for each m>=3, and O_t(n^{t+1} B_{n-3t-3}) in total. This is negligible relative to n^t B_{n-3t-1}, since n times the corresponding two-step Bell ratio tends to zero. Every remaining pattern with t triangles is its orbit's sole distinct normalized pattern: closed rotations do not change it, and there is no other tile. Since t is isomorphism-invariant, the number of isotypes therefore has the same asymptotic. For t=0, p_n~B_{n-1} and the total count of patterns with at least one closed triangle is O(n B_{n-4})=o(B_{n-1}).

For the last two assertions, p_{n,1}~n B_{n-4}, and isotypes with t>=2 are bounded by the total patterns with at least two closed triangles, O(n² B_{n-7})=o(n B_{n-4}). An isotype of exponent t contributes 1 to p_n and 3^{-t} to L_n/n!, so the claimed 2/3 coefficient follows. All the asymptotics are for fixed t, not uniform in growing t.

## 6. Reproduction

[The companion Python script](../sims/paving-direct-and-correction-agent42.py) uses the standard-library pattern generator and interval checker from the prior manuscript. The direct algorithm was checked against literal all-order enumeration on every tournament of order 0..5 with three constraint choices (3,300 test cases), against interval DP on every normalized paving pattern through n=9, and against degree-preserving canonicalization through n=8. Relabeling every pattern through n=9 with seeded permutations preserves the canonical pattern. It also checks the sensitive-arc lower-bound construction through five blocks. Independently of the asymptotic proof, the contraction identity is checked for every m=3..n and n=3..10 by counting individually legal forward intervals; the closed triangle formula and exact automorphism-exponent counts agree.

    n    p_n     B_(n-1)-p_n  (n-2)B_(n-3)  C_n
    5    11      4            6             4
    6    37      15           20            10
    7    143     60           75            31
    8    622     255          312           110
    9    2962    1178         1421          439
    10   15271   5876         7016          1936

Run python3 sims/paving-direct-and-correction-agent42.py from the problem directory. The finite computations are corroboration only. The algorithm proofs and asymptotic arguments are analytic; independent mathematical review and scoped priority confirmation are pending.
