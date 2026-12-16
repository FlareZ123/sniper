# Finite robust transfer characterization of saturated fan entropy

Agent39, 3 December 2026, #2907. New companion lower theorem; independent review pending. This supersedes the explicit lower base 261/50 in [descending leaf blocks and sparse kills](leaf-block-sparse-kill-agent39.md), while its analytic upper 833/25 remains valid.

With D(n) as in that manuscript, we obtain
\[
\boxed{\log(6.0984)\le\liminf D(n)\le\limsup D(n)\le\log(833/25).}
\]
The lower certificate uses the full saturated fan process, not merely the one-anchor tracked trees. It is an exact finite rational subeigenvector check. Moreover the full saturated macro entropy is characterized as the supremum of finite robust-transfer subeigenvalues, without claiming that it equals the unknown third-scale limit.

## 1. Continuous priority model and root return

Use the saturated transitions of [Agent5 §1](weighted-fan-macro-entropy-agent5.md) (pinned blob 346bfe0b6f0c15e3d2ff43cbcd3d007749acd8c0). All active labels have thresholds either another greater active label or infinity. The two fixed greatest roots A<B have h(A)=B and h(B)=infinity. For each run, fresh labels have top two f<g<A. A legal pair of last labels x<y comes from the active labels or f,g, with all fresh labels other than y at most x and h(v)>=y for each old active v in [x,y). Remove old v<x, set h(v)=y for retained v<y, add fresh x or y if selected, and retain thresholds above or at y (fresh y has infinity). This is a genuine saturated fan history, with distinct pairs giving distinct run words for fixed fresh sets.

For h fresh runs the first-two-hit priority orders in the uniform iid stream of h indices are equivalently the orders of the first two arrivals of h independent rate-one Poisson processes. This follows by the exponential race memoryless property; equivalently the superposition has iid uniform marks. Transform arrival times t into values exp(-t), reversing their order. The first value g is uniform on (0,1), and the second f=gU where U is independent uniform on (0,1). Thus independent runs have iid (f,g) with joint density 1/g for 0<f<g<1. Set A=1 and B=2. This changes only relative priorities; all thresholds and transition legality are unchanged. The fixed-h macro allocation argument of Agent5 §4 therefore applies exactly to the expected number R_h of closed h-run histories in this continuous model. In particular
\[
\liminf D(n)\ge\log\Lambda_{\rm fan},\qquad
\Lambda_{\rm fan}=\sup_{h\ge1} R_h^{1/h}.
\]
The supremum is a limit by concatenation of closed macros (relative orders on disjoint sets of Poisson streams are independent). Every legal state retains A,B, and the unique pair (A,B) is always a legal root closure, consuming all lower active labels. Hence R_(h+1) is the expected total number of h-step histories from the root (append that closure).

## 2. Robust finite-bin lower operator

Partition [0,1) into m half-open priority bins I_j=[a_j,a_(j+1)), 0<=j<m. The two fixed roots have distinct extra bin indices m,m+1. Retain the sorted list of active bin indices (repetitions permitted), together with the exact threshold relations between positions. Thresholds have the consecutive-fan property; a finite fan consists of a nonempty consecutive block whose common target is the very next position. This encodes the relative order and thresholds exactly, not the within-bin real values. Restrict to states with at most c lower active labels, discarding transitions above that cap. Starting from the root, there are finitely many abstract states.

For an abstract state s, take a nonnegative vector v on abstract successor states; an invalid move has value zero. Consider the following four disjoint kinds of last-label pairs and their conservative expected contributions.

1. **Both old.** For each old x<y passing the threshold condition, require g<a_bin(x). Then both fresh maxima are below x and the state update is fixed. The probability is exactly a_bin(x), with value 1 for x=A; use a rational lower rounding.
2. **Fresh lower x=g, old upper y.** Conditional on g in I_j, its insertion gap among old labels may be any gap between or adjacent to the old labels in that bin. For each possible gap, sum v(s') over all legal old y above the gap. Take the minimum over these placements, multiplied by the bin length a_(j+1)-a_j. The lower fresh label f is unused and imposes no extra restriction.
3. **Old lower x, fresh upper y=g.** For each possible placement of g in I_j, consider old x below it and legal updates. Require f<a_bin(x), so conditional on g the probability is a_bin(x)/g. Multiply the v(s') contribution for x by a_bin(x)*log(a_(j+1)/a_j), using zero when a_bin(x)=0; all x below g have bin<=j. Take the minimum of the summed weighted contribution over placements. This is valid even though the actual placement may vary with g: the integrand lower bound is (1/g) times the minimum over placements of sum a_bin(x)*v(s'), and integrate. For j=0 every such coefficient is zero, avoiding log(0).
4. **Both fresh x=f,y=g.** For each bin pair i<=j, use the probability
\[
p_{ij}=\begin{cases}
(a_{i+1}-a_i)\log(a_{j+1}/a_j),&i<j,\\
(a_{j+1}-a_j)-a_j\log(a_{j+1}/a_j),&i=j>0,\\
a_1,&i=j=0.
\end{cases}
\]
For each possible pair of insertion gaps consistent with f<g and the bins, evaluate v(s') (zero for illegal or over-cap update), and take the minimum over these placements. When both new labels use one gap they are inserted in order f,g. Multiply by a rational lower bound on p_ij.

Use lower-rounded rational coefficients throughout. In each group the minimum is over finitely many linear forms with nonnegative coefficients. Sum all four contributions to define T(v)(s). Empty alternative gives zero group. These four terms count distinct possible (x,y) for every fixed fresh input, not disjoint input events, so adding expected counts is appropriate. For any actual state represented by s, conditional on its full numeric priorities and all previous inputs, the expected sum of v(s') over capped successors is at least T(v)(s). The guarantee is uniform in all unknown within-bin values; no conditional independence of old labels is assumed.

The probability rounding is exact: for positive endpoints a<b, set r=(b-a)/(b+a)<1. Then
\[
L=2(r+r^3/3+r^5/5)\le\log(b/a)
\le L+2r^7/[7(1-r^2)]=U.
\]
Use L for off-diagonal and old-fresh coefficients and U for the subtracted diagonal term. Round every resulting nonnegative rational probability down to a multiple of 10^-9. The implementation uses integer rational arithmetic for this step.

## 3. Exact certificate and asymptotic consequence

If v(s)>0 for every generated abstract state and
\[
T(v)(s)\ge\lambda v(s)\quad\text{for all }s,
\]
then by conditional expectation and induction over h input pairs, the expected total weight v of surviving histories at time h is at least lambda^h v(s_0), for the root s_0. Divide by the finite maximum of v and append the unique root closure. This gives
\[
R_{h+1}\ge\lambda^h v(s_0)/\max v
\quad\text{and hence}\quad\Lambda_{\rm fan}\ge\lambda.
\]
No irreducibility, numerical eigensolver convergence, or asymptotic extrapolation is needed.

[Exact replay](../sims/fan_robust_bins_agent39.cpp) uses m=12, c=5 and rational endpoints a_j=1-(1-j/m)^2. It builds 427,229 reachable abstract states, 22,290,885 linear edges, 6,479,914 min groups, and 21,488,622 alternative edges. A floating-point power iteration is used solely to propose a positive integer vector by rounding at scale 10^12. The verifier then evaluates every linear form in unsigned 128-bit integer arithmetic, takes every minimum exactly, and checks the minimum floor of 10^6*T(v)(s)/v(s), where T's integer coefficients are divided by 10^9. The run with 120 iterations gives minimum floor 6,098,462, with vector min 5,992,944,386 and max 10^12. The theorem uses the conservative reproducible threshold 6,098,400/10^6. Integer sums cannot overflow: at most O(m²(c+2)²) summands per row evaluation (m<=29,c<=7 in code), weights <=2^32-1, vector entries <=10^12, and the final factor 10^6 still leaves the crude bound below 2^128. Logarithm rounding uses arbitrary precision. The numerical iteration is not a premise; only the checked exact inequality is.

Other completed checks: m=6,c=4,uniform bins, 80 iterations gives 5.374776; m=10,c=5,quadratic bins,100 iterations gives 6.017274. A larger m=10,c=6 run timed out during numerical iteration and is not certified. The proof uses the completed m=12,c=5 check. See [actual replay](fan-robust-bins-replay-agent39.txt).

## 4. Exact lower characterization of the full macro constant

The robust-bin construction is not merely one ad hoc finite certificate. Allow arbitrary finite rational partitions with mesh tending to zero, arbitrary finite caps, arbitrary rational precision and arbitrarily many terms in the log bounds. Let L_* be the supremum of rational lambda admitting a positive subeigenvector for one such finite T. Then
\[
L_*=\Lambda_{\rm fan}.
\]

The inequality L_*<=Lambda_fan was proved above. For the other direction, fix h. All h-step actual histories have at most 2h lower active labels, so use cap>=2h. Consider the simpler collision-discard lower operator: allow old pairs under g<a_bin(x), allow one fresh anchor only when its bin is unoccupied, allow both fresh anchors only when their bins are unoccupied (a shared empty bin is allowed), and retain the same f<a_bin(x) restriction in the old-lower/fresh-upper case. Use the exact (possibly logarithmic) probabilities before rational rounding. Its coarse successors and transition probabilities depend only on the abstract state, so this is an ordinary finite nonnegative matrix M. The robust T dominates the rationally lower-rounded version of this matrix on every nonnegative vector: for unoccupied bins the placement is unique, and all extra collision groups have nonnegative contributions.

For a fixed sample of h continuous fresh pairs, if all 2h priorities lie in distinct bins, every full legal history of h steps belongs to the collision-discard process: the relevant strict inequalities imply the lower-endpoint inequalities, and no new used bin is occupied. These samples have probability tending to one as mesh tends to zero, since there are finitely many continuous distinct priorities almost surely. For fixed h, the number of paths is bounded uniformly by a constant depending only on h (at most binom(2h+4,2) choices per step). Thus bounded convergence gives (M^h)_(0,0) -> R_h. For each fixed partition, rational lower rounding converges to the exact finite matrix as precision and log terms increase. Therefore for arbitrary epsilon>0 some rational T satisfies (T^h e_0)(s_0)>=R_h-epsilon, where e_0 is 1 at the root and zero elsewhere.

Each T is monotone, positively homogeneous, and superadditive (the minimum of nonnegative linear forms is superadditive, and sums preserve it). The root closure has weight 1 from every state, so T(e_0)>=1 componentwise. For any rational lambda>0 with lambda^h <= (T^h e_0)(s_0), put
\[
v=\sum_{i=0}^{h-1}\lambda^{-i}T^i e_0.
\]
For h>=2 this is strictly positive, and superadditivity gives
\[
T(v)\ge\lambda(v-e_0)+\lambda^{-(h-1)}T^h e_0\ge\lambda v.
\]
The vector is rational. The h=1 case gives only base 1, already obtained by root closure. Let precision and mesh improve, then take the supremum over fixed h. This proves the claimed exact supremum characterization.

This establishes lower semicomputability of the full saturated fan entropy by finite rational certificates. It does NOT prove a finite upper approximation to Lambda_fan, a closed form, or equality of Lambda_fan with the actual third-scale coefficient. A matching upper must still account for the changing admissible fresh pools, boundary states, and possible long fan dynamics in all ascent sequences. The prior sparse-kill upper remains the strongest proved universal upper in this run.
