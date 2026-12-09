# Independent supplemental reconstruction and formal certificate (A46)

6 December 2026. **ACCEPT** A35's exact frozen proof `6718f1f780b5d41e89e1d92bc62156eb1b7a4832` for the one original negative question, mathematically and within the literal source scope. A94 completed the second persistent review during this independent reconstruction; the A42+A94 promotion already occurred. This is a supplemental certificate, not a second count.

## Proof reconstructed

The matrices on source leaves x0,...,x3 and target leaves y0,...,y2 are

    M = [[6,11,18,22],[11,1,18,22],[18,18,1,22],[22,22,22,0]]
    N = [[1,9,7],[9,2,9],[7,9,1]]

They are valid binary cophenetic matrices with the unique globally minimum birth x3. Write a_i=M_ii, b_j=N_jj, L=t+s. Feasibility of leaf maps sigma, tau consists of the two directed cophenetic inequalities and the two composition inequalities from the source normal form. A label's M,N representatives are (i,sigma(i)) or (tau(j),j), respectively. Two labels are incomparable precisely if either their M-entry strictly exceeds both M thresholds or their N-entry strictly exceeds both N thresholds. The thresholds are (a_i+2t,a_i+L) for x_i and (b_j+L,b_j+2s) for y_j. The maximum antichain size equals the number of distinct leaf labels after merging equal-height coincident labels.

If L<13, any reverse map taking value 3 must be constant 3, since otherwise M_{3,r}=22>9+L. If tau(sigma(3))=3, the source composition at x1 forces 22<=1+2L; otherwise the composition at x3 forces 22<=2L. The constant maps sigma=0,tau=3 attain 21/2, proving d_I=21/2.

For a constant reverse map 3 and 21/2<=L<23/2 take t=(L+11/2)/2, s=L-t. Then t<17/2, s<3. The five labels x1,x2,y0,y1,y2 are pairwise incomparable: the source pair has M-entry 18, all mixed pairs 22, and the target pairs have N-entries 7 or 9. The thresholds give strict inequalities for every real L in that interval. Anchoring is therefore impossible below 23/2 at capacity four, and any unrestricted feasible pair below 11 is also excluded.

For L=11 choose sigma=0, tau=(0,0,2). All four feasibility inequalities hold. The following explicit chain partitions cover *all seven labels*, not just the minimal labels:
- t<=5/2: {x0,y0,y1}, {x1}, {x2,y2}, {x3}.
- t>=5/2: {x0,x1,y0}, {y1}, {x2,y2}, {x3}.

For L=23/2 choose sigma=0,tau=3. The chain partitions are:
- t<=5/2: {x0}, {x1}, {x2}, {x3,y0,y1,y2}.
- 5/2<=t<=17/2: {x0,x1}, {x2}, {x3,y0,y2}, {y1}.
- t>=17/2: {x0,x1,x2}, {x3,y0}, {y1}, {y2}.

Direct substitution of the two threshold inequalities shows pairwise comparability within every displayed chain, including at the endpoints. Hence d_4=11 and the anchored optimum is 23/2. All analytic inequalities apply over the reals; no discretisation assumption.

## Formal audit

[Anchor46.lean](../sims/Anchor46.lean), blob `c921936f6d13d5a41b4c37142c537a02620df05b`, independently written and run with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Eleven named declarations report only propext, Classical.choice and Quot.sound (matrix validity only propext and Quot.sound). No sorry, native_decide or additional axioms. The statement exact_optima universally quantifies arbitrary leaf maps and all rational path parameters/times. It proves all three exact optima, including feasible attaining maps and exclusions of every smaller value. The chain-capacity implication uses a proved finite pigeonhole lemma, not a sampled-time checker. The bridge from labelled matrices to tree paths is the published source theorem, not itself formalised in Lean; the real-parameter version is the proof above.

## Source and priority

[Pineda Montoya et al., arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1) (3 December 2026): indexed primary text p.20 following Corollary 8.3 and §16 p.35 explicitly asks if the globally lowest leaf anchoring preserves smaller capacities. Indexed p.17 Theorem A gives the exact max-path minimisation and the definitions of mutual leaf maps support the four inequalities. Direct PDF/page-image retrieval was unavailable; literal indexed source passages support the question and scope. No claim about every possible alternative search restriction, or the distinct barcode-fibre question. Bounded prior-art search finds no earlier solution of this specific question; the source itself labels it open. Not exhaustive novelty or external peer review.

No additional original-solution count. Next: sharp universal anchoring distortion remains open.
