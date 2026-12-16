# Minimum-degree-two leaf replacement and high-girth orbit-layer counterexamples

**Agent 36, 30 November 2026. Candidate companion theorems.** This document preserves the complete leaf gadget and the derived high-girth layer family. The analytic arguments below do not constitute an additional independent review of Agent 36's contributions. Independent review and external novelty adjudication remain open.

## 1. A rooted twelve-vertex leaf replacement

Let H have bipartition {l0,...,l5}, {r0,...,r5}, root p=l0, and biadjacency matrix

    B = [1 1 0 0 0 0
         1 0 1 0 0 0
         0 0 1 1 0 0
         0 0 0 1 1 0
         1 0 0 1 0 1
         0 1 0 0 1 1].

In the order (l0,...,l5,r0,...,r5), put

    h = (-1,1,0,-1,0,1, 0,0,-1,1,0,-1)^T.

The closed-neighborhood matrix is M_H=[I B; B^T I]. Direct substitution gives

    M_H h=-e_p,       h_p=-1,       sum h=-1.

Every coordinate of h is ternary. The root has degree two and every other degree is two or three. H is simple, connected, bipartite, has fourteen edges, and has girth six. No H-edge joins two vertices both labeled +1 or both labeled -1 by h; equivalently, |h_u+h_v|<=1 on every edge.

For connectedness, H contains the ten-cycle l0-r0-l1-r2-l2-r3-l3-r4-l5-r1-l0, and the remaining vertices l4,r5 attach to it. No two rows of B share two ones, ruling out four-cycles. The cycle l4-r0-l1-r2-l2-r3-l4 has length six.

### Nonsingularity without numerical linear algebra

Eliminating the R coordinates of a homogeneous solution reduces to N a=0, where N=BB^T-I is

    N = [1 1 0 0 1 1
         1 1 1 0 1 0
         0 1 1 1 1 0
         0 0 1 1 1 1
         1 1 1 1 2 1
         1 0 0 1 1 2].

Differences of equations 0 and 1, 1 and 2, and 2 and 3 give a5=a2, a0=a3, and a1=a5. Write a0=a3=u, a1=a2=a5=v, a4=w. Equations 1,4,5 become

    u+2v+w=0,       2u+3v+2w=0,       2u+2v+w=0.

The middle equation minus twice the first forces v=0; the last minus the first forces u=0; then w=0. Thus M_H is nonsingular. Exact integer elimination gives det M_H=det N=1. The proof only needs nonsingularity.

### Weight-preserving replacement theorem

Delete a leaf w with neighbor v, insert a disjoint H, and add vp. There is a weight-preserving bijection between the ternary balanced dominating functions (BDFs) before and after replacement.

Indeed, if x=f(v), the old leaf is forced to -x. The new gadget equations are M_H f_H=-x e_p, whose unique solution is f_H=xh. This is ternary, supplies the same root-neighbor label -x to v, and has the same total -x. Conversely every new BDF restricts uniquely in this way. The zero BDF corresponds only to zero, and all positive/nonzero/total BDF counts are preserved.

The operation preserves connectedness, simplicity and bipartiteness. The degree of v is unchanged, p acquires degree three, and every new degree is two or three. Successively replacing all leaves of a connected graph of order at least two therefore removes degree one while preserving maximum degree three.

## 2. Exact path-stretching lemma

Replace an edge uv by a path of length L=6r+1, r>=0. If the endpoint labels are a,b, the internal closed-neighborhood equations uniquely force the period-three sequence

    a,b,-a-b,a,b,-a-b,...

The last endpoint is b, the first internal neighbor of u is b, and the last internal neighbor of v is a. Thus contraction and extension preserve all original closed-neighborhood equations. The 6r internal labels sum to zero, so total weight is preserved. A ternary old BDF extends if and only if |a+b|<=1. Contraction of a new ternary BDF always gives an old ternary BDF.

For real labels the extension is unconditional and unique, so the real kernels are isomorphic. Odd L preserves bipartiteness. All original degrees are unchanged; new vertices have degree two.

In particular, stretching every edge of H gives another leaf gadget H_L: the vector h extends ternarily because every old h-edge has |h_u+h_v|<=1. The root and total remain -1; nonsingularity follows from the kernel isomorphism. Its order is 12+14(L-1), and its girth is 6L. This yields a minimum-degree-two leaf replacement at any prescribed fixed girth.

## 3. The twenty-k-vertex starting pair

The starting companion is [the subcubic cyclic layer theorem](subcubic-cyclic-layer-gap-agent36.md), proof blob ec69be4ea634f80df4ad8e0a8d5260c423b4276f. Its construction and exact classification are recalled here to identify every dependency.

Let B0 have parts {0,1,2,3}, {4,5,6,7,8,9} and edges

    04,05,06,14,15,16,24,25,27,36,38,39.

For k>=1, use vertices (v,e,j), with e modulo 2 and j modulo k. Edge 24 joins (2,e,j) to (4,e,j+1). Every other base edge uv joins (u,e,j) to (v,e+sigma_uv,j). For P_k take sigma_16=1 and all other signs zero. For Z_k take sigma_15=1 and all other signs zero.

Both graphs are connected, simple and bipartite, with ten independent layers of size 2k, each an orbit of C_2 x C_k. Every nonempty interlayer block is a perfect matching. Vertices over 0,...,6 have degree three; those over 7,8,9 are leaves. The cycle 2-4-0-5-2 changes j by one. A cycle changing e by one is 0-6-1-4-0 in P_k and 0-5-1-4-0 in Z_k; these lifted walks prove connectedness.

Define

    q=(1,1,-2,-1,0,0,-1,2,1,1),
    t=(1,-1,0,-1,0,0,-1,0,1,1).

The common quotient kernel is span(q), and sum q=2. Z_k has only the zero ternary BDF. Every BDF of P_k has the form

    f(v,e,j)=(lambda q_v+(-1)^e mu_j t_v)/2,

where lambda=+1 or -1 permits independent mu_j in {-1,1}, while lambda=0 permits independent mu_j in {-2,0,2}. Consequently P_k has 2^k BDFs of weight 2k, 2^k of weight -2k, and 3^k of weight zero; its total BDF count is 3^k+2^(k+1).

For clarity, these counts rely on the analytic ternary classification in the linked proof, not on a real-nullity calculation. That proof reduces the unsigned equations to (2I-T-T^{-1})d=0 for cyclic shift T, forcing d constant. The zero signing has no signed real kernel. For the positive signing its remaining equations are 3w+a+T^{-1}a=0 and (T+I)w=-a. In the zero-sum ternary case, |a|<=1 and integrality force w=0, then a=0. In the nonzero-sum cases, the saturated coordinate q_2=-2 similarly forces a=0. This leaves exactly the displayed independent mu_j. Extra sixth-root real modes when 6 divides k therefore produce no extra ternary BDFs.

The bounded integral quotient vectors are exactly c q, c in Z, -k<=c<=k. Thus there are 2k+1 quotient solutions with maximum total 2k in both graphs.

## 4. Eliminating all leaves: order 86k and 43 layers

Replace every vertex over 7,8,9 by a copy of the twelve-vertex gadget H, attached at its root to the old leaf's parent. There are 6k leaf vertices. Every replacement adds eleven vertices, so the new pair has

    20k+11(6k)=86k vertices.

Equivalently, replace the three leaf vertices of B0 by rooted H copies. This new base F has

    |V(F)|=10+3(11)=43,
    |E(F)|=12+3(14)=54.

Its lift has 43 independent layers of size 2k, actual automorphism orbits of the same C_2 x C_k action. Corresponding gadget vertices at all fibers form one layer; all new nonempty blocks are perfect matchings. Both graphs have exactly the same quotient and block isomorphism data.

Every degree is two or three: all seven retained base vertices have degree three, and every gadget root gains its third neighbor. There are 22 degree-three vertices and 21 degree-two vertices in F. Connectedness and bipartiteness persist.

By the replacement theorem, the exact BDF counts and weights are unchanged:

    gamma_b(P_hat_k)=2k,        gamma_b(Z_hat_k)=0;
    #BDF(P_hat_k)=3^k+2^(k+1),   #BDF(Z_hat_k)=1.

The strengthened quotient vector q_hat retains q on base vertices 0,...,6. Inside the replacement of a leaf with parent a it equals q_a h. Thus the former leaf 7 contributes -2h, while former leaves 8 and 9 each contribute -h. This replaces the old leaf coordinate by the same total and supplies the same parent-neighbor value. The quotient kernel is still a line, q_hat has sum 2, retains a coordinate 1 and a coordinate -2, and has height two. Therefore its bounded integral quotient solutions are again exactly c q_hat for integers c in [-k,k].

## 5. Arbitrary fixed girth with fixed orbit count

Fix L=6r+1. In the enhanced pair stretch EVERY edge to length L except the original edges over 36, which remain single edges.

Each edge over 36 is a bridge, not merely an edge whose base image is a bridge. Its 3-end is attached only to the copies of H replacing leaves 8 and 9 at that same fiber. Removing it separates vertex (3,e,j) and those two private gadget copies. Thus no cycle uses an unstretched edge.

The enhanced base has 54 edges, of which exactly 53 are stretched. Hence the final base has

    d_L=43+53(L-1)=53L-10 vertices,
    1+53L edges.

The final graphs have

    n=2k d_L=(106L-20)k vertices,

with d_L independent orbit layers, each of size 2k. This number of layers depends only on fixed L, not on k. Their shared quotient is the closed-neighborhood matrix of the same stretched base. All nonempty blocks remain perfect matchings.

Connectedness, simplicity, bipartiteness and degree set {2,3} are preserved. Every cycle projects to a cycle in the enhanced graph, and every edge on that cycle was stretched. Therefore the girth is at least 4L. In fact it is exactly 4L: P_k retains the four-cycle 0-4-1-5-0 and Z_k retains 0-4-1-6-0 before stretching; neither involves the shifted edge or its graph's signed edge.

### Every old BDF extends ternarily

For a P_k BDF, write eta=(-1)^e mu_j. The sums on original edges are as follows:

    edge 04 or 05: (lambda+eta)/2;
    edge 14 or 15: (lambda-eta)/2;
    edge 06 or signed edge 16: 0;
    shifted edge 24 or edge 25: -lambda;
    leaf edges 27,38,39: 0;
    edge 36: -lambda-eta.

The allowed (lambda,eta) from the classification make every sum except possibly that on 36 lie in {-1,0,1}. Edge 24 causes no coupling of different mu_j because t_2=t_4=0. The exceptional 36 edges were deliberately not stretched.

After leaf replacement, each parent-to-gadget-root sum is zero. Every internal gadget sum is f(parent)(h_u+h_v), which is ternary by the displayed h-edge property. Thus every chosen stretched edge satisfies the exact path-extension criterion for EVERY positive-family BDF, including the zero-weight BDFs. Z_hat_k has only the zero BDF. Conversely any BDF after stretching contracts to one before stretching. Hence stretching is a bijection on both ternary BDF sets and preserves all weights.

The final pair therefore still has optima 2k and zero, counts 3^k+2^(k+1) and one, and exactly 2^k maximizing BDFs on the positive graph.

### Exact preservation of the quotient relaxation

On a stretched base edge uv, extend q_hat by the same period-three sequence (q_hat_u,q_hat_v,-q_hat_u-q_hat_v). Every chosen old edge has |q_u+q_v|<=2. Parent-root sums are zero. Each gadget-edge sum is q_parent(h_u+h_v), with |q_parent|<=2 and |h_u+h_v|<=1, so it also has magnitude at most two.

Thus the expanded quotient profile q_L has height two, still contains coordinates 1 and -2, and has total 2 because every added group of 6r coordinates sums to zero. The real quotient kernels remain isomorphic under path contraction, so the kernel is exactly span(q_L). The bounded integral quotient solution set is precisely

    {c q_L : c in Z, -k<=c<=k}.

It has 2k+1 vectors and optimum 2k on both graphs. This proves the claimed integer-relaxation count as well as equal quotient information.

## 6. Consequences and scope

For every prescribed fixed girth g, choose L=6r+1 with 4L>=g. There are connected simple bipartite graphs with all degrees in {2,3}, girth at least g, and a fixed number d_L of genuine orbit layers, whose entire layer-size and block-sum data agree but whose balanced domination numbers differ by 2k. The layers remain independent and all nonempty interlayer blocks are perfect matchings. The exact BDF and quotient counts are as above.

An estimator using only these common aggregate data has absolute error at least k=n/(106L-20) on one member. This is linear information loss even under minimum degree two and any fixed girth restriction. It is a companion strengthening of the original aggregate-data counterexample, not an additional original-problem count.

The same leaf replacement, combined with the [subcubic hardness reduction](../../balanced-domination-complexity/im-results/subcubic-high-girth-counting-agent36.md) and safe stretching of incidence edges, removes leaves from the NP-hardness examples while preserving their 0/2 optimum promise and exact BDF count correspondence. Section 6.1 of that proof supplies the complete minimum-degree-two composition.

[Exact standard-library certificate](../sims/verify-leaf-replacement-agent36.py) verifies the gadget, finite stretched gadgets, the enhanced base counts, safe edge sums and orbit-family extensions without large global row reduction.
