# Exact near-multiple marked exchange via residue ladders (A30)

Status: new analytic companion to the already verified Lehtonen P7.4. This strengthens the equal-multiplicity symmetric **binary** mixed-block decision in [A81](triple-equal-agent81.md) (blob ad1b56379728aec2b66fd65df28a59755ac52b50). It solves the marked transposition in the near-multiple regime by an arithmetic test in O(h^2) integer operations, independent of the total count range. The unit and cyclic tests are still required for the whole three-class deck. No additional original-problem count; independent review and external priority pending.

## 1. Theorem

Let 2 <= a < b, a <= s <= 2a-2, and b <= as; in particular these assumptions hold in A81's nontrivial range under the two unit-swap tests U. Write s=a+g and b=ha+e, where 0 < |e| <= g+1. Here h>=1 and h<=s; if e<0 then h>=2. (If more than one such signed representation exists, either can be used.) Put H=h if e>0 and H=h-1 if e<0, and L=h+1.

The marked exchange is the comparison of F(i+aj+bk) with G(i+bj+ak) for all 0<=i,j,k<=s. Let W=a-g-1. Let M consist of the positive numbers floor(W/|e|) and ceil(W/|e|), counted once each. For m in M put q=m-1.

For every pair of distinct integers 0<=x<y<L, define
```
X = (s+q-x) mod L,    Y = (s+q-y) mod L,
K = floor((s+q-x)/L) + floor((s+q-y)/L) - q,
l = -[max(x,y)>=H],   r = -[max(X,Y)>=H],
d1 = q-ceil((q-x)/L)-ceil((q-y)/L),
d2 = q-ceil((q-X)/L)-ceil((q-Y)/L).
```
The mod operation takes its least nonnegative representative, and floors and ceilings are mathematical ones, even for negative numerators.

**Exact criterion.** The marked exchange forces F=G for all codomains iff there is NO m in M and pair x<y satisfying simultaneously
```
K <= l+r,   d1 >= -l,   d2 >= -r.                         (1)
```
Every successful obstruction gives a Boolean counterexample. There are at most two values of m and h(h+1)/2 residue pairs per value; the test uses O(h^2) integer operations and O(1) auxiliary storage, rather than a range DSU on N=(1+a+b)s. For m=1 alone, failure occurs iff s<=2H-3. In the case h=1 the criterion always passes.

## 2. Equality graph and the row decomposition

Let d=b-a>0 and u=i+a(j+k), so left and right counts are u+dk and u+dj. Regard each triple (i,j,k) as a vertex, joining two vertices if their left counts or their right counts agree. Equivalently, a common minor is an arbitrary value on each component; swapping j and k interchanges the left and right counts. Every integer between 0 and N is represented: i+aj fills [0,(a+1)s] because s>=a-1, and its translates by b for k=0,...,s cover [0,N] because b<=(a+1)s+1. Consequently F=G is forced iff every vertex is connected to its swapped vertex. If not, give its component value 1 and every other component value 0.

A component stays within a residue class of u modulo d. Fix such a residue and write u=u_*+d v for integer row v; one may translate the origin u_* freely. Put i0=u mod a in [0,a-1], t=(u-i0)/a. A **good row** has i0<=g. Its possibilities for (i,j+k) are (i0,t) and (i0+a,t-1), whenever the sums are in [0,2s]. If both are legal, all triples in the row connect: at total t and t-1, equal j or equal k connects nested integer j-intervals and connects consecutive j values through the adjacent total. If only one total is legal, it is 0 or 2s and the row is a singleton. Empty rows are immaterial. Every good row's components are therefore invariant under swapping.

A **middle row** has g<i0<a and only (i,j+k)=(i0,t). Distinct triples within it share neither count. All edges across rows may be generated using consecutive row steps: for fixed left count, the possible k's form a consecutive interval because i+aj fills [0,(a+1)s]; for a fixed k all representations share that left count. Since u=left-dk, these k's visit consecutive rows. The right-count argument is identical. This also proves that an unaligned component must lie in a consecutive run of middle rows with no contact to either neighboring good row.

Under 0<|e|<=g+1, the least residue i0 advances by e without wrapping between consecutive middle rows. For e>0 any positive wrap lands in [0,e-1] inside the good band; for e<0 the same is true of a wrap when running the rows backwards. The full middle runs (including rows with no valid t) have lengths floor(W/|e|) or ceil(W/|e|): traverse the W consecutive integers [g+1,a-1] by steps of size |e|, with every possible starting phase. Only positive lengths occur, and both indicated positive lengths are realizable by choosing the starting i0. Because u_* can be any integer in the selected residue modulo d, each such run can have arbitrary starting total t0 in Z: take u_*=i0+a t0. The total on row v=0,...,m-1 is
```
t_v=t0+(h-1)v.
```
Both adjacent exterior rows are good, possibly empty as tuple sets.

## 3. Ladder components and boundary contacts

On the run, let c=h-1, so a valid triple at row v is identified by j,k in [0,s] with j+k=t_v. Consecutive rows share a count exactly through the two moves
```
(j,k) -> (j+h,k-1) or (j-1,k+h),
```
provided both coordinates stay in [0,s]. They preserve the ordered residue pair (v+j mod L, v+k mod L)=(x,y); necessarily x+y=t0 mod L. The swap exchanges x,y.

Within a fixed pair, j lies in [max(0,t_v-s),min(s,t_v)] with j+v=x mod L. Writing w=(v+j-x)/L, each row is an integer interval [lo_v,hi_v], where the bounds are obtained by ceiling and floor of the indicated endpoints after adding v-x and dividing by L. As v increases, both bounds advance by 0 or 1, since the numerator endpoints advance between 1 and h<L. A forward step joins w to w or w+1. If two adjacent rows are nonempty, every cell has a neighbor in the other, adjacent cells in the lower row share the upper cell w+1, and adjacent cells in the upper row share the lower cell w. Therefore their union is connected. A row with at least two cells cannot be adjacent to an empty row, by the same endpoint bounds.

For x!=y we prove in section 4 that the nonempty rows form a consecutive interval. Thus for m>=2 all vertices of this ordered pair in the run form one component (even a single isolated nonempty row has at most one cell). For x=y, every maximal interval of consecutive nonempty rows is swap-invariant: a multirow interval is connected, and an isolated row has at most one cell, necessarily fixed by swap. The case m=1 is dealt with below.

The left boundary contact criterion for a middle tuple (j,k) at v=0 is
```
(j>=H and k<s) or (k>=H and j<s).                       (2)
```
At v=q=m-1 the right boundary contact criterion is
```
(j>=1 and k<=s-H) or (k>=1 and j<=s-H).                 (3)
```
Here sharing a count with the preceding row increases one of j,k by 1. With e>0, the preceding good row has least-residue total t0-c (the other total is one smaller), so the other coordinate decreases by h or h+1; the weaker requirement is h. With e<0, the preceding step wraps, and its least-residue total is t0-c+1; the weaker decrement is h-1. For the succeeding row, one coordinate decreases by 1. With e>0 its least-residue total is t_q+c+1, and its alternative total t_q+c gives the smaller increment h; with e<0 the least-residue total is t_q+c, and the alternative gives increment h-1. These derivations are exact: a coordinate pair satisfying the weaker requirement is in [0,s]^2 and hence realizes the corresponding legal total at the good row. An invalid total supplies no additional edge. Either contact aligns the entire ordered-pair component, because a good row is swap-invariant. If x!=y and the component has no contact, it is disjoint from its swapped component since all internal steps preserve the ordered pair.

## 4. Scalar elimination of starting total and contacts

Fix x!=y and write t0=x+y+Ln for an arbitrary integer n. At row v let x_v=(x-v) mod L, y_v=(y-v) mod L and
```
n_v=(t_v-x_v-y_v)/L
   = n+v-ceil((v-x)/L)-ceil((v-y)/L).
```
The coordinates have the form j=x_v+Lp, k=y_v+Lr' with p,r' nonnegative. The capacities are floor((s-x_v)/L), floor((s-y_v)/L), nonnegative since h<=s. Thus row feasibility means n_v>=0 and n'_v>=0, where n'_v is the analogous normalized sum for the complements (s-j,s-k); indeed n_v+n'_v equals the sum of those two capacities. The quantity n_v is nondecreasing by steps 0 or 1: the two distinct residues cannot both wrap in one step. The complementary n'_v is nonincreasing by steps 0 or 1, by the identical argument in the reversed row order for the complements. Nonempty rows are therefore consecutive.

Some row is nonempty iff n_q>=0 and n'_0>=0. Necessity follows by monotonicity. For sufficiency, take the first v with n_v>=0; if v=0 the second inequality holds, and otherwise n_v=0 so n'_v>=0 by nonnegative capacities. At the two ends these quantities are
```
n_0=n, n_q=n+d1, n'_q=K-n, n'_0=K-n+d2.
```
The last identity follows by reversing the row order and complementing j,k; their starting least residues are X,Y as in the theorem. In particular d1,d2>=0 and K+d1,K+d2>=0 (the capacities at the two ends).

Assuming the ordered pair occurs at some row, absence of left contact is exactly n<=l. Indeed if n<0 the left row is empty; if n>=0, it is nonempty by n'_0>=0. In that case (2) holds for a tuple exactly when max(j,k)>=H, since x!=y excludes j=k=s. For n>=1 every tuple has at least one coordinate >=L>H; for n=0 its unique tuple is (x,y). Hence the test n<=l. The right absence is similarly K-n<=r, applying the left argument to the complemented and reversed run. The same reasoning handles m=1 even when several vertices share the ordered pair but cannot connect to one another: if a boundary contact exists for that pair, every one of its vertices has that contact; otherwise the uncontacted vertex is unique. For a self pair x=y in m=1 any nonfixed tuple has a coordinate >=L and the other <s, so left contact. Fixed tuples require nothing.

The simultaneous conditions for a nonempty uncontacted nonself pair are precisely
```
max(K-r,-d1) <= n <= min(l,K+d2).
```
Existence of such integer n is equivalent to (1): compare the two lower bounds with the two upper bounds; the fourth comparison -d1<=K+d2 follows from nonnegative capacities and d1>=0. Conversely when (1) holds take n=max(K-r,-d1); choose a middle-run start i0 realizing the given m, and set t0=x+y+Ln. The pair has a nonempty uncontacted component, giving the explicit Boolean witness described in section 2. All other components align. This completes both directions.

For m=1 a nonfixed uncontacted pair is precisely two distinct j,k in [s-H+1,H-1], which exist iff s<=2H-3. For h=1 the only nonself pair is x=0,y=1; each row has the same total, and any nonfixed tuple has a coordinate >=1 and the other <s, so its left row contacts (if the run is nonempty then that row is nonempty). Thus all align.

## 5. Evidence and scope

[Python diagnostic](../sims/marked_ladder_check30.py) compares the formula with a direct parity DSU on the literal count graph. Under U for 2<=a<=18, a<b<(a+1)(a-1), a<=s<=2a-2, and the stated signed-remainder regime: **3,807 exact comparisons, 3,712 alignments, 95 failures**, all agree. Separate exploratory comparisons of the formula with the explicit ladder for 1<=h<=11, h<=s<=24, 1<=m<=19 and H=h or h-1 also agree. These tests are diagnostics, not premises of the theorem.

[Lean](../sims/MarkedLadder30.lean), Lean 4.36.0-rc2 with Std, checks the neighboring-row interval lemmas, distinct-residue one-step identity, integer capacity split, endpoint inequality elimination, and exact one-row threshold. All declarations compile; the combinatorial row construction, modular formulas, and witness are proved above, not claimed end-to-end formalized.

For |e|>g+1, a run may contain both kinds of residue step, so the single-modulus ladder argument does not apply. This and the separate cyclic test at s=s_A remain possible avenues for further analytical compression. The divisible case and s>=2a-1 were already settled by A81.
