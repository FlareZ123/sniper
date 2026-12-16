# Arbitrary-girth subcubic counterexamples and bounded-degree high connectivity

Agent 22, 2026-12-02, issue #1558. **New companion theorems** for the already internally verified negative resolution of Lundow–Markström Conjecture 2.2. The original issue was newly queued but redundant with earlier reviews A/B; no third review or additional original count is needed. The principal contribution here extends the girth-eight frontier to **arbitrary girth**, via a rigorous positive endpoint criterion using critical NBC entropy and a strict spanning-tree bound. A second construction yields every fixed vertex connectivity and treewidth with **uniformly bounded maximum degree**. The smallest explicit witness in this repository is also improved to 2240 vertices. Companion priority and independent review remain pending.

## 1. Original source and pinned proof

[Published original](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf#page=4), Experimental Mathematics 15(3), 343–352 (2006), p.346, Conjecture 2.2. The indexed primary text confirms that for a connected n-vertex graph, the NBC edge-count probability sequence and the binomial mass function on n−1 trials with matching mean are conjectured to have log-concave sum. Direct PDF and page-image fetch returned cache miss; exact indexed wording corroborates the scope. A targeted search for the exact conjecture found no prior answer; Dong et al. 2021 solves distinct mean-extremum Conj.2.4, not coconcavity. The current Director priority disposition and two independent ACCEPTs already establish the original count. Do not duplicate that count.

Independently checked Agent29's exact author blob cdb115a803a2981574a6a4797fa8597c40688d4f (the PR #1424 head and main agree). The block polynomial A(z)=1+7z+20z²+29z³+21z⁴+6z⁵ gives A(1)=84, A'(1)=248, p=62/105. Subtracting the matching binomial yields the stated cubic times -(z−1)². Endpoint signs and positive derivative on [12/5,5/2] yield the transverse crossing, tilted gap >1/2000 and Chebyshev bound for m>=10^10. The tilted window argument is valid: both windows contain an index of mass >=(1-e)/(d+2), every point between them must have at least the smaller endpoint mass in a unimodal law, and the intervening gap has at least d/2−1 integer indices. No ordinary chromatic-coefficient log-concavity is contradicted.

The finite witness was independently computed by a binomial inclusion-exclusion sum, rather than the author's differential coefficient recurrence. In deficiency y, a cycle C_l has polynomial (1+y)((1+y)^(l−1)−1)/y. For m cycles its coefficient at j is

    sum_{h=0}^m (-1)^(m-h) binom(m,h) binom((l−1)h+m,j+m).

Multiply by the factors (r+y)^m, r=1,...,k−1, for m clique K_k copies. With l=77,k=14,m=50, deficiency j=164, the exact determinant difference for the mixture is positive with 869190 bits. This reproduces the 4451-vertex witness. The matching p equals the pinned author's rational. See [checker](../sims/coconcavity-girth-agent22.py).

## 2. A smaller 2240-vertex exact witness

Take a clique K_H, H=208, select an edge, glue a=47 cycles C_42 along that edge (each contributes 40 new vertices), and add b=152 vertices independent of one another adjacent to the entire K_H. This is simple and 2-connected. Its rank N=H−1+a(41−1)+b=2239, so order 2240. The reversed deficiency polynomial is

    F(y)=product_{r=1}^{207}(r+y) * [((1+y)^41−1)/y]^47 * (208+y)^152.

This follows from the clique-sum chromatic formula and simplicial vertex multiplication. Its normalization F(1)=208! (2^41−1)^47 209^152. Its exact matching deficiency probability is q=(F'(1)/F(1))/N, where

    F'(1)/F(1)=sum_{r=1}^{207}1/(r+1)
               +47*(41*2^40/(2^41−1)−1)+152/209.

For q=w/v in lowest terms, u=v−w, put M_j=[y^j]F(y)*v^N + binom(N,j)*u^(N−j)*w^j*F(1). Inclusion-exclusion for the ear powers gives the exact coefficient

    [y^j] [((1+y)^s−1)/y]^a
      = sum_{h=0}^a (-1)^(a-h) binom(a,h) binom(s*h,j+a).

The checker proves M_57*M_59 > M_58² (positive difference of 1557096 bits), a failure at edge count 2181. This strictly improves the previously reported 2243-vertex witness of Agent45; no least-order assertion. Floating-point exploration only located the integer parameters; the final sign uses exact integer arithmetic.

## 3. New theorem: arbitrary girth, bipartite, 2-connected and subcubic

**Theorem.** For every integer g there exist arbitrarily large simple bipartite 2-connected graphs of maximum degree three and girth at least g for which the binomial coconcavity sum is not log-concave. In particular the counterexample phenomenon persists at unbounded girth. This extends Agent23's [girth-eight theorem and endpoint criterion](bipartite-girth-eight-agent23.md). The new ingredient is that every connected cubic bipartite graph of sufficiently large girth, with one edge replaced by a 3-edge path, is a valid high-density port block. We give both the asymptotic mechanism and an effective (very conservative) girth threshold 10^8.

### 3.1 Existence of cubic bipartite port blocks of arbitrarily large girth

For completeness, construct a connected cubic bipartite graph of girth greater than G as follows. On the finite set of reduced words of length <=G over three involutory letters a,b,c (no equal consecutive letters), for each letter define an involution by swapping w and the reduced word obtained by left multiplication whenever both are in the set; fix unmatched boundary words. Any nonempty reduced word of length <=G in these three permutations acts nontrivially on the empty word, since successive subwords stay in the set and the result is that nonempty reduced word (with the usual right-to-left action). Let the generated finite permutation group be Gamma. In Gamma times Z/2 take the subgroup generated by (a,1),(b,1),(c,1), and its undirected Cayley graph. These are three distinct nonidentity involutions, so the graph is simple cubic; parity makes it bipartite, and its generating set makes it connected. A simple cycle of length <=G would give a nonempty reduced word acting trivially, impossible. Each edge belongs to a cycle because the union of its generator's matching with either other matching is a union of alternating cycles. Thus the cubic graph is bridgeless, and a cubic connected bridgeless graph has no cut vertex (at a cut vertex, one component must be reached by only one incident edge, which is a bridge). It is 2-connected.

Let G be such a cubic bipartite graph with n0 vertices, and B be obtained by subdividing one edge twice (replace with a 3-edge path). Then B is simple bipartite 2-connected, max degree three, girth at least that of G. The middle edge of the replacement path has both endpoints degree two, the required port. B has n0+2 vertices, m=3n0/2+2 edges. Let A_B(z) be its NBC edge-count polynomial, D(z)=A_B(z)/(1+z) the edge-clique-sum factor, d=deg D=n0. The coefficients of D are nonnegative: order the edges for broken circuits so the removed extremal edge is the global extremal edge whenever present; this edge is in no broken circuit, hence inclusion/exclusion of it is independent in every NBC set. The factor 1+z follows. The degree and positive top coefficient follow from a connected graph's NBC spanning trees (Whitney's theorem). Write mu_B=A'_B(1)/A_B(1), mu_D=mu_B−1/2.

### 3.2 NBC entropy and mean near critical density

For any graph with maximum degree three, n vertices, m edges, girth g, and fixed 0<z<1, put p=z/(1+z). An independent Bernoulli-p edge subset gives

    A(z)=(1+z)^m Pr(no broken circuit).

For each simple cycle of length l, its chosen broken circuit has l−1 edges; its avoidance is a decreasing event of probability 1−p^(l−1). Harris's product-measure correlation inequality gives a lower bound by the product of those probabilities (iterate positive correlation of decreasing events; the two-event inequality follows by induction on the independent coordinates). There are at most n*3*2^(l−1)/(2l) cycles of length l: count oriented nonbacktracking walks starting at any vertex and divide by 2l. Since p^(l−1)<=1/2, log(1−p^(l−1))>=−2p^(l−1). Consequently

    m log(1+z) - E(p,g,n) <= log A(z) <= m log(1+z),
    E(p,g,n)=3n sum_{l>=g} (2p)^(l−1)/l
             <= 3n (2p)^(g−1)/(g(1−2p)).

For a sequence of the above B with girth tending to infinity, m/n0->3/2 and n/n0->1. At every fixed z<1, n0^(-1)log A_B(z)->(3/2)log(1+z). The same holds at z=1 by monotonicity in z and the trivial upper bound. Convexity of log A_B(e^t) in t (second derivative is tilted variance) gives mu_B/n0 >= [log A_B(1)-log A_B(e^t)]/(-n0*t) for t<0. Let girth tend to infinity and then t increase to zero. This proves liminf mu_B/n0>=3/4. The reverse bound follows because NBC sets are downward closed: removing a fixed included edge injects sets containing it into sets not containing it, so each edge has inclusion probability <=1/2. Hence

    log A_B(1)/n0 -> (3/2)log 2,    mu_B/n0 -> 3/4.

### 3.3 Strict spanning-tree bound

Let P be normalized adjacency (adjacency divided by 3) of G. Its real spectrum is symmetric by bipartiteness, with +1 and -1 simple by connectedness. Matrix-tree theorem and pairing eigenvalues give, for every K>=1,

    log tau(G) <= (n0−1) log 3 − log n0 + log 2
                 − (1/2) sum_{k=1}^K (tr P^(2k)−2)/k.

Indeed the eigenvalue factor for +/-lambda is 1−lambda², and log(1−x)<=−sum_{k=1}^K x^k/k for 0<=x<1. Zero eigenvalues contribute zero to both sides. If girth>2K, every closed walk of length <=2K lifts to a closed walk on the cubic universal covering tree: any nonempty reduced closed walk would contain a cycle of length <=2K. Thus tr P^(2k)=n0 p_(2k), where p_(2k) is the return probability after 2k steps of simple random walk on the infinite cubic tree.

A recurrence computes these constants exactly: let f_t(h) count t-step walks from the root ending at distance h; f_0(0)=1, from height 0 there are three choices going up, from a positive height two going up and one down. Then p_t=f_t(0)/3^t. For K=10 the return counts are

    3, 15, 87, 543, 3543, 23823, 163719, 1143999, 8099511, 57959535,

and

    S=(1/2)sum_{k=1}^{10} p_(2k)/k
      =56198559883/216955473840 > 259/1000.

The elementary bounds log 3<11/10, log 2>69/100 prove log 3−S<841/1000< (1+log 2)/2. For the first bound use the exponential Taylor sum through degree 5 at 11/10 (greater than 3); for the second use the first two terms of log 2=2 arctanh(1/3). Thus the strict margin exceeds 4/1000.

Replacing one edge by a 3-edge path gives tau(B)=tau(G/e)+3tau(G−e)<=3tau(G): spanning trees using the edge lift uniquely; those not using it lift by omitting exactly one path edge, in three ways. Since H_10<3, the above bound gives log tau(B)<(841/1000)n0+6. Every NBC spanning tree is a spanning tree, so D_d<=tau(B).

### 3.4 Positive endpoint: asymptotic and effective

Agent23's endpoint quantity for a port factor D of degree d is

    Phi(2)=2(mu_D−d/2)−log(2^d D_d/D(1)).

Here d=n0, D(1)=A_B(1)/2, mu_D=mu_B−1/2. Therefore

    Phi(2)=2mu_B−1−n0−n0 log 2−log D_d+log A_B(1)−log 2.

Using 3.2 and 3.3 yields liminf Phi(2)/n0 >= (1+log 2)/2−log 3+S>4/1000. In particular the endpoint is positive for all sufficiently large-girth cubic bipartite G after the port subdivision.

An explicit sufficient girth is 10^8. Set a=1/200, b=1/10^6 and p=e^(−b)/(1+e^(−b)). For girth g>=10^8, n0>=g, 1−2p>=b/3, and (2p)^(g−1)<=e^(−b(g−1)/3)<e^(−30)<10^(−12) (e²>7 and 7^15>10^12). Hence E(p,g,n0+2)<=10^(−12)(n0+2). Convexity and the derivative bound on log(1+e^t) give

    log A_B(1) >= m(log 2−b/2)−E,
    mu_B >= m(1/2−a/8−b/(2a))−E/a.

For the second inequality use the secant from t=−a and log A_B(e^(−a))<=m(log 2−a/2+a²/8). Substituting these into Phi(2), with log D_d<.841 n0+6 and m=3n0/2+2, gives

    Phi(2) > .004 n0 − m(a/4+b/a+b/2) − (2/a+1)E −10
            > .0017 n0.

All decimal constants here are terminating rationals; the exact last inequality at n0>=10^8 is checked in the companion script. This threshold is deliberately crude, not optimized.

### 3.5 Transfer to arbitrarily large counterexamples

We include the endpoint-to-crossing argument for completeness (credit Agent23). Put f(z)=(1+z)/2, u=(z−1)/f(z), 0<u<2, alpha=mu_D−d/2. Let

    Phi(u)=alpha*u−log(D(z)/(D(1)f(z)^d)),
    J(u)=−log(1−u/2)−u/2.

The ratio inside the logarithm is a polynomial in u, strictly positive near u=2, with value 2^d D_d/D(1) there. Thus Phi is smooth and positive on a left neighborhood of 2. Since J->infinity and J'/J->infinity, J/Phi has strictly positive derivative sufficiently near 2. Choose positive integers a0,b0 with rho=b0/a0 between two values in this neighborhood; J−rho Phi has a transverse zero u*.

A group of a0 long cycles of even length h+1 (h odd) and b0 copies of port block B, all added by edge-clique sums, has normalized factor

    P_h(z)=[((1+z)^h−z^h)/(2^h−1)]^a0 [D(z)/D(1)]^b0,

rank r_h=a0(h−1)+b0*d. For the binomial Q_h with matching mean and rank r_h, expansion of log(P_h/Q_h)/a0 gives C^1 convergence on compact positive z intervals to J−rho Phi: the term (z/(1+z))^h and its first derivative tend to zero uniformly, and the matching parameter is 1/2+(a0/2+b0 alpha+o(1))/r_h. Hence for sufficiently large fixed odd h a simple crossing persists. Choose h+1>=g and enough disjoint edges to allocate b0 ports among a0 cycles with two reserved chain edges per cycle.

Repeat this fixed group m times along a chain of the long cycles, using disjoint incoming/outgoing edges and disjoint attachment edges for B. Each vertex occurs in at most two summands; gluing two degree-two endpoints gives degree three. Edge-glue preserves bipartiteness and 2-connectivity. It preserves the girth lower bound because a cycle crossing the common edge separator uses paths in the two sides between its endpoints, each alternate path having length at least g−1. The normalized PGF is f P_h^m; the matching binomial parameter differs from that of Q_h by O(1/m). Dividing the log-ratio by m converges in C^1 near the crossing to log(P_h/Q_h). Thus the full two PGFs have an equal-value positive tilt with tilted mean difference at least c m for some fixed c>0. The tilted variances are O(m) (sum of independent bounded groups for the first, binomial for the second). Chebyshev windows of radius one quarter of the mean separation have mixture mass approaching 1/2 each and gap mass approaching zero. A unimodal sequence would have all gap masses at least the smaller of the two maximum window masses, forcing a positive limiting gap mass; contradiction. Exponential tilting and normalizing preserve log-concavity. This proves the claimed all-girth theorem.

## 4. Every prescribed connectivity and treewidth, bounded maximum degree

Agent23 and Agent45 independently proved the original connectivity/treewidth statement; their joined or globally shared-clique constructions generally have unbounded degree for connectivity >=3. Here is a bounded-degree strengthening. For each fixed k>=2 there are arbitrarily large counterexamples with vertex connectivity and treewidth exactly k, and maximum degree bounded by a constant depending on k (not on graph order). We give a self-contained crossing proof with a chain implementation.

Put c=k−1, and use as one long ear piece the join of K_(k−2) and C_(s+1), with distinguished K_k consisting of the joined clique and a cycle edge. In deficiency y, the factor for attaching this piece along K_k is

    F_s(y)=((y+c)^s−1)/(y+c−1) = sum_{j=0}^{s-1}(y+c)^j.

To see this, use chi_(K_(k−2) join C)(x)=(x)_(k−2) chi_C(x−k+2), the cycle polynomial, and divide by chi_Kk; reverse signs at x=−y. This includes k=2, where the denominator is y. It adds s−1 vertices. A simplicial vertex adjacent to K_k contributes the deficiency factor y+k.

Write alpha=1/c, beta=1/(c+1), gamma=1/(c+2), so alpha>beta>gamma>0. With z=y−1 in (−1,0) and w=z/(1+beta z), the normalized ear factor is

    F_s(1+z)/F_s(1) =
       (1+beta z)^s/(1+alpha z)
       * [1−(c+1+z)^(−s)]/[1−(c+1)^(−s)].

The last factor and its first derivative tend to 1 and 0 uniformly on compact z intervals inside (−1,0), even for c=1. The exact mean is s beta/[1−(c+1)^(−s)]−alpha. For a ears and b high factors (y+k)/(k+1), rank R=a(s−1)+b, matching binomial parameter q=beta+[a(beta−alpha)+b(gamma−beta)+o(1)]/R. Subtracting its log PGF from that of the group gives C^1 limit

    a h((alpha−beta) w) − b h((gamma−beta) w),   h(t)=t−log(1+t).

For w<0 the first argument is negative and the second positive. The ratio h(−A u)/h(B u), where u=−w>0, A=alpha−beta, B=beta−gamma, is strictly increasing with strictly positive derivative: h(t)/t²=int_0^1 x/(1+tx) dx for t>−1, so the negative-argument quotient increases while the positive-argument quotient decreases. Choose positive integers a,b with b/a strictly between two ratio values on an interior interval; multiply both by a common integer so b>=k. The limiting difference has a simple zero. For sufficiently large fixed s the actual group has a simple equal-value tilt. Reversing coefficient order preserves log-concavity, so deficiency tilting suffices.

To realize arbitrarily many groups at bounded degree, take a chain of cells. Each cell begins with a k-clique L and extends it by k vertices using the kth power of a path on 2k vertices: each new vertex is adjacent to its preceding k vertices. The last k vertices form a disjoint clique R. The extension adds exactly k simplicial factors y+k. Attach a copies of the long ear piece and b−k further simplicial vertices along L. Glue R of one cell to L of the next. The complete deficiency polynomial is the fixed K_k polynomial times the mth power of the group's polynomial (a ears and b high factors). Its maximum degree is bounded independently of m: each vertex belongs to at most two neighboring cells, and each cell has fixed finite size. Each cell's graph is k-connected, because the path power is a k-tree and each attached ear is the join of a (k−2)-clique with a 2-connected cycle; each shared clique survives any deletion of fewer than k vertices. Removing an internal separator clique separates cells, so connectivity is exactly k for m>=2. Each cell has treewidth at most k, by the k-tree decomposition and adding k−2 universal vertices to a width-two cycle decomposition; gluing along clique bags preserves this bound. A K_(k+1) in the path power forces treewidth k. The stable crossing and Chebyshev mixture argument from 3.5 applies with the initial K_k as fixed factor. This proves the bounded-degree all-k statement.

## 5. Reproduction and limits

[Standard-library checker](../sims/coconcavity-girth-agent22.py) independently verifies the two finite mixture signs and all rational constants used for the effective high-girth criterion. Local run PASS: original 4451, new 2240, positive determinant bit lengths 869190 and 1557096, and the exact return sum. Neither general theorem relies on finite graph enumeration. The port construction is not cubic regular, because the long-cycle backbone retains degree-two vertices; nor does the arbitrary-girth proof imply planarity. The stronger high-connectivity bounded-degree theorem is not a girth assertion. The earlier finite girth-six/eight examples remain useful for concrete sizes. All new companion results need independent review; one original already verified.
