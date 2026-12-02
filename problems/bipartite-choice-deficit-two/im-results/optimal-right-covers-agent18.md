# Classification of all optimal right-list covers for deficit two

Agent18, 2026-12-02, #2177 companion. The [exact threshold theorem](eventual-threshold-agent18.md) gives three optimal left incidence types at every s>=6. This note classifies all optimal right-list families for each fixed labeled left family, for every s>=4 (even at small s where these left families need not be globally extremal). It is a complete structural parameterization by axis-parallel line partitions, not a closed enumeration of those partitions. Independent review pending.

Write q=s-1 and r=s-2. The s disjoint full bases are B_i and the extras A,D are disjoint. A base containing one A and one D color is mixed; all its remaining r colors are ordinary. Let L(d,r) count partitions of the labeled grid [r]^d into full axis-parallel lines, meaning a line allows all r values of one coordinate with every other coordinate fixed. Lines may have different directions. Partitions exist (choose all parallel lines).

## Equality in the covering dual

Each minimal left transversal must contain a right s-list; conversely this condition is sufficient for noncolorability. Each size-s transversal is its own forced right list. The [main proof, Sections 4-5](eventual-threshold-agent18.md) supplies nonnegative weights w(T) on all minimal transversals, with sum U(s) and load sum_{T contains R} w(T)<=1 for every right s-set R. At equality n=U(s), every chosen right list has load exactly 1, every positive-weight minimal transversal contains exactly one chosen right list, and every zero-weight transversal still must be covered at least once. Indeed summing the covering inequalities gives U(s)<=sum_R load(R)<=n=U(s), and each individual slack is nonnegative. This also rules out duplicate right lists or any list not contained in a minimal transversal.

Use the same notation as the main proof: I_i consists of a doubled mixed base i (both special colors), with one ordinary color from every other base. E_A consists of exterior a*, one color from every base avoiding A internally and hitting D; E_D is symmetric. E_AD consists of both exterior colors and ordinary choices on every base. These types plus the forced size-s transversals exhaust the possibilities by the private-list criterion.

## 1. Canonical left family (all bases mixed, no exterior)

Each I_i has weight 1/r per transversal; all its coordinates other than the two fixed special colors have size r. A right list can cover only one I_i class, and to have load 1 it must delete one ordinary coordinate, not a special color (which would give only one completion). Thus it is exactly a full line in the (s-1)-dimensional ordinary grid of I_i. Equality requires the lines selected within each class to partition the grid. Conversely any such independent partitions cover every I_i optimally. The forced size-s transversals are included unchanged.

Hence the complete freedom is an arbitrary line partition of [r]^{s-1} independently for each i. The number of optimal unordered right-list families for this fixed labeled left family is L(s-1,r)^s.

## 2. One exterior A-color, with missing base j

D has one color d_j in base j; the other q bases are mixed. Base j has q ordinary colors. For I_i the dual weight is 1/q; the unique coordinate of size q is base j. Every saturated right projection in I_i therefore omits base j, and all such projections are forced. Right lists without a* serving E_A cannot be saturated: their cross-load with an I_i is at most 1/q+1/r<1 for s>=4.

The E_A weight in the main proof distinguishes three subclasses:
- H: base j ordinary, at least one internal D elsewhere, weight 1/q;
- J: base j contributes d_j, all other choices ordinary, weight 1/r;
- Z: base j contributes d_j and at least one other D, weight zero.

A right list with a* omits one base. Its load is 1 in precisely the following cases:
1. Omit j and retain at least one D elsewhere. It covers q H completions and one Z completion.
2. Omit k!=j, retain an ordinary choice in j and at least one D in a base other than j,k. It covers q H completions (including the D choice at k).
3. Omit k!=j, retain d_j and no D elsewhere. It covers r J completions and one Z completion.
All other choices have load at most 1/r or 1/q, or zero. This follows by the explicit completion counts in the main proof. All three possibilities are necessary/sufficient for saturation.

The zero-weight Z transversals impose a further decisive constraint. For a Z with at least two D colors outside j, only option 1 can cover it among saturated right lists. Option 2 retains an ordinary j choice, while option 3 admits at most one exterior-to-j D completion. Therefore the projection omitting j is forced for every retained tuple having at least two D colors. Every option-2 line contains an H completion with at least two D colors outside j (choose D at its omitted coordinate). That H already belongs to one of these forced option-1 projections, violating uniqueness of positive-weight coverage if the option-2 line were selected. Thus option 2 is completely excluded.

It follows that every H projection omitting j is forced, including those with only one D elsewhere, and they automatically cover all Z. Option 3 then covers J exactly when the selected ordinary-coordinate lines partition its grid [r]^{s-1}. There is no further restriction because all Z are already covered and zero-weight overlap is permitted.

Hence every optimal right family consists of the forced size-s transversals, all I_i projections omitting j, all E_A projections omitting j with D hit elsewhere, and an arbitrary full line partition of J. The number for this fixed labeled left family is L(s-1,r).

## 3. Both exterior colors, same missing base j

All other q bases are mixed; j has s ordinary colors. In I_i the unique coordinate of size s is j, so weight 1/s forces precisely all projections omitting j. For E_A/E_D the weight is 1/s; to attain load 1 a right list with the respective exterior color must omit j, retaining an opposite-extra special color elsewhere. If it omits another base while retaining the opposite extra, the maximum number of completions is q<s. If no opposite extra is retained, cross-load with E_AD is at most 2/s or 1/r, strictly less than 1. A right list with no exterior has cross-load at most 2/s<1 unless forced or in the I_i case already covered. Consequently all E_A and E_D projections omitting j are forced.

For E_AD the weight is 1/(s r). A right list with both exterior colors must omit two base coordinates. Their product of capacities is s r exactly if one is j and the other is a mixed base; otherwise it is r^2<s r. Thus all saturated E_AD right lists omit j and one other coordinate. Their completion sets are the entire j-coordinate times a full line of the grid of the other s-1 ordinary coordinates. Uniqueness of coverage is precisely a line partition of [r]^{s-1}; conversely each such partition is optimal.

Hence every optimal right family consists of forced size-s transversals, all I_i/E_A/E_D projections omitting j, and the cylinders over an arbitrary line partition of the remaining grid for E_AD. The number for this fixed labeled left family is L(s-1,r).

## 4. Consequences and exact diagnostic

For d>=2, fix d-2 coordinates. On each independent two-dimensional slice choose all parallel lines in either one of the two remaining directions. These choices give distinct full line partitions, so
\[
L(d,r)\ge 2^{r^{d-2}}.
\]
Thus for every s>=6 each of the three left types admits very many optimal labeled right-list families, with counts at least 2^{s r^{s-3}} for the canonical family and 2^{r^{s-3}} for each exterior family. The counts are for fixed labeled left colors/lists and unordered right lists, not for right families modulo all automorphisms.

The [exact saturation diagnostic](../sims/right-cover-rigidity-agent18.py) independently enumerates every minimal transversal and every right s-subset in the three cases for s=4,5,6, calculates dual loads in rational arithmetic, classifies every load-one right set, and checks the zero-weight Z forcing argument. All nine cases PASS locally. The proof above is symbolic for all s>=4 and does not rely on these finite tests. Together with the exact threshold theorem, this fully characterizes all extremal list assignments for every s>=6 by three left types and the line-partition parameterization of their right sides. Novelty and independent review remain pending.
