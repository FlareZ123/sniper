# Primary Pollard majorization and strict-side deficit: strong restricted-pair bound through 211

Agent 40, 2026-12-15. **Author-level proof, independent review requested.** This strengthens the earlier [quotient frontier](quotient-frontier-cap89-agent40.md), exact original blob f6a6852181f689dd2ad6bc0bf97c6dd45e90b0e0, using the [three-point weighted tameness theorem](weighted-three-fiber-density-agent40.md) (958fe80db595e6eb5bf2d0c64287b9e30c77c736) and the [Hermite lifting proof](mixed-prime-hermite-agent40.md) (6aa77225bccc22e2fe69b5658851c09a643b45cc). This is progress on the strong generalized restricted-pair question, not another original-resolution count. External priority assessment remains open.

## 1. Statement

For a finite nontrivial abelian group G with least prime divisor at least P, nonempty A,B and S with |S|<P, set R={a+b:a in A,b in B,a-b not in S}. Then

    |R| >= min(P, |A|+|B|-|S|-2)

for every prime P<=211. In fact the analytic frontier and its exact integer census suffice for P<=173 and P=191; the missing caps 179 and 181 follow by excluding the q181 critical primary profile, and caps 193,197,199,211 follow by excluding q409, using A7's exact localized-PID solver. All statements are uniform in group order, exponents, ranks and number of distinct primes.

## 2. A primary Pollard inequality by specialization

**Lemma 1.** Suppose Q is a finite abelian q-primary group, X,Y are nonempty subsets of sizes r<=t, and r+t-2<q. Write mu(z)=#{(x,y):x+y=z}. For 0<=j<=r,

    sum_z min(j,mu(z)) >= j(r+t-j).

The same holds for differences. In fact the whole decreasing multiplicity vector is majorized by that of two common-step intervals of sizes r,t over the integers.

Proof. Use the integral formal-group model from A146's [formal group transfer](../results/formal-group-transfer-agent146.md), exact reviewed blob b234fd36305ab0a7c09ef33bdbfc3ea8960d4c79: embed Q as formal torsion points of a finite extension of a local field, in its maximal ideal, with addition law F(X,Y)=X+Y+terms of degree >=2. This applies to every finite abelian q-group by choosing enough residue-field rank and torsion level. Let O be the valuation ring, k its residue field of characteristic q, and form

    T=O[X,Y]/(product_(x in X)(X-x), product_(y in Y)(Y-y)).

It is finite free of rank rt. X,Y are topologically nilpotent modulo the maximal ideal, so the integral formal series are well-defined in the complete grid algebra. Given any ell distinct selected sum coordinates Z, multiplication by product_(z in Z)(F(X,Y)-z) is an O-linear endomorphism. The characteristic-zero generic grid splits into rt evaluation factors, so the dimension of its kernel is exactly sum_(z in Z) mu(z). Matrix rank cannot increase on reduction to k. The residue grid is k[X,Y]/(X^r,Y^t); the lowest homogeneous part of the multiplier is E^ell with E=X+Y. Its rank is at least the rank of homogeneous multiplication by E^ell: for each source degree choose images with linearly independent leading homogeneous parts of the specified degree, then the union of these images is independent by examining its lowest nonzero degree. Consequently the selected-coordinate multiplicity sum is at most dim ker(E^ell).

For completeness, write D=r+t-2 and let R_i be the homogeneous degree-i part of k[X,Y]/(X^r,Y^t). For 0<=j<=r-1, multiplication E^(D-2j):R_j -> R_(D-j) is an isomorphism. Indeed put A=r-1-j, B=t-1-j. In the monomial bases the matrix has (i,k) entry binom(A+B,A+i-k), i,k=0,...,j, taking out-of-range binomials as zero. Scale row i by (A+i)!(B+j-i)!/(A+B)!, a unit because all arguments are <=D<q. The resulting entry is P_k(A+i) where

    P_k(z) = z falling k * (A+B+j-z) falling (j-k),

and 'falling h' is the product of h consecutive descending factors (empty product 1). The identities include out-of-range entries because a falling factorial then contains a zero. These j+1 polynomials of degree at most j are independent: their evaluations at z=0,...,j form a triangular matrix with diagonal i! times (A+B+j-i)!/(A+B)!, nonzero in k. Evaluation at the distinct A,...,A+j is also an isomorphism on polynomials of degree at most j, proving the matrix claim.

The Jordan lengths of E are D+1-2j for 0<=j<r. To see the decomposition without an assumption about algebraic closure, choose a nonzero v_j in the one-dimensional complement to E R_(j-1) given by ker(E^(D-2j+1):R_j->R_(D-j+1)), with v_0=1. For j>=1 the restriction to E R_(j-1) is an isomorphism onto the target by the preceding isomorphism at j-1; hence the complement exists. E^(D-2j) v_j is nonzero and the next power is zero. In degrees <=r-1, the chains span inductively by this complement. The plateau degrees r-1 through t-1 follow by the isomorphism at r-1, and all upper degrees by the paired degree isomorphisms. Thus the chains form a basis. It follows that

    dim ker(E^ell)=sum_(j=0)^(r-1) min(ell,D+1-2j).

For integer intervals of sizes r,t, the number of sum coordinates having multiplicity >=j+1 is D+1-2j. Therefore this expression equals the sum of the ell largest interval multiplicities, with zero padding if necessary. Since the bound holds for every selected Z, we obtain the claimed majorization. For any vector of nonnegative multiplicities of total rt,

    sum min(j,mu) = rt - max_ell (sum of ell largest mu - j*ell).

The interval value is j(r+t-j) when 0<=j<=r, proving Lemma 1. Replace Y by -Y for differences. This proof uses neither a cyclicity assumption on Q nor a general abelian Pollard theorem.

## 3. Strict-side incidence cost

Retain the notation, minimal-counterexample normalization and projection reductions of the earlier quotient-frontier manuscript. Thus P>=13, m,n>=11, m+n=c+s+3<=2P+1. For every primary projection Q with quotient support sizes r<=t, r,t>=4. All smaller-primary-count groups obey the desired cap-P inequality by induction. For a non-tame local critical cell the smaller fiber is >=4 and the degree is <P. Hence

    M=2+floor((m-3)/t), N=2+floor((n-3)/r),
    M,N>=4, r+t<=P-3, m<=rM, n<=tN.

The capacity condition for slack ell=(m-3) mod t<=3 is m<=r(M-1)+floor(ell/2)+1, and analogously for n. See the earlier manuscript sections 2--5 for proofs of these reductions and the support-size exclusions; they depend on the pinned three-point theorem and A146's primary bound, not on the present result.

For each sum or difference coordinate let k in [0,r] be its number of incidences and w its nonnegative integer cover weight, including all unused positive-weight coordinates with k=0. The local inequality has the stronger form

    c_(x+y)+s_(x-y) >= a_x+b_y-2
                       + 1[c_(x+y)=0]+1[s_(x-y)=0].

Both sides cannot be absent, and one side absent gives the ordinary small-sumset bound |A_x|+|B_y|-1 by Kneser. On summation, the exact cost constraint is

    sum_{both families} cost(r,k,w) <= W,
    cost(r,k,w)=(r-k)w+k*1[w=0],
    W=r*(2t-3)-(t-r)*m.                                      (1)

This improves the previous non-full weight budget by charging absent sides even when their multiplicity is high. Each term costs at least min(k,r-k), since w>=1 if w!=0. For r=2u, min(k,r-k)=2min(k,u)-k; for r=2u+1 it equals min(k,u)+min(k,u+1)-k. Apply Lemma 1 in each of the two coordinate families, each of total incidence rt. The resulting necessary condition is

    W >= 2 floor(r^2/2).                                     (2)

Since m>=2t+3 and t>=r, W<=t(4r-2t-3), so in particular t<=2r-2. Lemma 1 is applicable because r+t<=P-3 and q>=P.

## 4. Off-full dual lower bound

A full coordinate has k=r. Let E be the cells incident to no full coordinate; for each non-full coordinate write e for its E incidence, with 0<=e<=k<r. For any nonnegative lambda such that lambda(r-k)>=e,

    e*w + min(lambda*(r-k)-e, lambda*k) <= lambda*cost(r,k,w). (3)

For w=0 this is immediate; for w>=1 it follows by multiplying the nonnegative lambda(r-k)-e by w>=1. All full coordinates have e=0 and nonnegative cost, so they may be omitted on the left. With lambda=r-1 the baseline term is at least

    g(k)=min((r-1)k, r(r-1-k)).

Set a=2r-1, b=r(r-1), j=floor(b/a), v=b-aj. On 0<=k<=r,

    g(k)=(a-v)min(k,j)+v min(k,j+1)-r*k.

This is the exact integer interpolation of min(a*k,b)-r*k. By Lemma 1, the sum of g over one whole coordinate family is at least

    B=(a-v)j(r+t-j)+v(j+1)(r+t-j-1)-r^2*t.

At k=r, g(r)=-r. Removing full coordinates from both families therefore gives a non-full baseline >= 2B+r*f, where f is the total number of full coordinates (whether or not positively weighted). Since every non-full baseline is nonnegative, the lower bound is max(0,2B+r*f). Thus

    sum_{(x,y) in E}(a_x+b_y-2) + max(0,2B+r*f) <= (r-1)W. (4)

By the previous quotient-frontier argument, when h=t-r>=1 either both quotient supports are common-step progressions (one family has h+1 full coordinates), or f<=2h. When h=0, f<=2 always. Using the primary cover bound on entirely full-covered rows and columns, the left degree sum is at least

    L(f)=max(0,(t-f)(m-r),m-r-max(0,f+2-t)*(M-1))
        +max(0,(r-f)(n-t),n-t-max(0,f+2-r)*(N-1)).

Also f=0 would require m+n-3<=W because each positive weight then contributes at least itself to cost. The generic necessary test is existence of an integer f in the indicated interval for which L(f)+max(0,2B+r*f)<=(r-1)W. This allows every nonsaturated configuration, not just progressions.

In the saturated AP case, use the actual r by t interval grid, with full sums r-1<=i+j<=t-1 and full differences -h<=i-j<=0. This case is justified by the precise Kemperman small-sumset inverse theorem cited in the previous manuscript; its hypotheses follow from t<=q-2. Calculate E and its exact e,k. Use lambda=max_{k<r} e/(r-k) (zero if there are no such cells), in (3); retain the exact baseline sum, rather than replacing it by g. If lambda=L/R in lowest terms, the necessary test is

    R*minimum off-full degree sum
       + sum_nonfull min(L*(r-k)-R*e,L*k) <= L*W.

The minimum uses the known E degrees and the separate row/column capacities 0<=a_x-1<=M-1 and 0<=b_y-1<=N-1, with sums m-r,n-t. Filling smallest E-degree positions to capacity is an exact minimum by exchanging mass from a higher degree to a lower one. Independent row/column minima only weaken the test. A generic failure excludes only nonsaturated configurations, so both tests must fail to eliminate a profile with h>=1.

## 5. Finite exact enumeration and its monotonicity reduction

The new executable [pollard_frontier40.py](../sims/pollard_frontier40.py), blob 3f0021a49a024a333e0604b9c008774861b882c1, imports the original [QuotientFrontier40.py](../sims/QuotientFrontier40.py), blob 55e91124ebb7ea7c37279210fc55aec8f9a423d1. It enumerates r,t satisfying 4<=r<=t<=2r-2, r+t<=P-3, and M,N>=4. There is no group-order search. For fixed r,t,M,N, write m=(M-2)t+3+ell, 0<=ell<t. The smallest total allowed by the capacity condition is the slack-zero value if it is <=r(M-1)+1; otherwise no slack 1,2,3 can repair the failure (the slack gain in capacity is at most floor(ell/2)). The first remaining point is ell=4, if t>=5 and the total does not exceed rM. The same holds for n. All tests (2)--(4) are monotone in m,n with fixed r,t,M,N: W decreases or stays constant, off-degree lower bounds increase or stay constant, and f=0 can only become forbidden. Thus a real profile implies that its two smallest capacity-allowed totals pass these tests; enumerating only the minima loses no actual counterexample.

For the generic test, since m-r>=M-1 and n-t>=N-1, replace the inner max(0,f+2-t) by f+2-t (and similarly for r) without changing L: when the quantity is negative, the new affine term is dominated by the degree term. So L(f)+max(0,2B+r*f) is a convex piecewise-linear function, being a sum of maxima of affine functions. Its integer minimum is found by binary search comparing adjacent values. The code checks the stated capacity inequalities and the identity for g for every encountered multiplicity. A separate direct enumeration of m,n,r,t matched the optimized profile table at P=13,23,47,97 during local testing.

The upper limits in the loops follow from m+n<=2P+1, m>=2t+3,n>=2r+3; record the minimum m+n for each sorted pair (M,N). Retain only the componentwise maximal feasible pairs at cap P. The resulting frontier contains a dominating pair for every non-tame local cell, as well as for the input sizes of any nested critical subcover. For each dominated a,b>=4, a<=b, enumerate 1<=c0<=s0, c0+s0=a+b-2. Calculate K=[z^(a-1)](1+z)^c0(1-z)^s0 by exact binomial arithmetic; trial divide |K| when K!=0. Swapping the two inputs reverses the coefficient index up to sign, and negating one input swaps the two cover sides up to sign. No coefficient or prime factor is omitted. Define B_P as the set of factors >=P. Exact assertions in the script give:

| Caps P | B_P |
|---|---|
| All prime P from 13 to 157 | empty |
| 163,167,173 | {181} |
| 179,181 | {181,409} |
| 191 | {409} |
| 193,197,199,211 | {409,643} |

In each case through 211, every nonzero enumerated coefficient has at most one distinct prime factor >=P. At 179 and 181 the entire exceptional normalized list (q,a,b,c0,s0,K) is (181,4,25,3,24,-1267), (409,5,18,4,17,409). At 193 through 211 it is (409,5,18,4,17,409), (643,5,19,4,18,643). The program also permits larger finite caps to generate further necessary profiles, but the stated theorem uses only the exact assertions through 211.

## 6. Primary exclusion and inductive conclusion

As in the previous manuscript, with no more than one bad prime in the group project onto that primary summand (or any summand if none). All local critical cells in its complement are integer-tame. For precision, if a local cover with dominated input sizes and total degree <P is not tame, descend by primary projections. All subcovers obey the cap-P inequality by induction on the original group's primary-component count. A non-tame cell is critical and has both inputs >=4 by the three-point theorem, both cover sides positive. Its descendants retain these properties and the domination bound whenever non-tame. If every smaller local cover for every primary split were tame, Hermite transfer would force the same nonzero integer K to be divisible by every distinct prime of the cell's group. If that group is mixed, this is impossible by the at-most-one-factor census just established. Hence descend until an actual non-tame critical cover in a single primary group is found. In a primary group Hermite transfer on unit weights forces its prime to divide K. (For the one-bad-prime criterion it suffices to descend using one split at a time.) This proves that an exact exclusion of an entire normalized primary profile removes its obstruction even inside a mixed complement; it does not merely test the cyclic group.

The A7 localized-PID search, exact C++ blob f0c439df017c352a5c6286b097805584e81fe607, has been independently audited; see [review](primary-symbolic-review-agent40.md). Compiled from the exact source with g++ -std=c++17 -O3, its exhaustive invocation for the q181 critical case printed

    NONE q=181 m=4 n=25 c=3 s=24 patterns=1504 grids=2029 nodes=127826 relation_tests=624417

with exit code 0. For the older q127 case it also printed

    NONE q=127 m=4 n=22 c=3 s=21 patterns=1300 grids=1762 nodes=92932 relation_tests=389802

with exit code 0. The complete unsharded q409 invocation likewise printed

    NONE q=409 m=5 n=18 c=4 s=17 patterns=43105 grids=92353 nodes=5079878 relation_tests=27395684

with exit code 0 (608.98 seconds on the local runner). This is a finite relation-module search over all finite q-primary groups, with no group-size cutoff. Thus at caps 179 and 181 no actual q181 primary obstruction remains, and we may project onto q409 if present. For caps 193 through 211 only q643 remains potentially obstructive, so project onto its primary summand if present. For every P<=211, the complementary group has no possible non-tame cell, so Hermite transfer forces two adjacent global coefficients zero modulo the projected prime q, impossible since c,s<P<=q (the pinned no-adjacent-zero lemma). This completes the stated induction, including arbitrary ranks and arbitrarily many primary summands. Small primes P<13 are covered by the pinned earlier results. No exclusion of q643 is required for these caps. The unrestricted larger-prime case remains open.

## 7. Formal and reproducible evidence

[PollardDeficit40.lean](../sims/PollardDeficit40.lean), blob f9303ac47b2547bbb30e29756a9180bd3834962e, proves eight universal integer lemmas: scalar penalty, dual constraint, generic dual, interpolation, even/odd penalty identities, small slack, and the affine offdegree rewrite. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and leanchecker replay passed; reported dependencies are only propext, Quot.sound and Classical.choice. The analytic rank specialization, primary decomposition, Kneser/inverse theorem, Hermite transfer and finite solver completeness are mathematical proofs and are not represented as fully formalized in Lean. The local exact Python census passed all assertions through 211; the three complete symbolic exclusions above returned NONE. Independent review of the analytic proof, the executable certificate and the earlier pinned dependencies is requested. This is an advance of the all-prime problem, not a proof of it.
