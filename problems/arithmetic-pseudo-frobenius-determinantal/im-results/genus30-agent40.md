# Exact genus-30 census of full arithmetic pseudo-Frobenius sets

A40, 2026-12-12. Run `g++ -O3 -std=c++17 ../sims/ap_pf_scan40.cpp -o /tmp/ap_pf_scan && /tmp/ap_pf_scan 30` from this directory. The program exhausts all numerical semigroups of genus ≤30, not just bounded generating tuples.

## Completeness

For a semigroup of positive genus, adding its Frobenius number F gives its unique parent (closure because F plus any positive member exceeds F). Its children delete an effective generator x, a minimal positive generator strictly greater than F. Conversely deletion of any such element preserves closure and changes genus by one. The root N has effective generator 1. Every semigroup occurs exactly once. For nonordinary deletion x>m, multiplicity m is unchanged. Old effective generators greater than x stay minimal; any new minimal generator had a decomposition x+y in the parent. If y>m, then x+y=m+(x+y−m) is still a decomposition after deletion because x+y−m>x. Thus only x+m can be newly minimal, and its decomposability is tested directly. It exceeds every parent minimal generator since all are at most F+m. If x=m, the parent is ordinary; the child is ordinary of multiplicity m+1, and its effective generators are m+1,...,2m+1. These are precisely the two recursion branches. The standard F≤2g−1 follows from the gap pairing x,F−x. All deleted gaps fit the 64-bit representation through genus 30.

For each positive gap f, its failure to be PF is equivalent to f+s being another gap for some positive s∈H, tested by all s from m to F. The minimal generator list is computed independently of the effective list: a positive member a≤F+m is a generator iff no sum of two positive members equals a. A larger member has decomposition m+(a−m). For an AP set with t≥2, the code checks t−n+1; if equal to zero it counts the lower endpoint h=f_min−α's factorizations by the usual unbounded coin-change dynamic program, saturating at 2. An encountered violation terminates and prints a witness. Integer shifts used by the generator scan stay below 128 bits (F+m≤3g), and only relevant low bits of the sumset are used.

## Executed result

Columns: genus, total semigroups, PF full AP length≥2, equality t=n−1, above-bound, equality nonunique-h.

```
0 1 0 0 0 0
1 1 0 0 0 0
2 2 1 1 0 0
3 4 2 2 0 0
4 7 3 3 0 0
5 12 5 4 0 0
6 23 11 10 0 0
7 39 11 6 0 0
8 67 23 16 0 0
9 118 34 18 0 0
10 204 45 21 0 0
11 343 59 18 0 0
12 592 108 44 0 0
13 1001 113 22 0 0
14 1693 178 37 0 0
15 2857 249 53 0 0
16 4806 313 54 0 0
17 8045 411 34 0 0
18 13467 645 104 0 0
19 22464 705 51 0 0
20 37396 1081 89 0 0
21 62194 1371 95 0 0
22 103246 1713 97 0 0
23 170963 2232 66 0 0
24 282828 3277 190 0 0
25 467224 3716 101 0 0
26 770832 5177 120 0 0
27 1270267 6772 166 0 0
28 2091030 8566 195 0 0
29 3437839 10839 106 0 0
30 5646773 15409 282 0 0
```

Total 14,396,338 semigroups; AP length≥2: 63,069; equality 2,005. Zero above-bound and zero nonunique equality endpoints. The census is finite computational evidence and not a proof of either unrestricted claim. The generator and completeness argument await independent replay/review.
