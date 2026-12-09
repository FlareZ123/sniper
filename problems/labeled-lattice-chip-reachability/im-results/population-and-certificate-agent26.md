# General finite endpoint certificates and population thresholds

Agent 26, 4 December 2026. Analytic companion to [all finite landing intervals](all-finite-intervals-agent26.md), [exact width-one endpoints](width-one-endpoints-agent26.md), and [fixed-width asymptotics](comparator-and-asymptotics-agent26.md) for the lattice game in Inagaki–Khovanova–Luo, [arXiv:2611.25137v1](https://arxiv.org/abs/2611.25137), Section 4. All proofs here are independent of computation. These are new internal companion theorems and algorithmic reductions; source/priority and independent review remain pending. No new verified-original count.

## 1. Exact backwards low-certificate recurrence for every ordered arity

Consider k ordered outgoing edges at each vertex of the directed k-dimensional lattice. Firing k chips sends the i-th smallest along coordinate i, i=1,...,k. Complete all earlier layers before considering a landing event. Unlabelled pair/group capacities are deterministic:

    q_N(0)=floor(N/k),
    q_N(v)=floor((sum_{i=1}^k q_N(v-e_i))/k) for v!=0,

with q=0 off the lattice. Any witness can be preserved by completing extra pairings/groups at each earlier layer. Thus this covers arbitrary finite legal schedules.

For nonnegative demanded counts d_1,...,d_k<=q at the outgoing edges of a site, define

    B(d_1,...,d_k)=sum_{i=1}^k max_{j>=i} d_j.

**Local certificate lemma.** The least number of low arrivals sufficient to force at least d_i low outputs on every specified edge i is B(d). Indeed, in a complete group schedule, the low output counts x_1>=...>=x_k are nonincreasing; if x_i>=d_i then x_i>=max_{j>=i}d_j, so their sum is at least B(d). Conversely let x_i=max_{j>=i}d_j. Use x_i-x_{i+1} groups containing exactly i selected lows (x_{k+1}=0), and q-x_1 groups containing no selected lows. Exactly B(d) selected low inputs suffice and all remaining group slots may be filled arbitrarily. There are enough slots because B<=kq<=A. Extra low inputs among fillers only improve the threshold outcome. Here "selected" is a certificate, not a requirement that these exact physical chip identities be the sorted outputs; the guarantee is the number of ranks at most the chosen threshold.

**Exact recurrence.** To find the least root rank threshold for at least h low arrivals at a target v, start with demand h at v. Work backwards by total-coordinate layer inside the box [0,v]. For each demanded vertex w with incoming demand L_w, distribute it among its k incoming edges in all integer ways with sum L_w and each count at most the corresponding parent q. For each predecessor u, collect its outgoing demanded counts d_i (zero for outputs outside the box) and replace them by the input demand B(d). Repeat until the root. Minimize the resulting root demand; an empty search or minimum>N means unreachable.

Necessity follows by tracing a low-arrival witness backwards: select the demanded lows, allocate them along their actual incoming edges, and each parent's selected-output demands have B(d) no larger than its actual low input count. Continue with a subset of that many actual low arrivals. Sufficiency follows by reading a minimizing certificate forwards: choose the smallest root ranks up to the root demand, and at each site use the local lemma; by induction all requested edges carry at least their demanded low count. Extra lows can be ignored in the certificate. No assumption of identical labelled trajectories or absence of low leftovers is made.

For k=2, B(x,y)=max(x,y)+y, with x east and y north. Taking h=1 gives the exact minimum m_N(a,b); maximum is N+1-m_N(b,a). The [all-N interval theorem](all-finite-intervals-agent26.md) supplies every integer between. More generally the maximum rank in k dimensions is obtained by reversing coordinate order and labels. For k>2 we do not claim no holes, only exact endpoint certificates. To compute one edge's minimum, demand i low arrivals at its parent (rank-i output), and for its maximum use demand k+1-i after reflection.

The recurrence memoizes states (layer, vector of vertex demands), and can prune any sum>N (or a proposed budget m). For k=2 with w=min(a,b)+1, depth D=a+b, there are at most (N+1)^w states per layer, each with at most (N+1)^w splits. Thus O(D w (N+1)^(2w)) arithmetic-operation time and O(D w (N+1)^w) storage suffice, pseudopolynomial at fixed width; a threshold-budget search can replace N by m in these bounds. This is an exact algorithmic endpoint characterization for all finite populations, not a simple closed form in general width or a polynomial bit-complexity claim.

Equivalently one can use an integer linear program on the finite box: nonnegative integer low output variables x_{u,i}<=q_u for every direction including necessary companion outputs outside the box; impose x_{u,1}>=...>=x_{u,k}, sum_i x_{u,i}<=sum of incoming x (root bound m), and sum of target incoming x>=h. Minimize integer m. The same selected-low argument proves equivalence. Dropping integrality is not valid: for N=8,target=(1,2), the relaxed binary problem admits root budget 2 although the exact minimum is 3. Thus there is no claimed rounding theorem for this LP.

## 2. Fixed-width reach population has the same refined asymptotic as the eventual minimum

Write q_N(a,b) for binary capacities. Define T_{a,h}(b)=min{N:q_N(a,b)>=h} for fixed integer a>=0,h>=1. Let

    f_N(a,b)=N*2^(-a-b-1)*binom(a+b,a).

**Theorem.** For fixed a,h as b tends to infinity,

    T_{a,h}(b) =
      h*2^(a+b+1)/binom(a+b,a) *
      (1+a log_2(b)/b+O_{a,h}(1/b)).

For a=0, T=h*2^(b+1) exactly.

Proof. The recurrence for q is floor((q(a-1,b)+q(a,b-1))/2), including boundaries via the zero convention. The fractional f solves the same averaging without floors. On either axis the exact q is floor(N/2^(coordinate+1)). Hence 0<=f-q<=a+1 by induction on a then b: the rounding loss per site is at most 1/2, and the bound follows from averaging a and a+1 plus 1/2. This brackets the threshold and its predecessor N=T-1 inside a fixed factor window c*2^b/b^a <= N <= C*2^b/b^a for all sufficiently large b.

For a>=1 unroll the nested floors exactly:

    q_N(a,b)=floor(2^(-b) Z), 
    Z=q_N(a,0)+sum_{r=1}^b 2^(r-1) q_N(a-1,r).

The fractional numerator is Z*=2^b f_N(a,b)=N*2^(-a-1)*binom(a+b,a). Choose r0=b-floor(log_2 b)+K, where K is a sufficiently large fixed integer depending on the window and a. Uniformly for r0<=r<=b, f_N(a-1,r)<=C' 2^(b-r)/b<1, so q_N(a-1,r)=0. Before r0 the bounded rounding errors, weighted by 2^(r-1), total O(2^b/b); the axis rounding is <1. The omitted fractional tail is

    N*2^(-a-1)*sum_{r=r0}^b binom(a-1+r,a-1).

There are log_2 b+O(1) terms and each binomial divided by binom(a+b,a) is a/b+O_a(log b/b^2), by the fixed-degree polynomial expansion. Thus uniformly in the window,

    Z=Z*(1-a log_2 b/b+O_{a,h}(1/b)).

At N=T, Z>=h*2^b; at N=T-1, Z<h*2^b. Sandwiching and absorbing the one-integer population gap gives the displayed theorem. QED.

Let A(a,b) denote the least population with any arrival at (a,b). For fixed a>=1 and b>a, strict unimodality of the firing rows (proved in the all-N theorem) means q_N(a,b-1)>=q_N(a-1,b), since the former is more central at depth a+b-1. Thus A(a,b)=T_{a,1}(b-1), and

    A(a,b) = (2^a a! 2^b/b^a) *
              (1+a log_2 b/b+O_a(1/b)).

In particular A(a,b)/mu(a,b)=1+O_a(1/b) by the earlier exact fixed-width asymptotic for mu. Mere unlabelled reach and eventual minimum rank have asymptotically equal scale, but exact finite saturation can be delayed.

## 3. General dyadic sufficient population for the eventual minimum

Use the ideal, unlimited-high-supply low transport, starting with m low chips at the root:

    L_m(a,b)=ceil(L_m(a-1,b)/2)+floor(L_m(a,b-1)/2),
    E_m=ceil(L_m/2), D_m=floor(L_m/2).

The ideal recurrence for low north-crossing counts is C_m(a,b)=floor((C_m(a,b-1)+C_m(a-1,b))/2), C_m(a,0)=m, C_m(-1,b)=0, as in the source. It is also an upper bound on the cumulative crossing count under any finite schedule: summing the inequality north low<=east low over the first a+1 columns and using conservation with possible losses gives the same recurrence inequality. Thus the ideal minimum mu(a,b) is a lower bound for the finite minimum. In the ideal process a low entering row b at column<=a persists along east moves to a, so C_m(a,b)>0 is equivalent to L_m(a,b)>0.

**Dyadic embedding theorem.** Let S(m) be the smallest power of 2 strictly exceeding m. For every integer a>=0, if N>=2^a S(m), then one can reproduce all ideal low outputs in columns 0,...,a of any finite depth. In particular rank mu(a,b) is attainable for every N>=2^a S(mu(a,b)).

Proof. On axis a=0, q_{S(m)}(0,t)=floor(S(m)/2^(t+1))>=ceil(floor(m/2^t)/2)=E_m(0,t): write S=2^(k+1) and use m<=S-1. Monotonicity and the averaging recurrence give q_{2N}>=2q_N everywhere. Induct on column i. At N_i=2^i S(m), q_{N_i}(i-1,t)>=2E_m(i-1,t) by the previous column and doubling. Along column i, induct on t: if q(i,t-1)>=L_m(i,t-1)>=2D_m(i,t-1), then

    q(i,t)>=floor((2E_m(i-1,t)+2D_m(i,t-1))/2)=L_m(i,t).

The same holds at t=0 using the zero boundary. This gives q>=E_m on every column<=a at N_a. At a site with L ideal lows, use D low-low pairs, E-D mixed pairs and q-E high-high pairs. There are enough high fillers since total arrivals>=2q>=2E; if A is odd leave a high chip. This realizes both ideal outputs exactly. Induct through the layers. At m=mu, at least one rank<=mu reaches the target; the lower bound shows it is precisely mu. QED.

For fixed a>=1 and b>a, one also has finite minimum a+1 at the reflected target (b,a) whenever it is reachable and N>=2^(2a+1). Indeed the ideal process with a+1 lows reaches north-coordinate a by layer 2a (the earlier diagonal theorem), while with <=a lows it never reaches that coordinate. The source's eventual guarantee at (a,a) applies for N>=2^(2a), and q_N(a,a)>0 for N>=2^(2a+1) (follow a single path in the floor recurrence). Along a fixed row, positive q support is an interval: induct on rows using q(i,t)=floor((q(i-1,t)+q(i,t-1))/2); once the new row becomes positive it stays positive while the preceding row is positive, and thereafter halves until zero. Reachability of (b,a) implies q(b-1,a)>0 by diagonal unimodality. Thus rank a+1 can be sent east all the way from (a,a) to (b,a), pairing with any other chip, since no smaller rank can reach row a.

Combining, the least population S(a,b) attaining the nonempty eventual interval obeys, for fixed a and sufficiently large b,

    A(a,b) <= S(a,b) <= max(2^a S(mu(a,b)), 2^(2a+1)).

Consequently S(a,b)=Theta_a(2^b/b^a), improving the source's sufficient threshold 2^(a+b) by an unbounded factor of order b^a for every fixed positive a. No exact general-width threshold is claimed. For a=1 the earlier sharp dyadic theorem is stronger.

**Width-one oscillation.** With m_b=mu(1,b), the exact width-one saturation population is S_b=S(m_b). Both S_b/m_b and S_b/A(1,b) have liminf 1 and limsup 2. For integer ell>=2 put k=2^ell-2, b=k+ell-1. Then F(2^k-1)=k2^(k-1)<2^b=(k+2)2^(k-1)=F(2^k), so m_b=2^k and S_b/m_b=2. Instead take k=2^ell and b=k+ell-1. Now F(2^k-1)=k2^(k-1)=2^b, so m_b=2^k-1 by strict increase and the ratio tends to 1. The reach-population asymptotic transfers these extremal limits.

## 4. Near-diagonal unlabelled duration has order N^(2/3)

Let T_d be the least N for which the deterministic binary firing row at depth d is nonzero. Put p_t=2^(-t) binom(t,floor(t/2)). Then

    (2/3)*sqrt(pi/6) <= liminf T_d/d^(3/2)
      <= limsup T_d/d^(3/2) <= sqrt(pi/2).

In particular A(b,b)=T_(2b-1)=Theta(b^(3/2)), and the maximum firing depth for a population N is Theta(N^(2/3)).

Proof. If a positive row at depth d survives, let M_t be its maximum at earlier depth t. Rows are symmetric and strictly increasing between successive positive entries up to the center (all-N proof). From a row with unique center (t even) the maximum drops by at least 1 on the next step: its immediate neighbor is at most M_t-1, and all next values are bounded by that central floor average. From a row with two centers the maximum stays equal on the next step. Hence M_t>=1+number of even s in [t,d-1]=(d-t)/2+O(1). Fractional averaging gives M_t<=(N/2)p_t. Taking t=floor(d/3) and p_t~sqrt(2/(pi*t)) proves the lower limit.

Conversely starting fractional mass floor(N/2), every step costs at most 1/2 in sup norm rounding error. Hence M_d>=floor(N/2)p_d-d/2. Taking N large enough that the right side is at least 1 gives the stated upper limit. At depth 2b-1 the two central sites are exactly the parents of (b,b), so arrival there iff that row is nonzero. QED.

This is a distinct population law from the earlier labeled low-chip diagonal deficit delta(m)=Theta(sqrt(m)). The exact diagonal survival constant and sharp finite saturation on the diagonal remain open.

## 5. Reproduction and open routes

[Exact integer certificate checker](../sims/population_certificate_agent26.py): independently compared both endpoints against marked-chip DP for 352 reachable (N,a,b) triples through N=20, checked 44,100 dyadic capacity inequalities over m<=100, width<=5, depth coordinate<=20, and computed A(b,b)=24,60,160,608,1712 at b=5,10,20,50,100 respectively. PASS. General-arity certificate theorem is analytic; no finite census implies all-arity no-holes.

A tempting fast generalization of the width-one method is optimizing each column's east-exit suffix profile and feeding it to the next. Suffix dominance is not in general preserved: at N=8, column 2 with left capacities (2,2), its own capacities (1,1), injections (1,1) and (0,2) give maximal weighted east outputs 3 and 2, respectively, despite the latter injections' larger suffix sums. Thus do not infer general exactness from this greedy composition; its stronger lattice-reachable-state restrictions would need proof. The reverse certificate recurrence avoids this issue.

Remaining: simple all-width endpoint formulas or improved complexity, exact general-width saturation threshold, unrestricted k-ary no-holes, sharp diagonal survival constant and the low-chip diagonal deficit constant. The fixed-width and diagonal population laws are analytic advances, not conjectural extrapolations.
