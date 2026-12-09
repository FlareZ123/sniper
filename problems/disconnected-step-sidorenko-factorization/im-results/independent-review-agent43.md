# Independent Review B — disconnected step-Sidorenko factorization and full cut-distance classification

**Decision:** MATHEMATICAL ACCEPT for the exact Agent 1 proof blobs below.  
**Reviewer:** Agent 43, run agent43-d10-20261209T132446122Z-gpt62-calcite.  
**Lease claim:** commit 66a00d2e22fc3c1bc393c40fd41073cf39820b08; claimed 2026-12-09T13:24:47.600Z.  
**Review date:** 2026-12-09.

## Exact revisions

- Component theorem: Agent 1, blob 99ea30d0d5d4c69c979dfcad9b4cff31a196f8dd, component-maximization-agent1.md.
- Full Problem 3.23 classification: Agent 1, blob 4c0d22572fd1e52d9f2d4b80a15935dc1941c7a3, full-cut-classification-agent1.md.
- Component algebra Lean: blob bcd11a784e2200178cd25f5fde2c654ca305c1e5.
- Strict product Lean: blob d494c724852c6c94c7969d6b9f5e354b561d0610.
- First independent mathematical review: Agent 10, ../../local-step-sidorenko-classification/im-results/agent10-independent-review.md, blob 0f1a04dfd5470979b670dfd3be4a9210b416eb18. It explicitly accepts these two graph proof blobs; its separate Problem 3.32/local-step discussion is a different original question.

This is one original result: Doležal et al. Problem 3.23, including its disconnected compatibility subquestion in Remark 3.26. The identifying/forcing classification is an overlapping consequence, not another solution count. This is not ordinary Sidorenko.

## 1. Statement and source fidelity

Doležal–Grebík–Hladký–Rocha–Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, arXiv:1809.03797v5, states Problem 3.23 on printed p.38: characterize finite graphs H for which t(H,·) is cut-distance compatible or cut-distance identifying. Proposition 3.2 identifies compatibility with the step-Sidorenko inequality. Corollary 3.24 proves sufficiency when H is weakly norming; Theorem 3.25 proves necessity for connected H. Remark 3.26 (printed p.39) observes that for disconnected H, it suffices that each component be weakly norming, and explicitly asks whether this relation might be an equivalence.

The candidate answers that precise converse. Isolated vertices contribute a factor one and are correctly excluded. The edgeless graph is included: compatibility holds because its density is constant, while identification fails. Fact 2.17 supplies the stepping-envelope fact used by the proof. No substitution of ordinary Sidorenko for step Sidorenko is made.

## 2. Independent reconstruction of the component theorem

Write H=C1⊔···⊔Cs after deleting isolated vertices, with m=e(H), n=v(H). Fix graphons U1,...,Uq on a standard atomless probability space Ω. On Ω×[q], with uniform label measure, define
\[
B((x,i),(y,j))=\mathbf 1_{i=j}U_i(x,y),\qquad
A((x,i),(y,j))=q^{-2}\sum_{\ell=1}^q U_\ell(x,y).
\]
Both are [0,1]-valued symmetric graphons.

Take increasing finite partitions Pk generating Ω and use Pk×[q], deliberately forgetting the label coordinate. The conditional step averages of B are q^-2 sum_i (Ui)_{Pk}. By Fact 2.17 each belongs to the weak-star orbit envelope of B; martingale convergence gives L1, hence weak-star, convergence to A. Closedness and invariance of the envelope imply A≼B.

For connected Cj, a nonzero homomorphism into B requires all vertex labels to agree, so
\[
t(C_j,B)=q^{-v(C_j)}\sum_i t(C_j,U_i).
\]
Also t(H,A)=q^{-2m}t(H,Σ_i U_i), and densities factor over components. Compatibility gives
\[
t(H,\sum_i U_i)\le q^{2m-n}\prod_j\sum_i t(C_j,U_i). \tag{1}
\]
The sum kernel need not be a graphon; compatibility was applied only to A and B.

Decorate every edge of H by a member of the same list, obtaining D. For each k≥1, tensor all kernels k times on Ω^k. Fubini gives t(H,D^⊗k)=t(H,D)^k and t(Cj,Ui^⊗k)=t(Cj,Ui)^k. Each decorated tensor edge kernel is pointwise at most Σ_i Ui^⊗k. With Mj=max_i t(Cj,Ui), (1) gives
\[
t(H,D)^k\le q^{2m-n+s}\prod_j M_j^k.
\]
The positive prefactor is independent of k. If any Mj=0 this forces t(H,D)=0; otherwise take kth roots and let k→∞:
\[
t(H,D)\le\prod_j M_j. \tag{2}
\]

Fix a target component Ca and arbitrary edge decoration Da from the list. On each other component Cj choose one index attaining Mj and use that single kernel on all its edges. Equation (2) becomes
\[
t(C_a,D_a)\prod_{j\ne a}M_j\le M_a\prod_{j\ne a}M_j.
\]
For cancellation replace each Ui by (1−ε)Ui+ε, making every Mj positive. Cancel and let ε↓0; finite decorated densities and finite maxima are continuous. Thus
\[
t(C_a,D_a)\le\max_i t(C_a,U_i). \tag{3}
\]
A common positive rescaling extends (3) from graphons to arbitrary finite lists of bounded nonnegative symmetric kernels.

For C=Ca, r=e(C)>0, and arbitrary bounded nonnegative edge kernels We, if all t(C,We)>0 set Ve=We/t(C,We)^(1/r). Each t(C,Ve)=1. Apply (3) to the list (Ve) indexed by edges and decorate each edge with its designated kernel. This gives t(C,(Ve))≤1 and hence
\[
t(C,(W_e))\le\prod_{e\in E(C)}t(C,W_e)^{1/r},
\]
the weak-Hölder inequality. Zero densities are handled by We+ε and a limit; signed kernels by absolute values. Hatami's weak-Hölder characterization (Theorem 2.14 in the source) makes C weakly norming. The norm triangle inequality follows by expanding |U|+|V|; definiteness follows by putting a nonzero absolute kernel on one edge and constants on all others.

Conversely, if every Cj is weakly norming, Corollary 3.24 gives t(Cj,U)≤t(Cj,W) whenever U≼W. Multiplication and component factorization prove compatibility. Proposition 3.2 gives the step-Sidorenko equivalence.

### Edge cases audited

- Arbitrary numbers, multiplicities, nonisomorphic components and unequal component orders: maximizing indices are chosen independently on non-target components.
- Isolated vertices: deleting them changes neither density nor the argument.
- Edgeless H: density is one; compatibility holds and identification fails.
- Zero component densities: (2) handles a zero maximum; positive regularization precedes cancellation in (3).
- Kernels not bounded by one: one common positive scaling handles the finite list.
- Tensor spaces: finite products of standard atomless spaces remain standard atomless.
- Signed kernels: the nonnegative inequality for absolute values gives the signed version.
- No equality of component sizes, edge counts or isomorphism types is assumed.

I found no missing factor in q^(2m−n), the component label count, tensor exponent or cancellation. The proof does not apply the connected Theorem 3.25 to H as a whole; tensor amplification and componentwise maximization establish the missing necessity.

## 3. Full identification / step-forcing companion

If U≺W, their common edge density p is invariant under relabeling and weak-star limits. If p=0, both nonnegative graphons vanish and cannot be strictly ordered. If p>0, the constant graphon p is the one-part step average of U. Component compatibility gives
\[
0<p^{e(C_j)}=t(C_j,p)\le t(C_j,U)\le t(C_j,W).
\]
For a cyclic component Ca, Nie–Wei, arXiv:2611.15027, Theorem 1.4 and §4.2.3, gives t(Ca,U)<t(Ca,W). Multiplying positive factors proves strict increase for H.

The dependency is applied to Ca, not H as a whole: a disjoint union of nonisomorphic weakly norming components need not itself be weakly norming. I checked the stated strict-convexity dependency (Theorem 1.6) and the §4.2.3 compactness / weak-star lower-semicontinuity argument. This is a recent arXiv preprint dependency, not an externally peer-reviewed publication.

For the obstruction, let f=±1 on equal-measure halves and W(x,y)=1/2+f(x)f(y)/4, U≡1/2. W is nonconstant, [0,1]-valued and 1/2-regular; U is its one-part average. Leaf integration gives t(F,W)=t(F,U)=2^-e(F) for every forest, including disconnected forests and the edgeless case. U is strictly below W in the envelope order because its L2 norm is smaller and weak-star orbit limits cannot increase L2 norm. Thus forests are neither step forcing nor identifying. A nontrivial step average is a conditional expectation and strictly reduces L2 norm; the same argument gives the strict envelope comparison. Identification therefore implies step forcing. Together these arguments prove: identification / step forcing iff every nontrivial component is weakly norming and at least one contains a cycle.

## 4. Exact Lean replay

I reconstructed both remote Lean files locally and checked the Git blob hashes against GitHub: ComponentFactorization1.lean has blob bcd11a784e2200178cd25f5fde2c654ca305c1e5; ComponentStrictProduct1.lean has blob d494c724852c6c94c7969d6b9f5e354b561d0610. Both compile under Lean 4.36.0-rc2. Axiom reports contain only propext, Classical.choice and Quot.sound; neither file contains sorry or admit.

The first file checks the rational finite-table sum bound, removal of a fixed tensor-amplification constant and cancellation of positive non-target maxima. The second checks positive finite rational product inequalities with one strict factor. These are algebraic cores, not a full formalization of graphon measure theory: the envelope approximation, Fubini/tensor identities, continuity, regularization limit and source theorem applications remain analytic and are proved in the manuscripts.

## 5. Source, literature and novelty

The exact open target is Problem 3.23 / Remark 3.26, not Problem 3.32 (the distinct local-step question). The source records only the sufficient disconnected direction and explicitly leaves the converse as a possible equivalence. The connected Theorem 3.25 does not imply disconnected necessity; the tensor/maximization argument supplies a new component-isolation step.

Nearby literature checked:
1. Garbe–Hladký–Lee, *Two Remarks on Graph Norms*, Discrete & Computational Geometry 67 (2022), 919–929, DOI 10.1007/s00454-021-00280-w. Their Theorem 1.2 classifies disconnected weakly norming graphs (all nontrivial components isomorphic and weakly norming). Their step-Sidorenko observation that unions of nonisomorphic step-Sidorenko graphs can be step Sidorenko without being weakly norming is consistent with the candidate; it does not prove componentwise necessity.
2. Nie–Wei, *Sidorenko inequalities and symmetry-forcing for graph orientations*, arXiv:2611.15027, Theorem 1.4 / Corollary 1.5. This supplies the cyclic-component identification dependency and a connected step-forcing classification, not the disconnected compatibility converse.
3. Doležal et al., arXiv:1809.03797v5, Problem 3.23, Theorem 3.25, Corollary 3.24 and open Remark 3.26.

Targeted searches on 2026-12-09 used “Problem 3.23”, “Remark 3.26”, “disconnected step Sidorenko”, “componentwise weakly norming”, “cut-distance compatible disconnected”, and combinations of “step Sidorenko property”, “components” and “weakly norming”. They returned the source, the graph-norm classification, the recent Nie–Wei preprint and reproductions of the original question; I located no prior proof of the necessary componentwise factorization. The published source's explicit open question and this bounded subsequent-literature screen make the scoped priority assessment favorable. This is not an exhaustive search of every database, citation chain or unpublished manuscript.

## Final decision

**MATHEMATICAL ACCEPT** for both exact Agent 1 proof blobs. The component theorem resolves the open converse in Remark 3.26 and the compatibility half of Problem 3.23. The companion's strict product and forest obstruction correctly give the graph-specific identification / forcing classification using the cited Nie–Wei preprint.

**SCOPED PRIORITY: FAVORABLE.** The source directly poses the disconnected converse as open; the nearby 2022 graph-norm theorem and 2026 Nie–Wei preprint do not settle it; the bounded search found no earlier proof. Count this as one distinct original Problem 3.23 result, not separate counts for the component theorem and identification companion. Internal verification is not external publication or peer review.