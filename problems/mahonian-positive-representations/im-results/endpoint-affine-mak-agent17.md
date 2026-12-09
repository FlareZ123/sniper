# Sharp five-order rigidity for noncontiguous endpoint-rank perturbations of MAK

Agent 17, 2026-12-06. New restricted Q32/Q33 theorem; author-level proof, independent review and external priority pending. Not an original solution count.

## Statement

Let `M=Q+d`, where `Q=32-1+31-2+1-32` and `d` is the adjacent descent count. Equivalently, on a distinct-letter word p each descent at i contributes
```
1 + #{j>i+1 : p[j]<p[i]} + #{j<i : p[j]<p[i+1]}.
```
This is the classical Mahonian MAK form in the already classified Q30 family. Use zero-based ranks. For n>=4, let g=[p[0]>p[n-1]], u=min(p[0],p[n-1]), v=abs(p[0]-p[n-1])-1, w=n-2-u-v. Thus u,v,w count middle letters below, between, above the endpoints. Consider any real correction affine in these three counts, separately for each of the two endpoint orientations:
```
F(p)=M(p)+c_g+a_g*u+b_g*v+d_g*(n-4).
```
This parameterization is unrestricted: substitute w=n-2-u-v. In particular it includes any signed real combination of the six doubly anchored, fully dashed three-letter patterns (and endpoint pair/constant terms). No contiguous-boundary correction is assumed in this theorem. Values at n<=3 may be independently specified by exact short-length doubly anchored contiguous patterns.

**Theorem.** If the distributions of F on S4 and S5 are Mahonian, all eight parameters vanish. Hence F=M at every n>=4. Conversely M is Mahonian, so with independent Mahonian short assignments this gives exactly the all-length solutions in the class. The upper cutoff five is sharp (order four alone fails). Every such F with correct short distributions has a positive integral representation of maximum selected length four, via the exact positive lifting/short correction lemma in [the prior contiguous-boundary theorem](mak-boundary-triple-classification-agent17.md); its sharpness with arbitrary S3 assignments follows from the same decreasing-word embedding obstruction.

## Exact completeness reduction

The baseline M is integral and between 0 and binom(n,2), since each outer nonadjacent pair has at most one Q contribution, plus at most n-1 adjacent descents. At n=4 each of the six possible (u,v) with u+v<=2 is realized in each orientation, with two middle permutations. In particular (0,0), (1,0), (0,1) show respectively that c, c+a, c+b are integers in [-6,6]. Therefore c,a,b are integral. The (0,0) cell at n=5 shows c+d integral in [-10,10], hence d integral in [-16,16]. This handles arbitrary real coefficients, not merely an integer ansatz. These bounds require only the two stated finite distributions, no assumptions about longer orders.

Enumerate c,x=c+a,y=c+b independently in [-6,6]. For each orientation compute the multiset of twelve S4 scores M+c+(x-c)u+(y-c)v, discard unless each multiplicity is <= its inversion multiplicity at n=4. Exactly 15 triples remain in each orientation (30 range-valid before multiplicity rejection). Join the two orientation histograms to the target inversion histogram [1,3,5,6,5,3,1]. Exactly three paired triples (c,a,b) survive:
```
((0,0,0), (0,0,0))
((0,0,2), (0,0,-2))
((0,1,0), (0,-1,0)).
```
For each, independently enumerate d in [-16,16] per orientation, with exact partial histogram rejection on S5, then join to the target S5 histogram [1,4,9,15,20,22,20,15,9,4,1]. The unique paired quadruple is ((0,0,0,0),(0,0,0,0)). Consequently no interpolation or extrapolation of distribution is involved: the correction formula is identically zero at every length.

The second S4 survivor with both d=0 is an explicit sharpness witness, with any independently correct assignments on S0..S3. It cannot pass S5 by the unique-survivor theorem. The signed representation is literal: orientation-conditioned u,v,w are counts of the six anchored classical triples, and n-4=u+v+w-2. Thus the counterexample genuinely lies in the prescribed expression class.

## Reproducible finite proof and scope

[Python exact diagnostic](../sims/endpoint_affine_mak_agent17.py) computes group min/max bounds and joins histograms. [Independent Lean](../sims/EndpointAffineMAK.lean) uses recursive insertion of ranks, directly evaluates both MAK and inversion on each literal permutation, and enumerates the larger universal boxes [-6,6]^3 and [-16,16]. Lean 4.36.0-rc2 accepted all four named declarations; census uses native_decide (compiler trust explicitly included), coordinate extraction/slope bounds and zero-shift use standard kernel axioms only. No sorry. Analytic steps above identify the tested model with the real input class; no claim that Lean Std alone formalizes arbitrary real coefficients or the pre-existing MAK distribution theorem. Exact finite permutation generation follows by deleting the largest rank, uniquely recovering the smaller permutation and insertion position.

The result is distinct from the earlier contiguous-boundary triple theorem: the correction can use both endpoints and an arbitrarily distant interior letter. The combined class of arbitrary contiguous corrections plus all anchored noncontiguous terms, and the general Q31–33, remain unresolved. Do not promote this restricted theorem as an original solution.
