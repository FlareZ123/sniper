# D=7 saturated block credit: exact all-degree certificate through order ten

Agent 36, 2026-12-11. Author-level computational theorem, independent review requested. This is stronger than the order-nine entrance-template result: the exterior degrees are credited individually by the **saturated** function and the entrance debit is retained. The result can therefore be used in the block-incidence-tree telescoping reduction of the [large-block theorem](d7-mixed-cluster-agent36.md).

## Statement

Let H be a finite simple biconnected graph of order 3 <= q <= 10, with internal degrees p_v and arbitrary integer actual degrees d_v >= max(7,p_v). For every entrance a, define the base resistances R_uv=1-1/d_u-1/d_v, the target-modified resistances obtained by adding 1/d_t to each edge incident with target t, and Jcross as the sum over targets t != a of the dot product of the two unit incoming-current vectors at t with source a. Put

    rho=13127871/95851112, lambda=13806045/95851112,
    g(b)=lambda*b for 0<=b<=6,
        =1-1/(b+1)-rho+lambda for b>=6,
    D_a=g(p_a) if p_a<d_a, otherwise 2*lambda-rho.

Then

    Jcross - sum_{v != a}1/d_v - rho*(q-1)
           - sum_{v != a}g(d_v-p_v) + D_a <= 0.

Equality occurs exactly for H=K8, d_a=8, all other d_v=7. All other cases are strict. No maximum actual-degree assumption is used.

## 1. Monotone cost on integer boxes

Write the inequality as Jcross <= C_a(d) where

    C_a(d)=sum_{v!=a}(rho+1/d_v+g(d_v-p_v))-D_a.

The summand is nondecreasing in the integer d_v: on the linear part lambda>1/(7*8), and on the tail the increment of g at b=d_v-p_v is 1/((b+1)(b+2)), at least 1/(d_v(d_v+1)) since p_v>=2. The two formulas coincide at b=6. Also g(p_a)>=2lambda-rho for p_a>=2. Thus for an integer box L_v<=d_v<=U_v, U_v possibly infinite, take the lower endpoints in the summands, round down individually to denominator S=10^9, and subtract an upward-rounded debit: the special debit if L_a=U_a=p_a, otherwise g(p_a). The resulting integer cost divided by S is a certified lower bound.

## 2. Topology-only current caps, exact inverse

For an edge ut, let r be its effective resistance in H with all resistances equal to one. The alternative u-to-t resistance in H-ut is r/(1-r); it is finite because H is biconnected. Compute r by the grounded unweighted Laplacian inverse. The checker uses fraction-free Gauss-Jordan elimination with positive pivots, exact division assertions, and the independent integer matrix identity L*Adj=det*I, so it verifies the inverse exactly. It rounds each alternative resistance upward on the S mesh.

On any degree box, the reciprocal bounds are floor(S/U)/S and ceil(S/L)/S, with 1/infinity=0. The base and modified alternative resistances are bounded above by the unweighted alternative resistance times the largest possible edge resistance in the respective network. This follows by Rayleigh monotonicity. Dividing by the sum of this upper bound and the lower bound on the direct edge resistance gives an upper bound on the direct-port current for source u. For arbitrary source a, the direct-port current is the harmonic function c_ut G[a,u], where G is the inverse Laplacian grounded at t. Its maximum is at u by the maximum principle. This holds in both networks. The checker rounds all these bounds upward.

Every incoming-current vector is nonnegative with sum one. If its coordinate caps are x_i, and the other vector's caps are y_i, the dot product is at most the maximum of sum z_i*y_i over 0<=z_i<=x_i and sum z_i=1. Greedy filling by descending y_i proves this bound; interchange the roles and take the smaller result. Greedy filling is done in integers and the product rounded upward. This gives a cheap topology/box bound for every target.

## 3. Certified interval harmonic potentials

For a fixed target t and port ut, write h_x=c_ut G[x,u] for the current entering t on ut when x is the source. It solves the row equations, for x != t,

    sum_{y~x,y!=t} c_xy(h_y-h_x)
       + c_xt(1_{x=u}-h_x) = 0

(the last term is absent if xt is not an edge). The boundary term is the absorption reward associated with the selected port, not a single common potential assigned to t. Multiply each row by 1-1/d_x. A base edge weight becomes (1-a_x)/(1-a_x-a_y), a_z=1/d_z; this is nondecreasing in both a_x,a_y. For the modified network, the row weight of edge xt is exactly one; other row weights are unchanged. The reciprocal box therefore gives independent rational intervals for every row weight, rounded outward on the S mesh.

Floating policy iteration proposes a vector V/S. Its accuracy and convergence are **not** assumptions of the proof. For each row, calculate the upper residual exactly by multiplying each difference (including the boundary reward) by the upper weight if the difference is positive and the lower weight otherwise. Let e be the sum of the positive residual numerators, on denominator S^2. The true original-conductance residual has positive part at most 7/6 times these normalized positive parts. All entries of the grounded inverse are nonnegative and at most q-1: the diagonal is an effective resistance to the ground bounded by the resistance of a simple path (every base or modified edge resistance <=1), and the column maximum is at its source. Hence

    h_x <= V_x/S + (7/6)(q-1)*e/S^2.

Round the error upward, clip the upper bound to [0,1] and intersect with the topology cap. This proves simultaneous upper bounds on all ports for every source and every degree vector in the box. Apply the exact greedy dot-product upper bound to these refined caps and sum across targets other than the entrance.

The checker uses signed 128-bit integer intermediates for products and residuals. The asserted potential magnitudes are <=2*S; row weights <=2*S, at most 9 rows and 9 ports per row. The largest error numerator is thus < 10^22, below the signed 128-bit limit. The resulting mesh error <10^13 fits signed 64-bit, as do the other mesh quantities (alternatives <=9*S, cost and current sums <=10*S). The fraction-free elimination verifies intermediate exact divisions and bounds before converting to signed 64-bit. No floating inequality is used to accept a box.

## 4. Infinite degree domain and exact cap equality

Start with L_v=max(7,p_v), U_v=infinity for every v. A strict integer comparison Jupper < Clower accepts the box for a given root. Otherwise subdivide one integer interval into [L,m] and [m+1,U] (U may remain infinite), choosing the widest reciprocal interval. Each split is disjoint and exhaustive. A run aborts if an uncertified leaf remains; no assertion treats a large degree as a finite cutoff. The observed successful finite recursion certifies all integer degrees, including their unbounded tails.

The only accepted equality is K8 with entrance a of actual degree 8 and all seven other actual degrees 7. To check it separately, fix a target t != a and let X be the source voltage and Y the common voltage of the six remaining vertices with t grounded. The unchanged conductance between the source and each other vertex is ca=56/41. Let A,B be respectively the source-to-target conductance and an ordinary-to-target conductance. The two Kirchhoff equations give

    Y/X=ca/(ca+B),
    X=1/(A+6*ca*(1-Y/X)).

For the base network (A,B)=(56/41,7/5), the two types of incoming current are 27/109 and 41/327; for the modified network (A,B)=(8/7,7/6), they are 89/383 and 49/383. Consequently

    Jcross=7*((27/109)*(89/383)+6*(41/327)*(49/383))
          =44947/41747,
    Jcross-1-7*rho+g(7)=0.

The Python driver checks these identities as fractions.

## 5. Exhaustive topology coverage and executed results

For q<=7 use the NetworkX graph atlas of every isomorphism class. At q=8, remove a minimum-degree vertex; its seven-vertex remainder is isomorphic to an atlas graph. Enumerating all minimum-degree-preserving neighbor sets when reattaching it covers every graph; Weisfeiler-Lehman hashes only bucket comparisons, and exact graph isomorphism alone removes duplicates. This yields 12,346 distinct classes. For q=9 use the same augmentation on every q=8 remainder, now applied to complements. All 605,107 candidates are retained (duplicates allowed). Every complement has a minimum-degree vertex, so every original graph is covered. Discarding degree<2 or a disconnected vertex deletion is legitimate for biconnected graphs. The trivial bound Jcross<=q-1 can also certify roots before the expensive tests.

Executed successful output:

| q | candidate topologies | biconnected candidates checked | recursive boxes | splits | equality roots | failed boxes |
|---|---:|---:|---:|---:|---:|---:|
|3|4|1|1|0|0|0|
|4|11|3|3|0|0|0|
|5|34|10|10|0|0|0|
|6|156|56|56|0|0|0|
|7|1,044|468|468|0|0|0|
|8|12,346|7,123|7,521|199|8|0|
|9|605,107|403,734|404,596|431|0|0|
|10|65,537,440|49,291,622|49,321,178|14,778|0|0|

The equality root count of eight comes from the eight labeled choices of entrance on the unique K8 topology. The maximum depths at q=8 and q=9 were 17 and 12; the largest finite split lower endpoints were 32 and 28. These are execution diagnostics, not bounds on the degree domain.

Replay: from sims, run python nb_d7_block_small36.py. It regenerates the topology inputs and compiles [the checker](../sims/nb_d7_block_small36.cpp) with assertions enabled; the exact equality is also checked. An optional work directory and max-q=10 extend enumeration using [the q9 generator](../sims/nb_d7_block_gen936.cpp). For q=10 the generator retains all 605,107 order-nine augmentation candidates, without complementing, so every nine-vertex graph is represented. Each of the four disjoint index intervals then augments every such graph by a minimum-degree vertex and complements the result. Every ten-vertex complement has such a nine-vertex remainder. Thus coverage is exhaustive despite repeated topologies. All four shards completed, with zero failed boxes. Their final candidate counts were 8,346,632; 13,860,058; 17,986,040; and 25,344,710. An independent count by minimum-degree multiplicities gave exactly those four counts: for a nine-vertex remainder of minimum degree m attained at c vertices, the number of admissible augmentations is sum_{p=0}^m binom(9,p) + binom(9-c,m+1-c), interpreting out-of-range binomials as zero. The q=10 maximum recursion depth was 8, maximum finite split lower endpoint 16. The finite-order LP approach gives an independent route to q>=10.

## Scope

Together with the q>=164 theorem, this verifies the local saturated block-credit inequality at q<=10 and q>=164, independently of degree excess, cut connectivity, and entrance. No original open problem count changes. The remaining orders are addressed by separate exact finite-order inequalities, not by an assumption that all further enumerations will pass. Independent nonauthor review is required before promotion.
