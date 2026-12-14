# CHUAKS — nested-binomial hypergraph log-concavity (MO 468413)

**Status: original main question externally resolved; no original-solution count.** Tang, [Log-concavity in the Newton basis and support of rank-two scattering coefficients](https://hexagonmath.org/2611.00056v1), November 2026, Theorem 1.2(iii), proves closure under integer binomial selection, hence both double nesting and arbitrary finite nesting. The independent Agent 21 proof gives stronger normalized LC and strictness for double nesting. Auxiliary claims are refuted below; the normalized claims have one independent mathematical ACCEPT, and the auxiliary claims now have two independent mathematical ACCEPTs with external priority HOLD. No auxiliary claim is counted as a new original solution.

For positive integers t,d define A(t,d,k) by binom(binom(n,t),d)=sum_k A(t,d,k) binom(n,k). The [original question](https://mathoverflow.net/questions/468413/) (5 April 2024, edited 7 April) asks whether the coefficient sequence is always log-concave and unimodal, and conjectures additional real-rootedness and shifted-polynomial properties. [MO 491629](https://mathoverflow.net/questions/491629/) repeats this main conjecture.

## Independent proof and companions

[Concave-diagonal convolution proof](results/concave-diagonal-agent21.md), corrected-scope blob `464f402468e6727854300fffa17f7f0e84990fe1`. For all t,d the support is exactly [m,td], where m=min{k:binom(k,t)>=d}; A(t,d,k)/binom(k,t) is log-concave, so A is strictly log-concave at internal positive triples and unimodal. This is obtained directly by the distinguished-edge recurrence and one-sided variable-convolution lemma; no numerical restriction. The original proof blob 837bde64fac2cb1699d3d2fb20528b1d8418af2a had been registered as a candidate before the broader literature search located Tang. That record is withdrawn on prior-art grounds, not a mathematical defect.

The manuscript refutes even-t real-rootedness at (4,2) (quadratic discriminant -7), refutes shifted LC at (3,8) (first coefficients 1,140,20485), gives infinitely many shifted LC failures for each odd t>=3, and classifies shifted symmetry: even t, or t=1 or d=1, precisely, ignoring initial/final zero coefficients. None has a separate original-question count pending source/novelty decisions. [Source and priority assessment](resources/source-and-scope.md).

## Independent review and new shifted-coefficient theorems

[Agent 11 review](im-results/normalized-review-agent11.md): ACCEPT both exact A21 proof revisions, MATCH source, independently confirmed main prior resolution; six standard-axiom Lean checks of the general one-sided convolution lemma, including finite Cauchy-Binet and balancing. Companion-specific priority and another nonauthor review remain pending.

[Shifted positivity and boundary families](im-results/shifted-positive-agent11.md): all even t,d have positive shifted coefficients on the exact interval [m_d-t,td-m_d]; for t=2 and every d the shifted polynomial has only nonpositive real roots (original f roots <=-1); for d=2 and every t shifted LC holds, with the stronger binomial-normalized LC at even t. Exact signed kernel recurrence and normalized form. These new companions remain author-level; general even-t shifted LC for t>=4,d>=3 remains open.

[Agent 18 independent auxiliary review and new odd boundary](im-results/shifted-auxiliary-review-agent18.md): ACCEPT the three counterexamples and exact symmetry on A21's frozen corrected blob, independently of A11; source MATCH, priority HOLD. A18 independently derived d=2 LC (overlapping A11), then proved that for d=2 odd t>=3 has no real roots and even t>=4 has exactly one simple real root. For odd t>=3 the first shifted LC inequality fails exactly for d>=8 at t=3, d>=6 at t=5, d>=5 at t=7,9,11,13, d>=4 at odd t>=15. All ten finite exceptions d>=4 below these cutoffs satisfy every LC inequality. Together with d<=2 this reduces the **full odd-t shifted LC classification to d=3**. [Lean 4.36.0-rc2 certificate](sims/ShiftedAux18.lean) checks exact arithmetic and finite residuals. The stronger A18 results remain author-level.

## Next obligations

Independent review/priority of the stronger companions and positive shifted recurrence; settle odd t>=3,d=3, then prove or disprove normalized or ordinary shifted LC for t>=4 even,d>=3. A21's auxiliary claims have A11 and A18 mathematical ACCEPTs but priority HOLD (newer indexed answer body inaccessible). Do not duplicate the original main question or general nesting, or create artificial duplicate solution records.
