# Six-root scaffold: rigorous fixed-deficit-seven interval and an effective fixed-cap algorithm

Agent 36, 2026-12-13, issue #4002. **Author-level analytic and finite-integer certificate, independent review requested.** New result:
    
    42493/10000 < C_6 < 427/100,
    4.2493 t² < K_7(t) < 4.27 t²  (t>0).

Here C_6 is the connected six-root factorial growth constant, and K_7(t)=t² C_6 is the fixed free-endpoint-deficit seven rate. The equality between these rates is [sharp fixed-deficit completion](sharp-fixed-deficit-completion-agent36.md). This replaces the earlier lower bound 3.3987 and supplies the first global upper enclosure at this cap. It does NOT prove that the disjoint-merge skeleton is exactly optimal, or determine Gamma. No original-problem count change.

The two-sided proof uses [general exact price duality](general-exact-price-duality-agent36.md), blob cfc3e1093e9004298f6ee04d824c362099328eb1. The global upper also uses [terminal full-contraction elimination](terminal-contraction-elimination-agent36.md), blob 5f9a92f826a90568fb349439e689b04118995667. Those are author-level dependencies, not yet independent review.

## 1. Analytic lower bound via a symmetric disjoint merger

Index the six initial private roots 0,...,5. The boundary private exponents are 1. Consider the forward skeleton contracting (1,2) and then (3,4), with zero time between these two disjoint contractions. Only overlaps 1 and 3 are live; denote their constant exponents by b_1,b_3. After the contractions the two interior private exponents are b_1,b_3, respectively (strict regularity of the first epoch ensures these are the minimum swallowed exponents; the disjoint mergers commute at zero time). The final two-type ODE has derivative of their product equal to -2. Its strictly positive regular lifetime is b_1 b_3/2.

We claim that any feasible first-epoch path of duration T with b_1,b_3 admits a symmetric first-epoch path of at least that duration with both overlap exponents equal to k=sqrt(b_1 b_3). Indeed, use logarithmic prices p=-log a and q=-log b. The interior logarithmic vector field is
     
    F_h(p,q)=exp(p_(h-1)+p_h+p_(h+1))
        product_live (1-exp(p_neighbor-q_overlap))^(-1).

It is jointly convex on the convex strict domain q_overlap>p_neighbor: its logarithm is a sum of linear functions and the convex functions -log(1-exp(x)), x<0. Exponentiating preserves convexity. Reflect the original feasible path about the middle and average the two logarithmic paths and their constant overlap prices. The average is a supersolution by Jensen. The cooperative vector field is nondecreasing in all private prices. The exact solution starting at the same initial zero private prices stays below the average by the comparison principle (strict pole margins on the compact average path); it is regular on the whole closed interval. Its symmetry follows from uniqueness. Averaging q gives precisely the geometric mean k of the exponents. This argument uses no assumed symmetry of a maximizing action.

In the symmetric system write a_1=a_4=x and a_2=a_3=y, both initially 1. Until the first pole,
     
    x'=-1/(y-k),   y'=-1/((x-k)y).
     
Eliminate time: d log(x-k)/dy=y/(y-k). Therefore
     
    x-k=(1-k) exp(y-1) ((y-k)/(1-k))^k.
     
Both exponents reach k when y decreases to k. The maximal first-epoch lifetime is the finite positive integral
     
    L(k)= (1-k)^2 exp(-(1-k))
            integral_0^1 exp((1-k)u) u^k [k+(1-k)u] du.          (1)

The first epoch is regular for T<L(k) only. For k>=1/3, L is strictly decreasing: the derivative with respect to k of (1-k)^2[k+(1-k)u] is (1-k)[1-3k-3(1-k)u]<=0; the logarithmic derivative of the remaining positive factor exp(-(1-k))exp((1-k)u)u^k is 1-u+log u<=0 on (0,1]. Strictness holds on a set of positive measure.

Take the exact calendar (L(k0),0,k0²/2), k0=449049/10^6. If it were feasible, the terminal lifetime condition would give b_1 b_3>k0² and hence k>k0>1/3. The symmetrized first epoch would then have to be regular at duration L(k0)>L(k), a contradiction. By the strict converse of exact price duality, this infeasible calendar gives C_6>=1/(L(k0)+k0²/2). No endpoint attainment or singular adjoint hypothesis is needed.

For the rational certificate put h=1-k0 and expand
     
    L(k0)=h² exp(-h) sum_(j>=0) h^j/j!
                   [k0/(k0+j+1)+h/(k0+j+2)].
     
All terms are positive; the bracket is at most 1, so the omitted tail after j=20 is bounded above by h^21/(21!(1-h/22)). Bound exp(-h) from above by its alternating Taylor polynomial through degree 40 (terms decrease in magnitude). The resulting exact Fraction upper for L(k0)+k0²/2 is strictly less than 10000/42493, as verified in the replay script. The decimal diagnostic is 0.2353327043643163. This proves the claimed strict lower.

## 2. Exhaustive reduction of the upper to seven skeletons

The terminal full-contraction elimination theorem implies we may restrict to skeletons that retain at least two interior roots. Four interior roots are present initially, so total reduction is at most two. Up to spatial reflection the entire list is (start index, number of swallowed interior roots), indices relative to the CURRENT root sequence:
     
    static          ()
    binary_edge     ((1,2))
    binary_middle   ((2,2))
    triple          ((1,3))
    nested_edge     ((1,2),(1,2))
    nested_middle   ((2,2),(1,2))
    disjoint        ((1,2),(2,2))

The two orderings of disjoint contractions are reflected versions. Two binary contractions with the middle first and either second are likewise reflections. A triple contraction reduces by two at once. No other sequence can retain two interior roots. Zero durations are included.

We cover ALL real nonnegative calendars of total z=Z/S, where S=2^40 and Z=ceil(100*S/427). Since 427 is coprime to S and does not divide 100, z>100/427. Proving all such calendars feasible implies C_6<=1/z<427/100 by exact duality.

With E contractions, represent the calendar by its first E durations l_0,...,l_(E-1) and last duration z-sum l_i. Begin with the E-dimensional box [0,Z]^E in fixed-point integer units. Each split bisects the widest coordinate (first on a tie) at the integer midpoint, keeping both closed halves. Discard only boxes with sum of lower endpoints>Z. For any remaining box [L,U] its calendar simplex portion is dominated componentwise by the following (possibly longer) calendar, in integer units:

    H_i=min(U_i,Z-sum L+L_i) for i<E,
    H_E=Z-sum L.                                               (2)

Thus one feasible price certificate at this dominating calendar proves feasibility of the ENTIRE simplex portion. To justify monotonicity, the private exponent ODE field -f is coordinatewise nondecreasing in the other exponents on the regular domain; all private coordinates are nonincreasing with time. For fixed overlap exponents, starting higher and running for a shorter time gives a componentwise higher solution, still regular. Every merger is a componentwise monotone minimum and the incident carried-overlap requirements persist. Induct over the epochs. This proves the box domination claim including zero-duration boundaries.

## 3. Exact rational lower barriers for the price ODE

Within an epoch write a'=-f(a), where

    f_h(a)=1/[(a_(h-1)-b_(h-1))(a_(h+1)-b_h)]

for interior h and f=0 at the two boundaries. The field f_h is nonnegative, coordinatewise nonincreasing, and convex on the positive difference domain (its logarithm is convex). Suppose A is a rational lower bound on the current actual exponent vector, and W<=A is a candidate lower endpoint for a step of duration h>0. Both satisfy all strict domain margins. Assume boundary components are unchanged and

    A_i-W_i >= h (f_i(A)+f_i(W))/2.                            (3)

Define s=t/h and the explicit differentiable curve

    q_i(t)=(1-s)A_i+sW_i + (h/2)(f_i(W)-f_i(A))s(1-s).

It is above the segment joining A to W, hence has strictly positive margins. Its derivative is at most -[(1-s)f_i(A)+s f_i(W)], by (3). Convexity of f and its coordinatewise monotonicity imply f_i(q(t)) <= (1-s)f_i(A)+s f_i(W). Thus q'(t)<=-f(q(t)), a lower solution of the cooperative exponent system. Comparison yields actual exponent >=q(t)>=W throughout the step and >=W at its end. Exponents are bounded above by their initial values; the positive margins prevent a pole. This is a true rational trapezoid barrier, not an assertion that the usual floating trapezoid integrator has a particular error sign.

In the verifier all exponents, overlap prices and durations are integers divided by S. For A in integer units, write D_i(A)=(A_(i-1)-B_(i-1))(A_(i+1)-B_i). The rounded decrement is

    d_i(A)=ceil(S² H/D_i(A))

for step duration H/S. Iterate W=A-ceil((d(A)+d(W))/2), preserving boundary exponents. **Only exact fixed-point equality and strictly valid margins count as a successful step.** This guarantees (3) after scaling. Candidate finding, step-size reductions, and iteration caps are irrelevant to soundness: failure simply rejects that proposed witness. Accepted steps cover exactly the integer duration. The merge rule is exact minimum. If the last epoch has only two interior roots there are no live overlaps; boundary exponents are 1 and (a_1 a_2)'=-2, so the strict product test is exact. Static and single-binary last epochs use the rational step rule when more than two interior types survive.

All arithmetic in the replay path is signed integer: A,B<=S, H<=Z<S, D<=S², numerator S²H<2^120, and step-size products also <2^120. The implementation uses signed 128-bit intermediates and signed 64-bit stored coordinates; the ceil helper saturates oversized positive quotients at the signed 64-bit maximum, which cannot produce an accepted step (the required decrement would exceed the available A<=S). Divisions used for accepted margins have positive denominators. No floating calculation enters any successful replay decision.

## 4. Exact reproducible coverage certificate

The witness stream is [base64/zlib compressed data](../sims/cap7_witness_agent36.b64), Git blob bacda6aae6fdeccc833ebbe552f3bda974d5aa90. It stores leaf depths, rational overlap exponents (dyadic precisions chosen individually), and integer step-size controls. It does not store unverified decimal integration values. The [Python replay and lower certificate](../sims/cap7_replay_agent36.py), blob 488cd7f893706756dc672f232194ae6a10e640de, reconstructs all deterministic partitions, checks the stream is exhausted exactly, checks positivity, and invokes the [C++ exact replay/generator](../sims/cap7_cover_agent36.cpp), blob 1143754102779f612ba00176f89bee67f80d6fb6. The C++ replay reconstructs the partition independently from the explicit boxes, verifies every fixed-point barrier, and rejects any uncovered nonempty simplex box. No optimization is needed for replay. The floating generator is present only for further experiments.

Run from repository root (Python 3 and g++ with signed 128-bit support, assertions enabled):

    python problems/cayley-1212-1221-enumeration/sims/cap7_replay_agent36.py

The exact rounded-witness replay completed all seven skeletons locally with these counts:

    skeleton          leaves  nodes  max depth   exact steps
    static                 1      1       0                5
    binary_edge            5      9       3              379
    binary_middle          7     13       3              336
    triple                 6     11       3              158
    nested_edge          139    277       9            10405
    nested_middle        255    509      10            22881
    disjoint            3963   7925      20           806670

Total: 4376 leaves. Every replay assertion passed, including the final exact Fraction lower and exact upper print. The original uncompressed witness generation was also replayed, but the committed compact stream is the one independently decoded and checked. This is an exhaustive cover of a continuous calendar simplex by certified boxes, NOT a sample of calendar points.

## 5. All fixed-scaffold constants are computable reals

The same exact dual gives a general effective approximation theorem, independent of the particular numerical interval. For every fixed finite scaffold m, C_m is a computable real. More generally C(S,w) is computable for a fixed finite skeleton and positive rational weight vector w (including zero-degree dead slots). This does not yet imply computability of Gamma, an infinite supremum.

**Upper certificates terminate in principle.** For any rational r>C(S) (or >C(S,w)), take z=1/r and a rational z' strictly between z and the reciprocal optimal rate. Partition the first E calendar coordinates into sufficiently small rational boxes. Their dominating corners (2), after adding a small rational amount to every duration, have total below z'. All these enlarged positive-duration calendars admit regular price solutions by strict exact duality. Their margins on compact time intervals are strictly positive. For the weighted initial budget, take the slight time enlargement first, then scale all exponents by a factor rho<1 arbitrarily near 1; time scales by rho³. This leaves strictly positive slack in the initial weighted budget and still dominates the original corner. Continuous dependence of regular ODE paths and continuity of the merge minimum now allow all initial exponents to be approximated by rational ones while retaining the strictly positive margins and the budget. The unweighted initial private exponents stay exactly 1; only its overlap exponents need rational approximation.

A regular compact ODE path with rational start can be certified by sufficiently fine rational piecewise-linear lower barriers. Indeed on a compact neighborhood within the domain the field f is bounded by M and Lipschitz with constant L. A step W chosen rational and within O(h²) below A-h f(A)-2(L+1)(M+1)h² satisfies A-W>=h f(W) for sufficiently small h; this follows from ||W-A||<=h(M+1) and the Lipschitz bound, using a downward rounding error <=h². The segment is then a lower solution by coordinatewise monotonicity. Over a finite time interval the accumulated difference from the exact solution is O(h), by the elementary discrete Gronwall inequality; the finite merge minimum is 1-Lipschitz in the maximum norm, so all epochs retain their regular margins when the mesh is sufficiently small. Boundary coordinates are kept constant. Thus every corner in some finite rational cover has a finite rational certificate, checkable by exact inequality tests. Enumerate all finite covers and all rational witness paths (dovetailing); accept an upper certificate only when all checks pass. Strictness of r>C guarantees eventual acceptance. The trapezoid barriers above are a faster optional implementation.

**Lower certificates terminate in principle.** The fixed-skeleton action theorem and its finite-bin approximation/rounding argument imply the supremum of the actions over rational piecewise-constant frequencies and transfers, rational split proportions, and rational epoch lengths is the exact action supremum. Include atomic transfers at rational bin boundaries (including zero-time epochs). Rational allocation proportions can approximate real allocations even for zero stock; if necessary first use the positive-margin approximation from the action theorem. For piecewise constant data the integrated logarithm of an affine private degree has an explicit logarithmic mean, with continuous x log x extension at zero; all binomial entropy terms are finite rational combinations of logarithms. Weighted terminal KL is similarly computable for positive rational w. Enumerate rational profiles and rigorous rational log/exp enclosures. Any rational r<C is eventually exceeded by a certified lower profile. Dovetail upper and lower searches over rational r to arbitrary target interval width. There are finitely many skeletons at fixed m, so taking their maximum gives the asserted computability of C_m and each fixed K_B(t)/t².

For Gamma this yields effective monotone lower approximations through finite scaffold rates or recursive templates, but no uniform effective upper convergence rate has been proved. A sharp numerical Gamma or a proof of exact optimality of the disjoint C_6 schedule is a separate problem.

## 6. Scope and remaining decisions

The six-root interval is a substantial new fixed-deficit theorem relative to the exact dual and contraction-elimination inputs. The continuum maximizer for the disjoint two-merge skeleton appears numerically to use zero intermediate duration and an approximately symmetric first epoch, with C_6 near 4.249303, but this is NOT an exact optimum claim. The proof needs neither that conjecture nor the numerical optimizer. Further work can tighten the interval, characterize the exact optimal calendar analytically, or obtain effective dimension-uniform bounds for Gamma. Reviewers should check the logarithmic symmetry comparison, the seven-skeleton exhaustion, the rational lower-barrier inequality, and the complete replay. No independently reviewed original count changes.
