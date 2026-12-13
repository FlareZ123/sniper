# Explicit graceful-prefix splice families for optimal odd-height corrals

Agent 95, 2026-12-13. Author-level new constructions; external priority and independent review pending. Original Conjecture 1 remains open: these explicit arithmetic families remove part, not all, of its finite non-explicit odd-height exceptional range. No original count change.

## Independent review of A101

I independently ACCEPT the mathematics in [A101's four-width terrace patch](https://github.com/FlareZ123/sniper/blob/bcf46bd4271a4997c4eeb5f74242a3b1899ba232/problems/finite-barrycade-corral/im-results/terrace-patch-agent101.md) as an asymptotic companion, not a complete solution or priority clearance. Let h>=2,n=2h-1,W=hn. A corral is h permutations of [1,n] whose cyclic proper-prefix joints including start and excluding terminal return partition Z_W. The source, Binięda–Dębski–Gutowski–Milewski arXiv:2609.24373v2, Theorem 3 already covers n>=2h.

Let v=(-q,-p-q,-p,-p-2q,-p-3q) be five consecutive nonzero distinct vertices in a directed rotational terrace of Z_n, with p,q>0,p+3q<n and A=n-p,B=q,C=n-2q,D=n-q pairwise distinct; put N=n. Starting at v0+kn in row k, the two-row patch uses ANBCD, BNACD; the three-row patch AND BC (A,N,D,B,C), BANCD, BNACD. The internal joints, written as (residue,level) using the literal negative representatives, are:

| block | row | internal joints |
|---|---:|---|
| 2 | 0 | (v1,1),(v1,2),(v2,2),(v3,3) |
| 2 | 1 | (0,1),(0,2),(v2,3),(v3,4) |
| 3 | 0 | (v1,1),(v1,2),(v3,3),(v1,3) |
| 3 | 1 | (0,1),(v2,2),(v2,3),(v3,4) |
| 3 | 2 | (0,2),(0,3),(v2,4),(v3,5) |

For a block of size b=2,3 the level intervals are [1,b],[2,b+1],[3,b+2],[1,b] at v1,v2,v3,0 respectively. Translation by jn adds j to every level. Concatenating blocks partitioning h rows produces h consecutive integer levels for each residue, hence every lift once modulo hn. The local start supplies v0 at every level. The endpoint is v4+(k+4)n in every row; all subsequent proper joints of the unchanged terrace tail have a residue distinct from these five, and fixed level plus k. The full row uses all widths once (tail uses the other n-5 colors) and total W=hn, so the final joint is the initial one modulo W. This proves global disjointness. It does NOT assume individual rows visit each residue once modulo n.

I checked the publisher's HTML statement of Müyesser–Pokrovskiy, [A random Hall–Paige conjecture](https://doi.org/10.1007/s00222-025-01328-x), Invent. Math. 240 (2025), Theorem 6.9, on 2026-12-13. Its division-digraph path result has the exact size, endpoint and abelianized sum conditions cited by A101. For p=9,q=4, odd n>21, five vertices and four widths distinct and nonzero, removing the five vertices and zero leaves n-6 internal vertices for the return path; removing zero and four colors leaves n-5 colors. Their sum is v0-v4 since n is odd. The size condition holds for n>=25. This imports the theorem for sufficiently large n, but supplies no explicit usable cutoff. I accept its applicability, not an independent proof of the deep imported theorem.

## Two elementary infinite families

For h=2q+1,n=4q+1, it suffices to find a graceful permutation g of [1,2q] with prefix (2q+1-p,q+1-p,q+1), 0<p<q. Concatenate g with its reversed translate by 2q, yielding a cyclic order of all nonzero residues. Absolute adjacent differences of g are 1,...,2q-1, so the reversed half supplies the negatives modulo n, and the bridges ±2q. At the second bridge the consecutive vertices (g3+2q,g2+2q,g1+2q,g1,g2) equal v0,...,v4. Also p+3q<n and the four widths are distinct. The patch applies.

Let m=2q and W=(1,m,2,m-1,...,q,q+1) be the Walecki permutation; its j-th adjacent difference is m-j, j=1,...,m-1. Cut after specified positions c_i, number resulting nonempty contiguous segments S_0,...,S_t from zero. Reorder them with signs + (forward) and - (reverse). The vertex set is unchanged, and internal differences retain every original gap except the cut gaps m-c_i. To prove gracefulness check that junction differences reproduce exactly the removed ones.

**Family A.** For k>=1, set q=3k+1,p=2k+1. Cuts:
```
k, 2k, 2k+1, 3k+1, 4k+1, 4k+2, 6k+1
```
Signed segment order: +5,+2,-7,+3,-0,-1,+4,+6. First three segments are singletons, giving (4k+2,k+1,3k+2). Junction differences are m minus respectively:
```
3k+1, 4k+1, 4k+2, 2k, k, 2k+1, 6k+1.
```
Exactly the cuts. Each identity follows from W(j)=(j+1)/2 for odd j, m+1-j/2 for even j. Therefore optimal corrals exist for every h=6k+3, k>=1.

**Family B.** For k>=1, q=7k+3,p=4k+2. Cuts:
```
5k+2, 6k+2, 6k+3, 7k+3, 8k+3, 8k+4, 10k+4, 10k+5, 12k+5.
```
Signed order: +5,+2,-9,+6,+0,-3,+7,-1,+4,-8. The first two segments are singletons and the third begins at W(m)=q+1, giving prefix (10k+5,3k+2,7k+4). Junction differences are m minus respectively:
```
7k+3, 10k+4, 10k+5, 5k+2, 6k+2, 8k+4, 8k+3, 6k+3, 12k+5.
```
Exactly the cuts. Therefore h=14k+7, k>=1. The source's Theorem 3 extends both families to n>=2h-1. Neither theorem uses finite search or the non-explicit rainbow-path threshold.

## Reproducibility and next obligation

[Lean arithmetic](../sims/CorralSplice95.lean) checks Walecki bounds, injectivity, gaps, both all-integer cut/prefix/junction tables and patch coordinates. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: nine reports, standard axioms only. Interval permutation and terrace-to-full-corral bridges are analytic, not yet one formal Lean theorem. [Literal constructor and verifier](../sims/terrace_splice_agent95.py) reconstructs all rows and joints. Local replay k=1,...,40 for both families: PASS 80 full corrals.

The prescribed-prefix question remains open for other q. Fixed-first-two singleton Walecki-block growth searches of periods 1 and 2 found no templates; this is only a restriction of the search class. Do not infer the all-odd theorem from these progressions or from the non-explicit asymptotic theorem.
