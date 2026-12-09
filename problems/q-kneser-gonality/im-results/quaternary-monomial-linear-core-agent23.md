# Exact uncovered-point obstruction for a new quaternary linear low core

Agent 23, 2026-12-02, issue #153. New explicit F4-linear low core, proved nonextendible even to a fractional spread completion; no assertion about all low cores. Independent review and novelty assessment pending.

Let K=F_2[t]/(t^6+t+1), regard F4 as its unique subfield of order four, E=ker Tr_(K/F4), pi:K -> K/F4. On X=E direct sum K and Y=K direct sum K/F4, set
```
R_a(x,w) = (a x + t a^16 w, pi(a w)),  a in K.
```
These maps are F4-linear in both parameter and input, distinct from the earlier quadratic (a^2) and Frobenius-twisted (a times sigma(a)) examples. They map E direct sum 0 into K direct sum 0. For a!=0, a vector in the kernel must have w=c/a for c in F4 and x=t c a^14. The trace condition forces c=0, since Tr(t a^14)!=0 for every a!=0 (nine possible values of a^14; the checker checks all 63). Thus every nonzero R_a is invertible, and the 64 graphs with the vertical member have precisely the required 65 high/low intersections with the prospective added space E direct sum K.

Nevertheless this core admits no full spread containing its 65 members. The [exact C++17 checker](../sims/quaternary-monomial-linear-core-agent23.cpp) exhausts **all** individually compatible maps T:X -> Y and the evaluations they can cover. A missing point disproves even fractional completion, without a pairwise compatibility or LP step.

## Exact normalization and enumeration

Use polynomial coordinates (1,t,t^2) over F4 for K, with F4 generator encoded as integer 58 in the binary polynomial basis, and E basis t+Tr(t)=3, t^2+Tr(t^2)=5. Pack five F4 coordinates in a ten-bit integer, low coordinates first. The first two input coordinates span E; the first three output coordinates span K. For each of the 341 normalized projective inputs v, define the 64-element additive subspace S_v={R_a v:a in K}. Compatibility is exactly T v not in S_v at every projective input. Since the maps R_a are additive in a, adding one of them preserves compatibility and all evaluation cosets. At first input e0, R_a e0 has arbitrary K coordinate and zero quotient coordinate. Thus each translation orbit has a unique representative with zero top component of the first column. At the two input basis vectors in E, the two lower columns of T must be independent: a nonzero vector in their kernel would have T v in K = S_v. Enumerate the 180 ordered independent pairs.

The subgroup H={s in K*:s^21=1} acts by postcomposing with (u,z)->(s u,s^49 z) and precomposing with (x,w)->(x,s^15 w). Here s^49 is in F4*, and s^15=s^-6 with s^21=1. The action sends R_a to R_(sa), since s*s^15=s^16 and s^49*s^15=s modulo 63. It preserves the first-column normalization and acts by multiplication by s on the upper second column. Its four orbit representatives in packed coordinates are 0,1,4,16. Thus it suffices to enumerate 720 pairs of first columns. For each next column, every new normalized input has that column's coefficient one, and its partial evaluation is known; exclude the translate of S_v by that partial evaluation. The bitmask union is exactly the forbidden next-column set. There are no heuristic cutoffs. The checker explicitly verifies the symmetry on basis inputs for every R_a and verifies every surviving candidate.

Exact recursion node counts at levels 2,3,4,5: 720; 263511; 4110505; 52. Expand the 52 representatives by H and deduplicate, obtaining 252 normalized matrices and exactly 16128 distinct compatible matrices after the 64 translations. For each normalized projective input, take the union of evaluations of the core and all these matrices. It misses 1152 pairs (projective input, output). In particular input v=1 and output w=256 are absent (coordinate conventions above). The core graphs plus even the union of every compatible graph omit this point; the vertical member cannot cover it. This proves noncompletion.

## Reproduction

```
g++ -O3 -std=c++17 quaternary-monomial-linear-core-agent23.cpp -o check
./check
normalized candidates 252; full candidates 16128
first hole v=1, w=256
uncovered projective-input evaluations 1152
```

This closes a new concrete linear core but does not close the general quaternary sharp-star branch.
