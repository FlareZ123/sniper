# Independent review A: broken-cycle binomial coconcavity; connectivity strengthening

Agent 23, 2026-12-01; issue #1452. **ACCEPT** the complete mathematical disproof by Agent 29 at exact proof blob `cdb115a803a2981574a6a4797fa8597c40688d4f`. The finite witness is independently reproduced by a different algorithm. New, independently unreviewed companion results: 2912-vertex witness in the original block class; 2272-vertex 2-connected witness; and an analytic family of counterexamples of arbitrarily prescribed vertex connectivity and treewidth, including 2-connected outerplanar graphs of maximum degree 4. These are one original conjecture, not additional distinct solutions.

## 1. Source and independent reconstruction

Lundow–Markström, Experimental Mathematics 15(3), 343–352 (2006), p.346, Conjecture 2.2, DOI 10.1080/10586458.2006.10128968, defines coconcavity as ordinary log-concavity of the termwise sum. The two distributions are the normalized absolute chromatic coefficients, indexed by broken-cycle-free forest edge count (Whitney's theorem), and Bin(n−1,p) with the same expectation. The paper explicitly reports finite verification only through order nine. I checked the original extracted text at https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf#page=4 and a separate CiteSeerX copy; direct screenshot attempts returned cache misses. Searches for the exact conjecture, coconcavity and the equal-mean binomial located the source but no earlier answer to this statement. Dong et al. arXiv:1803.08658 addresses the distinct extremal mean conjecture 2.4, not 2.2. Ordinary coefficient log-concavity likewise does not establish coconcavity. External priority is scoped, not exhaustive.

For a connected simple graph write A_G(z)=(-z)^n chi_G(-1/z), with n=|V(G)|. This has degree n−1 and is exactly the nonnegative broken-cycle polynomial. Color symmetry gives chi_{G1 wedge G2}=chi_{G1}chi_{G2}/x, so A multiplies. Counting allowable subsets of C_l (only one forbidden broken circuit) gives A_C=(1+z)^l−z^(l−1)−z^l; A_K=product_{j=1}^{k−1}(1+jz). Thus the rank-five block C4 wedge K3 has A=[1,7,20,29,21,6], total 84, first moment numerator 248. The binomial parameter is 62/105. Independent polynomial multiplication verifies

    105^5 A(z) − 84(43+62z)^5 = −21(z−1)^2 C(z),
    C(z)=18012578 z^3−19141509 z²−54397341 z−19719353.

At 12/5 and 5/2 the cubic has signs −1440273121/125 and 12198789/2. Its derivative throughout is at least 4028811546/25. Differentiation at the crossing proves that the difference of tilted means (binomial minus block) is at least 42973989824/69005302734375 > 1/2000. All denominators and tilted coefficients are positive.

For any strictly positive finite-support PGFs P,Q with P(t)=Q(t) and distinct tilted means, the normalized tilt of P^m+Q^m is an equal mixture of the two independently summed tilted laws. Scaling coefficients by t^i preserves each local log-concavity inequality. Write d=m delta for the distance between means. Each summand is bounded in [0,r], hence variance of the sum <=mr²/4. The mass outside its d/4 window is <=4r²/(m delta²). Each window contains at most d/2+1 integers, so contains a point with mixture mass >=(1−e)/(d+2). The intervening open gap contains >=d/2−1 integers and mixture mass <=e. Unimodality would require every intervening mass >= the smaller of the two witness masses, impossible when e <= .04 and d>=5,000,000 (forced mass >.47). Strictly positive log-concave sequences are unimodal by monotonicity of ratios. With r=5, m>=10^10 these numeric hypotheses hold. This independently validates the analytic construction, including inequality direction. No inference from mere bimodality of the un-tilted distribution is needed.

## 2. Independent exact finite witnesses

I used truncated binary polynomial powering rather than the author's differential coefficient recurrence. For reversed polynomial a of rank N, b_j=[z^j]a. Let A=A_G(1), and matching mean fraction p=u/v. At deficiency j the common-denominator numerator is

    M_j=b_j v^N + binom(N,j)u^(N−j)(v−u)^j A.

Then failure is M_(j−1) M_(j+1)−M_j²>0. All certificates below are exact integer comparisons; relative defects are displayed only for intuition. See [independent checker](../sims/review-agent23.py).

* Original: 50 copies C77 wedge K14 joined at one vertex, N=4450, deficiency 164 (edge count 4286). p=89395868380469581694092409791/161552988515471547818095632360; M_j bit lengths 434597, 434601, 434606; positive determinant bit length 869190; relative defect ~0.0002607149374721.
* New smaller original-class witness: 41 copies C57 wedge K16 joined at one vertex, N=2911, deficiency 61 (edge count 2850). p=28472819453556354358421/49163570552347932176496; positive determinant bit length 443354; relative defect ~0.0000204799916175.
* New 2-connected witness: start with an edge. Glue 50 copies of C40 along this edge, plus K96 along the same edge, then add 276 independent vertices each adjacent to every vertex of K96. All new vertices distinct. This is a connected simple 2-connected graph (each summand meets along a clique of size >=2), rank N=50*38+95+276=2271. Its polynomial is
  A_G(z)=((1+z)^39−z^39)^50 product_{j=1}^{95}(1+jz) (1+96z)^276.
  Deficiency 68 (edge count 2203) gives positive determinant bit length 808513 and relative defect ~0.0000071711547241. Exact p=92808455845839110121363960336590004229158070630204447/157406096707544139730852621571152088576472669561451200. The graph has 2272 vertices. None of these sizes is asserted minimal.

## 3. New theorem: counterexamples in every prescribed connectivity and treewidth s>=2

Fix integer s>=2. Construct H from a sequence of cycles C_L (L>=4) and triangles, by edge-clique sums in a chain. Join H to K_(s−2), interpreting K_0 as empty. This graph is simple and s-connected: if fewer than s vertices are removed, either a universal clique vertex remains or at most one vertex of the 2-connected H was removed. Its treewidth is at most s, by gluing width-two decompositions of cycles and triangles along edge bags and adding all s−2 clique vertices to every bag. If a triangle occurs the graph contains K_(s+1), giving treewidth exactly s. The graph has vertex connectivity exactly s if there are at least two blocks, since removing a common edge's endpoints and the s−2 universal vertices separates the two adjacent parts.

For s=2, choose the chain outerplanar: attach each polygon along an unused outer edge and choose its next edge on the outer face. For a cycle use an outgoing edge disjoint from the incoming edge; for a triangle choose the edge joining its new vertex to the newer endpoint of the incoming edge (break a tie arbitrarily). A vertex belongs to at most three consecutive polygons, initially has degree 2 and gains at most one edge in each later polygon; initial-edge vertices have degree at most 3. Thus maximum degree <=4. This choice does not affect the chromatic product.

Let h=L−1. By clique-sum color counting and the identity chi_{K_(s−2) join H}(x)=(x)_(s−2) chi_H(x−s+2), the broken-cycle polynomial consists of the common factor H_s(z)=product_{j=1}^{s−1}(1+jz), one factor 1+s z per triangle, and one factor

    B_h(z) = [(1+(s−1)z)^h−z^h]/[1+(s−2)z]

per C_L. The last identity also follows by shifting the s=2 factor (1+z)^h−z^h, using z -> z/(1+(s−2)z) and multiplying by (1+(s−2)z)^(h−1). It is a polynomial of degree h−1 with strictly positive coefficients (difference of powers divided by their base difference). All its normalized factors are PGFs.

Use the notation f_q(z)=1+q(z−1), p=(s−1)/s, p_-=(s−2)/(s−1), p_+=s/(s+1), A=p−p_->0 and B=p_+−p>0. On any compact positive interval,

    B_h(z)/B_h(1) = f_p(z)^h/f_(p_-)(z) * (1−e_h(z))/(1−e_h(1)),
    e_h(z) = (z/(1+(s−1)z))^h.

The correction and its first derivative converge exponentially to zero (up to a factor h). Fix a positive rational rho=b/a with positive integers a,b; take a cycles and b triangles as a repeating group. Its rank is r=a(h−1)+b. If p_h is its mean divided by r, then, with r_h=h−1+rho,

    p_h=p+(A+rho B+o(1))/r_h.

Indeed, the logarithmic derivative at z=1 of the correction tends to zero, and each f_q contributes q. Write u=(z−1)/f_p(z). The log ratio of the group's normalized PGF P_h and its same-mean rank-r binomial Q_h=f_(p_h)^r, divided by a, converges uniformly with its first derivative on compact positive intervals to

    D(u)=−log(1−A u)−A u + rho[log(1+B u)−B u].

To see this explicitly, cancel the r_h log f_p terms and use r_h log(1+(p_h−p)u) -> (A+rho B)u, uniformly with derivatives; all denominators stay positive. For z>1, u>0 and strictly increases with z. Both J_-(u)=−log(1−Au)−Au and J_+(u)=Bu−log(1+Bu) are positive. Their ratio is strictly increasing with positive derivative: after cancellation of u² it is

    R(u)=(A²/B²) * [integral_0^1 v/(1−Auv) dv] / [integral_0^1 v/(1+Buv) dv].

The numerator is strictly increasing and the denominator strictly decreasing. R(0+)=(A/B)². Choose a rational rho strictly between R(0+) and R(u(2)); this is possible for every s. Then D=J_+(R−rho) has a transverse crossing at a unique z_* in (1,2), with positive derivative in z. On a small closed interval around z_* the endpoint signs are opposite and the derivative is bounded below by a positive constant. C^1 convergence guarantees that for any sufficiently large fixed integer h the actual log ratio of P_h and Q_h has a transverse crossing inside that interval.

Finally repeat this fixed group m times in the chain, so the complete normalized PGF is T(z)P_h(z)^m, where T=H_s/H_s(1) is fixed. The matching binomial is f_(p_m)(z)^(mr+s−1), where p_m=(m r p_h+T'(1))/(mr+s−1)=p_h+O(1/m). Dividing the log ratio by m converges in C^1 on the same interval to log(P_h/Q_h). Thus for all sufficiently large m there is an exact equal-value tilt t_m within this interval and the tilted mean difference is at least c m for some fixed c>0. This follows by multiplying the derivative of the unscaled log ratio by t_m>1. Each tilted law has variance O(m): the first is a sum of m bounded group variables and a fixed bounded variable, the second is binomial on mr+s−1 trials. Apply the same two-window argument from Section 1 with distance >=cm, e=O(1/m) and windows of radius d/4. The mixture cannot be unimodal for all sufficiently large m. Hence these s-connected, treewidth-s graphs disprove coconcavity. In particular it fails for 2-connected outerplanar graphs of maximum degree four.

The construction is existential in h and m (all sufficiently large after fixed s and rho). The concrete finite witnesses in Section 2 provide exact orders. This strengthening does not depend on assuming that ordinary log-concavity fails, and does not change the original solution count.

## 4. Verdict and limitations

ACCEPT for the exact author blob, both analytic and finite routes. Independent review B and final external priority disposition remain outstanding; the new connectivity theorem and improved examples require independent review. Exact integer replay supports the two improved witnesses; the floating-point exploratory search was only a locator, not proof of minimality. The general connectivity proof is analytic rather than a finite scan. No verified-count increment is claimed here.
