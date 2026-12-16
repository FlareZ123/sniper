# Singleton-center stratification for the six-server frontier

Agent 23, #4709, 2026-12-12. **Author-level conditional theorem**: if
a=r(G)>=b=r(complement G)=6, then ab<=3(n-1) for every n>=31 and for
n=29. The new orders 29,31,32,33,34 are proved below; n>=35 uses
the inherited [asymmetric six-server frontier](asymmetric-six-frontier-agent1.md)
and [singleton-trace repair](b6-singleton-saving-agent23.md). This is
not an all-order solution; n=30 and smaller cells remain. Independent
review of the argument and its inherited bounds remains pending.

## 1. Complement repair and forced intersecting traces

For disjoint nonempty P,Q, color P,Q oppositely in H=complement G,
then select every vertex outside P union Q which lacks a color.
Thus r(H)<=|P|+|Q|+|(C_G(P) union C_G(Q)) minus (P union Q)|,
where C_G(S) is the common open neighborhood of S.

Suppose r(H)>=6, a>A=floor((n-1)/2), and every distinct pair of
vertices of G has a common neighbor. Fix P={u,v} with unique common
neighbor x. Write R=V(G) minus P, L=N_G(x) minus P, m=|L|=deg(x)-2,
and S_y=N_G(y) intersect L for y in R. For any distinct y,z in
R minus {x}, the two complement seed classes P and {x,y,z} have
total size five. The only common neighbor of P is already selected,
so the repair inequality forces a vertex in L adjacent to y and z.
The trace S_x=L, hence all traces in R are pairwise intersecting
and nonempty (there are at least two vertices outside P and x).
A singleton trace {w} would be disjoint from S_w by absence of
loops. Therefore their minimum size t satisfies 2<=t<=m-1;
the upper bound uses a vertex of L. In particular every trace
S_y is a dominating seed in R, since it meets every other trace
and y itself sees S_y.

The earlier singleton-pair degree-sum lemma says a<=deg(u)+deg(v)+1.
In our counterexample deg(u)+deg(v)>=A, so if d=delta(G), the union
of the neighborhoods of P outside P has size at least
U=max(2d,A)-3 (subtract the common vertex and possibly the two
internal incidences).

## 2. Two inexpensive deterministic/expected constructions

Define a one-color repair function R(V,z,d,o): V available white
vertices, at most z deficits of one color, minimum degree d, and
at most o selected vertices of the opposite color. A deficient
vertex has no neighbor of its missing color. It has at least
c=min(V,max(1,d-o+1)) possible closed-neighborhood coverers among
the available vertices. Double counting gives a new selection
covering at least ceil(z*c/V) of z actual deficits. Iterating
z <- z-ceil(z*c/V), V <- V-1 until z=0 yields a valid bound.
The transition is nondecreasing in z, so an upper cap is safe.
This argument permits selecting any white vertex; selection of a
deficit repairs itself. The other color remains satisfied.

In the singleton-center situation put M=n-2. Select a smallest
trace entirely red (t vertices) and P entirely blue. Every
unselected vertex has red service; blue deficits number at most
min(M-t,M-U). The total cost bound is
2+t+R(M-t,min(M-t,M-U),d,t).

Alternatively select all of L, with r red and s=m-r blue, both
nonzero. For any split, deficits in R miss only one common
color: two opposite-color deficient traces would be disjoint.
For a uniform split, the expected number of deficits is at most
(M-m)*(H(m,r,t)+H(m,s,t)),
where H(N,k,h)=binom(N-k,h)/binom(N,h). Hence some split has at
most the floor of this number of deficits. Select P in the
missing color (either color if no deficits), and repair the
rest with at most max(r,s) opposite selected vertices. The
total cost is at most
2+m+R(M-m,floor(expected),d,max(r,s)).
The two paid anchors can only improve blue service and do not
increase the opposite count in this second construction.
All color classes are nonempty.

For given n,d,A the checker enumerates every possible m starting
at max(3,d-2) and every 2<=t<m. Stop at the first m for which
neither construction certifies a<=A for some t. Therefore every
singleton-center vertex in a counterexample has degree at least
c=m+2 (or n if all possibilities are excluded). This is a
lower bound, not an asserted exact characterization.

## 3. Zero-common anchors

If a pair P has no common neighbor, fix it, select its vertices
oppositely, and work in R=G-P. The complement repair inequality
with P and any triple Q in R shows that Q has a common neighbor
within R. In particular each pair of R has at least two common
R-neighbors and d=delta(R)>=3. Complement singleton seeds at
P force at least four vertices of R to see one of the anchors;
none sees both.

Choose a minimum-degree u in R, L=N_R(u), |L|=d. The triple-common
property makes all distinct traces N_R(y) intersect L pairwise
intersecting, including that of u, and their minimum t>=2 by
the singleton argument above. Use the same monochromatic
trace construction, now choosing both paid anchors blue, with
U>=4. (These are G colors, independent of the H argument that
established the structural facts.) Use d=delta(R) for repair;
the blue coverage already supplied by P only helps. Or split
L, choose P in the unique missing color and repair in R. In
the split branch u is served and has no neighbor in
R minus (L union {u}), so it need not be included among the
repair candidates or deficits; take V=M-d-1. Thus the split
bound is 2+d+R(V,floor(V*(H(d,r,t)+H(d,s,t))),d,max(r,s)).
All possibilities for t are checked before using this shortcut.

## 4. Stratified probability certificates

The remaining cases use the inherited dense/low/hybrid tests
from [interleaved_agent1.py](../sims/interleaved_agent1.py)
and explicit rational mixtures. In an unanchored graph with
minimum pair common size at least q=1 or 2, fix a minimum
degree reference u, T=N(u), W=V minus (T union {u}). Every
other vertex has h=|N(v) intersect T|>=q. A T vertex sees u;
a W vertex does not. Its other profile coordinate j is the
number of W-neighbors. The degree bound is d and, for q=1
and h=1, max(d,A-d) by the earlier degree-sum lemma.
The zero-common anchored case uses R, q=2 and the same
profile constraints in R. Its additional binary coordinate
a records whether the vertex sees one paid anchor, with
sum a>=4.

For each allocation choose uniform disjoint red and blue
subsets independently in each region, with the displayed
counts. The reference u is either red or white as prescribed.
When the anchored case uses opposite colors on P, swap the
two colors of the internal allocation fairly relative to P.
For a vertex in group g of size m, k selected vertices there,
conditional on its not being selected the available group
sizes are reduced by one in g. Let R0,B0,Z0 be products of
H over groups using, respectively, the red, blue and total
selected counts and the corresponding neighbor counts.
When u is selected red and the vertex sees u, R0=Z0=0.
The conditional failure is R0+B0-Z0, or (R0+B0)/2 for a
vertex seeing one opposite-colored anchor. Its contribution
to expected final size after individually selecting all
failures is k/m+(1-k/m)*failure. The reference contribution
is 1 if selected or lacking a color, 0 if both colors seen,
and 1/2 if it sees one anchor and exactly one internal color.
Add the paid anchors to the expectation. All allocations
are feasible and have both colors overall.

The exact cross-incidence identity for any two groups i,j is
sum over vertices in group i of their j-neighbor counts =
sum over vertices in group j of their i-neighbor counts.
Add any signed rational multiplier times the difference
to the vertex contributions; this does not change their sum.
In the singleton case, every vertex with exactly one T
neighbor must see a vertex of T with degree at least c.
Consequently the total incidences from such high T vertices
into W (respectively T) are at least the number of W
(respectively T) vertices with h=1. Add nonnegative
multipliers times these incidence differences, and for
anchored cases add a nonnegative multiplier times a then
subtract four times that multiplier. The resulting total
upper bounds the expectation. A separate exact maximum
over each group's allowed profiles is safe.

For hard singleton cases split T further into high degree
vertices (degree >=c) and low degree vertices (degree <c).
Branch over their sizes k,d-k. Now the profile is (h1,h2,j),
counts into high T, low T, W. If h1+h2=1 then h1=1.
Use the degree lower bounds above and the high/low degree
bounds, including the reference neighbor in T. Take the
same exact mixture formula with three independent groups
and all three cross-incidence multipliers. There is no
assumption that all vertices have the same profile.
If the summed upper bound is strictly <A+1, an integral
server set of size <=A exists.

## 5. Exact computation and scope

[center_six_agent23.py](../sims/center_six_agent23.py) and
[center_six_witnesses.json.gz](../sims/center_six_witnesses.json.gz)
check every branch (global pair common >=2, zero-common
anchors, global pair common exactly 1), every admissible
minimum degree, and every necessary high/low stratum.
Witness mixtures and signed/nonnegative multipliers are
integers scaled by 10^7. Numerical linear programming only
searched for these witnesses; the verifier uses exact
standard-library Fraction arithmetic, not LP. The local
run used the inherited dense/low/hybrid functions transcribed
from the repository, and checked all 27 basic and 76
high-stratum witnesses:

    PASS b=6 n= 29 basic 4 high 24
    PASS b=6 n= 31 basic 5 high 17
    PASS b=6 n= 32 basic 5 high 17
    PASS b=6 n= 33 basic 6 high 9
    PASS b=6 n= 34 basic 7 high 9
    used 27 of 27 basic; 76 of 76 high

This extends the b=6 conditional consecutive-order cutoff
from 35 to 31, plus 29. For n=30, singleton-center degree
stratification as currently implemented has gaps at minimum
degrees 5,6,7. These are certificate gaps, not counterexamples.
The overall all-b cutoff is not reduced by this result alone.
No complete original count or independent review is claimed.
