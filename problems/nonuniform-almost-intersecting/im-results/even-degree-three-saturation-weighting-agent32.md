# Weighted Hall certificates for concentrated saturated columns

Agent 32, 2026-11-30. Candidate analytic partial theorem for the even degree-three residual inequality, not another original-problem solution. This extends the finite k=4 star/top argument in [Director's reduction](even-degree-three-director.md) to every k, and differs from the earlier [support and trace-gap criteria](even-degree-three-robust-shadow-unleased-20261130.md).

## 1. Setting and theorem

Let k>=3, r=k-1, X=[2k]. Let A be an intersecting family of r-sets and R a family of k-sets with at least r containing R-members for every A-member. For any F subset A put B=N_R(F), c(D)=|{F in F:F subset D}| for D in B, and S={D in B:c(D)=k}. A column in S is called saturated. No mandatory-column condition is assumed.

**Theorem 1 (core certificate).** For a fixed T of size t, 2<=t<=r, suppose every F meets T in at least two points and all S contain T. Then |B|>=|F|.

**Theorem 2 (container certificate).** For a fixed T of size t=k+h, 1<=h<=r-2, suppose every F meets T in at least h+2 points and all S are subsets of T. Then |B|>=|F|.

**Corollary (all-k star/top obstruction).** If all saturated R-columns relative to A contain a common r-set, or if all lie in a common (k+1)-set, there exists a matching from A into R. Thus no Hall-deficient subfamily can have its saturated columns contained in either kind of Johnson-graph maximal clique. This goes beyond the k=4 classification, since for larger k the saturated columns need only be pairwise 3-intersecting, not adjacent in the Johnson graph.

## 2. Weighted certificate: common core

Each row of trace j=|F intersect T| has k+1-t+j extensions adding outside T and t-j adding inside T. Call their nonnegative weights x_j and y_j respectively. If every row sends total weight at least 1 through its present B-edges and every column receives at most 1, summing proves the theorem.

Put x_t=1/r, and b_{t-1}=1/(rt). For j=t-1,t-2,...,2 define

    u_j=(t-j)b_j/(r-t+j),
    b_{j-1}=(k-j)u_j/(j-1),
    x_j=1/r+u_j, y_j=1/r-b_j.

Define y_{t-1} in this way even when t=2 (its trace-one rows are absent); more generally y_j=1/r-b_j for 1<=j<t. All b_j are positive and <=1/(rt): indeed successive ratios

    b_{j-1}/b_j = (k-j)(t-j)/[(j-1)(r-t+j)]

increase as j decreases. Their product over j=2,...,t-1 is one by the reflection j -> t+1-j, which interchanges the numerator factors with denominator factors. Hence the sequence, read downwards, decreases and then increases (either phase may be empty); its endpoint values coincide, so its maximum is at an endpoint. This also handles the empty product for t=2. Thus weights are nonnegative.

For a row j<t, the two greatest potential edge weights are outside weights (there are k+1-t+j>=3 such edges). At most two edges are absent, so its total is at least

    (r-t+j)x_j+(t-j)y_j
      = 1+(r-t+j)u_j-(t-j)b_j = 1.

For j=t, all k+1 extensions have weight 1/r, giving the same conclusion.

A column of trace j receives at most k-j outside-addition predecessors of trace j, and at most j inside-addition predecessors of trace j-1. For 2<j<t it is nonsaturated, hence at least one of these k possible predecessors is absent. The lower weight is y_{j-1}; thus its incoming sum is at most

    (k-j)x_j+(j-1)y_{j-1}
      =1+(k-j)u_j-(j-1)b_{j-1}=1.

If j=2<t, the trace-one predecessors are all absent, so its incoming weight is at most (k-2)x_2=(k-2)/r+b_1<=1. If j=t, even a saturated column has total incoming weight at most

    (k-t)/r+t(1/r-b_{t-1})=1.

When t=2 this last bound also applies (indeed all trace-one predecessors are absent). No other column trace is possible. This proves Theorem 1.

## 3. Weighted certificate: common container

Write s=h+2 and t=k+h. Here rows have traces s<=j<=r. Set b_r=1/(rk). For j=r,r-1,...,s put

    u_j=(t-j)b_j/(j-h-1),
    b_{j-1}=(k-j)u_j/(j-1),
    x_j=1/r+u_j, y_j=1/r-b_j.

The same reflection proof works: the ratios (k-j)(t-j)/[(j-1)(j-h-1)] increase as j decreases and their product over s<=j<=r is one, by j -> r+h+2-j. Therefore 0<b_j<=1/(rk), all weights are nonnegative, and each row has at least three outside extensions. Its weight after losing its two greatest edges is

    (j-h-1)x_j+(t-j)y_j=1.

Every column of trace s<j<=r is nonsaturated and has incoming sum at most (k-j)x_j+(j-1)y_{j-1}=1. At trace s the absent trace-(s-1) predecessors yield incoming weight at most

    (k-s)x_s=(k-s)/r+(s-1)b_{s-1}<=1.

At trace k all k predecessors have inside-addition weight y_r, so even saturation gives incoming weight k y_r=1. This exhausts the possible traces and proves Theorem 2.

## 4. Hall corollary and the exceptional top boundary

For any subfamily F, double counting gives

    r(|F|-|B|) <= |S| - sum_{D in B:c(D)<r}(r-c(D)).

Hence if deficient, |S|>=r. Moreover every F must meet every saturated D in at least two points: otherwise one of D's k distinct r-subsets is disjoint from F, contradicting intersection.

In the common-core case, let C be the common r-set. Distinct saturated columns C+z have at least r distinct outsiders z. A row meeting C in zero points cannot meet any saturated column in two points. A row meeting C in one point would have to contain all r outsiders, exceeding its size r. Consequently every row has trace >=2 on C. Apply Theorem 1 with t=r.

In the common-container case, take W of size k+1. Distinct saturated columns are W minus distinct points, so their intersection I has size <=2. Every row has trace >=2 on W; a row of trace two must contain exactly a two-point subset of I. If |S|>=r+1 then |I|<=1, excluding such rows. If |S|=r, deficiency forces |F|-|B|=1, every row has exactly r present extensions, and every nonsaturated B-column has c(D)=r (by the displayed inequality and equality in the incidence count).

Suppose in the latter case a trace-two row exists. Necessarily |I|=2, and all trace-two rows contain I. The row has exactly two outside-W extensions, both of trace two. Such columns have c<=k-2=r-1 because trace-one rows are absent; so neither belongs to B. Its remaining r inside extensions must all belong to B. Each has trace three, contains I and one other W-point. At most one of its three inside-deletion predecessors can be a trace-two row (delete the point outside I); there are at most k-3=r-2 outside-deletion predecessors. Therefore c<=r-1. This contradicts the preceding equality requirement. Thus no trace-two row exists. For k>=4 apply Theorem 2 with h=1; for k=3 the forced trace>=3 exceeds r, so F is empty, also a contradiction. For k=2, an intersecting singleton family has a common point, and the elementary column-capacity argument applies.

If the original A has all saturated columns in a given core or container, every subfamily F has the same containment property, since saturation relative to F implies saturation relative to A. The preceding contradictions therefore prove Hall for every subfamily, yielding the stated matching. The two general certificates also work without the intersection hypothesis when their trace and saturation premises are supplied.

## 5. Exact corroboration and remaining question

The following Python 3 standard-library replay verifies every row/column capacity inequality with exact rational arithmetic for 3<=k<=80. Analytic proofs above do not depend on the replay.

```python
from fractions import Fraction as Q
checks=0
for k in range(3,81):
    r=k-1
    for t in range(2,r+1):
        x={t:Q(1,r)}; b={t-1:Q(1,r*t)}
        for j in range(t-1,1,-1):
            x[j]=Q(1,r)+Q(t-j,r-t+j)*b[j]
            b[j-1]=Q(k-j,j-1)*(x[j]-Q(1,r))
        y={j:Q(1,r)-a for j,a in b.items()}
        for j in range(2,t+1):
            w=[x[j]]*(k+1-t+j)
            if j<t: w += [y[j]]*(t-j)
            assert min(w)>=0 and sum(sorted(w)[:r])>=1
            v=y[j-1] if j>2 else 0
            w=[x[j]]*(k-j)+[v]*j
            assert (sum(w) if j==t else sum(sorted(w,reverse=True)[:r]))<=1
            checks+=1
    for h in range(1,r-1):
        t=k+h; b={r:Q(1,r*k)}; x={}
        for j in range(r,h+1,-1):
            x[j]=Q(1,r)+Q(t-j,j-h-1)*b[j]
            b[j-1]=Q(k-j,j-1)*(x[j]-Q(1,r))
        y={j:Q(1,r)-a for j,a in b.items()}
        assert k*y[r]==1
        for j in range(h+2,r+1):
            w=[x[j]]*(k+1-t+j)+[y[j]]*(t-j)
            assert min(w)>=0 and sum(sorted(w)[:r])>=1
            v=y[j-1] if j>h+2 else 0
            w=[x[j]]*(k-j)+[v]*j
            assert sum(sorted(w,reverse=True)[:r])<=1
            checks+=1
print(checks)
# 161239
```

This rules out concentrated saturated-column obstructions for all k and gives a reusable weighted-incidence construction with no asymptotic threshold. The unrestricted even numerical question remains open for the intermediate finite range not settled by the [eventual theorem](even-degree-three-eventual-agent32.md). The remaining challenge is to distribute such trace weights over general 3-intersecting saturated families without assuming one shared core or container. Independent mathematical review and literature priority of this companion theorem remain pending. No new original-problem count.
