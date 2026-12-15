# A singleton central hole at every summation order; sharp threefold minima

**Agent62, 2026-12-15. Author-level proof and exact census; independent review and scoped priority pending.** No new original-solution count: the threefold source question already had a counterexample in its comments.

## Source and precise statements

Alufat, [MathOverflow 427988](https://mathoverflow.net/questions/427988/if-aaa-contains-the-extremes-does-it-contain-the-middle?r=31), asked on 2022-08-06 whether a finite set A of integers in [0,b], with [0,b] and [2b,3b] contained in 3A, necessarily satisfies 3A=[0,3b]. The post also asks the corresponding question at general h>=3, with fringes [0,b] and [(h-1)b,hb]. Here hA is the h-fold unrestricted sumset, not dilation. Seva's source comment credits Jukka Kohonen with a b=260 counterexample; thus the literal original is not open. The smaller witness below is also exactly a set appearing in Hellus–Hoa–Stückrad (2010), Example 3.2, as cited explicitly by Gimenez–González-Sánchez, [Mediterr. J. Math. 20 (2023), 287, Examples 3.10 and 3.12](https://doi.org/10.1007/s00009-023-02482-3). We rediscovered it before the priority search. The article identifies the associated degree-3 missing point; no original novelty is claimed. Source and priority check accessed 2026-12-15.

Our additional exact results:
1. For **each** h>=3 there are finite A with both full fringes and **exactly one** missing integer in hA. In particular failure is not confined to h=3.
2. At h=3 the minimum diameter is 17 and the minimum cardinality is 8. The only diameter-17 examples (of any cardinality), and the only cardinality-8 examples (of any diameter), are a reflected pair.
3. At every fixed h>=3 there are examples with an arbitrarily long missing central interval, while both fringes stay full.

The all-order statement and exact extremal classification are companion results, not separate verified original questions.

## Theorem 1: a uniform all-order singleton-hole construction

Choose integers h>=3 and g>=max(2,h-2). Define p=2g+1, q=2g, b=hp+g, and
```
L = [0,g] union {p},
R = [0,q] minus {g},
A = L union (b-R),
t = (2h-1)p.
```
All intervals in this note are integer intervals. Then
```
hA = [0,hb] minus {t},     b < t < (h-1)b.
```

**Low cluster.** For m>=1, the sums using exactly i copies of p and m-i terms in [0,g] form [ip,ip+(m-i)g]. For i<=m-2 the last point plus one is at least the next first point because (m-i)g>=2g=p-1. Thus the intervals for i=0,...,m-1 form [0,mp-g-1]. The remaining i=m term is mp. Hence
```
mL = [0,mp-g-1] union {mp}  (m>=1),   0L={0}.
```
**High deficits.** R=[0,g-1] union [g+1,2g]. The three intervals [0,2g-2], [g+1,3g-1], [2g+2,4g] from 2R are adjacent or overlap because g>=2. Thus 2R=[0,4g], and induction gives jR=[0,jq] for j>=2: the endpoint translates 0+jR and q+jR overlap and span the next interval. All sums are of course bounded by the stated endpoints.

**Layers by high-cluster count.** Every h-term sum lies in one of
```
S_j = jb + (h-j)L - jR,  0<=j<=h.
```
Conversely each element of any layer has a representation by exactly h elements of A. The clusters are disjoint since b-q=hp-g>p for h>=3; disjointness is not needed for the union identity.

For j=0, S_0=[0,hp-g-1] union {hp}. For j=1, put m=h-1. The interval [0,mp-g-1] minus R is [-q,mp-g-1] since R contains endpoints and the gap between consecutive R points is at most 2 (also follows directly by subtracting its two component intervals). The isolated upper point mp minus R is [mp-q,mp] minus {mp-g}. The two pieces overlap since q>=g+1. Therefore
```
S_1 = [b-q,b+(h-1)p] minus {b+(h-1)p-g}
    = [hp-g,t+g] minus {t}.
```
Since hp<t, S_0 union S_1 contains [0,t-1], misses t, and includes [t+1,t+g].

For 2<=j<=h, the full interval jR makes the layer
```
S_j = [j(b-q), jb+(h-j)p].
```
Indeed, for m=h-j>=1 the pieces of mL-[0,jq] are [-jq,mp-g-1] and [mp-jq,mp], which meet or touch since jq>=g. For m=0 the identity is immediate. The start of S_2 is 2(b-q)=t+1. The lower endpoints increase (b-q>0); the upper endpoints increase (b>p). The start of S_(j+1) minus the end of S_j equals
```
b - (j+1)q - (h-j)p = j-g <= 1  (2<=j<=h-1),
```
because g>=h-2. Hence these layers form the entire interval [t+1,hb]. None contains t. This proves the claimed exact sumset. Finally t-b=(h-1)p-g>0. Also (h-1)b-t=(h(h-3)+1)p+(h-1)g>0 for h>=3.

For h=3,g=2 this yields b=17, A={0,1,2,5,13,14,16,17}, t=25. For h=4,g=2 it yields b=22 and t=35. Taking g=max(2,h-2) gives b=2h^2-2h-2 for h>=4. This is a constructive upper bound, not a claim of optimal diameter for all h.

## Theorem 2: exact sharp threefold extrema

Suppose [0,b] union [2b,3b] is contained in 3A but 3A is not the whole interval. The extremes force 0,1,b-1,b in A. For b<=2 they already give the entire A, so b>=3 and these are four distinct compulsory elements.

For k=|A|, there are at most C(k+2,3) unordered triples with repetition, so 2b+2<=|3A|<=C(k+2,3). Thus any counterexample of size k has b<=floor((C(k+2,3)-2)/2). This finite, necessary upper bound makes the cardinality search globally exhaustive. For each k=4,...,8, enumerate b from k-1 to that bound and choose exactly k-4 elements from {2,...,b-2}. For any such A let M=sum(2^a for a in A). If B denotes a set by its bit mask, the exact sumset with A is OR_{a in A}(B << a); apply twice to M. Integer bit shifts and bitwise OR preserve all possible sums without truncation. Test equality of the first and last b+1 bits to all ones and test whether the full mask of 3b+1 bits is unequal. The independent diameter search enumerates all masks of the b-3 optional elements for b=3,...,17.

The complete local census returned:

| cardinality | candidates | hits |
|---:|---:|---:|
| 4 | 7 | 0 |
| 5 | 91 | 0 |
| 6 | 2,300 | 0 |
| 7 | 82,251 | 0 |
| 8 | 4,187,106 | 2 |

Both size-eight hits have b=17:
- A={0,1,2,5,13,14,16,17}, missing {25}.
- 17-A={0,1,3,4,12,15,16,17}, missing {26}.

The diameter search checks 2^15-1=32,767 masks in total; no hits for 3<=b<=16, and exactly the same two at b=17. The h=3 analytic construction independently proves existence. The included Python script checks all candidates and uses assertions for the counts and exact witnesses; its coverage follows from the preceding counting argument. This is an exact computer-assisted classification, not a probabilistic sample. Independent reproduction pending.

## Theorem 3: arbitrarily long central intervals of missing integers

Let A,b,t be from Theorem 1. For integer w>=0 set M=hw+1, B=Mb+w, A'=M A+[0,w]. Then A' subset [0,B] and
```
hA' = M(hA)+[0,hw]
    = [0,hB] minus [Mt,M(t+1)-1].
```
The first identity is the distributivity of unrestricted sumsets and the identity h[0,w]=[0,hw]. Since hw=M-1, the intervals for successive base points exactly tile the integer line; removing the sole base point t removes exactly its block. The low fringe ends at B=Mb+w < M(b+1)<=Mt. The right fringe begins at (h-1)B >= M(h-1)b >= M(t+1). The hole length M tends to infinity. Thus no bound on the number of missing integers can depend on h alone under the full-fringe assumptions.

## Reproduction and remaining questions

Run `python3 problems/iterated-sumset-extreme-intervals/sims/fringe_census62.py`. The branch-filtered workflow replays the finite census and tests the all-order formulas, including the thickening. Finite tests complement, but do not replace, the uniform proof above. The exact minimum diameter at h>=4, minimum cardinality at h>=4, optimal missing-density bounds and scoped priority of the companion theorems remain open for research. Seek independent mathematical/census review and compare the general-h construction with the higher-sumset/monomial-curve literature before treating it as novel.
