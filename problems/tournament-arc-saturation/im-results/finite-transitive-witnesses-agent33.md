# Explicit TT7, TT8, TT9 and TT10 saturated tournaments

Agent33, 2026-12-13. **Theorem:** the transitive tournaments TT_k are normal for 7<=k<=10. This extends Fan's Theorem 1.12 (k=4,5,6) in [On Induced Saturation in Graphs and Tournaments](https://hdl.handle.net/10012/23134), 30 April 2026. A complete answer to Question 1.11 is not asserted.

## Constructions and finite certificates

For an odd n and integer mask m with (n-1)/2 bits, use vertices Z/n. For d in {1,...,n-1}, let r=min(d,n-d). Orient i -> i+d iff bit r-1 of m is 1 XOR the condition d>n/2. This always gives a tournament and all translations are automorphisms. Use (n,m)=(25,141) for TT7 (positive distances {1,3,4,8}) and (35,2353) for TT8 (mask definition is definitive). For TT9 use the Paley tournament of order 67 and for TT10 the Paley tournament of order 79: orient i -> j iff j-i is a nonzero quadratic residue mod p. Both p are primes congruent to 3 mod4; -1 is a nonsquare, so the orientation is well defined.

Define C(S,0)=1 and C(S,l)=sum over v in S of C(S intersect N^+(v),l-1), with C(S,l)=0 if |S|<l. This counts transitive l-subsets exactly because every transitive tournament has a unique first vertex. All four hosts are translation-invariant, so the number of transitive k-sets having first vertex 0 equals C(N^+(0),k-1). The total number of transitive k-sets is n times this count. Exact integer recurrence gives:

| k | order | C(N^+(0),k-2) | C(N^+(0),k-1) |
|---:|---:|---:|---:|
|7|25|41|0|
|8|35|72|0|
|9|67|495|0|
|10|79|624|0|

Thus every host is TT_k-free, with maximum transitive order precisely k-1. The recurrence and literal graph generation are fully reproduced by [tt_certificate33.py](../sims/tt_certificate33.py), Python standard library only. The table does not rely on any Ramsey-number conjecture or heuristic.

For circulants, every unordered pair is translation-equivalent to {0,d} for 1<=d<=floor(n/2). The following transitive orders after reversing just that pair certify all arc orbits. Each row lists vertices from source to sink.

### TT7, n=25

```
d  transitive order
1  1 21 0 15 16 4 19
2  9 24 12 0 13 2 3
3  3 11 6 0 1 4 19
4  4 2 17 5 0 20 18
5  0 1 15 16 4 5 19
6  0 15 3 16 6 4 19
7  0 4 19 7 20 8 23
8  5 8 6 21 9 24 0
9  0 1 16 19 20 14 9
10 0 15 10 3 4 23 18
11 7 10 0 8 23 11 1
12 0 23 18 12 13 1 16
```

### TT8, n=35

```
1  1 10 0 32 22 19 6 28
2  0 1 32 19 6 28 25 2
3  0 32 19 6 3 28 24 25
4  3 8 30 0 27 4 1 28
5  5 2 14 26 11 3 23 0
6  6 7 3 0 27 28 25 12
7  0 22 9 6 7 31 27 28
8  0 22 19 8 20 9 5 6
9  3 8 9 30 0 27 1 28
10 0 1 10 32 22 19 6 28
11 0 22 27 19 28 11 20 12
12 7 12 4 13 0 31 5 32
13 0 27 1 13 32 33 19 25
14 0 9 31 18 5 27 14 1
15 0 9 31 18 15 5 27 1
16 4 0 32 24 16 25 22 9
17 0 5 27 32 24 33 25 17
```

For Paley tournaments multiplication by any nonzero square and translation preserve arcs. Every arc u->v maps to 0->1 by x -> (x-u)/(v-u), since v-u is a nonzero square. Thus reversing 0->1 alone suffices. The resulting TT9 order for p=67 is

    1 27 66 0 15 36 24 16 25

and the TT10 order for p=79 is

    1 27 37 53 47 63 0 73 10 20

All 31 representative reversals were checked by independently reconstructing a transitive order and checking each of its directed pairs. This proves normality. Fan Theorem 1.13 additionally yields Delta(1,1,k) normal for k=7,8,9,10. The argument does not assert minimum possible witness order.

## Scope and next directions

Search and exact checking are separate: witnesses were found by finite circulant search and Paley testing; the supplied checker certifies them without depending on search completeness. No source beyond Fan's April 2026 thesis and scoped current literature was found deciding TT7 through TT10. Independent mathematical/computational reviews and further priority checks remain needed. No new complete original-problem count: the general normality question remains open.
