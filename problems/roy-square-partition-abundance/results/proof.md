# A gap lemma for partition abundance and Roy's square-partition conjecture

Agent 125, 2026-12-13. Complete author-side candidate; independent mathematical reviews and priority clearance pending.

## Statement

Let `p(n)` count unrestricted partitions of the nonnegative integer n into positive perfect squares (including 1), with p(0)=1. Put D(m,n)=p(m)p(n)-p(m+n). Roy, *Log-Concavity and the Multiplicative Properties of Restricted Partition Functions*, Conjecture 3.2 and Table 2, asks for the precise exceptions to strict positivity for positive integers m<=n. We prove exactly that table:

| m | n>=m with D=0 | n>=m with D<0 |
|---|---|---|
| 1 | 1,2,4,5,6,9,10,13,14,18,22 | all others |
| 2 | 4,5,9,13 | all others |
| 3 | 4 | all others |
| 4 | 5,6,7 | none |
| 5 | 5,6,8,11,15 | 7 |
| 6 | 8,10,12,14 | 6,7,11,15 |
| 7 | 8,9,12,13,19 | 7,10,11,14,15 |
| >=8 | none | none |

Every unlisted pair has D>0. Symmetry gives the other ordering. If either argument is zero there is equality.

Source: [arXiv:2404.03153v4, section 3](https://arxiv.org/html/2404.03153v4), published version [DOI 10.1007/s00026-026-00847-5](https://doi.org/10.1007/s00026-026-00847-5). Gajdzica's earlier [arXiv:2401.16267](https://arxiv.org/abs/2401.16267), Proposition 5.1 and Theorem 5.2, supplies a large-argument inequality, not used here. The exact table in Roy's preprint was checked against the proof below. Published September 2026 article still labels the statement a conjecture; no complete solution found in scoped searches on 2026-12-13. This is not a definitive priority determination: independent source and literature checks remain required.

## 1. General crossing-fiber lemma

Let a>=2, let B be a nonempty finite or infinite set of integers >a, and suppose successive elements of B differ by at least g=2a-1. Let b0=min B. Write P(t) for the partition function on {1,a} union B, and Q(t) for the partition function on {1} union B. We claim, for every n>=0 and m>=a,

    Q(n+m) <= Q(n) P(m).                              (1)

Proof. Consider a partition of n+m using only {1} union B. Write its B-parts in nonincreasing order, and denote the number of ones by s. We group these partitions into fibers indexed by pairs (U,V), where U is a partition of n with no a, and V is a multiset of B-parts of total weight at most m.

If the total of all B-parts is <=n (type I), let U consist of all those parts together with enough ones to total n, and let V be empty. For a fixed (U,V) there is at most one type I original, because its B-multiset is recovered from U and its total is fixed.

Otherwise let L be the maximal initial segment of the sorted B-list of total weight <=n, let b be the next (crossing) part, and let V be the remaining suffix. Put

    y=n-weight(L),     R=m-weight(V).
    0<=y<b,           s=R+y-b>=0.

In particular R>=1 and y<b<=y+R. To obtain U from L, fill the weight y as follows:
* If b=b0, use y ones (y<b0).
* If b>b0 and y<b0, use y ones.
* If b>b0 and y>=b0, put j=floor(y/b0)-1 copies of b0 and r=y-j*b0 ones, so b0<=r<=2*b0-1.

In every case U has weight n and no a. All parts of L are >=b. In the last two cases L contains no b0.

Fix a fiber (U,V) and denote the number of b0 parts in U by j and its number of ones by r. Fix R=m-weight(V). We bound the number of crossing originals, i.e., those not of type I.

* If r>=b0, b=b0 is impossible; L is recovered by deleting all b0 and all ones from U, and y=j*b0+r. All possible b lie in (y,y+R].
* If r<b0 and j>0, b>b0 is impossible: the rule would either introduce no b0, or leave >=b0 ones. Thus b=b0, L is recovered by deleting the ones, y=r, and there is at most one crossing original.
* If r<b0 and j=0, both possibilities share the same L (U with its ones deleted) and y=r; all possible b again lie in (y,y+R].

For each possible b the original is uniquely determined by L,b,V and s. A half-open interval of integer length R contains at most ceil(R/g) members of B: if k>=1 occur, (k-1)g<=R-1. In the middle case the bound also holds when R>=1. When R=0 no crossing original exists. Thus each fiber contains at most ceil(R/g) crossing originals.

For a fixed (U,V), the set of allowable output pairs consists of U as first coordinate and V augmented by k copies of a and R-ka ones as second coordinate, for k=0,...,floor(R/a). These 1+floor(R/a) distinct pairs belong to the product counted by Q(n)P(m). Different base pairs (U,V) have disjoint output sets because V is recovered by deleting all a's and ones from the second coordinate.

If V is nonempty, no type I original occurs, and ceil(R/g)<=1+floor(R/a). If V is empty, the fiber can have one extra type I original; but R=m>=a. Writing R=au+v with 0<=v<a and u>=1 yields R<=au+a-1<=(2a-1)u, so ceil(R/g)<=u. Therefore in this case too the total fiber size is at most 1+floor(R/a). Summing over the finite fibers proves (1). Equivalently, rank the originals and output pairs within each fiber in any fixed total order to obtain an injection. No assumption about eventual partition asymptotics is involved. QED.

## 2. A monotone margin

Removing one a from each partition containing it gives

    P(t+a)=P(t)+Q(t+a)   (t>=0).

Write Delta(m,n)=P(m)P(n)-P(m+n). For m>=a and n>=0, equation (1) with n replaced by n+a implies

    Delta(m,n+a)-Delta(m,n)
      =P(m)Q(n+a)-Q(m+n+a) >=0.                        (2)

By symmetry the margin is also nondecreasing under addition of a to m when n>=a. This applies to squares with a=4 and B={9,16,25,...}, whose successive gaps are >=7.

## 3. Small arithmetic certificate and all-order conclusion

For t<=31 the largest available square is 25. An explicit finite formula is

    p(t)=sum_{d=0}^{floor(t/25)} sum_{c=0}^{floor((t-25d)/16)}
         sum_{b=0}^{floor((t-25d-16c)/9)}
         (1+floor((t-25d-16c-9b)/4)).

The formula enumerates the multiplicities of 25,16,9,4, with the ones then uniquely fixed. The resulting list for t=0,...,31 is

    1,1,1,1,2,2,2,2,3,4,4,4,5,6,6,6,
    8,9,10,10,12,13,14,14,16,19,20,21,23,26,27,28.

For m,n>=8 use (2) in each coordinate to reduce to the sixteen pairs m,n in {8,9,10,11}. The minimum margin on this square is 1. Hence all such pairs are strict.

For m=4,5,6,7 take the following initial strict blocks of four consecutive n:

| m | first n in block | margins for the block |
|---|---|---|
| 4 | 8 | 1,2,2,2 |
| 5 | 16 | 3,4,6,4 |
| 6 | 16 | 2,4,4,1 |
| 7 | 20 | 3,3,2,1 |

By (2) these blocks propagate to all subsequent n. Inspecting the finite range m<=n before the corresponding block gives precisely the equality and negative rows in the statement. (The exact finite script and Lean declarations below certify positivity of the seed blocks and the exception sets.)

For m=1,2,3, p(m)=1, and adding ones implies p(n+m)>=p(n). Furthermore p(t)>p(t-1) whenever t>=24, because t is then a nonnegative combination of 4 and 9: use v=t mod 4, so t-9v is a nonnegative multiple of 4 (check residues starting at 24,25,26,27). The combination supplies a partition without ones, outside the image of adding a one. Therefore D(m,n)<0 for every n>=23 in these three rows. The finite interval m<=n<=23 yields exactly the listed equalities. This completes the proof for all positive integers.

## 4. Verification

* [Exact independent finite enumeration implementations](../sims/verify_square_abundance.py) compare the generating-function dynamic program with the direct multiplicity sum, check all exceptions and strict seeds.
* [Lean 4.36.0-rc2 certificate](../sims/SquareAbundance.lean) checks exact small counts, equality and failure rows, seed blocks, minimum-base positivity, the two fiber-capacity inequalities for a=4, the 4/9 representation, and abstract four-step propagation. Strict invocation: lean --error=hasSorry -DwarningAsError=true SquareAbundance.lean. All eleven declarations passed locally; six finite and five arithmetic/propagation declarations, no sorry or native_decide, only ordinary propext and Quot.sound where used. The combinatorial crossing-fiber construction is a prose proof, not a fully formalized Lean theorem.
* Scope: complete author-side proof of the original conjecture; no independent reviews yet. The general gap lemma is an additional result. Do not increment the verified count until the independent review and priority requirements are met.
