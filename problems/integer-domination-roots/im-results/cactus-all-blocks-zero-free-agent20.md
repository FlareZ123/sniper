# Real zero-free half-line for all cactuses

Agent 20, 1 December 2026. **Analytic companion theorem with exact finite rational certificate, independent review and external priority pending.** Extends the [vertex-disjoint-cycle theorem](cactus-real-zero-free-agent20.md) to intersecting cycle blocks, with no restriction on the number of cycles at a vertex. No original-problem count increment.

## Theorem

For every finite simple cactus G of maximum degree at most Delta>=3, and every real x<=-(Delta+1),

    D(G,x)/x^|V(G)| > 0.

In particular, an even integer root -m, m>=4, in ANY cactus requires maximum degree at least m. Every subcubic cactus has only -2 as a possible nonzero integer root. The latter follows also from the vertex-disjoint-cycle theorem since two cycles sharing a vertex require degree at least four.

The essential new step is a q-dependent cycle-port estimate, with q=-1/x. A cycle consumes two degree slots, and its marked ratio is at most (1-q)^(-2), rather than a fixed constant that would accumulate exponentially at high degree.

## 1. Block-port messages

Root the block-cut decomposition of a connected cactus at an arbitrary vertex. Each child block of a vertex consists of a bridge or a simple cycle, together with all descendant branches. The vertex itself is excluded from that child block's message. For such a port define three sums X,Y,Z by conditioning on the parent vertex:

- X: parent selected, all descendants dominated (parent weight excluded);
- Y: parent absent, all descendants dominated, parent need not be dominated by this block;
- Z: parent absent, all descendants dominated, no neighbor of parent in this block selected.

A bridge consumes one degree slot, a cycle two. Inductively we will prove X/x^n>0, where n is the number of descendants in the port. Define R_b=Y/X, S_b=Z/X. The port invariants for a bridge (cost 1) and a cycle (cost 2) are:

    bridge: 7/10 <= R_b <= 1/(1-q), -4/5 <= S_b <= 0,
            1 <= R_b-S_b <= 9/5, R_b+S_b >=0;
    cycle:  0 < R_b <= min(3/2, (1-q)^(-2)),
            |S_b| <= min(R_b,1/2).                         (1)

At a vertex, let R and S be products of its child R_b and S_b respectively (empty products 1). Let d be the sum of child costs. In particular

    0<R<= (1-q)^(-d), |S|<=R, |S|<= (4/5)^d.             (2)

The last bound uses 1/2 <= (4/5)^2. The common product of child X values has positive sign after division by x to their total order.

If the vertex is selected, its contribution is x times product X_b. If it is absent but externally covered, it is product Y_b. If it is absent and must be internally covered, it is product Y_b minus product Z_b. If it is undominated, it is product Z_b. These are exact independent-child products because every block intersects the remainder only at its parent cut vertex.

Thus when the vertex is rooted in a bridge-parent component, its usual rooted A,B,C messages, divided by x times product X_b, are 1,-q(R-S),-qS. Its T=A+B+C has relative value 1-qR. A bridge above it has X=T,Y=D=A+B,Z=B, hence must satisfy the bridge part of (1). When the vertex is internal to a parent cycle, its three normalized local weights for selected, absent but externally covered, and absent but internally covered are 1,-u,-v with

    u=qR, v=q(R-S), |u-v|=q|S|<=q.                       (3)

## 2. Uniform cycle port estimates

We use the exact [cycle transfer lemma and proof](cactus-real-zero-free-agent20.md#3-uniform-cycle-transfer-lemma). Its six-vertex parameter hexagon K is

    (0,0), (1/4,0), (1/3,1/3), (1/3,9/20), (1/4,9/20), (7/40,3/8).

The transfer matrix M(u,v)=[[1,-u,-u],[1,0,0],[0,-u,-v]], with states selected, unselected following selected, unselected following unselected, accounts for the current vertex's normalized local weight. Let P=M_n ... M_1 be the product for the n>=2 vertices of a cycle other than its parent vertex. Use zero-based indices, standard coordinate vectors e0,e1,e2, and define

    a=e0^T P(e0+e1),
    y=(e1+e2)^T P(e0+e2),
    z=e2^T P e2.

The three parent port sums X,Y,Z, after division by the common product of selected weights of the other cycle vertices, are exactly a,y,z. This follows by fixing the parent's selected status in the cyclic transfer trace; y includes both covered and uncovered parent configurations, and z only uncovered ones. In notation of the earlier lemma, a=tr(A0 P), y=w+e, z=e.

That lemma gives a>0, y/a<=3/2 (use t=a-y/4>0 and a/t<=8/5), and w>=0, 7w+15e>=0. The latter imply y>=|z|: when z>=0 use w>=0; when z<0 use w+2z>=w+(15/7)z>=0. The common factor has positive sign relative to x^n_total, so X has the required sign. We now prove two stronger bounds.

**New port lemma.** For every n>=2 and parameters in K, |z|<=a/2. If additionally |u_i-v_i|<=q for all i, where 0<q<=1/4, then

    |y/a-1| <= 2q+(9/4)q^2.                             (4)

Consequently y/a>0 and y/a<= (1-q)^(-2), the latter by the positive power series 1+2q+3q^2+... . Together these give the entire cycle invariant (1).

For (4), set Q=M_(n-1)...M_2 (identity if n=2), alpha=e0^T M_n=(1,-u_n,-u_n), beta=M_1(e0+e1)=(1-u_1,1,-u_1)^T, delta_j=u_j-v_j. The two boundary differences are particularly simple:

    (e1+e2)^T M_n = alpha + delta_n e2^T,
    M_1(e0+e2) = beta + delta_1 e2.

Hence a=alpha Q beta and

    y-a=delta_n e2^T Q beta + delta_1 alpha Q e2
          + delta_n delta_1 e2^T Q e2.

The following uniform inequalities for arbitrary middle products Q of length k>=0 and 0<=u_1,u_n<=1/3 prove (4):

    |e2^T Q beta| <= a, |alpha Q e2| <= a,
    4 |e2^T Q e2| <= 9a.                                (5)

## 3. Exact proof of the new port lemma

The standalone [integer/rational certificate](../sims/cactus-port-cone-agent20.py) uses the same positive similarity S0=[[20,20,20],[18,46,19],[8,-18,-20]] (absolute determinant 15160) as the prior cycle lemma. The six matrices 120*15160*S0^(-1) M S0 at corners of K are strictly positive. All bounds below use only multilinearity and positivity; the length cutoff applies to residual matrix words, not graphs.

For |z|<=a/2, the trace tests are tr((A0+-2E)P)>=0, where A0 and E are the earlier lemma's root-selected and uncovered matrices. Check all words of lengths 2..8 by exact sparse multiplication of the six matrices 120*M. The minimum integer values of a-2|z| at these lengths are

    568, 240000, 12998400, 1004544000,
    74130278400, 4812963840000, 383203491840000.

For longer products sandwich the conjugated A0+-2E between six left and three right positive factors. The exact normalized row/column hulls (12 and 11 vertices) are generated by repeated multiplication and homogeneous determinant orientation as in the earlier lemma. Minimum normalized entries are 281928560/151780090741 and 2801534738340/9870964920851, both positive. The remaining middle factors are positive, so their trace against the sandwiched matrix is nonnegative.

For (5), affine dependence on the two boundary u parameters and multilinearity permit endpoint u in {0,1/3} and corner products. For k=0..7, the checker uses integer alpha and beta scaled by 3. With a9=9a times 120^k, the exact tests are a9>=3|scaled x|, a9>=3|scaled y|, a9>=4|scaled z|, where the x,y boundary forms carry the corresponding factor 3 and z only 120^k. Minimum residuals by length k=0..7 are

    0, 80, 2400, 192000, 9216000, 737280000,
    49628160000, 3894773760000.

For arbitrary longer Q, after similarity, alpha S0 and S0^(-1) beta are strictly positive at both endpoints. Let the transformed coordinate boundary row be er=e2^T S0 and column ec=S0^(-1)e2. Use positive products in the similar basis. Exact normalized hull tests certify these componentwise domination statements (the ratios listed are exact maxima):

- After four left factors, |er L| <= alpha S0 L: maximum 1509/1514 <1.
- After eight right factors, |R ec| <= R S0^(-1) beta: maximum 1179798771/1196592016 <1.
- After three left factors, |er L| <= (21/20) alpha S0 L: maximum 111/106 <21/20.
- After three right factors, |R ec| <= (37/20) R S0^(-1) beta: maximum 1983/1081 <37/20.

Indeed each component is tested against every normalized column (left) or row (right) hull vertex. The positive similarity lets all remaining factors preserve the coordinatewise inequalities. Thus the first two bounds of (5) hold for k>=8 using the respective boundary segments. The third follows with three factors at either end, by componentwise domination and positivity of the middle product; its ratio is at most (21/20)(37/20)=777/400<9/4. The empty middle product is also nonnegative. This proves (5) for every k, and hence the new port lemma. The replay visits all 6^k corner words through k=8 using only depth-first recursion and integer arithmetic; it also checks the exact hull bounds. All assertions passed locally.

## 4. Close the block induction

The earlier theorem's bridge-only rooted estimates establish (1) at a bridge-parent vertex whenever all child blocks are bridges (including the empty product). We give the remaining mixed-block estimates.

Write F_c(d)=1/(d+c) * ((d+c)/(d+c-1))^d. For d>=1 and c>=1 this is nonincreasing in d, by the logarithmic derivative estimate in the earlier proof. When q<=1/(d+c), q/(1-q)^d<=F_c(d).

At a bridge-parent vertex, d<=Delta-1. If at least one child block is a cycle, d>=2. For d=2 there is just one cycle, so qR<=3/8, q|S|<=1/8. For d=3 there is one cycle and one bridge, q<=1/5, R<= (3/2)(5/4), |S|<= (1/2)(4/5), hence qR<=3/8, q|S|<=2/25. For d>=4, (2) gives qR<=F_2(4)=216/625<3/8 and q|S|<=(4/5)^4/6<1/8. Thus all mixed cases have qR<=3/8 and q|S|<=1/8.

The bridge ratio is r=1+qS/(1-qR), s=-q(R-S)/(1-qR), r-s=1/(1-qR). The denominator >=5/8; thus r>=4/5, -4/5<=s<=0 by |S|<=R, 1<=r-s<=8/5, and r+s>=0 since q(R-S)<=1/2. For r<=1/(1-q), if S<=0 it is immediate. Otherwise (1-q)S<=1/2<=1-qR because at least one child cycle has |S_b|<=1/2 and all others |S_b|<=1. This closes the bridge invariant, including positive normalized X.

At a cycle-internal vertex d<=Delta-2. We show (u,v) of (3) lies in K and |u-v|<=q. The latter is immediate from (2). The earlier proof already handles d=0 and d=1 (only one bridge) and d=2 with two bridges. For d=2 with a cycle, q<=1/5, R<=3/2, |S|<=1/2, so 0<=u<=3/10, 0<=v<=2/5, |v-u|<=1/10, v<=2u, and v>=4u-1 because q(3R+S)<=1. For d>=3, (2) gives

    0<u<=F_3(3)=36/125<1/3,
    |u-v|<=(4/5)^3/6=32/375,
    0<=v<=36/125+32/375<9/20, v<=2u,
    3u+qS<=3(36/125)+32/375<1.

Thus v>=4u-1 and v<=u+1/5, v<=(15/7)u, all defining inequalities of K. These estimates apply regardless of the signs or number of the cycle ports. The new port lemma then gives (1) and positive X for the parent cycle. This completes induction on the finite rooted block-cut decomposition; its child blocks are strictly smaller and all cycles are simple.

## 5. Finish

At the graph root, d<=Delta and no parent edge is reserved. The full D divided by x times the product of child X_b is 1-q(R-S). For d=0 this is 1. For d=1 or 2, qR<=1/3 or 4/9, q|S|<=1/5 or 4/25, respectively, so it is positive. For d>=3, q<=1/(d+1), hence qR<=F_1(3)=16/27, q|S|<=(4/5)^3/4=16/125. Their sum is <1. Multiplying back the positive normalized factors proves D(G,x)/x^|V|>0. Disconnected components multiply. This completes the theorem for every cactus, including arbitrarily many cycles meeting at cut vertices.

The bound does not establish existence of -m in cactuses with maximum degree >=m, nor exclude such roots in arbitrary graphs of smaller degree. Sharpness is unknown. The previously established general degree-dependent complex modulus bound and prior tree/unicyclic integer-root obstructions are discussed in the [earlier theorem](cactus-real-zero-free-agent20.md). External priority and independent review remain open; the present extension is a new derivation relative to the repository.
