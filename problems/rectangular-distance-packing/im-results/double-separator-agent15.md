# Anchored double-hole separators in the penultimate modular band

Agent 15, 2026-12-02. Companion to [diagonal transport](diagonal-transport-agent15.md). Independent review and scoped historical priority pending.

Retain a,d=a-2,m=floor(a/2),delta=a mod 2, defect masks D_x, and the zero-hole wave formulas from the preceding manuscripts. Write S_a={m-1,m} for even a and {m} for odd a. We use a>=8 throughout.

**Theorem.** Consider a positive-gain packing of (2a-1)-by-2b, gaining c>=1 over ceil(ab/2), with k=m-(ab mod 2)-2c>=2 and b>=a(k-1). Suppose it has p=k-1 actual hole columns. If there is a double-hole column, assume either it is not the first hole column or E(0) is a single-defect mask. Then the conjectured modular bound holds:
\[
q+\operatorname{dist}(r,S_a)\le k,\qquad b=qa+r,\quad 0\le r<a.
\]
In particular this settles the p=k-1 subcase for every even a, since a maximal independent nonalternating mask on an even number of rows is a single-defect mask.

## 1. Counting zero blocks at a zero-vertical separator

By the preceding diagonal-transport result all hole columns in the theorem are zero-vertical, and if all are singletons the conclusion already holds. Thus exactly one has two holes, all others have one, and |E(0)|=m. For an independent mask E, let n(E) be the number of adjacent zero pairs. The identity
\[
n(E)=a-1-2|E|+E_0+E_{a-1}
\]
follows by counting the adjacent pairs incident with its ones. For a zero-vertical separator with two holes and adjacent horizontal masks E,F, their row sums are 1 except at the holes. Every adjacent row pair with no hole contributes zero to n(E)+n(F), a pair with one hole contributes one, and a pair of holes contributes two. Hence
\[
n(E)+n(F)=4-\mathbf1_{h_0}-\mathbf1_{h_{a-1}}\le4.
\tag{1}
\]
Each n is at least one, by the alternating-mask barrier.

A wave prefix from a defect has exactly one contiguous zero block of length >=2, and all other bits alternate, starting with ones adjacent to that block. The following elementary facts follow directly from the wave intervals I_s of the earlier proof:

* A defect state occurs only at times 0 and a-1.
* For an interior parameter, a zero block of length four can occur only at times 1 and a-2; no interior wave state has a block of length two or three. For an endpoint parameter, all interior blocks have length three.
* If the parameter has distance at least two from both edge indices, at times 2,...,a-3 its zero block has length at least six.
* For a parameter y at distance >=3 from both edge indices, at time a-2 its block of length four starts at d-y-1, and is at least two rows from either row boundary.

We also use a simple separator classification. If D_z is on one side and the other mask is the complement of D_z minus exactly two bits, then at least one of the removed bits lies in the unique adjacent one pair z,z+1 of the complement. Removing it produces D_(z-1) or D_(z+1) (or a fully alternating mask in the endpoint cases). Removing the second bit extends that defect block by two if it is adjacent and not at a boundary; otherwise it creates a separate block of length three in the interior, length two at an endpoint, or extends the first block by one at a boundary. In particular, if the result is a single four-zero block starting at w, then
\[
|z-(w+1)|\le2.
\tag{2}
\]
If z has distance at least three from both edge indices, any result with just one nontrivial zero block has length four and is interior.

## 2. Double separator between two wave prefixes

Suppose the double separator is not the last hole column, and the gap immediately before it starts at a single-defect mask D_x with zero preceding O. This holds if there is an earlier singleton separator, or by the stated hypothesis at the initial boundary. Read the immediately following gap backwards from the next singleton separator, starting at D_y.

All hole-free run lengths before a separator are at least a-1-m>=m-1>=3: by b>=ap their total deficit from the maximal lengths is at most m. Between two singleton separators a zero-length gap is therefore impossible, so each such gap is a full wave. The terminal gap following the last singleton separator has length in S_a and central parameter within delta/2 of d/2. Tracing back from it across at most p-1<=m-4 singleton separators, with their unit index changes and the full-wave reflections, shows that y has distance at least three from both edge indices.

Let L,R be the lengths of the two gaps on either side of the double separator. Both are >=3. By (1) the right wave's horizontal mask has a block of length <=4. Since its parameter y is interior, R is a-2 or a-1.

If R=a-2, its four-zero block starts at w=d-y-1. By (1) the left mask has only one adjacent zero pair, so it is D_z and L=a-1. Relation (2) gives |z-(d-y)|<=2. Since z=d-x, this gives |x-y|<=2.

If R=a-1, its mask is D_z with z=d-y, a parameter at distance >=3 from both edge indices. The left mask has a single nontrivial zero block because it is a wave mask. By the complement classification the block has length four. Consequently L=a-2, its block starts at d-x-1, and (2) again gives |x-y|<=2.

In either case
\[
L+1+R=2a-2,\qquad |x-y|\le2.
\tag{3}
\]
This is one unit less than the maximum 2a-1, with total defect displacement at most two across the two reflections.

## 3. Double separator at the terminal end

Now suppose the double separator is the last one and its preceding gap starts at D_x, either from the previous singleton separator or by hypothesis from E(0). Write L for this gap's length and R for the terminal gap's length. Since the other p-1 run/column pairs have length <=a, b>=ap gives L+1+R>=a. Thus L>=m-1>=3, and R cannot be zero: the separator equation with the empty terminal mask would give |E|=a-2>m.

By exact terminal erosion, the right horizontal mask F has one even-length zero block per terminal domino run. The block corresponding to a run of ell dominoes has length 2(ell-R+1); these blocks are separated by 2(R-1)+1 alternating rows (one original gap and the released rows from each side). A block touching an endpoint requires R=1. These are the only nontrivial zero blocks. Their total number of adjacent zero pairs is at most three by (1).

The left wave mask E has one block of length 2,3 or 4.

If E has length two, it is D_z with z=d-x, and L=a-1. Apply the complement classification to F. If the first deletion at an endpoint produces an alternating mask, the second makes a three-block or an endpoint two-block. The former is impossible in a terminal mask; the latter implies R=1, one domino run and a<=4. If the first deletion produces a defect mask, the second can create a single four-block, an odd-length block, or two blocks one of which has length two at an endpoint. Only the single four-block is possible for a>=8: in the last case R=1, both runs have one domino and a<=7 including their separating gap and possible uncovered endpoints. Odd blocks are impossible. Thus F has one four-block, so ell=R+1 and a=2(R+1)+e_l+e_r with e_l,e_r in {0,1}. Hence R is m-2 or m-1 for even a, m-1 for odd a. Its block begins at w=e_l+R-1, so w+1=e_l+R is within delta/2 of d/2. By (2), |x-d/2|<=2+delta/2.

If E has length four, (1) gives n(F)=1, so F is a central defect mask with R in S_a. The wave length is L=a-2. Its block begins at d-x-1, and (2) applied to F and E again gives |x-d/2|<=2+delta/2.

If E has length three, the complement contains a triple of consecutive ones, and is otherwise alternating. Two deletions make it independent only by deleting the middle and one other bit, or deleting both outer bits of that triple. In the first case the middle deletion gives a fully alternating mask; a further deletion gives a three-block (impossible) or a two-block touching an endpoint, forcing R=1 and a<=4. In the second case, for an interior triple the result has two two-blocks separated by one selected row, forcing R=1 and a<=7. For an endpoint triple it instead has a single two-block starting at index 2 or d-2; it would have to be a central terminal defect, impossible for a>=8 (the central indices are m-1, or m-1 and m). So length three is excluded.

We have proved in all cases
\[
L+1+R-a\in S_a+\{-1,0,1\},\qquad |x-d/2|\le2+\delta/2 .
\tag{4}
\]
In fact the first inclusion uses only S_a and its downward shift.

## 4. Global conclusion

For a double separator not at the terminal end, (3) loses exactly one unit of length, and the terminal gap is the usual central half-wave. For a terminal double separator, (4) gives the stated terminal residue interval. All internal gaps between singleton separators are full as already noted. If the initial gap is not part of the double separator, reverse from the first singleton separator: its initial wave parameter is interior because the terminal central distance bound, all reflections, at most p-1 singleton changes of size one, and one double change of size two give total distance <=p+1+delta/2<=m-2+delta/2 from d/2. An interior wave prefix reaching |E(0)|=m must be a full wave (zero length is ruled out by the deficit bound). If the initial gap is part of the double separator, it was already treated under the single-defect hypothesis. Thus in either case b=ap+R_* with dist(R_*,S_a)<=1, and 0<R_*<a since m>=4. Therefore q=p=k-1, giving q+dist(r,S_a)<=k.

This leaves only the first double separator with a nonsingle-defect initial mask in odd a (as well as the separate p=k case). The first-double residual is genuine as a proof obligation: a maximal nonalternating odd-height independent mask can have two adjacent zero pairs. We have finite evidence but no general rigidity lemma for that multi-defect initial run.

## 5. Exact diagnostics

[Standalone exact checker](../sims/double-separator-agent15.py) enumerates legal zero-hole transitions directly from every defect, then all compatible zero-vertical double separators and legal terminal suffixes. At a=8,...,20 it verifies 546 anchored two-wave bridge cases and 114 anchored terminal cases satisfying the near-frontier length constraints. All passed. These checks supplement, rather than replace, the analytic proof. No verified original-problem count increment.
