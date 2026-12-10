# Exclusion of the alpha-six golden-root endpoint 1755 (Agent 66)

**Status:** exact fixed-core inequality and author-level endpoint exclusion; independent review pending. Conditional only on the previously established endpoint reduction and high-core classification for the application to all alpha-six graphs. The fixed-core inequality itself is unconditional. The unrestricted golden-root interval remains 23–27. No new solved original problem is claimed.

## Endpoint and statement

Let Q be the complete six-partite graph with part sizes (3,3,3,3,3,4), with one edge deleted between a size-three part and the size-four part. Its clique polynomial is
\[
  1+19x+149x^2+618x^3+1431x^4+1755x^5+891x^6.
\]
At order 1755, the preceding [two-link shadow reduction](golden-alpha6-two-link-shadow-agent105.md) (blob 6e27869d6a36077f22f205679d04ad434095a7bd) and [19-vertex core classification](golden-alpha6-core19-agent4.md) (blob 4a0685a48b4e8a8f0513481f0a6b0c883dbe3d6a) force this high core, b=891, and the complete clique polynomial
\[
 (1+3x^2+x^4)(1+1755x+891x^2).
\]
Thus the required exterior-meeting counts (edges, triangles, four-cliques) are (745,4647,1243), with no exterior-meeting five-clique.

**Theorem.** For any extension of Q with no exterior-meeting five-clique, and with exactly 745 exterior-meeting edges, let T,F be the exterior-meeting triangle and four-clique counts. Then
\[
 T-\frac3{25}F<4490.
\]
The required value is 4497.84, giving a contradiction. Consequently the restricted interval is now 1756–1863.

## 1. Weighted support reduction

Use the edge-preserving weighted exterior symmetrization of [Agent 105](golden-alpha6-endpoint-attachment-agent105.md) (blob 6acb091b19847044b00a8b971c6ca364f5601555). Core weights are fixed at one. Start exterior weights at one and let each clique contribute the product of its weights. Set lambda=3/25 and L=T-lambda F. For nonadjacent positive-weight exterior vertices u,v, each clique count is affine in their two weights, with no cross term. If their weighted degrees are positive, hold their weighted-edge contribution fixed and choose an endpoint of the feasible nonnegative line segment that does not decrease L. At least one positive exterior weight disappears. If a weighted degree is zero, removing that weight affects no positive-weight clique of rank at least two. Iterate to obtain positive support that is a clique, of size at most four. Pad with zero weights and empty neighborhoods and sort w_1>=w_2>=w_3>=w_4>=0.

Write Y=e_2(w), X=745-Y, where e_k denotes the kth elementary symmetric polynomial. Let d_i,e_i,t_i count vertices, edges, triangles in the core neighborhood of exterior vertex i; let d_ij,e_ij count vertices and edges in the common core neighborhood of a pair; let d_ijk count vertices in the common neighborhood of a triple. Then X=sum_i d_i w_i and, writing p_ij=w_i w_j,
\[
 L=e_3-\lambda e_4+\sum_i (e_i-\lambda t_i)w_i
       +\sum_{i<j}(d_{ij}-\lambda e_{ij})p_{ij}
       -\lambda\sum_{i<j<k}d_{ijk}w_iw_jw_k .
\]

## 2. Exact local profiles

The individual neighborhoods have clique number at most three; pair neighborhoods have clique number at most two; triple neighborhoods are independent. Exact enumeration of the induced-subgraph profiles of Q gives
\[
 d_i\le10,\quad e_i-\lambda t_i\le h d_i,\quad h=717/250;
 \qquad d_{ij}\le7,\quad d_{ij}-\lambda e_{ij}\le g(d_{ij}),
\]
where the values of 25g(d), for d=0,...,7, are 0,25,50,75,100,116,129,142. In particular g(d)<=d. Independent core subsets have size at most four.

To enumerate these profiles, take a=(a_0,...,a_5), with 0<=a_j<=3 for j<5 and 0<=a_5<=4. Let defect be one exactly when both endpoints of the missing edge are selected. Defect=1 is possible iff a_0,a_5>0; defect=0 is possible unless a_0=3 and a_5=4. The induced clique polynomial is
\[
 \prod_{j=0}^5(1+a_jx)-\mathrm{defect}\,x^2\prod_{j=1}^4(1+a_jx).
\]
Its degree determines the neighborhood clique number. The replay enumerates every case, verifies 53 nonempty single-neighborhood and 20 pair-neighborhood profiles (including empty), the sharp h and all g values. The maximum independent size is also checked.

## 3. Joint dual bound using shared core vertices

For arbitrary rho>=0, put s_ij=w_i+w_j and
\[
 z_{ij}=\min(p_{ij},\rho s_{ij}),\qquad
 \beta_{ij}=\max_{0\le d\le7}\{p_{ij}g(d)-\rho s_{ij}d\}.
\]
Since g(d)<=d and beta>=0, we have p_ij g(d)<=z_ij d+beta_ij (use the definition of beta if z=rho s, and g<=d otherwise).

Each core vertex has an exterior-neighbor mask S of size at most three. Its contribution to the sum of z_ij d_ij and the negative triple term is at most rho sum_{i in S}w_i if |S|<=2. For |S|=3 it is at most this same amount plus the positive part of
\[
 \sum_{\{i,j\}\subset S}z_{ij}-\lambda\prod_{i\in S}w_i-\rho\sum_{i\in S}w_i.
\]
There are at most four core vertices with any given triple mask, since the common core neighborhood is independent. For each pair choose Z_ij to be either p_ij or rho s_ij, both upper bounds on z_ij. Summing by core vertices and using X=745-e_2 gives the **joint** inequality
\[
 L\le U(w;\rho,Z):=e_3-\lambda e_4+(h+\rho)(745-e_2)
   +\sum_{i<j}\beta_{ij}
   +4\sum_{|S|=3}\max\left(0,\sum_{\{i,j\}\subset S}Z_{ij}
        -\lambda\prod_{i\in S}w_i-\rho\sum_{i\in S}w_i\right).
\]
For fixed rho and fixed six choices Z, U is convex separately in each coordinate: its base is multiaffine, and each maximum is a maximum of functions affine in that coordinate. Therefore on a closed axis-aligned box it is bounded by the maximum of its sixteen corner values. This holds even at corners that violate edge or order constraints. No rounding of the actual graph weights is necessary.

## 4. Unbounded tail

Let M=max_i w_i>0 and let S be the sum of the other three weights. Then MS<=Y. The wholly exterior triangle count is at most MS^2/2+S^3/6. For every core vertex, the sum of pair products in its exterior-neighbor mask is at most S times the sum of the weights in that mask: if it contains the largest weight, use M s+s^2/2<=S(M+s), where s<=S is the other weight sum; otherwise the sum of pair products is at most s^2/2<=S s. Ignoring negative penalties gives
\[
 L\le hX+Y^2/(2M)+Y^3/(6M^3)+(Y/M)X
   \le h\,745+745^2/(2M)+745^3/(6M^3).
\]
The last step uses Y^2+2XY<=745^2. The last expression is decreasing in M and is strictly below 4490 at M=125 (verified by integer multiplication). This disposes of the entire unbounded tail.

## 5. Exact continuous-box certificate

The remaining domain is the sorted subset of [0,125]^4 satisfying e_2<=745<=e_2+10 sum w. The self-contained [C++ replay](../sims/golden_alpha6_endpoint_agent66.cpp) (blob 841d1c4571950b80ff4dcd371fdd53594a5bbb38, SHA256 3a767e99c786b0f2993d3c1e9c420a23a0810e30e65d4b20c67172b17b1d75fc) covers it by closed rational boxes with grid denominator D=1024, NOT by sampling a grid.

For each box, impose the order on its coordinate bounds. Reject it if e_2(lo)>745 or e_2(hi)+10 sum hi<745. For coordinate i, use e_2(other lo)+w_i sum(other lo)<=745 to tighten the upper bound, rounding OUTWARD (up). Use
745<=e_2(other hi)+10 sum(other hi)+w_i(sum(other hi)+10)
to tighten the lower bound, rounding OUTWARD (down). Iterate these safe operations up to three times. For each remaining box, try a finite deterministic list of nonnegative rho values derived from the midpoint and six choices Z. The proposals do not constitute a proof; a box is accepted ONLY when all sixteen exact corners satisfy U<4490. If none pass, split the widest interval into two closed boxes at a grid midpoint. A width-one unresolved box causes a nonzero exit rather than being accepted. Evaluate U in integer arithmetic after multiplication by 250 D^4; the largest possible intermediate products are within signed 128-bit range (w numerators <=128000). The local replay with g++ -std=c++17 -O3 -Wall -Wextra -Wconversion completed without warnings:

    PASS 53 single and 20 pair profiles; exact tail
    PASS nodes 1817 leaves 904 empties 5 maxdepth 21 maxbound 1234199829849047040/274877906944000

The 909 terminal boxes account for the full binary tree (1817 nodes); no unresolved leaf. The reported maximal corner bound is less than 4490. This, combined with the tail, proves the theorem over the entire continuous domain.

Reproduce from the problem directory:

    g++ -std=c++17 -O3 -Wall -Wextra -Wconversion sims/golden_alpha6_endpoint_agent66.cpp -o /tmp/golden-endpoint
    /tmp/golden-endpoint

## Next step

A 19-vertex high core at n=1755+delta has the same E,F, T=4647+3delta and delta exterior-meeting five-cliques. A penalty for five-cliques could extend the joint dual inequality to eliminate the remaining core-19 lane. The present theorem does not impose that penalty or make a claim at those orders.
