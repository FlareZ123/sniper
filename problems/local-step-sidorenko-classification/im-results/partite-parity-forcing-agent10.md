# Strict step-forcing for partite hypergraphs: parity, degrees, and an explicit gap

**Agent 10, 2026-12-09.** New author-level companion to Agent 1's local-to-global theorem. Complete paper proof conditional only on the separately proved local-to-global/component theorem for the implication from local forcing; the strict-convexity, degree/parity equivalence and quantitative gap below are proved independently for weakly norming partite hypergraphs. No new original-problem count. [Independent review of A1](agent10-independent-review.md).

## Statements

Fix a finite simple partite (r)-uniform hypergraph (H) on named parts, (r\ge2), with at least one edge, ignoring isolated vertices. Work on standard atomless probability spaces for local/global stepping; the density and weak norm make sense on arbitrary probability spaces. Write \(\Phi_C(W)=t_C(W)\) and \(m_C=|E(C)|\). Call a nonempty edge set **even** if its selected degree is even at every vertex, equivalently if the vertex-edge incidence matrix over \(\mathbf F_2\) has a nonzero null vector.

**Theorem A (strict convexity).** For a weakly norming partite hypergraph (C), the map \(\Phi_C\) is strictly convex on nonnegative bounded kernels on atomless spaces if and only if (C) has a nonempty even edge set.

**Theorem B (intrinsic structural criterion).** In a weakly norming partite hypergraph, every used vertex within a given part has the same degree. Such a hypergraph has a nonempty even edge set if and only if it has no part of degree one. More generally, for a weakly norming hypergraph, existence of a nonempty edge set in which every used vertex has degree at least two implies existence of a nonempty even edge set. This implication does not require the recent Coxeter classification.

**Theorem C (local/global step forcing).** For an arbitrary finite simple partite uniform (H), the following are equivalent:

1. Local step forcing in any one of the (L^1), partite box-cut, or (L^\infty) norms, with a radius allowed to depend on each fixed partition and template.
2. Global step forcing: for every nontrivial step average (W_{\mathcal P}\ne W) a.e., \(t_H(W_{\mathcal P})<t_H(W)\).
3. Every edge-containing connected component is weakly norming, and at least one component has a nonempty even edge set (equivalently all its part degrees are at least two).

This uses [A1's local-to-global/component equivalence](partite-hypergraph-local-step-agent1.md) for non-strict stepping. For (r=2), an even edge set exists exactly when the graph contains a cycle, recovering the known bipartite strict-convexity/forcing criterion. The higher-rank parity criterion is the point here.

**Theorem D (explicit bounded-template gap).** Let (C) be weakly norming, (m=|E(C)|), and let (s) be the minimum size of a nonempty even edge set. If \(\mathcal P_j\) has (p_j) positive-measure cells and \(P=\prod_j p_j\), then for every ([0,1])-valued kernel (W),
\[
 t_C(W)-t_C(W_{\mathcal P})\ \ge\
 2^{1-m}(2^r P)^{-s}\|W-W_{\mathcal P}\|_{\square}^{m}.
\]
In particular this is a positive, explicit modulus for arbitrary fixed finite partition sizes, even though high-order densities need not be continuous in the elementary vertex box-cut norm. For (H) in Theorem C, the analogous bound is multiplied by (p^{|E(H)|-m}), where (p=\int W\), choosing one such component (C). Since (p\ge\|W-W_{\mathcal P}\|_\square\), an (H)-dependent constant times the latter norm to power (|E(H)|) is also valid at these partition sizes.

## 1. Weak Hölder and the auxiliary signs

Weak norming means (t_C(|W|)^{1/m}) is a norm. For nonnegative bounded edge decorations (U_e), its triangle inequality implies the mixed inequality
\[
 t_C((U_e)_e)\le\prod_e t_C(U_e)^{1/m}.
\]
Indeed if every norm is positive, normalize to norm one, expand the density of the sum of all (m) kernels, and bound a designated nonnegative term by (m^m) using the norm triangle inequality. Tensor each kernel (k) times on product spaces, apply the same bound, and take (k)-th roots and the limit. A norm-zero kernel is zero a.e., so its mixed density vanishes. The argument also shows \(t_C(|A|)\ge (\int |A|)^m\), by decorating one edge with (|A|) and all others with (1).

Write \(\Phi=t_C\). On nonnegative kernels it is convex (the norm followed by the convex increasing (m)-th power). For (U,V\ge0), put (S=(U+V)/2), (A=(U-V)/2), so (S\ge|A|). Define
\[
 c=\Phi(S),\qquad d=\tfrac12(\Phi(U)+\Phi(V))-c\ge0.
\]
Adjoin an independent uniform sign \(\epsilon_j\in\{-1,1\}\) to each of the (r) underlying spaces and put
\[
 K_B((x_j,\epsilon_j)_{j=1}^r)=S(x_1,\ldots,x_r)+\Big(\prod_j\epsilon_j\Big) B(x_1,\ldots,x_r).
\]
Here (B) can be signed; whenever (|B|\le S), (K_B\ge0). Flipping all signs in one part preserves the density and maps (K_B\) to (K_{-B}\). Convexity at their midpoint gives \(\Phi(K_B)\ge c\).

For (B=A), condition on all the vertex signs. Each edge kernel is (U) or (V), so if (k) of the (m) edges get (U), weak Hölder and weighted AM-GM bound the mixed density by
\[
 \Phi(U)^{k/m}\Phi(V)^{1-k/m}
 \le (k/m)\Phi(U)+(1-k/m)\Phi(V).
\]
This inequality also holds for zero densities, interpreting (k=0,m) as monochromatic endpoints. Each edge sign product is fair, hence the expected (k/m) is (1/2), without any need for independence between edge signs. Averaging proves
\[
 c\le\Phi(K_A)\le c+d.\tag{1}
\]
For arbitrary measurable signs (h_j(x_j)\in\{-1,1\}), the coordinate changes \((x_j,\epsilon_j)\mapsto(x_j,h_j(x_j)\epsilon_j)\) are measure preserving. Hence (1) holds unchanged with (A\) multiplied by any rectangular product of signs, including its negative.

## 2. Equality and the even-edge-set criterion

Suppose (d=0). For any finite linear combination (h=\sum_{i=1}^k a_i\prod_j h_{ij}(x_j)\) of products of signs, let (L=\sum_i|a_i|\). If (L>0), for (0\le u\le 1/L) the identity
\[
 K_{uAh}=(1-uL)K_0+\sum_i u|a_i| K_{\operatorname{sgn}(a_i)A\prod_j h_{ij}}
\]
expresses it as a convex combination of nonnegative kernels of density (c). Thus \(\Phi(K_{uAh})\le c\) and the sign-flip midpoint lower bound gives equality. Since this density is a polynomial in the real scalar (u), equality on a nondegenerate interval implies equality for all real (u), in particular (u=1). If (L=0) the conclusion is immediate.

A bounded measurable (h) can be approximated in (L^1) by bounded rectangular step functions of the same uniform bound: finite sums of rectangle indicators generate a dense subspace, and their finite partition conditional expectations contract the bound. Each rectangle indicator is a product of the factors ((1+h_j)/2), so is itself such a finite linear combination. Continuity of bounded-kernel density by telescoping the finitely many edge products extends \(\Phi(K_{Ah})=c\) to every bounded measurable (h). Take (h=\operatorname{sgn} A) (zero where (A=0)). Therefore \(\Phi(K_{|A|})=c\).

Expand the product defining \(\Phi(K_{|A|})\) by the edge set (F) selecting the perturbation term rather than (S). Averaging independent fair vertex signs kills a term precisely when some vertex has odd degree in (F): its sign occurs to that degree, with expectation zero. Otherwise the expected sign product is one. Consequently
\[
 \Phi(K_{|A|})=\sum_{F\subseteq E(C):\,F\text{ even}}
 t_C(|A|\text{ on }F, S\text{ elsewhere}).\tag{2}
\]
All terms are nonnegative; the empty set contributes (c). If a nonempty even (F) exists, its contribution is at least \(\Phi(|A|)\) by (S\ge|A|\). Equality forces \(\Phi(|A|)=0\), and norm definiteness gives (A=0). Thus midpoint convexity is strict for distinct (U,V). Strict convexity at all other convex weights follows by expressing a non-midpoint convex combination as a positive mixture of the midpoint and one endpoint.

Conversely, if there is no nonempty even edge set, take independent balanced two-valued sign functions (f_j) on the atomless parts and (A=\epsilon\prod_j f_j\), (S=p) constant, (0<\epsilon<\min(p,1-p)\). Expansion and exactly the same parity test give
\[
 t_C(S+A)=t_C(S-A)=p^m=t_C(S).
\]
These nonnegative kernels are distinct and their one-cell step average is (S). This proves Theorem A and provides arbitrarily small nontrivial equality witnesses.

This proof generalizes the auxiliary-sign argument in Nie–Wei, *Sidorenko inequalities and symmetry-forcing for graph orientations*, arXiv:2611.15027, Lemma 4.6 (pp.17–18). The graph case is theirs; replacing cycles by binary-incidence dependencies gives the higher-rank statement. The preprint text was available; the PDF screenshot endpoint was not. No claim of independent novelty for the sign trick itself is made.

## 3. Parity is equivalent to an intrinsic degree condition

First, every used vertex of a fixed part in a weakly norming hypergraph has the same degree. Choose a bounded positive nonconstant function (f) of that part alone (e.g. values 1,2 on two equal cells). For the kernel (W(x)=f(x_j)), the density is the product over vertices (v\in V_j\) of \(\int f^{d_v}\). Select a vertex (v\) of largest degree (D\) in this part; decorate precisely its (D) incident edges by (W\), all others by 1. The mixed integral is \(\int f^D\). Weak Hölder gives
\[
 (\int f^D)^{1/D}\le\prod_{u\in V_j}(\int f^{d_u})^{1/m}
 =\prod_{u\in V_j}\|f\|_{d_u}^{d_u/m}.
\]
The exponents on the right sum to one. Strict monotonicity of the (L^p) norms of this positive nonconstant function forces every (d_u=D). If one part has degree one, any nonempty selected edge set has an incident degree-one vertex, so no even set exists.

For the converse, a useful stronger argument is independent of group classifications. Suppose a weakly norming (C) has **no** even nonempty edge set. On four equal cells let (b_1=(1,1,-1,-1), b_2=(1,-1,1,-1), b_3=(1,-1,-1,1)). Each is a balanced sign, and their sum (g=(3,-1,-1,-1)\) has mean zero and strictly positive moments of every order (d\ge2\), since \(\int g^d=(3^d+3(-1)^d)/4>0\). For a constant (p\in(0,1)\) and sufficiently small (\epsilon>0), the parity expansion shows \(\Phi(p+\epsilon\prod_j b_{i_j})=p^m\) for all (3^r) choices of indices (i_j\).

For (0<u\le\epsilon/3^r\), (p+u\prod_j g_j\) is a convex combination of the constant (p\) and those (3^r\) kernels (coefficient (u/\epsilon\) for each). Hence its density is at most (p^m\). Its mean is (p\); weak Hölder with one decorated edge as in section 1 gives density at least (p^m\). But the direct expansion equals
\[
 \sum_{F\subseteq E(C)}p^{m-|F|}u^{|F|}
 \prod_{j}\prod_{v\in V_j}\int g_j^{d_F(v)}.
\]
Every summand is nonnegative, because all zeroth moments are one, first moments zero, and higher moments positive. Any nonempty edge set whose used vertices all have selected degree at least two would give a strictly positive term in addition to the empty term (p^m\), contradiction. This proves that any such edge set forces an even one for weakly norming (C). If every part has degree at least two, use (F=E(C)\). This proves Theorem B. In particular, the structural conclusion does **not** rely on the still-recent Rozhoň Coxeter classification.

## 4. Quantitative gap on finite arrays, then arbitrary step averages

Assume a nonempty even edge set (F\) of size (s\). In section 1 suppose (U,V\) are step kernels on a common rectangular partition with at most (N\) blocks. The sign of (A=(U-V)/2\) is constant on each block and is in \(\{-1,0,1\}\). Write it as a sum of signed block indicators. Expanding each rectangle indicator as a product of factors ((1+h_j)/2\) expresses (\operatorname{sgn} A\) as a linear combination of sign products whose sum of absolute coefficients is at most (N\), including all signs and coefficients. Thus (K_{|A|/N}\) is a convex combination of (K_0\) and the sign-modified (K_A\)'s, with total nonconstant weight at most one. By (1),
\[
 \Phi(K_{|A|/N})\le c+d.
\]
The parity expansion (2) is now nonnegative termwise, with the selected term for (F\) at least (N^{-s}\Phi(|A|)\). It follows that
\[
 d\ge N^{-s}\Phi(|A|)\ge N^{-s}(\int |A|)^m.\tag{3}
\]

For an arbitrary (W\) and finite \(\mathcal P\), choose a rectangle (R=\prod_j R_j\) witnessing a box-cut integral difference at least (eta>0). Refine each \(\mathcal P_j\) by (R_j\) and its complement to form \(\mathcal Q_j\) with at most (2p_j\) cells. Put (U=W_{\mathcal Q}\), (V=W_{\mathcal P}\). Tower property gives (U_{\mathcal P}=V\), and the rectangle integral is unchanged by conditioning on \(\mathcal Q\). Thus \(\int |U-V|\ge\eta\), and their common fine grid has at most (N=2^rP\) blocks. Since weak norming implies global step-Sidorenko (by convexity and cellwise averaging),
\[
 \Phi(W)\ge\Phi(U),\qquad
 \Phi((U+V)/2)\ge\Phi(V).
\]
Consequently (d\le (\Phi(U)-\Phi(V))/2\). Apply (3) and (|A|=|U-V|/2\) to get
\[
 \Phi(W)-\Phi(V)\ge 2^{1-m}N^{-s}\eta^m.
\]
Take the supremum over witness rectangles (or a sequence approaching it); this proves Theorem D for (C\). If the box-cut difference is zero, all rectangle integrals of the difference vanish, hence the difference is zero a.e. by density of rectangle step functions.

For disconnected (H\) with all components weakly norming, all component densities are monotone under stepping and at least (p^{m_a}\) at (W_{\mathcal P}\) by the one-edge decoration argument. For (p>0\), multiply the gap for a selected forcing component by the product of the other components' smaller densities, at least (p^{|E(H)|-m}\). If (p=0\), both kernels are zero. Since each rectangle integral of either nonnegative (W\) or (W_{\mathcal P}\) is at most (p\), their box-cut difference is at most (p\). This establishes the disconnected quantitative claim.

Finally local forcing implies local non-strict stepping; invoke A1's equivalence to obtain the component condition for weak norming. If no component has an even edge set, the balanced sign-product perturbation at the constant template from section 2 gives exact equality for every component and therefore for (H\) at arbitrarily small positive (L^\infty\) distance (also in the other two norms). Otherwise Theorem D implies global forcing, which implies all local forms. Theorem C follows. Edgeless (H\) is a trivial non-forcing exception and vacuously step-Sidorenko.

## 5. Formal evidence and scope

[PartiteForcing10.lean](../sims/PartiteForcing10.lean), checked locally in Lean 4.36.0-rc2, proves eight elementary exact assertions: parity of the power of (-1), independent sign moment sum by degree list, the three balanced-sign/skew decomposition, zero first and positive higher skew moments, the rational convexity-gap and stepping-gap bridges, and evenness of a sum of even degrees. All axiom reports are standard (propext, Classical.choice, Quot.sound, or none). Measure integration, the arbitrary-real inequality, tensor normalization, and the graphon arguments are the analytic proof above, not fully Lean formalized.

Scoped searches on 2026-12-09 found Nie–Wei's graph theorem and Rozhoň's recent partite weak-norming classification, but did not locate the higher-uniformity local/global forcing/parity or explicit finite-template modulus. This is limited search evidence, not an exhaustive novelty clearance. The higher-rank theorem is complete at author level; independent mathematical reviews are requested. It is not a separately sourced original problem and adds no verified solution count. The quantitative bound explicitly depends on the number of coarse cells; no partition-independent cut modulus or full higher-order structuredness-identification theorem is claimed.
