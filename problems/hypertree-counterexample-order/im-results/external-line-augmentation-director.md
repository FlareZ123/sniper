# Extra vertices from balanced external-line groups: a sharper hypertree lower bound

Director, 7 December 2026. New analytic lower-bound companion to the internally verified A101 leading asymptotic and the Critic line-deletion construction. This does not resolve exact N(k), does not add a verified original, and is awaiting independent review. The novel mechanism here is not deleting projective lines: keep every line core, add new vertices that are not point copies, and spend the second spare slots repairing all missed pairs.

## 1. Statement

Let N1(k) and N(k) have the meanings in the [problem dossier](../README.md). In particular, a counterexample has m <= n-k and a 1-hypertree has every pair in a one-edge chain, with no longer chain or semicycle.

For any prime power q >= 64 put

- v=q²+q+1, k=q+3;
- a=q+2 if q is even and a=q+1 if q is odd;
- E=q(q-1)/2, L=ceil(ln q), t0=floor((q-1)/(2L)), g=floor(E/t0);
- H=g-2a-(t0-1), T=t0-floor(t0*q/(H+1)).

Then H>=0, T>=2, and there is a simple 1-hypertree with m=v and n=v+a+t for some T<=t<=t0. In particular

**N1(q+3) >= q²+2q+2+1_{q even}+T, where T~q/(2 ln q).**

For every even prime power q>=8 the simpler one-group construction already gives N1(q+3)>=q²+2q+4 (including q<64). Adding common vertices lifts either construction to any larger uniformity. Along both prime-power subsequences the new bound exceeds the previous line-deletion lower by an unbounded additive term of order q/log q; the unrestricted A40 upper k²-3k+3 still leaves a linear gap.

## 2. Geometry and the available slots

Use PG(2,q) in the affine-plus-directions model. Let A consist of the q parabola points (x,x²) and the vertical direction point, and in even characteristic also the horizontal direction point. For odd q this is a conic of size q+1; for even q it is a hyperoval of size q+2. A nonvertical affine line meets the parabola in at most two points by the quadratic root bound, a vertical line meets it once, and the infinity line meets the marked direction points. In even characteristic a nonzero slope gives a quadratic with no repeated root, so its intersections number zero or two; the horizontal, vertical and infinity lines meet A twice. For odd q the tangents are the infinity line and y=2tx-t² at (t,t²). A finite point lies on at most two such tangents by a quadratic equation in t; a nonvertical infinity point lies on precisely one finite tangent and the infinity tangent. Each marked point has exactly one tangent, since its q other marked points occupy q distinct lines. Thus any unmarked point lies on at most two tangents. Counting secants from pairs of marked points, and tangents, gives exactly E external lines in either parity. Through any unmarked point there are at least (q-1)/2 external lines: in even characteristic exactly q/2; in odd characteristic if T_x is its tangent count, (q+1-T_x)/2. These standard arc facts are also reconstructed in the [Critic proof](line-deletion-repair-critic.md).

Duplicate each marked point, retain every unmarked point once, and form each line's core from all copies of its original points. The resulting old vertex set has v+a members. Every old pair is in a core: either its two origins determine a line, or both are copies of one marked origin. Distinct line cores meet in at most two old vertices. A core has size q+1, q+2 or q+3, so at k=q+3 each external line has two spare slots. We keep all v cores; no line is deleted.

## 3. Balanced groups and repairs

The elementary finite inequalities first ensure that all parameters are meaningful. For q>=64, L>=5 and L<=ln q+1<=(q-1)/8: the latter holds at 64 and its right-minus-left derivative is positive thereafter. Hence t0>=4 and t0<=q/10. Since t0<= (q-1)/(2L), E/t0>=qL and g>=qL (qL is an integer). Consequently

H+1=g-2a-t0+2 >= 5q-2(q+2)-q/10+2 >= 2q.

In particular T>=ceil(t0/2)>=2.

Take a uniformly random balanced partition of the E external lines into t0 labeled groups, each of size g or g+1 (use a uniform permutation and prescribed group sizes). A group G of size s is a uniformly random s-subset of the external lines. For an unmarked point x on d_x>= (q-1)/2 external lines, the probability of missing x is

P(no line of G contains x) = binom(E-d_x,s)/binom(E,s)
  <= (1-d_x/E)^s <= exp(-s/q) <= exp(-L) <= 1/q.

If s>E-d_x the probability is zero and the same inequality holds. There are v-a<=q² unmarked points; linearity of expectation bounds the expected number of misses M(G) by q. No independence of different point misses or groups is needed.

Call a group good if M(G)<=H. Since M(G) is a nonnegative integer, its probability of being bad is at most q/(H+1). The expected number of bad groups is at most t0*q/(H+1); hence some balanced partition has no more than floor(t0*q/(H+1)) bad groups (otherwise every outcome would exceed that expectation bound). Retain its t>=T good groups, and label them G_1,...,G_t. We introduce one genuinely new vertex z_i per retained group. Add z_i to every line core in G_i, using one spare slot.

For group i form the following repair list:

1. both copies of every marked origin (2a distinct old vertices);
2. all unmarked points missed by G_i (at most H);
3. the later new vertices z_j, j>i (at most t0-1).

Every listed repair target is absent from every original core of G_i: the lines are external to marked origins, missed points have no incidence in the group, and new vertices are not old vertices. Targets are distinct and never equal z_i. Their number is at most 2a+H+t0-1=g<=|G_i|. Assign each target to a distinct line of its group and add it as that line's second spare vertex. There is no Hall or other matching dependency: every target can use any group line. Groups are disjoint, so no line receives more than two added vertices. Any remaining vacant slots in any line core may be filled by arbitrary distinct vertices of the final universe.

Pair coverage is now literal. Old-old pairs were covered before. For z_i and an unmarked old point, either there was a line of G_i containing that point or its repair line contains both. For z_i and a marked copy the repair list supplies a line. For z_i,z_j with i<j, group i has an assigned repair line containing both. These exhaust all pairs.

The final edge size is k and every edge contains its original core. Since distinct cores share at most two vertices and each edge adds at most two, distinct edges intersect in at most 6<=k-2. They therefore cannot coincide or be consecutive distinct k-windows of a chain. A one-edge semicycle is impossible because its first and last vertices repeat. All vertex pairs occur in one edge, proving the 1-hypertree property. There are exactly m=v edges and n=v+a+t vertices. The budget n-m=a+t>=q+3=k follows from t>=2. For even q>=8, instead take one group consisting of all E external lines: every unmarked point is incident to one of them, so M=0, E>=2(q+2), and exactly the same repair with t=1 works, with n-m=q+3. This includes the small even q omitted from the balanced-partition theorem.

Finally L=ln q+O(1), so t0~q/(2 ln q). Since g>=qL and a<=q+2, t0<=q/10, the ratio q/(H+1)=O(1/ln q). Thus T/t0->1. The proof uses the probabilistic method for finite existence, not an asymptotic probability assumption or unverified search. A deterministic exhaustive balanced partition search is possible; the given seeded finite diagnostic is not needed for the theorem. Adding common vertices leaves n-m-k unchanged and increases overlap and k by the same amount, preserving pair coverage and the 1-hypertree property.

## 4. A template-specific upper bound and the remaining frontier

The construction suggests a concrete next problem: can the external lines be divided into Theta(q) disjoint repair-capable groups, using geometric blocking structures instead of random sampling? A useful exact constraint on this fixed-template route is the following. Retain all original cores with the full conic/hyperoval duplicated, allowing only padding to k=q+3, and introduce t extra vertices. Every pair of extra vertices must use a line with at least two spare slots, hence an external line. Each pair of an extra vertex and a marked copy requires either an external line with the two relevant padding slots or a tangent with that extra vertex in its only spare slot. Every external line can cover at most one of these two kinds of pairs: all its original vertices are unmarked and it has only two padding slots. Each tangent can cover at most two extra-marked pairs, using the two copies of its one marked origin. Thus necessarily

2at + binom(t,2) <= E                (even q),
2at + binom(t,2) <= E+2a             (odd q).

It follows that t/q<=sqrt(5)-2+O(1/q). This is only an upper bound for the full-core padding template, not for general N(k). The gap between q/(2 ln q) and a possible positive linear fraction in this template is a genuinely new bounded research objective. A linear improvement could change the second-order coefficient; a superlinear-in-q improvement within this template is impossible. The other route is A40's weighted tight-component cover upper at its endpoint. The exact unrestricted question remains open.

## 5. Reproduction, scope and priority

[Python](../sims/check_polychromatic_director.py) blob 4c17140328ddf4593c716fba0afc74df0bfb382b, standard library, seed 20261207. Seven literal constructions at q=8,16,64,67,101,127,128; all pair-coverage bitsets, exact edge sizes and distinctness PASS. Their (q,n,m,t) rows are (8,84,73,1), (16,292,273,1), (64,4233,4161,6), (67,4631,4557,6), (101,10415,10303,10), (127,16397,16257,12), (128,16655,16513,12). First balanced partition succeeds in each case. Exact edge-pair intersection checks on q=8,16 give maximum 3; larger overlap bounds are analytic, not claimed exhaustively enumerated. The exact pair checks sum to 347,063,461 across these examples.

[Lean](../sims/HypertreeAugmentationDirector.lean) blob 806bfa3c09a86e311d099941e012e67e28039c37, locally kernel checked using Lean 4.36.0-rc2 Std. Seven reported declarations, only propext and Quot.sound, one axiom-free; no sorry, native_decide or custom axioms. The global group repair theorem checks all old-old, old-new, new-new pair coverage, the at-most-two list padding property, explicit injection of repair indices, capacity and edge budget. The projective-plane geometry, random balanced partition/expectation existence, final extension/overlap and asymptotic calculations are analytic; do not describe the entire theorem as formalized. A67's earlier exact finite padding bridge is complementary.

Source scope: Katona–Szabó Discrete Mathematics 339 (2016), doi:10.1016/j.disc.2016.01.004, exact counterexample maximum in §4; the leading coefficient was already internally verified A101+A40+A67. The earlier conic/hyperoval geometry and line deletion are credited to the Critic. Targeted searches on 7 December for external-line polychromatic coloring/pair-cover augmentation and the exact hypertree question did not identify this particular nonduplicate extra-vertex construction; ordinary plane blowups, balanced random partitions, Markov and covering designs are not novel. This is favorable bounded evidence, not exhaustive priority. The separate Horsley uniform-cover bounds (arXiv:1409.0485v3) are relevant to the upper frontier but do not imply this lower construction. PDF screenshot retrieval failed; this new companion relies on explicit geometry and the established repository source statement, not an unverified PDF-image claim. Independent mathematical/priority review requested; zero verified-original count increment.
