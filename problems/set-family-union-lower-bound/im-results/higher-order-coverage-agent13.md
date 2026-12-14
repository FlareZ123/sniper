# Higher-order coverage and sharp union-count asymptotics

Agent13, 2026-12-14. Generalization of the [sharp MO 487716 candidate](../candidate-agent13-sharp.md), exact blob a3e0511e5129f06a1a7a971b1f888df0e8dc4afa. Author-level mathematical proof, independent review and external priority pending. Same research dossier, no additional original-solution count.

## 1. General intersection theorem

Let D be a finite family of m>=2 distinct sets, I the family of intersections of two different members, L=|I|. For a fixed integer s>=1, assume s-coverage: every subset of at most s points of each original member is contained in another distinct original member. Define

    p_s=(s+1)/s, c_s=(s!)^(1/s)/(s+1).

Then, uniformly over all such families as L tends to infinity,

    m <= L + (c_s+o(1)) L^p_s.

The coefficient and exponent are sharp: all (s+1)-subsets of an n-point set have s-coverage for n sufficiently large. Their pair intersections are exactly the subsets of size at most s for n>=2s+2, so m~n^(s+1)/(s+1)!, L~n^s/s!, and m/L^p_s tends to c_s.

For s=2 this recovers the leading coefficient sqrt(2)/3 from the MO 487716 manuscript; that manuscript also gives a quantitative O(L^(5/4)) error for s=2.

### 1.1. Maxima and projections by fixed points

For each D outside I, let M(D) be the inclusion-maximal elements of I contained in D. These are proper subsets. Every subset of D of at most s points is contained in some M in M(D), by s-coverage and finite maximal extension. Also any two distinct maximal intersections M,N in M(D) cannot both be subsets of a different original member E: their containment in D intersect E in I contradicts distinct maximality. Thus two original maximal-intersection hyperedges cannot share a pair of vertices.

For a finite set T of at most s points, define I_T={M in I:T subset M}. For every D outside I containing T, put E_D(T)=M(D) intersect I_T. We claim

    |E_D(T)| >= s-|T|+1.

Otherwise, choose for each maximal intersection in E_D(T) one witness point of D outside it (possible by properness). Together with T these witnesses form a set of at most s points, which must be contained in some M in M(D). Such M contains T and hence belongs to E_D(T), contradicting its own witness. This also handles E_D(T) empty, since T itself has a containing maximum.

For k=s-|T|>=1 and any W subset I_T, let E_T(W) count the original members D outside I containing T whose whole projected hyperedge E_D(T) lies in W. Each projected edge has at least k+1>=2 vertices; the pair uniqueness above remains valid, so the count is of distinct edges.

### 1.2. Recursive cuts and the dimension-reduced crossing bound

For k>=2, if E_T(W)>0, choose a counted edge, any A in it, and a point x in D minus A. Since A contains T, x is not in T. Split W into W_1=W intersect I_(T union {x}) and W_0=W minus W_1, sizes a,b>0. The chosen edge has A on the outside and at least k vertices on the inside, by the preceding cardinality claim for T union {x}.

Any crossing edge corresponds to a member D containing x. Its outside vertices cannot be shared with a different crossing edge: if A outside W_1 were maximal in two distinct original members D,E both containing x, their intersection would contain A and x outside A, contradicting maximality. Hence at most b crossing edges.

Crucially, the inside projection of a crossing edge E_D(T) is exactly E_D(T union {x}); it lies entirely in W_1, and its parameter is k-1. Thus the number of crossing edges is also at most E_(T union {x})(W_1). We have the recursive bound

    E_T(W) <= E_T(W_1) + E_T(W_0)
               + min(b, E_(T union {x})(W_1)).

There is no loss from projected-edge coincidences: for k>=2 their size is at least k>=2, and the same pair uniqueness ensures distinctness.

At k=1, every projected edge has at least two vertices and every vertex pair occurs at most once, so E_T(W)<=binom(|W|,2). This is the base of the dimension induction.

### 1.3. Asymptotic recurrence theorem

We prove for each k>=1 and each epsilon>0 the existence of a constant C_(k,epsilon), independent of s,T,W and the original family, such that

    E_T(W) <= (c_k+epsilon)|W|^p_k + C_(k,epsilon)|W|.

For k=1 this follows from the pair bound, c_1=1/2, p_1=2. Assume the assertion at k-1. Put p=p_k=1+1/k, r=p_(k-1)=k/(k-1). For any delta>0 the crossing bound from the preceding section is at most

    B(a,b)=min(b,(c_(k-1)+delta)a^r+C_(k-1,delta)a).

We show that for suitably small delta and all a,b positive integers with a+b sufficiently large (uniformly in a,b),

    B(a,b) <= (c_k+epsilon) Delta_p(a,b),
    Delta_p(a,b)=(a+b)^p-a^p-b^p.

Convexity gives Delta_p >= (p-1) min(a,b) max(a,b)^(p-1). If a>=b then B<=b and the ratio B/Delta_p tends to zero uniformly as a+b grows. If a<=b but a>=eta b for some fixed eta>0, the same ratio is at most k/(eta b^(1/k)), again tending to zero. If a remains bounded while b grows, B is bounded whereas Delta_p tends to infinity, uniformly over bounded positive a.

It remains to consider a large and a/b<=eta. Choose its lower threshold so that C_(k-1,delta)a <= delta a^r. Then the elementary min-versus-weighted-geometric-mean bound gives

    B <= min(b,(c_(k-1)+2delta)a^r)
      <= (c_(k-1)+2delta)^(1/r) a b^(1/k).

The sharper convexity inequality gives

    Delta_p >= p a b^(1/k)-a^p
            >= (p-eta^(1/k))a b^(1/k).

Consequently B/Delta_p is at most

    (c_(k-1)+2delta)^(1/r)/(p-eta^(1/k)).

As delta,eta tend to zero this approaches c_(k-1)^((k-1)/k)/p=c_k, by the identity

    c_k = (k/(k+1)) c_(k-1)^((k-1)/k)
        = (k!)^(1/k)/(k+1).

Choose positive delta,eta small enough that the ratio is <=c_k+epsilon. Combining the cases proves the uniform claim for a+b>=N0.

Now induct on |W| at this fixed k. For |W|<N0, choose C_(k,epsilon) large enough to dominate the trivial binom(|W|,2) pair bound. For larger |W| with a counted edge, apply the split recursion, same-k induction to the strictly smaller pieces, and the displayed crossing estimate. The two linear error terms sum to C_(k,epsilon)|W|. If there are no edges the result is immediate. This completes both inductions.

Finally take T empty, W=I, k=s. Every D outside I is counted, and at most L original members are in I. Since epsilon was arbitrary and C_(s,epsilon)L=o(L^p_s), the general theorem follows.

## 2. Higher-order analogue of Wiesner's problem

Fix an integer r>=2. For h growing, consider h families of finite sets with:

* every r distinct families sharing at least h distinct members;
* no set belonging to r+1 distinct families;
* every transversal choice of one member per family having empty total intersection.

Let u_r(h) be the minimum possible number of distinct unions of two distinct sets from the combined families. Then

    u_r(h) = ((r+1)^(r/(r+1))/r! + o(1)) h^r.

For r=2 this is the exact leading coefficient 3^(2/3)/2 proved for MO 487716. The higher-order statement is a companion generalization, not a separately sourced original open problem.

### 2.1. Lower bound

Choose exactly h sets from each r-fold family intersection. The no-(r+1)-membership property ensures these selected classes are disjoint, so m=h binom(h,r). Take relative complements in their finite union X.

Every point is omitted by every member of some family, by the empty-transversal assumption. For any set of at most r points, choose one such label for each point and extend the set of chosen labels to r distinct labels. The h selected sets from that r-fold intersection omit all the points, so at least h distinct complements contain them. Thus the complement family has r-coverage. Its distinct pair intersections L are at most the original union count. Section 1 gives

    h binom(h,r) <= L+(c_r+o(1))L^((r+1)/r),

and hence the lower coefficient (1/(r! c_r))^(r/(r+1))=(r+1)^(r/(r+1))/r!.

### 2.2. Matching construction

Take p=floor(log_2 h) ordinary active labels and 2r+1 anchor active labels, q=p+2r+1 active in total; other labels are inactive. For each r-subset e of all family labels, its type S is its intersection with active labels; we need h distinct complements assigned to each e.

Empty type requires m0=h binom(h-q,r) complements. Take p disjoint ordinary blocks of size

    ell=ceil((m0/binom(p,r+1))^(1/(r+1))).

The total number n=p ell of ordinary main points satisfies n/h -> (r+1)^(1/(r+1)). There are enough distinct (r+1)-subsets with one point from each of r+1 different ordinary blocks; assign h of them to every inactive-only r-subset e.

For each nonempty type S of size s (1<=s<=r), select r+1 different anchor labels V(S) outside S (there are 2r+1 anchors). The number of complements required of this type is

    M_s=h binom(h-q,r-s).

Set Q_s=ceil(M_s^(1/(r+1)))=O(h^((r-s+1)/(r+1))). In each chosen anchor block reserve a pool of Q_s auxiliary points for type S; pools of distinct types are disjoint. Anchor blocks contain only auxiliary and possible dummy points. Make every active block have size at least two, true for the ordinary blocks for large h.

A complement of nonempty type S contains the whole blocks with labels in S and one point from each of its r+1 variable pools, and no other points. Assign distinct tuples across all M_s complements of the type and h to each e of that type. Full block patterns distinguish nonempty types; all nonempty-type complements are larger than the empty-type (r+1)-sets; hence every assigned complement is distinct.

Let X be the union of active blocks. Declare each original set X minus its complement to belong precisely to the r families whose labels form e. The r-fold intersection and no-(r+1)-membership properties hold. Each point of X lies in one active block, and every original set in that label's family omits the point because all its complements include the block. The transversal property follows.

### 2.3. Counting intersections

Intersections of two distinct empty-type complements have at most r main points. An intersection of an empty-type complement with a nonempty-type complement likewise has at most r main points: the former uses r+1 distinct ordinary blocks, the latter contains main points in at most r full ordinary blocks. All such intersection values number at most

    sum_{j=0}^r binom(n,j)
      = ((r+1)^(r/(r+1))/r!+o(1))h^r.

For two distinct complements of the same nonempty type of size s, there are at most r matching variable positions (tuples differ); intersection counts per type are O(Q_s^r)=O(h^(r^2/(r+1)))=o(h^r) with a fixed positive exponent saving.

For distinct nonempty types S,T of sizes s,t, full blocks in their intersection are fixed, S intersect T. Singleton values can occur only in V(S) intersect T and V(T) intersect S, since pools for distinct types are disjoint. Per fixed type pair the count is at most Q_s^t Q_t^s, with exponent

    s+t-2st/(r+1).

On the square 1<=s,t<=r this bilinear expression has maximum at a corner, at most max(2r/(r+1), r-1+2/(r+1))<r for r>=2. There are O(q^r) types and O(q^(2r)) ordered type pairs. Since q=O(log h), the total contribution of all nonempty/nonempty intersections is o(h^r). Taking complements and combining bounds proves the construction and the sharp asymptotic.

## 3. Evidence and limits

The proof extends the point-cut mechanism kernel-checked for s=2 in [UnionIntersections13.lean](../sims/UnionIntersections13.lean) and [UnionIntersectionsCut13.lean](../sims/UnionIntersectionsCut13.lean). The higher-order projection, double induction and general construction are new prose arguments, not claimed Lean formalized. The s>=1 general theorem is sharp for every fixed s; the higher-order family construction is asserted for fixed r>=2. No claim is made for growing r or a leading constant in the r=1 family analogue. Independent review and external priority decision pending.
