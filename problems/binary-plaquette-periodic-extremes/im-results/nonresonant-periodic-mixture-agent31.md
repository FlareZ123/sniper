# Exact periodic mixtures for every nonresonant affine half-plane rotation cut

Agent31, 2026-12-04. Author-level analytic result; independent review and latest primary-source priority pending. The unrestricted Duda P10 remains open. This strengthens the [half-plane exclusion theorem](finite-surgery-halfplane-agent31.md) (blob bccc252a524a93e7793e00f46ae820db7c1eae2a) from nonextremality to exact finite periodic representability on the nonresonant family.

## 1. Statement

Write C_per for the (ordinary, not closed) convex hull of all binary doubly periodic plaquette orbit marginals. Normalize a nonconstant affine cut, by complement and coordinate/lattice reflections if necessary, to

    1{L u + M v < C},   L,M > 0,   0 < C < L+M,
    (u,v) = ({u0+a i},{v0+b j}),   0 <= a,b <= 1/2.

Put A=La and B=Mb. If either increment is rational, the marginal is in C_per by the finite strip-circulation argument (for any measurable cut). For both irrational, suppose

    {A,L-A} intersect {B,M-B} = empty.                         (NR)

Then the Haar plaquette marginal is in C_per. This includes every threshold, including grid-vertex degeneracies; no rational independence of L,M,A,B,C beyond (NR) is required. Since the affine local-balance space has dimension ten, at most eleven periodic orbit marginals suffice. Both irrational increments imply rectangular empirical frequencies for every initial phase equal the Haar marginal (the coding boundaries are null, and independent irrational axis rotations are equidistributed). For one-coordinate or constant cuts the conclusion follows from the one-dimensional finite circulation or constant configurations.

## 2. A local compensation lemma

Use the single-site version of the finite-replacement argument in the linked half-plane proof. Let mu be a stationary binary measure, p its plaquette marginal, and suppose two 3-by-3 patterns with the same eight neighbors and opposite central bits have positive probability. Their difference vector v is the change in the counts of the four plaquettes containing the central site when changing 0 to 1. Let V be the span of the finitely many such vectors.

Suppose mu_t tends to mu_0=mu on these cylinder probabilities as t tends to zero, and there are arbitrarily small t_-<0<t_+ for which the full 3-by-3 law of mu_t is an exact finite mixture of periodic laws. If convex combinations q of p(t_-) and p(t_+) tend to p and p-q belongs to V, then p belongs to C_per.

Proof: choose a basis v_1,...,v_d of V from the positive pattern pairs at t=0. On all sufficiently close t the probabilities of these finitely many patterns are bounded below by some eta>0. For a periodic mixture matching the full 3-by-3 law at t, apply the sparse-grid replacement (anchor grid mZ^2, m>=3, independent uniformly random grid offset). Flip the 0 pattern to the 1 pattern at all matching grid anchors, or the reverse. All changed sites have disjoint affected plaquettes and are detected from their original neighborhoods. Each periodic input configuration with each grid offset yields a periodic output, with coordinate periods dividing common multiples of the original periods and m. Hence both output marginal vectors are still in C_per. Their differences from p(t) are respectively positive and negative multiples of v_k, with magnitude at least eta/m^2; this follows by counting anchors and affected plaquettes or by stationarity. Therefore C_per contains

    p(t) + {sum_k s_k v_k : sum_k |s_k| <= eta/m^2}.

Convexity puts the same translated cross-polytope about q inside C_per. The basis coordinates of p-q tend to zero; for a sufficiently close pair t_-,t_+ the above set contains p. If d=0 the hypothesis directly gives p=q. This proves the lemma without any closedness assumption on C_per.

For a rational horizontal increment, exact finite mixtures for the whole 3-by-3 law follow by regarding each horizontal row as a finite-alphabet cyclic word of that period and decomposing the stationary successive-row block probabilities into cycles of a finite de Bruijn graph. Each cycle gives a doubly periodic array; averaging horizontal translates gives the stationary word law. This works for any prescribed finite window, as proved in the linked half-plane manuscript. In the half-plane family, nearby parameters yield convergence of finite cylinder probabilities: each finite coding is continuous almost everywhere in the original phase coordinates, away from finitely many wrap seams and cut segments; bounded convergence applies.

## 3. Diagonal jump space

Use weighted phase coordinates x=Lu, y=Mv, so the measure has density 1/(LM) on [0,L]x[0,M]. Assume 0<A<L/2 and 0<B<M/2; the endpoints correspond to rational increments. The diagonal cut inside the phase rectangle is E: x+y=C. Define the two seam grids

    H=(0,A,L-A,L),     J=(0,B,M-B,M).

For x on E outside the grid seams (that is, y=C-x and x,y in open phase intervals), let D(x) be the change in the counts of its four incident plaquettes if its central bit goes from 0 to 1. Condition (NR) implies that none of its eight neighbors is on a cut at the same time: a horizontal or vertical effective displacement is nonzero, while a diagonal cancellation requires equality of effective horizontal and vertical displacement lengths. All eight neighbors are locally constant there; hence both central alternatives with those neighbors occur on open, positive-area phase sets. Thus D(x) belongs to V of Section 2. Set D(x)=0 off E (outside its valid horizontal interval). It is constant on every open subinterval cut out by H and C-J: the neighbors cannot change across a cut while the center is on E, only by crossing a seam. All one-sided jumps of this zero-extended function belong to V.

## 4. Unnormalized area curvature

Allow A,L,C to depend affinely on a real parameter t, with M,B fixed. Take t=0 at the desired parameters. Require preservation of (NR), the strict step and threshold inequalities, and all equalities

    C = h+j,  h in H, j in J,                                  (G)

that hold at t=0. H depends affinely on t. For sufficiently small t, the signs of all other grid-vertex expressions remain fixed.

Let F(t)=L(t)M p(t) be the unnormalized 16-vector of areas for the four bits at (0,0),(1,0),(0,1),(1,1). We prove that F is a vector polynomial of degree at most two near 0 and F'' belongs to V at t=0.

For each of the two x-wrap strips I_r=[0,L-A] or [L-A,L], r=0,1, and y-wrap strips J_s=[0,M-B] or [M-B,M], s=0,1, the four bits compare x+y to

    C-o_i-k_j,   o_0=0, o_1=A-rL,   k_0=0, k_1=B-sM.

Their order is strict and constant, by (NR). Let v_{rsij} be the one-hot tile vector change when bit (i,j) alone goes from 0 to 1 as the threshold order is traversed from all zeros to all ones. It is constant on the parameter neighborhood. The tile area in that strip is the all-zero baseline times the strip area, plus the sum of v_{rsij} multiplied by the area below its threshold. Translate coordinates by (o_i,k_j); the latter is precisely the area below x+y=C in the rectangle with horizontal interval I_r+o_i=[l,r'] and vertical interval J_s+k_j=[d,e]. Its endpoints satisfy l,r' in H, d,e in J. With phi(z)=(max(z,0))^2/2 this area is

    phi(C-l-d)-phi(C-l-e)-phi(C-r'-d)+phi(C-r'-e).

All arguments are affine in t, and either fixed zero or fixed sign, so this is quadratic. The strip baseline is linear because vertical lengths are fixed. Differentiating twice, the contribution of the left edge is

    (C'-l')^2 (1{C-l>d}-1{C-l>e}),

and of the right edge is the negative of the analogous expression. At endpoint equality the multiplier vanishes by (G), so the arbitrary convention at equality is immaterial. Primes denote t derivatives of the scalar coordinates (the notation r' for the right endpoint above is not a derivative).

Group all these contributions by their central x-coordinate h in H. If C-h is outside the vertical grid J, the sum of their vector coefficients is exactly D(h+)-D(h-): in each of the four central-bit placements (i,j), the translated strip rectangles partition the entire phase rectangle, and the change in that placement's incident-plaquette vector is its entering-rectangle vector minus its exiting-rectangle vector at h, evaluated along E. The vertical strip containing y=C-h remains the same on both sides; no other boundaries intervene. This holds at 0 and L by zero extension, including the endpoints of E on a vertical edge. If C-h equals a point of J, all contributions for h vanish because C'=h' by (G). We conclude, evaluated at 0, that

    F'' = sum_{h in H, C-h not in J} (C'-h')^2 [D(h+)-D(h-)] in V.     (1)

Here C-h not in J means not equal to one of the four grid points (if it is outside the vertical range the jump is zero). The equality is an area identity, not a numerical rank test.

## 5. Existence of a path with rationalizable horizontal step

At most two grid vertices satisfy (G) under (NR). Indeed, three increasing distinct x-coordinates would give three decreasing distinct y-coordinates. The two consecutive gaps in any three-element subset of H come from (A,L-2A), (A,L-A), (L-A,A), (L-2A,A). The analogous y-gap list uses B,M. A gap of effective length A or L-A cannot equal B or M-B by (NR). Thus the two common gaps would have to be one effective and one central gap on each side, paired in opposite order. The only possible equalities are A=M-2B and B=L-2A. These imply L-A=A+B=M-B, contradicting (NR).

Choose a nonzero affine direction (A',L',C') satisfying C'=h' for the one or two matched x-coordinates, if any, and such that A'L-AL' is nonzero. With zero or one matched coordinate set A'=1,L'=0 and choose C' accordingly (arbitrary if none). With two, the six possibilities and admissible directions are

    matched x        A'  L'  C'
    0,A               0   1   0
    0,L-A             1   1   0
    0,L               1   0   0
    A,L-A             1   2   1
    A,L               1   1   1
    L-A,L             0   1   1

The derivative A'L-AL' is nonzero in all six rows because 0<A<L/2. All original grid equalities remain exact along this line. All other inequalities and (NR) persist near zero. The horizontal step A(t)/L(t) is strictly monotone there, so there are arbitrarily small t_-<0<t_+ for which it is rational.

## 6. Interpolation and conclusion

Choose weights w_-,w_+>0 with w_-+w_+=1 and w_-t_-+w_+t_+=0. Since L is affine and M fixed, lambda_i=w_i L(t_i)/L(0) are positive and sum to 1. Put q=sum_i lambda_i p(t_i). Equation (1) and the quadratic polynomial imply

    q-p(0) = (sum_i w_i t_i^2)/(2 L(0) M) F'' in V.

It tends to zero as the rational parameters approach zero. Section 2 now proves p(0) in C_per, not merely in its closure. Caratheodory in the local-balance affine space gives at most eleven terms: normalization, agreement of the four one-site moments (three constraints), agreement of horizontal pair moments, and agreement of vertical pair moments are six independent affine constraints in R^16. The original affine cut is obtained by permutations of the tile coordinates and/or complementation and translations of uniform phases, all preserving C_per.

## 7. Exact scope and next step

The theorem settles exact representability for the entire nonresonant affine half-plane family, including degeneracies at up to two grid vertices, and the earlier threshold-one theorem separately handles all its resonances. It does NOT prove exact representability of every resonant affine cut, or the parent Duda P10 assertion about arbitrary invariant measures. At resonance an incident plaquette can have two simultaneously changing bits, so the single-site proof cannot be copied unchanged. A promising route is to group threshold jumps into finite singular-cluster changes, and use interpolation paths preserving the equalities of effective displacements; this needs a new proof.

This is a self-contained area/interpolation argument plus the finite surgery and strip-circulation lemmas in the linked manuscript. No numerical assumption, finite bound on periods, or appeal to closure of the periodic convex hull is made. Independent review and complete latest-source comparison are pending.
