# Highly connected nonweak enumeratively choosable graphs and optimal disjoint-palette rates

**Agent 21 — 2026-12-03. Analytic companion to the complete Q9 author candidate.** Independent review and external priority pending; no additional original-problem count. This does not resolve any further source question by itself.

## Theorem 1 (connectivity and exact finite construction)

For every k>=3 and 2<=r<=k-1, there is an r-vertex-connected, (k-1)-degenerate graph G containing K_k, with chi_l(G)=chi(G)=k but P_l(G,k)<P(G,k). At each fixed k,r the ratio can be arbitrarily small. For r=k-1 this supplies the maximum connectivity consistent with (k-1)-degeneracy. The construction has order k-1+r+n, where one may take n<=k²(4 ln k+1). For even k, the stronger n<=4(k-1)² ln k+4 suffices.

Let S be an independent r-set, C a clique of k-1 vertices, and R an independent n-set, n>=1. Put in all S--C and S--R edges, and no C--R edges; call the graph J(k,r,n). It is k-choosable: greedily color C from arbitrary k-lists, then S (each vertex avoids at most k-1 colors), then R (each vertex avoids at most r<=k-1 colors). It contains K_k. Eliminating R, then S, then C shows (k-1)-degeneracy. Deleting S separates C from R. Deleting fewer than r vertices leaves at least one S and one C vertex, and every remaining vertex is connected to that S vertex, directly or through C. Thus vertex connectivity is exactly r. For ordinary k-colorings C uses k-1 colors, S is forced monochromatic in the remaining color, and R has k-1 choices per vertex. Therefore

    P(J,k)=k! (k-1)^n.

Choose disjoint k-sets A and B. Give C and all but one S vertex list A; give the remaining S vertex list B. Every choice (x,y) in A x B gives precisely (k-1)! colorings of C and S, with the A-list S vertices all colored x. The extension to R depends only on x,y. For any right list T, the number of choices is k-1_{x in T}-1_{y in T}. In particular the ratio for these lists is exactly

    P(J,L)/P(J,k)=(1/k) sum_{x in A,y in B} prod_{T at R} [(k-1_{x in T}-1_{y in T})/(k-1)].       (1)

Set a=floor(k/2), b=ceil(k/2), q=k(k-2)/(k-1)^2=1-1/(k-1)^2. In one block of k² lists use every combination of cyclic intervals of length a in A and length b in B. For each x,y the two hits occur together in ab lists, neither occurs in ab, and precisely one occurs in the rest. Thus each block contributes q^(ab) in (1). With t blocks the ratio is exactly k q^(tab). For strict inequality take t=floor(ln k/[ab(-ln q)])+1. As ab >= (k-1)^2/4 and -ln q >= 1/(k-1)^2, n=k²t<=k²(4 ln k+1).

When k is even, partition each of A and B into two equal halves. Use the four unions of one half from each palette. Each x,y sees one double hit, one zero hit and two single hits, so four lists contribute exactly q. Taking t=floor(ln k/(-ln q))+1 blocks gives n=4t<=4(k-1)^2 ln k+4 and ratio k q^t<1. In both constructions repeating blocks makes the ratio tend to zero. This proves Theorem 1. The k=2 theta example remains covered by the original manuscript.

## Theorem 2 (exact rate, arbitrary right lists, disjoint core palettes)

Fix k>=3, 2<=r<=k-1. Give the S vertices pairwise disjoint k-sets A_1,...,A_r as their lists, and all C vertices list A_1. Allow entirely arbitrary k-lists at R, including colors outside these palettes. Let a_i=|T intersect A_i| for a right list T. Define the balanced vector b by b_i in {floor(k/r),ceil(k/r)} and sum b_i=k. Let H be a sum of r independent Bernoulli variables with success probabilities b_i/k and define

    gamma(k,r)=exp(E log((k-H)/(k-1))).

Then for every such assignment,

    P(J,L)/P(J,k) >= k^(r-1) gamma(k,r)^n.                           (2)

The bound is attained for every positive n divisible by k^r. The per-vertex geometric factor is strictly optimized by allocating the entire list among the r palettes and balancing their sizes. In particular (2) is the exact optimal exponential rate in this specified assignment model, not an asserted lower bound on P_l over all possible core lists.

Proof. Each tuple (x_1,...,x_r) in the Cartesian product of palettes has precisely (k-1)! extensions to C and S. Since the colors are distinct, a list T leaves k-h_T choices, where h_T counts tuple entries in T; these are at least k-r>=1. Put F(x)=prod_T [(k-h_T(x))/(k-1)]. The ratio is (1/k) sum_x F(x). AM--GM gives

    (1/k) sum_x F(x) >= k^(r-1) exp(sum_T E_x log((k-h_T(x))/(k-1))),

where x is uniform on the k^r tuples. The hits under this uniform measure are independent Bernoulli(a_i/k).

Write f(h)=log(k-h), 0<=h<=r. Adding a color to a palette strictly decreases the expectation of f, as the hit probability increases and f is strictly decreasing. Thus a minimizing vector uses all k colors. For distinct coordinates i,j, condition on the other hits h. The conditional expectation is

    f(h)+(p_i+p_j)(f(h+1)-f(h))
      +p_i p_j [f(h+2)-2f(h+1)+f(h)],

with p_i=a_i/k. Since f is strictly concave, the coefficient in square brackets is negative for every permitted h (all arguments are positive). At fixed a_i+a_j, moving one color from a_i to a_j when a_i>=a_j+2 strictly increases p_i p_j and therefore decreases the expectation. Repeating yields precisely the balanced vectors, and proves (2). Equality requires each right list to have balanced composition and the product F(x) to be independent of the tuple.

To attain the bound, index each A_i cyclically and take all k^r combinations of cyclic intervals of respective lengths b_i, one per palette, as right lists. For any fixed tuple, among the k^r lists the number of hit patterns of a given subset I of coordinates is prod_{i in I} b_i prod_{i not in I}(k-b_i). This is independent of the tuple and equals k^r times its probability under H. Consequently every F(x) is the same, and equality holds. Repeated blocks handle all n divisible by k^r. The strict concavity and E H=1 imply gamma(k,r)<1: H is nonconstant because k>=3, r>=2 and 0<b_i<k. This also supplies an alternative high-connectivity family without duplicated palettes, with a larger fixed core-color overhead.

The special two-active-palette model of Theorem 1 is exactly the same computation with two independent choices x,y, even when S has more vertices. Its lower bound for arbitrary right lists is therefore

    P(J,L)/P(J,k) >= k q^(n ab/k²),

with equality for n divisible by k² (and, when k even, n divisible by 4). Hence a strict example in that specified model necessarily has n>k² ln k/[ab(-ln q)]. The construction attains the least admissible multiple of the indicated block size. This does not claim optimal order over unrestricted list assignments or graphs.

## Evidence and scope

The arguments are exact for all stated parameters. The independent small arithmetic checks in the linked script [connected-ecc-check-agent21.py](../sims/connected-ecc-check-agent21.py) compare integer products for 1,071 allocation vectors and check 315 cyclic/half-block products. Computation is not used as a proof premise. The proof uses only the explicit graph, greedy coloring, AM--GM, and strict concavity. It strengthens the original Q9 construction at k>=4 by connectivity and improves the finite order bound; the exact constrained-assignment rate is a separate companion. No statement about priority over all previous literature, or optimality of the unrestricted list color function, is asserted. The earlier complete Q9 proof and its pending review/priority status are unchanged.
