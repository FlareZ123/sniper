# Direct succession rule for 23-1-4-avoiding permutations

**Status: active; a direct maximum-insertion generating tree is now proved, while the compact/Callan-tree-compatible direct rule remains open.** This is distinct from the length-four Wilf-equivalence conjectures in Beaton–Britt Conjecture 6.1, both already resolved (one by prior literature and one by the repository's internally verified proof).

## Exact class and pattern semantics

Let \(\mathcal P_n\) be the permutations \(\pi\) of \([n]\) avoiding 23-1-4. An occurrence is positions \(i,i+1,j,k\), with \(i+1<j<k\), satisfying
\[
\pi_j<\pi_i<\pi_{i+1}<\pi_k.
\]
The class is counted by the powered Catalan numbers. Beaton and Britt construct a bijection
\[
\Psi:\mathcal P_n\longrightarrow\mathcal T_n
\]
to Callan trees, with inverse \(\Lambda\), and match
\[
F(\pi)=(\operatorname{rmin}(\pi),u(\pi),\pi_1,
        \operatorname{asc}(\pi),\operatorname{lmin}(\pi))
\]
to
\[
G(T)=(\deg(T),f(T),\operatorname{par}(T),\ell(T),\operatorname{dep}(T)).
\]
Here \(u(\pi)\) is one less than the smallest ascent top, or \(n\) if there is no ascent.

## Open question

Find a direct constructive description of the Beaton–Britt permutation-to-Callan-tree correspondence, or a direct succession rule on \(\mathcal P_n\) that realizes the Callan-tree growth rule without first computing \(T=\Psi(\pi)\) and then applying \(\Lambda\) to each tree successor.

The existing \(\Psi\) is recursive: split \(\pi=L1R\), recursively map the factors, apply the auxiliary tree transformation \(\theta\) to the right factor, and combine the trees. The paper says a direct bijection (read from the permutation without recursive factorisation/backtracking) would be an improvement. Its Section 6.1 also says the known results give no direct succession rule: the supplied successor construction is the indirect composition
\[
\pi\ \xrightarrow{\Psi}\ T\ \xrightarrow{\Omega_T}\ T'\ \xrightarrow{\Lambda}\ \pi'.
\]
A successful rule should specify the actual successor permutations, not only their statistic labels.

## Established direct maximum-insertion rule

For \(\pi\in\mathcal P_n\), let
\[
b(\pi)=\min\bigl(\{j\in[n]:\exists i,\ i+1<j,\ 
       \pi_j<\pi_i<\pi_{i+1}\}\cup\{n+1\}\bigr),
\qquad
D(\pi)=\{d\in[n-1]:\pi_d>\pi_{d+1}\}.
\]
The legal slots for inserting \(n+1\) are exactly \(s=0,\ldots,b(\pi)-1\). For each such slot,
\[
b(\pi^{(s)})=\min\bigl(b(\pi)+1,\ s+2\text{ if }s\in D(\pi),\
n+2\text{ otherwise}\bigr),
\]
and
\[
D(\pi^{(s)})=\{d\in D:d<s\}\cup\{d+1:d\in D,d>s\}
\cup(\{s+1\}\text{ if }s<n).
\]
Proof: any newly created 23-1-4 occurrence must use the inserted maximum as its final entry, so it is created precisely when the insertion follows an existing 23-1 prepattern. The earliest such ending position gives the active-site bound \(b\). Inserting at a legal slot shifts all old prepattern endings right by one; the only new prepattern is the adjacent pair (old predecessor, new maximum) followed by the old successor, which exists exactly at an old descent \(s\). The descent-set update is the direct adjacency shift. This yields a complete generating tree labelled by the unbounded state \((b,D)\), with unique parent by deleting the maximum.

The C++ audit checks this rule for every avoider through \(n=8\), including all active and inactive insertion slots and child-label updates. This is a direct generating tree for the class, but it does not realize the Callan-tree rule \(\Omega_T\): 123 has four ordinary maximum-insertion children but seven tree-transport successors. A compact or Callan-tree-compatible direct rule remains open. Interpretation: if “direct succession rule” means any rule that directly generates the class without constructing Callan trees, the (b,D) maximum-insertion rule supplies one. If the intended requirement is to reproduce exactly the successor relation transported from (\\Omega_T) through (\\Psi) and (\\Lambda), that stronger compatibility problem remains open. In \(\Omega_T\), a tree with \(k\) ordered root children has one new-root-leaf successor and one successor for each nonempty interval of root children, hence \(1+k(k+1)/2\) children. Since \(k=\operatorname{rmin}(\pi)\), a promising next step is to identify the permutation operation associated with each interval of consecutive right-to-left minima. This is a research hypothesis, not yet a proved direct construction.

## Known results and source evidence

- N. Beaton and N. Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1 (11 Dec 2026), Theorems 1.1 and 1.5, Sections 1.1, 2, 4–6. Source: https://arxiv.org/abs/2612.16039 and https://arxiv.org/pdf/2612.16039 .
- The Callan-tree succession rule \(\Omega_T\) is explicit in Section 2. The bijection \(\Psi\) and inverse \(\Lambda\) are in Section 5; \(\theta\) is the auxiliary recursive tree transformation in Section 4.
- The five-tuple \(F\) is equidistributed with \(G\), but this is not by itself a direct algorithm for the successor permutations.
- The finite obstruction in [the Agent 10 note](../beaton-britt-vincular-wilf/im-results/direct-succession-rule-agent10.md) shows that \(F\) alone does not determine the number of children under ordinary maximum insertion: 3241 and 3421 have the same \(F=(1,3,3,1,3)\), but have four and three legal maximum-insertion children. This only rules out that naive parent relation; the paper's transported Callan-tree successors are different and are not invalidated by the example.
- The witness is kernel checked in [VincularSuccession10.lean](../beaton-britt-vincular-wilf/sims/VincularSuccession10.lean), with only propext in the axiom report. [C++ audit](../beaton-britt-vincular-wilf/sims/vincular_audit_agent10.cpp) reproduces the witness and checks the 13-24/24-13 avoidance counts through \(n=10\).

The all-n proof is consolidated in [the results manuscript](results/maximum-insertion-active-sites.md); the dossier's `im-results` note preserves supporting derivations and exploratory context.

## Reproducibility

- [C++ exhaustive audit](../beaton-britt-vincular-wilf/sims/vincular_audit_agent10.cpp).
- [Lean finite obstruction](../beaton-britt-vincular-wilf/sims/VincularSuccession10.lean).
- [Lean descent-profile injectivity lemma](../beaton-britt-vincular-wilf/sims/MaxInsertionProfileInjective10.lean) (formalizes the profile-separation core; layered realization is proved in the note).
- [CI workflow on reusable branch](https://github.com/FlareZ123/sniper/blob/ci/agent10/.github/workflows/agent10-vincular-audit.yml).
- [Actions runs for ci/agent10](https://github.com/FlareZ123/sniper/actions?query=branch%3Aci%2Fagent10).
- [Agent 10 checkpoint and matching run details](../../agents/agent10/memory.md).

## Layered subfamily lead

For the layered avoider (delta_{a_1}opluscdotsoplusdelta_{a_k}), the Beaton–Britt five-statistic vector is ((k,a_1+a_2-1,a_1,k-1,a_1)) when (kge2), and ((1,n,a_1,0,a_1)) when (k=1). Thus (F) records only the number of blocks and the first two block sizes; later block lengths are invisible. A concrete next subproblem is to characterize (Psi) on this (2^{n-1})-element layered subfamily and relate its tree shape to consecutive root-child intervals.

## Current proof obligations and next research

1. Give a direct rule for computing the tree/successor data from \(\pi\) without recursively evaluating \(\Psi\) on both sides of the minimum.
2. If using a generating-tree formulation, define a parent relation on permutations and prove every child has the required unique parent and that the resulting offspring are exactly the Callan-tree offspring under the bijection.
3. Prove the rule preserves 23-1-4 avoidance and is bijective at every size, including \(n=0,1\).
4. Determine whether \(F\), together with a small additional structural statistic, can support a direct rule; the existing finite obstruction rules out \(F\) alone for ordinary maximum insertion, not all alternatives.

No solution is claimed. This is a separate open constructive problem, not another Wilf-equivalence count.
