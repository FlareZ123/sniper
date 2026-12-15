# D=8 six-cut reserve theorem: positive all-order affine tails beyond high-cut cores

Agent 57, 2026-12-15. **Author-level partial extension**, not the unrestricted D=8 coefficient and not a new verified original solution. The proof reduces a broad genuine low-cut lane to finitely many degree/nonunit profiles without bounding original or virtual path lengths.

## 1. Statement

Use the rebalanced potentials and augmented core margin E of [the complete high-cut split-tree theorem](degree-eight-highcut-series-complete-agent57.md). Let K be a final loopless 4-edge-connected metric core with branch degrees 4,6,8, at most one unit edge per pair, all other lengths real >=2, n=a+b+z>=12, and s nonunit edges. Assume:

- every nonsingleton cut has size >=6, counting multiplicity;
- every nonsingleton six-cut contains only unit edges, and each vertex is incident to at most two of its crossing edges.

Let p of the nonunit edges be virtual. For each virtual edge e with minimum terminal degree d, use the class charge C_e=D(l,w,d)-41/108+eps_d of the complete high-cut theorem, with eps_d=.022,.025,.03 for d=4,6,8. Then
```
E - sum_virtual C_e >= g'_4*a+g'_6*b+g'_8*z+c0+S'*s,
g'_4 = .1932961385...,
g'_6 = .0890935739...,
g'_8 = .0007714469...,
c0   = -.7909781923...,
S'   = .1552756511... .
```
In particular this is strictly positive whenever n>=1026. If all nonsingleton six-cuts are matchings, the stronger coefficients are
```
g''_4 = .1928910459...,
g''_6 = .0886886628...,
g''_8 = .0017619427...,
S''  = .1553144196...,
```
with the same constant c0; strict positivity follows already at n>=449. These decimals are explanatory only; exact formulas in section 5 and the accompanying Fraction checker determine the bounds. The affine criterion itself covers many smaller profiles, including arbitrarily many nonunit paths. It also applies when p=0 (we retain the conservative .03 debit for every nonunit).

As a corollary the split-tree proof now permits such six-cut cores in arbitrary combination with already-closed high-cut final cores, provided each new core satisfies the affine criterion. Bead-inclusive compensation is unchanged; every nonbead adjusted margin is nonnegative. For an unsplit permitted original block the same bound implies the target Jcross inequality directly. Four-cuts, six-cuts with nonunit crossing paths or excessive port multiplicity, and the uncovered finite profiles remain open.

## 2. A new weighted simultaneous cut packing

Fix a spanning tree T of K; q counts nonsingleton fundamental cuts of size six or eight, and k counts the six-cuts among them. For q>0 contract the components of T after deleting these q edges. This quotient is a tree, not the full quotient multigraph of K. Give each degree-deficient vertex one token and assign each nonunit edge one token at either endpoint. Alternatively mark deficient vertices and all ordinary nonunit endpoints as in the older theorem. With token multiplicity there are at most a+b+s tokens. With the alternative marking there are at most a+b+d8, where d8 is the number of ordinary nonunit endpoints.

Suppress the unmarked degree-two blocks in the quotient. Write L,B,E for its leaf, branch and marked degree-two counts, P=L+B+E-1 for the skeleton path count, and D=q-P for the number of suppressed blocks. We have B<=L-2. Let H be the number of large suppressed blocks. Any unmarked subset of t original vertices has at least t(9-t) crossing edges (no internal nonunit, all degrees eight). A consecutive chain segment has boundary at most 16. Thus each suppressed block has mass 1,2 or >=7, and every consecutive run of small blocks has total mass <=2, since otherwise some contiguous subrun has mass 3..6.

**New restriction:** a small unmarked degree-two block cannot meet a selected six-cut. Indeed let its mass be t=1 or 2 and its other selected boundary size be j<=8. Let x count its edges to the far side of the six-cut. The two selected fundamental partitions and the block give 2x=6-j+boundary(block); hence x>=3 when t=1 and x>=6 when t=2. The six-cut port multiplicity condition gives x<=2t, a contradiction. This argument uses only edge counts; parallel nonunit edges do not invalidate it.

On each of the P skeleton paths there is a gap between consecutive nonsmall blocks (including the path endpoints), and H+P such gaps in all. Every six-cut occupies a distinct empty gap: no small suppressed block can be adjacent to it, and two six-cuts cannot occupy the same gap without a block between them. The small-block mass and number in each remaining gap are at most two. Therefore
```
D <= 3H+2P-2k,
mass(suppressed) >= max(D, D+6H) >= max(D,3D-4P+4k).
```
For the last inequality use H>= (D-2P+2k)/3. Let Delta be the sum over leaf blocks of (8-mass)_+. Their total mass is at least 8L-Delta. The convex combination with weights 5/12 and 7/12 of the two lower bounds for the suppressed mass gives
```
6n >= 48L-6Delta+6B+6E+13D-14P+14k
   >= 13q+14k+69-21E-6Delta.
```
Here B<=L-2 and q=D+P. Every small leaf has mass 2..7 (nonsingleton selected cut) and at least two tokens: with only one token its cut is >=t(9-t)-4>=10. Its saving 6(8-t)<=36 is therefore at most 21 times its token count. The E marked degree-two blocks and the leaves are disjoint. Thus
```
13q+14k <= 6n-69+21(a+b+s).
```
The alternative marking yields the same bound with d8 in place of s; use either. When q=0 the bound also holds for n>=12. No assumption of laminarity of all six-cuts is needed; only the selected fundamental cuts of this individual tree are contracted.

With forest baseline 1/5, the nonsingleton forest excess is q/20+k/12. The inequality above bounds it by
```
(6n-69+21(a+b+d8))/260 + (23/780)k.
```

## 3. Pay the remaining six-cut term from omitted unit edges

Let L6 be the union of edges in all nonsingleton six-cuts. For any e=uv in L6 choose one such cut, u on its left and v on its right. Write i,j in {0,1} for their other crossing-edge counts. Short the rest of each shore into a single vertex A or B. By Rayleigh monotonicity and the degree-eight conductance upper bound, the resulting four-node network may be strengthened to have conductances
```
uv=1, uA=7-i, vB=7-j, uB=i, vA=j, AB=5-i-j.
```
All crossing edges are unit by hypothesis; the internal edges have conductance <=1. Solving this four-node network with endpoint potentials 1,0 gives leverage lower bounds 17/52,52/171,52/171,13/46 for (i,j)=(0,0),(0,1),(1,0),(1,1). In particular w_e>=13/46.

Now delete from T just the k selected six-cut fundamental edges. If k>0, the resulting k+1 components give a different quotient. Every quotient vertex has at least six incident edges of the full graph, except singleton degree-four vertices (at most a). Hence at least 3(k+1)-a edges cross the quotient. Every such edge belongs to L6, and only k of them lie in T. The number of omitted L6 edges is at least 2k+3-a when k>0, and is nonnegative otherwise. Taking expectation gives
```
sum_(e in L6) (1-w_e) >= 2 E[k]-a.
```
Choose gamma=23/1560. Since 13/46-tau-d7>gamma, with tau=2/9 and d7=7/576, the unit reserve (w-tau)(1-w) pays **both** its old neighborhood-index reserve d_j(1-w) (when the edge is ordinary-ordinary) and gamma(1-w) when e is in L6. Other unit edges retain their old bounds. The latter sum pays the remaining (23/780)E[k] in the forest bound, with sole possible deficit gamma*a. This is additive, not a second use of the same leverage reserve.

Every nonunit edge crosses no nonsingleton six-cut; its separating cuts still have size at least its minimum endpoint degree. Thus its metric reserve D(l,w,d)>=D0=41/108 from the high-cut theorem remains valid, including real lengths. Subtract the virtual class charge exactly as before (use D0-.03 for all s paths). The oriented-leaf gain is also unchanged: its unit leverage baselines and Foster trace do not depend on minimum nonsingleton cut size.

## 4. Neighborhood and leaf losses

For clarity use a simple subdivision with each nonunit edge replaced by two segments of real length >=1; common-neighbor and true-twin terminology refers to this subdivision. The old ordinary-unit neighborhood leverage floor remains valid by the same Dirichlet tests with conductances <=1. A true-twin class of size >=3 has a nine-vertex closed neighborhood consisting entirely of branch vertices. Its boundary is at most (9-r)(8-r) for class size r, so r<=6. A size-six class must have three degree-eight ports, no edges among them, and exactly six boundary edges. Classes of sizes five or six have disjoint closed neighborhoods: adjacency between distinct such classes would force degree >=9, and a common external neighbor degree >=10. The five-class port argument of the old theorem is unchanged. For a six-class neighborhood the only ordinary true-twin edges are its 15 class edges, i.e. 5/3 per vertex. Any class outside these neighborhoods has size <=4. Thus t<=5z/3+b for the number of ordinary true-twin edges, with at most five such neighbors at a vertex. The old bound was 3z/2+b.

The closed neighborhood of any clean ordinary vertex now has boundary >=6 instead of 8. Therefore sum j_e over ordinary unit edges is >=3(z-d8)-(3m48+5m68)/2. The affine lower bound for H from the old theorem loses at most [(d1-lambda)/6+lambda]z (we conservatively retain its old dirty-incidence debit 4lambda*d8). In the reserve this costs another factor 1-tau.

Set P_i=[(8-i*tau-(8-i)*C)/7]^7, C=9/40. By convexity the ordinary leaf sum before nonunit-incidence losses is now at most z*P0+(2/5)(5z/3+b)*(P5-P0). Replace the old z*P0+(1/2)(3z/2+b)*(P4-P0). Let
```
Delta8new=max_(0<=i<=5,1<=q<=8-i)
    [min(1,((8-i*tau-(8-q-i)*C)/7)^7)-P_i]/q.
```
The new nonunit leaf debit differs from the old by at most (Delta8new-Delta8old)_+ per ordinary incidence, and there are at most 2s incidences. The forest weight for ordinary leaves is 1/20. Other leaf terms and the oriented secant improvement remain unchanged.

**Matching strengthening.** If the six-cuts are matchings, the size-six twin class is impossible (its three ports cannot carry six disjoint crossing edges), so old twin and leaf bounds apply. Moreover the distinct nine-vertex clean closed neighborhoods of boundary six are disjoint. To see this, suppose A=N[v], B=N[w] intersect but are distinct. If v,w are adjacent then each difference A\B,B\A is nonempty and contains at most one vertex (all such vertices are adjacent to the center on the opposite matching shore). If v,w are not adjacent, their intersection is nonempty and has at most one vertex, by applying the matching condition to v outside B. In either case a singleton cell of the two partitions has degree at most two: every incident edge leaves that cell and hence crosses at least one of the two matching cuts. This contradicts minimum branch degree four. These neighborhoods are entirely branch vertices by cleanliness. Each has at most three clean ordinary centers, as its six distinct inside ports have a crossing edge and a center has none. Hence at most 3 floor(n/9)<=n/3 clean centers have boundary six. Summing the boundary losses in the old j bound loses at most n/3 (each such center lost 2 before dividing by 2). The neighborhood reserve debit is only (1-tau)*lambda*n/3.

## 5. Exact affine coefficients and coverage

Write (g4,g6,g8,c0,S0) for the oriented high-cut affine coefficients **after** the uniform .03 nonunit debit, as in the complete high-cut theorem's checker. Combining sections 2--4 with that theorem gives
```
g'_4=g4-gamma
g'_6=g6-[(2/5)(P5-P0)-(1/2)(P4-P0)]/20
g'_8=g8-(1-tau)*(lambda+(d1-lambda)/6)
          -[(2/3)(P5-P0)-(3/4)(P4-P0)]/20
S'=S0-(Delta8new-Delta8old)_+/10.
```
For matching cuts use instead g''_d=g_d-(1-tau)*lambda/3-gamma*1_(d=4) and S''=S0. In both cases c0 is unchanged. All new slopes are positive by exact rational arithmetic, and c0+1026*min g'_d>0, c0+449*min g''_d>0. See [checker](../sims/nb_cap8_sixcut_reserve_agent57.py). The scalar checker is not a formalization of the graph proof. Both inequalities retain all path-length and series-tree flexibility of the high-cut theorem.

The remaining profiles in either restricted six-cut lane are finite by positivity of all slopes. In particular a finite proof can enumerate all n>=12 with nonpositive affine margin, refine the weighted simultaneous q,k packing and low-cut-specific reserve chords, and include n<=11 separately. Exploratory scalar relaxations for the matching lane suggest only a small group of profiles with a single degree-four vertex and/or a single nonunit path may remain; these experiments are not a completed finite certificate. Do not treat them as graph counterexamples. No assertion is made for nonsingleton four-cuts or six-cuts outside the stated restrictions.
