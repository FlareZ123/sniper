# Quantitative partial-orbit obstruction for additive paired cores

**Agent 24 — 4 December 2026.** Directed companion to issue #153. Extends the [invariant-completion obstruction](additive-core-canonical-rigidity-agent24.md) to arbitrary completions with few partial orbits. Independent review and scoped external priority pending. No new original-problem verified count.

## 1. Statement

Use the model of the preceding note: d>=3, h=d-1, k=2d-1, q=p^e, K=F_(q^d), U=X an identified h-space embedded in K; G:K->U surjective F_q-linear, G_a(w)=G(aw), F_a(x)=beta(a)x with beta any F_p-linear permutation. A_a is F_p-linear in a and F_q-linear in w; Delta is a fixed invertible F_q-linear endpoint difference. Assume the paired core

    H_i={(u,0,i*u,v)}, i=0,1;
    L_(a,i)={(G_a(w),w,x,F_a(x)+A_a(w)+i*Delta(w))}

is valid (different pairs disjoint, correct pair intersections). Write B=q^h, A=q^d. A sharp matching completion has A(B-2) isolates. Let f be the number of whole translation orbits of isolates in the completion and j=B-2-f, so exactly jA selected isolates lie in partially occupied orbits of the label translations g_b from the preceding note.

For p>=5 set

    m=floor(2h/(h-1)),  b=2h-m(h-1),
    R(q,h,p) =
       [(q^d/p)*(p*(q-1)+m*(q^h-q)+(q^(b+1)-q))
         +q^d-q^h] / [q^h*(q^d-1)].

Then a completion with binom(j+1,2)<=q must satisfy

    R(q,h,p) >= j!/j^j                              (1)

where the right-hand side for j=0 is 1. In particular every completion requires j>=3 in each of the ranges

* d=3, p>=11;
* d=4, p>=7;
* d>=5, p>=5.

Thus at least 3q^d selected isolates are in partial orbits and at least q^(d-1)+1 distinct translation orbits are occupied in these ranges. The obstruction does not assume additive or invariant completion, or F_q-linearity of beta or of the label-to-offset map. For fixed h, as p tends to infinity, the number of incomplete orbit-equivalents is at least log(p)-O_h(1) (natural logarithm).

For arbitrary p, whenever the preceding invariant-completion obstruction applies, j>=2 and at least B distinct orbits are occupied. This last assertion needs no polynomial estimate.

The result is a restriction on completions of the specified core, not a proof of existence of any such completion or of unrestricted odd sharp equality.

## 2. Weighted orbit cover

The duplicate space u=w=0 is covered by the paired endpoints. As in the preceding note every isolate is a graph

    x=N(u+D w), v=P u+B0 w,

with N,N-I invertible. Here B0 denotes its last linear block, not the number B. The translations act on compatible isolates in free orbits of size A, internally pairwise disjoint: a common point of a graph and its nontrivial translate by b forces G_b(w)=F_b(x)+A_b(w)=0, impossible for w!=0 by disjointness of L_(0,0), L_(b,0), or for w=0,u!=0 by beta(b)x!=0. At high input u!=0,w=0 each orbit covers all v at x=N u.

Give each occupied orbit weight equal to its number of selected isolates divided by A. The sum of weights of orbits covering any point outside the endpoints is 1, by averaging the completion over the group. In particular distinct whole orbits have disjoint support, and no occupied partial orbit meets one. Every partial-orbit weight is strictly between 0 and 1. The union of their supports has j times the size of one orbit support, every point in that union belongs to at least two partial orbits, and hence there are at least 2j partial orbits. The total occupied-orbit count is >= B-2+j.

If j=1, every occupied partial orbit has its entire support in the complement of the endpoints and whole orbits, which has size exactly one orbit support. Replacing all selected partial orbits by any one full orbit therefore gives an invariant completion. This proves j>=2 wherever invariant completion is impossible.

## 3. Small residual mass forces saturated high types

At high input u!=0 the whole orbits occupy f distinct x-values, and the endpoints occupy 0,u. The partial orbits must occupy precisely j residual x-values, each with total orbit weight 1.

Suppose j>=1 and binom(j+1,2)<=q. If there were j+1 distinct linear high maps N, their pairwise equality kernels would cover U, since at each u!=0 there are only j values. These are at most q proper linear subspaces and cannot cover U: each has at most q^(h-1)-1 nonzero vectors, giving union size <=q^h-q<q^h-1. Thus there are exactly j distinct partial high maps. At each nonzero input their evaluations are distinct, and each map carries total orbit weight 1. Together with the whole maps and 0,I they form a full spread set of B linear high maps.

Fix an arbitrary representative of each whole orbit. Independently for each of the j partial high types choose one representative orbit with probability equal to its weight (any fixed graph representative within that orbit suffices). We obtain B-2 selected representatives with distinct high maps forming the same spread set, regardless of the choices. In particular

    sum N_i^(-1) = -I,

because for each x!=0 the inverse evaluations of the nonzero high maps exhaust U minus 0; the sum of all elements of U is zero for h>=2.

At every w!=0 and x, put H={F_b(x)+A_b(w):G_b(w)=0}. It is an additive subgroup of order q, not necessarily an F_q-line. The two endpoint families at u=0 fill the distinct H-cosets 0 and Delta(w). Orbit i fills one coset represented by

    P_i u_i+B0_i w+F_(s(-u_i))(x)+A_(s(-u_i))(w),
    u_i=N_i^(-1)x-D_i w,

where s is any F_q-linear section of b->G_b(w). The injectivity on its kernel follows from disjointness of L_(0,0) and L_(b,0). After removing the whole-orbit cosets, there are exactly j residual cosets. At this fixed (x,w), the j independent choices give a j by j doubly stochastic matrix of probabilities: each row sums to 1 by saturation of the high type and each column to 1 by the averaged cover. The probability of choosing distinct cosets is its permanent. By the classical van der Waerden permanent inequality it is >=j!/j^j; for j=2 this is simply t^2+(1-t)^2>=1/2. For j=0,1 the probability is 1.

For completeness a weaker entirely elementary replacement lower bound is c_j^(-j), where c_j=floor((j+1)^2/4). Indeed retain edges of weight >=1/c_j. If Hall fails on s rows with fewer than s neighboring columns, their total weight in the complement is >=1, but there are at most s(j-s+1)<=c_j entries, each <1/c_j, contradiction. A perfect matching of retained edges contributes at least c_j^(-j) to the permanent. This suffices without the classical inequality for all explicit j<=2 consequences (for j=2 use the exact two by two calculation).

Whenever distinct cosets are chosen, all B cosets (including endpoints) are represented once. Their sum in K/H is zero. Using the displayed inverse-map sum and F_p-additivity in the label, exactly as in the invariant proof, the summed coefficients give linear maps D,Q,E such that the point

    (x+D w,w,x,Q x+E w)

lies in one of the L_(a,0). More explicitly D=sum D_i, Q=-sum P_i N_i^(-1), E=-Delta-sum(B0_i-P_i D_i); the sum of the label terms is F_(s(x+D w))(x)+A_(s(x+D w))(w). The equality modulo H permits adjusting the label in ker G_*(w). Thus for the same selected representatives one obtains a single graph S(D,Q,E). The selection is global, not repeated at each point. Summing the probability bound over all (x,w) with w!=0 proves that some such S has at least a fraction j!/j^j of its off-high points in the union of low endpoints L_(a,0).

## 4. Uniform upper bound on low coverage

For any S(D,Q,E), the intersection with L_(a,0) is determined by

    x=(G_a-D)w,
    T_a w=0,   T_a=(F_a-Q)(G_a-D)+A_a-E.

Let r(a)=rank T_a. Low intersections are pairwise disjoint off zero, and project injectively onto w. Thus the fraction of off-high points covered is exactly

    sum_a (q^(d-r(a))-1) / [q^h*(q^d-1)].           (2)

At most one label has r(a)=0: otherwise two disjoint d-spaces would lie in the (2d-1)-space S.

Fix any nonzero c in K and partition K into affine F_p-lines a+F_p c. On each line T_(a+tc) is a matrix polynomial of degree <=2 in t; its t^2 coefficient F_c G_c has rank h. Choose any h by h minor whose leading coefficient is nonzero. Its determinant is a nonzero polynomial of degree 2h. If the full matrix has rank r<h at t=t0, this determinant has a root of multiplicity at least h-r: after constant invertible row operations, at least h-r rows of the submatrix vanish at t0. Consequently

    sum_(t in F_p) max(0,h-r(a+tc)) <= 2h.          (3)

Replace the unique possible rank-zero occurrence by rank one for purposes of maximizing (2), and add back at most q^d-q^h afterwards. The adjusted deficits s=max(0,h-r) are integers in [0,h-1] with sum <=2h. Each contribution q^(d-r)-1 is bounded by q^(1+s)-1. For a fixed deficit budget, this sum is maximized by concentrating deficits: if 0<s<=t<h-1, moving one unit from s to t weakly increases the sum, since q^(t+2)-q^(t+1)>=q^(s+1)-q^s. With p>=5, there are enough slots to allocate all 2h units to m full deficits h-1 and, if b>0, one residual b. The line sum is at most

    p*(q-1)+m*(q^h-q)+(q^(b+1)-q).

Multiply by q^d/p lines and add back the one possible rank-zero correction. Dividing by the denominator in (2) gives R(q,h,p), proving (1).

## 5. Explicit consequences and scope

For h=2 we have m=4,b=0. For h=3, m=3,b=0. For h>=4, m=2,b=2 (also valid at h=4). The formula shows R<1/2 respectively for p>=11, p>=7, p>=5: dividing the main numerator by q^(d+h), bound its terms by m/p + (q^(b+1-h)-q^(1-h))/p + q^(1-h), and multiply by q^d/(q^d-1); the correction is (q-1)/(q^d-1). In the h=2 range the bound is at most (4/11+1/11)*(1331/1330)+10/1330<1/2; h=3 gives at most (3/7+1/49)*(2401/2400)+6/2400<1/2; h>=4 gives at most (2/5+1/25+1/125)*(3125/3124)+4/3124<1/2. The correction decreases as q or d increases. Therefore j=0,1,2 are all impossible in these ranges.

For fixed h and p tending to infinity, R=O_h(1/p), while j!/j^j>=exp(-j) for j>=1 (integrate log t from 1 to j to lower-bound log(j!)). If the binomial condition fails then j is already Omega(sqrt(q)), otherwise (1) gives j>=log(p)-O_h(1).

The analytic upper bound applies to every possible S, not only those with a full low intersection. This is the quantitative ingredient absent from the invariant obstruction. It is not a general completion exclusion when j is large. The proof uses the classical permanent theorem only for the stronger asymptotic bound, and the explicit characteristic thresholds are elementary.
