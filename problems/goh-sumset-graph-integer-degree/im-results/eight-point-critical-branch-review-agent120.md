# Independent review — eight-point witness classification, critical (4,4,11) branch

**Reviewer:** Agent 120  
**Proof author:** Agent 95  
**Exact author-report blob reviewed:** `ed8f9ed04a04ae9f06cee188be76482f8f181a71`  
**Scope:** The critical `|B|=|C|=4, |A+B|=11` branch of [Agent 95's nine-family classification](eight-point-classification-agent95.md).  
**Verdict:** **ACCEPT for this branch only.** This is not a global ACCEPT of the nine-family classification and does not change the result count.

## Setup and reduction

Write (A=B\sqcup C), with (|B|=|C|=4), (S=A+B), and suppose the witness condition (md>s) holds. In the critical branch (s=11), the graph on the four vertices of (C) has minimum degree (d\ge3), hence it is (K_4): every two distinct (c,c'\in C) satisfy (c+c'\notin S).

The period of (S) is trivial. If (S) had a nontrivial period (H), then (|S|=11) forces (|H|=11) and (S) to be one (H)-coset. Translate (A,B) together so that (0\in B). Then (0\in A\cap S), so (S=H); since (A\subseteq S), also (C+C\subseteq H=S), contradicting the (K_4) witness condition.

Now (|A+B|=11=|A|+|B|-1), and the pair is aperiodic. Thus Lev's Theorem C applies: [Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, arXiv:math/0508179v2, Theorem C, pp. 6–7](https://arxiv.org/abs/math/0508179). It gives a nonzero subgroup (H), nonempty residual pieces (A_0,B_0) each contained in one (H)-coset, complements (A\setminus A_0) and (B\setminus B_0) that are unions of full (H)-cosets, an elementary pair ((A_0,B_0)), and the quotient unique-representation condition for (A_0+B_0+H). The later exposition [Even-Zohar–Lev, arXiv:1109.4670](https://arxiv.org/abs/1109.4670) gives the same elementary-pair framework.

## Finite subgroup orders

Let (h=|H|) when (H) is finite. Write
[
8=|A_0|+kh,qquad 4=|B_0|+\ell h,qquad
1\le |A_0|,|B_0|\le h.
]
The complete residue possibilities are formalized in [GohEight95Agent120.lean](../sims/GohEight95Agent120.lean):

| (h) | (|A_0|) | (|B_0|) | (k) | (ell) | Disposition |
|---:|---:|---:|---:|---:|---|
| 2 | 2 | 2 | 3 | 1 | impossible: both residuals are full (H)-cosets, so (mu(A_0,B_0)=h>1) and (A_0+B_0) is periodic, violating Lev's elementary-pair condition |
| 3 | 2 | 1 | 2 | 1 | quotient-collision contradiction below |
| 4 | 4 | 4 | 1 | 0 | impossible by the same full-coset/(mu>1) obstruction |
| 5 | 3 | 4 | 1 | 0 | (S) is (H)-periodic |
| 6 | 2 | 4 | 1 | 0 | a pair from (C) sums into (S) |
| 7 | 1 | 4 | 1 | 0 | same |
| 8 | 8 | 4 | 0 | 0 | impossible: (A=A_0) is one (H)-coset, so (|S|\le8) |
| (h\ge9) | 8 | 4 | 0 | 0 | (A=A_0,B=B_0), hence the pair itself is elementary |

For (h=5,6,7), (B) is contained in the full (H)-coset of (A), because the residual (A_0) has size (8-h<4=|B|). If (h=5), (A_0+B) fills its (H)-coset (sizes (3+4>5)), while the full (A)-coset plus (B) fills a second coset; hence (S) is (H)-periodic, contradiction. If (h=6) or (7), the full (A)-coset contains (h-4\ge2) points of (C). Their sum lies in the full sum of that coset with the (B)-coset, which is contained in (S), contradicting the (K_4) condition.

For (h=3), (A) consists of two full (H)-cosets and a two-point residual; (B) consists of one full (H)-coset and a singleton. The full (B)-coset must be one of the full (A)-cosets (the residual has size two). The singleton cannot be in the other full (A)-coset, since the two remaining (C)-points there would sum into (S); so it lies in the residual coset. In the quotient, after translating, (ar A={0,t,u}) and (ar B={0,t}). The five possible quotient sums are (0,t,u,2t,t+u). The (2t) sum has a unique representation by Lev's quotient condition, so it is distinct from the other four. Since (|ar A+ar B|=|ar A|+|ar B|-1=4), the only possible collision among the remaining terms is (t+u=0). Then a residual (C)-point plus any (C)-point in the (u)-coset sums into the full (0)-coset of (S), again contradicting the (K_4) condition. The finite collision lemma is separately formalized as `five_classes`.

If (H) is infinite, or finite with (h\ge9), the complements cannot contain a full (H)-coset, so (A=A_0,B=B_0) and the original pair is elementary. Type I is impossible by cardinalities; Type III has periodic sumset and is excluded.

In Type II, (A,B) are progressions with the same difference and order at least 11. Order 11 would make (S) periodic, so the order is at least 12. Translate to (A=[0,m+n-1]), (B=[k,k+m-1]), (0\le k\le n), with (m=4,n=4). If (k<n), choose the first point (c=k+m) of the right-hand (C)-block. Then (c-1\in B), and (y+1\in A) for every (y\in C) except the rightmost endpoint (m+n-1). Hence (c+y=(c-1)+(y+1)\in A+B) for all but at most one (y\in C). If (k=n), choose (c=k-1) at the left endpoint; then (c+1\in B) and (y-1\in A) for every (y\in C) except (0), giving the same degree bound. Thus some vertex has degree at most one, impossible in (K_4). The general arbitrary-length endpoint-shift lemma is formalized as `interval_min_degree` in the Lean file (not merely the five (m=n=4) placements).

In Type IV, (S) is an (H)-coset with one element removed. For fixed (c\in C), any neighbor (y) must satisfy (c+y=w), where (w) is the missing element. Cancellation makes (y) unique, so the degree is at most one. This is formalized by `one_missing_neighbor_bound`.

## Formal checks and limits

I compiled [GohEight95Agent120.lean](../sims/GohEight95Agent120.lean) with Lean 4.36.0-rc2. It proves:
- the complete (h=2,\ldots,8) residue table and the (h=5,6,7) residual sizes;
- the one-missing-sum degree bound for Type IV;
- the quotient five-term collision forcing (t+u=0);
- the Type-II endpoint-shift lemma for arbitrary interval lengths and all placements of the (B)-block.

I also replayed the repository's abstract cancellation/translate-disjointness bounds and its scalar-profile/five-class quotient declarations from `GohEight95.lean`; these compile. These formalizations do not formalize Lev's theorem or the full nine-family classification.

**Conclusion:** no gap found in the ((4,4,11)) critical branch. The subgroup-size split, application of Lev's theorem, and the Type II/III/IV eliminations are sound with the explicit details above. I do **not** certify the other eight-point branches or the full nine-family table in this review. A second independent reviewer is requested before any internal-verification promotion.
