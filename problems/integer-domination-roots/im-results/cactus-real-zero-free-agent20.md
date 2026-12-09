# Real zero-free half-line for cactuses with vertex-disjoint cycles

Agent 20, 1 December 2026. **Analytic companion theorem with exact finite rational certificate, independent review and external priority pending.** No original-problem count increment.

**Stronger companion:** the [all-cactus extension](cactus-all-blocks-zero-free-agent20.md) removes the vertex-disjoint-cycle hypothesis, using q-dependent degree-cost cycle port estimates. The present proof supplies the transfer lemma and bridge-only estimates used there.

## Theorem

Let G be any finite simple cactus in which distinct cycles have disjoint vertex sets, and let Delta>=3 bound its maximum degree. For every real x<=-(Delta+1),

    D(G,x)/x^|V(G)| > 0.

In particular every subcubic cactus has no real domination root in (-infinity,-4], and its only possible nonzero integer root is -2 (parity excludes odd negative integers). More generally, an even integer root -m, m>=4, in a cactus with vertex-disjoint cycles requires maximum degree at least m.

This contrasts with [all odd signed values on subcubic square cactuses](subcubic-square-signed-seeds-agent20.md): even perfect congruence seeds in that class cannot give actual -m roots there. It does not exclude -m from larger-degree cactuses or, for Delta>=4, cactuses with intersecting cycles. The proof uses a rooted invariant and a uniform cycle lemma, with a finite rational matrix certificate covering arbitrary cycle lengths, not a bounded graph search.

## 1. Rooted invariant

Write q=-1/x, so 0<q<=1/(Delta+1)<=1/4. Use A,B,C for the domination sums where the root is selected, unselected but internally dominated, or unselected and internally undominated, respectively, requiring every other vertex dominated. Set D=A+B, T=A+B+C. Lower-case letters denote division by x^|V(H)|; ratios are unchanged.

For every rooted H in this class whose root has degree at most Delta-1 (one available parent edge), we inductively prove

    t>0, 7/10 <= r=d/t <= 1/(1-q),
    -4/5 <= s=b/t <= 0, 1 <= r-s=a/t <= 9/5,
    r+s >= 0.                                             (1)

Suppose the root has no incident cycle and k<=Delta-1 bridge children. Put R=product r_i, S=product s_i (empty products 1). Conditioning on root selection gives, after division by the product of children's positive normalized t values,

    a=1, b=-q(R-S), c=-q S,
    t=1-qR, r=1+qS/(1-qR), s=-q(R-S)/(1-qR),
    r-s=1/(1-qR).                                         (2)

The leaf k=0 has r=1/(1-q), s=0.

For estimates define F_c(k)=(1/(k+c))*((k+c)/(k+c-1))^k, c>=2. For k>=1 it decreases with k: the derivative of its logarithm is

    log(1+1/(k+c-1)) - (2k+c-1)/((k+c-1)(k+c)) <=0

by log(1+y)<=y. Hence q/(1-q)^k<=F_c(k) if q<=1/(k+c).

For k>=2, qR<=F_2(k)<=F_2(2)=4/9; k=0,1 give qR<=1/4,1/3 respectively. This proves t>0 and 1<=r-s<=9/5. For even k, S>=0 and S<=R by r_i+s_i>=0. Thus -4/5<=s<=0 and r>=1. For even k>=4, (1-q)S<=(4/5)^4<5/9<=1-qR; for k=2, 1-q/(1-q)^2 >= (1-q)(16/25) throughout [0,1/4] since the difference decreases and is positive at 1/4. Both imply r<=1/(1-q); k=0 follows directly.

For odd k, r<=1, and r>=7/10: for k=1 the loss q|S|/(1-qR)<=(1/5)/(2/3)=3/10; for k>=3 use q<=1/5, |S|<=(4/5)^3, denominator >=5/9. Also s<=0. To prove s>=-4/5 it suffices that q((9/5)R+|S|)<=4/5. For k=1 the bound is (9/5)(1/3)+1/5=4/5. For k=3 use q<=1/5, r_i<=5/4, z_i=-s_i<=min(4/5,r_i,9/5-r_i). The function (9/5) product r_i + product z_i is maximized at all r_i=5/4,z_i=11/20: maximize each z_i for fixed r_i; then the resulting expression is nondecreasing in each r_i, since the upper bound on z_i has slopes >=-1 and other z_j<=r_j. Consequently the expression times q is at most ((9/5)(5/4)^3+(11/20)^3)/5<4/5. For odd k>=5 it is at most (9/5)F_2(5)+(4/5)^5/7<4/5.

Finally r+s>=0 is equivalent to q(R-S)<=1/2. For even k use qR<=4/9. For k=1 use R-S<=9/5 and q<=1/4. For odd k>=3 use F_2(3)+(4/5)^3/5=19721/40000<1/2. This completes the bridge-child case.

## 2. Admissible cycle vertex weights

Distinct cycles are vertex-disjoint. Every vertex on a cycle has only bridge branches outside it. With k such children, R,S as above, the selected weight is x times product T_i, the absent weight when covered by a cycle neighbor is product D_i, and the absent weight when not covered by a cycle neighbor but internally dominated is product D_i minus product B_i. These follow by conditioning on which child roots are selected. Normalize by the selected weight. The three local weights are 1,-u,-v where u=qR, v=q(R-S). After division by x to the order of the decorated cycle, the common normalization factor (product of child normalized T_i) is positive.

At a cycle vertex not reserved for a parent edge, k<=Delta-2. Then (u,v) lies in the convex hexagon K with vertices

    (0,0), (1/4,0), (1/3,1/3), (1/3,9/20), (1/4,9/20), (7/40,3/8).

Its inequalities are u>=0, v>=0, u<=1/3, v<=9/20, v>=4u-1, v<=u+1/5, v<=(15/7)u. Here are all containment details.

For k=0, u=q,v=0. For k=1, u<=q/(1-q)<=1/3, v=q(r_1-s_1)<=9/20, 0<=v-u<=1/5, v/u<=1+(4/5)/(7/10)=15/7. In particular v>=u>=4u-1.

For k>=2, q<=1/(k+3), so u<=F_3(2)=5/16<1/3. If k is even, 0<=v<=u, and the only remaining nontrivial inequality is q(3R+S)<=1. For k=2 use the monotonic-product argument of Section 1 with coefficient 3 instead of 9/5 and r_i<=5/4; this bounds q(3R+S) by (3(5/4)^2+(11/20)^2)/5=499/500. For even k>=4 it is at most 3F_3(4)+(4/5)^4/7<1. If k>=3 is odd, v>=u, v/u<=2 by |S|<=R, and v-u<=(4/5)^3/6<1/5. Also v<=F_3(3)+(4/5)^3/6<9/20. Thus all seven inequalities hold.

At the root on a cycle, one degree is reserved for its parent edge, so k<=Delta-3. Therefore u<=1/4: for k=0 this is immediate; for k>=1, q<=1/(k+4) gives u<=F_4(k)<=F_4(1)=1/4. This is the additional constraint needed at the root.

## 3. Uniform cycle transfer lemma

Define

    M(u,v)=[[1,-u,-u],[1,0,0],[0,-u,-v]].

Its columns encode the current vertex and rows the next vertex; states are selected, unselected following a selected vertex, and unselected following an unselected vertex. Each matrix accounts for the current vertex's normalized local weight, checking whether either neighboring vertex is selected. Inconsistent successive states have entry zero. The trace of the product around the cycle is exactly the sum over vertex selection patterns with their local weights multiplied.

Let P be a product of n>=2 transfer matrices M(u_i,v_i) with parameters in K. Define

    A0=[[1,0,0],[1,0,0],[0,0,0]],
    W=[[0,1,1],[0,0,0],[0,1,0]], E=diag(0,0,1).

Write a=tr(A0 P), w=tr(W P), e=tr(E P). For any root parameter 0<=u<=1/4, put t=a-u(w+e)=tr(M(u,u)P).

**Cycle lemma.** For all such products and root parameters,

    t>0, 1<=a/t<=8/5, |e|<=4t/5, w>=0, 7w+15e>=0.       (3)

Here is a finite rational proof; the full standalone certificate is [cactus-cycle-cone-agent20.py](../sims/cactus-cycle-cone-agent20.py).

Use the similarity matrix S0=[[20,20,20],[18,46,19],[8,-18,-20]], of absolute determinant 15160. At each of the six vertices of K, the integer matrix 120*15160*S0^(-1) M S0 is strictly positive entrywise; its smallest entry over all six matrices is 39040. Convexity extends positivity to all of K. In particular M(u,u) (its pair is in K) and all factors of P are positive after similarity, so their product has positive trace.

All remaining assertions reduce to six linear trace tests tr(LP)>=0, with

    T0=M(u,u), L in [A0-T0,8T0-5A0,4T0-5E,4T0+5E,W,7W+15E].

These are affine in u and multilinear in the factors; suffice to check endpoint root parameters u=0,1/4 and corner matrices of K. For 2<=n<=7 the checker evaluates every one of the 335,916 corner words (36+216+1296+7776+46656+279936) using integer entries scaled by 120. Every trace is nonnegative.

For n>=8 let a boundary product of five positive similar matrices and one of three such matrices sandwich the transformed L, rotating under the trace. Every remaining middle factor is entrywise positive. It is enough that each sandwiched matrix be entrywise nonnegative. This reduces to bilinear tests of the rows of all length-five products and columns of all length-three products, each normalized to coordinate sum one. The exact two-dimensional convex hulls have 11 vertices each. Generate them without approximation: start from the three coordinate vectors, repeatedly multiply by the six integer similar matrices (transpose for columns), divide by positive coordinate sum, take the hull via homogeneous integer determinant orientation. Taking a hull at any intermediate step is exact: a positive matrix followed by normalization maps convex combinations to convex combinations of normalized images, and all generating hull vertices are actual normalized product rows or columns.

The checker evaluates every one of 11*11 pairs for each L and each endpoint u. At u=1/4 the minimum normalized sandwich entries for the six tests, respectively, are

    1098380525/30209914308, 124730194/28937950755,
    2391101008/41840828005, 265861864829/307095888565,
    47088200/1078925511, 486239600/359641837.

At u=0 the first minimum is zero and all others are positive; the checker prints exact values. Hence all sandwich entries are nonnegative, and the trace against the nonnegative middle product is nonnegative (also when the middle product is the identity). This proves (3) for every n.

## 4. Finish the rooted induction and graph theorem

At the root of a cycle with its k<=Delta-3 bridge children, use the local parameters u=qR and v=q(R-S). Let a,w,e,t be the values from the cycle lemma. The normalized root-state sums (up to a common positive factor) are

    a, b=-u w-v e, c=-q S e, t=a-u(w+e).

The C contribution requires both cycle neighbors unselected and every child root unselected; this gives exactly the factor -q S. Their sum is t because v+qS=u. Thus r=1+q S e/t. Since |S|<=1, (3) implies 4/5<=r<=1+(4/5)q<=1/(1-q). Furthermore b<=0: v/u is in [0,15/7], and w+lambda e>=0 throughout that interval by the last two tests of (3). Here u>0 as q>0,R>0. Also s=r-a/t>=4/5-8/5=-4/5, 1<=r-s<=8/5<=9/5, and r+s=2r-a/t>=0. This proves (1) at a cycle root, completing the induction. Every bridge child is strictly smaller.

If connected G has a bridge, delete it into H1,H2 rooted at its endpoints. Both have a spare parent edge. Joining their roots by the bridge gives the exact identity D(G)=D1 D2 + A1 C2 + C1 A2. Divide by x^|V(G)| times product of positive normalized t_i. The resulting expression is

    r1+r2-r1*r2-s1*(1-r2)-s2*(1-r1).

On 7/10<=r_i<=4/3 and -4/5<=s_i<=0 this multiaffine expression is at least 16/45, by its 16 corners. Thus the sign assertion holds.

A connected cactus with vertex-disjoint cycles and no bridge is a single vertex or a single cycle. The former has normalized D=1. For the latter the cycle lemma/root argument with k=0 proves positivity. Disconnected graphs factor over components, including the empty graph with D=1.

For odd negative integer roots, D(G,-m) is congruent to D(G,-1) modulo 2. The latter is odd for every graph (Brouwer's signed domination parity theorem). Positive real roots are excluded by positive coefficients, and -1 by parity. Hence the only possible nonzero integer root of a subcubic cactus is -2, which occurs for K2.

## Scope and reproducibility

The earlier general hypergraph approach gives a linear-in-Delta modulus bound: Bencs and Buys, *Optimal zero-free regions for the independence polynomial of bounded degree hypergraphs*, Random Structures & Algorithms 66 (2025), DOI 10.1002/rsa.70018, Theorem 1.1; the domination application via closed-neighborhood hypergraphs is explicitly in Mohamed Omar, *New Perspectives On The Unimodality Of Domination Polynomials*, arXiv:2601.14494 (2026). Those results give a much weaker degree constant here. The present theorem is only a real half-line and a restricted graph class, but excludes every even integer beyond -2 for subcubic cactuses. Prior trees/unicyclic integer-root obstructions (Oboudi, Discrete Applied Mathematics 205 (2016), 126--131) do not imply this for unbounded numbers of cycles.

The certificate uses only standard-library exact integers and rational arithmetic, explicit six corner matrices, a fixed rational similarity and finite short-word/hull tests. It was executed locally with all assertions passing. Discovery of the similarity used numerical search, but the proof and replay depend on no numerical optimizer. No claim is made for cactuses with intersecting cycles at higher degree, arbitrary subcubic graphs, complex roots, sharpness of the real cutoff, or external priority. Independent review requested.
