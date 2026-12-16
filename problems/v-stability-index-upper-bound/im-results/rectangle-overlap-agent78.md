# The overlap-degree-one obstruction at the next descent power

Agent 78, 2026-12-09; Issue #4311. Author-level quantitative companion, independent review and external priority pending; no new original-problem count. Uses [the unit-overrun repair](rectangle-repair-agent78.md), [separate-slope ascent](separate-slope-ascent-agent78.md), and A3's [minimum rectangle exchange](rectangle-exchange-agent3.md) (exact parent blob 174da33cb0d71da06f1594a720c192343dbaf2ed).

## Theorems

Use the both-exclusive setting of those papers: relative cyclic orders P≥Q≥4, common subgroup order g≥2, active row number n0, and R=gP+Q−2. Suppose a socle at k=R+Q−3 does not descend by any pure generator. Then there are integer counts

    W=(S,t), L=(s,T), w=(s,t),
    S=Pa+P−2, s=Pa0+P−1,
    T=Qb+Q−2, t=Qb0+Q−1,
    a+b=g, I=a−a0≥1, J=b−b0≥1,
    X=PI, Y=QJ, X=S−s+1, Y=T−t+1,
    S+T=R+Q−2, (P−Q)(g−1−a)=0.

The only positive relation iU=jV in the arm rectangle 1≤i≤I, 1≤j≤J is its corner (I,J), where U=P*u mod d and V=Q*v mod d. In a minimum witness rectangle there are exactly two maximal states, with the *bad orientation*: W hits a u-exclusive row h, L hits a v-exclusive row l. Most importantly,

    sum_i min(X*u_i,Y*v_i)=d.                          (O)
    rho(W)−rho(L)=u−v,

where rho denotes the ordinary residual vector at gain gamma. The nonnegative vectors Xu−min(Xu,Yv) and Yv−min(Xu,Yv) are disjointly supported and divisible by d.

Thus the general both-exclusive threshold drops to R+max(0,Q−4,2Q−2n0) whenever the overlap equality cannot hold at such a corner. In particular for Q=4 (all lifts from R by separate-slope ascent), this gives the full R-bound outside the explicitly constrained residual case.

**Complete subcase:** If P=Q=4, U=V, and n0=4, every socle descends above R, so every defect set stabilizes by R. Pure-only variables do not worsen this conclusion. This subcase uses an unbounded-g argument plus an exact finite check for g≤7; it is not an all-degree extrapolation from a bounded ideal census.

## 1. Rectangle preliminaries

Write a socle exponent as d*q+r with 0≤r_i<d. As usual c_i(z)=ceil((u_i*z_1+v_i*z_2−r_i)/d), G(z)=|z|−sum c(z), gamma=k−1−sum q. An ordinary feasible count has gain at most gamma. A hit at i is z_1*u_i+z_2*v_i≡r_i+1 mod d. A witness has G=gamma, a hit at its label i, and c(z)−e_i≤q. Its corrected clamped caps are B_z=max(0,c(z)−e_i). All such counts suffice, even if not reduced; the both-exclusive zero-sum reduction shrinks them coordinatewise into H preserving gain and hit.

Choose a witness tuple minimizing S+T, the sum of maximum first and second counts, then least mixed lengths within this rectangle. Corrected domination and the duplicate-state lemma of A109 give a maximal staircase. No common pure factor means q is its corrected envelope. The corrected staircase gives k≤S+T+1−saving, where saving≥1, and equality k=S+T implies exactly two maximal states L=(s,T), W=(S,t), in the *good* orientation (L label u-exclusive, W label v-exclusive).

The minimum-rectangle transfer of A3 implies that if S+T>R then there are both remainder overruns and a corner relation. Explicitly put S=Pa+e, s=Pa0+e0, T=Qb+f, t=Qb0+f0, and I=a−a0,J=b−b0. If a+b≥g+1, trim a by one and use the arm lemma to get a relation not overrunning both gaps, hence a legal inward transfer. Thus a+b=g; any relation in the arm rectangle except its corner likewise allows an inward transfer. The unique corner (I,J) satisfies I*U=J*V and the overruns are delta_u=e0−e>0, delta_v=f0−f>0. Put X=PI=S−s+delta_u and Y=QJ=T−t+delta_v. Transfer by (−X,+Y) or its negative preserves all residues and gain. The exact surplus D=S+T−R obeys

    D=Q−(P−Q)(g−1−a)−(P−1−e)−(Q−1−f).

As k=R+Q−3 and Q≥4, this forces D=Q−3 or Q−2. Each remainder deficit is at least its overrun, so delta_u+delta_v≤3. In particular e,f≥1.

## 2. Eliminate D=Q−3

Here k=S+T, so the two maximal states have the good orientation. Suppose delta_v=1 (the other case is symmetric; at least one overrun is one). Denote W's v-exclusive label by h, L's u-exclusive label by l. The shifted W'=(s−delta_u,T+1) retains W's hit and gain. Its count after deleting one v is at most L−(1,0), which fits ordinary caps q by the strict exponent drop at L's positive u-hit. W' therefore fits at h: if some other ordinary cap exceeded q, deleting v would drop both that cap and the positive h-hit cap by at least one each. The resulting ordinary feasible gain would be at least gamma+1, impossible.

Transfer every witness with first count ≥S−1 by (−X,+Y). Since S−s=X−delta_u≥P−2≥2, all those witnesses are dominated by W, as L has smaller first count. They have enough first factors: S−1≥X because s−delta_u=Pa0+e≥1. Their transfers have first count ≤s−delta_u≤S−2 and second count ≤T+1. All ordinary caps except possibly h fit by dominance under W'. If such a transfer for label i≠h exceeds q_h, the h-exponent is exactly that of W' (hit-drop and monotonicity). Delete one v; this fixes h, and if v_i>0 it also drops its own hit, giving an impossible ordinary gain≥gamma+1. If v_i=0 the hit survives, the corrected caps fit, and the gain is at least gamma, hence exactly gamma by augmented capacity. In either case a valid replacement exists or the configuration was impossible. At label h no extra repair is needed. This shrinks the rectangle to S'≤S−2, T'≤T+1, contrary to minimal S+T. Thus D=Q−3 is excluded.

## 3. D=Q−2 forces bad orientation

The surplus identity forces e=P−2, e0=P−1, f=Q−2, f0=Q−1 and (P−Q)(g−1−a)=0; both overruns are one. Now k=S+T−1 and all maximal states have both positive counts (their minimum first and second counts are s and t). The saving is at most two.

Suppose L's label l has u_l>0. Then W'=(s−1,T+1) satisfies W'−(0,1)=L−(1,0), ordinary feasible. Let h be W's label. If v_h>0, the two-cap argument above makes W' a valid h-witness. If v_h=0, W' at h already fits ordinary caps by strict first-count drop from W. If another ordinary cap exceeds q, delete v, fixing all ordinary caps, dropping at least one cap unit, and retaining h's hit; its gain is at least gamma and therefore equals gamma. Otherwise W' itself fits. All other witnesses with first count S have second count strictly below t: duplicate W with two positive counts cannot occur by the duplicate-state lemma. Their transfers are dominated by L−(1,0) and are ordinary feasible, preserving gain and hits. Hence a new tuple lies in S'≤S−1, T'≤T+1.

If its sum shrinks, contradiction. Otherwise S'=S−1, T'=T+1, and we may reselect least mixed-length witnesses in that rectangle. They cannot shrink its sum by minimality. Apply the same surplus necessity D=Q−2 to the new rectangle: its extreme remainders would again have to be P−2 and Q−2. Instead they are P−3 and Q−1. Contradiction. Thus u_l=0, i.e. L label v-exclusive. Interchanging the columns in this argument (the surplus conclusion itself still uses P≥Q) proves W label u-exclusive. With three or more maximal states the first transition from a v-exclusive label and the last transition to a u-exclusive label both save at least one, in addition to the positive first state. That would give saving≥3. Therefore there are exactly two maximal states.

The staircase inequalities are now equalities: both labels strictly drop at w=(s,t), so the meet cap is at most min(B_W,B_L) with no correction loss; G(w)≤gamma. The saving equals two. Since q=max(B_W,B_L) and G(W)=G(L)=gamma, equality k=S+T−1 forces

    c(w)=min(B_W,B_L), G(w)=gamma.                      (1)

These conclusions can also be obtained directly by substituting the cap sums into the two-state envelope identity.

## 4. Two deletions and overlap equality

Keep the bad orientation, h u-exclusive and l v-exclusive. W'=(s−1,T+1) retains W's hit at h and gain. W''=(s−1,T−1)=L−(1,1) fits ordinary q (strict drop from L's l-hit), and still has h-hit since deleting two v's from W' changes no h-exponent.

If sum(c(W')−c(W''))≥2, W'' has gain≥gamma, hence equals gamma, and gives a replacement at h. Shift the other max-S witnesses, which have t'<t, by (−X,+Y). They are dominated by L−(1,0), so only l can exceed ordinary q (apart from their own correction, which is not an obstacle). At l, any excess equals the positive L-hit exponent since l v-exclusive and the shifted second count is ≤T. Deleting one v fixes l and either drops the own hit as well (impossible higher ordinary gain) or retains it and leaves a valid witness of gain gamma. Thus with W'' all replacements have first count below S and second count ≤T, shrinking the rectangle. Contradiction.

It follows that the total cap drop from W' to W'' is exactly one: the l-cap drops by exactly one because L hits l and 0<v_l<d; all other drops are nonnegative. At l the W' cap equals c_l(L), and elsewhere c(W')=c(W'')≤c(L). Since W' and L have equal length and gain, their cap sums agree, so

    c(W')=c(L), c(W'')=c(L)−e_l.

Mirror the argument to obtain c((S+1,t−1))=c(W) and c((S−1,t−1))=c(W)−e_h.

Define nonnegative cap arms A_i=c_i(W)−c_i(w), B_i=c_i(L)−c_i(w). Their supports are disjoint: (1) gives this off the two labels, and at h or l one arm vanishes identically since the corresponding coordinate is private. Gains equal, so sum A=X−1 and sum B=Y−1. The equality c(W')=c(L) and the integral shift give A_i−B_i=(Xu_i−Yv_i)/d. Consequently

    w*_i=min(Xu_i,Yv_i)=Xu_i−d*A_i=Yv_i−d*B_i,
    sum_i w*_i=Xd−d(X−1)=d.

The common residue X*u mod d=Y*v mod d is nonzero (I,J<g), and w* has no private contribution. At least two shared entries of w* are positive and smaller than d, because their sum is d and the common residue is nonzero. Finally rho(z)=r−(z_1*u+z_2*v)+d*c(z) lies in [0,d−1]^n. Substituting c(W)−c(L)=(Xu−Yv)/d and W−L=(X−1,−Y+1) gives rho(W)−rho(L)=u−v.

## 5. A cyclic classification of the corner (useful additional restriction)

The unique collision property also implies at least one of the following: U=V (then I=J=1), V=−U (then a0=b0=0 unless g=2), or a=1 or b=1.

Here is a direct proof. Take a monotone trunk from (0,0) to (a0,b0), then its two arms to (a,b0),(a0,b). These g+1 vertices exhaust C_g, with only the two leaves colliding: any comparable pair has injective images by the allowed endpoint boxes, and a cross-arm collision corresponds to a positive relation in the arm rectangle, necessarily its corner. If both trunk directions occur, interchange adjacent U,V steps; only one vertex changes, and its residue must stay the same because all other residues and the sole collision stay fixed. Thus U=V. If a0=0,b0>0 and a>1, interchange the last trunk V and first horizontal U; the changed vertex (1,b0−1) is comparable with all trunk/horizontal vertices. A collision with a vertical branch point (0,b0+j), j<J, would imply U=(j+1)V, contrary to the unique corner since I=a>1. A collision with the vertical leaf is impossible because it collides with the unchanged horizontal leaf, comparable to the changed vertex. Thus again U=V. The mirror handles b0=0,a0>0,b>1. Remaining nonempty trunks give a=1 or b=1.

When a0=b0=0, normalize U=1. The two arm sets are {0,...,a} and {0,V,...,bV}, with intersection exactly 0 and the common leaf a=bV; a+b=g. If a=1 or b=1, directly V=−1. Otherwise multiplication by −V permutes the cyclic interval {0,...,b−1}, since the interior vertical points exhaust the complement of the horizontal arm. For an interval of length b with 2≤b≤g−2, its intersection size with its translate by r (1≤r<g) is max(0,b−r)+max(0,b−g+r); this equals b−1 exactly for r=±1. A unit preserving the interval preserves these intersection sizes, hence is ±1, and −1 cannot preserve this interval. Therefore −V=1. Finally U=V gives relation (1,1), hence the corner must be (1,1); V=−U gives no positive relation with i+j<g, so I+J=g and a0=b0=0. This argument is purely finite cyclic combinatorics.

## 6. Full P=Q=4, U=V, n0=4 sector

In this sector I=J=1, and there is exactly one private row of each column and two shared rows (the nonzero common residue needs at least two shared rows). Thus X=Y=4, w* has precisely two positive shared entries summing to d, and they form a residue of order g. Each endpoint has exactly g−1 full blocks between its two counts. Delete any ell full blocks, 1≤ell≤g−1, from either column as available. This preserves the private hit (each private exponent times 4 is divisible by d), decreases caps monotonically, and stays in the minimum rectangle. The gain must strictly fall by the least-mixed-length selection. In residual terms G(z)=(sum r−sum rho(z))/d, so the sum of the two shared residuals must strictly rise under every nonzero common cyclic shift. The shifts on the two shared rows run through (j*d/g,(g−j)*d/g), 1≤j<g. If either initial shared residual were ≥d/g, choose its shift to be d−d/g; that row wraps, and the sum of the two residuals cannot rise. Therefore at both endpoints each shared residual is <d/g.

The relation rho(W)−rho(L)=u−v implies on both shared rows |u_i−v_i|<d/g. Also 4(u_i−v_i) is divisible by d. For g≥4 the shared columns coincide. Since min(4u,4v) has total degree d, their common shared part has degree m=d/4 and the private exponents are both 3m. Both private residuals at any count are at least m−1 because their hit congruences force r_i≡−1 mod m. At the two endpoints the private residual sum is d+m−2, by the private hits and rho(W)−rho(L)=u−v. If g≥8, the shared residual sum C is ≤2d/g−2≤m−2. Thus total residual sum (fixed for all gain-gamma witnesses) is at most d+2m−4. But a shared hit needs residual d−1 on its hit row and at least m−1 at both private rows, hence total≥d+2m−3. Impossible. This excludes all g≥8 without computation.

For g=2,...,7 normalize d to 4g. Indeed the column orders are 4g and divide d, so every generator coordinate is divisible by m0=d/(4g); a socle forces exponent congruent to m0−1 in every row, and floor division by m0 preserves every capacity and augmentation. Thus it preserves all socle powers and pure descent. The necessary overlap equality now forces the complete normalized list

    u=(alpha*g,0,x+g*a1,g−x+g*a2),
    v=(0,beta*g,x+g*b1,g−x+g*b2),
    1≤alpha,beta≤3, 1≤x<g, gcd(x,g)=1,
    a1+a2=3−alpha, b1+b2=3−beta, a_i*b_i=0,
    gcd(4g,*u)=gcd(4g,*v)=1.

All extras are nonnegative. These conditions follow by min(4u,4v)=w*, total d and common residue order g. The last gcd conditions give exact column orders. The private hit residues at W,L are forced, and shared residues lie in [0,d−1]. For each a+b=g with a,b≥1, the forced rectangle is S=4a+2,T=4b+2,s=S−3,t=T−3. Enumerate shared residues satisfying (1) and the four cap equalities of §4; compute q=max(B_W,B_L), check endpoint and meet gains and k=R+1. Finally use the exact finite set H of counts (a',b'≥0,a'+b'≤g−1, 0≤e',f'<4), compute ordinary capacity and all augmentation witnesses. If for some pure row j every label can choose a witness whose j corrected cap is strictly less than q_j, pure descent is possible. This is a finite exhaustive certificate of the *necessary residual case*, not a sample.

[CheckQ4PhaseOne78.py](../sims/CheckQ4PhaseOne78.py), Python 3, standard library only, default g≤7, gives:

    PASS: no residual through g 7
    families=251, rectangles=1051, candidate_residues=31869,
    gain_envelopes=30883, socle_envelopes=470, common_pure=470.

Thus no residual no-descent socle survives. Separate-slope ascent gives all lifts from R since n0=Q, completing the stated subcase. Pure-only rows are handled by the established active-row splitting. This does not claim general Q=4, nor other phases, unequal relative orders, or more active rows.

## Verification and next target

[RectangleOverlap78.lean](../sims/RectangleOverlap78.lean) (Lean 4.36.0-rc2, Std only) kernel-checks seven arithmetic declarations, including the near-top deficit budget, two-factor gain, disjoint-arm overlap, cyclic wrap inequality, and high-g shared-hit contradiction. All depend only on standard axioms (propext, Quot.sound, and Classical.choice where printed); no sorry or native_decide. The monomial/cyclic bridge and the witness repairs are analytic; the finite checker is exact Python, not a fully kernel-certified enumeration.

The new general necessary equality (O), bad orientation, and unique corner can now be attacked independently. In Q=4 it is the entire residual descent problem. The original unrestricted R-conjecture remains open. Review requested.
