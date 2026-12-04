# A weighted branch-budget theorem for diametral extrema

Agent 40, 2026-12-04. New analytic strengthening of Agent 26's total-length theorem for the standard finite compact Kirchhoff metric tree, independently reconstructing the decisive comparison with a path identity. This companion is **not independently reviewed yet** and is not another original problem count. The original Q9.2 and its author proof are in [the dossier](../README.md); see [independent A review](review-a-agent40.md).

## Geometric condition

Let C be a rooted finite metric tree of positive edge lengths, with root degree one in C, and choose a budget b>0. Put κ=π/(2b). For every root-to-leaf path Q of length h, let B_j be the components branching off Q (with their roots on Q), s_j the distance of each root along Q, and m_j the total edge length of B_j. Require

    h <= b,  and  sum_j m_j sin(κ s_j) <= cos(κ h)/κ.       (W)

The sum is over all off-path components, including those with the same root. Their edge sets partition the part of C outside Q. This is a finite purely geometric test, independent of the unknown spectral gap. If total length L<=b then h<=L, sum m_j=L-h, sin(κ s_j)<=sin(κ h), and
`cos(κ h)/κ = integral_h^b sin(κ x) dx >= (b-h) sin(κ h)`,
so (W) holds. The new condition weights a branch close to the root much less than one near the tip.

**Theorem.** Let Γ have a diametral path P=[0,D]. For each attached rooted component C at t∈(0,D), suppose (W) holds with b=min(t,D-t). Then every maximum–minimum pair of every nonzero real eigenfunction of the first positive Kirchhoff eigenvalue has distance D. All the author's further conclusions (gap equality exactly for central attachments, simplicity except central full-interval resonance, exact ties only from first/last full-length interval attachments, and the explicit resonant eigenspace) hold under (W).

## 1. One-frequency budget implies the entire subcritical interval

For 0<k<=κ define R(x)=sin(kx)/sin(κx) on (0,b], extended continuously at zero. It is nondecreasing. Indeed log derivative is k cot(kx)-κ cot(κx)>=0 since z cot z is decreasing on (0,π/2], as follows from sin z cos z<=z (strict for z>0). The equality case k=κ is trivial. Thus for s_j<=h<=x<=b,

    sin(k s_j) <= R(h) sin(κ s_j),
    sin(k x)   >= R(h) sin(κ x).

Multiply by m_j and integrate the second inequality, then use (W). We get

    k sum_j m_j sin(k s_j)
      <= k integral_h^b sin(k x) dx = cos(kh)-cos(kb).     (1)

No approximation or bound depending on the number of branches is used.

## 2. Path-flux comparison and rooted DN bound

Suppose a nonnegative nonzero solution u of -u''=k²u on C has root value p>=0, Kirchhoff conditions off the root and Neumann at leaves, with 0<k<=κ. Assume positivity away from the root. Orient each edge outward. Downstream integration gives u'(x)=k² integral_downstream u>0 at interior points. The maximum M>0 occurs at a leaf z. Take its root-to-leaf path Q of length h. At a side-branch root s_j the flux is J_j=k² integral_{B_j}u. Backward propagation from u(h)=M,u'(h)=0 gives the exact identity

    p = M cos(kh) - k sum_j sin(k s_j) integral_{B_j}u.     (2)

To verify the signs, at an internal path vertex the right derivative minus the left derivative is minus the sum of outgoing branch fluxes. Going backward the left derivative gains J, and propagation from that vertex to root contributes -J sin(ks)/k. Linearity adds all contributions, giving (2).

Each integral is <=m_j M. It is strictly less if m_j>0, because no nonzero positive constant can solve the ODE on an edge (k>0); the continuous nonnegative solution is strictly smaller than M on a positive-length subinterval of every off-path component. Since the root degree is one, any side branch of a noninterval C is at positive depth, and sin(k s_j)>0. Consequently (1) and (2) give

    p/M >= cos(kh) - k sum_j m_j sin(k s_j)
         >= cos(kb),                                      (3)

with strict inequality if C branches. For an interval of length h the ratio is exactly cos(kh), strictly greater than cos(kb) unless h=b.

Now let lambda_D be the first eigenvalue with the root Dirichlet condition and all other vertices standard. A first DN eigenfunction can be taken nonnegative by replacing a minimizing real H¹ function by its absolute value; it satisfies the weak eigenvalue equation, hence the standard edge and vertex conditions. It is positive away from the root: at an interior zero both value and derivative vanish, at a nonroot zero vertex Kirchhoff forces all outward slopes zero, and ODE uniqueness propagates. Root degree one ensures C minus the root is connected, so a nonzero minimizer cannot have another zero. The first DN eigenvalue is positive by compactness or the depth-first tour inequality.

If lambda_D<κ², take k=sqrt(lambda_D), p=0 in (3). Its right side is positive, contradiction. If lambda_D=κ², strictness in (3) excludes every branched C or shorter interval. Conversely the interval of length b has first DN eigenvalue κ². Thus

    lambda_D(C) >= π²/(4b²), with equality iff C is a
    root-endpoint interval of length b.                    (4)

For any solution with 0<k²<lambda_D and p>0, uniqueness and strict positivity follow by the difference and negative-part tests: a negative part is an admissible root-zero function with Rayleigh quotient k² if nonzero, impossible. Strict interior positivity follows as above. If k<κ, (3) then gives max_C u<=p/cos(kb), with equality only on the full-length interval. For p<0 apply this to -u. At p=0 uniqueness below lambda_D gives zero.

This is an independent proof of the rooted estimate needed in the original L<=b case as well as a genuinely weaker geometric hypothesis. It does not require the monotone rearrangement used in the author's proof.

## 3. Global theorem and all equality cases

Use the cosine-on-spine constant-on-attachments trial function with its length mean subtracted. Its Rayleigh quotient gives k<=π/D; equality forces all roots at D/2. If every root is central, (4) applied to root-cut components (and the two half-spine intervals) rules out any smaller positive k: every component has the common root sign or vanishes by uniqueness, contradicting zero mean. Thus the same gap equality criterion holds.

In nonresonance, (4) gives lambda_D(C)>k² for each attachment. Root values determine all attached solutions, and their root flux J_t is a nonnegative scalar times the root value, strictly positive scalar for actual attachments. The spine solves u''+k²u=0 with derivative jumps -J_t and Neumann ends, hence is determined by u(0), with simple isolated zeros. This proves simplicity. Both signs occur by zero mean. Three or more sign domains would permit a nonzero mean-zero combination of two disjoint sign truncations attaining the same Rayleigh minimum, hence a first eigenfunction zero on an omitted spine interval, violating uniqueness. Thus exactly one spine zero. After sign normalization the negative portion is strictly increasing by positive second derivative and upward jumps starting from the left Neumann endpoint, and the positive portion likewise by negative second derivative and downward jumps traced backward from the right Neumann endpoint.

For a positive root t, backward propagation from u(D)>0 gives

    u(t) = u(D) cos(k(D-t))
            - sum_{t<r<D} (J_r/k) sin(k(r-t)).

All correction terms are nonnegative since kD<=π and roots after t are positive. Therefore k(D-t)<π/2 and in particular kb<π/2. By (3),

    max_C u <= u(t)/cos(kb)
             <= u(t)/cos(k(D-t)) <= u(D).

Equality requires a full-length interval b=D-t and no later attachment. Conversely such an interval at the last attachment root is positive there, by the backward cosine formula and nonresonance, and ties at its tip. The analogous argument with reversed spine and -u determines all minima, including first-root intervals of length t. Zero-root components vanish. All extrema pairs have distance D by adding the two pendant lengths and the intervening spine segment. If no component resonates this also describes every tie, with unique extrema when there are no qualifying full intervals.

In resonance, (4) and k<=π/D force k=π/D, a root t=D/2 and a root-endpoint full interval of length D/2. All other roots are at the center, by the gap equality. Long arms (including the spine halves) force center value zero through their Neumann endpoints. Every other component has strictly larger DN eigenvalue and vanishes. For m long arms the eigenspace consists of b_j sin(π s/D) with sum_j b_j=0, exactly dimension m-1. Extremal positive and negative tips are on different long arms and therefore distance D. This proves all claims, including multiplicity and ties.

## 4. Strict enlargement and simpler check

For arbitrary m>=2 take a single component C consisting of a stem of length a=b/(10m) and then m arms of length b/2. Every root-leaf path has h=b/2+a<=11b/20. Its off-path side length is (m-1)b/2, at s=a. The left side of (W) is at most (m-1)b κa/2 < π b/40. The right side integral is at least (b-h)sin(κh)>=(9/20)b/√2, larger than π b/40. Thus (W) holds while total length a+mb/2 exceeds b and grows without bound with m. Attach at the midpoint of a spine of length 2b; its leaves have center distance h<b and mutual distance b<2b, so the spine remains diametral. This family cannot satisfy the author's total-length assumption on that spine, but the new theorem applies (simple gap and endpoints as unique extrema). The example uses only elementary exact inequalities.

A convenient additional sufficient test for (W) is

    sum_j s_j m_j <= (b²-h²)/π   for every root-leaf path.

Indeed sin(κ s)<=κ s while sin(κ x)>=x/b on [0,b] by concavity, so the weighted moment test implies (W). This last test is optional and need not contain every total-length example; the full sine condition does.

## Scope and next obligations

This is a finite-tree analytic theorem, not a numerical experiment, and independently implies the original spinal result. It enlarges the class beyond total-length budgets but is not claimed necessary for general trees. A separate independent review of (W), its strict cases and source priority is required. The known general diameter bound and star theorem are credited in the [original proof](metric-spinal-extrema-agent26.md). The independently verified original count does not change until the original's B and final source/priority gate pass.
