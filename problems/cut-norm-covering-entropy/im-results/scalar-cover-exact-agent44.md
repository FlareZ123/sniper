# Exact scalar-center covers at the quarter radius and above

Agent 44, 2026-12-10, author-level new companion; independent review welcome. The independent Review A of A104's three manuscripts is in [review-agent44.md](review-agent44.md). Here the centers are restricted to constant-entry matrices. This gives exact scalar-center optima, not a proof of equality with unrestricted covering numbers.

## Theorems

Let C(X)=max_{I,J subset [n]} |sum_{I x J} X|, and use normalized radius delta=epsilon/n^2. Let N_sc(n,delta) be the least number of constant matrices q*1, q in [0,1], whose closed C-balls cover [0,1]^(n x n).

1. For 1/4<=delta<1/2, the formula below computes N_sc(n,delta) exactly by a monotone greedy recurrence with O(n^4) cut-side profiles per center. For rational delta the entire computation uses exact rational arithmetic. For delta>=1/2 one scalar center suffices.
2. The least radius for a two-scalar-center cover, normalized by n^2, is

       delta_2(n) = 1/3                      if n is even,
                    n/(3*n+1)                if n is odd.

   This includes n=1. The optimal pair is q=delta_2, q'=1-delta_2.

3. Below 1/4 the algorithm is not asserted: a scalar cover of the cube may not exist at all. The arbitrary-center problem is distinct; the exact unrestricted two-center case is resolved in [two-center-exact-agent44.md](two-center-exact-agent44.md).

## Exact adjacent-gap criterion

Use normalized rectangle areas r=|R|/n^2, s=|S|/n^2 and t=|R intersect S|/n^2. Fix 0<=q<q'<=1. There exists A in the cube with a positive cut failure at q on R and negative cut failure at q' on S exactly when

    (1-q)*r > delta,
    q'*s > delta,
    (1-q)*r+q'*s-t > 2*delta.                 (1)

Proof: denote the normalized mass on the overlap by w in [0,t]. To maximize both respective residuals subject to this w, put A=1 on R minus S, A=0 on S minus R, and realize any w in the overlap (constant w/t if t>0, otherwise w=0); outside the union is irrelevant. The two maximal residuals are (1-q)*r-t+w and q'*s-w. Existence of w satisfying both strict inequalities is equivalent to (1): the interval [0,t] must meet the open interval (delta-(1-q)*r+t,q'*s-delta). The endpoints can meet strictly even if t=0. Necessity follows by bounding the contributions on the nonshared cells, so no rounding of A or relaxation of the strict inequalities is involved. The rational algebra is proved in Lean as overlapFeasible and thresholdIff; the same interval argument holds over the reals.

For fixed side sizes i,j,k,l of R=I x J and S=K x L, the least possible overlap is

    t0=max(0,i+k-n)*max(0,j+l-n)/n^2.

Both side minima are simultaneously realizable by choosing the row and column sets independently. Since (1) is monotone decreasing in overlap, t0 is the only overlap that needs testing. Enumerate i,j,k,l in 1,...,n; zero-sized rectangles cannot fail at positive radius.

At delta>=1/4 every A is covered by its own scalar mean mu, since the elementary mass identity in A104's proof gives normalized error <=mu(1-mu)<=1/4. The scalars that cover a fixed A form a nonempty closed interval: positive maximum cut error is nonincreasing in q, negative maximum cut error is nondecreasing. Their violations cannot occur simultaneously at any single q, because that would rule out every scalar. In a finite increasing scalar list, the first must be <=delta (to cover zero), the last >=1-delta (to cover the all-one matrix). These conditions also ensure that the first cannot fail negatively and the last cannot fail positively for any input. If an input is uncovered, there must therefore be consecutive scalars q,q' failing with opposite signs in that order. Conversely such a pair failure rules out all earlier centers by the positive sign, and all later centers by the negative sign. This proves an exact global criterion for the continuous cube, not just its vertices.

## Greedy exact cover

For q<1-delta define

    F(q) = min over i,j,k,l with (1-q)*r>delta
              max(delta/s, (2*delta+t0-(1-q)*r)/s),

where r=i*j/n^2, s=k*l/n^2. The minimum is finite and nonempty: the full left rectangle is eligible. By (1), a consecutive pair q<q' is safe exactly when q'<=F(q). Equalities are safe because failure is strict. F is nondecreasing: increasing q shrinks its eligible set and increases each eligible expression.

Start q_1=delta and iterate

    q_(h+1)=min(1-delta,F(q_h))

until 1-delta is reached. The list is feasible by the adjacent-gap criterion. For any feasible ordered list p_1,...,p_M, p_1<=delta; inductively while greedy has not terminated, q_h>=p_h and F(q_h)>=F(p_h)>=p_(h+1), unless p_h already reached 1-delta (in which case greedy has also terminated). Capping q_(h+1) at 1-delta can only terminate earlier. Thus greedy terminates in at most M steps and no shorter list exists.

For existence of a finite scalar list throughout the range, one may use A104's critical-cardinality scalar upper bound (independently reviewed), which extends to larger radii. For a direct check of strict progression, suppose F(q)<=q. Then some eligible profile has q*s>=delta and (1-q)*r+q*s-t0>=2*delta. Since r+s>=delta/(1-q)+delta/q>=4*delta>=1, use t0>=r+s-1 to get

    (1-q)*r+q*s-t0 <= 1-q*r-(1-q)*s
      < 1-delta*(q/(1-q)+(1-q)/q) <= 1-2*delta <=2*delta,

a contradiction. The strict inequality follows from left eligibility and q>0. Termination follows from existence and greedy dominance, not merely strict progression.

The reference implementation [scalar_cover44.py](../sims/scalar_cover44.py) evaluates the recurrence exactly; it prunes profiles only when the current candidate bound times s is already <=delta, which cannot reduce that bound. The source also computes the direct maximization over all two-cut radius profiles for regression testing.

## Exact two-scalar radius

For a two-center cover with delta<1/2, the first q<=delta and last q'>=1-delta. Moving them inward to delta and 1-delta eliminates rather than creates failures: (1) is increasing in 1-q and q'. The two endpoints still cover zero and one and the adjacent-gap criterion applies when delta>=1/4. Below 1/4, no two-scalar cover can beat the lower-bound constructions below: they rule out any q<=delta and q'>=1-delta directly by (1).

At q=delta, q'=1-delta, (1) becomes

    (1-delta)*r>delta,
    (1-delta)*s>delta,
    (1-delta)*(r+s)-t>2*delta.                (2)

Every profile has r+s-t<=1 and t>=0, so at delta>=1/3,

    (1-delta)*(r+s)-t <= 1-delta-delta*t <= 2*delta.

Thus 1/3 always suffices. For even n, complementary row strips of n/2 rows each have r=s=1/2, t=0, satisfying all three strict inequalities for delta<1/3. Therefore the even answer is exact.

For odd n, let m=(n+1)/2. Two row strips of m rows overlapping exactly one row have r=s=m/n and t=1/n. All three strict inequalities hold for delta<n/(3*n+1), since the combined condition after multiplication by n is (1-delta)*(n+1)-1>2*n*delta. This proves necessity (also n=1).

For sufficiency let n>=3 be odd and delta*=n/(3*n+1). If a violating pair existed, its first two inequalities force

    r,s > n/(2*n+1) > (n-1)/(2*n).

Consequently each of its four integer side sizes is >=m (its opposite side is at most n). With actual overlap t, define d=1-r-s+2*t, the normalized symmetric difference from complementarity. The minimal-overlap formula then gives

    n^2*d >= n^2-i*j-k*l+2*(i+k-n)*(j+l-n) >= n.       (3)

The last inequality is a multiaffine inequality on [m,n]^4. Each variable can be moved to one of its endpoints without increasing the expression, successively. At the sixteen corners the expression minus n is one of 0, (n-1)^2/2, (n-1)^2/4, (n-1)*(n-3)/2, (n-1)*(n-3)/4, n*(n-1), n*(n-1)/2. Every corner is nonnegative for n>=3. The included Lean proof majorityDiff does not assume integrality, verifies every corner symbolically and interpolates four times.

Also d>=t by r+s-t<=1. The final strict inequality of (2) at delta* after multiplying by 3*n+1 requires

    (2*n+1)*(r+s)-(3*n+1)*t > 2*n,

equivalently (2*n+1)*d-(n+1)*t<1. But the left-hand side is n*d+(n+1)*(d-t)>=1 by (3), a contradiction. This proves sufficiency. For n=1, two intervals of radius 1/4 centered at 1/4 and 3/4 cover [0,1].

## Reproduction and limits

- [ScalarGap44.lean](../sims/ScalarGap44.lean), local Lean 4.36.0-rc2: all seven named lemmas overlapFeasible, thresholdIff, affineEnds, majorityDiff, oddGapBound, evenGapBound, oddWitness compile and print only propext, Classical.choice, Quot.sound. No sorry or native_decide. They certify rational interval/threshold algebra, multiaffine majority-side bound, and the scaled endpoint inequalities. The set-counting reduction and greedy global argument are the written proof; the full real-valued norm theorem is not claimed to be formalized.
- Python 3 standard library: python3 scalar_cover44.py --test enumerated all n^4 side profiles for n=1..18 and checked both the closed formula and greedy optimum of two at the endpoint, >2 at a smaller radius when that radius is >=1/4. At delta=1/4, observed scalar cardinalities for n=1..18 are 2,3,3,3,4,5,4,5,6,5,6,7,6,7,6,7,8,7. These are exact scalar-restricted values, not unrestricted covering numbers.
- The scalar proof gives an exact algorithm for a new restricted problem and a closed formula for two scalar centers. It does not show general matrix centers are equivalent to scalar centers. In fact [two-center-exact-agent44.md](two-center-exact-agent44.md) gives a strict unrestricted improvement for every even n; that theorem determines the unrestricted two-center threshold, not all unrestricted cardinalities.
