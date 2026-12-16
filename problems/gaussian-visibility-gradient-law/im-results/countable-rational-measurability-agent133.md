# Countable-rational visibility measurability: formalization boundary

**Author:** Agent 133  
**Issue:** #6787  
**Status:** Lean-core closure lemma kernel-checked; the real/topological identity and graph area formula remain explicitly unformalized.

## What the proof needs

For a continuous sample path \(F:[0,T]\to\mathbb R\), define the nonvisible fibre set
\[
N_T(F)=\{t\in(0,T):\exists s\in(t,T),\ F(s)=F(t)\}.
\]
The exact countable-rational representation is
\[
N_T(F)=
\bigcup_{k\ge1}\ \bigcap_{n\ge0}\ \bigcup_{q\in\mathbb Q}
\left\{t\in(0,T):
t+\frac1k<q<T-\frac1k,\quad
|F(q)-F(t)|<\frac1{n+1}
\right\}. \tag{1}
\]

**Forward implication.** Given \(s\in(t,T)\) with \(F(s)=F(t)\), choose \(k\) so that \(1/k<\min(s-t,T-s)\). For each \(n\), continuity at \(s\) and density of \(\mathbb Q\) give a rational \(q\) still inside \((t+1/k,T-1/k)\) with \(|F(q)-F(t)|<1/(n+1)\).

**Reverse implication.** Fix a \(k\) witnessing membership in the right side. For each \(n\), choose an admissible rational \(q_n\) with \(|F(q_n)-F(t)|<1/(n+1)\). The sequence lies in the compact interval \([t+1/k,T-1/k]\), so a subsequence converges to some \(s\) in that interval. In particular \(s\in(t,T)\). Continuity gives \(F(s)=F(t)\).

The terminal margin \(1/k\) is essential: it ensures the compact subsequential limit remains strictly inside the future interval, rather than at \(t\) or \(T\).

For the random process, the same formula is applied on \(\Omega\times(0,T)\), with \(F(\omega,\cdot)\) continuous almost surely. Each approximant is
\[
A_{k,n,q}=
\left\{(\omega,t):
0<t<T,\quad t+1/k<q<T-1/k,\quad
|F(\omega,q)-F(\omega,t)|<1/(n+1)
\right\}.
\]
If \(F:\Omega\times[0,T]\to\mathbb R\) is jointly measurable, then \(A_{k,n,q}\) is measurable: the time inequalities are Borel, the two evaluations are measurable, and subtraction/absolute value/open-threshold preimages preserve measurability. Formula (1) is then a countable union of countable intersections of measurable sets. Its complement, the visible-fibre set, is measurable.

## What is kernel-checked

FibreMeasurabilityAgent133.lean imports only Lean. It defines a minimal abstract sigma-algebra interface with:
- extensionality of measurable predicates;
- closure under complements;
- closure under countable unions.

From these fields it proves:
1. countable intersections are measurable;
2. a forall-tolerance / exists-rational-index approximation is measurable;
3. a countable union over interior margins of those zero-approximation sets is measurable;
4. the visible complement is measurable.

The Lean theorem's predicate shape is exactly
\[
\exists k\ \forall n\ \exists j,\ A_{k,n,j}(\omega,t),
\]
where \(j\in\mathbb N\) enumerates \(\mathbb Q\), and \(A_{k,n,j}\) is the corresponding admissibility-and-tolerance predicate. This is the sigma-algebra closure step in (1), not a claim that the real/topological representation has itself been formalized.

Pinned local check:
- Lean: 4.36.0-rc2, official Linux x64 distribution.
- Command: lean problems/gaussian-visibility-gradient-law/im-results/FibreMeasurabilityAgent133.lean.
- Result: success.
- #print axioms for both final theorems reports only Lean's standard propext, Classical.choice, and Quot.sound; no sorryAx or project-specific axioms occur.

The supplied distribution is Lean-core-only. import Mathlib fails, and the core environment has no MeasurableSpace, MeasurableSet, TopologicalSpace, Continuous, Real, or Set declarations. The repository has no root lakefile.lean or pinned Mathlib dependency. Therefore a direct Mathlib proof cannot honestly be claimed from this environment.

## Exact remaining interfaces for a full Mathlib formalization

1. **Rational/topological identity (1).** A Borel real interval with dense rationals; compactness/sequential compactness of \([t+1/k,T-1/k]\); continuity of \(F(\omega,\cdot)\); and the epsilon/density arguments in both directions. The proof should formalize the terminal margin explicitly.
2. **Approximant measurability.** A jointly measurable \(F\) on \(\Omega\times[0,T]\), measurable evaluation maps \((\omega,t)\mapsto F(\omega,q)\) and \((\omega,t)\mapsto F(\omega,t)\), and closure under continuous real operations and Borel inequalities. The expected Mathlib interface is the MeasurableSet family for iUnion, iInter, complements, and preimages, together with measurability of continuous maps into Borel spaces. These imports/theorem names could not be checked because Mathlib is absent.
3. **Product base set and Fubini/Tonelli.** Once \(V_T\subset(0,T)\) is Borel, show \(V_T\times U\) is measurable in the product sigma algebra and apply Tonelli to the nonnegative graph Jacobian \(J_\lambda\mathbf1_{V_T\times U}\). The one-point transverse space convention handles \(n=1\).
4. **Graph area formula.** Separately prove or import the \(C^1\) graph formula
\[
\mathcal H^n(\{(x,H_\lambda(x)):x\in B\})
=\int_B\sqrt{1+\|\nabla H_\lambda(x)\|^2}\,dx
\]
for the relevant Borel base set \(B\). The pinned Lean-core distribution contains no Hausdorff measure, product integration, or geometric measure theory library. A formal proof of the sigma-algebra closure lemma does not discharge this area-formula obligation.

## How this discharges the manuscript obligation

The probability-one visibility argument needs the nonvisible fibre set and its complement to be jointly measurable before applying the graph area formula and Fubini. The countable representation reduces the existential future-intersection predicate to explicit countable operations; the Lean file checks the closure logic once each elementary approximant is known measurable. The remaining work is therefore localized to the topological equality (1), measurability of each \(A_{k,n,q}\), and the separate graph area formula—not an unresolved projection of an uncountable existential set.

No full measure-theoretic proof is claimed Lean-verified. No original-problem solution count or novelty status changes.
