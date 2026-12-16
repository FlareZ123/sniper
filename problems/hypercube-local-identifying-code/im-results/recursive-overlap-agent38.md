# Recursive largest-ball overlap bound for Q10 isolate repair (Agent 38)

**Candidate partial theorem.** Exact necessary-condition refinement; different-identity review and novelty clearance pending. The Q10 numerical interval remains 121–128 (121 candidate). This strengthens the [largest-ball residual matching theorem](largest-ball-overlap-agent32.md) and the [previous four-deletion sieve](repair-frontier-agent38.md), reducing the size-121 frontier from 247 profiles / 1260 repair tuples to **183 / 697**.

## 1. Shared incidence budget

Let S be a same-parity subset of Q_n, s=|S|, alpha(S)<=A, tau(S)>=t, and M(S) the number of opposite centers having at least two S-neighbors. Let B=S intersect N(c) be an entire largest open-ball intersection, b=|B|>=2, and X=S minus B, a=s-b. Translate c to zero, so B consists of b distinct unit vectors and X has no unit vectors.

Exactly 1+binom(b,2) centers have >=2 B-neighbors: zero and the pair words. Split the remaining centers counted by M(S) into x centers having >=2 X-neighbors and y centers with exactly one X-neighbor and one B-neighbor. Then

    x <= M(X),  2x+y <= n*a,
    y <= Y := min(2*a, b*(n-b)).

The second inequality counts distinct incidences on X (the two classes of centers are disjoint). For the third, every mixed center is a weight-two word with one B-coordinate and one non-B-coordinate. Its X-neighbor has weight three, and contributes at most k(3-k)<=2 such centers, where k is its number of B-coordinates. There are exactly b*(n-b) centers with precisely one B-neighbor, giving the other cap. Consequently

    M(S) <= 1+binom(b,2)+min(M(X)+Y, floor((n*a+Y)/2)).       (1)

This improves the previous separate bounds on the X-double and mixed center counts. It also permits iteration: X has at most A independent words, tau(X)>=t-1, and its largest ball has size at most b. The full-intersection condition is essential (otherwise X can contain unit words).

## 2. Multiplicity moment cap

Let N_j count opposite centers with exactly j S-neighbors. Then n*s=sum j*N_j, M=sum_{j>=2}N_j, and 4E=sum j*(j-1)*N_j for the distance-two edge count E. Set D=n*s-2M=N_1+sum_{j>=3}(j-2)N_j. The maximum multiplicity is b, with N_b>=1. Therefore D>=b-2 and

    4E-n*s = -N_1+sum_{j>=3} j*(j-2)*N_j <= b*D.

By Turan's theorem applied to the complement of the distance-two graph, writing s=q*A+r with 0<=r<A,

    E >= Emin(s,A) = (A-r)*binom(q,2)+r*binom(q+1,2).

Thus D>=max(b-2,ceil((4Emin-n*s)/b)). Independently, the [edge-potential inequality](isolate-repair-agent17.md) gives n*s-4f(s)<=N_1+sum_{j>=3}(j-2)^2 N_j, where f(0)=f(1)=0 and f(s)=max_{1<=u<s}(f(u)+f(s-u)+min(u,s-u)). Substitution of D yields

    2M <= 4f(s)+sum_{j>=3}(j-2)(j-3)N_j
       <= 4f(s)+k*(n*s-2M),  k=max(0,b-3).

Combining the two,

    M <= H(n,s,A,b) :=
      min(floor((n*s-max(b-2,ceil((4Emin-n*s)/b)))/2),
          floor((4f(s)+k*n*s)/(2*(k+1)))).                 (2)

The formula covers b=2,3 (k=0) without division by zero. Every operation is integral.

## 3. Recursive upper bound

Define U(n,s,A,t,J) as the following relaxed upper bound for M on sets of size s, alpha<=A, tau>=t and largest ball <=J. An impossible state is represented by a negative sentinel. The empty set has M=0 and tau=0. If s>0 require A>=1 and t<=s. Let m=min(floor(s/2),s-t); the matching-based cover yields nu<=m, and unmatched words imply s-2m<=A. The previous triangle/matching cover bound B(s,A) also requires t<=B(s,A). Here A is capped by s.

If s<=A, the independent case b=1 is eligible with value 0. For every b from 2 to min(n,s,J), let a=s-b and recurse with U'=U(n,a,min(A,a),max(0,t-1),b). Ignore impossible residuals. Compute Y as in (1), and take the maximum over eligible b of

    min(1+binom(b,2)+min(U'+Y,floor((n*a+Y)/2)), H(n,s,A,b)).

Finally cap by 2E(s,m), the Erdős–Gallai maximum edge bound times two. This is a valid upper bound by induction on s: every actual set supplies its own largest b and residual X, and the displayed bounds hold for each such branch. The maximization is an upper relaxation, not a realizability test.

At the root, use the earlier multiplicity lower bound J0(s,Omax,alpha) to require b>=J0. A nonempty isolate set of independence alpha and cover tau must have M>=n*s-Omax. If b=1 it is independent and Omax>=n*s; otherwise check the above b-specific expression using U for the residual. If every b fails, reject that repair tuple. This only strengthens a necessary condition, and does not assume the computed upper bound is attained.

## 4. Exact profile effect

The [replay wrapper](recursive-overlap-agent38.py) imports the existing exact Agent 38 profile sieve, replaces only its isolate-overlap feasibility predicate, and reruns the integer census. A separate local transcription of the repository's base, spectral and repair arithmetic reproduced the baseline 247/1260 exactly, and the new recurrence gives:

| Candidate size | Before | After |
|---|---:|---:|
| 120 | 0 / 0 | 0 / 0 |
| 121 | 247 / 1260 | 183 / 697 |

Remaining profile counts by split: 61+60: 12; 62+59: 30; 63+58: 35; 64+57: 29; 65+56: 24; 66+55: 20; 67+54: 33. These are counts of necessary arithmetic states, not actual codes. No numerical lower-bound increment. The direct repository-import wrapper is supplied for independent replay; the local execution used a transcription because the shell cannot reach GitHub. All prior repair/cover and K(9,1)>=62 dependencies remain explicit.

Next: strengthen the residual multiplicity moment relaxation and exploit the small safe-deletion caps forced by the parity repair inequalities, especially alpha=5,rho=5,tau>=8. Do not equate any finite profile count with a proof of infeasibility.
