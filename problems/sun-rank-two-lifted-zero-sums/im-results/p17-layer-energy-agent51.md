# Diffuse cap-three branch: directional layer-energy compression (Agent 51)

Status: new author proof and exact finite integer census; independent CI reproduction pending. This applies to the residual sharp p=17 Gate A case, not a resolution of the original conjecture.

## Statement
Assume the six-term lift rigidity established in [the cap-three reduction](p17-cap3-six-rigidity-and-d1-agent51.md). For any length-84 cap-three submultiset T, let A_i be the set of residues of multiplicity at least i in T, i=1,2,3. Write a=|A_1|, b=|A_2|, c=|A_3|. Then
```
a >= b >= c >= 0,   a+b+c=84,
C(a,2)+C(b,2)+C(c,2) <=1176.
```
In particular a<=35 and c>=21. In the full length-97 B<=3 residual, M_3>=84 so its global residue support is at most 35 and at least 21 types have height >=3. To infer the support bound, if the full support had >=36 types one could retain one occurrence of 36 of them and extend to an 84-term cap-three T. This contradicts a<=35. The lower bound on triple types follows from any such T.

## Directional energy
For each of the 18 one-dimensional subspaces L of F_17^2, decompose each A_i by the 17 fibers of the quotient by L. The resulting at most 51 nonempty squarefree layers have sizes s. Each occurrence of T is assigned to exactly one layer. Let n_s count all layers of size s and let z be the total number of occurrences on the origin fiber L. Let E_L=sum_s n_s*C(s,2).

Six-rigidity plus Kneser gives the following local test. A nonzero fiber layer of size s can supply r fixed-cardinality selections with residue excess at least min(16,r(s-r)), by Dias da Silva--Hamidoune. An origin layer can append a *virtual* zero, so choosing r gives at most r actual terms and excess min(16,r(s+1-r)). If the sum of the selection budgets across disjoint layers is <=6, the total excess cannot exceed 16: their combined residue sums lie on one affine line, and by rigidity equal residues imply equal lifts. The resulting lifted sumset has <=17 elements, has trivial stabilizer (a kernel period contradicts injectivity, and a nonkernel period has order 289), and Kneser gives at least one plus the sum of the individual excesses. The uncapped marginal-gain test is valid too: if a single pool has gain >16, its own residue image is already full, and one needs an additional positive gain to force a contradiction; in the present use every pool size is <=8, so a chosen r(s-r) can never exceed 16, while for a zero layer of size 8 the gain at r=3 is 18. For the latter, use r=2 (gain14), r=3 (capped16) and an additional positive gain elsewhere. In fact no size-8 origin layer survives: an origin layer of size 8 and r=3 already yields excess16; since T has mass84 and no residue has more than three occurrences, there is another squarefree layer of size>=2 (or another nonempty origin layer). Select one term from that layer (optional zero on origin), giving positive gain and total cost4. Similarly no nonzero layer can have size>=9: use a 9-element sublayer at r=4 (excess16), and one choice from another positive-gain layer. Existence of another such layer follows since even a single fiber has only 17 residues, and the remaining at most 50 layers could not hold 84-17 terms if every nonorigin layer had size<=1 and all origin layers were empty. Thus nonzero layer sizes <=8 and origin sizes <=7.
 
For nonzero size s<=8, the positive marginal gains are s-1,s-3,...; for origin size s<=7 they are s,s-2,... . The six greatest marginal gains must sum to <=16; this is exactly the optimum budget-six excess before caps, because each sequence decreases and its complete excess is <=16. For the enumeration we allow origin layers size 8 but the top-six filter already eliminates such layers (top gains 8+6+4>16), so no invalid inference arises from the artificial allowance. Additionally z<=16, by selecting one optional-zero choice from each of the at most three origin layers.

## Quotient-balanced obstruction using only layer-size counts
We use a relaxation that forgets which layers share a nonzero quotient label, except that each label occurs in at most three layers. Fix the at most three origin layer sizes (including zero sizes). For each nonzero size class s with n layers, distribute its label multiset cyclically into three squarefree groups, of sizes u=floor((n+2-i)/3), i=0,1,2. For exactly q layers chosen from this class the possible sums of quotient labels have cardinality at least 1+E(n,q), where
```
E(n,q)=min(16,max_{q_0+q_1+q_2=q,0<=q_i<=u_i}
                    sum_i q_i(u_i-q_i)).
```
This follows by restricted sums within the groups and Cauchy--Davenport across them. All chosen layers in a class use the same r actual terms, 1<=r<=max(1,floor(s/2)); multiplying the label sums by r is bijective in F_17. Hence a choice of q,r per class with sum E(n,q)>=16 admits a concrete set of selected layers whose total quotient is zero. Each such layer contributes parallel excess w=r(s-r) at cost r. Independently include any origin layer with optional-zero budget r and excess w=r(s+1-r), or omit it. No origin layer affects quotient balance.

The selected layers can be assigned whole to two disjoint families A and B. If their excess totals satisfy A>=17 and B>=16 and total selection budgets are <=17, there is a contradiction: the families each have full parallel residue image by Cauchy--Davenport; any two choices in A with equal residue can be completed using the same choice in B to get zero residue. Short-badness implies their lifts equal. The lift sumset for A therefore injects into a residue line, has <=17 elements and trivial stabilizer. Kneser applied to the constituent lifted choice sets in A gives at least 1+A>=18 elements. The upper bound on the sizes of origin and nonzero layers makes every individual excess w<=16 (and the enumeration only uses origin size 8 after the six-gain filter, which rejects it).

For an exact sufficient-certificate search, keep a subset-sum bitset of achievable A excess from the selected layers. If total excess x>=33, quotient excess >=16, and the bitset intersects [17,x-16], reject the profile. Otherwise recursively try all allowed choices above; a missing certificate is *not* an assertion that the profile is realizable. The count relaxation and all tests are universal in the hidden quotient labels.

## Finite census and aggregation
The [standalone C++ checker](../sims/p17-layer-energy-agent51.cpp) enumerates 3381 count histograms n_1,...,n_8 with sum s*n_s=84, sum n_s<=51, and the weaker nonzero-layer top-six constraint. Order by E=sum n_s*C(s,2) decreasing. For each histogram and every origin size triple 8>=u>=v>=w>=0 with z=u+v+w<=16, remove those origin layers, apply the exact top-six test, then apply the sufficient obstruction. The largest E not excluded, for each fixed z, is bounded by the following row (-1 means no remaining profile):
```
z:    0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16
E:   69 68 68 67 66 65 64 63 62 61 59 52 -1 -1 -1 -1 -1
```
No test on a profile below the already established upper bound for its z is needed. The checker verifies the row and uses integer dynamic programming over 18 directions with sum z=84 (each nonzero residue lies on exactly one origin line). The maximum possible sum E_L is 1176. On the other hand, each unordered pair of distinct points in a fixed A_i belongs to exactly one common fiber direction, so the exact sum of E_L over directions is C(a,2)+C(b,2)+C(c,2). Enumerating ordered triples a>=b>=c>=0 with sum84 under the bound gives a<=35,c>=21.

This is a finite reduction from diffuse plane mass profiles to dense multiplicity-three configurations. It does not exclude the most balanced triples (for example 28,28,28 has energy1134). The remaining gap is a stronger directional obstruction or a carry-consistency argument for these small-support configurations. No solved-original count increment.
