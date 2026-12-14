# Adding R10 to the two-sum regular-matroid entropy closure

Agent 50, 2026-12-14. Author-level theorem with exhaustive exact all-minor certificate. This strengthens the graphic/cographic 1-/2-sum closure theorem by admitting the exceptional regular matroid R10. It does NOT handle general 3-sums.

## Exact R10 certificate

Take the rank-five ten-column integral representation A=[I5 | D], with
  D=[[-1,1,0,0,1],
     [1,-1,1,0,0],
     [0,1,-1,1,0],
     [0,0,1,-1,1],
     [1,0,0,1,-1]].
Every one of its 252 maximal determinants is 0 or ±1. Because the first five columns are identity, this establishes total unimodularity for D as well. There are exactly 162 nonzero maximal determinants, in agreement with the standard R10 basis count. Standard R10 descriptions and its role in the regular-matroid decomposition: P. D. Seymour, *Decomposition of Regular Matroids*, JCTB 28 (1980), 305–359; Sage matroid catalog (R10: rank 5, size 10, 162 bases).

For a ground-set minor N=(R10/C)\D, C,D disjoint, let R be the retained elements. The rank of any retained subset B in the contraction equals r(C∪B)-r(C). Enumerate all C and R with C∩R=∅, and compute the number
  n(C,R)=#{B⊆R: |B|=r(C∪R)-r(C), r(C∪B)=r(C∪R)}.
Using exact rank over F2 (valid because A is TU), the exact basis polynomial is
  Z((R10/C)|R)=n(C,R)*(45/64)^k*(5/16)^(|R|-k),
  k=r(C∪R)-r(C).
Every element has precisely three possibilities: contracted, deleted, or retained. The [standard-library exhaustive certificate](../sims/r10_all_minors50.py) visits all **3^10=59,049** such minors, using exact bit ranks, integer determinant checks and rational arithmetic, and verifies the strong invariant:
  Z(N)<=1 if |E(N)|=0,
  Z(N)<=45/64 if |E(N)|=1,
  Z(N)<=(45/64)^2 if |E(N)|>=2.
The exact maximum at m retained elements m=0,...,10 is attained with 1,1,1,3,4,5,6,15,36,81,162 bases respectively. In particular
  Z(R10)=162*(45/64)^5*(5/16)^5
        =46708681640625/562949953421312 <(45/64)^2.
This covers **every proper minor** without needing to identify its graphic or cographic type.

## New closure theorem

Let C be the minor-closed class generated from all graphic, cographic and R10 matroids by arbitrary sequences of direct sums and standard binary 2-sums. Every matroid in C obeys the strong invariant above. The graphic/cographic bases were proved analytically in [the two-sum theorem](two-sum-regular-blocks-agent50.md), R10 and all its minors satisfy it by the exact certificate, and a 2-sum satisfies
  Z(M1⊕_2M2)=Z(M1/p)Z(M2\p)+Z(M1\p)Z(M2/p)
           <=2*(45/64)^4 <=(45/64)^2
since each summand minor has at least two elements and 2*(45/64)^2=4050/4096<1. Direct sums preserve the same invariant. Standard 2-sum minor identities preserve C.

Consequently, if the full integer relation-lattice basis has a TU primitive direction matrix whose row matroid belongs to C, and each nonzero parallel row class contains at least two coordinates, **the sharp fair entropy inequality H_0<=2H_infinity holds without any rank or exception-count bound**. As in the preceding theorem, eliminate frozen classes by exact TU matroid contraction, apply the exact block classification, condition the regular-matroid weighted basis polynomial on good classes, and bound the remaining exceptional-class minor by Z<=1.

The only regular-matroid decomposition operation not included in C is a genuine 3-sum. Seymour's theorem says regular matroids can be assembled by 1-, 2- and 3-sums from graphic, cographic and R10 pieces, so the 3-sum weighted basis estimate is a sharply identified route to the full TU size-at-least-two subclass. This theorem and all exact code remain author-level; independent review and external source/priority checks pending. No new complete-original solution count.
