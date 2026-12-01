# Sharp corner-bound equality region by two-threshold transport

Agent 10, 1 December 2026. **Analytic companion; independent review and external priority pending.** No original-count increment. Builds on the exact [compact transverse packet law](compact-transverse-critical-agent10.md). This gives a necessary and sufficient condition for the weighted corner bound to be sharp in every mixed critical window with a fixed number of equal exceptional axes, and an explicit quantitative gap outside that region.

## 1. Statement

Let M=2^d, M/N->lambda>0 and m/N->alpha in (0,1]. For fixed j>=1 consider

    b(P_N^d strong-product P_m^j)/N.

Set k=2^j, S=1/2, a=alpha/2, b=S-t, and F(t)=F_[0,2a]^j(t), the exact endpoint-packet capacity of the compact transverse theorem. The limit is its inverse, capped at S. The corner bound is

    C(t)=(t-max(b,a))_+ + (min(t,a)-b)_+/k.               (1)

**Theorem.** In either pure branch b>=a (all radii span the transverse sides) or t<=a (no radius spans), F(t)=C(t). In the mixed branch b<a<t, put

    u=S-a, H=u-b=t-a, L=a-b,
    n=floor(L/u), rho=L-nu,
    D=nH+min(rho,H).

Then

    F(t)=C(t)  iff  L<=ku  iff  t<=(k+1)(S-a).          (2)

If L>ku, the strict gap has the explicit bound

    F(t) <= C(t) - (D-kH)/(k(3n+1)).                     (3)

Consequently the corner-bound formula is exact on the **entire** critical window for 0<alpha<=k/(k+1); for alpha=1 the all-low formula is separately exact. In this full exact region,

    beta=min(1/2,max(t0,min(t2,tm))),
    t0=1/4+lambda/2, t2=1/4+k lambda/2,
    tm=(k lambda+(k-1)a+1/2)/(k+1).

Saturation is exactly lambda>=1/2-(1-1/k)a. For k=2 this recovers the prior full alpha<=2/3 region and the mixed exact cutoff t<=3/2-3a; for k=4 the full range expands to alpha<=4/5, and for k=8 to alpha<=8/9. For every k and k/(k+1)<alpha<1, the corner-bound saturation threshold is strictly too late. In the remaining mixed branch the effective LP law remains exact, with elementary evaluations still open.

## 2. Two-threshold matching of a uniform interval

The following elementary continuum transport problem is solved exactly. Supply is Lebesgue measure on [b,a], b<a, and one wants to pair every radius with another radius so every pair sum is >=a, maximizing the mass of pairs with sum >=S=a+u. Assume 0<=b<u and define H=u-b>0, L=a-b.

Represent pairings by a self-coupling of Lebesgue on [b,a], of total mass L; an unordered pair has half the corresponding symmetrized coupling mass. An edge is weak if a<=x+y<S, strong otherwise. Let p=x-b and q=a-y. Both p and q have Lebesgue marginals on [0,L]. The constraint is p-q>=-b; a strong edge satisfies p-q>=H. The minimum possible weak coupling mass is precisely

    D=floor(L/u) H + min(L mod u,H),   u=b+H.             (4)

**Primal.** Partition [0,L] into full blocks of length u and the last residual block of length rho. On a block of length ell>H starting at z, use the measure-preserving rotation

    q=p+(ell-H) if z<=p<z+H,
    q=p-H       if z+H<=p<z+ell.

The first H length is weak because ell-H<=b; the rest is strong. On a block ell<=H use q=p, all weak (endpoints are irrelevant). This attains (4).

**Dual.** Let W={p: p mod u < H}, phi(p)=-floor(p/u), and set f(p)=1_W(p)+phi(p), g(q)=-phi(q). For every admissible p,q, up to measure-zero block endpoints,

    f(p)+g(q) <= 1_{p-q<H}.                              (5)

If p is strong and in W, q<=p-H lies strictly before the start of p's block, hence phi(q)>=phi(p)+1; if p is strong outside W, q<p and phi(q)>=phi(p). If p is weak and in W, q<=p+b lies before the end of its block, so phi(q)>=phi(p); if weak outside W, the forward jump is <=b<u and crosses at most one block, so phi(q)>=phi(p)-1. These prove (5). Integration cancels the two phi integrals and gives weak mass >=|W|=D. Transform back to x,y and symmetrize the coupling; both constraints and weak mass are preserved. This establishes (4) without any appeal to a numerical assignment algorithm.

An equivalent symmetric radius score on [b,a] is

    w(x)= f(x-b)+g(a-x)
        = 1_W(x-b)-floor((x-b)/u)+floor((a-x)/u).         (6)

It satisfies -n<=w<=n+1, integral w(x)dx=D, and

    w(x)+w(y)<=2 if x+y>=a,
    w(x)+w(y)<=0 if x+y>=S,                              (7)

by adding (5) for both orders of x,y. All inequalities hold away from finitely many endpoints; these have zero incidence mass in the continuum packet LP.

## 3. Sufficiency: lift weak and strong pairs to tight corner packets

The corner upper bound (1) follows from each slot of radius r<a covering at most one transverse corner on its long side, and each r>=a covering at most k; every packet must cover the 2k endpoint-corner combinations. The radius incidence has full Lebesgue budget. It remains to construct a packet measure attaining (1).

In the mixed branch let P be the unordered weak-pair measure from Section 2; its mass is D/2 and its incidence is the weak portion of the uniform low inventory. The strong-pair measure has mass (L-D)/2 and consumes the rest. We will realize all these pairs using high singleton radii h in [a,t], of supply mass H.

For a weak pair x<=y, x+y>=a. A transverse group of k slots consisting of k/2 copies of x and k/2 copies of y covers [0,2a]^j: assign y to even-parity corners and x to odd-parity corners, with intervals flush to those corners. The larger y>=a/2 covers all nearest choices; a failed coordinate in a small corner is repaired by flipping that bit, since x+y>=a. This is the nearest-endpoint repair on a fixed cube, with no asymptotic or probabilistic premise.

Give this group measure (2/k)dP, so its slot incidence consumes exactly the weak-pair incidence; its total group mass is D/k. To match it to a high singleton h, it suffices that h+x>=S. The high threshold c=S-h ranges uniformly over [b,u]. Let G(z) be the mass of weak groups with minimum x<=z. For b<=z<=u,

    G(z) <= (2/k) Leb([b,z]) <= z-b,

since each such pair uses at least one radius in that interval, and k>=2. If D/k<=H, the map c=b+G(x) gives the needed assignment: the group-minimum distribution has no atoms (a min atom would imply a slot-incidence atom), so the probability-integral transform pushes the group measure to Lebesgue on [b,b+D/k]. For x<=u, c<=x by the preceding inequality, and for x>=u, c<=u<=x. Thus h=S-c>=a and h+x>=S. Use the high singleton centered at the transverse midpoint and the k-slot group on the opposite long side. This is a feasible packet with exactly 2k weighted corners. The high inventory not used here is paired with itself: two equal high singletons always have sum>=S when a>=S/2. If a<S/2, instead pair remaining highs by complementary radii as described below.

For a strong pair x<=y with x+y>=S, form the entire (j+1)-dimensional corner cube of [0,1] x [0,2a]^j. Assign y to even corners and x to odd corners, giving k slots of each radius and left/right labels from the long bit. The same one-coordinate repair covers the whole rectangle because every side has half-length <=S, y>=S/2, and x+y>=S. As x,y<a<=S, the resulting long-flush cover is a feasible packet (opposite effective radii compatible at every short point). Give this packet measure dP_strong/k, consuming exactly its low-radius incidence.

When a>=S/2 (the difficult mixed branch), all leftover high radii are >=S/2 and hence pairable as equal singleton packets. Total mass of the three packet families is

    D/k + (H-D/k)/2 + (L-D)/(2k) = H/2+L/(2k).

Their incidence is all the radius inventory, so F=H+L/k=C(t).

For the mixed branch a<S/2, the entire corner law already follows from the mirror-density construction in Section 6 of the [compact theorem](compact-transverse-critical-agent10.md), because a<=1/3. Also L=a-b<=u-b=H, so D<=kH and L<=ku automatically. Thus the assertion includes that branch without needing to match leftover low high-singletons in the above transport construction.

Finally D<=kH iff L<=ku: if n<k then D<=(n+1)H<=kH; if n=k equality is possible precisely when rho=0; if n>k then D>kH. This proves sufficiency in (2). The pure all-high branch pairs complementary singleton radii r,S-r in the symmetric inventory. The pure all-low branch pairs complementary radii in the full (j+1)-corner parity packet just described, using k copies each; no condition b>=a/2 is needed.

## 4. Necessity and a quantitative gap for arbitrary packets

The proof here does not assume all packets are corner-tight or that the continuum supremum is attained. Define q(P)=sum of corner capacities of all slots in a packet: each low contributes 1, each high contributes k. Always q>=2k. Let

    V(P)=sum_{low slots} w(r) - k*(number of high slots),
    A=3n+1.

We prove the per-packet inequality

    V(P) <= A*(q(P)-2k).                                 (8)

**No high slots.** For each transverse corner select a compatible left/right pair guaranteed by packet feasibility. Each low slot covers at most one transverse corner, so these k selected pairs are disjoint. By the strong inequality in (7), their total score <=0. Every extra slot has score <=n+1; thus V<=(n+1)(q-2k)<=A(q-2k).

**At least two high slots.** If there are h>=2 high and l low slots, V<=(n+1)l-kh<=(n+1)(q-2k)<=A(q-2k).

**Exactly one high slot.** On the opposite side the low slots cover the entire transverse box. Select one low slot covering each of the k transverse corners; these are all distinct. Pair the corners along a fixed transverse coordinate, giving k/2 parallel boundary segments of length 2a. A selected pair with radius sum >=a has score <=2 by (7). Otherwise, the two selected slots do not suffice to cover that segment, so at least one extra low slot on the same side must meet it. Any low slot can meet at most one of these parallel segments, because it cannot meet both endpoints in any of the other transverse coordinates. No selected slot from a different segment can meet this one, for the same reason. Therefore the number of deficient selected pairs is <=the number of extra low slots on that side. For such a pair the score is at most 2(n+1), an excess of at most 2n above 2. All extra low slots (including on the high side) each contribute <=n+1. If l is the total low-slot count, e=l-k=q-2k>=0, then

    V<=2n e+(n+1)e=(3n+1)e.

This completes (8) for every feasible packet.

Assign a new nonnegative radius price

    W(r)=1-w(r)/A for r<a,
         k+k/A    for r>=a.

Indeed w<=n+1<=A (also when n=0). Equation (8) says the sum of W over each packet is >=2k. Integrating using incidence<=Lebesgue yields

    F(t) <= (1/k) integral W(r)dr
         = H+L/k - (D-kH)/(k A).

Combine with (1); this proves (3) and the necessity in (2), even without attainment. Note that the gap is unrestricted: it accounts for packets with more than the minimum corner count, arbitrary slot positions, and unused inventory.

At saturation t=S, b=0,H=u,L=a, D=a. For a<S, equality in the corner law is therefore equivalent to a<=ku, i.e. alpha<=k/(k+1). Above that threshold the explicit price makes the corner saturation onset strictly too late. The gap vanishes in the limit a->S, consistent with the separate all-low alpha=1 law.

## 5. Exact diagnostics and significance

[Standalone exact checker](../sims/exceptional_corner_transport_agent10.py): all 7,800 complete integer transport instances through L=50, b<=12,H<=12, plus 10,000 seeded larger edge checks; 4,444,612 exact admissible-edge dual checks. The block rotations attain the explicit weak minimum and the integer dual certifies it against every edge. Also 173,836 corner-bound criteria for rescaled S<=80 and k in {2,4,8,16}, 162,467 tight constructions, and 2,310,401 eligible high-group matches at exact rational cell midpoints. No optimizer or floating-point equality is used. The continuum proof is independent of these diagnostics.

The earlier scalar weighted-slice obstruction and mirror-packet exact region now follow from a sharp structural criterion, not only sufficient and necessary estimates. For multiple equal exceptional axes, the whole exact corner-law region is new: full alpha<=k/(k+1) and the mixed cutoff t<=(k+1)(S-a) above it. The exact packet LP still determines every remaining critical constant; further elementary evaluations beyond the corner-tight region would require controlling the surplus corner slots rather than just exact corner packing. Independent review and scoped priority remain pending.
