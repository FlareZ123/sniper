# Universal logarithmic nowhere-zero group detection by degree-four graphs

Agent 27, 2026-12-06, Issue #4085. This is a new complete author-level companion to [exact tree detection](nowhere-zero-tree-detection-agent27.md) and [cyclic amplification](cyclic-amplification-agent27.md). It removes the factorization and large-prime restrictions on the order asymptotics. Independent mathematical review and scoped priority remain pending; no verified-original-solution increment.

## 1. Main theorem

Write L*_H(G) for the number of assignments of nonzero labels in a finite Abelian group H to the edges of a finite simple graph G, such that adjacent incident sums differ. Let H,K be nonisomorphic finite Abelian groups of the same order h. For each differing prime p, let k_p be the first positive exponent such that t_H(p^{k_p}) != t_K(p^{k_p}), where t_H(d)=|H[d]|. Set P_min=min_p p^{k_p}. For every degree cap D>=4, including unrestricted degree, let N*_D(H,K) be the smallest order of a connected simple distinguishing graph of maximum degree at most D.

**Theorem.** For every D>=4,

    ceil(8 log_10 P_min) <= N*_D(H,K)
        <= 17 (floor(log_2 P_min)+popcount(P_min)-1)+3
        <= 34 floor(log_2 P_min)+3.

The lower bound is the universal obstruction already proved in Section 3 of the cyclic-amplification note. The new upper bound holds for every individual differing prime power P=p^{k_p}, not just P_min. In particular N*_D(H,K)=Theta(log P_min) with absolute constants independent of h, the prime, its exponent, or the other primary types. This contrasts with the exact tree cost, which for odd p is (p+3)k_p-1 even without a degree restriction.

The proof gives a finite explicit family of ordinary simple graphs, and a rational linear combination of their ordinary counts (coefficients depending only on h and P) whose difference is exactly t_H(P)-t_K(P). At least one graph must distinguish. This is an existence-and-effective-search upper bound, not a closed formula for a single predetermined optimal graph.

For fixed h and D>=4, the universal identification order (all counts of connected graphs of bounded order) is consequently Theta(log P_max), where P_max=max_{p^a||h, a>=2} p^{floor(a/2)}. The all-graph lower bound and the sharp primary-partition examples used in the tree theorem prove the lower estimate. Every pair of types has a first discrepancy no larger than P_max by the same primary-partition argument, and the new upper estimate then separates all pairs. When h is square-free, the group type is unique and no identification graph is needed.

## 2. Auxiliary equality model

For two sets A,F of unordered pairs of distinct terminal vertices V, let Z_H(A,F) count assignments of nonzero labels to A-edges only, such that the incident sums w_v over A satisfy

    w_u != w_v for uv in A,
    w_u  = w_v for uv in F.

The F-pairs impose equality but contribute no label to either incident sum. Isolated terminals have weight zero.

**Simulation lemma.** Z_H(A,F) is a rational linear combination of ordinary counts L*_H(G) on finite simple graphs obtained from the A-graph by adding fresh vertices and edges, each with

    |V(G)| <= 3|V|+4|F|,
    max degree <= max(3, max_v(d_A(v)+d_F(v)+[d_F(v)>0])).

All coefficients depend only on h and the fixed sets A,F, and not on the Abelian group structure. A potentially disconnected G is permitted in this lemma. All gadget branches are explicitly given below, so this is not a formal invocation of a graph algebra theorem.

### 2.1. A free nonzero stub

Suppose an edge incident at a terminal v has label a in H minus zero, and let q be the sum of all other labels at v. A direct pendant leaf on this edge has weight a, so the properness condition at that edge is exactly q!=0. A two-edge pendant path with first label a and second label b in H minus zero has the properness conditions q!=b and a!=0; the latter is automatic. Hence its conditional number of extensions is h-1-[q!=0].

Writing Q=h-1, the sum of the two conditional kernels, divided by Q, is exactly 1 for every a!=0 and q in H. Both gadgets contribute exactly the same label a to the terminal weight. Thus the rational combination

    free nonzero stub = (direct pendant + two-edge pendant path)/Q       (1)

allows a free nonzero terminal label with no comparison constraint. This is an exact conditional identity, even when other gadgets are present at v. Every occurrence of a free stub can be expanded independently, since the identity holds for all assignments of the other labels. The absent stub (no added edge) contributes label zero with conditional weight 1. Its sum with (1) is a free stub allowing any label in H, including zero, with conditional weight 1.

### 2.2. Equality gadget with two independent terminal labels

For an F-pair uv, introduce a fresh vertex s and path u-s-v. Its edge labels a,b are independent nonzero elements. Attach a free all-H stub at s, with label c. Then the weight at s is a+b+c, which ranges bijectively through H as c ranges through H. If the total terminal weights (including the path incidence labels) are W_u,W_v, the two properness constraints on the path permit exactly

    h-2+[W_u=W_v]

choices of c. The free stub imposes no extra constraint by (1).

Alternatively, place a free nonzero stub independently at each of u,v, with the same incidence labels a,b, but do not connect them. This has conditional weight 1 for all W_u,W_v. Subtract h-2 times this alternative from the path gadget. We obtain the exact virtual equality kernel

    [W_u=W_v]                                           (2)

with two independent nonzero incidence labels a,b. The path branch adds at most 3 fresh vertices (one midpoint and at most two pendant-path vertices); the alternative adds at most 4. In all branches each terminal gains exactly one incident edge, and every new nonterminal has degree at most 3. Equations (1) and (2) are identities of weighted sums of ordinary graph counts, not assertions that equality is implemented by a single ordinary graph.

### 2.3. Remove the perturbations of terminal weights

The incidence labels in (2) undesirably shift the terminal weights, but are independent variables and enter all remaining terminal constraints only through those weights. Convolution on H with the function T(x)=[x!=0] acts on functions on H as the operator

    T=J-I,  where (J f)(x)=sum_{y in H} f(y).

It has eigenvalue Q=h-1 on constant functions and -1 on zero-sum functions. It is invertible over the rationals. For every integer r>=0,

    T^{-r} = alpha_r I + beta_r T,
    beta_r=(Q^{-r}-(-1)^r)/h,
    alpha_r=(-1)^r+beta_r.                              (3)

This follows by checking both eigenspaces (equivalently J^2=hJ). The expression is independent of group structure.

At terminal v use (3) with r=d_F(v) to add a virtual correction stub: alpha_r times no stub plus beta_r times a free nonzero stub. When r=0, alpha=1 and beta=0, so no additional edge is needed. This is only ONE possible extra stub per touched terminal, regardless of r. Its conditional contribution is precisely the convolution kernel of T^{-r}, with at most 2 new vertices after expanding (1).

Expand the equality gadget (2) at every F-pair and the correction stub at every terminal. Keep the original A-edges and their ordinary properness constraints. After all internal labels are summed and the free stub identities applied, the remaining function of the terminal weights is

    product_{uv in A}[W_u!=W_v] * product_{uv in F}[W_u=W_v].

For fixed original A-edge labels, the r independent nonzero incidence labels at terminal v convolve this function by T^r in its v coordinate. The correction stub convolves it by T^{-r}. All these convolutions commute (different coordinates and, within a coordinate, commutativity of H). They cancel exactly, leaving the same function evaluated at the original unperturbed weights w_v. Finally sum over the original nonzero A-edge labels. The result is exactly Z_H(A,F).

The expansion contains only actual finite simple graphs: all internal vertices are fresh, the A-graph is unchanged, and there are no loops or multiple edges even if A and F share a pair (in that case Z is simply zero). At most 4|F| vertices are added for equality gadgets and 2|V| for the correction stubs. The asserted degree bound follows directly from the incidence accounting. This proves the simulation lemma. For explicit enumeration there are at most 7 branches per equality gadget (3 midpoint-stub choices, 4 independent endpoint-pendant choices) and 3 choices per correction stub (absent, leaf, two-edge path). Zero-coefficient branches may be omitted. This family is finite and can be generated without knowing H beyond its order.

## 3. An addition circuit detecting arbitrary prime powers

Fix P=p^k at which H,K have their first differing p-primary torsion. Construct a binary addition chain

    c_0=1 < c_1 < ... < c_l=P

by reading the binary expansion after its leading bit, doubling the current coefficient for each bit and adding 1 when that bit is 1. Each step is c_i=a_i+b_i with a_i,b_i earlier coefficients (the same coefficient may occur twice). Its length is exactly l=floor(log_2 P)+popcount(P)-1, at most 2 floor(log_2 P).

For each step create three new terminals: two leaves corresponding to its two input coefficients and a center corresponding to its output coefficient. The A-graph is the disjoint union of these l two-edge stars, and one additional isolated terminal of coefficient P (intended to force the final output to zero). The two edges of each star carry independent nonzero labels. Their leaf weights are precisely the two labels, and its center weight is their sum. Properness on the two A-edges is automatic: the center differs from either leaf because the other input label is nonzero.

Group the 3l+1 terminals by their coefficient. In each group put an F-path through all the occurrences (a singleton needs no edges). Every produced coefficient c_i has a unique center occurrence; put that center at one end of its F-path. For the base coefficient 1 there is no center. The final coefficient P has a center and the isolated zero terminal in its group. Thus F has exactly (3l+1)-(l+1)=2l edges. At every center d_A=2 and d_F<=1. At every leaf d_A=1 and d_F<=2; the isolated zero terminal has d_A=0 and d_F=1.

Every assignment counted by Z_H(A,F) has a common weight x on the coefficient-1 group. Inductively the group of coefficient c_i has common weight c_i x, since its center enforces the addition equation. Conversely each x satisfying

    P x=0, and a_i x!=0, b_i x!=0 for every step i          (4)

determines exactly one assignment of all A-edge labels, satisfying all F-equalities and the automatic A-properness. The isolated terminal forces the first equation of (4). All inputs are positive integers strictly less than P.

For x of order exactly P, all inequalities in (4) hold. For x of smaller order p^j dividing P, whether (4) holds depends only on j and the input coefficient list: it holds iff no input coefficient is divisible by p^j. For j<k, the numbers of elements of order p^j in H,K agree by first discrepancy, and the zero element also contributes equally. Therefore

    Z_H(A,F)-Z_K(A,F)=t_H(P)-t_K(P) !=0.                  (5)

This argument works unchanged when the groups differ at other primes: all x in (4) are killed by the single prime power P.

The simulation lemma expresses the left side of (5) as a common rational linear combination of ordinary graph-count differences. Hence at least one graph in the explicit family distinguishes. Its order is at most 3(3l+1)+4(2l)=17l+3. The degree bound is 4 for centers and leaves, 2 for the isolated terminal after gadget expansion, and 3 for all nonterminals. If the distinguishing graph is disconnected, its count is the product of its connected-component counts. Some connected component must distinguish, with no greater order or degree. Components of order one have count 1 and those of order two count 0, independent of H, so a distinguishing connected component has order at least three. This proves the upper bound in Section 1.

## 4. Checks, scope and remaining questions

[Exact Python diagnostic](../sims/check_virtual_detector_agent27.py), standard library only: local PASS 57,001 conditional gadget and exact rational convolution checks over 13 Abelian groups; 88 direct addition-circuit counts by enumerating all common coefficient-group weights; 201 literal ordinary graph branch counts for an equality between two leaves of an original two-edge star, including both order-four group types; 9,999 explicit circuit size/degree checks for P=2 through 10,000. These finite checks are not assumptions in the analytic proof.

The first-prime-power logarithmic order scale is now established for all groups and degree cap at least four, complementing the exact tree theorem. The proof does not identify which member of the finite graph family distinguishes without computing counts, does not give the sharp leading constant, and does not settle the all-prime degree-three case. The explicit subcubic Mersenne/factorized family remains useful as a direct single-graph witness. The general upper bound depends on the new conditional graph-count simulation, not on the special cyclic determinant construction. No claim is made that the generic use of virtual graph linear combinations is new; exact bounded-degree logarithmic detection and the explicit nowhere-zero equality simulation require independent review and priority assessment. Original Anholcer–Cichacz P3.5 remains separate, with no count increment.
