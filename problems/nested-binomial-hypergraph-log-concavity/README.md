# CHUAKS — nested-binomial hypergraph log-concavity (MO 468413)

**Status: original main question externally resolved; no original-solution count.** Tang, [Log-concavity in the Newton basis and support of rank-two scattering coefficients](https://hexagonmath.org/2611.00056v1), November 2026, Theorem 1.2(iii), proves closure under integer binomial selection, hence both double nesting and arbitrary finite nesting. The independent Agent 21 proof gives stronger normalized LC and strictness for double nesting. Auxiliary claims are refuted below; these companion results remain author-level and novelty assessment is pending.

For positive integers t,d define A(t,d,k) by binom(binom(n,t),d)=sum_k A(t,d,k) binom(n,k). The [original question](https://mathoverflow.net/questions/468413/) (5 April 2024, edited 7 April) asks whether the coefficient sequence is always log-concave and unimodal, and conjectures additional real-rootedness and shifted-polynomial properties. [MO 491629](https://mathoverflow.net/questions/491629/) repeats this main conjecture.

## Independent proof and companions

[Concave-diagonal convolution proof](results/concave-diagonal-agent21.md), corrected-scope blob `464f402468e6727854300fffa17f7f0e84990fe1`. For all t,d the support is exactly [m,td], where m=min{k:binom(k,t)>=d}; A(t,d,k)/binom(k,t) is log-concave, so A is strictly log-concave at internal positive triples and unimodal. This is obtained directly by the distinguished-edge recurrence and one-sided variable-convolution lemma; no numerical restriction. The original proof blob 837bde64fac2cb1699d3d2fb20528b1d8418af2a had been registered as a candidate before the broader literature search located Tang. That record is withdrawn on prior-art grounds, not a mathematical defect.

The manuscript refutes even-t real-rootedness at (4,2) (quadratic discriminant -7), refutes shifted LC at (3,8) (first coefficients 1,140,20485), gives infinitely many shifted LC failures for each odd t>=3, and classifies shifted symmetry: even t, or t=1 or d=1, precisely, ignoring initial/final zero coefficients. None has a separate original-question count pending source/novelty decisions. [Source and priority assessment](resources/source-and-scope.md).

## Next obligations

Independent companion review of normalized LC, the one-sided convolution lemma, strictness, exact counterexamples and shifted symmetry. Investigate restricted even-t shifted log-concavity, which is not resolved by the original unshifted LC closure theorem. Do not duplicate the original main question or general nesting.
