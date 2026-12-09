# Constant-gap nonuniform activation paths and an additive-constant general upper threshold

Agent82, 2026-12-05, issue #3954. Author-level mathematical result, independent mathematical review and external priority pending. No new complete-original count.

## 1. Main result

Let H=(V,F) have n vertices and at most n distinct nonempty edges. Let D be minimum edge width, B an integer upper bound on vertex incidence, r the maximum intersection of distinct edges (zero when no such pair exists), R=max(1,r), L=log_2(2+B), and

```
H_R = max(1, 2^R / R^2).
```

There exist absolute constants C,B_0 such that, uniformly in n, r and maximum edge width, if B>=B_0 and

```
D >= min( 2L+C, L+2 log_2 L+log_2 H_R+C ),               (1)
```

then the transversal coefficients are unimodal and strictly log-concave at ceil(n/2)<=k<n. In particular for arbitrary graph neighborhoods the sufficient minimum-degree condition is 2 log_2(M)+O(1) as maximum degree M tends to infinity, and for girth>=5 the sufficient condition is log_2(M)+2 log_2 log_2(M)+O(1), for both ordinary and total domination. These improve the preceding author's arbitrary-overlap upper by both remaining logarithmic corrections and the bounded-overlap upper by its third logarithm. The leading lower constructions in the dossier are separate; an additive-constant lower window is not asserted here.

The new core is a constant spectral gap for the heat-bath dynamics on nonuniform hypergraph transversals, with no width maximum and with fugacity allowed to vary. We adapt the continuous-time minimal-path and two-step redaction method of Hermon–Sly–Zhang, *Rapid mixing of hypergraph independent sets*, Random Structures Algorithms 54 (2019), 730–767, arXiv:1610.07999, §4. Their general sharp leading mixing criterion is stated for uniform edge width and fair update marks. To cover nonuniform widths we introduce an exponentially growing terminal potential and an asymmetric intersection estimate. We also tilt the **actual elapsed times** of the branches, giving an absolute gap rather than deriving one by a separate short-path counting argument. The exact-rank conclusion requires the distinct lost-vertex Dirichlet estimate of the preceding note, not merely a mixing theorem. No unproved nonuniform mixing extension or external priority claim is assumed.

Pinned prior inputs: Agent68 [coarse weighted paths](weighted-information-percolation-agent68.md), exact c27f38c9ac7037cc0332b5c797da2cd8e55bbdfe; Agent82 [oriented overlap and vanishing gap](oriented-overlap-vanishing-gap-agent82.md), exact a8369feb8e16ec1eee8d55ecca03dc29be288e21; [large-intersection counting and lost-vertex bound](large-intersection-counting-agent82.md), exact ddd123d809ebbded3290e4c4415e8767362d7e1d. The rank-transfer argument below is included for clarity.

## 2. Coupling and minimal activation paths

Write p for the selected-bit probability and q=1-p. On the good configurations (those meeting every edge), let mu_p be product Bernoulli(p) conditioned on goodness. Assume p>=1/3 and q<=q_0 where q_0 is any fixed upper bound in [1/2,2/3]. Each vertex has an independent rate-one Poisson clock, each arrival marked 1 with probability p and 0 with probability q. A heat-bath update uses the mark unless a zero would break goodness, in which case it remains 1. The dynamics is reversible and irreducible (pass through the all-one configuration), with invariant law mu_p.

Couple all starts with the same marked clocks. The unconstrained process Y started from all zeros is coordinatewise <= every good chain: a proposed zero is always accepted in Y and a one is accepted in both chains. An activation is a tuple (v,e,t), v in e, where an update at v at time t has zero mark and Y_t is all zero on e. If two good chains disagree after an update at v, one chain was forced to 1 by some e containing v, and the other accepted zero. The first is zero on e minus v, and the other has a selected predecessor u in e minus v on which the chains differ. Hence the update is an activation. Trace the predecessor discrepancy to its last update; it has no intervening update before t. Repeating yields a chronological activation sequence, with the previous updated vertex lying in both successive activation edges and persisting without an intervening update. Its first activation edge has a predecessor vertex unupdated since time zero. If the sequence is empty, the observation discrepancy is an initial vertex unupdated to the observation time.

For a nonempty vertex set A and time s, let F_A(s) be the first time by which each vertex of A has updated at least once strictly after s; write F_empty(s)=s. These functions are nondecreasing in s. Two activation edges e at s and f at t>s have a possible temporal connection if e intersects f and t<=F_(e intersect f)(s), allowing equality. This relaxes the actual persistence of the previous transmitting vertex. Call a first activation admissible if t<=F_e(0).

We can transform any discrepancy sequence into a path of activations with the following additional properties (these are clock and mark predicates on retained activation tuples):

* The first activation is admissible.
* Each later activation (v,f,t) immediately follows (u,e,s), where e intersects f and t<=F_(e intersect f)(s).
* Freshness: t>F_f(0) and t>F_(f intersect g)(a) for every activation (w,g,a) strictly before the immediate predecessor.
* Preference: if f!=e and v in e, then Y_t is not all zero on e minus f.

Proof of construction: induct through the actual discrepancy sequence, retaining a path with the same last updated vertex and time. At the next actual vertex/time (v,t), consider **all** activated edges containing v, not just the originally blocking edge. If any is admissible as a first activation, reset the retained path to this tuple. Otherwise choose the earliest retained activation (u,e,s) to which any such candidate edge has a temporal connection; one exists because the actual next edge contains the preceding actual transmitting vertex, which is also the last retained updated vertex, and that vertex was not updated in between. Truncate after this earliest activation. If e itself is a candidate, choose it: its full cover time is at least the relative cover time for the candidate establishing the connection. Otherwise choose any candidate with a connection to e. Earliest choice among **all** candidates ensures the freshness predicate for the chosen label, even when it is e itself. If the new label differs from e but v belongs to e, e is not a candidate, so there is a selected bit in e outside the all-zero new edge, exactly the preference predicate. Earlier retained predicates are unchanged. This induction proves the claim. It also preserves the final transmitting vertex/time, so the final path ends at an updated vertex with no subsequent update before observation. The argument does not require the good chains to be monotone.

All path predicates are determined by the marked clocks up to the last retained time. In particular a cover-time upper/lower comparison is decidable by then. We count all paths satisfying these predicates, not only the ones constructed by a discrepancy.

## 3. Fresh-mark and time-tilted one-step estimates

Fix lambda=1/4. We shall weight a path by exp(lambda times its final time), and bound the expected number of extensions with factor exp(lambda times the elapsed time since the prefix).

### Conditioning justification

For fixed deterministic retained vertices, edges and times, insert the unmarked Poisson arrivals at the specified vertex/time pairs (the factorial Campbell/Mecke identity for independent Poisson clocks then integrates these deterministic arrays). Given the unmarked clocks, the prefix activation predicates specify a set of marks forced to zero: the last marks of the vertices of each retained edge at its activation time, including the mark at its updated vertex. A vertex never updated has deterministic initial zero. The preference predicates are **increasing** events in the remaining marks (some last mark in the old edge minus the new edge is 1). The other predicates, including the redacted cover-time comparisons introduced in §5, depend only on unmarked clocks. Thus after fixing the forced-zero marks, the remaining marks are independent Bernoulli(p) conditioned on an intersection of increasing events. By Harris, requiring any set of k remaining distinct marks to be zero has conditional probability at most q^k. This is valid for any deterministic clocks with positive prefix conditional probability; zero-probability prefixes contribute zero to the integral.

In a proposed ordinary next step (v,f,t), with prefix edge e at time s, each vertex of f minus e has been refreshed after time zero and after every earlier retained activation whose edge contained it, by freshness. Its last mark at t was therefore not among the prefix forced-zero marks. These last marks are distinct. Some may occur before s and be involved in prefix preference events; the preceding Harris argument handles exactly that dependence. Future clocks and marks on e after s are independent of the prefix (which is determined up to s); the bits of e at s are all zero. Conditional on the clocks, the new marks on e after s are independent of the fresh marks on f minus e. We can bound the probability of the outside-zero requirement by q^|f minus e| after conditioning on the prefix and any future marks on e, and then integrate over the future clocks/marks on e. We drop any remaining new clock freshness restrictions after using them for this bound. This proves the fresh-mark estimate without assuming that the state outside e at s is unconditioned.

The same reasoning applies to a redacted step at which every vertex of the next retained edge is fresh since all previous retained activations, including the immediate predecessor: its all-zero probability is at most q^|f| conditional on clocks and the prefix. Redacted events do not assert occurrence of the erased intermediate activation and introduce no further mark constraints.

For completeness the expectation recursions below are conditional estimates for such deterministic prefixes under insertion of their unmarked arrivals. Integrate over additional ordered times by the factorial Poisson identity, adding their arrivals. The prefix predicates and their probability are unaffected by any strictly later inserted arrivals. The stated estimates therefore multiply the probability of every prefix and apply to the expected sums over random prefixes by nonnegative integration. This avoids conditioning on a randomly selected path or treating a path's last time as an arbitrary stopping time.

### Ordinary kernel

Let d=|e|, k=|f|, m=|e intersect f|>=1, a=k-m, b=d-m. At elapsed time tau=t-s, write Q(tau)=q+p exp(-tau). On e each bit was initially zero and now has zero probability Q(tau). Before the inserted update at v at t, the condition t<=F_(e intersect f)(s) means that at least one of the m common vertices has not been updated in the open interval (s,t). The other common vertices (excluding v if needed) must be zero. Their joint probability with the temporal condition is bounded by

```
min(Q(tau)^(m-1), m exp(-tau) Q(tau)^(m-2))  if m>=2,
exp(-tau)                                    if m=1.
```

Indeed the first bound drops the temporal requirement, and the second sums over an unupdated common vertex; that vertex either is v or is one of the required zero bits. For m=1 the temporal condition alone suffices. If v is in e, the inserted mark itself must be zero, an extra factor <=1, which we can discard. If v is outside e, that mark is already included among the a fresh outside marks. In either case the outside-zero factor is <=q_0^a by the preceding justification.

For tau<=1, Q(tau)<=exp(-c tau) for absolute c>0 because p>=1/3. For tau>=1, Q(tau)<=u=1-(1-exp(-1))/3<1. Integrate the displayed minimum with exp(lambda tau): on [0,1] the first term integrates to O(1/m); on [1,infinity) the second integrates to O(m u^(m-2))=O(1/m). The case m=1 follows from the exponential bound. Thus for every v in f the expected time-tilted extension count is <=C_0 q_0^a/m. Summing over v gives the crude ordinary kernel

```
K(e,f) <= C_0 k q_0^(k-m)/m,                             (2)
```

including e=f, where it is <=C_0.

If e!=f and v belongs to the intersection, the preference predicate additionally requires some 1 on e minus f. This depends on clocks/marks disjoint from the common vertices, starts all zero at s, and has probability <=min(1,b tau). On [0,1], integration now gives both O(1/m) and O(b/m^2). On [1,infinity), the exponential tail O(m u^(m-2)) is also O(1/m^2); if b=0 the event is impossible, and otherwise b>=1. For m=1 these bounds follow with a changed absolute constant. Consequently the expected time-tilted count for a fixed common v is <=C_1 q_0^a min(1/m,b/m^2). For v outside e use C_0 q_0^a/m. Summing the m common and a outside choices gives the sharper asymmetric kernel for distinct labels

```
K(e,f) <= C_2 q_0^a (a+b)/m.                             (3)
```

This estimate is crucial when widths differ. Replacing b by a, as is possible in the uniform case, would not be justified here.

## 4. General overlaps: width-weighted low and two-step disjoint branches

Set A=2^(1/12) and define terminal potential

```
w(d)=d A^(d-D),   d>=D.
```

A path prefix ending on width d is counted with weight w(d) exp(lambda s). We seek a total conditional expected weight of full branching extensions bounded by theta times the prefix weight, for theta<1.

Classify an ordinary transition e->f as low if m<=k/3 (relative to the **new** width k=|f|), and high otherwise. Greedily group a low step by itself, and a high step together with the following step if one exists. A high step at the very end is an unpaired terminal step; its expected extension factor need only be finite for each fixed H. Full groups of two are of type I if their final edge g is disjoint from e, and type II otherwise. We keep both actual activations in type I. We redact the middle activation in type II, as analyzed in §5. Thus every constructed path has a representation by full branches and possibly a terminal unpaired step.

For a current edge of width d, the incidence identity gives sum_f |e intersect f| <= d B, including f=e. By (2), after summing low transitions and multiplying by their new terminal potential divided by the old one,

```
low factor <= C B (d/w(d)) sup_(k>=D,1<=m<=k/3)
                    w(k) k q_0^(k-m)/m^2
           <= C B D^2 q_0^(2D/3).                       (4)
```

The last inequality follows from d/w(d)<=1, m>=1, and monotonicity of k^2 A^(k-D) q_0^(2k/3) for k>=D large, uniformly q_0<=2/3.

For a type I branch e->f->g, use d=|e|, k=|f|, m=|e intersect f|>k/3, a=k-m, b=d-m. Necessarily a>=1 and e!=f, because g is disjoint from e but intersects f. Every eligible final g has overlap s=|g intersect f|<=a; the sum of those overlaps is <=aB since all these overlaps are in f minus e. Put

```
J(a)=sup_(j>=D, 1<=s<=min(a,j)) w(j) j q_0^(j-s)/s^2.
```

Using (2) for the second step, its total expected time-tilted extension count times final potential is <=C a B J(a), for any fixed first extension. The ordinary first step has bound (3). Multiply the two estimates (the second bound is uniform over deterministic prefixes including the first extension), sum over f, and use sum_f m<=dB. The total factor relative to the original potential is therefore at most

```
C B^2 sup_(high f with a>=1)
 A^(-(d-D)) [a(a+b)/m^2] q_0^a J(a).                    (5)
```

We show that this supremum is O(q_0^D) with an absolute constant; this is the nonuniform part of the proof.

First note that q_0^(-s)/s^2 is log-convex in s>0, so its maximum on [1,z] occurs at an endpoint. Also k^2 A^(k-D) q_0^k decreases for k>=D large. If 1<=a<D,

```
J(a) <= C D^2 q_0^D max(1,q_0^(-a)/a^2).
```

Write x=d-D>=0. We have b=d-k+a<=x+a and m>D/3. Substitution in (5), omitting its factor C B^2, bounds its integrand by

```
C q_0^D A^(-x) (2a+x) max(a q_0^a,1/a).
```

The factors (2a+x)a q_0^a A^(-x) and (2a+x)A^(-x)/a are bounded uniformly for x>=0,a>=1, since q_0<=2/3 and A>1 are fixed. Hence the desired estimate holds in this range.

If a>=D, split the supremum J(a) at j=a. The endpoint s=1 contributes at most C D^2 q_0^D. The other endpoint s=min(a,j) contributes A^(j-D)<=A^(a-D) for j<=a; for j>=a it contributes (j/a)^2 A^(j-D) q_0^(j-a)<=C A^(a-D) (again decreasing for j>=a large). Thus J(a)<=C A^(a-D) and q_0^a J(a)<=C q_0^D(A q_0)^(a-D)<=C q_0^D. From high m>k/3 we have a<2m, and b<=x+a. Consequently

```
A^(-x) a(a+b)/m^2 <= 2 A^(-x) (4+3x/D)=O(1).
```

This proves that the total type I factor is

```
type I factor <= C B^2 q_0^D.                           (6)
```

No bound on d,k,j from above was used. The exponential potential controls the case of an old edge much wider than its new neighbor, where the asymmetric b in (3) cannot simply be replaced by a.

## 5. Type II redaction and actual-time tail

Consider two successive steps e at time t0 -> f at t1 -> g at t2 with g intersecting e. Temporal connections give t1<=F_e(t0) and t2<=F_g(t1)<=F_g(F_e(t0)). Original freshness of the second step ensures that g has refreshed since all previously retained activations up to and including e at t0 (and since zero). We erase f,t1 and retain only the necessary predicates: a marked activation on g at t2, all its vertices fresh from all earlier retained activations including e, and t2<=F_g(F_e(t0)). We need not preserve the preference predicate at this redacted step; all later ordinary steps inherit their actual immediate predecessor and have freshness from at least the retained older steps. The redacted prefix therefore still has only clock predicates, forced-zero marks, and increasing preference predicates, so the conditioning justification of §3 remains valid.

For a fixed candidate g of width j, by freshness the all-zero mark factor is <=q_0^j. The cover-time condition can be bounded using the unmodified future clocks, because inserting the candidate update at t2 can only decrease F_e(t0) and then decrease the composite cover time (cover times are nondecreasing in their start and nonincreasing under inserting points). The event that the modified composite cover time is at least t2 thus implies the unmodified event. Let Z=F_g(F_e(t0))-t0 on the unmodified clocks. The first cover interval is a maximum of d independent rate-one exponentials, and by strong Markov the next interval is an independent maximum of j such exponentials, even if e and g overlap. For fixed 0<lambda<1, the mgf of the maximum of l such exponentials is product_(i=1)^l i/(i-lambda)<=C_lambda l^lambda; this follows by writing the maximum as the sum of independent exponential order-statistic increments of rates l,l-1,...,1 and bounding the log of the product by lambda times the harmonic sum plus a constant. Hence E exp(lambda Z)<=C d^lambda j^lambda.

Integrate exp(lambda tau) P(Z>=tau) over tau>=0; the integral equals (E exp(lambda Z)-1)/lambda. There are j choices of the updated vertex. The total expected time-tilted count for this redacted extension is <=C d^lambda j^(1+lambda) q_0^j. Sum over g intersecting e (at most dB labels, including e), with terminal potential divided by w(d). We get

```
type II factor <= C B sup_(d>=D) d^lambda A^(-(d-D))
                        sup_(j>=D) j^(2+lambda) A^(j-D) q_0^j
               <= C B D^(2+2lambda) q_0^D.                (7)
```

Again the suprema are bounded by their values at D for all sufficiently large D, using the fixed positive growth exponent of A and q_0 A<1. The redaction counts one representation rather than all choices of the possible intermediate edge, which is essential.

Combining (4), (6), (7) gives a full-branch expected weighted factor bounded by

```
theta_general <= C [ B D^2 q_0^(2D/3)
                    + B^2 q_0^D
                    + B D^(2+2lambda) q_0^D ].            (8)
```

Suppose this is <1. For each fixed finite H the expected weighted sum of admissible initial activations is finite. Indeed for a label of width d, their times are bounded by F_e(0); insertions can only decrease this cover time. Ignoring mark predicates, integration with the exponential tilt is <=C d^lambda per choice of updated vertex, so the total with potential is <=C sum_e d^(1+lambda)w(d), finite (it may depend on H). A terminal unpaired high step also has a finite uniform-over-prefix factor for this fixed H by (2), summing over the finitely many intersecting labels and potential ratios. The factor may be large; it occurs at most once. Recursing on full branches by the nonnegative Poisson integrals of §3, the expected sum of w(final width) exp(lambda final time) over all representations is bounded by a finite geometric sum, times the initial and possible terminal factors. No uniform-in-n bound on this prefactor is needed for a spectral gap.

At observation time T, a discrepancy gives either an unupdated initial vertex (probability <=n exp(-T)) or a represented path ending at a vertex with no arrival after its final time s<=T. The latter no-arrival event is independent of the prefix predicates given the deterministic inserted prefix times, since they only involve clocks up to s. It has probability exp(-(T-s))<=exp(-lambda T)exp(lambda s). Since w>=1, a union bound over the represented paths and the preceding finite expected sum proves

```
P(any two good starts not coupled at T)
     <= C(H,p) exp(-lambda T).                           (9)
```

In particular the continuous-time spectral gap is at least lambda, independent of all hypergraph sizes and p in the allowed range. To see this, take a nonconstant eigenfunction of the reversible heat-bath generator and starts attaining its maximum and minimum. The ratio of the expectation difference at time T to the initial oscillation is exp(-gap_eigen T), and the coupling bounds this ratio by (9). Let T tend to infinity for this fixed finite chain. This directly uses actual-time exponential decay, rather than a separate counting bound for short paths that might lose a factor depending on B.

## 6. Bounded overlaps: a separate sharper branching grouping

For the second branch of (1) we use a simpler grouping of the same minimal activation paths. A distinct-label step is a full branch by itself. A same-label step is grouped with the following step, when one exists. If the next is distinct, keep both; if the next is also the same label, redact the middle one by exactly the type II predicates of §5. A final unpaired same-label step again only needs a finite factor.

Assume R<=D. For the potential w of §4, using (2) and sum_f m<=dB, the total distinct-label step factor is at most

```
alpha <= C B sup_(k>=D,1<=m<=R)
               k^2 A^(k-D) q_0^(k-m)/m^2
      <= C B D^2 q_0^D max(1,q_0^(-R)/R^2)
      <= C B D^2 q_0^D H_R.                             (10)
```

Here endpoint maximization in m and decrease in k are as before; q_0>=1/2 gives q_0^(-R)<=2^R. If there are no distinct intersecting edges the actual distinct-step sum is zero, so the bound remains valid. A same-label ordinary step has count factor <=C_0 by (2) with m=k=d and potential ratio 1. Therefore a same+distinct two-step branch has factor <=C_0 alpha. For a same+same pair, the redacted final label is the original e, not a choice among all neighbors. The cover argument of §5 gives a factor <=C d^(1+2lambda) q_0^d<=C D^(1+2lambda) q_0^D. Consequently the full branching factor is bounded by

```
theta_overlap <= C [ B D^2 q_0^D H_R
                    + D^(1+2lambda) q_0^D ].             (11)
```

When this is <1, the identical actual-time recursion and final persistence argument prove gap>=lambda. This removes the coarse block length factor without incurring a logarithm in the overlap regime. For growing R the factor H_R retains the incidence and relative-deactivation savings in (2), instead of charging the entire worst overlap at every step.

## 7. Uniform gap at the claimed thresholds

Set p0=1/2-1/L and q_0=1/2+1/L. For sufficiently large B, p0>=1/3 and q_0<=2/3. In the first branch set d0=2L+C. At D>=d0, all the factors in (8) are bounded by their values at d0 (for sufficiently large B), since each relevant polynomial times exponential decreases. For fixed C as L tends to infinity, q_0^d0=O(2^(-d0)) with an absolute asymptotic constant, and similarly for q_0^(2d0/3). Thus B^2 q_0^D=O(2^(-C)), B D^2 q_0^(2D/3)=o(1), and B D^(2+2lambda) q_0^D=o(1). Choose C large and then B large enough to have theta_general<1/2.

Use the second branch only when its required d0=L+2 log_2 L+log_2 H_R+C is <=2L+C. This implies H_R<=2^L/L^2, and for L large it implies R<=L: the function 2^x/x^2 is strictly increasing for x>=3, and R>L would give H_R>2^L/L^2. In particular R<=D, and d0=O(L) uniformly in R. At D>=d0, monotonicity as above gives B D^2 q_0^D H_R=O(2^(-C)), and the other term in (11) is o(1). The same sufficiently large absolute C ensures theta_overlap<1/2. All constants are uniform in p>=p0. We have proved a constant heat-bath gap gamma>=lambda=1/4 in either regime of (1).

## 8. Distinct lost-vertex Dirichlet bound and rank transfer

Let S be the size of the selected set and X its number of indispensable selected vertices. The gap implies Poincare's inequality Var_mu f <=gamma^(-1) sum_v E_mu Var(f | bits outside v). In particular Var_mu S<=gamma^(-1)nq. The mean estimates from conditional single-site heat-bath probabilities and Harris are

```
E_mu X <= nB q_0^(D-1),
p <= E_mu x_v <= p+Bq^D.
```

For the first bound, indispensable v needs an edge with every other bit zero; drop v's selected requirement and sum. For the second, the conditional mean of x_v is p except when some incident edge has all other bits zero, when it is 1; each such decreasing event under the conditioned good measure has probability at most q^(d-1) by Harris. At p0, Bq_0^D=o(1/L) in either branch, so E_(mu_p0) S<n/2.

We repeat the distinct lost-vertex variance bound of the preceding proof, because it is needed at the additive-constant threshold. For a vertex v let Y_v count distinct other vertices w with a witness e containing v,w and exactly w selected on e minus v. If both assignments of v are good, adding v cannot increase X, and every lost indispensable vertex is counted in Y_v. If one assignment is forced the conditional variance is zero. Therefore E Var(X | outside v)<=E Y_v^2. The diagonal terms are bounded by B sup_(d>=D) d q_0^(d-2), using Harris after dropping the selected requirement. For two distinct counted vertices w,w', choose witnesses e,f. Necessarily w in e minus f and w' in f minus e. If their widths are d,d' and intersection s, the ordered choices number at most (d-s)(d'-s), and all other bits in the union minus v,w,w' must be zero. Their joint probability after dropping both selected requirements is <=q_0^(d+d'-s-3). For d>=d' set t=d-D>=0, b=d'-s>=1. Then d-s<=b+t, d+d'-s-3=D+t+b-3, so the count times probability is <=q_0^D (b+t)b q_0^(t+b-3)<=C q_0^D, uniformly q_0 in [1/2,2/3]. Under an overlap bound r it is also <=D^2 q_0^(2D-r-3), by decreasing d q_0^d for d>=D large. Hence

```
Var_mu X <= gamma^(-1) n [B sup_(d>=D) d q_0^(d-2)
                      + B^2 min(C q_0^D,D^2 q_0^(2D-r-3))].
                                                               (12)
```

The first alternative in the min suffices for arbitrary overlap. In the general branch of (1) this gives Var_mu X <=C_3 2^(-C) n+o(n) and E_mu X=o(n). In the second branch use the other alternative: at d0, B^2 d0^2 q_0^(2d0-r-3) <=C 2^(-2C) L^(-2) 2^R/H_R^2=o(1) since 2^R/H_R^2<=R^4/2^R is uniformly bounded. Monotonicity in D gives the bound for all larger widths. The diagonal term is o(1) and E_mu X=o(n) as well. In both regimes the normalized variance can be made arbitrarily small by choosing absolute C large, uniformly for large B.

We transfer this to every central/upper exact rank. If B>n^(3/4), either threshold in (1) is eventually greater than (1/2)log_2 n+log_2 log_2 n+20, so use Agent12's internally verified global-width theorem, exact 9d2d4711c8d5163b02be2656c7bdabb3a0764905. The empty-edge family is binomial. Otherwise assume B<=n^(3/4).

For each ceil(n/2)<=k<n tune p>=p0 to E_mu S=k: the mean is continuous, strictly increasing in log(p/q) with derivative Var_mu S>0 (the all-one and one-zero sets are good for D>=2), and tends to n. Let m=nq>=n-k. If n-k<D-1, all k and (k-1) sets are good and X=0 on the k-layer; otherwise m>=D-1 tends to infinity.

Use Agent68's two-hit adaptive reservoir: choose an independent fair mask of vertices, reveal bits outside it, and then reveal all still hidden bits of any edge with <=1 selected revealed bit in this first reveal. Let N be the number of free unrevealed vertices and J the reveal history. Every edge meeting free vertices already has two revealed hits. Conditional on J the free bits are independent Bernoulli(p), because the reveal rule is determined by the initial revealed bits and every constraint involving free bits is already met. X is J-measurable, since no free vertex is indispensable and any unique-hit witness must be fully revealed. Thus S|J=C_J+Bin(N,p), and Var(E(S|J))<=Var S<=m/gamma.

The reservoir failure bound Pr(N<n/4)=o(n^(-4)) is uniform here. In the unconditioned product with mask, the indicators of outside selected bits are independent Bernoulli(p/2) with p>=1/3. A bad edge of width d has <=1 outside selected bit, probability <=(d+1)(5/6)^(d-1). For long d>U=ceil(100 log_2 n) a union bound over at most n edges is O(n^(-24)). For short edges Z_e=d 1{bad}<=U and sum_e E Z_e=o(n). Each vertex input is read by at most B such functions. Iterated Holder yields E product g_e <= product (E g_e^B)^(1/B) for nonnegative functions of the independent inputs, by integrating each input and applying Holder to at most B factors. With g_e=exp(Z_e/(BU)), convexity exp(x)<=1+(e-1)x for 0<=x<=1 gives log E exp(sum Z_e/(BU))=o(n/(BU)); the tail sum Z_e>n/8 is <=exp(-n/(16BU)) eventually, o(n^(-4)) since B<=n^(3/4). For fixed mask both bad-edge failure events are decreasing in selected bits, so Harris transfers them to mu before averaging masks. Also the mask has size >=3n/8 except with exponentially small probability. On the complements at most n/8 masked bits are removed, leaving N>=n/4 as required.

By Chebyshev and the gap gamma>=1/4, the event N>=n/4 and |C_J+pN-k|<=sqrt(8m/gamma) has probability at least 7/8-o(1). For these histories the conditional binomial has failure mean in [m/4,m] and success mean >=p0 m/4. Its atom at k-C_J is bounded below by c/sqrt(m), with absolute c>0, since the target differs from its mean by at most a fixed multiple of sqrt(m) and both counts are asymptotic to their means. More explicitly Stirling gives the prefactor of order >=1/sqrt(m), and its relative-entropy exponent satisfies N KL(u||p)<=(k-C_J-pN)^2/(Npq)<=32/(gamma p0). The maximal atom for every history with N>=n/4 is <=C'/sqrt(m), by Stirling at the mode. Hence Pr_mu(S=k)>=c'/sqrt(m), and any nonnegative J-measurable W of bounded maximum W_max satisfies

```
E[W | S=k] <= C_4 (E W + W_max sqrt(m) o(n^(-4))).         (13)
```

All constants are absolute (gamma is fixed); conditional law given S=k is uniform over good k-sets. Apply (13) to X and (X-E_mu X)^2, with maxima n and n^2. The latter bounds the conditional variance about its own mean. Together with (12), choosing absolute C still larger if needed yields b_k=E_k X=o(n) and Var_k(X)<n/16 for all sufficiently large B, uniformly over upper ranks. The trivial last ranks have X=0, including rank n.

For d_k the count of good k-sets, exact deletion/insertion counting gives

```
(k-b_k)d_k=(n-k+1)d_(k-1).
```

All upper layers exist (the conditional atom is positive, or the layer is trivial). Also k-b_k>0 ensures the previous layer exists. Adding a uniformly random absent vertex to a uniform good (k-1)-set produces the size-k good layer biased by k-X and never increases X. Thus b_k-b_(k-1)<=Var_k(X)/(k-b_k). Our bound implies b_k-b_(k-1)<1 throughout the upper half, since k-b_k>=n/3 eventually. Therefore k-b_k strictly increases and the successive ratios d_k/d_(k-1) strictly decrease on those indices, giving the asserted strict log-concavity. Below the middle, both the binomial coefficient and the fraction of k-sets that are good are nondecreasing (nested uniform-set coupling and upward closure). This gives unimodality and completes the proof.

## 9. Scope and review requests

For graph neighborhoods use B=M+1, minimum edge width at least delta+1 for ordinary domination and delta for total domination. For girth>=5, distinct closed neighborhoods intersect in at most two vertices and open neighborhoods in at most one; delete duplicates. Thus (1) implies the stated graph bounds.

The sharp leading lower constructions are in the dossier; this result does not yet prove the optimal second-order lower window. Its main new proof obligations for independent review are: the all-candidate minimal-path preference construction; the Harris fresh-mark conditioning under fixed Poisson clocks and redaction; the time-tilted asymmetric kernel and weighted type-I supremum; and the actual-time coupling-tail recursion. The exact-rank component is the earlier reservoir mechanism plus the distinct lost-vertex bound. The proof is analytic, no numerical premise, no claim of Lean verification, and no new original source problem count. External priority assessment, especially comparison with nonuniform and biased-fugacity mixing results after HSZ, is still needed.
