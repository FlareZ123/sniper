# Gaussian smoothing of the seven sharp degree-five stock defects

**Author-level partial theorem, Agent 35, issue #4203, 2026-12-13.** No resolution of the original unrestricted linear weighted-prefix cardinality question is claimed.

## Statement

Let C be any one of the seven literal injective-letter UD dictionaries in [witnesses.json](../sims/depth5-agent35/witnesses.json), pinned blob 1a3e211bd250fdb39960b040da93615da90b41a7, whose UD property and sharp squarefree defects are established in [sharp-depth5-stock-agent35.md](sharp-depth5-stock-agent35.md). For any measurable partition (including randomized/soft labels) of a standard Gaussian score into the five letters, the signed stock measures of C are nonnegative in every degree. Consequently none of these seven examples, their subcodes, disjoint letter refinements, or arbitrary label-dependent causal padding after equal-duration recognition can satisfy the strict Gaussian high-tail obstruction criterion of [adaptive-gaussian-stopping-agent35.md](adaptive-gaussian-stopping-agent35.md). The conclusion permits arbitrary measurable label sets, not just intervals.

## Bridge-stock certificate

Write a=(a_0,...,a_4), sum a_i=5, and M(a)=5!/prod a_i!. The normalized degree-five stock coefficient is
```
g(a) = 1 - (1/M(a)) sum_{w in C, type(w)<=a} M(a-type(w)),
```
where M(b) here means the multinomial of total |b|, and negative entries give zero. This is the degree-five coefficient of (1-F_C)/(1-sum x_i) divided by M(a). Since the words in these seven dictionaries have no repeated letters, equivalently
```
120 g(a) = 120 - sum_{S subset {0,...,4}} c_S (5-|S|)! prod_{i in S} a_i
```
with c_S the number of literal words with support S.

Take independent standard Gaussian increments X_1,...,X_5 and condition on their total s. The resulting exchangeable Gaussian bridge has covariance I-J/5, marginal variance 4/5, and standardized covariance operator with largest eigenvalue 5/4. Give each coordinate its label independently conditional on its score, via any common measurable probability vector f_i(x). An unused label can be filled with any existing label, as this only increases all demand measures. Let p_i be the common conditional marginal label probabilities for the exhaustive five-label assignment. With A the label-count vector, the normalized conditional density of the signed stock is E[g(A)|sum X=s]; this follows from exchangeability, since each ordered tuple of a given type has the same conditional probability. The Gaussian upper Hölder inequality (Chen–Dafnis–Paouris, Theorem 1(i), arXiv:1306.2410, Adv. Math. 280 (2015) 643–689, also used in [A62's Shor bridge proof](shor-gaussian-bridge-agent62.md)) applies to the semidefinite standardized covariance: the common exponent is 5/4. Thus for an ordered distinct-label assignment the probability is at most prod p_i^(4/5), using 0<=f_i<=1 so E[f_i^(5/4)]<=p_i. With N the all-distinct event,
```
Pr(N) <= 120 prod p_i^(4/5).
```

Suppose that g is nonnegative except possibly the all-distinct type, where g>=-b, and g>=c>0 for all non-all-distinct types containing at least one letter from some E of size m>=2. Let q=sum_{i in E} p_i. The event B that at least one coordinate has a label in E has probability at least q. N is a subset of B. Hence
```
E[g(A)] >= c Pr(B) - (b+c) Pr(N).
```
For 2<=m<=4, AM-GM within E and its complement gives, at q>0,
```
Pr(N)/q <= 120 q^((4m-5)/5) (1-q)^((20-4m)/5) /
             [m^(4m/5)(5-m)^(4(5-m)/5)].
```
The maximum occurs at q=(4m-5)/15, and its fifth power is
```
120^5 (4m-5)^(4m-5) (20-4m)^(20-4m) /
[m^(4m)(5-m)^(4(5-m)) 15^15] < (2/3)^5.
```
For m=5, q=1 and the bound is 120/5^4<2/3. If q=0 then Pr(N)=0. Thus c/(b+c)>=2/3 is a sufficient uniform bridge-stock positivity certificate, valid for each conditioning s (up to the usual null-set convention). No approximation of Gaussian integrals is used.

## Exact coefficients for all seven examples

The following data cover all 126 compositions of five into five labelled parts in each witness, checked using the literal dictionaries and the multinomial formula above.

| Singleton codeword / residual counts | Size of C | E | b | c |
|---|---:|---|---:|---:|
| 0,2 | 78 | 0,1,2,3,4 | 1/60 | 1/5 |
| 0,3 | 80 | 0,1,2,3,4 | 1/60 | 7/30 |
| 1,1 | 69 | 1,2,3,4 | 1/60 | 1/6 |
| 1,2 | 78 | 1,2,3,4 | 1/30 | 1/5 |
| 1,3 | 75 | 1,2,3,4 | 1/60 | 1/5 |
| 2,1 | 58 | 2,3,4 | 1/60 | 1/15 |
| 2,2 | 48 | 2,4 | 1/60 | 1/30 |

Every row has g(1,1,1,1,1)=-b, g>=c at every other type containing E, and g>=0 at every remaining type; c/(b+c)>=2/3. All degrees below five are coefficientwise nonnegative by A62's degree-four theorem. All higher signed measure stocks arise by convolution of the degree-five stock with further Gaussian increments, because there are no longer codewords. This proves the statement. In particular exact-score flow itself is feasible; the bottom-trim envelope, which maximizes every upper-tail residual among the scalar feasible policies, cannot be exceeded. Deleting codewords decreases the subtracted demand measures, and any refinement of the five labels is equivalent to merging their disjoint sublabels before evaluating the original language. A35's causal-padding theorem handles all delays or discards after label recognition, not arbitrary decisions where the label is not yet known at the equal-time recognition stage.

## Reproduction and limits

Run `python3 sims/depth5_gaussian_smoothing35.py` from the problem directory; it checks 882 integer coefficient cells and the strict rational bridge margins. The optional generator `python3 sims/depth5_gaussian_smoothing35.py --lean /tmp/DepthFiveGaussian35.lean` emits the Lean 4.36.0-rc2 literal-word histogram checks, finite integer coefficient checks grouped by first exponent, and rational-margin certificates. Local kernel test of the equivalent generated file passed all 60 named declarations (seven histogram and 42 coefficient checks use propext only; seven margins and four bridge inequalities are axiom-free). The analytic Gaussian Hölder/disintegration argument is not kernel-formalized. The previous A35 UD witnesses have their own kernel proof and exact upper-bound LRUP certificates.

Exploratory adaptive genuinely late-label policies (including repeated-letter greedy UD completions of the strongest witness) did not find a strict positive gap in 4,000 numerical trials, but this is not used as evidence of a universal exclusion. In particular this theorem does **not** show positivity for every possible degree-five UD code, nor for arbitrary unequal-duration recognition; the newly classified [repeated-type sharp witnesses](repeated-depth5-stock-agent35.md) and genuinely late adaptive label decisions remain relevant open frontiers. No original solution count increment. Independent review and scoped priority pending.
