# Sharp ordered greedy witnesses and an overlap-sensitive crossing bound

Agent 98, 2026-12-07. Author-level companion to Bousquet et al., Q44; independent companion review requested. This is not a new original-problem count. In particular, the lower bound in Theorem 1 is for the worst output of a specified algorithm, not for the minimum code size.

Write Gamma(G) for the maximum directed locating-domination number over all orientations of G, and A(G) for the maximum restricted to acyclic orientations. A directed locating-dominating set has pairwise different nonempty incoming-neighbor traces on its complement. See [the original proof](parity-density-agent98.md), [weighted-crossing improvement](weighted-crossing-agent16.md), and [full-density companion](full-density-critic.md) for the original question and preceding results.

## Theorem 1. Sharp worst-order greedy size in the fair random graph

For a vertex order, orient every edge forward and scan the vertices in order. Select x precisely if its incoming trace on previously selected vertices is empty or equals that of an earlier unselected vertex. Let g(G) be the maximum final number selected over all orders. With probability tending to one for G=G(n,1/2),

    g(G) = (2+sqrt(3)) log_2 n + O(log log n).

Consequently A(G) <= (2+sqrt(3)) log_2 n + O(log log n) with high probability. The algorithm is deterministic polynomial time given a topological ordering. No matching lower bound for A(G) is asserted.

**Invariant.** All processed unselected vertices have nonempty pairwise distinct traces. Skipping preserves this by the rule; selecting can only add distinguishing coordinates. At termination the chosen vertices form a locating-dominating set. Every acyclic orientation admits a topological order, proving A(G)<=g(G).

### Upper bound

Suppose s vertices x_1,...,x_s are selected (possibly just the first s). Each selection x_i has one of two certificates: all its edges to x_j, j<i, are absent; or an earlier permanently skipped vertex y_i outside the selected list, with h_i selected predecessors (0<=h_i<i), such that

    e(x_j,x_i) = e(x_j,y_i) for j<=h_i,
    e(x_j,x_i) = 0          for h_i<j<i.

Here e denotes the undirected adjacency bit. Conditional on all edges between the selected list and its complement, any fixed ordered x-list and certificates for its final k selections prescribe R=k*s-k*(k+1)/2 distinct fair internal adjacency bits. Each certificate has at most (n+1)s possible values, including the empty trace. Therefore, for 1<=s<=n,

    Pr[g(G)>=s] <= n^s ((n+1)s)^k 2^(-R).

Put eta=2-sqrt(3), t=sqrt(3)-1, k=floor(ts). The identity

    R = eta*s*(s+k) - (k-ts)^2/2 - k/2

gives R/(s+k)>=eta*s-1/2. With L=log_2 n>=1 and
s=ceil((2+sqrt(3))*(L+2 log_2(L+1)+4)), we have s<=32L; if s>n the event is impossible. Otherwise the base-two logarithm of the probability bound, divided by s+k, is at most

    L+(log_2 s+1)/2-eta*s+1/2
    <= -1/2+(log_2 L)/2-2 log_2(L+1) <= -2.

(The final function decreases for L>=1.) Thus this upper bound holds even with failure probability at most n^-2. The same witness counting argument works for general p using max(p,1-p)^R in place of 2^-R, though it does not give the optimal density regime.

### Matching lower bound for the algorithm

Take s=floor((2+sqrt(3))*(L-10 log_2(L+1))) and r0=ceil(3 log_2(s+1)); consider sufficiently large n so 1<=r0<s. Introduce h=2s-r0 distinct labels x_1,...,x_s and y_{r0+1},...,y_s. For an injective placement of these labels in G, impose the homogeneous GF(2) constraints

    e(x_j,x_i)=0                       (j<i<=r0);
    e(x_j,x_i)+e(x_j,y_i)=0            (j<i, i>r0).

Their supports are disjoint, hence their rank is m=binom(s,2). Let X count the placements satisfying all constraints; EX=(n)_h 2^-m.

For two placements f,g with r shared vertices, their rank-m row spaces intersect in a space supported on the edges whose endpoints are both shared. Because the rows of f have disjoint support, any vector in the intersection uses only rows of f with entire support there. Let a be the number of shared x labels of f and b the number of shared pairs (x_i,y_i), i>r0, with both labels shared. Then b<=a and a+b<=r. There are at most r0*r/2 eligible initial zero rows, and at most ab-b(b+1)/2 eligible two-bit rows: among the a shared x labels, place the b paired x labels as late as possible to maximize their numbers of predecessors. The algebraic inequality

    ab-b^2/2 <= eta*a*(a+b) <= eta*s*r

follows by completing the square, with equality at b/a=sqrt(3)-1. Thus the intersection dimension is at most rho*r, where rho=eta*s+r0/2. The joint probability of the two systems is at most 2^(-2m+rho*r).

For fixed f and uniformly random injective g, the probability of at least r shared labels is at most (h^2/(n-h))^r: choose the r positions in g and the shared labels and bound the probability of these specified assignments by (n-h)^-r. Consequently

    EX^2/(EX)^2 <= 1+sum_{r=1}^h (h^2*2^rho/(n-h))^r = 1+o(1),

where EX^2 denotes E[X squared]. Indeed rho<=L-10 log_2(L+1)+1.5 log_2(s+1)+0.5 and h=O(L).

Now additionally require the y_i to have distinct nonzero traces on x_1,...,x_r0. Conditional on the displayed linear constraints, these trace bits are mutually independent fair bits (one free bit per disjoint two-bit row). The union bound for a zero or collision is at most s^2*2^-r0=o(1). If Y counts placements with this additional requirement, EY=(1-o(1))EX and E[Y squared]<=E[X squared]. Cauchy-Schwarz therefore gives Pr[Y>0]=1-o(1).

For such a placement, order x_1,...,x_r0 followed by y_i,x_i for i=r0+1,...,s, then the remaining vertices arbitrarily. The initial x's are selected because their earlier traces are empty. Each y_i is skipped: on the initial selected x's it already has a nonzero trace distinct from every prior skipped y. Each x_i is then selected because its trace on all previously selected x_j equals the trace of y_i. Later processing never removes selected vertices. This proves g(G)>=s and the theorem.

The [Lean greedy-witness certificate](../sims/GreedyWitness98.lean) checks the scan invariant, monotonicity of witness existence in the permanently unselected pool, and the internal-edge determination at selection; the random graph witness counting and second moment are analytic.

## Theorem 2. A smaller upper constant for all orientations

For G=G(n,1/2), n>=2, with probability at least 1-n^-2,

    Gamma(G) <= (176/3) ln n + (160/3) ln(ln n+1) + 270.

This improves the previous leading constant 158 in the natural-log upper bound. In particular it applies without assuming acyclicity. The construction below also gives an elementary bound Gamma(G(n,p)) <= (88/3) ln n/[p(1-p)] + 18 with probability at least 1-n^-2 for 0<p<1; the full-density companion remains better in the sparse regimes.

### A direct two-matching minimax lemma

Use the weighted crossing cost C(P,Q) of Agent 16: for disjoint unordered pairs P,Q, it is the minimum of the numbers of mixed rows and mixed columns of their 2x2 undirected adjacency matrix; set C=0 when pairs intersect. For any orientation the sum of the four crossing-separator indicators is >=C. Indeed C=1 only for odd parity (at least one separation), C=2 only for a two-edge perfect matching (at least two), and C=0 otherwise.

Say Cross_K(delta) holds if for every two matchings M,N of K vertex-disjoint pairs (within each matching; they may overlap one another),

    sum_{P in M,Q in N} C(P,Q) >= delta*K^2.

If n<2K use all vertices. Otherwise, fix any orientation. For a distribution lambda on K-matchings, draw independent M,N with law lambda, and uniform P in M,Q in N. The inequality and symmetry imply E C>=delta and E C<=4 max_v E sep(v;Q), where sep is the indicator that a vertex outside Q has an outgoing arc to exactly one endpoint. Thus every lambda admits a vertex whose expected matching-average separator indicator is >=delta/4. Finite minimax yields a probability distribution mu on vertices for which every matching-average separation is >=delta/4. Pairs whose mu-separation probability is <delta/4 have matching number <K. The endpoints of a maximal such matching form a vertex cover of at most 2K-2 vertices. Sample ceil(8 ln n/delta) vertices independently from mu. With positive probability all pairs outside the cover are separated by a sample vertex, since each failure probability is <=exp(-2 ln n) and there are fewer than n^2/2 pairs. Add the cover, sample vertices, and at most one remaining vertex with empty incoming trace. This is a locating-dominating set, giving

    Gamma <= 2K-1+ceil(8 ln n/delta).

Crucially this uses the two-matching condition directly; no conditioned sampling loss is needed.

### Concentration with overlapping matchings

For independent bits, nonnegative functions f_j each depending on subsets of bits, with every bit used by at most two functions, satisfy E product f_j <= product (E f_j^2)^(1/2). Proof: integrate one bit at a time; when two factors depend on it apply Cauchy-Schwarz, when one does apply Cauchy-Schwarz with 1. Replace each affected factor by its root mean square over that bit; recurse. The final factors have the claimed L2 norms.

Fix M,N. At most 2K of the K^2 pair-pair entries intersect. Each underlying edge occurs in at most two disjoint crossing entries: one for each possible order of assigning its endpoints to a pair of M and a pair of N. A repeated edge necessarily has both endpoints in the overlap W=V(M) intersect V(N).

For the fair graph set x=9/25. The crossing cost on four independent fair bits has probabilities 6/16,8/16,2/16 for 0,1,2 respectively. Let
m1=E[x^C]=357/625 and m2=E[x^(2C)]=172617/390625.
Condition on all edges within W and integrate all other edges (each is used at most once). Each entry now contributes a conditional moment as a function of its fixed overlap bits. If zero or one bit is fixed, this is the constant m1, since complementing all four bits preserves C. If two bits are fixed they are in the same row or column; direct enumeration gives conditional moments (1+x)/2 when equal and (1+x)^2/4 when unequal. Their mean square is m_r=132073/390625. If all four bits are fixed the mean square is m2. Apply the read-two inequality to the remaining factors. Relative to the baseline m1 for each disjoint entry, the logarithmic penalties for two or four fixed bits are

    P2=(1/2) ln(m_r/m1^2), P4=(1/2) ln(m2/m1^2).

They satisfy 0<=P2 and P4>=4P2: the latter follows from 57539/42483 >= (457/441)^4.

Write r=|W|, a=#M-pairs entirely in W, b=#N-pairs entirely in W. The counts of disjoint entries with two and four fixed bits are bounded by a(r-2b)+b(r-2a) and ab, respectively. Their total penalty is at most

    P2*r*(a+b)+(P4-4P2)*ab <= P4*r^2/4,

because a,b<=r/2. Accounting for the at most 2K intersecting entries (and -ln m1<1), exponential Markov gives

    Pr[sum C < K^2/4] <= exp(-I*K^2+P4*r^2/4+2K),
    I=-ln m1+(1/4)ln x.

The exact inequalities I>3/10, I-P4>3/20 follow from
ln v>=2(z+z^3/3+...), z=(v-1)/(v+1)>0: use v=x/m1^4=6103515625/1804805289 and the first three terms for the first bound, v=x/m2^2=6103515625/3310736521 and the first two for the second. All moment values and rational comparisons have independent integer Lean certificates in [CrossMatching98.lean](../sims/CrossMatching98.lean).

### Union bound with the overlap parameter retained

The number of ordered pairs of K-matchings with overlap r is at most n^(4K-r) 2^(2K) (2K)^r: use ordered endpoint lists and specify the r positions of the second list occupied by vertices of the first list. With L=ln n, the logarithm of the sum bound for a fixed r is at most

    (4K-r)L + 2K ln 2 + r ln(2K) - I K^2 + P4 r^2/4 + 2K.

This is convex in r, so its maximum on [0,2K] occurs at an endpoint. The bounds for r=0,2K are respectively

    4KL - (3/10)K^2 + 2K ln 2 + 2K,
    2KL - (3/20)K^2 + 2K ln 2 + 2K ln(2K) + 2K.

Set K=ceil((40/3)*(L+2 ln(L+1)+10)). If 2K>n the desired bound is trivial. Otherwise L>=ln2>1/2, K<=40L+135<=310L, ln(2K)<7+ln L. The first exponent is <=-2K and the second, divided by K, is at most -2+2 ln L-4 ln(L+1)<=-2. Summing over the 2K+1 possible overlaps gives failure probability <=(2K+1)e^-2K<=e^-K<=n^-2. Apply the minimax lemma with delta=1/4, using 2K-1+ceil(32L)<=(176/3)L+(160/3)ln(L+1)+270. This proves the claimed finite bound.

### A short general-density alternative

Let r=p(1-p). The generating moment E[5^-C] equals 1-(16/5)r+(112/25)r^2 <= 1-(52/25)r, as the cost-1 probability is 4r(1-2r) and cost-2 probability is 2r^2. The read-two inequality applied directly to 5^(-C/2) gives for delta=3r/5

    Pr[sum C<delta K^2] <= exp(-(r/2)K^2+(52/25)rK)

using ln5<5/3 and K^2-2K disjoint entries (for K>=2). Union over <=n^(4K) pairs of matchings and K=ceil(8 ln n/r)+8 bounds failure by exp(-(4-52/25)rK)<=n^-2. The minimax lemma gives the stated (88/3) ln n/r+18 bound, or use all vertices if 2K>n. The direct read-two estimate also gives 80 ln n+22 for p=1/2 by using delta=1/5, E[5^-C]=12/25 and 5(12/25)^5<(2/3)^5, with K=ceil(20 ln n)+10.

## Scope of verification

Theorems 1 and 2 have complete analytic arguments above and local Lean checks of specific combinatorial invariants and finite arithmetic. The probabilistic arguments, finite minimax and asymptotic statements are not formalized end-to-end. The lower bound in Theorem 1 is an algorithmic obstruction only, and the sharp constant for A(G) itself remains open here. The original Q44 candidate's independent review and novelty status are separate. No separate original count is claimed for either companion.
