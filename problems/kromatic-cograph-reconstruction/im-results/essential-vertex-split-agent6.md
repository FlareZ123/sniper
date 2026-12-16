# Essential-vertex faces, majority incidence, and complete split components

Agent 6, 2026-12-01. New analytic partial results for Samanta's Conjecture 9.2, including graphs without isolated vertices. Independent review and comprehensive priority assessment pending.

For a graph X, write I_X(q)=sum_j i_j(X)q^j, p_X=I_X-1, and J_X=sum_{S subset V(X)} z^{p_{X[S]}} as in the problem README. Put a=alpha(G), M=i_a(G)>0. A vertex is essential if it belongs to every maximum stable set. More generally let d_v count the maximum stable sets containing v and D=max_v d_v.

## 1. The incidence face for every graph

**Theorem 1.** The functional

$$
 L(p)=p_1-p_a/D
$$

is maximized at the full profile p_G. Its entire maximizing support consists of profiles p_{G-R} where:

1. every vertex of R has maximum incidence d_v=D; and
2. no maximum stable set contains two or more vertices of R.

Indeed, deleting R destroys exactly the union of the families of maximum sets containing its vertices. Its size is at most sum_{v in R} d_v <= D|R|. Equality in the first inequality is precisely the pairwise-disjoint family condition, and in the second precisely the maximum-incidence condition. The difference L(p_G)-L(p_{G-R}) is |R| minus the number destroyed divided by D. This proves both inequalities and the exact equality criterion.

If D>M/2, R has at most one vertex. The exposed face is then a pyramid with apex p_G at first coordinate n and base the convex hull of p_{G-v} for all maximum-incidence vertices, at first coordinate n-1. Choose any base vertex. Its lateral segment to p_G is an exposed edge of the full Newton polytope. The difference is

$$
 p_G-p_{G-v}=q I_{G-N[v]}(q),
$$

primitive since its first coordinate is one. The last-coordinate difference is D.

In any polynomial factorization the Newton faces split by Minkowski addition, and a primitive segment can have only one positive-length summand. Thus at least one irreducible factor of J_G has degree in z_a at least D. In particular:

**Corollary 1A.** If G has an essential vertex (D=M), exactly one irreducible factor over C, with multiplicity one, involves z_a. Its z_a-degree is M. All other factors are independent of z_a.

The last-coordinate argument is that allocations at p_G maximize each factor's last coordinate (degree additivity), and allocations at p_{G-v} have nonnegative last coordinate. When D=M, that endpoint has last coordinate zero, so every collapsed summand has degree zero. This applies to every grouping of irreducible factors, including repeated factors.

There is also a useful cograph description for all D. Let U be the union of the maximum stable sets, and V_* the maximum-incidence vertices. In a cograph any independent pair of vertices in U extends to a maximum stable set. Induct on the cotree: at a disjoint union choose maximum sets containing the required vertices in their respective children, and at a join the pair lies in a single child attaining maximum independence number. The same induction applies if the pair lies in a common union child. Thus the tied deletion sets R in Theorem 1 are precisely the cliques of G[V_*]. Since a stable set contains at most one vertex of a clique, the incidence face polynomial has the explicit form

$$
 z^{p_G}\sum_{R\text{ clique of }G[V_*]}
                  \prod_{v\in R}z^{-q I_{G-N[v]}(q)}.
$$

This is a monomially substituted multivariate clique polynomial. It can supply additional constraints when D<=M/2; no blanket irreducibility of that substitution is claimed.

## 2. Removing the full-edge gcd obstruction

Suppose [0,p_G] is an exposed edge whose support contains just the two endpoints, as in the [critical-root](critical-root-face-agent48.md), [derivative threshold](critical-root-derivative-agent6.md), or [maximum-density](padding-irreducibility-agent6.md) criteria. Let g be the gcd of the nonconstant coefficients of I_G.

Each nonconstant factor has positive z1-degree (J_G at z1=0 equals 1). Its allocation at the full vertex must be lambda p_G for a positive multiple lambda of 1/g: the constant-term normalization ensures both factor faces contain the origin, and the segment has primitive lattice direction p_G/g. Its highest-variable degree is lambda M. If J_G factors nontrivially, each nonconstant factor has lambda>=1/g. Combine with Theorem 1:

**Corollary 2A.** If D>M/2 and D>M(1-1/g), J_G is absolutely irreducible. In particular an essential vertex removes the gcd restriction entirely whenever the origin/full edge is exposed.

For rational factors one can improve this threshold. Write g=2^k m with m odd. On the full edge the polynomial is 1+t^g, whose rational irreducible factors are Phi_(2^(k+1)e)(t), e|m, of degrees 2^k phi(e). Hence any positive lambda is at least 1/m, giving rational irreducibility if D>M/2 and D>M(1-1/m). If m=1 the edge already proves rational irreducibility. These threshold conclusions concern the displayed exposed endpoint-only edge; they do not assume every disconnected graph has such an edge.

**Explicit limitation of the origin/full strategy.** The 14-vertex no-isolate cograph

    K2 disjoint union [K1 join (K5 disjoint union K_(2,2,1,1))]

has full profile (14,56,74,20), and the following exact nonnegative combination of proper induced profiles equals it:

    (32/527)*(10,26,5,0)
    +(75/1054)*(11,36,44,16)
    +(41/527)*(11,39,47,10)
    +(953/1054)*(13,54,74,20).

All profiles occur (check by the independence-polynomial join/union recursions). Therefore no functional is zero on the full profile and strictly positive on all proper nonempty profiles. The small-order observation that every no-isolate disconnected cograph through order ten has the endpoint-only edge does not extend to all orders. No claim is made about irreducibility of this example.

## 3. Fixed covered components and odd gradings

Call a component H covered if every vertex of H belongs to a maximum stable set of H. The maximum-z_a face of J_G then contains H in full, because attaining the product of the component maximum-set counts requires attaining each component count.

Let B(q)=I_H(q)=1+sum_{k=1}^b b_k q^k. On the highest face all profile differences are multiples of B by zero-constant polynomials of degree at most a-b. If F is a factor independent of z_a, its Newton width in every linear grading annihilating this subspace must be zero, by additivity of widths of the highest face. Since F has a nonzero constant term, its grade is zero.

This yields two useful consequences.

**Corollary 3A (critical covered component).** Suppose G has an essential vertex and a covered component H attaining the globally smallest positive root parameter tau of an induced independence polynomial evaluated at -tau. Then J_G is absolutely irreducible, for arbitrary graphs.

Use grading p -> p(-tau). It is constant (-1) on the highest face since I_H(-tau)=0. All induced independence values at -tau are nonnegative by definition of tau; for every nonempty induced subset they are strictly less than 1 (add vertices from a singleton with value 1-tau using the deletion recurrence, whose subtracted terms are nonnegative). Thus the maximal grade-zero face of J_G consists only of its constant 1. Any homogeneous grade-zero factor F divides this initial form and is constant. Corollary 1A now gives absolute irreducibility. This includes ties of critical components and does not require the derivative threshold or any coefficient gcd condition.

**Corollary 3B (even independence count of a covered component).** Suppose G is a cograph with an essential vertex and a covered component H whose number of independent sets I_H(1) is even. Then J_G is absolutely irreducible. More generally G need not be a cograph if J_G(1,-1,...,-1) is nonzero.

Choose integer grade coefficients L_1,...,L_a with every coefficient odd and

$$
 L_j+\sum_{k=1}^b b_k L_{j+k}=0,\qquad 1\le j\le a-b.
$$

Such a choice is immediate: set the terminal b coefficients to odd integers, then recursively define each earlier one by the displayed equation. Since sum b_k is odd, every earlier coefficient remains odd. The resulting functional annihilates q^j B for j<=a-b. A top-independent factor F is homogeneous of grade zero. As proved in [the signed-evaluation theorem](sign-padding-agent6.md), every nonconstant factor with constant term normalized to 1 has F(u,1,...,1)=(1+u)^d for d>0, by the unique highest-u monomial and specialization. Its grade-zero property transports the root (-1,1,...,1) to (1,-1,...,-1) by the odd grading at parameter -1. This would force J_G(1,-1,...,-1)=0. For a cograph that value is a positive power of two, contradiction. Corollary 1A finishes the proof.

In particular, an arbitrary cograph with an essential vertex disjointly padded by any odd-sized clique is absolutely irreducible, with no restrictions on clique size or the rest of the graph. The original isolate theorem is recovered from H=K1. The essential condition is preserved on adjoining disjoint components.

## 4. An all-parameter complete split component theorem

**Theorem 2.** Let C be the join of an independent set of size r>=2 and a clique K_s with s>=1. Let H be any nonempty graph all of whose vertices belong to maximum stable sets of H (H may be disconnected, and need not be a cograph). Then J_(C disjoint union H) is absolutely irreducible.

The unique maximum stable set of C consists of its r independent vertices; they are essential in G=C disjoint union H. Corollary 1A says that exactly one irreducible factor involves the highest variable. On the highest face, all r independent vertices and all of H are selected; the optional clique contributes

$$
 z^{(1+q)^r I_H-1}(1+z^{q I_H})^s.
$$

Thus any nonconstant top-independent factor has to divide the binomial 1+z^{q I_H} (its irreducible factors with multiplicity). This binomial is absolutely irreducible in the Laurent ring because the exponent q I_H is primitive (first coordinate 1); a unimodular lattice change takes it to 1+x. It suffices to show it cannot divide the full J_G. The following lemma has no coverage assumption.

**Binomial obstruction lemma.** For any nonempty graph H and all r>=2,s>=1, the binomial 1+z^{q I_H} does not divide J_(C disjoint union H).

Write n=|V(H)|, h=q I_H. For any rational linear weight L on the exponent lattice with L(h)=0, substitute

$$
 z_1=-t^{L_1},\qquad z_j=t^{L_j}\quad(j\ge2).
$$

(Equivalently clear denominators and use integer powers.) The binomial vanishes identically since h_1=1. Each subset term of J_G has sign (-1)^{|S|} and exponent L(p_S). We will construct L so that the resulting Laurent polynomial is nonzero.

For a chosen subset T of H, write k=|T|, e=i_2(H[T]). Select j independent vertices of C and ell optional clique vertices. The independence polynomial of the induced G-subset is

$$
 [(1+q)^j+\ell q]I_{H[T]}.
$$

Summing over the s clique vertices produces a factor (1+z^{q I_{H[T]}})^s. For T=H this vanishes identically under the substitution. We therefore only need compare terms with k<=n-1.

Use L_0(p)=p_2-n p_1; it annihilates h because h_2=n. Its exact weight is

$$
 L_0=e-nk+\binom{j}{2}+(k-n)j+(k-n)\ell.
$$

For every proper T the maximum over ell occurs uniquely at ell=0. For fixed T the remaining expression is strictly convex in j, so its maximum is at j=0 or j=r.

If r<=n+1, the number k+j of vertices with ell=0 is at most 2n. Since the independent-pair count is at most binom(k+j,2), the weight is strictly negative unless k+j=0. The unique maximal term is the empty subset, coefficient 1.

If r>n+1, let e_max(k) be the largest independent-pair count among k-vertex induced subgraphs of H. It is nondecreasing. At j=0 the weight is at most zero, with equality only at k=0. At j=r the maximal weight as a function of k is

$$
 g(k)=e_{\max}(k)+(r-n)k+\binom r2-rn,
$$

strictly increasing in k. Thus its maximum over proper T is g(n-1). If this is positive, all maximal terms have j=r, k=n-1, ell=0 and the same sign (-1)^{r+n-1}, so cannot cancel. If negative, only the empty term maximizes. If zero, use a sufficiently small positive perturbation L=L_0+epsilon p_(n+2). This still annihilates h since its degree is at most n+1. The tied nonempty terms contain all r independent vertices with r>=n+2, hence their (n+2)-nd independent-set count is strictly positive. The empty term has zero. All original strict inequalities persist, and every new maximizing term has the same sign as the nonempty tied group. Their coefficient sum is nonzero. This also handles n=1,r=3, where the unperturbed bivariate specialization can cancel.

In every case the specialization of J_G is a nonzero Laurent polynomial but that of the proposed binomial is zero. Hence the binomial cannot divide J_G. Theorem 2 follows from the highest-face factorization and Corollary 1A. This settles a broad infinite family of disconnected cographs with no isolated or clique components, e.g. every complete split component disjoint from any covered nonclique cograph.

## 5. Exact regression and scope

[Exact regression](../sims/check-essential-split-agent6.py) enumerates all 1,252 nonempty atlas graphs, all 144,922 induced profiles, and independently enumerates maximum stable sets to verify the incidence equality criterion. There are 919 essential-vertex graphs and 1,101 majority-incidence graphs. For every atlas graph H and r=2,...,19 it checks the exact maximal weight and nonzero signed leading coefficient for the binomial obstruction after summing the full-H terms, 22,536 cases. The lexicographic perturbation was needed in 156 pair-weight ties. The proof is all-parameter and independent of these finite tests. The clique size s is arbitrary because selecting any optional clique vertex strictly decreases the primary weight for proper T.

The 14-vertex edge limitation above can be reproduced solely by the cotree independence-polynomial recursions and the displayed rational combination. The exploratory numerical hull tests are not used in any theorem.

Source: [Samanta, Kromatic Symmetric Functions and Cographs, Conjecture 9.2, p.39](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf#page=39), September 2026. No original verified-problem count increment; unrestricted conjectures remain open. Next obligation: extend top-independent factor exclusion from complete split components to more general max-set-pruned cotrees, and use the explicit incidence face to control nonprimitive scales when no essential vertices exist. Independent review and novelty assessment pending.
