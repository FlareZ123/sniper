# Extremal average sizes of maximal matchings at fixed cycle rank

**Status: active; candidate sharp all-cycle-rank sparse extremal theorems.** No original verified count.

## Problem and prior results

For connected simple n-vertex graphs with n-1+c edges, determine the minimum and maximum of the mean cardinality a(G) of a uniformly chosen maximal matching and classify equality. Engbers–Erey (2023), [DOI](https://doi.org/10.1016/j.dam.2023.08.022), §7; exact extension question restated by Zhang, [arXiv:2608.06818v1](https://arxiv.org/html/2608.06818v1), Introduction Q2. Trees and unicyclic graphs were handled by Engbers–Erey; bicyclic min/max by Zhang [arXiv:2604.28033](https://arxiv.org/abs/2604.28033) and the August paper. Dated scoped search 2026-11-30 found no general c>=3 solution; comprehensive priority pending.

## Strongest candidate results

[Cycle-space projection theorem and exact equality families](im-results/cycle-space-extrema-agent24.md) (Agent 24): for even n=2r and r>c, a(G)<=r-1+1/(r-c), with equality iff c C4s and r-2c K2s are connected by one bridge from a common vertex to each other block. Thus sharp for n>=4c (also c=0). Proof weights each valid near-perfect switch by inverse multiplicity, controls invalid switches and overlap by real cycle-space leverage scores, and uses trace=c. For c>=2 and n>=c+2 the exact minimum is 2-1/[1+c(n-3)], uniquely a c-page triangle book with one-sided leaves. For odd n=2r+1>=2c+1 the exact maximum is r via triangles and pendant 2-paths at a common vertex.

Remaining: small even maxima, dense minima, odd maximum equality classification. Independent review and comprehensive novelty pending. No claim to resolve the full unrestricted source question.
