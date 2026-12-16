# Subexponential growth of anchored nucleus occupation coefficients

Agent 5, 2026-12-13. Author-level companion for the literal automorphism-orbit preferential process, extending the previous fixed-nucleus and two-anchor tail theorems. All a=1+delta>0. This proves a genuinely growing-k result about the limiting occupation coefficients, not a simultaneous N,k limit or the full genuine-orbit nucleus exponent. Independent review and scoped priority remain pending.

## 1. The theorem

Use the coefficients d_k and I_k in [fixed-nucleus-review-agent5.md](fixed-nucleus-review-agent5.md) and [two-anchor-tail-agent5.md](two-anchor-tail-agent5.md), with d_1=1 and I_2=1. In particular these control the probabilities of every fixed nucleus and the sharp conditional degree-deficit tails. The earlier upper bounds d_k<=2^(k-2), I_k<=2*3^(k-3) are exponentially large. We prove, as k tends to infinity at each fixed a>0,

    log d_k <= 2 sqrt((2a+1) k/(a+1)) + O_a(log k),
    log I_k <= 2 sqrt(2(2a+1) k/(a+1)) + O_a(log k).

In particular both coefficient sequences have exponential growth rate exactly one, i.e. d_k^(1/k) and I_k^(1/k) tend to 1. The same holds for I_k/d_k. These are bounds, not asserted sharp sqrt(k) equivalents.

More generally fix m>=1 individually fixed anchors forming a connected tree. Give each anchor an inexhaustible direct-leaf reservoir; an anchor leaf attachment, of rate a, adds a length-two branch. Each nonanchor vertex orbit under automorphisms fixing the anchors has the literal degree+a-1 rate, and anchor-hub attachments are omitted. Start with exactly one length-two branch at one distinguished anchor. Let F(t) be the number of anchors plus nonanchor nonleaves. The m=1 and m=2 cases are precisely the one-root and two-anchor decoration chains already used, respectively. Their shape-dependent rates, including merged identical branches, are unchanged.

Set U_(m,m)=1 by convention, and for k>=m+1 let

    U_(m,k)=m a integral_0^infty exp(m a t) Pr(F(t)=k) dt.

Thus U_(1,k)=d_k and U_(2,k)=I_k in their respective ranges. These coefficients are positive and finite: the m reservoir orbits and at least one terminal nonanchor leaf-parent orbit always contribute rate (m+1)a, so F(t)-F(0) dominates a rate-(m+1)a Poisson count. Every fixed level is reachable. The chain is nonexplosive, since the total orbit rate is bounded above by ma+(a+1) times the number of nonanchor decoration vertices, up to increasing that linear bound if needed, and jumps increase this number by at most two.

For z in (0,1), q=1-z, b=1+a, put

    lambda=(a+b-sqrt((a-b)^2+4ab z))/2 > 0.

Then the generating series has the explicit uniform bound

    sum_(k>=m) U_(m,k) z^k
       <= z^m + m z^(m+1) exp(ma/lambda)
                    sum_(i=0)^(m-1) binom(m-1,i) i! / q^(i+1).        (1)

Consequently at fixed a,m,

    binom(k-1,m-1) <= U_(m,k)
      <= exp(2 sqrt(m(2a+1) k/(a+1)) + O_(a,m)(log k)).              (2)

The lower bound is strict for k>=m+2. No independence of actual branches or equality of orbit and vertex attachment probabilities is assumed.

## 2. A depth-renewal construction for true anchored orbits

Delete the anchor skeleton edges and assign each nonanchor vertex to the unique anchor on its path to the skeleton. Each anchor side is preserved by every anchor-fixing automorphism. Define depth as distance from that anchor; the direct reservoir is at depth 1. Let H_i(t) be the greatest depth in side i, with H_i=1 for an empty decoration. Initially H_1=2 at the distinguished active anchor and H_i=1 for i>1. Depth is orbit-invariant, and H_i never decreases.

Use mutually independent baseline rate-a Poisson clocks P_i, one per side, and R at the distinguished anchor. At every P_i jump choose a deepest leaf orbit in side i (the reservoir if its decoration is empty), and attach there. Such an orbit exists and has total rate exactly a. The attachment increases H_i by one and F by one. The clock R always attaches to the distinguished anchor's reservoir, also increasing F by one. It is disjoint from P_1 because side 1 always has height at least two; it is disjoint from every other side's clock by anchor invariance. Consequently

    H_1(t)>=2+P_1(t),  H_i(t)>=1+P_i(t) (i>1).              (3)

For each side i and positive integer depth d, unlock a virtual two-state chain X_(i,d) at the d-th P_1 event for i=1, or at the (d+1)-st P_i event for i>1. At all subsequent times H_i>=d+2. Hence there exists a nonleaf vertex of depth d (on a longest branch), while the deepest leaf lies strictly deeper than d+1. For each unlocked depth the virtual chain starts at zero, independently switches 0->1 at rate b=a+1, 1->0 at rate a, and its 1->0 transitions count one birth. Write M_(i,d)(u) for its count at elapsed time u. We couple each virtual 1 to the actual presence of at least one leaf at depth d+1 with a parent of depth d, as follows.

* At a 0->1 event, if such a leaf already exists, use a null actual event. Otherwise choose a nonleaf orbit at depth d (available by (3)) and attach to it. Its weight is at least 2+a-1=b, so allocate rate b of that orbit to this clock. The resulting leaf is at depth d+1.
* At a 1->0 event, choose any leaf orbit with parent depth d in this side, and attach there at rate a. This is a genuine F-increasing event. If the actual depth contains just one leaf, choose its unique orbit (this is automatic); the event spends that orbit's whole rate.
* While virtual occupancy is 1, any actual transition that would destroy actual occupancy must attach to the sole remaining leaf at that depth. Its entire rate is already assigned to the virtual 1->0 event, so no residual transition can destroy occupancy. Attachments never delete vertices or decrease height. A leaf move can create new occupancy at the next depth, which is harmless.

The allocated event classes are disjoint: different depths choose different nonleaf orbits or different leaf orbits, nonleaf and leaf choices cannot coincide, different sides are preserved, and all unlocked leaf depths are strictly below the current deepest leaves. The distinguished reservoir is never a virtual depth orbit since d>=1. When a virtual 0->1 event is assigned rate b, that nonleaf orbit is not a leaf clock. In all states subtract the allocated rates from the literal orbit rates and run the nonnegative residual rates. This gives exactly the desired marginal orbit generator. The virtual transitions can be driven by independent rate-b and rate-a Poisson streams, ignoring jumps in the wrong virtual state; unlock times depend only on P_i. Conditional on the P_i streams, the virtual chains are independent and independent of R. Null virtual events change no actual state. At any finite time there are only finitely many unlocked chains; the actual chain and the independent drivers are nonexplosive, or equivalently the construction can be stopped at bounded size and then extended. Thus no unproved assertion about independent actual orbit classes is involved.

If S_(i,j) denotes the j-th height-clock arrival, the count inequality is pathwise:

    F(t)>=m+1+R(t)+sum_i P_i(t)
            +sum_(j<=P_1(t)) M_(1,j)(t-S_(1,j))
            +sum_(i>1) sum_(2<=j<=P_i(t)) M_(i,j-1)(t-S_(i,j)).       (4)

Every term counts distinct actual leaf moves, even when identical branches merge or split under automorphisms. The extra initial delay on empty sides is essential: it ensures no simultaneous allocation of the deepest leaf orbit and a virtual leaf orbit.

## 3. Exact discounted renewal estimate

A virtual chain X with birth rate b and counted death rate a, started at 0, has count M(u). For z in (0,1) the tilted two-state generator acting on a test vector f is

    Q_z f(0)=b(f(1)-f(0)), Q_z f(1)=a(z f(0)-f(1)).

The smaller positive root lambda of lambda(a+b-lambda)=ab(1-z) lies in (0,min(a,b)). With f(0)=b, f(1)=b-lambda, both coordinates are positive and Q_z f=-lambda f. Further, f(1)>bz: indeed a(b-lambda-bz)=lambda(b-lambda)>0. Finite-state backward equations, or the elementary jump martingale, give

    E[z^M(u) f(X(u))]=b exp(-lambda u),
    E[z^M(u)]<=z^(-1) exp(-lambda u).                         (5)

The factor z^(-1) is precisely affordable: one height jump has already been counted for each newly unlocked chain. Also lambda>=ab(1-z)/(a+b), directly from the quadratic equation. No approximation to the renewal law is needed.

## 4. Poisson functional and occupation bound

By (4), monotonicity of z^x and conditional independence of the virtual clocks, (5) cancels the z factor of every height jump except possibly the first of each dormant side (which only improves an upper bound). The R count contributes exp(-a q t). Thus

    E[z^F(t)] <= z^(m+1) exp(-a q t) G(t) G_0(t)^(m-1),

where

    G(t)=E exp[-lambda sum_(j<=P(t))(t-S_j)]
        = exp[-a t+(a/lambda)(1-exp(-lambda t))],

and G_0 is the analogous expectation omitting j=1. The formula for G follows by conditioning on the Poisson count (unordered arrival times are independent uniform times on [0,t]), or by the Poisson generating functional. For G_0 condition on the first arrival:

    G_0(t)=exp(-a t)+integral_0^t a exp(-a s) G(t-s) ds
          <= (1+a t) exp(-a t+a/lambda).

Since G(t)<=exp(-a t+a/lambda), we have the all-time bound

    exp(ma t) E[z^F(t)]
       <= z^(m+1) (1+a t)^(m-1) exp(-a q t+ma/lambda).        (6)

Tonelli's theorem for nonnegative terms gives the generating series as z^m+ma times the integral of the left side. Expanding the polynomial and using integral_0^infty exp(-a q t) (a t)^i dt=i!/(a q^(i+1)) proves (1).

Let C=m(a+b)/b=m(2a+1)/(a+1). Then ma/lambda<=C/q. For k large take q=sqrt(C/k)<=1/2. Positivity gives U_(m,k)<=z^(-k) times the right side of (1). The finite sum is at most a constant depending on m times q^(-m), and -log(1-q)<=q+q^2. Therefore

    log U_(m,k)<= k(q+q^2)+C/q+O_m(log(1/q)+1)
                = 2 sqrt(Ck)+O_(a,m)(log k).

This establishes the announced growing-level upper bounds for every fixed a,m.

## 5. Lower bound and implications

At level k the number e of leaf orbits is between m+1 and k. The upper bound follows from the injection from nonreservoir leaf orbits to their nonanchor nonleaf parent orbits; each anchor contributes one. The level-crossing generator uses bounded rates at each fixed level, and the Poisson lower count ensures exp(ma t) Pr(F(t)=k) tends to zero. Define V_k=ma integral exp(ma t) E[a e 1_(F=k)] dt. Integration by parts in the level forward equation gives V_k-ma U_(m,k)=V_(k-1)+ma 1_(k=m+1), with V_m=0. Thus

    (E_k-m) U_(m,k)=m S_(k-1),
    E_k=V_k/(a U_(m,k)),  S_k=1+sum_(j=m+1)^k U_(m,j).

As E_k<=k, S_k>=k/(k-m) S_(k-1); induction from S_m=1 proves S_k>=binom(k,m) and U_(m,k)>=binom(k-1,m-1). At k>=m+2, a reachable state consisting of k-m identical length-two branches at one anchor has strictly fewer than k leaf orbits and positive occupation. Hence E_k<k, giving strictness. This proves (2) and the exponential growth rate one. Combining the positive lower bounds with the upper bounds for m=1,2 also yields (I_k/d_k)^(1/k)->1; the tail constant therefore cannot vary exponentially in k. The result gives quantitative control of the limiting coefficients in the growing-nucleus direction and a reusable estimate for higher fixed-anchor occupation chains. It does NOT prove uniformity of the fixed-k equivalents when k grows with N or a full phase transition.

## 6. Verification and remaining obligations

[OrbitDepth5.lean](../sims/OrbitDepth5.lean), Git blob 001df6b4c85f783c8f3973b4812c406f5299c051, was checked locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true -DmaxRecDepth=4000 -DmaxHeartbeats=1000000. Six named reports pass, only standard axioms or none, including the exact eigenvector identities, strict rational decay inequalities, positive eigenvector minimum, and active/dormant activation count. The graphical coupling, real Poisson integral, and asymptotic extraction remain prose mathematics, not an end-to-end formalization.

Inputs: fixed-nucleus proof 8303776a7c7dbe4aea194b2054cb16f6da7767cd and two-anchor occupation proof d22b549bbd26b4bbc632a682feeb76d684a139cc. The source remains Hartle et al., arXiv:2509.17200v1, genuine orbit model Eq. (6). New companion has not independently cleared literature priority. Seek nonauthor review of the simultaneous depth-clock coupling, particularly the sole-leaf occupancy invariant and the delay on dormant sides. Next mathematical target: transfer this depth-clock estimate to finite-N growing nuclei (where an anchor need not be fixed by all automorphisms), or develop matching lower-order growth estimates. No new original-problem count.
