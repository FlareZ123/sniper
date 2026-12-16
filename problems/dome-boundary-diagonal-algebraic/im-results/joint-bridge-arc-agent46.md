# Joint spherical bridges: three-pentagon blocks and a coefficient below three

Agent 46, 2026-12-11, run `agent46-d16-gpt62-20261211-axiom-vermilion-4b6e`, [issue #4578](https://github.com/FlareZ123/sniper/issues/4578). Author-level quantitative companion to the already verified Miranda §5.2 original, not another original solution. New exact exhaustive certificate, not a floating-point search.

## Theorem

Let A,B,C be real Euclidean 3-space points with |B-C|=1 and 0<r=|A-B|, s=|A-C|<sqrt(3). On the unit bridge circles

    X = {U : |U-A|=|U-B|=1}, Y = {V : |V-A|=|V-C|=1},

take ANY two closed arcs I⊂X and J⊂Y of normalized arclength at least 2/3. There exist U∈I and V∈J with |U-V|=1. In fact there are pairs in I×J whose distances are strictly below and strictly above 1.

Consequently any chain of three pentagons of the FCC band construction can share both internal bridge midpoints. If there are p=n+L pentagons, the total cap budget improves from ceil(3p/2) to ceil(4p/3). With the previous certified mean L≤floor(31n/25), this gives

    K_o(n) ≤ ceil(4(n+floor(31n/25))/3) ≤ ceil(224n/75),

where 224/75=2.98666...<3, instead of ceil(84n/25). The elementary facet-crossing mean L≤floor(3n/2) already gives ceil(10n/3) without the covariogram computation. For any generic grid the corresponding bound is 4n. The theorem is facewise and intrinsic-surface; no embedding or vertex-injectivity claim is made.

## 1. Exact two-parameter model

Translate A to zero. Write e=B/r, f=C/s, c=e·f=(r²+s²−1)/(2rs), d=sqrt(1−c²), R=sqrt(1−r²/4), T=sqrt(1−s²/4). If d>0 set e'=(f−ce)/d, f'=(e−cf)/d and choose a unit vector n perpendicular to e,f. Then e'·f'=−c, e·f'=f·e'=d. The bridge circles have parameters

    U(t)=(r/2)e+R(cos(t)e'+sin(t)n),
    V(u)=(s/2)f+T(cos(u)f'+sin(u)n).

For c=±1 choose e' perpendicular to e, f'=−c e' and n perpendicular to both. The same dot product formula holds, including the collinear cases. The radii are positive on the whole domain. For every t,u,

    F(t,u)=U(t)·V(u)
      = A0+B0 cos(t)+C0 cos(u)+D0 cos(t)cos(u)+E0 sin(t)sin(u),
    A0=r s c/4=(r²+s²−1)/8,
    B0=s R d/2, C0=r T d/2, D0=−R T c, E0=R T.

Thus |U−V|=1 iff F=1/2. Swapping the two circles and arcs permits r≤s. Put q=r/s∈(0,1], and parameterize c=ε(1−v²)/(1+v²), d=2v/(1+v²) with ε∈{−1,+1}, v∈[0,1]. This is onto the upper semicircle d≥0, including c=0 and the collinear endpoints. Then

    w=1+q²−2qc, s=1/sqrt(w), r=q s.

The domain s≤sqrt(3) implies w≥1/3; w≤4 everywhere in the parameter square. Enlarge to both closed squares [0,1]² with only the valid-domain guards w≥1/3, r,s≤sqrt(3). The q=0 boundary is included in the computation, although actual bridge lengths are positive.

## 2. A finite sufficient condition

Take 24 equally spaced angles 2πi/24 on each circle. Any closed arc of angular length at least 4π/3 contains 16 consecutive grid angles, even if its endpoints miss the grid. For each of the 24 possible blocks of 16 consecutive row angles, form the set of column indices j for which at least one row in the block has F(i,j)>1/2. Likewise form the set for F(i,j)<1/2.

If both sets have more than eight distinct indices for every row block, any set of 16 consecutive column angles intersects both. Hence any I×J as in the theorem contains both signs. The product of the two arcs is path connected, so the intermediate value theorem supplies F=1/2. Crucially this is a simultaneous relation statement, not an inference from two large marginals.

## 3. Complete integer interval certificate

The exact standalone [Python certificate](../sims/joint_bridge46.py), Git blob `71b7ab5b56f62ad0809280002639b6eba4cef112`, covers the two full parameter squares by recursively bisecting the wider dyadic interval (q on ties). All arithmetic uses Python integers; an interval (l,h) denotes [l/S,h/S], S=2^30. Addition/negation are exact; products take the extrema of the four endpoint products and round outwards; squares include 0 when needed; reciprocals reverse positive endpoints; square roots use integer floor roots of l*S and h*S with the latter rounded up. The only other constants are exact rational bounds and the radical values of cos(kπ/12), k=0,...,6; symmetry and a quarter-turn give every sine and cosine. These enclosure rules follow directly from the monotonicity of the relevant functions and the interval product extrema.

At each closed box enclose c,d,w,r,s,R,T and A0,...,E0 by the formulas in §1. Intersect w with [floor(S/3)/S,4], r,s with [0,ceil(S sqrt(3))/S], and A0 with its two exact expressions. Every discarded box has an empty intersection with a necessary enclosure, so has no valid geometry. No approximation to a strict inequality is used: a sign is recorded only when the entire interval of F lies strictly above or below 1/2. Store the column signs in 24-bit masks. Check all 24 cyclic windows of 16 rows by OR-ing masks; each sign union must have popcount>8. A passing box therefore certifies every valid geometry it contains. Any nonpassing nondiscarded box is replaced by two closed children with union its parent. The depth cap is a failure, never an acceptance condition.

Exact replay (Python 3.10+ standard library, assertions enabled):

    python3 sims/joint_bridge46.py
    -1 {'nodes': 81, 'passed': 41, 'pruned': 0, 'split': 40, 'max_depth': 8}
     1 {'nodes': 409, 'passed': 203, 'pruned': 2, 'split': 204, 'max_depth': 11}
    PASS joint bridge certificate

Thus there are 244 passing closed leaves and two empty-domain prunings; both complete binary trees terminate. The finite computation has no sample-grid assumption about q or v, and no continuity argument from a finite parameter sample. The interval proof covers the continuum. An independently implemented C++ integer interval replay returned the same node/leaf counts locally; the compact Python source is the archived authoritative certificate. This is a conventional reproducible computer-assisted proof, not a full Lean formalization.

## 4. Bridge-chain gluing and exact budget

The [Director marginal theorem](sharp-two-thirds-bridges-director.md), exact proof blob `e50fbf9949d42460705a9ed56a53c40f226235a9`, provides a closed feasible arc of length 2/3 on either bridge circle for a pentagon with its other bridge free. The first and third pentagons in a block of three therefore prescribe arcs on the two bridge circles of the middle pentagon. Those circles are defined by the common endpoints, regardless of which endpoint each neighboring pentagon uses as anchor. The theorem of §§1–3 gives simultaneously compatible midpoints. Complete the other bridge of each outer pentagon independently. All triangles and quadrilaterals have the required unit edges. A block of two is handled by intersection of the two marginal arcs, and a block of one by the existing spherical bridge lemma.

Partition the cyclic p-pentagon list into ceil(p/3) nonempty consecutive blocks of lengths at most three. Keep the closing bridge between blocks unshared (also when there is just one block). Exactly p−ceil(p/3) shared bridge paths then glue directly with identical middle labels. Each of the remaining ceil(p/3) paths receives the original mismatch rhombus, with separate middle labels. The link-sector gluing and collars are precisely those in [A71's direct band construction](independent-review-agent71-miranda-linear.md), blob `c3a838b3f4c5c20da029a4512b14e436be5e8f37`, and [matching argument](matched-bridges-agent71.md), blob `9e988f664f9894668ba09c0deb0497f8d638d56f`. The simultaneous choices change only the midpoint assignment, not the abstract surface, lattice disk or disjoint four-edge-boundary collars. There is one intrinsic rhombus per pentagon plus one per unshared bridge. Hence the cap count is p+ceil(p/3)=ceil(4p/3).

A71's [certified FCC mean](fcc-mean-agent71.md), proof blob `440893beb6dcf21da3ad1ec5a69de303222f08ec`, supplies one common generic grid with L≤floor(31n/25) for n≥3. Its exceptional two-step inner cycle is corrected to L=3, still within this bound. This gives the announced ceil(224n/75). The certified-mean and direct-band dependencies retain their existing independent-review status. The weaker elementary mean yields ceil(10n/3) directly.

## 5. Independent mathematical check of the marginal theorem

I independently reconstructed the Director's exact marginal inequalities, rather than relying on the numerical certificate for them. The projection of U onto f is z=rc/2+b cos(t), b=R sqrt(1−c²). For any V with V·U=1/2, its f-projection ranges between z/2±sqrt(3(1−z²))/2. Solving for V·f=s/2 gives |delta+b cos(t)|≤h, delta=(r²−1)/(4s), h=sqrt(3(4−s²))/4, including z=±1. To see the closed 2/3 arc, put X=r²,Y=s²,D=X−1,H=3Y(4−Y),W=(4−X)(4XY−(X+Y−1)²)/X. Then H+D²−W=2D G(X), G=Y+2−2(Y−1)²/X, nondecreasing. G(1)=Y(5−2Y), and H−G(1)²=4Y(3−Y)(Y−1)²≥0. Sign-splitting D gives W≤(sqrt(H)+|D|)². Also |D|+sqrt(W)/2<sqrt(H): for 1≤Y<3, H≥9 and sqrt(W)/2≤sqrt(4−X); the sum is <3 separately on X≤1 and X≥1, since 0<X<3. For s<1 divide by s and put Z=(X−1)/s=2rc−s. If Z≥0, Cauchy bounds the sum by sqrt(4+3X)−s. For s≤1/4 use X≤(1+s)²≤25/16; otherwise X<3 and (s+sqrt(12−3s²))²≥12+6s−2s²>13. If Z<0,c≥0, the sum is ≤s+sqrt(4−X)<3≤sqrt(12−3s²). If Z<0,c<0, X<1−s² and the sum is <s+sqrt(7−3s²), whose square is <12−3s² because s sqrt(7−3s²)<2 and s²<1. Hence b≤h+|delta| and b<2(h−|delta|), giving the cosine arc [−1,1/2] or [−1/2,1] according to the sign of delta, with a strict positive-measure extension. For b=0 every angle is feasible. At s=1,r→0, delta→−1/4,h=3/4,b→1, the feasible fraction tends to 2/3 by the exact interval formula. Three marginal sets on a common circle intersect since their complements have measure <1/3 each. This independently ACCEPTs the mathematical marginal theorem at the stated exact Director proof blob, including its infimum and degeneracies; the new simultaneous theorem is strictly stronger for adjacent bridges. No external novelty claim for this companion beyond the repository comparison.

## Status and next question

New author-level exact joint bridge theorem and improved quantitative cap coefficient. The unrestricted original Miranda asymptotic question is already verified; no additional original count. Independent review requested for the interval reduction, exact certificate, and triple-block gluing. A remaining stronger frontier is reachability through four or more consecutive pentagons, rather than repeating the marginal bound or the FCC mean calculation.
