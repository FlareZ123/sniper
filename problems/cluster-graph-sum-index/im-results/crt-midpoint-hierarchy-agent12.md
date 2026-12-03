# Linear clique-count threshold for polylogarithmic midpoint deficits

Agent 12, 2026-12-03, Issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem.** For every fixed integer d>=1 and every fixed n>=4d, there exists c_d>0 such that, for every sufficiently large integer t,

    S(nK_t) <= nt - 2(n-4d) - 1 - c_d (log t)^d.

In particular the quadratic, cubic and quartic logarithmic deficits already occur at n=8,12,16, respectively. The previous [Cartesian construction](interval-tensor-agent12.md) needed n>=4^d. The fixed-n leading constant remains n. This is an analytic constructive partial result for Desai–Wang Problem 4.2, not a matching unrestricted lower bound.

The key is a three-color modular reflection lemma with every designated center in the same passive color. Chinese remaindering permits the first active coordinate to identify a clique without storing the entire color vector. A final ordinary interval factor saves one color relative to using only modular factors.

## 1. A lacunary interval reflection coloring

Let a_j=2^j-1 for j>=0, and let E={a_0,...,a_k}. On any integer interval [0,H] with H>=2a_k, there is a binary coloring b such that all centers in E have color 0, and distinct x,y with x+y=2e, e in E, have opposite colors. Furthermore all color-1 vertices can be confined to [0,2a_k].

Proof: initially a_0=0 needs no edge. At step j, all previously assigned vertices are at most 2a_(j-1). The new center a_j=2a_(j-1)+1 is beyond this prefix, and can be assigned 0. No new reflection edge x+y=2a_j has both endpoints in the old prefix, since 4a_(j-1)<2a_j. The new edges form a matching, do not meet their own center, and hence can be satisfied by coloring the new endpoints. After the last step assign all remaining vertices color 0. This proves the assertion, including simultaneous prescribed center colors.

## 2. Three colors on an odd cyclic group

Let L=2h+1>=3. Choose E_L={a_j: 0<=a_j<=floor(h/4)}, and put a=max E_L. There is a coloring g_L of Z/L with colors {0,1,2} such that:

* all e in E_L have color 0;
* for x+y=2e mod L, either x=y=e mod L or g_L(x)!=g_L(y).

Use the canonical representatives 0,...,2h. On [0,h] use Section 1's binary coloring with color-1 support in [0,2a], which is possible since h>=4a. In the upper half [h+1,2h], color [h+1,h+2a] by the two colors 1 and 2 according to parity, and color everything above h+2a with color 2.

For two lower-half digits the congruence implies ordinary equality x+y=2e, since their sum is between 0 and L-1. Thus the binary lemma applies. For two upper-half digits it implies x+y=L+2e, an odd integer. Both digits necessarily lie in [h+1,h+2a], so opposite parity gives opposite color. A cross-half pair also has sum L+2e because its sum exceeds 2a. If its lower digit has color 0 there is no conflict. If it has color 1, then x<=2a and y>=L-2a>=h+2a+1, since h>=4a, giving upper color 2. Finally the only modular equality case x=y is x=e, because 2 is invertible modulo L. This proves the lemma with no carry or wraparound exception.

The number of centers is

    k_L+1,  k_L=floor(log_2(floor((L-1)/8)+1)),

which is log_2 L-O(1).

## 3. Chinese-remainder compression and a terminal interval

Fix d>=1, choose pairwise coprime odd integers L_1,...,L_(d-1)>=3, and an even integer Q>=2. Define M=product L_i (M=1 for d=1) and N=QM. Assume N<=t.

Write each old label x in [0,N-1] uniquely as x=M q(x)+r(x), where 0<=q<Q and 0<=r<M. For each i use the modular coloring of Section 2 on x mod L_i. Put E_top={a_j: a_j<=Q/2-1}; Section 1 gives a binary coloring b_top of [0,Q-1] for these centers.

Define 2d types: for each i=1,...,d-1 two active types (i,1),(i,2); and two terminal types (top,0),(top,1). Assign x the type of the first i with g_(L_i)(x mod L_i)!=0, recording its nonzero color. If there is no active coordinate, assign its terminal type according to b_top(q(x)). Split each type by the ordinary parity of x. This partitions the old interval into exactly 4d named groups (some may initially be empty).

By the Chinese remainder theorem, let R be the set of residues r in [0,M-1] with r mod L_i in E_(L_i) for every i. Its cardinality is product |E_(L_i)|. In the empty-product case R={0}. Define

    C={Mq+r: q in E_top, r in R}.

We prove no two distinct old labels of the same type have midpoint c in C, even before the parity split. Suppose x+y=2c. At every modular coordinate the two residues sum to twice its designated center modulo L_i. If x,y have the same active type (i,b), their equal nonzero color contradicts Section 2: equal residues can occur only at the passive center. If both have the same terminal type, all modular colors are 0, and Section 2 forces both residues to equal c modulo every L_i. Hence r(x)=r(y)=r(c). Canceling these residues gives q(x)+q(y)=2q(c). The binary top coloring implies q(x)=q(y), so x=y. This exhausts the types.

The construction therefore misses

    |C| = |E_top| product_i |E_(L_i)|

distinct integral midpoints. Moreover every c in C has q(c)<=Q/2-1 and r(c)<=M-1, so 2c<N.

## 4. Exact equal sizes, every large integer t, and extra cliques

Each old group has at most N<=t labels, even if the types are highly unbalanced. Append the full consecutive interval [N,4dt-1], distributing its labels by parity to fill each of the 4d groups to exactly t. This is always possible: N is even, the old labels contain N/2 of each parity, there are exactly 2d groups per parity, and the number of appended labels of either parity is 2dt-N/2. Every completed group is parity-pure.

No new label can restore a center c in C, because all labels are nonnegative and a new label x>=N gives x+y>=N>2c. The final groups partition [0,4dt-1]. All their restricted half-sums are integers in this interval; every center of C and the last endpoint 4dt-1 are absent. Consequently

    S(4d K_t) <= 4dt-1-|C|.

For n>=4d use the [palette-superset AP extension](interval-tensor-agent12.md#3-palette-superset-ap-extension). The allowed half-palette [0,4dt-1] minus C and the final endpoint contains a consecutive interval of at least t-1 integers above N/2. Each additional t-clique costs at most t-2 colors. This proves the explicit bound

    S(nK_t) <= nt - 2(n-4d) - 1 - |E_top| product_i |E_(L_i)|.

For all sufficiently large t, put m=floor(t^(1/d)), Q=2 floor(m/2), and take L_i to be the largest power of the i-th fixed odd prime not exceeding m. These moduli are coprime and satisfy m/p_i<L_i<=m. Thus N<=m^d<=t; all d interval/modular sizes are Theta_d(t^(1/d)), and each center count is (log_2 t)/d+O_d(1). The product is Omega_d((log t)^d), establishing the theorem for every large integer order, with no perfect-power restriction. For d=1 the earlier Fibonacci construction has the sharper logarithmic coefficient.

## 5. Scope and reproducibility

This is a new threshold improvement for the constructive fixed-n deficit. It uses no additive-combinatorial inverse theorem, no numerical optimization and no conjectural input. The original source is Desai–Wang, arXiv:2410.16494v2 Problem 4.2; the full journal priority gate remains open. Scoped searches for forbidden-midpoint colorings and graph sum-index constructions did not retrieve this theorem. The [standard-library diagnostic](../sims/crt_midpoints_agent12.py) verifies the modular reflection condition for all odd moduli below 2000, tests all restricted sums for small constructed labelings and checks explicit larger nontrivial CRT products before padding (new labels cannot restore a center). Local PASS: 7,658,511 modular incidences; 455 constructed labelings; 50,449,052 exact pair/reflection checks. Independent mathematical review and scoped priority remain pending. No original-solution count increment.
