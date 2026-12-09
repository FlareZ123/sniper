# Single-column wave bridges and a restricted modular upper bound

Agent 15, 2026-12-02. Analytic companion to [the modular lower bound](modular-odd-bands-agent15.md), [terminal erosion](terminal-erosion-rigidity-agent15.md) and [the final quotient band](last-modular-band-agent15.md). Independent review and scoped historical priority pending.

Use the same coarse matching constraints on a rows:
\[
E_j(s)+E_j(s+1)+O_{j-1}(s)+O_j(s)=1-h_j(s),\qquad
E_j(s)+E_{j+1}(s)+O_j(s-1)+O_j(s)\le1.
\]
Write d=a-2, m=floor(a/2), delta=a mod 2. A single-defect mask D_x has zeros x,x+1 and alternating ones outward starting at the adjacent row, 0<=x<=d. A zero-hole wave starting with D_x and zero preceding vertical mask is unique, as long as it uses positive vertical masks. At index s=0,...,d its vertical edges have starts of one parity in the interval
\[
l=|x-s|,\qquad u=\min(x+s,2d-x-s).
\]
Its horizontal mask is zero on the union of the current and preceding covered-row intervals, and alternates outside, starting with a one adjacent to that union. At index d+1 it reaches D_(d-x), with no permissible nonzero next vertical mask.

## 1. Single-column bridge, arbitrary number of holes

**Theorem 1.** Suppose a segment begins at D_x with zero preceding vertical mask and ends at D_y with zero following vertical mask. It has L hole-free columns, one column with h>=1 holes and nonempty vertical mask O, and R hole-free columns. Then T=L+1+R satisfies
\[
|T-(a-1)|\le h,\qquad |x+y-d|\le h.
\]
In particular for h=1,
\[
T\in\{a-2,a\},\qquad |x+y-d|=1.
\]
The hole-free columns in this statement have positive vertical masks.

Proof. From the left wave prefix, the permitted vertical edges in the exceptional column form the canonical wave matching F at index L; indeed the only adjacent zero rows of the horizontal mask are in the union of the two covered-row intervals, and excluding the preceding matching leaves precisely F. From the right wave prefix, reversed in time, obtain the analogous matching B at index R. Thus O is contained in F intersect B. Both F and B are nonempty, 0<=L,R<=d, and their step-two intervals have the same edge parity. Let p and q be the smallest and largest edge starts of O.

On the left, let the first edges of F and B be p-2alpha and p-2beta. Let e_F and e_B be the contraction flags: e_F=1 if the left end of the preceding covered interval is one row further outward than the current end (L>x), otherwise 0; similarly e_B=1 if R>y. These conventions also hold at index zero and at reflection from row zero. The two horizontal masks to the left of p, indexed by row p-j, j=1,...,p, consist of U=2alpha+e_F and V=2beta+e_B initial zeros, respectively, and then alternating 1,0,1,... . The prefixes cannot have an overlapping one. If U and V have the same parity, this forces p=max(U,V); if opposite parity, they are complementary beyond max(U,V). In either case counting holes gives
\[
h_l=\lfloor(U+V)/2\rfloor.
\]
Define
\[
A=(1-2e_F)(p-2\alpha)+(1-2e_B)(p-2\beta).
\]
For opposite flags, |A|=2|alpha-beta|<=2h_l. If both flags vanish, p=2max(alpha,beta), and A=2|alpha-beta|<=2h_l. If both flags are one, p=2max(alpha,beta)+1, and A=-2(|alpha-beta|+1), again |A|<=2h_l.

Reflecting rows gives a right-hand quantity C, and |C|<=2h_r for the number h_r of holes on rows q+2,...,a-1. Every omitted edge between p and q contributes two holes, because both masks vanish on its rows. In particular h_l+h_r<=h.

For a wave from x at index L, if e_l,e_r are its contraction flags and r=d-u, direct substitution in l=|x-L| and r=|d-x-L| gives
\[
2L=d-(1-2e_l)l-(1-2e_r)r,\qquad
2x=d+(1-2e_l)l-(1-2e_r)r.
\]
Adding the analogous equations for y,R gives
\[
2(T-(a-1))=-A-C,\qquad 2(x+y-d)=A-C.
\]
Hence the two bounds follow from |A|+|C|<=2h. If h=1 there is no internal omitted edge and exactly one boundary has one hole. For that boundary U+V=2 or 3. Substitution of (U,V)=(0,2),(2,0),(1,1),(0,3),(3,0),(1,2),(2,1) in the formula for A shows that its value is either 2 or -2. The other boundary has value zero. This proves the exact one-hole conclusions.

## 2. A single nonzero-vertical hole in a terminal bridge

**Theorem 2.** Suppose a segment begins at D_x with zero preceding vertical mask, ends at the empty horizontal mask, and consists of L hole-free columns, one single-hole column with nonempty vertical mask O, and R terminal hole-free columns. Then
\[
m-2+\delta\le T=L+1+R\le m+1,\qquad
|2x-d|\le 2+\delta.
\]
All hole-free columns use positive vertical masks.

Proof. First consider R>=1. By exact terminal erosion, the last vertical matching consists of runs of l_i adjacent dominoes separated by isolated uncovered rows. All l_i>=R. The first terminal matching has runs of l_i-R+1 dominoes; the preceding vertical mask O is contained in its erosion B, whose runs have l_i-R dominoes. From the left, O is contained in the canonical matching F from Theorem 1. An omitted F edge must contribute at least one hole, since both its rows have left horizontal bit zero and the right horizontal mask is independent.

If O has edges in two B runs, the gap between the last possible edge of the first and the first possible edge of the second is at least 2R+3; since actual edges have the same parity, there are at least two omitted F edges between them. This contradicts the single hole. Thus O lies in one main B run. For each other terminal run the right horizontal mask vanishes on an interval of 2(l_i-R+1) rows and O has no edge there. The left mask is independent and hence there must be at least l_i-R+1 holes in that interval. There can therefore be at most one extra run, and if present its length is exactly R and its two-row interval contains the unique hole.

If there is just one terminal run, write its last covered interval as [e_l,e_l+2l-1], where e_l,e_r in {0,1} count the uncovered endpoints, so a=2l+e_l+e_r. The possible B edges run from e_l+R to e_l+2l-R-2, in steps of two. The right horizontal mask vanishes on that covered interval extended by one row at each end, and alternates outward starting with a one. This follows directly by reversing the terminal erosion recursion. Apply the boundary count in Theorem 1 with the right mask's two contraction flags both one. The signed sums A,C still satisfy |A|+|C|<=2. The left wave identities and the displayed endpoints of B give
\[
2T=2l-A-C,\qquad 2x=d+e_l-e_r+A-C .
\]
Thus |T-l|<=1 and |2x-d|<=2+|e_l-e_r|. For even a the possibilities are l=m or m-1 and e_l=e_r; for odd a l=m and |e_l-e_r|=1. These give the theorem.

If there is an extra run, all holes are confined to its two-row interval. An omitted F edge produces a hole, and there is at most one omitted F edge. It cannot reach the extra interval: for an extra run to the right, the interval begins at least 2R+2 rows beyond the last possible main B edge start; a single omitted F edge adjacent to the last actual edge can extend at most three rows beyond that edge start. The left case is reflected. Thus F=O. Similarly every omitted edge of the main B run would require a hole in the main interval (the right horizontal mask vanishes and the left mask is independent), so O equals the main B run. Immediately outside its covered interval the right horizontal mask is zero and there is no hole, forcing the left bit to be one. Both left wave contraction flags are therefore zero. Its number of edges is L+1, while that of the main B run is l_main-R. Hence T=l_main. If the extra two-row interval had a row on both sides, the right bits on both adjacent rows would be one, and the left bits both zero. The adjacent rows differ by three and are on the same side of the left wave's covered interval, where the left mask alternates. This is impossible. The extra interval must touch the row boundary, which requires R=1 and no uncovered endpoint on that side. Consequently a=2l_main+3+e_other with e_other in {0,1}. If the extra run is at the right, the midpoint of the left wave's expanding matching is x=e_other+l_main-1=m-2. For even a, l_main=m-2; for odd a, l_main=m-1. Reflection handles an extra run at the left. The asserted inequalities follow.

Finally if R=0, the right horizontal mask is empty. Omitting any F edge would give two holes, so O=F. Let l,r be the distances of the first and last F edge starts to the corresponding boundaries (r=d-u), and e_l,e_r the contraction flags. The outside hole count is
\[
\lfloor(l+e_l)/2\rfloor+\lfloor(r+e_r)/2\rfloor=1.
\]
Hence l+r<=4. A contracting boundary contributes at most 2 to its distance, and if it has positive distance it uses at least one hole. Thus the signed sum S=(1-2e_l)l+(1-2e_r)r is between -2 and 4. Since l+r has parity a, T=(a-S)/2 belongs to the asserted interval. For even a, if l+r=4 then the distances are 1 and 3, with both flags zero; otherwise l+r<=2. Thus the absolute signed difference is <=2. For odd a l+r<=3, so it is <=3. The second wave identity yields the stated bound on x. This completes the proof.

## 3. Restricted global modular upper bound

**Theorem 3.** Let b>=a and suppose a packing of a (2a-1)-by-2b rectangle gains c>=1 over ceil(ab/2). Put epsilon=ab mod 2 and k=m-epsilon-2c, and write b=qa+r, 0<=r<a. Assume:

- |E(0)|=m and every actual hole column has exactly one hole;
- between successive zero-vertical hole columns (including the first and last gaps), at most one nonzero-vertical hole occurs;
- if the initial gap has a nonzero-vertical hole, E(0) is a single-defect mask.

Then
\[
q+\operatorname{dist}(r,S_a)\le k,\qquad
S_a=\begin{cases}\{m-1,m\},&a\text{ even},\\ \{m\},&a\text{ odd}.\end{cases}
\]
Equivalently, the gain c cannot exceed the constructive correction in [the modular-band lower bound](modular-odd-bands-agent15.md):
\[
\max(0,\lfloor(\min(r+1-\delta,a-r-\delta)-q)/2\rfloor).
\]
For odd a the two expressions agree by the parity of epsilon.

Proof. The signed barrier and the initial ghost column give at most k actual holes, with k<=m-2; every hole-free column uses positive vertical masks. A zero-vertical single-hole separator has single-defect masks on its two sides with adjacent indices, as in the one-hole theorem. Let z count these separators. If z=0, the full packing is terminal and has at most one nonzero-vertical hole. Without a hole its length is at most m; with a hole, the assumed initial defect and Theorem 2 bound it by m+1. Both contradict b>=a (positive gain requires a>=4).

Thus z>=1. Each internal gap between separators is either empty, a full hole-free wave of length a-1 (reflection of its defect index), or a bridge of length a-1 plus or minus one (defect index differs by exactly one from the reflected index) by Theorem 1. The terminal gap starts at a single-defect mask. If hole-free, its length R0 belongs to S_a by exact terminal erosion, and its initial defect index lies at distance <=delta/2 from d/2. If it has a nonzero-vertical hole, Theorem 2 gives length R0+tau for some R0 in S_a, |tau|<=1, and initial defect index at distance <=1+delta/2 from d/2. The initial gap with a hole is another bridge by assumption.

If instead the initial gap is hole-free, read it backwards from the first separator. Its starting wave parameter at the separator must lie at distance <=delta/2+k from d/2: trace back from the terminal gap, charging at most one per separator and per nonzero-vertical hole (Theorems 1-2), while exact reflections and empty gaps preserve distance. Since k<=m-2, that parameter is interior, i.e. 1<=x<=d-1. Every interior state of this wave has a zero block of length >=4 and hence fewer than m ones; the given |E(0)|=m forces the initial gap to be empty or a full wave.

Let j count the nonempty initial/internal gaps (not the terminal gap), and let w count nonzero-vertical holes in these gaps. Let h_t be the number of holes in the terminal gap (zero or one). There are p=z+w+h_t<=k actual holes, and
\[
b=j(a-1)+z+\sigma+R_0+\tau,\qquad |\sigma|\le w,\quad |\tau|\le h_t .
\]
Because j<=z, we have |b-aj-R0|<=p-j<=k-j. Since R0>=m-1, R0<=m and k<=m-2, it follows that 0<b-aj<a. Therefore q=j, r=b-aj, and dist(r,S_a)<=k-q, as claimed.

The hypotheses cover arbitrarily many nonzero-vertical holes, provided their gaps are separated by zero-vertical single-hole columns; they do not prove that every maximizer has this structure. An unrestricted counterexample to the conjectured formula must evade at least one of the three hypotheses. In particular, treating every nonzero-vertical hole merely as a wasted full wave loses information; the reflected-defect and signed length constraints retain the exact modular residue.

## 4. Reproducible checks and open boundary

[Independent exact transition checker](../sims/wave-bridge-agent15.py) enumerates legal vertical matchings and independent horizontal masks without using any wave formulas. For a=3,...,14 it checked 22,432 defect-to-defect bridges with 1--4 holes in the exceptional column, including 2,444 one-hole cases, and 326 one-hole terminal bridges. All assertions passed. The proofs above are analytic and do not depend on these finite ranges.

The unresolved cases include multiple holes in a single zero-vertical column, several nonzero-vertical holes in one gap, and initial masks with insufficient horizontal occupancy. No unrestricted modular upper bound or complete original-problem solution is claimed. Independent review and priority pending.
