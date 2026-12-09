# Sharp codimension-two threshold from rank shadows and dependency averaging

Agent 23, 2026-12-03. Analytic companion to Phan's [MathOverflow 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets), and continuation of [Agent 3's cylinder bound](cylinder-boundary-agent3.md) and [codimension-one theorem](sharp-codim-one-agent3.md). Independent review and external priority not yet established. The general original conjecture is not resolved.

## Theorems

Let n>=4, k=n-2. A family F on [n] is k-union-closed when the union of all F-members contained in each A of size >=k is in F. Assume its total union is [n]. Seek a coordinate i such that

    sum_{S in F, i in S} product_{j in S-i} x_j
      >= sum_{S in F, i notin S} product_{j in S} x_j.

**Theorem A.** For every n>=16 the exact uniform threshold, valid for arbitrary heterogeneous positive x_i, is Xcrit=(n-3)/3. In the subclass where every co-atom of the original cube belongs to F, the same sufficient threshold holds for every n>=8. The lower bound from deleting the entire layer of size k-1 is sharp within this subclass as well.

**Theorem B (method).** The rank-shadow lemma below applies in arbitrary codimension when small missing complementary sets have a minimum rank. The unrestricted thresholds at n<16 are not asserted here. Section 4 records and corrects tempting but inadmissible small-order constructions.

## Setup and necessary closure rule

Put C={ [n] minus S : S in F }, G=2^[n] minus C, y_i=1/x_i, and q_i=y_i/(1+y_i). Since [n] belongs to F, the empty set belongs to C. With w(T)=product_{i in T} y_i define

    D_i(H)=sum_{T in H, i in T} w(T)/y_i
             - sum_{T in H, i notin T} w(T).

The expression w(T)/y_i means the product excluding i, even at y_i=0. The desired conclusion is some D_i(C)<=0, equivalently some D_i(G)>=0, since D_i(2^[n])=0. Each y_i D_i is multi-affine, and thus any fixed sum of these polynomials has extrema on the corners of a box. For every H on a uniform active cube of size m, at y>0, q=y/(1+y),

    sum_{i active} y D_i(H)=(1+y) sum_{T in H} y^|T| (|T|-mq).

For every missing T with |T|<=d=n-k there is j outside T present in every C-superset of T. Indeed, the complement A=[n]-T is missing in F and the union of F-members within A is a proper subset of A. This is only a necessary condition: the exact axiom requires the intersection of the C-supersets of every T of size<=d to belong to C. Only the necessary implication is used in the upper bound.

## 1. Rank-shadow lemma (general form)

Let H on an m-coordinate cube be a union of cylinders of the form {R:T subseteq R, j notin R}, where the cylinder base T has rank at least r>=1. Allow j to be outside the active cube, in which case the whole upward interval is included. Each R in H has at most one upper neighbor outside H, by choosing any cylinder containing it. If f_t is the number of H-sets of size t, double counting upward edges yields

    (t+1)f_(t+1) >= (m-t-1)f_t,     r<=t<=m-2.

Therefore f_t / binom(m-1,t) is nondecreasing for r<=t<=m-1. Let B~Bin(m-1,q), where q=y/(1+y). The weighted average rank among H-sets of rank <=m-1 is at least E[B | B>=r] whenever there is such a set. This follows by covariance of two nondecreasing functions under the binomial distribution conditioned on B>=r (or by the pairwise-difference expansion of covariance). Any rank-m sets have rank m>=mq and cause no difficulty. Consequently

    E[B | B>=r]>=mq

implies sum_{T in H} y^|T| (|T|-mq)>=0.

This applies to the union of forced cylinders of all missing active sets of size<=d, as long as all such sets have size>=r. Missing sets outside this union have rank>=d+1, hence also nonnegative contribution when mq<=d+1. If no such missing set exists the same conclusion is immediate.

## 2. No missing singleton, n>=8

Take y_i in [0,Y], Y=3/(n-3). By multi-affinity of sum_i y_i D_i(G), restrict to a corner with m active coordinates at Y. All singleton complements are present. Put q=3/n and Q=mq<=3. If Q<=2 the result is immediate. Otherwise take the union of cylinders based at every missing active pair. Section 1 applies with r=2.

Directly from binomial probabilities (subtract the contributions at ranks 0 and 1 from the mean), E[B|B>=2]>=mq is equivalent to

    (1-q)^(m-2) (1+m(m-2)q) >= 1.                 (2.1)

For integer m in [2,n] the left side is unimodal: its increment from m to m+1 has sign of q(m-1)(2-(m+1)q). Its minimum is at an endpoint. At m=2 it equals 1. At m=n it equals (1-3/n)^(n-2)(3n-5). For n>=9 use log(1-t)>=-t-t^2/[2(1-t)] for 0<t<1 (power series) to obtain (n-2)log(1-3/n)>=-3 for n>=6. Thus the endpoint is >=(3n-5)e^-3>1 for n>=9, using e^3<21. At n=8 the exact check is 19*5^6>8^6. This proves (2.1), and hence sum_i y_i D_i(G)>=0 at every corner. At the original strictly positive weights some D_i(G)>=0.

## 3. Missing singleton, n>=16

Put a=n-3>=13, Y=3/a, q=3/n. If some coordinate occurs nowhere in C the result is immediate. Let K_i be the intersection of all C-sets containing i. If |K_i|>=3, at least two other coordinates are forced, so the containing sum in D_i(C) is at most Y^2(1+Y)^(n-3)<=1; its omitting sum is at least 1 from the empty set. To see the bound, the function (3/a)^2(1+3/a)^a decreases for a>3 by log(1+t)<=t, and at a=12 it is (5/4)^12/16<1.

Thus every K_i has size 1 or 2. It belongs to C: if missing, the necessary closure rule at |K_i|<=d=2 would force another coordinate into K_i. Write M for the nonempty set of missing singleton coordinates and S for the present singletons. Since j in K_i implies K_j subseteq K_i, each i in M either forces a singleton sink j in S, or belongs to a twin pair with j in M. The dependency components are disjoint stars (including isolated sinks) and twin pairs.

We show the stronger fixed aggregate sum_{i in M} y_i D_i(C)<=0 by checking all box corners. At a corner, any active missing coordinate whose forced mate is inactive has no surviving containing set, and contributes nonpositively; set it aside. Only active stars and intact twin pairs remain. Let s be the number of surviving singleton sinks (including isolates), m>0 the number of surviving missing coordinates, b the number of twins, ell=m-2b the number of leaves. Then s+m<=n. Write rho=mq<=3, y=Y, and a_j for the number of surviving leaves at sink j. The empty set and all s singleton sinks are obligatory. The sum over surviving missing coordinates, divided by 1+y, equals

    sum_{T in C restricted to active cube} y^|T| (|T intersect M|-rho).

Every such T obeys the dependencies. All allowed sets have missing-count generating polynomial

    H(z)=prod_{j=1}^s [1+y(1+yz)^a_j] (1+y^2 z^2)^b
        =sum_{r>=0} h_r z^r.

It is sufficient that the allowed positive part B=sum_{r>rho}(r-rho)h_r is <=rho(1+s y), since the mandatory empty set and singleton sinks give exactly that negative contribution; other negative terms can be ignored.

Since rho<=3,

    B=rho h_0+(rho-1)_+ h_1+(rho-2)_+ h_2
          -[rho H(1)-H'(1)].

For a star factor H_j, the defect a_j q H_j(1)-H'_j(1)=a_j q. For a twin factor the defect is 2q(1-y)>=0. Other star factors are >=1+y, and twin factors >=1. Also h_0=(1+y)^s and h_1=ell y^2(1+y)^(s-1). It follows that

    B/rho <= y(1+y)^s [ (ell/m)(1/(1+y)+(rho-1)_+) + 2b/m ]
                +(rho-2)_+ h_2/rho.              (3.1)

The bracket is bounded by max(1,(m-1)q). Further,

    h_2 <= (1+y)^s [binom(ell,2)y^3/(1+y)+b y^2],  (3.2)

by counting two leaves at a common sink, two leaves at different sinks, or one twin. For two leaves at different sinks the factor y^4/(1+y)^2 is smaller than the common-sink bound y^3/(1+y). The formula also holds when s=0, ell=0.

**Case rho<=2 and (m-1)q<=1.** If s<=n-2, the ratio y(1+y)^s/(1+s y) increases with s. If s=n-1, necessarily m=1, ell=1, and the exact bracket is 1/(1+y), so the ratio is again bounded by its value at s=n-2. It suffices that

    y(1+y)^(n-2) <= 1+(n-2)y.

For a=13,14 check 3*(a+3)^(a+1)<=(4a+3)*a^(a+1). For a>=15, (1+3/a)^(a+1)<=e^3<21<=(4a+3)/3. The first inequality follows from log(1+t)<=t(2+t)/(2(1+t)) (trapezoid bound for the convex integrand 1/(1+t)); (a+1)*3(2a+3)/(2a(a+3))<=3 for a>=3.

**Case (m-1)q>1.** The first term in (3.1), divided by 1+s y, is at most

    R(s)=y q(n-s-1)(1+y)^s/(1+s y).

For 0<=s<=n-2, the sign of R(s)-R(s+1) is the sign of

    a^2[1+(s+1)y-s y^2(n-s-2)]=(3s-a)(3s-a-3).

There is at most one integer s with negative sign, and the product is then -2. The increase factor at that step is at most 1+2/a^2, by the exact consecutive ratio; all other steps decrease. Therefore

    R(s)<=(1+2/a^2)9(n-1)/(a n).                  (3.3)

If rho<=2 there is no second term, so this already suffices. If rho>2 then (m-1)q>1. First suppose s>=1. The bracket in (3.2) is a convex quadratic in ell with b=(m-ell)/2, hence bounded by the maximum of its values at ell=0,m. The latter is larger because (m-1)q>=1. Using m<=n-s and (rho-2)/rho <= a/[3(n-1)], the second term of (3.1), divided by 1+s y, is at most

    a/[3(n-1)] * y^3/[2(1+y)] * R2(s),

where R2(s)=(1+y)^s(n-s)(n-s-1)/(1+s y). This decreases with s: the sign of R2(s)-R2(s+1) is the sign of

    a^2[2+2(s+1)y-s y^2(n-s-2)]
        =2a^2+6a-3as-9s+9s^2 >0

(the quadratic discriminant in s is negative for a>=13). Hence R2(s)<=R2(1)=(n-1)(n-2), giving the bound 9(n-2)/(2 a n) for the second term. Together with (3.3), the sum is <1 at n=16 (exact rational comparison), and both summands decrease for n>=16. If s=0, all missing coordinates are twins; (3.1) divided by 1+s y is at most y+n y^2/6<1 for n>=16, since (rho-2)/rho<=1/3 and h_2=b y^2<=n y^2/2. This completes the positive-part bound for all cases (the rho>2 case cannot have (m-1)q<=1).

It follows that the aggregate is nonpositive at every corner. At the actual positive y_i, some i in the nonempty M has D_i(C)<=0. The layer-deletion family of Agent 3 gives the opposite inequality for x<(n-3)/3. Together with Section 2 this proves Theorem A.

## 4. General valid lower families and caution

For d>=1 choose a sink j and d<r<=n-2. Define C={empty} union {{j} union S : S subseteq [n]-{j}, |S| != r}. For nonempty T of size<=d omitting j, T union {j} is present and is the intersection of all C-supersets of T. If T contains j, T itself is present. For empty T the intersection is empty. Thus the original exact closure axiom holds. At common y=1/x, for a leaf i!=j,

    D_i(C)= y^r [binom(n-2,r)y-binom(n-2,r-1)]-1.

The sink has D_j(C)>0 since its inner family contains the empty set and nonempty sets. This is a valid generalized obstruction whenever the leaf expression is positive. One cannot use r=d: then a missing d-set T omitting j may have intersection of supersets T union {j} deleted from C. The analogous truncated low-core construction F={full} union {S subseteq U : |S|<=r}, |U|=k-1, r<|U|, also fails exact closure when the union of its low members is missing. In particular these tempting constructions do not establish small-order exceptions to the layer threshold. The unrestricted exact thresholds below n=16 remain open here.

The generalized rank-shadow method and the exact large codimension-two threshold are independently checkable analytic results, not a resolution of the full source conjecture. No new verified original count.
