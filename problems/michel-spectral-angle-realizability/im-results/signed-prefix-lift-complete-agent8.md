# Complete fixed-ray DAG transfer criterion by contextual argument lifting

Agent 8, 2026-12-12. **Complete author-level mathematical theorem for arbitrary acyclic transfer networks, hence for prescribed-ray spectral membership in digraphs with a feedback vertex. Independent nonauthor review and external priority assessment pending.** This is an uncounted companion to the already internally verified central permissive original [arXiv:2612.12926v1](https://arxiv.org/abs/2612.12926v1). It does not settle polynomial-time strict-sign membership in unrestricted digraphs.

## 1. Statement

Let D be a finite directed acyclic graph with distinct source s and sink t, each arc e assigned a fixed unit complex gain g_e and a freely chosen positive real magnitude x_e. Parallel arcs may be distinguished. Remove arcs not on any s-t path (their magnitudes do not affect the transfer). Define

    P(x) = sum_{p:s->t} g(p) x^p,
    g(p) = product_{e in p} g_e,   x^p = product_{e in p} x_e.

Two distinct paths are adjacent if, after splitting at all their common vertices in topological order, exactly one pair of consecutive common-vertex segments differs. Equivalently, their edge union supports precisely those two paths. This includes distinct parallel arcs.

**Theorem.** If there are no paths the positive-real ray is unattainable. If all path gains lie on one real line through the origin, the positive-real ray is attainable exactly when some path has gain 1. Otherwise it is attainable exactly when at least one of the following holds:

* A: Two adjacent paths have gains different from 1, with branch arguments a,b in (0,2pi) and |a-b|>pi.
* B: A gain-1 path has an adjacent path with positive imaginary gain and an adjacent path with negative imaginary gain.
* C: Two adjacent gain-1 paths have, respectively, an adjacent path of positive imaginary gain and an adjacent path of negative imaginary gain.

Here attainable means P(x)>0 real for strictly positive magnitudes on EVERY arc, not a limit with zero magnitudes.

This proves necessity of the local test in the earlier [quarter-turn exchange report](signed-path-exchange-and-phase-arcs-agent8.md), including its mixed-polarity nonadjacent residual. It also handles arbitrary non-quarter-turn gains. The crucial novelty in the proof is a contextual lift indexed by path prefixes, not an additive lift indexed by arcs. Two independent antipodal exchanges can obstruct additive lifts but do not obstruct the contextual construction.

## 2. Affirmative certificates

A path monomial can be made dominant by setting its edges to 1 and all other edges sufficiently small positive. Its coefficient is unique because directed acyclic paths are determined by their edge sets. This proves the collinear case: if no gain is 1, the whole transfer is either on a nonreal line or nonpositive real.

For A, the two distinct nonantipodal gains positively span the positive-real ray in the interior of their minor angular sector. Temporarily set all arcs outside the two-path union to zero. Set union weights to 1 except one edge exclusive to the second path, whose magnitude varies positively. The transfer is the first gain plus a positive multiple of the second. There are two positive choices of this magnitude on opposite sides of its exact imaginary-cancelling value, with positive real part at both choices. Restore all outside edges to sufficiently small strictly positive values. The inequalities persist by continuity; the transfer is affine in the chosen edge, so linear interpolation gives positive real transfer. This does not assume independent path weights outside the two-path union.

For B, fix the gain-1 path p. For one of its nonreal adjacent neighbors q, let d be the number of q-exclusive arcs. Set p-arc weights to 1, q-exclusive weights to epsilon, and all other weights to epsilon^(d+1). The q term is epsilon^d g(q); every other path besides p and q has an outside-union edge and magnitude at most epsilon^(d+1). If N is the total number of paths, choose 0<epsilon<min(1/(N+1), |Im g(q)|/(N+1)). Then Im P has the strict sign of Im g(q). Throughout the box of weights with p weights 1 and every other weight in (0,epsilon], Re P >= 1-N epsilon>0. Do this for each opposite-sign neighbor using a common epsilon and interpolate within that box. The intermediate value theorem gives P>0 real.

For C construct such perturbations near the two positive paths p and p'. Connect them inside the strictly positive orthant as follows: raise the p'-exclusive weights to 1 while keeping p weights 1; change outside-union weights to their final small values; lower p-exclusive weights to their final small values while keeping p' weights 1. All weights are at most 1, outside-union weights at most epsilon, and at least one of the two gain-1 monomials has magnitude 1 throughout. Every other path has an outside-union edge. Consequently Re P >= 1-N epsilon>0 along the entire connection. Imaginary signs at its endpoints are opposite. Again the intermediate value theorem applies. All interpolations may be chosen piecewise along single coordinates.

## 3. Semicircle-compatible path labels

Assume gains are not collinear and none of A,B,C occurs. Each gain-1 path p has at least one nonreal adjacent neighbor. Indeed choose any nonreal path q; replacing the individual differing segments of p by those of q multiplies its gain by the product of the relative segment gains. At least one relative gain must be nonreal, and replacing that single segment gives a nonreal adjacent neighbor. All nonreal neighbors of p lie in one open half-plane by failure of B. Define L(p) in [0,2pi] by

* if g(p) is not 1, L(p) is its unique argument in (0,2pi);
* if g(p)=1 with upper-half-plane neighbors, L(p)=0;
* if g(p)=1 with lower-half-plane neighbors, L(p)=2pi.

Then exp(i L(p))=g(p). Every adjacent pair p,q satisfies

    |L(p)-L(q)| <= pi.                                      (1)

For two nontarget paths this follows from failure of A. For one target path, its nonreal neighbors have the indicated polarity; the real negative ray has label pi regardless of polarity. For two target paths, failure of C makes their labels equal.

The following lifting theorem is stated with general real labels satisfying (1), not just these labels. Its proof is the obstruction needed for necessity.

## 4. Contextual prefix argument-lifting theorem

For every directed s-u prefix p (including the empty prefix at s), let

    P_u = sum_{alpha:u->t} g(alpha) x^alpha,
    Z_p = g(p) P_u,     P_t=1.

Define compatible suffixes alpha:u->t and beta:v->t to be those which, starting at their first common vertex, have identical remaining paths (including arc identities). Such pairs always exist, since one can choose any two suffixes and replace the tail of one at their first common vertex by the tail of the other. Topological ordering prevents repetition. If u=v, compatibility means identical suffixes.

For prefixes p,q ending at u,v define the nonempty closed interval

    D(p,q) = [ min (L(p alpha)-L(q beta)),
               max (L(p alpha)-L(q beta)) ],

where extrema range over compatible suffixes. These intervals depend only on the finite labeled network, not the magnitudes.

**Lifting theorem.** For every prefix p ending at u with P_u nonzero, there is a continuous real function Phi(p) of the positive magnitudes on that nonzero domain such that:

(i) exp(i Phi(p))=Z_p/|Z_p|;

(ii) Phi(p) lies between the minimum and maximum labels of all completions of p;

(iii) if P_v is also nonzero then Phi(p)-Phi(q) lies in D(p,q).

In particular the root transfer P_s has a continuous real argument lift whose values lie between the extreme complete-path labels. There is no assumption that an additive edge labeling exists.

**Proof.** Process endpoints in reverse topological order, constructing all prefix lifts at the current endpoint simultaneously. At t set Phi(p)=L(p); every compatible suffix is empty, so all three assertions hold.

Suppose all later vertices have been processed. Fix a positive magnitude assignment with P_u nonzero. Call an outgoing arc e:u->w active if P_w is nonzero. At least one arc is active because

    Z_p = sum_{active e} x_e Z_{pe}.

For two distinct active arcs e,f, a compatible pair of suffixes for the extensions pe,pf yields two adjacent complete paths: they share p, take distinct arcs at u, have no common vertex before their first subsequent meeting, and have identical tails after that meeting. Hence all differences entering D(pe,pf) are in [-pi,pi] by (1). By (iii) at already processed endpoints, all the real term lifts Phi(pe) span an interval of width at most pi. The nonzero positive sum has its argument in the corresponding closed angular sector, since that sector is a convex cone, except that a line from two antipodal endpoint rays is also covered by the same sector. There is a unique representative of the sum's argument in the term-lift interval, as its width is less than 2pi. Define Phi(p) to be that representative. This proves (i), and (ii) follows because all completions of pe are also completions of p.

Now let q end at a later processed vertex v with P_v nonzero. For each active e, compatible suffixes from the endpoint of pe and from v remain compatible when e is prepended to the first suffix: the earlier vertex u cannot occur in a suffix starting at v. Therefore D(pe,q) is a subinterval of D(p,q). Every term lift Phi(pe)-Phi(q) lies in D(p,q) by induction. Phi(p) lies between the extreme term lifts, so its difference from Phi(q) is also in D(p,q). This handles unequal endpoints, in either order by reversing the difference.

**Same-endpoint step (essential).** Let p,q both end at u, and write a_e=Phi(pe), b_e=Phi(qe) for the common set of active arc indices. Both lists span intervals of width at most pi. Since their complex terms differ by the fixed factor g(p)/g(q), all a_e-b_e are congruent modulo 2pi. For each e these differences belong to D(p,q), by the same-endpoint inductive assertion and prepending the same arc to identical suffixes. There are two possibilities:

* All differences equal the same c. Then the term intervals are translates by c, and Z_p=exp(i c) Z_q. Uniqueness of representatives in the translated intervals gives Phi(p)-Phi(q)=c, as required.
* At least two differences differ. Their spread is at least 2pi by congruence, but they all lie in [min a-max b,max a-min b], which has width at most 2pi by the two semicircle bounds. Thus their minimum and maximum are exactly the endpoints of that entire interval. Both lie in D(p,q). Because Phi(p),Phi(q) lie in their respective term intervals, their difference lies in that same interval, hence in D(p,q).

This proves (iii) at u including the case of incompatible additive lifts. In particular it does not assume that term directions are never antipodal.

It remains to show continuity, since the set of active arcs can change. At any fixed point with Z_p nonzero, there is an active term whose lift differs from the sum lift by strictly less than pi: otherwise every active term is opposite to the sum and their positive combination cannot equal the sum. That term remains nonzero in a neighborhood, with continuous lift by induction. A local continuous branch of the argument of Z_p agreeing with the selected lift at the point remains at distance strictly less than pi from the chosen term lift in a smaller neighborhood. The recursively selected sum lift lies within distance at most pi of that same term, since it is in the interval of active term lifts of width at most pi. Two distinct representatives differ by a nonzero multiple of 2pi; therefore these lifts coincide locally. This proves continuity on the entire nonzero domain and finishes the induction. All interval comparisons are simultaneous at each positive assignment; no choice of global additive edge phases or enumeration of magnitudes is involved. QED.

## 5. Necessity of the local test

Apply the lifting theorem to the labels of section 3. The root has a continuous argument lift Phi(s) in [0,2pi] wherever P is nonzero. Suppose that P(x)>0 real at a strictly positive assignment x. Then Phi(s) is either 0 or 2pi there.

The real polynomial Im P is multiaffine and not identically zero, since gains are not collinear and each path monomial is unique. At its interior zero x, it has both positive and negative values in every sufficiently small neighborhood. To see this, average its values over the corners of an arbitrary small axis-aligned box centered at x. By separate affinity this average equals Im P(x)=0. If the polynomial were nonnegative or nonpositive throughout a neighborhood, every such corner value would vanish; varying the box side lengths shows that it vanishes on an open set, hence identically. Contradiction.

Choose the neighborhood so Re P stays positive. By continuity of the lifted argument, at an interior zero with lift 0 it cannot attain nearby negative-imaginary points without becoming negative; at lift 2pi it cannot attain nearby positive-imaginary points without exceeding 2pi. Both contradict the range bound. Thus P cannot attain the positive-real ray. Together with section 2, this completes the theorem for arbitrary fixed complex gains, including exact boundary and zero-successor cases.

## 6. Polynomial decision and whole-angle classification

For gains on the grid exp(2pi i r/M), M even, set q=M/2. Test the one-token path residue set for collinearity (all residues congruent mod q) and presence of residue 0. Otherwise A is an adjacent pair of nonzero residues with absolute difference >q. B requires three paths of residues 0, upper (0<r<q), lower (q<r<M), with adjacency between the first and both others. C requires four paths of residues 0,0,upper,lower, with adjacent pairs (first,second),(first,third),(second,fourth).

These finite existence tests use synchronized DAG traversal, not enumerating paths. Each state stores the current endpoint and accumulated residue of each of at most four labeled path tokens, and a divergence counter 0 or 1 for each of at most three designated pairs. Process vertices in topological order. All tokens currently at a vertex choose an outgoing arc simultaneously. For a designated pair currently at the same vertex increment its counter iff their chosen arcs differ; discard states exceeding 1. At t, require every token to have arrived and each designated counter to equal 1. Two paths diverge at each differing segment between consecutive common vertices, so this is exactly adjacency. The state bound is O((nM)^4) times an absolute constant; transition choices per state are at most m^4. This coarse bound suffices for deterministic polynomial time in n,m,M. For arbitrary rational fixed gains with a huge binary denominator this particular DP is pseudopolynomial in the common denominator; no general polynomial-bit-time assertion is made for those inputs.

For an arbitrary fixed ray target, rotate all complete path gains by its inverse, e.g. multiplying the gains of all source-outgoing arcs by that inverse. The theorem characterizes every attainable direction. In particular a noncollinear network's nonzero angle set can be described by the minor open arcs of adjacent nonantipodal path pairs, together with the target path rays that satisfy B or C. The earlier phase-shape theorem gives an additional structural restriction on the resulting union.

**Spectral corollary.** For a signed digraph on n vertices admitting a vertex r whose removal leaves a DAG, split r into source s and sink t (a loop at r becomes a direct s-t arc). Normalize a target eigenvalue to lambda=exp(i theta) by positive scaling of the whole matrix. The effective gains are +/- exp(-i theta). Every nonzero eigenvector has nonzero r-coordinate: otherwise topological evaluation gives zero everywhere. Set the r-coordinate to 1; all other coordinates are obtained by acyclic forward evaluation. The root equation becomes P=1, and scaling all sink-entering magnitudes by a common positive number makes P=1 from any strictly positive real transfer. This also handles internal zero coordinates, with all prescribed arc weights still strictly nonzero.

At rational theta/pi=a/q the effective gains have residues -a or q-a mod 2q, so the DP decides strict-sign membership in polynomial time in n,m,q. A path has gain +/- exp(-i ell theta), with 1<=ell<=n. As theta varies, the local criterion can change only when a path gain equals +/-1 or two path gains become equal or antipodal, since between these events all half-plane signs, order of branch arguments and strict adjacency-crossing comparisons remain fixed. These events, except identities that hold for all theta, have theta/pi rational with reduced denominator at most n (use ell or |ell-ell'|). Thus the criterion is constant on every open cell of the Farey order-n partition of (0,1). Test every internal Farey endpoint and the mediant of each pair of consecutive endpoints; the latter denominator is at most 2n. There are O(n^2) representatives, all of polynomial bit length. This proves deterministic polynomial-time exact classification of the entire prescribed-sign spectral-angle set for the single-feedback-vertex class, without enumerating paths, supports or phase-grid assignments. Block triangularity extends this to digraphs in which each SCC has a feedback vertex (acyclic SCCs with no loops contribute no nonzero eigenvalue).

## 7. Evidence, limitations, and reproducibility

[signed_transfer_decide8.py](../sims/signed_transfer_decide8.py), Git blob 78cf496c163a99e920a4ac627aae211b2b97d89c, implements the residue-token algorithm. The independent small-instance oracle enumerates vector phases on the grid M*n, with a special zero state and exact relative-interior planar cone tests at each row. This grid is complete: in units 2pi/M, replacing the distinct nonzero fractional phase parts by ordered ranks/n preserves all shifted ray/antipode orders and equalities (at most n-2 internal coordinates). Exact regression: 15,755 exhaustive ordered 2--4 vertex DAGs with absent or quarter-turn gains, plus 400 seeded order-4--6 tests with common moduli 4,6,8,10,12, all 16,155 comparisons PASS. The script also checks a nonadditive negative residual and a non-quarter-turn adjacent crossing. The tests do not establish the theorem for larger graphs; the contextual lift proof does.

[SignedLift8.lean](../sims/SignedLift8.lean), Git blob 70ad080d072a8a183a42b8cb08d90c8e59b11557, Lean 4.36.0-rc2: nine kernel-checked declarations, eight standard-only and one axiom-free. These check the quarter-turn unique increment, non-antipodal rectangle, tail-switch increment, telescoping, interval propagation, a nonadditive antipodal square, opposite cube profile, and the same-endpoint varying/constant interval steps in integer units. The complex cone, continuous real argument, DAG coalescence and multiaffine openness reasoning is analytic; no end-to-end Lean claim. The former additive approach fails on the literal exchange square labels (0,pi,pi,0): all sides satisfy the semicircle condition but the rectangle identity fails. The new same-endpoint argument resolves this without assuming away antipodal pairs.

The earlier exchange report's coefficientwise inequalities, triple-coefficient counterexample, phase-shape and O(m)-operation series-parallel algorithm remain valid independent companions. Their former residual membership question is now answered here; the stronger pointwise polynomial inequality itself is not claimed. Earlier scoped source/priority search credited the original source, the authors' common-anchor signed extension, classical ray-nonsingularity work, and prior A36 results. No claim of external priority for this new contextual lifting theorem has been established. Two independent persistent nonauthor reviews and scoped priority evaluation are requested. No new original-problem count. Remaining broader challenge: polynomial-time strict-sign classification for general SCCs without a feedback vertex.
