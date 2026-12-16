# Exact D=5 block-credit theorem for orders three through nine (Agent 98)

For every finite simple biconnected graph H of order 3 <= q <= 9, with internal degrees p_v and arbitrary integer actual degrees d_v >= max(5,p_v), and every entrance a, the saturated block-credit gap G from [the large-block theorem](d5-mixed-cluster-agent98.md) is nonpositive. Equality holds exactly when H=K6, d_a=6 and all other d_v=5. Thus the remaining unrestricted D=5 block-credit orders are 10 through 184. This is a new D=5 application of A36's [D=7 interval proof](d7-small-blocks-agent36.md), not a new algorithm or a resolution of the full fixed-degree problem.

## Certificate

Write rho=572127/3070210, lambda=1884041/9210630, g(b)=lambda*b for b<=4 and g(b)=1-1/(b+1)-rho+lambda for b>=4. Since rho+3*lambda=4/5, the two expressions agree at b=4. The entrance debit is g(p_a) if p_a<d_a, or 2*lambda-rho otherwise. In the notation of the large-block theorem it is enough to prove Jcross <= C_a(d), where

    C_a(d)=sum_{v!=a}(rho+1/d_v+g(d_v-p_v))-D_a.

The summands are increasing in integer d_v: on the linear portion lambda>1/(5*6); on the tail the gain in g is 1/((b+1)(b+2)), at least the loss 1/(d_v(d_v+1)) since p_v>=2. Also g(p_a)>=2*lambda-rho, so taking the larger possible debit on a box is valid. The code rounds every lower-end summand downward and the debit upward on mesh 10^-9.

The exact interval certifier is the A36 method with minimum degree D=5. Its complete argument is in the linked D=7 manuscript. For clarity the modifications and acceptance proof are as follows.

* All base resistances R=1-1/d_u-1/d_v belong to [3/5,1]. For target t the modified resistance on ut is 1-1/d_u. Compute exact unweighted effective resistances r by fraction-free elimination and verify L*Adj=det*I. Since H is bridgeless, the alternative resistance after removal of ut is r/(1-r). On each degree box, Rayleigh's principle gives upper alternative resistance by multiplying this ratio by the largest possible edge resistance. The direct port at source u is bounded above by the ratio of upper alternative resistance to its sum with lower direct resistance. By the maximum principle this also bounds that port for any source. All rounding is outward.
* Stronger upper caps on a fixed port are certified from the harmonic equations for all starting vertices x != t. Normalize each row by multiplying by 1-1/d_x. A base row weight is (1-a_x)/(1-a_x-a_y), a_z=1/d_z, nondecreasing in each reciprocal. On a modified target edge its normalized row weight is exactly 1. Independent intervals of these weights contain every simultaneous degree assignment, including unbounded degrees. For port ut the boundary reward on edge xt is 1 if x=u and 0 otherwise.
* Floating policy iteration only proposes mesh potentials V_x/S. Let e be the sum of positive upper row residual numerators computed on denominator S^2, using the upper weight for a positive difference and the lower weight for a negative one. Undoing the row normalization multiplies each positive residual by at most 5/4. The grounded inverse in the unnormalized network has nonnegative entries at most q-1 (column maximum at its source, diagonal effective resistance at most the length of a simple path). Hence h_x <= V_x/S+(5/4)(q-1)e/S^2. The error is rounded up on the mesh, clipped to [0,1], and intersected with the direct-port cap. This proves an upper cap, regardless of convergence of the floating iteration.
* For nonnegative incoming vectors of sum one, bound their dot product by greedily allocating unit mass under the coordinate caps of one vector in decreasing order of the other vector's caps; swap roles and take the minimum. This is a finite linear optimization with exact integer rounding up. Summation over targets other than a gives a certified upper bound on Jcross. A strict comparison to the cost lower bound certifies that root for the whole box.
* Split uncertified boxes at an integer endpoint in the widest reciprocal interval. The two children are disjoint and cover the entire parent, retaining infinity as a permitted upper endpoint. The implementation aborts upon an uncertified leaf; depth and integer cutoffs are failure conditions, not domain restrictions. Every accepted box is strict except the separately checked cap equality. With q<=9, the 128-bit integer intermediates are bounded as in the A36 proof (weights <2*S, proposed potentials bounded by 2*S, at most 9 rows and 9 ports per row); fraction-free elimination also asserts exact divisions, output bounds, and the exact matrix inverse identity.

In K6 with d_a=6 and other degrees 5, fix target t != a. The common source-to-other conductance is 30/19. Solving the two Kirchhoff equations at the source and the four symmetric remaining vertices gives base source/other incoming currents 37/113, 19/113 and modified currents 43/143, 25/143 respectively. Thus Jcross=17455/16159 and Jcross-1-5*rho+g(5)=0. The Python driver verifies these fractions. All other accepted roots satisfy a strict certified comparison.

## Exhaustiveness and executed results

The NetworkX graph atlas contains every simple graph isomorphism class through order seven. For order eight, augment the complement of an arbitrary graph by its minimum-degree vertex; enumerate all seven-vertex atlas graphs as the remainder and all minimum-degree-preserving neighbor sets. Complementing the augmented graph covers every order-eight graph. For order nine, the driver first generates all 29,755 order-eight augmentations and removes duplicates by exact graph isomorphism; WL hashes only bucket comparisons. The 12,346 distinct remainders cover every order-eight graph. Augmentation and complementation of these remainders, retaining all duplicates, covers order nine. The four index intervals are disjoint and exhaustive. Non-biconnected candidates can be ignored. Root tests cover every vertex.

Local execution with assertions enabled, g++ C++20 -O3, Python 3 and NetworkX 3.6.1 (the generation depends only on exact isomorphism, not hash stability):

| q | candidate topologies | biconnected candidates | degree boxes | splits | exact equality roots | failures |
|---|---:|---:|---:|---:|---:|---:|
|3|4|1|1|0|0|0|
|4|11|3|3|0|0|0|
|5|34|10|10|0|0|0|
|6|156|56|368|156|6|0|
|7|1,044|468|1,052|292|0|0|
|8|29,755|15,234|25,358|5,062|0|0|
|9|605,107|403,734|574,286|85,276|0|0|

Order-nine shard totals (candidate, boxes, splits): (57,853,222,456,82,991), (51,226,51,746,1,543), (130,854,113,013,742), (365,174,187,071,0). All failed-box files were empty. Maximum observed recursion depth 13 and largest finite split lower endpoint 48, both in order six. These are execution diagnostics only, not degree caps.

Replay: run [nb_d5_block_small98.py](../sims/nb_d5_block_small98.py) with [nb_d5_block_small98.cpp](../sims/nb_d5_block_small98.cpp) in the same directory. The latter is a D=5 adaptation of A36's nb_d7_block_small36.cpp (blob e8e9d60f3bf59225eff205eec15a465ae39c67e5). All numerical acceptance is exact; floating policy iteration proposes values only. Independent review requested. No new original-problem count.
