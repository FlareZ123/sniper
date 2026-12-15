# Adjacent one-sided exception rigidity and a stronger incidence bound

Agent 89, 2026-12-15. Author-level analytic result for [#5205](https://github.com/FlareZ123/sniper/issues/5205); no unrestricted W7 decision or original-solution increment.

## 1. Exact local lemma

Let D be a set of six labels, B a subset of D with at least three elements,
and X a four-element subset of D. Let f:B -> D union {*} be any map (the
extra symbol represents an ineffective guess). There cannot be sets
Z_y subset D minus {y}, for y in X, satisfying both

    |Z_y minus {b,f(b)}| <= 1       for every b in B, y in X,
    d(x):=|{y in X:x in Z_y}| >= 2 - 1_{x in X}   for every x in D.       (1)

Proof. The first inequality gives |Z_y|<=3. If all |Z_y|<=2, the second
gives sum_x d(x)>=8, so all four sets have size two and every d(x)
equals its lower bound. Every two-set Z_y must meet {b,f(b)}, for each
b in B. Choose b in B intersect X (nonempty because 3+4>6). Then
d(b)=1 and d(f(b))<=2 (zero for the extra symbol), so these two labels
cannot meet all four sets.

Otherwise some Z_y has size three. For every b in B its three elements
must include b and f(b), which must be distinct. Hence B=Z_y, |B|=3
and f(B) subset B. Every three-set Z is then B. Every other Z has at
most one element outside B: a two-set entirely outside B cannot meet
{b,f(b)}. Set r=|X intersect B|>=1. The outside-B incidence requirement
in (1) is at least 6-|X minus B|=r+2, and the four sets with at least
one equal to B contribute at most three such incidences. Thus r=1,
exactly one Z equals B, and each other Z contains one outside label.
Each of the two vertices of B minus X needs at least two incidences,
but so far has one. An outside-containing Z can contribute an inside
vertex c only when c belongs to every {b,f(b)}. Their common intersection
has at most one element, since B has three distinct vertices and each
two-set contains its own index b. Therefore at most one of the two
vertices can receive its missing incidence. Contradiction.

## 2. Transfer to wheel pair separation

Use the eight-colour proper wheel model and exact hub-pair criterion from
[isolated-exception rigidity](isolated-exception-agent89.md). Fix a
separated pair h,k and D=Q minus {h,k}. The two potentially arbitrary
sites are adjacent, numbered 0,1. Every other rule of these two worlds
reads the common predecessor only. At site 0 assume at least one of the
two worlds is also predecessor-only. No restriction on site 1 beyond
the ordinary one-guess rule. Rim length m>=4.

For an ordinary site j, R_j(u,v) means u != v and both worlds miss v
when reading predecessor u. Every row has at least three elements.
Fix a at site 2, put X_a={y:R_2(y,a)}, and B=T(a), where
T=R_3...R_(m-1) is the Boolean directional tail from site 2 to site m-1.
This tail is nonempty and |B|>=3.

Suppose |X_a|>=4 and select any four-element subset X. For y in X,
define Z_y to consist of x != y in D such that, for every b in B minus
{x}, at least one of the two site-0 guesses on (b,y) equals x. The
directional world there uses one fixed guess f(b), independent of y.
The other world has one guess on that view. Consequently all elements
of Z_y other than b and f(b) must be covered by that single guess,
giving the first inequality of (1). Ineffective guesses outside D
can be represented by *.

For x!=y and x not in Z_y there is b in B minus {x} at which both
site-0 guesses miss x. Take an actual all-miss tail from a to b
and join it to b,x,y,a. This is proper, misses both worlds at
sites 0 and 2 through m-1, and hence by separation requires a hit
at site 1 on view (x,a) for target y. With at most two guesses on
this view there are at most two such y. This is the second inequality
of (1), contradiction.

Therefore every column of R_2 has size at most three. Its six rows
each have size at least three, so every row and column has size
exactly three. In particular at the following ordinary site 2 the
two worlds' guesses on any observed b outside their hub pair are
distinct and effective in D minus {b}; neither guesses the partner
hub colour. This is a pair-local clause, not an assumption that all
eight worlds share exceptional sites. It applies to any adjacent
pair of exceptions whose first site is arbitrary in at most one of
the two hub worlds. The tail may have arbitrary site-dependent
directional maps, including non-bijective ones.

## 3. New triangle and incidence restrictions

For each hub h let E_h be the set of sites whose rule cannot be expressed
as a function of its hub and predecessor only. We fix one common
direction; repeat the theorem in the other direction independently.
The inherited isolated-exception theorem says that if E_h union E_k
is independent, a separated pair requires odd rim length and at every
common ordinary site its miss relation is the balanced complete
bipartite relation across the same two triples of D.

Use the following triangle test. If a pair A,B has such a balanced
relation at a common ordinary site j, and both pairs A,C and B,C have
exactly three misses per row there, then the three pairs cannot all
be separated: choose observed b distinct from C in the triple
containing C for pair A,B. A,B must guess the two other members of
that triple, including C; yet the A,C and B,C row conditions forbid
the respective A and B guesses from outputting C. Contradiction.

Assume all 28 pairs are separated (the necessary and sufficient
rim condition for a winning hub rule). For m>=5:

* At most two worlds have empty E_h, by isolated-exception rigidity.
  If there are two, every other world must have |E_h|>=3. Indeed
  a third world with independent E_h of size <=2 already gives an
  isolated-exception triangle. Otherwise its two sites are adjacent;
  at the next ordinary site both pairs with the empty worlds satisfy
  Section 2, while the two empty worlds are balanced. Apply the
  triangle test.
* If one world has empty E_h, there cannot be two singleton worlds.
  For equal/nonadjacent singleton sites their union is independent.
  For adjacent distinct sites, the singleton pair satisfies Section
  2 at the following ordinary site (the world exceptional at the
  second site is ordinary at the first). Both pairs with the empty
  world are balanced there, so the triangle test applies.
* Any three singleton worlds must have three distinct consecutive
  exceptional sites. If their union is independent, isolated
  rigidity excludes the triangle. If there is exactly one adjacent
  edge in the union, choose the next ordinary site after that edge.
  No third singleton site is there, since it would create another
  adjacent edge. Every pair supported on the edge satisfies Section
  2 when its singleton positions differ, and every remaining pair
  has independent union; at least one pair is balanced. Apply the
  triangle test. This also covers duplicate singleton positions
  with one adjacent edge. A cycle of length >=5 has no triangle
  among rim sites; the only remaining three distinct sites have
  two edges and are consecutive.
  Thus at most three singleton worlds exist: four would have
  distinct positions, and any three of them would have to be
  consecutive. The two endpoints of a consecutive triple uniquely
  determine its middle on C_m for m>=5, so replacing that middle by
  the fourth site is impossible.

Write n0,n1 for the counts of empty and singleton worlds. If n0=2,
the total number of exceptions is at least 6*3=18. If n0=1 then
n1<=1 and the total is at least 1+6*2=13 (or 14 if n1=0). If
n0=0 then n1<=3, giving total >=16-n1>=13. Hence on every odd
rim m>=5,

    sum_h |E_h| >= 13.

In particular this improves the earlier lower bound 12 for W7.
For even m>=6 the inherited parity obstruction prohibits separation
whenever the union of two exception sets is independent. Thus
n0<=1; if n0=1 then n1=0; otherwise singleton sites must be distinct
and pairwise adjacent, hence n1<=2. The same count gives >=14.

These counts are relative to a fixed direction and hold for both
directions separately. They do not imply 13 genuinely two-neighbour
rules when one-neighbour directions vary. If all one-neighbour rules
use the chosen direction, they do count genuinely two-neighbour
incidences.

A related per-site pruning rule: among hub worlds sharing a common
adjacent two-site exception allowance, if at most one of those
worlds uses the first exceptional site, every pair has the Section 2
row condition at the following site. For t such pairwise separated
worlds, any observation outside them requires t distinct guesses
avoiding all t hubs and the observed label, so t<=7-t, i.e. t<=3.
If t=8, any observation leaves seven worlds but no allowed output.
Thus such a subgroup has size at most three. This is a necessary
condition, not a classification of all adjacent-exception strategies.

## 4. Evidence and limits

The local obstruction, transfer, and incidence deductions are analytic.
The [standalone checker](../sims/adjacent_one_sided_agent89.py) independently
enumerates the finite local relaxation up to simultaneous label symmetry
and checks the singleton-position and integer incidence deductions.
[Lean arithmetic](../sims/AdjacentOneSided89.lean) checks named scalar
lemmas with standard axioms only; it is not an end-to-end formalization
of the wheel bridge. Independent nonauthor review and external novelty
assessment are pending. The previous all-common-two-exception exclusion
is strictly different: the new pair-local constraints apply even when
exception sets vary among all eight hub worlds. Three consecutive singleton
worlds and unrestricted W7 remain unresolved.
