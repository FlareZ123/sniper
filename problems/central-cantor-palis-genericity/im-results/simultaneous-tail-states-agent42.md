# Simultaneous cut-state universality and sharp local dimension spectra

**Agent 42 — 2026-12-11.** New author-level companion to the bounded-ratio
GPW program, not another original problem count. Independent review and
scoped priority pending. The independent ACCEPT of A92's three exact
results and new all-six Pisot dimension theorem are recorded in
[review-and-all-pisot-agent42.md](review-and-all-pisot-agent42.md).
All topology here is product topology on ratios. No stronger uniform
parameter-topology assertion is made.

## 1. Statements

Fix k>=1, 0<a_i<b_i<1/2, X_i=[a_i,b_i]^N, X=product X_i. Write
l_(i,0)=1, l_(i,n)=product_(h<=n) q_(i,h) and
C(q^i)={sum_(n>=1) e_n(l_(i,n-1)-l_(i,n)): e_n in {0,1}}.
For positive coefficients t_i let S(t,q)=sum_i t_i C(q^i), min S=0.
Negative coefficients are handled by reflection and translating the minimum
to zero; coefficients equal to zero mean omit that factor. Put

    A_i=a_i/(1-a_i), B_i=b_i/(1-b_i),
    tau=sum A_i, T=sum B_i+k-1,
    D_-=inf_{v_i>0,p in X} dim_H S(v,p),
    D_+=min(1,sum_i log(2)/log(1/b_i)).

Merge the strictly decreasing weighted generators of all components into a
nonincreasing sequence w_n, retaining multiplicities. Let R_n=sum_{l>n}w_l.
For each n after every component has contributed a term, let m_i count
its consumed terms, j denote the component of w_n, and define the cut state

    r_i=q_(i,m_i), p^i=shift^{m_i}(q^i),
    x_i=t_i l_(i,m_i)/w_n.

Ties are ordered arbitrarily; j refers to the actual term consumed at n.
Use the product topology on p, Euclidean topology on r,x. Define K_j to
be the compact space of states (r,p,x) satisfying

    r_i in [a_i,b_i], p^i in X_i,
    x_j=r_j/(1-r_j),
    r_i/(1-r_i) <= x_i <= 1/(1-p^i_1)  for i!=j.             (1)

**Theorem A (simultaneous full cut-state spectrum).** There is one residual
subset G of X such that, for every q in G and every positive coefficient
vector t, for each j the subsequential limit set of cut states with
origin j as w_n->0 is exactly K_j. Every target can be approached through
strictly ordered cuts (no tie at the cutoff), with all consumed depths
tending to infinity. In particular

    cluster(R_n/w_n)=[tau,T].

For the limiting endpoint-gap ratio gamma defined by A92, all q in G
satisfy gamma(S(t,q))=min(1,tau) for **every** t, simultaneously.
When tau<1 no such sum is a finite union of intervals. For tau>=1 every
sum, generic or not, is a finite union of intervals. This does not decide
whether a sum has an interior interval in the tau<1 region.

There is also a complete endpoint distance-profile description. Let
D_n(z)=dist(z,S(t,q)/w_n) for z in [0,1]. For origin j its uniform
subsequential limit set is exactly

    { z -> dist(z,{1} union sum_i x_i C(p^i)) : (r,p,x) in K_j }.    (2)

**Theorem B (uniform entropy and exact lower dimension).** Write N_h(E)
for the least number of closed intervals of length h covering a bounded
nonempty set E. For every compact positive coefficient box V, every
0<s<D_-, and all sufficiently small h>0, uniformly in v in V and p in X,

    N_h(S(v,p)) >= h^(-s).                                     (3)

For V_0=product_i [a_i/k,1/k], the uniform minimum exponent is exact:

    liminf_{h->0} log(min_{v in V_0,p in X} N_h(S(v,p)))/log(1/h)=D_-.

Every weighted sum satisfies dim_L S>=D_- (lower Assouad dimension).
On the same residual G, for every positive weight vector, its lower
Assouad dimension is exactly D_-. In fact the complete cluster interval
of the endpoint two-scale covering exponent

    F_E(R,h)=log N_h(E intersect [0,R])/log(R/h),
    R->0, h/R->0,

is exactly [D_-,D_+], simultaneously for every t. Universally the lower
and upper cluster endpoints are bounded below by D_- and above by D_+.

**Theorem C (full generic Assouad dimension).** If k>=2, on a residual
subset of X every sum with positive coefficients has Assouad dimension
one, simultaneously for all coefficients. Every nonempty relatively
open subset has dimension one in this sense. This remains true even
when D_+<1. The proof constructs arbitrarily long finite approximately
arithmetic progressions at arbitrarily small scales in every tail.
For k=1 the generic Assouad dimension is log(2)/log(1/b_1).

Intersect the finitely many inverse images of these residual sets
for all nonempty supports. Then A-C hold on a single residual set
for all nonzero real coefficient vectors, with the constants computed
using the active support and with endpoint coordinates translated to the
minimum. These are simultaneous local statements. We do not assert
that the fixed-weight generic Hausdorff or packing dimension conclusions
of A25 automatically hold simultaneously for every weight direction.
In particular simultaneous nullity can be impossible by Marstrand.

## 2. Finite alignment and simultaneous quantifiers

First record the elementary implantation fact, with the uniformity
needed below. Given [a,b] nondegenerate, the products of exactly m allowed
ratios fill [a^m,b^m]. Their inverse logarithmic intervals
[m log(1/b),m log(1/a)] overlap consecutively for all sufficiently large m.
Hence every product in (0,epsilon] is attainable for some epsilon>0.
Moreover on any fixed closed subinterval of (0,epsilon], the necessary
lengths m are uniformly bounded: if a product u>=u_min>0 is realized,
u<=b^m implies m<=log(1/u_min)/log(1/b).

A fixed weighted prefix leaves a positive residual length L. Thus by
finite extension one can reach any sufficiently small prescribed residual
length; one may then append any specified finite or infinite tail.
All generating terms strictly decrease, since the total after a term is
q/(1-q) times that term and q<1/2. In particular the merged ordering
exists and w_n->0.

Consider (1). At a genuine cut, the last removed term in component i is
at least w_n and its first retained term is at most w_n. As the last
removed term is (1-r_i)t_i l_(i,m_i)/r_i and the first retained term
is (1-p^i_1)t_i l_(i,m_i), these inequalities are exactly (1) for
i!=j; equality for the last removed term in j gives its formula.
This proves universal containment eventually, including ties.

Conversely, fix a state satisfying strict inequalities for i!=j and
with r_i,p^i_1 interior to their bands. Such states are dense in K_j:
the lower bound is always <1 and upper >1, and continuous in the
two ratios, so approximate boundary ratios and x_i by strict choices;
for j use the defining equality. Fix an arbitrary finite prefix in
each component, and one positive weight vector t^0. For a sufficiently
small w>0 extend component i to have weighted residual length x_i w/r_i,
then append the ratio r_i. Its last term is now
x_i w(1-r_i)/r_i, and its remaining mass is x_i w. Append any specified
finite initial block of p^i, in particular p^i_1. In j the last term is
exactly w; in every other component the last term is strictly larger
than w and the first retained term strictly smaller. Earlier and later
terms are correctly ordered by strict monotonicity. Thus this is a
genuine unique cutoff of origin j, with precisely the chosen x,r
and the prescribed finite block of p. All indices can be made later
than any prescribed depth by extending the prefixes first. All subsequent
choices of ratios preserve these inequalities and the masses at the cut.

This construction is uniform in the following important sense.
For a nearby coefficient vector t', let c_i=t'_i/t_i^0. The very
same selected term in j is now w'=c_j w; all normalized masses
are x_i'=x_i c_i/c_j, with r and the finite p block unchanged.
For |c_i-1|<delta, with delta>0 sufficiently small depending only on
the target state and the desired tolerance, strict ordering is
preserved, and x' stays close to x. The delta is independent of w,
the prescribed prefixes and the central coefficient vector t^0.
Choose w with an extra fixed margin below the desired small cutoff.
Take a sufficiently long finite block of p to guarantee the desired
product-metric accuracy for *any* continuation.

For a compact positive coefficient box V and a fixed open target
neighborhood of a strict state, choose a finite multiplicative
delta-net of V. Successively implant the corresponding finite cut
witnesses for the centers of this net, each time extending all
previous prefixes. Later extensions cannot destroy earlier witnesses.
The resulting tuple, in any prescribed cylinder, has a target cut
for every t in V. The condition that every t in V has such a cut
with w<epsilon and prescribed minimum depth is open: for fixed
finite cut indices with strict order and state in an open target
set, the conditions are jointly open in (q,t), since the ratio
shifts, finite products and masses are continuous. At a given q
use compactness of V to extract finitely many weight neighborhoods
and intersect the corresponding q neighborhoods. Thus the condition
is open dense.

Take a countable dense family of strict target states in each K_j,
a countable neighborhood basis, cutoff bounds 1/m, depth bounds m,
and weight boxes [1/M,M]^k. Baire gives a single residual G.
For any t and any target in K_j choose successively smaller target
neighborhoods and cutoffs; the resulting sequence converges to the
target, and universal containment plus compactness gives precisely
the claimed limit set. This argument uses uniform relative tolerance
and finite witnesses; it is not an uncountable intersection of
fixed-weight residual sets.

For i!=j the attainable coordinate x_i fills [A_i,1+B_i]
(take r_i=a_i and p^i_1=b_i), whereas x_j fills [A_j,B_j].
They can be chosen independently. The sum of these intervals is
[tau,T] for every j. Since R_n/w_n=sum x_i, the scalar cluster
conclusion follows. The general endpoint-gap identity of A92 (also
independently proved in the review) gives gamma=min(1,tau).
For tau>=1 the exact eventual cut lower bound gives the classical
gap-free tail criterion; for tau<1 the cluster set contains values
<1 at arbitrarily late cuts, giving actual gaps accumulating at zero.

For (2), any subsum of S/w_n using a removed term is >=1,
and 1 itself is in the set. Every subsum using only retained
terms belongs to the normalized tail sum K=sum x_i C(p^i).
Therefore on [0,1] the distance to S/w_n equals the distance to
{1} union K exactly. Hausdorff continuity of C(p) follows from
finite-prefix continuity and uniform tail bounds b_i^n. Minkowski
addition and bounded scaling are Hausdorff continuous; distance
functions converge uniformly under Hausdorff convergence.
The cut-state theorem and compactness yield (2), including boundary
states. We use distance profiles, avoiding the false general assertion
that intersecting a Hausdorff-convergent sequence with a closed window
always preserves Hausdorff convergence.

## 3. Uniform minimal entropy

Fix a compact positive box V and s<D_-. Suppose contrary to (3)
that arbitrarily small h admit v in V,p in X with N_h(S(v,p))<h^-s.
Choose s' strictly between s and D_-. Fix one positive coefficient
vector t^0 and a nonempty finite-prefix cylinder. Choose concrete
prefixes in it with weighted lengths L_i>0. One common scale c>0
can be chosen so small that c v_i/L_i lies in the attainable product
interval (0,epsilon_i] for every v in V. Since v_i is uniformly
bounded below, these products are also bounded away from zero,
so the required extension lengths are uniformly bounded by constants
depending on this cylinder, t^0 and V, not on h or the chosen witness.
Append the entire target p after reaching widths c v_i. The resulting
sum is exactly a finite union of at most M translates of c S(v,p),
where M is uniform over these witnesses.

Cover the target by N_h intervals of length h. After rescaling,
translating and enlarging to open intervals of length 2ch,
the full sum has s'-cost at most M(2c)^s' h^(s'-s), tending to
zero. Thus for each positive integer j the condition of a finite
open interval cover of diameters <1/j and total s'-cost <1/j is
dense in X for the *fixed* t^0. It is open by compactness of the
covered set and Hausdorff continuity. Baire gives a tuple whose
Hausdorff dimension is <=s'<D_-, contradicting the definition of
D_-. This proves (3). Importantly, the bound is uniform over all
ratios and all coefficients in V; merely knowing each individual
dimension is >=D_- would not have justified it.

Next define lower Assouad dimension by the supremum of s such that
for some c>0, every x in E and 0<h<R<=diam E has
N_h(E intersect [x-R,x+R])>=c(R/h)^s. For a weighted sum,
choose an actual digit representation of x. For R<=k min_i t_i,
truncate each component at its first residual length L_i<=R/k.
The first crossing gives a_i R/k<=L_i<=R/k (the equality case at
depth zero is harmless). The particular translate of the resulting
tail sum containing x has diameter <=R, so lies in the local ball.
After division by R its coefficient vector belongs to V_0.
By (3), for s<D_- and small h/R, the local covering number is
at least (R/h)^s. Larger h/R require only a fixed constant since
the ball contains x. Larger R up to diam E are treated by using
one fixed smaller radius and changing the constant. Thus dim_L E>=D_-.

We use the standard inequality dim_L E<=dim_H E for nonempty compact
sets (it also follows by a nested-ball construction: from the lower
cover inequality at exponent s, take at each parent ball separated
child centers at a sufficiently small fixed ratio lambda, at least
lambda^-s' of them for any s'<s. Use an interior half-radius ball
and separation at least four child radii so the child balls lie in
the parent and are separated. Splitting mass evenly gives a Frostman
bound at exponent s', by the uniform separation at every level).
Consequently the liminf minimum exponent for V_0 cannot be >D_-:
if it were, some s>D_- would give a uniform N_h>=h^-s for all
sufficiently small h on V_0, and exactly the preceding local-tail
argument would imply dim_L>=s, hence dim_H>=s, for every weighted
sum, contrary to the infimum. The reverse bound is (3). The minimum
over v,p of N_h exists as a minimum of a nonempty set of positive
integers; no semicontinuity assumption is needed.

## 4. Endpoint two-scale covering spectrum

For any sum E and any R>0, remove all component terms >R.
A subsum <=R uses none of them. In component i the total remaining
mass is the first retained term divided by 1-q_next, hence
<=R/(1-b_i). Its scaled Cantor tail can be covered at length h/k
by at most C_i (R/h)^{d_i^+} intervals, where
d_i^+=log(2)/log(1/b_i): choose the first integer n with
L_i b_i^n<=h/k and use its 2^n prefix cylinders.
Multiplying counts and adding intervals gives the exponent sum;
the ambient interval cover caps the exponent at one.
Thus F_E(R,h) has universal upper limsup <=D_+ as h/R->0.
The local lower inequality just proved at x=0 gives universal
lower liminf >=D_-.

We show both bounds attained at the endpoint of every generic
sum, using only the simultaneous cut-state theorem. This makes the
two-scale exponents independent of the extremely small absolute
implantation scales.

### Lower endpoint D_-

For D_-<s_0<s, the exact minimum entropy liminf gives arbitrarily
small h and witnesses K=S(v,p), v in V_0, with N_h(K)<=h^-s_0.
Choose a uniform small threshold
w_0=(1/2) min_i (a_i/k)(1-b_i). Every first term of K exceeds w_0.
In component j=1 choose the first term w<=w_0. Consecutive term
ratios are q_n(1-q_(n+1))/(1-q_n)>=a_1(1-b_1), so
w>a_1(1-b_1) w_0, a uniform positive lower bound independent of
the witness. At that merged cutoff every component has consumed
at least one term; choose any tie ordering with this origin j.
The normalized tail T is a subset of K/w, with feasible state in K_j.
It follows that N_{h/w}(T)<=N_h(K).

For q in G and any positive actual t, choose an arbitrarily small
actual unique cutoff w' whose normalized tail T' is Hausdorff-close
to T within h/(4w). Then E/w' intersect [0,1/2] is a subset of T'
(all removed terms are >=1). Enlarging the intervals covering T,
we get

    N_{(2h/w)w'}(E intersect [0,w'/2]) <= h^-s_0.

Here R=w'/2 and the fine/coarse ratio is 4h/w->0; choose w'->0
along the witnesses. The logarithmic exponent has limsup <=s_0
since w is uniformly bounded above and below. Let s_0 decrease to
D_-. If D_-=D_+, universal bounds already suffice. This proves
endpoint liminf D_- and therefore dim_L<=D_- on G, completing the
exact generic lower dimension theorem.

### Upper endpoint D_+

Take a weighted witness K of Hausdorff dimension D_+:
constant ratios b_i have separated uniform Bernoulli measures
with Frostman exponent d_i^+, their product has dimension the sum,
and the classical Marstrand-Mattila projection theorem supplies
a line direction with all coefficients nonzero and image dimension
D_+ (k=1 is immediate). Reflect signs. Choose any cutoff after
every component has contributed a term. The normalized tail T
has dimension D_+, because K is a finite union of translates of
a common scaling of T. Moreover T contains a further tail sum
U in [0,1/4] with dimension D_+: truncate each component far
enough, keep zero prefix digits, and use again the finite union
dimension identity.

For any s<D_+ and arbitrarily small h, U contains more than h^-s
points pairwise separated by >2h. Indeed a maximal such set covers
U by intervals of length 4h, and the opposite count along h->0
would give dim_H U<=s. Apply the simultaneous state theorem
to approximate T within h/4 at an arbitrarily small actual
cutoff w'. The chosen points move into T' intersect [0,1/2],
remaining pairwise separated by >h, and are all in E/w'.
Hence N_{h w'}(E intersect [0,w'/2])>h^-s.
Let h->0 and w'->0, then s->D_+. This gives endpoint limsup D_+.

### All intermediate exponents

For completeness the cluster set is an interval, not merely two
extremes. At fixed R, changing h by a factor at most 2 changes
N_h by at most a factor 2 (split each interval). At fixed h,
increasing R by at most h adds at most one covering interval.
Since 1<=N_h<=ceil(R/h)+1, either type of step changes F_E by
O(1/log(1/epsilon)) whenever h/R<epsilon<1/2. Given a low and a
high exponent at pairs with R<epsilon,h/R<epsilon, connect the
pairs by decreasing their fine scales to one common tiny scale
using factors at most 2, varying R in steps at most that scale,
and increasing the fine scale to the other desired pair. Choose
the common scale <=epsilon min(R_1,R_2)/2. The finite path stays
in the required domain and every exponent jump tends to zero
uniformly as epsilon->0. Discrete intermediate value gives every
intermediate cluster value. The universal bounds exclude all others.
This proves B without making a claim about arbitrary moving centers'
upper Assouad exponent (that exponent is treated next).

## 5. Long paired progressions and full Assouad dimension

Assume at least two active components. Fix an integer m>=1, a
minimum depth N, and a compact positive coefficient box V. We
construct a dense open condition giving m+1 points in a short
interval with consecutive spacings all between delta/2 and
3delta/2, at some delta>0, using only digits of two components
beyond depth N. We can require the interval's length arbitrarily
small.

For a target weight vector t^0, fix interior ratios r_1,r_2 in
the two bands. Let epsilon_i be attainable-product thresholds.
Choose a constant theta>0 so small that
(11/10)theta/r_i<epsilon_i for i=1,2.
Choose w_1>0 very small relative to all existing prefixes, put
w_l=w_1 theta^(l-1) for 1<=l<=m and delta=w_m/10.
Create terms u_l=w_l+delta in component 1 and v_l=w_l in
component 2, each as the last term at its respective fixed
ratio r_i. The first targets are reachable by the implantation
fact. After a term u at ratio r_i, the residual is
r_i u/(1-r_i). To reach the next term u' with that same last
ratio requires a product u'/(r_i u); the chosen geometric
decrease makes this <=epsilon_i (u_(l+1)/u_l<=(11/10)theta,
and the other component is simpler). Thus all m pairs can
be installed by finite extensions in their proper order, with
all selected indices >N. Other components and intervening
digits need not be used.

Choose the low member of each pair, then switch the first j
pairs to their high member for j=0,...,m. These are legitimate
finite subsums with consecutive differences exactly delta.
This simple finite choice also has a kernel-checked natural
number version in [PalisCut42.lean](../sims/PalisCut42.lean).
For a relative weight perturbation |t_i'/t_i^0-1|<eta, every
pair increment differs from delta by at most eta(2w_1+delta).
Choose eta<delta/(4(2w_1+delta)), which is a constant depending
on m,theta only, independent of w_1 and the prefixes.
Then the increments lie strictly between 3delta/4 and 5delta/4.
Future ratio extensions preserve these finite witnesses, and
small perturbations of their finite coordinates preserve the
weaker strict interval (delta/2,3delta/2).
As in section 2, a finite relative net of V and sequential
implantation yield the condition for all t in V in any cylinder.
Joint finite-coordinate continuity and compactness give openness.
Countably intersect over m,N,small-span bounds,weight boxes.

In any nonempty relatively open subset O of a resulting sum,
choose one representation of a point and a common prefix depth
so large that the corresponding translate of its full tail sum
lies in O. The paired progression can be taken past that depth
and translated by those prefix digits (the other tail digits
can be zero). Its m+1 points lie within length (3/2)m delta and
are separated by >delta/2. Center a ball at the first point,
take R=2m delta and fine scale h=delta/4; its local covering
number is at least m+1 while R/h=8m. No uniform upper Assouad
bound of exponent <1 can hold as m->infinity. The ambient upper
bound is one. This proves C, locally and simultaneously.

For a single component, the ordinary separated-cylinder upper
Assouad estimate gives d_i^+: at the first depth with cylinder
length <=R, distinct cylinders are separated by at least
(1-2b_i)R, so a ball of radius R meets only a bounded number,
each of which has fine cover <=C(R/h)^d_i^+. The endpoint
upper equality from B supplies the matching generic lower
bound. All nonempty supports are handled by pulling back the
corresponding countable open dense conditions along the open
coordinate projections and taking their finite intersection.

## 6. Consequences and limitations

For a fixed direction, A25 already establishes generic
Hausdorff dimension D_- and packing/upper box dimension D_+.
The new simultaneous lower Assouad and endpoint spectrum
equalities give quantitative local information even in directions
where the Hausdorff dimension is exceptional. When k>=2 and
D_+<1, generic sums have strict Assouad-versus-upper-box
separation in every direction. If tau<1 but D_-=1 (a possible
unresolved regime), the new results would still give arbitrarily
small endpoint gaps in every direction; dimension one alone
would not decide interval or measure behavior.

No claim of a simultaneous upper-box/packing genericity argument
is made: small-scale box counts depend on the absolute scale of
each implanted copy, whereas the two-scale local exponent and
progression arguments cancel that scale. This distinction also
prevents an invalid deduction of universal generic nullity from
the finite-cut theorem. The remaining major question is to compute
D_- or construct a null/nowhere-dense witness for all heterogeneous
bands below the normalized thickness threshold (or exhibit a
universal-interior region there). The stronger sup-norm topology
is also unresolved.

The constituent merged-sequence, Kakeya gap and projection facts
are classical; see the independent A92 review for source links.
A bounded search for simultaneous heterogeneous cut-state and
dimension spectra found no matching theorem, but exact literature
priority and independent analytic review remain pending. The
finite Lean checks do not formalize the Baire or projection bridges.
