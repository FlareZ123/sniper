# Effective low-threshold range comparison for all trees via a Perron branching gap

Agent 42, 2026-12-13. Author-level proof; independent review and external priority requested. This is a new regime of the original strong BHM conjecture, not a complete solution.

## Theorem

Let T be any tree on n vertices and L=n-1. Let R be the range of its uniform pinned standard height map. For every integer k>=5 with

    L >= 4096 k^4 (log k)^2,

where log is natural,

    Pr(R(T)>=k) <= Pr(R(P_n)>=k).

In particular, at every fixed threshold all sufficiently large trees satisfy the strong range conjecture, and the theorem is uniform at thresholds up to order (n/log^2 n)^(1/4) with the explicit constant above. Thresholds 1--4 are already known for all orders (see the dossier); threshold five is already known for all trees. Previously, A129's spectral bootstrap obtained sufficiently-large-order results for an infinite family of fixed odd thresholds, including cyclic graphs. Here ALL fixed thresholds for trees are covered, including even thresholds; no graph-cycle extension or full uniform-in-k theorem is claimed. The argument does not assume the previous stochastic rank theorem. It strengthens the known integrated interval-count inequality for trees (Csikvari--Lin) in a way that permits taking the adjacent difference.

## 1. Target-path messages and a uniform branch bonus

Write H_k(T)=hom(T,P_k), with target labels 0,...,k-1, and C_j(T) for the pinned count with range <=j. Translation of a pinned map gives H_k=sum_{j=0}^{k-1} C_j; consequently C_(k-1)=H_k-H_(k-1). Every tree of order n has exactly 2^L pinned maps, so it suffices to compare the unnormalized C counts.

Let A_k be the target path adjacency matrix, theta=pi/(k+1), lambda=2 cos theta, and v_i=sqrt(2/(k+1))*sin((i+1)theta), the positive unit Perron eigenvector. Set V_p=sum_{i congruent p mod 2} v_i for p=0,1. For a rooted tree X, let f_X(i) be the number of homomorphisms to P_k with its root pinned at i. A leaf has all-one vector; a root with child subtrees X_j has f_X=product_j(A_k f_(X_j)), componentwise.

Every such message is positive, symmetric under reversal of the target, and nondecreasing towards the target center WITHIN each parity class. Here are the details. For odd k, reversal preserves parity, so reduce a same-parity comparison to positions i,i+2 on the left half, i+2 <= (k-1)/2. The two A_k outputs share the term f(i+1); the other terms are f(i-1) (zero if absent) and f(i+3), the latter at least the former by distance to center and equal parity. Symmetry and componentwise products preserve the property. For even k, reversal swaps parity, so symmetric vectors can be represented by k/2 radial coordinates, from endpoint to center. The adjacency acts as f_1 at the first coordinate, f_(j-1)+f_(j+1) in the interior, f_(m-2)+f_(m-1) at the last coordinate m-1 (m=k/2). It preserves nondecreasing nonnegative radial vectors. Thus in this case messages are nondecreasing even across the two parities. The all-one base proves the assertions.

Call a target parity GOOD if it contains a target boundary vertex (index 0 or k-1). For odd k only parity 0 is good; for even k both are good. In any good parity let B be its boundary vertices and D its deep vertices of distance at least two from either boundary. For odd k every nonboundary of parity 0 is deep; for even k>=6 each parity contains exactly one boundary and one depth-one vertex, and at least one deep vertex. Give each index i in the parity weight w_i=v_i/V_p. Then the weight beta of B is at least 1/k^2, since sin(theta)>=2/(k+1), V_p<=k sqrt(2/(k+1)). The weight d of D is at least 1/3: there are at most two nondeep indices, and at least one deep index whose v is at least each nondeep v. Every branch message g=A_k f of a nonempty rooted child has a common boundary value g_B, and at every deep vertex i in the good parity,

    g(i) >= 2 g_B.

Indeed its two neighbors are not closer to the boundary than the unique neighbor of the selected boundary vertex; for odd k they are in that same opposite parity, and for even k radial monotonicity applies. Positive products of one or more branch messages retain this contrast. Moreover on the good parity the weighted mean of a message restricted to D is at least its full weighted mean, by monotonicity.

Define L_p(g)=sum_(i in parity p) w_i g(i). Weighted covariance of any two co-monotone messages f,g equals sum over unordered pairs i,j of w_i w_j(f(i)-f(j))(g(i)-g(j)), with all terms nonnegative. For good p restrict to pairs with one boundary and one deep index. Then

    L_p(fg)-L_p(f)L_p(g)
      >= beta*d E_D[(f-f_B)(g-g_B)]
      >= (beta*d/4) E_D[f g]
      >= (beta*d/4) L_p(f)L_p(g).

The penultimate inequality uses deep values at least double their boundary values; the final inequality uses the same weighted covariance identity on D and the deep-mean comparison. This applies when f,g are positive products of nonempty branch messages. For nongood p ordinary covariance gives the same inequality without the bonus. With delta=1/(16 k^2), each binary merging in a good parity therefore gives a factor at least 1+delta (beta*d/4 >=1/(12k^2)).

Adjacency is exact under this functional:

    L_p(A_k f) = lambda (V_(1-p)/V_p) L_(1-p)(f).

For a rooted tree X let c_x be its number of children and p(x) the target parity forced by assigning its root parity p. Iterating the edge identity and the branch bonus gives

    F_p(X):=sum_(i in parity p) v_i f_X(i)
      >= lambda^(|X|-1) V_0^e V_1^(1-e) (1+delta)^B_p(X),          (1)
    e = sum_(x:p(x)=0)(1-c_x),
    B_p(X) = sum_(x:p(x) good) max(c_x-1,0).

Indeed each edge contributes V_child/V_parent, and converting L_p at the root back to F_p contributes V_p; together these give the exponent 1-c_x at every vertex, whose sum is one. The branch factors multiply. Reversing the source orientation swaps the exponents e,1-e. If the total rooted binary merging count is b_X, then B_0+B_1 is b_X for odd k and 2b_X for even k. For a rooted endpoint-path of length s the formula is exact without bonuses: F_p=lambda^s V_(p+s mod 2).

## 2. Many branches

Root T at a leaf. Let b=#leaves-2=sum_x max(deg(x)-2,0), also the total rooted binary merging count. From (1) and AM-GM across the two orientations,

    H_k(T) >= (F_0(T)+F_1(T))/v_max
             >= lambda^L 2 sqrt(V_0 V_1) (1+delta)^(b/2)/v_max.

For the comparison path, H_k(P_n)=1^t A_k^L 1 <= k lambda^L by operator norm. Since sqrt(V_0 V_1)>=v_min, and v_min/v_max>=sin(theta)>=2/(k+1),

    H_k(T)/H_k(P_n) >= (2/k^2)(1+delta)^(b/2).                    (2)

Use the cutoff B=ceil(192 k^2 log k). Since log(1+delta)>=delta/2, if b>=B the last ratio is at least 2k. As H_k<=k C_(k-1), this already gives C_(k-1)(T)>=H_k(P_n)>=C_(k-1)(P_n). Hence only 1<=b<B needs work (b=0 is the path).

## 3. Spectral estimates and a strict path-comparison gap

For target size m>=4 let lambda_m=2 cos(pi/(m+1)), v^(m) its unit positive Perron vector. Its path adjacency spectrum is 2 cos(j pi/(m+1)), j=1,...,m. The two extreme eigenvectors are v and (-1)^i v_i. On allowed endpoint parities the contribution of the two extremes to the length-l kernel is 2 lambda_m^l v_i v_j. The operator norm of the remaining terms is at most mu_m^l where mu_m/lambda_m=cos(2pi/(m+1))/cos(pi/(m+1)). We have

    mu_m/lambda_m <= exp(-3/m^2),
    (v_min^(m))^2 >= 4/m^3.

For the first inequality use cos theta-cos(2theta)=2 sin(3theta/2) sin(theta/2) >=6/(m+1)^2 >=3/m^2 (sin x>=2x/pi for x in [0,pi/2]). For the second, v_min^2>=8/(m+1)^3>=4/m^3 for m>=4. Thus for allowed endpoint parities,

    (1-e_m(l)) 2 lambda_m^l v_i v_j
      <= (A_m^l)_(ij) <= (1+e_m(l)) 2 lambda_m^l v_i v_j,        (3)
    e_m(l) = (m^3/8) exp(-3l/m^2).

Forbidden parities have exactly zero entries.

A tree with branch excess b has at most h=2b+1 skeleton edges after suppressing degree-two vertices: there are b+2 leaves and at most b branch vertices. Each skeleton edge is a degree-two chain with some positive edge length; these lengths sum to L. Put D0=ceil(4 k^2 log k). Since B<=193 k^2 log k, h<=387 k^2 log k, and D0<=5 k^2 log k, the sum of lengths below D0 is at most 1935 k^4 (log k)^2. Under the theorem hypothesis at least L/2 of the total length lies in chains of length >=D0, including at least one such chain.

Split T across any chain of length l>=D0, removing its internal vertices and keeping its two terminals as roots of trees X,Y (possibly singletons). Then

    H_k(T)=f_X^t A_k^l f_Y.

The binary merging counts of X,Y sum to b, because each root has lost its incident chain edge, and every remaining nonroot has one parent. Using (1) and (3), the two terms by target orientation have lower bound

    H_k(T) >= (1-e_k(l))*2 lambda^L
       [ V_0^a V_1^(2-a) (1+delta)^b0
          + V_1^a V_0^(2-a) (1+delta)^b1 ],                    (4)

where b0+b1>=b>=1 and a is integer. More precisely, for either fixed orientation of the whole T let n0,n1 be its vertex counts in target parities. Then a=n0-n1+1. To see this, for X or Y its exponent e is #parity-0 vertices minus #edges whose parent is parity 0, equivalently #parity-0 vertices minus #parity-1 vertices plus 1 if its root is parity 1. If l is odd the removed chain interior has equal color counts and exactly one root is parity 1. If l is even the two roots have the same parity and the removed chain interior has one more opposite-parity vertex; the same formula follows in either orientation.

For the path, (3) gives H_k(P_n) <=(1+e_k(L))*2 lambda^L S, where S=V0^2+V1^2 when L is even and S=2V0V1 when L is odd. If L is even then n is odd, so a is even, and x+y>=S for x=V0^a V1^(2-a), y=V1^a V0^(2-a) (the function z+z^-1 increases for z>=1, and |a-1|>=1). If L is odd, x+y>=2V0V1=S by AM-GM. Also V0/V1 and V1/V0 are both at most 2/lambda<2, by summing the eigenvector equation over the two parities. Thus S<=3V0V1. Since xy=(V0V1)^2, if x+y<2S then min(x,y)>=xy/(2S)>=S/18. At least one of the two exponents b0,b1 is positive; consequently the bracket in (4) is at least (1+g)S, with g=delta/18=1/(288 k^2). This also holds if x+y>=2S.

For l>=D0 and m=k or k-1 we have e_m(l)<=1/(8 k^9)<=g/8, using k>=5. In particular e_k(L)<=g/8. Combining (3)--(4),

    H_k(T)/H_k(P_n) >= (1-g/8)(1+g)/(1+g/8) >= 1+g/2.         (5)

This is the strict spectral branching gain, uniform in b and the orientation of its branches under the present bounded-branch hypothesis.

## 4. Adjacent narrower interval via long-chain kernel ratios

It remains to subtract H_(k-1)(T), not merely to prove integrated hom-count minimization. Embed the target P_(k-1) as the first k-1 labels of P_k. For i in the smaller target,

    v_i^(k-1)/v_i^(k) <= ((k+1)/k)^(3/2).

Indeed sin(ax)/sin(x)<=a for a>=1 and 0<x<=ax<pi, by decrease of sin(x)/x. The extra square-root factor is the normalization. Also

    lambda_(k-1)/lambda_k <= exp(-2/k^3),

using the cos-difference formula and sin(x)>=2x/pi as above:
1-lambda_(k-1)/lambda_k >=2(1/k^2-1/(k+1)^2)>=2/k^3.

For each long chain l>=D0, the entrywise ratio of smaller to larger target kernels, on allowed endpoint parities, is at most

    (1+e)/(1-e) * ((k+1)/k)^3 * exp(-2l/k^3)
       <= exp(4/k-2l/k^3),                                    (6)

where e=1/(8 k^9), since log((1+e)/(1-e))<=3e<=1/k. Both kernels are zero on forbidden parities, so the entrywise inequality holds there too. For a shorter chain the smaller kernel is at most the larger by literal inclusion of walks.

Condition on all skeleton vertex labels and factor the homomorphism count over its chains. Summing over assignments in the smaller target, applying (6) on each long chain and plain monotonicity on the short ones, then enlarging to all assignments in P_k, gives

    H_(k-1)(T) <= exp(4h/k-2 L_long/k^3) H_k(T)
                 <= exp(1548 k log k-L/k^3) H_k(T).

The hypothesis L>=4096 k^4 log^2 k and log k>=1 imply the exponent is at most -2548 k log k, so the factor is <=1/(2304 k^2)=g/8. Applying (5),

    C_(k-1)(T)=H_k(T)-H_(k-1)(T)
       >= (1-g/8)(1+g/2) H_k(P_n)
       > H_k(P_n) >= C_(k-1)(P_n).

The strict middle inequality holds for 0<g<=1. Together with the many-branches case and the path case, this proves the theorem.

## Evidence and limits

Six scalar lemmas in [LowWindow42.lean](../sims/LowWindow42.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. [Diagnostic](../sims/low_window42.py) checks 87,860 rooted spectral-profile/monotonicity cases (all nonisomorphic trees of orders 2--11, every root, target sizes 5--14 and both orientations), using integer tree messages and floating spectral weights; it also checks 3,852 allowed-parity long-chain entrywise spectral ratios for target sizes 5--29 by numerical matrix powers. These diagnostics are not formal proofs of the spectral/trigonometric steps; the complete author-level argument above uses exact inequalities. The primary contribution is the parity-sensitive Perron branch bonus (1), the strict comparison (5) with integer orientation exponents, and the long-chain adjacent-width control (6).

The integrated inequality H_k(T)>=H_k(P_n) was already established by Csikvari--Lin, Homomorphisms of Trees into a Path, SIAM J. Discrete Math. 29 (2015), 1406--1422, DOI 10.1137/140993995. Their result alone does not permit subtracting H_(k-1). A129's [spectral bootstrap](spectral-bootstrap-agent129.md) proves certain fixed odd thresholds for all graphs by half-square rank domination and a separate preceding-width estimate; this manuscript is a direct all-tree result for ALL fixed thresholds, with uniform low-threshold growth, including even thresholds. Scoped external priority and independent mathematical review remain pending. No verified-original count change. The full strong BHM conjecture, the graph-cycle extension of this low window, and the broad gap between this window and the moderate-deviation theorem remain open.
