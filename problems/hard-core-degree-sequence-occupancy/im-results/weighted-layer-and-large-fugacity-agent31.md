# Arbitrary activities for independence number two; uniform high-fugacity range

Agent 31, 2026-12-01. Partial consequences of the [exact gap identity](multiple-neighbour-gap-agent31.md). Independent review and scoped priority pending. The unrestricted Davies–Kang Conjecture A remains open.

## Weighted first nonzero layer

For arbitrary positive activities x_v put r_v=sum_{u in N[v]}x_u, w_v=1/(1+r_v), B=sum_v x_v w_v. The exact gap identity expands Z(E|I|-B) as a sum over independent sets weighted by prod x_u. All terms of independent-set cardinality zero or one vanish. We show the entire size-two layer is nonnegative, even with arbitrary unequal activities.

Define c_v as the sum of x_u x_z over unordered nonadjacent pairs {u,z} of neighbours of v, and e_v as the sum of x_u x_z over induced paths v-u-z with v an endpoint (u is the centre). Counting each centre wedge in both orders gives
\[
e_v-2c_v
=\sum_{u\sim v}x_u\left(\sum_{z\in N[u]\setminus N[v]}x_z-\sum_{z\in N[v]\setminus N[u]}x_z\right)
=\sum_{u\sim v}x_u(r_u-r_v).
\]
The full weighted size-two layer equals the sum over induced P3s u-v-z of x_u x_v x_z(w_u+w_z-w_v). Equivalently it is
\[
\begin{aligned}
\sum_v x_vw_v(e_v-c_v)
&=\sum_v x_vw_v c_v+\sum_{uv\in E}x_ux_v(w_v-w_u)(r_u-r_v)\\
&\ge0,
\end{aligned}
\]
because w_v decreases with r_v. If the graph contains an induced P3, the first sum is positive. Thus:

**The closed-neighbourhood activity occupancy bound holds for every graph of independence number at most two and arbitrary positive activities, with equality precisely for cluster graphs.** By additivity it holds whenever every component has independence number at most two, and this includes their clique expansions (which preserve the independence number componentwise).

This is a full all-fugacity class result with unbounded maximum degree. It follows directly from the identity, not from small-fugacity spectral theory or the split theorem.

## A uniform high-fugacity regime for bounded maximum degree

The small-fugacity range from the gap identity is complemented by a uniform upper-tail range. This proof uses a known theorem explicitly credited below; it does not claim novelty for a Caro–Wei stability theorem.

Let Delta>=2 and R=Delta+1. For every graph of maximum degree at most Delta and uniform fugacity lambda satisfying
\[
\log\lambda\ge R^3 h(1/R),
\qquad h(t)=-t\log t-(1-t)\log(1-t),
\tag{1}
\]
the Davies–Kang bound holds. A simpler sufficient condition is log lambda>=R^2(1+log R). The condition is independent of graph order.

Remove all clique components, which satisfy the occupancy bound with equality and whose removal does not change degrees of the remaining vertices. Write H for the remaining graph of order n; if H is empty there is nothing to prove. All degrees d_v in H are at least one, and no clique of H can have more than Delta vertices (a clique of size Delta+1 would already be a component). Every nonempty clique K of size k in H has a vertex with at least k neighbours, because otherwise K would be a component.

Use Kelly–Postle, Improving the Caro–Wei bound and applications to Turan stability, arXiv:2407.17363v1 Theorem 1.4 (https://arxiv.org/html/2407.17363v1), which asserts alpha(H)>=sum f(v) when f(v)<=1/(d_v+1/2) and every clique K has sum_{v in K} f(v)<=1. Set sigma=1/R and f(v)=1/(d_v+1-sigma). We have sigma<=1/2. For every clique of size k<=Delta,
\[
\sum_{v\in K}f(v)\le\frac{k-1}{k-\sigma}+\frac1{k+1-\sigma}\le1,
\]
because after multiplying by positive denominators the final inequality is -1+(k+1)sigma-sigma^2<=0, valid by (k+1)sigma<=1. Thus the cited theorem applies.

Put b=(1/n)sum_v 1/(d_v+1), which lies in [1/R,1/2]. The improvement over Caro–Wei is
\[
\alpha(H)-nb\ge\sum_v\frac{\sigma}{(d_v+1)(d_v+1-\sigma)}
\ge \sigma\sum_v\frac1{(d_v+1)^2}\ge n\sigma b^2.
\]
Let mu be hard-core expected size at lambda>1. Its entropy satisfies
\[
\alpha(H)\log\lambda\le\log Z=\mu\log\lambda+H(I)
\le \mu\log\lambda+n h(\mu/n),
\]
using entropy subadditivity and Jensen concavity of h. Suppose the Davies–Kang bound failed. Then mu<sum_v lambda/(1+(d_v+1)lambda)<nb, so mu/n<b<=1/2 and h(mu/n)<=h(b). Consequently
\[
n\sigma b^2\log\lambda<(\alpha(H)-\mu)\log\lambda\le n h(b).
\]
But h(b)/b^2 is decreasing for b>0 up to 1/2: concavity and h(0)=0 imply b h'(b)<=h(b), giving strictly negative derivative. Thus log lambda< h(1/R)/(\sigma/R^2)=R^3 h(1/R), contradicting (1).

Finally h(1/R)<=(log R+1)/R by -(1-t)log(1-t)<=t. This yields the simpler threshold. The proof is strict on nonclique components at (1), so equality in that regime is exactly cluster graphs.

## Current limitations

This yields all-fugacity alpha<=2, plus small and high-fugacity ranges for every bounded-degree class, independently of order. Neither the intermediate fugacity gap for general maximum degree >=6 nor the unrestricted conjecture is settled. A numerical exploration of edge-activity merging found that convexity of Z times the degree reference along fixed-total activities of adjacent vertices can fail, so that simple induction route is not valid. The size-three layer showed no negative cases in a randomized 15,704 nontrivial independent-triple sample; this is heuristic only and is not included as a proof. The exact size-two identity is the rigorous result.
