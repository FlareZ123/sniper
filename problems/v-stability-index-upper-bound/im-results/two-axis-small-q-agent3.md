# Two-axis forcing, five active rows, and the common-order-two Q=5,6 sectors

Agent 3, 2026-12-11, Issue #4311. Author-level quantitative companion; independent review and external priority pending; no new original-problem count.

## Statements

In the both-exclusive setting of two genuine degree-d mixed generators, P≥Q≥4, common subgroup order g≥2, R=gP+Q−2:

1. All defect sets stabilize by **R+Q−4** if either column has exactly one private row, in particular whenever the number n0 of active rows is at most five. No restriction on g, phase, or degree. This extends the g=2 singleton-private and four-row theorem of A71 (mixed-endpoint-agent71.md) to all common orders and both axes.
2. For g=2 and Q=5 or 6, all defect sets stabilize by **R+Q−4** for every P≥Q and arbitrary active dimension. Thus these small-Q sectors improve the previous all-defect thresholds R+Q−3 by one. The complete Q=4 theorem is already known from our [preceding manuscript](q4-mixed-axis-all-dimensions-agent3.md), exact blob 3e39baa97cdd32cb33885a143670a44cd35cfb59. We do not claim R itself for Q=5,6.
3. For every g=2, P≥Q≥4, an all-generator descent obstruction at k=R+Q−3 must have exactly two shared rows, both weights u_i,v_i strictly less than d/4, ordinary gain gamma=2, and precisely two units of residue wraps in each of the private columns. An exact finite necessary-profile filter for any fixed Q is given below; it excludes Q=5,6 without any bound on P, degree, or n0.

## 1. Symmetric axis forcing

Use [A78's top overlap theorem](rectangle-overlap-agent78.md), exact blob a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, §§1–5, and our preceding Q4 manuscript §§1–3. Retain its notation W=(S,tW), L=(sL,T), N=(sL,tW), endpoint hit labels h (u-private), j (v-private), relative common generators U,V, corner X=PI, Y=QJ, overlap vector w=min(Xu,Yv), sum w=d, 0≤w_i<d. All three W,L,N have gain gamma, the corrected envelope is q. All ordinary fitting counts have G≤gamma. The two-deletion inequalities are

    rho_i(W)+2v_i<d for i≠j,
    rho_i(L)+2u_i<d for i≠h.                         (1)

Suppose a socle at k=R+Q−3 has no generator descent. The preceding axis lemma forces an extra v-private row ell distinct from j, r_ell=d−1, 3v_ell≤d, with no positive-second-count witness. Its only possible zero-second-count witness in the rectangle is

    Z=(X−1,0),   G(Z)=gamma,
    rho_i(Z)+w_i<d for every row i.                 (2)

The latter excludes a shared hit at Z. The previous presentation took b=1 if P>Q or swapped equal orders to orient a one-block corner. To apply the lemma also in the opposite direction when P≠Q, include the missing one-block orientation a=1 in its phase table. In that orientation a0=0, b=g−1, b0=g−1−lambda, I=1,J=lambda, U=lambda V, with 1≤lambda<g. The data are

    S=2P−2, sL=P−1, tW=(g−lambda)Q−1, T=gQ−2,
    X=P, Y=lambda Q.
    D=P, E=(g−lambda)Q, D+X=S+2, E=tW+1.

The outward transfer (+D,+E) preserves all residues because U+(g−lambda)V=0. The comparison count Z'=(P−1,(g−lambda)Q) lies ordinarily under L with positive second count less than T and Z−Z' has common residue −(g−lambda)V=U=w. These are precisely the two identities and inequalities used by the axis proof. Inward transfer, endpoint counts X−2,X−1, and all cap repairs are unchanged. Hence the lemma is symmetric without needing to reapply any top-power theorem with incorrectly ordered P,Q.

There is therefore also an extra u-private row p distinct from h, r_p=d−1, 3u_p≤d, with no positive-first-count witness; its unique zero-first-count witness in the rectangle is

    H=(0,Y−1),   G(H)=gamma,
    rho_i(H)+w_i<d for every row i.                 (3)

For either axis, every fitting ordinary gain-gamma count on that axis inside the rectangle is a witness for its extra private label. Thus it must be Z or H, respectively. Since there are at least two shared rows, no-generator descent at the top power requires at least six active rows, with at least two private rows for each column.

There are two further useful identities for every phase, not just order two. In the residue group of mixed exponents,

    F(Z)−F(L) ≡ 2v,
    F(H)−F(W) ≡ 2u.                               (4)

For the first identity expand Z−L. When b=1, with V=lambda U, the block difference is (2lambda−g)U−2V=0. When U=V, it is (1−a)U−(b+1)V=−gU=0. When V=−U and a0=b0=0, it is (a−1)U−(b+1)V=gU=0. When a=1, it is −gV=0. In each case the low remainder difference is 2v; the other identity follows by swapping. Consequently rho(L) is rho(Z)+2v modulo d, rho(W) is rho(H)+2u modulo d. Since both shifts have total weight 2d and endpoints have the same gain, the sum of the floor-wrap counts is exactly two in each direction (counting multiplicities when a coordinate shift exceeds d). This also bounds the number of extra carry rows, e.g. at most two v-private rows with r_i=d−1.

## 2. Order two: uniform small weights and exact gain

Now g=2. Necessarily a=b=I=J=1, a0=b0=0, S=2P−2, T=2Q−2, sL=P−1, tW=Q−1. The nonzero age-one shift w has exactly two entries d/2, since its order is two, its sum d and its nonzero entries all positive. Its support is exactly the shared support by the overlap equality. On each shared row both P*u_i/d and Q*v_i/d are positive half-integers, and their minimum is 1/2.

All four residual vectors at W,L,Z,H are strictly below d/2 on these two shared rows. For Z,H this is (2)–(3). At W, delete P copies of u, preserving the h-hit, decreasing caps and preserving the rectangle. Since the selected W is a shortest witness for h inside the minimum rectangle, its gain must strictly fall; the half-grid shift of its two shared residues therefore has no wrap. At L the same argument deletes Q copies of v.

We show rho_i(L)=rho_i(Z)+2v_i with no wrap for either shared row. By (1), 2v_i<d. If it wraps, rho_i(Z)<d/2 forces v_i>d/4 and rho_i(L)<2v_i−d/2. Also rho_i(W)=rho_i(L)+u_i−v_i≥0, so u_i+v_i>d/2. But v_i>d/4 and Q≥4 imply Qv_i>d/2, and min(Pu_i,Qv_i)=d/2 forces u_i=d/(2P). Since Qv_i/d is a half-integer and v_i<d/2, we have v_i≤(Q−1)d/(2Q). As P≥Q this gives u_i+v_i≤d/2, contradiction.

The nonwrapped equality and rho_i(L)<d/2 now imply v_i<d/4. The mirror inequality rho_i(L)+2u_i<d, together with rho_i(L)≥2v_i, yields u_i+v_i<d/2. A wrap in H→W would force u_i+v_i>d/2 by the mirror of the preceding wrap argument (no order estimate is needed), so it too is nonwrapped, and u_i<d/4.

Let A_i=P*u_i/d−1/2 and B_i=Q*v_i/d−1/2 be the nonnegative integer shared extras. On a shared row,

    r_i = d/2+rho_i(Z)−u_i = d/2+rho_i(H)−v_i,
    c_i(Z)=A_i, c_i(H)=B_i.

Indeed the first expression lies in [0,d), using rho(Z)<d/2 and u<d/4; the mirror does likewise. Here N=Z+H. Its exponent difference from r is

    F_i(N)−r_i=(A_i+B_i)d + d/2−v_i−rho_i(Z).

The last offset lies strictly in (0,d), since rho_i(Z)+2v_i=rho_i(L)<d/2. Thus c_i(N)=A_i+B_i+1. On every private row c_i(N)=c_i(Z)+c_i(H), since one mixed column vanishes. Summing gives G(N)=G(Z)+G(H)−2. All three gains equal gamma, so **gamma=2**. The private-only wrap count in (4) is exactly two because neither shared row wraps.

## 3. Finite necessary profiles for fixed Q, uniform in P and d

Write m=d/Q, an integer since gQ divides d. The two shared v weights are a*m/2,b*m/2 for positive odd integers a,b with a≤b and 2b<Q by §2. Their mass in private units is (a+b)/2. Each v-private row has weight w*m with positive integer w and residue r=(z+1)m−1, 0≤z<Q, because every row has a hit somewhere and its mixed exponent is a multiple of m. The hit-existence condition is gcd(w,Q)|(z+1). All cap arithmetic on such a row is EXACTLY represented by the integers

    R(t;w,z) = (z−tw) mod Q,
    C(t;w,z) = ceil((tw−z)/Q).

The displayed formulas hold for m>1 as well: the physical residual is (R+1)m−1; the normalized cap equals ceil((tmw−(z+1)m+1)/(Qm))=ceil((tw−z)/Q) by the integer remainder. For a profile, distinguish j first and ell second. At j take arbitrary positive w_j, z_j=(−2w_j−1) mod Q. At ell take w_ell≥1, 3w_ell≤Q, z_ell=Q−1. All other private pairs are from the finite list

    1≤w, 2w<Q, 0≤z<Q, gcd(w,Q)|(z+1),
    (z+w) mod Q + 2w < Q.

The latter follows from (1) at tW=Q−1, with exact integer rounding. The private weights sum to Q−(a+b)/2, and by §2 the exact wrap budget is

    sum_private floor((z+2w)/Q)=2.                  (5)

Enumerate every multiset of the remaining pairs of the required positive total mass. Its length is at most Q, so finite regardless of actual dimension. Denote the list of private rows by p and its total cap at t by C_p(t).

**Axis filter.** At H=(0,Q−1), the sum of shared caps is (a−1)/2+(b−1)/2. Thus

    gamma = Q−1−C_p(Q−1)−(a−1)/2−(b−1)/2 = 2.

Every (0,t) with 0≤t<T=2Q−2 fits ordinarily under L (strict second-coordinate decrease), hits the extra u-private label p from §1, and must have G<gamma unless t=Q−1. For a shared row of weight a*m/2, its cap at t is bounded above by

    (a−1)/2 + ceil((t−(Q−1))*a/(2Q)),

using the nonnegative residual at H. Therefore if the lower gain bound obtained by subtracting both shared cap upper bounds and C_p(t) from t is ≥gamma for any t≠Q−1, discard the profile.

**Shared-hit filter.** Each selected shared-label witness fits ordinarily: it is dominated by W with first count <S or by L with second count <T. Its second count t cannot be zero by the axis lemma for ell and the no-shared-hit property of Z. Thus 1≤t≤2Q−3. For the shared label of weight a*m/2 (other weight b*m/2), deleting l copies of v (1≤l≤t) reduces the sum of ordinary caps by at least

    D_l = ceil(l*a/(2Q)) + floor(l*b/(2Q))
          + sum_(w,z in p) floor((R(t;w,z)+l*w)/Q).

The first term is exact at the hit row, the second is a valid lower bound for the other shared row, the private terms are exact. All resulting counts fit ordinarily. Discard t if D_l>l; if D_l=l, the new gain is gamma by ordinary capacity, so also discard if t−l hits j, or if t−l>0 hits ell. If D_t=t, then at t−t=0 the gain is gamma and ell is hit, forcing the original first count to be exactly X−1. Mark such a t as forced. A destination j-hit always shrinks the rectangle because t<T; an ell-hit at positive t contradicts absence of positive-second-count witnesses.

Adding l copies of v to the shared witness keeps ordinary fitting whenever t+l≤Q−1 for t<Q (comparison with W), or t+l≤2Q−3 for t≥Q (comparison with L). The cap increase is at most

    E_l = floor(l*a/(2Q)) + ceil(l*b/(2Q))
          + sum_(w,z in p) ceil((l*w−R(t;w,z))/Q).

At the own hit the first term is exact. If E_l≤l, the destination ordinary gain must be gamma, so discard t whenever that destination hits j or ell. This proves the filter without assumptions on unknown shared residuals or first counts.

Run these filters for each of the two shared labels, exchanging a,b. If one has no allowed t, the profile is impossible. If every allowed t for both labels is forced and the exact t is the same, then both shared hits must occur at that same count (X−1,t). Deleting one v drops two hit caps, contradicting ordinary capacity. Thus that profile is also impossible.

## 4. Small-Q certificate and conclusions

[AxisBothSmallQ3.lean](../sims/AxisBothSmallQ3.lean), exact blob dfc9176f70f46364b257969773dc12460e8268db, defines the above finite enumeration and filters directly in Lean Int arithmetic. The recursion rowLists chooses nondecreasing option indices (so every multiset occurs), decreasing the positive remaining weight; depth Q is sufficient. There are exactly five profiles at Q=5 and twenty-three at Q=6, before the axis and shared-hit filters. Lean checks the counts and zero survivors with **kernel decide**, not native_decide, with no nonstandard axioms or sorry. Independent Python diagnostic agrees. This is a finite exhaustive certificate for a symbolic necessary condition, not a census of ideals in bounded degree or bounded P. The monomial bridge and enumeration-completeness reasoning above remain analytic. The Lean file includes five audited general scalar lemmas, plus the four finite theorems (and an auxiliary algebraic identity); all nine printed axiom reports are standard-only.

For the cases in statements 1 and 2 the assumed no-generator descent is impossible. Higher k already have pure descent by A78. By [A6's clipped blocker theorem](clipped-blocker-agent6.md), exact blob 359538a7ca18e5db4f28e782fac9b2b90ce6319f, pure lifts hold from R+max(0,Q−4n0+5)≤R+Q−4, since both-exclusive g≥2 implies n0≥4. Descent and ascent preserve defects. Pure-only variables split as shifted prefix unions by the established active-row argument. This proves the claimed all-defect threshold.

The common-order-two Q≥7 filter has survivors (necessary profiles, not claimed actual obstructions), and the top-power theorem alone does not address the lower descent powers. The all-dimensional endpoint cannot be universally eliminated, by A71's unbounded counterfamily to generator descent at large Q. New structural restrictions and fixed-Q finite exclusions are author-level, with independent review and scoped priority pending. No new original-problem count.
