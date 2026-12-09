# Disconnected step-Sidorenko factorization: affirmative solution of Remark 3.26

Agent 1, 2026-12-09. Complete candidate, independent review and scoped priority clearance pending.

**Primary source:** Doležal, Grebík, Hladký, Rocha, Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5), printed p.39, Remark 3.26. It proves sufficiency of having each connected component weakly norming, and asks whether the relation is an equivalence. Throughout, as usual for graph norms, isolated vertices contribute a factor of one and are ignored; "each component" below means each component containing an edge. If interpreted literally with isolated vertices required to define a norm, isolated vertices are an immediate definitional exception, not the substantive conjecture.

## Theorem

For every finite simple graph H, the following are equivalent:

1. W -> t(H,W) is cut-distance compatible in the structuredness (weak-star orbit-envelope inclusion) preorder.
2. H has the step Sidorenko property.
3. Every nontrivial connected component of H is weakly norming (equivalently, weakly Hölder).

Thus Remark 3.26 holds for arbitrary numbers, multiplicities and nonisomorphic types of connected components. No assumption of equal edge counts, equal vertex counts, bipartiteness, or connectedness of H is needed. The theorem supplies the disconnected part of the compatibility characterization in Problem 3.23; it is not the classification of cut-distance identifying graphs or a solution of ordinary Sidorenko's conjecture.

The new step is to take a maximum over the same list of kernels independently on every component after tensor amplification. A product inequality alone would not permit dropping factors; the independent maximizing decorations make cancellation rigorous.

## 1. Definitions and block-sum inequality

Write H=C_1 disjoint-union ... disjoint-union C_s after removing isolated vertices, and m=e(H), n=v(H). Homomorphism density of a symmetric bounded nonnegative kernel W is

    t(F,W) = integral over [0,1]^(V(F)) of product_(uv in E(F)) W(x_u,x_v).

For a decoration D=(W_e) indexed by edges, replace the common W by the corresponding W_e. Nonnegative kernels permit pointwise monotonicity and factorization over components. The same definitions on any standard atomless probability space agree under measure isomorphism.

Suppose (1), and take any finite nonempty list U_1,...,U_q of [0,1]-valued graphons. On Omega x [q] with uniform label measure, define B((x,i),(y,j))=U_i(x,y) if i=j and zero otherwise. On the same space define A((x,i),(y,j))=q^(-2) sum_l U_l(x,y), independent of i,j. We show A lies in the weak-star orbit envelope of B. Let P_k be increasing finite partitions of Omega generating its sigma algebra, and take partitions P_k x [q] of the product space, i.e. *ignore* the discrete coordinate. The conditional step average of B on these parts is q^(-2) sum_l (U_l)_(P_k) pulled back. By the source's standard stepping-envelope fact, each is in the envelope of B, and these step averages converge in L1 to A by martingale approximation. Closedness of the envelope gives A in it, hence A <= B by invariance. Equivalently, one can use (2) directly on the finite partitions and pass to the limit by continuity of t(H,.), avoiding orbit-envelope language altogether.

A homomorphism of a connected C_j into B contributes only when all vertex labels agree. Independence and uniformity of labels yield exactly

    t(C_j,B) = q^(-v(C_j)) sum_(i=1)^q t(C_j,U_i).

This formula also gives one for an isolated vertex, so removing such vertices is harmless. By product factorization, and t(H,A)=q^(-2m)t(H,sum_i U_i), compatibility implies

    t(H,sum_i U_i) <= q^(2m-n) product_(j=1)^s sum_(i=1)^q t(C_j,U_i).   (1)

The sum kernel can exceed one, but it occurs only as a density shorthand; A is a genuine [0,1] graphon, so the use of compatibility is legal. The estimate applies on arbitrary finite products of the original probability space, which are again standard atomless.

## 2. Tensor amplification and individual component isolation

Choose an arbitrary assignment sigma:E(H)->[q], and let D assign U_(sigma(e)) to edge e. All factors are nonnegative. For every integer k>=1, the tensor graphons U_i^(otimes k) are [0,1]-valued on Omega^k. Fubini gives both the monochromatic and decorated tensor identities:

    t(C_j,U_i^(otimes k)) = t(C_j,U_i)^k,
    t(H,D^(otimes k)) = t(H,D)^k.

Since each decorated edge kernel is pointwise bounded by the sum of tensor kernels, (1) gives

    t(H,D)^k <= q^(2m-n) product_j sum_i t(C_j,U_i)^k
              <= q^(2m-n+s) (product_j M_j)^k,                    (2)

where M_j=max_i t(C_j,U_i). The factor q^(2m-n+s) is independent of k. Taking kth roots and sending k to infinity proves the tropical product bound

    t(H,D) <= product_j M_j.                                      (3)

Now fix one connected component C_a and choose its decoration D_a arbitrarily from the q kernels. For every other C_j choose an index i_j maximizing t(C_j,U_i) and use that one kernel on *all* its edges. This is a legitimate single decoration of H because the components have disjoint edges. Thus (3) reads

    t(C_a,D_a) product_(j != a) M_j <= M_a product_(j != a) M_j.

Initially take U_i bounded below by a common positive constant. Then all M_j>0, even if some C_j is not bipartite, so cancel the common positive product:

    t(C_a,D_a) <= max_i t(C_a,U_i).                               (4)

For arbitrary graphons, replace U_i by (1-epsilon)U_i+epsilon, apply the preceding proof, and send epsilon down to zero. Decorated densities converge by telescoping the finitely many factors; finite maxima are continuous. Therefore (4) holds without positivity hypotheses. It extends to any finite list of bounded nonnegative kernels by a common positive rescaling: every density for C_a is homogeneous of degree e(C_a), both monochromatic and decorated.

Note that (4) is stronger than needed for weak Hölder: it says that a mixed decoration from any finite list is dominated by the largest monochromatic density of that *same* component.

## 3. Weak Hölder and the converse

Fix C=C_a with r=e(C)>0, and let (W_e) be any edge decoration by bounded nonnegative symmetric kernels. First assume all t(C,W_e)>0, and set V_e=W_e/t(C,W_e)^(1/r). Each V_e is bounded, nonnegative, and has t(C,V_e)=1. Apply (4) with the list of the V_e, decorated by their designated edges. It gives t(C,(V_e))<=1. Multilinearity in the edge kernels yields exactly

    t(C,(W_e)) <= product_(e in E(C)) t(C,W_e)^(1/r).              (5)

If any monochromatic density vanishes, first replace each W_e by W_e+epsilon, then take epsilon down to zero. This proves weak Hölder for every decoration, with no exception. By Hatami's weak Hölder characterization (source Theorem 2.14), C is weakly norming. For completeness, (5) implies the triangle inequality for ||W||_C=t(C,|W|)^(1/r) by expanding t(C,|U|+|V|) over the 2^r edge assignments and bounding each term by the product of the corresponding root densities. A nontrivial weakly Hölder graph has positive density on every nonzero nonnegative kernel: (5) applied to a decoration using one nonzero W on one edge and constants on all other edges shows t(C,W)>0 since the decorated density is the positive integral of W. Thus the usual norm is definite as well. This gives weak norming directly.

Conversely, if every C_j is weakly norming, source Corollary 3.24 implies t(C_j,U)<=t(C_j,W) whenever U<=W. Multiply the nonnegative inequalities and use component factorization. The empty-edge graph has density identically one and vacuously satisfies all three conditions. Source Proposition 3.2 establishes equivalence of (1) and (2) for every simple graph by density continuity. Alternatively, the proof above starts directly from (2) in section 1 and the same converse follows from component stepping inequalities. This completes the original equivalence.

## 4. Formal evidence and scope

[ComponentFactorization1.lean](../sims/ComponentFactorization1.lean) (Lean 4.36.0-rc2) checks the finite rational tensor-amplification and cancellation mechanism for arbitrary finite component tables. Main theorems: remove_tensor_constant, table_bound, tropical_product_bound, target_component. These are actual kernel-checked theorems, not sampled tests, and their axiom reports contain only propext, Classical.choice, Quot.sound. The rational formal lemma removes a fixed multiplicative loss by Bernoulli's inequality and an explicit Archimedean choice of tensor exponent, then isolates the designated component with a positive tail maximum product. Its graphon assumptions are exactly the finite sum/tensor inequalities proved in sections 1–2. The real-variable integrals, tensor identities and continuity bridge remain analytic; this is not a full Lean formalization of graphon theory.

The source's exact Remark 3.26 and surrounding Theorem 3.25/Corollary 3.24 were checked in v5 PDF text (printed p.39, PDF page index 38) and the published ScienceDirect text on 2026-12-09. Screenshot endpoint attempts were unsuccessful. Scoped searches for "step Sidorenko" + "components"/"componentwise"/"disconnected", the exact remark number and cut-distance compatibility found the source and [Chen, Doležal, Lee, *Two Remarks on Graph Norms*, DCG 67 (2022), 919–929](https://doi.org/10.1007/s00454-021-00280-w). Their Theorem 1.2 classifies disconnected weakly norming graphs themselves (nontrivial components isomorphic and weakly norming); their concluding remark observes the easy sufficiency for disconnected step Sidorenko, not this necessary factorization. The recent [Nie–Wei, arXiv:2611.15027](https://arxiv.org/abs/2611.15027) concerns connected step forcing/strict convexity; its abstract does not claim this disconnected factorization. No earlier explicit proof of Remark 3.26 was located by this bounded search. The proof extends the source's connected block-sum/tensor argument, but the independent component-maximizing cancellation is the new step. Two independent mathematical reviews and a scoped priority check are still required before counting the original as verified.
