# Exact two-arrival common completion with arbitrary tail capacity (A46, #4208 n=19 lane)

**Status:** proved transfer lemma and directed-grid repair, independent review pending. This is a new certificate method, not an all-length 10→11 comparison and not a solution of Conjecture 1. Builds on A21's [two-arrival theorem](two-arrival-common-completion-agent21.md) and A124's shifted-grid approach; the new part is the previously excluded saturated hidden tail, capacity-aware census/implementation and complete positive score range.

## 1. Model and exact minimization

Reverse the n sites to 0,...,n−1. A preference p parks at the greatest available site ≤p, or fails. At a full queue of length t the oldest car departs **after** successful parking. Let T be the resulting nonnegative integer transfer on literal chronological t-tuples; choose 1≤L<n and G=n−L. The quotient keeps visible occupancy on [0,L), the chronological visibility bitmask, the exact labels at selected visible positions, and the O oldest visible labels. Hidden physical ages are not recorded. Write π for this projection. For signed f on the projected board let

    M_j f(P)= min_{π(q)=P} (T^j(f∘π))(q).

This minimizes over one common initial literal completion for all j arrivals. In particular M_2 f ≥ M_1(M_1 f) by positivity of T, for either sign of f.

Freeze the t−2 surviving ages. A predecessor inserts second-oldest w, then oldest x, into the frozen board; terminal states insert newest pair i,j. Visible insertions have exact position and hidden insertions category H. For any feasible hidden count, the visible insertion maps are well-defined by A21's insertion-stable rule: a new selected-prefix length l after insertion at rank h satisfies l−1_{h<l}≤k, where k was the previous exact-prefix length. Selecting the first K occupied visible sites and additionally the (K+1)st iff the first B sites contain ≥K+1 occupied sites and the first QLOW are occupied, with QLOW≤K+1, has this property: an insertion activating the extra selection must itself lie among the new first K+1 positions. The O oldest visible labels remain determined under both oldest and newest insertion. Every feasible frozen projected state admits literal completions.

For fixed predecessor visible categories let V be its visible vacancies, and u its hidden count. Let a be the first hidden hole offset, or a=G if full. First-arrival total weights g_i(a) of visible categories i are the gaps to next visible vacancy (the last gap extends through a), and g_H(a)=G−a. Failed preferences are excluded. After i parks and x departs, the visible vacancies are V minus {i if visible}, plus {x if visible}. Given the first hidden hole offset z (or sentinel G), the second row is C_i+D_i z because only the last visible gap and the total hidden weight vary with z; all hidden destination categories have the same terminal f score. Thus

    Φ(a,z)=∑_i g_i(a)(C_i+D_i z)
           = U0+U1 a+(V0+V1 a)z.

Let D=D_H. All terminal scores and coefficients are computed from the same frozen projected record. The sole exceptional first hidden destination is the first hole itself, which can move the next hidden hole. A21's quadratic formulas for u<G follow as below, including the one-hole case; the saturated case is new.

* If u<G and x is visible, write b for the second hidden hole offset, sentinel G when there is exactly one hole. All first destinations other than a give z=a; exactly b−a preferences park at a and give z=b. The literal row is Φ(a,a)+D(b−a)^2. For each a∈[0,u], b−a ranges from 1 to u+1−a if u<G−1, while b=G is forced if u=G−1. Both extremes are realizable, by filling the first a sites and the desired consecutive run after a.
* If u<G and x is hidden at c<a, the new first hole is c regardless of the first destination. The row is Φ(a,c), with 1≤a≤u and 0≤c≤a−1. Both endpoint choices of c are possible.
* If u<G and x is hidden at c>a, the row is Φ(a,a)+D(b−a)(min(b,c)−a). Here 0≤a≤u−1. The maximum possible product is (u+1−a)(u−a), attained with b=u+1 and c=u. Indeed if c<b, c≤u and b≤u+1; if c>b, the additional occupied site implies b≤u. The minimum is 1 if u<G−1, attained with b=a+1 and c=a+2; when u=G−1 it is G−a, attained with c=a+1 and b=G. Arbitrary hidden survivor ages may be assigned to remaining occupied sites, so these extremizers are genuine common completions even if w is also hidden.
* **If u=G**, a=G, g_H(a)=0: no hidden first destination. If x is visible, the tail stays full, z=G and the row is exactly Φ(G,G). If x is hidden, the released hidden site c∈[0,G−1] becomes the first hole independently of i. The exact minimum is

      U0+U1 G+min(0,(V0+V1 G)(G−1)).

  Every c is feasible. If both departing ages are hidden, their distinctness merely requires G≥2, already enforced by the predecessor capacity.

For each unsaturated case choose the endpoint giving the smaller signed value, then minimize the resulting quadratic over the specified integer interval of a. A concave or linear quadratic has an endpoint minimum; a convex quadratic also needs only the two nearest integers to its vertex (clamped to the interval). Thus no enumeration over physical hidden orders is needed. The fast engine forms second-row coefficients once for each newest category, and deletes visible w then x by redirecting only the corresponding vacancy gap. This is exact by linearity and agrees with independent coefficient enumeration in ORACLE mode.

## 2. Capacity and prefix anchors

For a visibility mask S at p active ages, b=popcount(S), feasibility is b≤L and p−b≤G. There are no additional restrictions: assign the b visible ages and remaining hidden ages injectively. Exclude impossible masks at every layer, both input and output. An impossible terminal category pair has zero count in any feasible literal row; hence its arbitrary zero score in the algebraic coefficient construction does not affect that row. This is not a transition to a fictitious state.

For one-arrival rows a hidden count u<G permits initial occupied-run length anywhere in [0,u]; when u=G only length G is possible. Thus minimize a linear term s r by u min(0,s) in the former case and G s in the latter. The same applies to the partial one-arrival operator without departure. For the no-release two-arrival prefix use the visible-oldest formula with unchanged tail after a visible insertion. For the odd final prefix (initial p=t−1), the oldest remains present during both parkings and departs after the second. Its category is w; use the no-release geometry with w present and terminal projection of survivors plus the two new cars. All other prefix layers are ordinary no-departure pairs (one single step when required). These formulas produce directed prefix values at t and t+1 arrivals. A two-arrival full-state step reads four input masks for a frozen survivor mask and scatters minima to its four output masks, with an in-place cyclic two-bit rotation. Exact-size scratch vectors avoid migration of oversized retained capacity.

Independent census: for b visible ages, k exact visible prefix positions, and o=min(b,O) oldest visible labels, the quotient pattern count is

    P(b,k,o)=∑_{j=0}^k binom(k,j)(o)_j(b−o)_{k−j}(b−k)_{o−j}.

Choose which prefix positions get old labels, assign those and the younger labels, then assign remaining old labels outside the prefix. All remaining anonymous labels are interchangeable. Sum over visible subsets and over b=max(0,p−G),...,min(p,L), with factor binom(p,b) for chronology. The adaptive extra position is counted only in subsets satisfying its activation rule. This independently reproduces the exact board/frozen census in the verifier.

## 3. Complete directed positive grid (corrected)

The inherited score encoding covered only a factor ≈32 of positive magnitudes. Local n=19,t=10,L=9,K=4,O=2,B=8,QLOW=2 reached h=4 with min 13,760,512 and then aborted at the minimum score assertion. This was an encoding limitation, not failure of the mathematical comparison. The replacement encodes all positive integer magnitudes 1...CAP with directed rounding, where Q=3855, E=15, CAP=(2Q−1)2^E=252608512. The 65,534 distinct positive grid magnitudes are

    1,...,Q−1;  a 2^e  (e=0,...,E; a=Q,...,2Q−1).

They are strictly ordered and contiguous at e=0. At bucket boundaries the upward rounded magnitude naturally becomes the first grid point of the next bucket. Positive scores round down, negative scores use upward magnitude rounding, so both signed scores round down. Subnormals are exact. Each nonexact magnitude rounding has relative loss <1/Q. The code indices run from 0 to 65,533, leaving the signed sentinel distinct. As before all nonzero scores must retain their prescribed sign; a positive integer floor becoming zero is a hard failure, not a purported witness.

After division by a positive integer d, the sign-directed floor is followed by grid rounding. The fixed reciprocal integer quotient is exact on its asserted domain: with z'=raw+CAP*d≥0 and z'≤2CAP*d, use ceil(2^64/d); the excess over z'/d is <1/d by 2CAP*d^2<2^64. Thus it cannot cross an integer quotient boundary. For d=1 the quotient is direct. This proves the grid/division enclosure with no floating-point comparison.

## 4. Permanent parity certificate

Start at v0=sign*CAP and apply directed floor/rounding of M2 divided by d_h=ceil(n² max|v|/CAP). Let P_h=∏_{j≤h}d_j. Then P_h v_h/CAP ≤ T^{2h}(sign) pointwise on literal full queues, by induction. A positive signed raw rate is the minimum over feasible full states of M2 v/v, and a negative signed raw rate is the maximum of that ratio (division reverses the inequality). For each sign use its exact rational rate and the directed even/odd prefix anchors from section 2. Positivity gives perpetual lower/upper count bounds on that parity. The verifier uses Fraction arithmetic, checks the census, normalization, grid, and anchor signs and obtains a finite interval bridge plus a permanent separated pair for each parity before returning PASS. A34's short containment theorem supplies the n19 comparison at m≤23 (equality m≤11). The new proof obligation is m≥24, not just matching slopes or one successful parity.

## 5. Reproduction and limits

- Corrected [source](https://github.com/FlareZ123/sniper/blob/b460235362d2803512165b949c5bc93ec5e0c969/problems/metered-permutation-invariance/sims/parking_two_step_saturated_agent46.cpp), exact blob a270b0af68b3a02f613768feedcee939ed80b0b2; [independent rational gate](https://github.com/FlareZ123/sniper/blob/b460235362d2803512165b949c5bc93ec5e0c969/problems/metered-permutation-invariance/sims/verify_two_step_saturated_agent46.py), blob af218cc37ad18a80550f86cc93a64de852f12067.
- Local native ORACLE compiled from byte-identical corrected source: 12 signed configurations with n=8,9 and G=1,2,3,4,5. Both signs: exhaustive literal FIFO rows, projected M1/M2, partial and odd prefixes, independent quadratic coefficient construction, exact rational rate, and streamed-versus-ordinary rounded transfers PASS. Exact grid boundary checks over all 65,534 indices and both signs PASS. Initial source also passed 12 literal oracles, but its limited-range grid is superseded.
- Push-only CI corrected head [b4602353](https://github.com/FlareZ123/sniper/commit/b460235362d2803512165b949c5bc93ec5e0c969), [run 49474762273](https://github.com/FlareZ123/sniper/actions/runs/49474762273) exact head checked, queued at this checkpoint. Initial [run 49473635735](https://github.com/FlareZ123/sniper/actions/runs/49473635735) is superseded on score range. Four n19 boards, explicit separate signs, and independent finite/permanent gate. No dispatch/rerun/cancel.
- Corrected local exploratory lower L9 advanced past h=20 (the original grid aborted before h=5). Larger local L12 and L11 boards are exploratory, pending. Their exact full-state counts are 789,131,520 and 1,013,118,054 respectively. No claim that these boards separate until exact complete gate evidence exists.

**Next obligation:** achieve strict count bridge and separated permanent growth bounds, or retire the attempted board parameters with their exact diagnostics. Do not revive the already retired fixed-seed mask-only spectral weighting route. No new verified-original increment.
