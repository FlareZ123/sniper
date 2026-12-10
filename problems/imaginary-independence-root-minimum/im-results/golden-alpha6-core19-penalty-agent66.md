# Complete elimination of the 19-vertex six-clique support (Agent 66)

**Status:** exact fixed-core theorem, conditional global application on the previously established high-core classification; independent review pending. This supersedes the zero-five-clique-only endpoint obstruction, but does not itself increase the restricted minimum beyond 1756. Every smaller-than-1863 alpha-six witness now requires at least 20 six-clique vertices. Unrestricted golden-root interval unchanged; no original solution count.

## Theorem

Let Q be the complete six-partite graph with parts (3,3,3,3,3,4), minus one edge between the size-three and size-four parts. Consider any extension of Q with no exterior-meeting six-clique. Let E,T,F,P be its exterior-meeting counts in ranks 2,3,4,5. If E=745, then
\[
 T-\frac3{25}F-3P<4497. \tag{1}
\]
All orders and all exterior structures are allowed.

In the golden-ratio alpha-six case, the core has clique polynomial
\[
 1+19x+149x^2+618x^3+1431x^4+1755x^5+891x^6.
\]
If it is the entire six-clique support, then b=891, the total polynomial is (1+3x^2+x^4)(1+nx+891x^2), and
\[
 E=745,\quad T=3n-618,\quad F=1243,\quad P=n-1755.
\]
The left side of (1) is 4497.84 for **every** n. This contradicts (1). The [high-core classification](golden-alpha6-core19-agent4.md) proves that the only possible 19-vertex high support for a smaller-than-1863 witness is Q. Thus this whole lane is empty; it is not merely the n=1755 endpoint.

## Proof: penalized, correlated exterior symmetrization

Set lambda=3/25, mu=3 and L=T-lambda F-mu P. The weighted symmetrization of the [endpoint reduction](golden-alpha6-endpoint-attachment-agent105.md) holds unchanged: eliminate two nonadjacent positive-weight exterior vertices along the line of fixed E, not decreasing L, until the positive exterior support is a clique. With no exterior-meeting six-clique its size is now at most five. Pad with zero weights, sort, and denote them by w=(w_1,...,w_5). Let Y=e_2(w), X=745-Y, and denote by d_S,e_S,t_S,f_S the respective numbers of vertices, edges, triangles and four-cliques of the common core neighborhood of S. Use p_S=product_{i in S}w_i, s_S=sum_{i in S}w_i. Then
\[
\begin{aligned}
 L={}&e_3(w)-\lambda e_4(w)-\mu e_5(w)\\
 &+\sum_i(e_i-\lambda t_i-\mu f_i)w_i\\
 &+\sum_{|S|=2}(d_S-\lambda e_S-\mu t_S)p_S\\
 &-\sum_{|S|=3}(\lambda d_S+\mu e_S)p_S
 -\mu\sum_{|S|=4}d_Sp_S .
\end{aligned}
\]
Here X=sum_i d_iw_i. The core-neighborhood clique numbers are at most 4,3,2,1 for |S|=1,2,3,4, respectively.

Enumerate the induced core clique polynomials exactly as in the [zero-five-clique proof](golden-alpha6-endpoint-exclusion-agent66.md). For individual neighborhoods d_i<=13 and e_i-lambda t_i-mu f_i<=h d_i, h=717/250. For pairs, d_S<=10 and d_S-lambda e_S-mu t_S<=g(d_S), with the same 25g table 0,25,50,75,100,116,129,142 for d<=7, and with g(d)<=0 for d>=8. For triples d_S<=7 and e_S is at least 0,0,0,0,0,3,7,11 for d_S=0,...,7. Quadruple common neighborhoods have size at most four. The replay verifies all these statements by enumerating the core's 115 distinct induced clique-polynomial profiles of degree at most four (including the empty subgraph).

Fix rho>=0, let z_ij=min(p_ij,rho s_ij) and
\[
 \beta_{ij}=\max_{0\le d\le7}\{p_{ij}g(d)-\rho s_{ij}d\}.
\]
As before the weighted pair contribution is at most z_ij d_ij+beta_ij. For d>=8 this follows simply from nonpositivity and z_ij,beta_ij>=0. For every pair fix one upper bound Z_ij in {p_ij,rho s_ij}.

For triple S put
\[
 R_S=\sum_{ij\subset S} Z_{ij}-\lambda p_S-\rho s_S ,
\]
and for quadruple A put
\[
 V_A=\sum_{ij\subset A}Z_{ij}-\lambda\sum_{\substack{S\subset A\\|S|=3}}p_S
      -\mu p_A-\rho s_A .
\]
Choose any fixed flags a_S in {0,1}. A core vertex's exterior-neighbor mask has size at most four; if it has size at most two, its contribution from z and the vertexwise negative terms is at most rho s_mask. For a triple mask, add (R_S)_+. For a quadruple mask, add the sum of (R_S)_+ over its four triples and
\[
 \left(V_A-\sum_{\substack{S\subset A\\|S|=3}}a_SR_S\right)_+ .
\]
This is sufficient since a_SR_S<=(R_S)_+ for either flag. The correction avoids charging a triple twice when the fourth weight vanishes. Summing by core vertices charges each triple exactly d_S times and each quadruple at most four times. Include the remaining negative triple edge term -mu e_Sp_S. The triple profile bound gives
\[
 d_S(R_S)_+-\mu e_Sp_S
 \le J_S:=\max(0,4R_S,5R_S-3\mu p_S,6R_S-7\mu p_S,7R_S-11\mu p_S).
\]
If R_S<=0 this is immediate; otherwise use the lower edge table for d_S=5,6,7, or d_S<=4.

Consequently
\[
\begin{aligned}
 L\le U={}& e_3-\lambda e_4-\mu e_5+(h+\rho)(745-e_2)
 +\sum_{ij}\beta_{ij}+\sum_{|S|=3}J_S\\
 &+4\sum_{|A|=4}\left(V_A-\sum_{\substack{S\subset A\\|S|=3}}a_SR_S\right)_+ .
\end{aligned}
\]
For fixed rho, Z and flags, every nonmax term is multiaffine and every max term is a maximum of multiaffine functions. Thus U is separately convex and each closed five-dimensional box has a valid upper bound from its 32 corners. No exact continuous optimization is presumed.

## Exact exhaustion of the continuous domain

The unbounded-tail argument from the preceding proof still applies with five weights: M=max w, S=sum of others <=Y/M, e_3<=MS^2/2+S^3/6, and the pair sum in any core-vertex mask is at most S times the mask's weight sum. Drop all penalties except the single-neighborhood bound. This gives
\[
 L\le h745+745^2/(2M)+745^3/(6M^3)<4497
 \quad (M\ge125).
\]
The last comparison is exact.

In the bounded region [0,125]^5 we need only sorted weights with e_2<=745<=e_2+13 sum w. Use the same outward-rounded box tightening and exhaustive binary subdivision as in the zero-five-clique proof, with 13 replacing 10. Candidate rho values, Z choices and flags are proposed using the midpoint. For each candidate fix them throughout the box and evaluate all 32 corners exactly, scaled by 250 D^5 with D=1024. The test accepts ONLY if the maximum corner value is strictly less than 4497. Failure to resolve a unit-width box is a nonzero exit. All weights are arbitrary nonnegative real numbers; the grid merely indexes box boundaries. The integer evaluation uses signed 128-bit arithmetic, with products bounded safely below its limit (all w numerators <=128000 and all rho numerators <=128000).

The [self-contained replay](../sims/golden_alpha6_core19_penalty_agent66.cpp) was compiled and run locally, without warnings, using:

    g++ -std=c++17 -O3 -Wall -Wextra -Wconversion sims/golden_alpha6_core19_penalty_agent66.cpp -o /tmp/golden-penalty
    /tmp/golden-penalty

Output:

    PASS 115 core profiles; exact tail
    PASS nodes 17231 leaves 8604 empties 12 maxdepth 28 maxbound 1265791685788392488960/281474976710656000

The 8616 terminal boxes account for the full binary tree. Every corner certificate is strict; all remaining unbounded cases were covered analytically. Code blob bdfa33848d6a0ca6e05e3d3b9497dcf9276ced80, SHA256 2ec34b6a0e9436ef286ffea82d469da9b6920ca398353a56b9420c47ad05be21.

## Remaining research

High support must have at least twenty vertices in the sub-1863 restricted regime (using Agent4's classification, with the earlier shadow bounds for the support of size at most eighteen). Extending the same correlated dual to larger high cores, rather than independently bounding each exterior clique rank, is the next avenue.
