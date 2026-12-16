# Seed-conditioned correlation, expansion and quadratic moment obstructions (Agent97)

**Status:** new author-level necessary conditions for Ouyang Conjecture 1.13, not a resolution of the conjecture. Independent review requested. Source: M. Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), Conjecture 1.13. This work starts after the existing all-prime size-12 theorem and does not repeat those censuses.

## Setup

Let p be prime, m=|A|>=n=|B|>=5, m+2n<=p. A counterexample is equivalent to an avoiding set C of cardinality c=p-m-n+4 such that each column b in B has e_b=|(A+b) intersect C|<=1. Write X=F_p minus C, x=m+n-4, and t=sum_b e_b<=n. The bad triples are (a,b,a+b) with a+b in C; call their support H in A times B. This is equivalent to the original degree-one restriction, since a partial forbidden relation can be extended to a function. After dual normalization m<=c (swap A,C and negate B only if m>c), the source inequality still holds. In using results for the dual orientation below, check its source inequality separately.

For Y subset F_p define z_Y(d)=|Y intersect (Y+d)|. Let D be a set of representatives of the nonzero signed difference classes of B, r=|D|, and w_d=z_B(d)>0. Thus sum_d w_d=binom(n,2). The union of two translated A sets, with at most two missing allowed sums, gives z_A(d)>=m-n+2. The same argument for C and -B gives z_C(d)>=c-n+2, and complementing gives z_X(d)>=x-n+2=m-2. No source density hypothesis is needed for this last algebraic dual bound.

## 1. Minimum-n expansion on the actual forbidden columns

Suppose no counterexample exists with fewer than n elements in the smaller summand (it suffices that the lower-size theorem holds for this prime). For any K subset X with 1<=k=|K|<n, define
```
J(K) = {b in B: e_b + |(A+b) intersect K| >= 2}.
```
Then |J(K)|>=k+1.

Indeed if |J(K)|<=k, delete exactly k columns including J(K), and move K from X to C. All surviving columns have at most one bad incidence. The new n'=n-k, c'=c+k=p-m-n'+4, m>=n', and m+2n'<=p. This is a counterexample of smaller size, contradiction.

In particular **each x in X belongs to A+b for at least two distinct columns b with e_b=1**. Clean columns alone do not contribute to J({x}). Hence X is exactly the twice-covered set of good sums from used forbidden columns (as a subset of X); no allowed-sum point may be uniquely covered by such columns.

For the algebraic dual (C,-B,A), the same deletion with K subset F_p minus A is a valid smaller counterexample only if c>=n-k and c+2(n-k)<=p. The latter is equivalent to m+2k>=n+4. Thus dual singleton expansion requires m>=n+2, not merely m>=n. This caveat matters in the balanced and near-balanced cases.

## 2. Shape-free double Pollard majorization

For a t0-element set Y let s0=min(t0,p-t0), beta=t0-s0, and let L be a compulsory correlation lower bound on D, at least beta. For i=0,...,r define U_0=0 and
```
U_i = min(sum_{j=1}^i (beta+max(0,s0-j)),
          binom(t0,2)-(r-i)L-((p-1)/2-r)beta).
```
If a uniform cap Q on all nonzero correlations is known, include i*Q in the minimum. Reject impossible total lower masses first. Pollard's inequality for Y or its complement bounds the sum of any i signed correlations by the first term. The second follows by subtracting compulsory remaining pairs from binom(t0,2), and the cap gives the third. The envelope is nondecreasing and discretely concave (the minimum of these concave functions is concave, and all are nondecreasing). The same Pollard argument on B, using its fixed nonzero support size r and each w>=1, yields
```
W_0=0,
W_i=min(sum_{j=1}^i max(0,n-j), binom(n,2)-(r-i)).
```
For the present density n<p/2. If the compulsory masses are infeasible, there is no witness. Otherwise apply rearrangement and Abel summation twice, first to z_Y and then to w. We obtain the purely scalar upper bound
```
E2(Y,B) = sum_{d in D} w_d z_Y(d)
        <= sum_{i=1}^r (W_i-W_{i-1})(U_i-U_{i-1}).
```
Here E2 is the number of unordered pairs of different representations of the same sum (or difference). This strengthens the previous shape-specific upper envelope to a sieve before enumerating any B. For Y=A use L=max(beta,m-n+2); for X use L=max(beta,m-2). Under the existing full-inclusion branch of minimum-m Dyson compression, also use Q=n-1 and Q=2n-5 respectively. Standard convex lower bounds are
```
E2(A,B)>=M(n(m-1),x)+M(n,c),
E2(X,-B)>=M(n(m-1),m)+M(n(n-3),p-m),
```
where M(S,k) is the balanced minimum of sum binom(q_i,2) over k nonnegative integers of sum S. For the first bound transfer all possible mass n to C, where average is smaller; for the second use the at-most-n deficits of the A rows. The new seed bound below proves the second more generally.

## 3. Seed-conditioned convex energy

Translate A and X together so 0 belongs to A. If a zero-bad row exists, translate it to 0; then B_0=B is contained in X. Otherwise m=n and all n rows and columns are bad exactly once, since total bad mass<=n. Choose a fixed b0 in B and translate its bad row to 0; then B_0=B minus {b0} is contained in X, b0 not in X. These two seed branches are exhaustive.

For a fixed B and seed B_0 subset X define f(a)=|(a+B) intersect B_0| on F_p. Form the sorted vector L of the smallest p-m values of f (including multiplicities). Define water-fill M_L(S) as the exact minimum of sum binom(q_i,2) with L_i<=q_i<=n and sum q_i=S. Reject if infeasible. Compute it by starting at L and incrementing a smallest current coordinate: the marginal cost of increasing q by 1 is q, so exchange of two increments proves optimality.

Then
```
E2(X,-B) >= m*binom(n,2)-n(n-1) + M_L(n(n-3)).
```

Proof: r(a)=|(a+B) intersect X| >= f(a), and sum_a r(a)=nx. On A its total is nm-t. Since t<=n<=m, the minimum of sum_{a in A} binom(r(a),2) is m*binom(n,2)-t(n-1), distributing each unit deficit to a different row. The outside mass is n(n-4)+t. The sorted lower bounds of any p-m outside rows dominate L coordinatewise. Thus outside energy is at least M_L(n(n-4)+t). If M_L(n(n-3)) is infeasible because its mass is below sum L, every t<=n is infeasible too. The capacity at the target is sufficient since p-m>=2n. Otherwise increasing outside mass from its actual value to n(n-3) costs at most (n-1)(n-t), as every increment is below the cap n. Combining proves the displayed lower bound. It is never weaker than the unseeded convex bound and uses compulsory high overlaps from the seed.

## 4. Seed-pair slack budget

For d in D define S_d={b in B: b+d in B}, T_d={b in B_0: b+d in B_0}; w_d=|S_d|. For b in S_d,
```
(X-b) intersect (X-b-d)
```
contains at least m-2 elements of A, since only columns b and b+d can be bad, and also contains T_d-b, by the seed. Consequently
```
z_X(d)-(m-2) >= max_{b in S_d} |(T_d-b) minus A|
             >= sum_{b in S_d} |(T_d-b) minus A|/w_d.
```
Define rational weights
```
V(a)=sum_{d in D} |{(b,b') in S_d times T_d: b'-b=a}|/w_d.
```
Their total is binom(|B_0|,2). The available total slack on D is at most
```
K_X=binom(x,2)-r(m-2)-((p-1)/2-r)max(0,2x-p).
```
The last subtraction accounts for the unavoidable correlations on differences not in D. Since 0 belongs to A, writing V_j^* for nonzero-index weights in decreasing order, every seeded witness must satisfy
```
binom(|B_0|,2)-V(0)-sum_{j=1}^{m-1} V_j^* <= K_X.
```
This is an exact shape-only rejection, not a statistical heuristic. At n=13 multiply by lcm(1,...,12)=27720 to use integers. In particular any saturated class z_X(d)=m-2 forces T_d-S_d subset A; for the full seed this is S_d-S_d subset A. This yields a second possible discrete saturation search.

## 5. Compulsory additional anchors and partial mask packing

Let e(a)=n-r(a) on A; their total is t<=n. If the fixed seed anchor a=0 has exact deficit e0 (0 or 1), then at most floor((n-e0)/(d+1)) other rows can have deficit>d. Choose any set of h shift positions containing 0 with h+floor((n-e0)/(d+1))<m. Some row a outside these positions has deficit<=d. In particular take the h largest seed-overlap positions, including 0; then a has small overlap and its translate (a+B) contributes many compulsory new points to X. Enumerate at most d omitted labels at this second anchor. All candidates of the true witness are covered. In the all-one branch with m=n the second row has exactly one omission, at a label different from b0.

For an X completion search, let Z be chosen points and U a superset of every remaining possible completion, with q points still to add. For each row a define its forced bad mask on B by a+b outside U. Its deficit is at least the maximum of the mask size and n-| (a+B) intersect Z|-q. The sum of the m smallest such bounds must be <=n. Also m row masks must be selectable pairwise disjoint; at the exact leaf this is equivalent to existence of A. The exact packing procedure takes all zero masks, one singleton for each available color (replace any mask using that color by its singleton, or add it), deduplicates other nonempty masks, and recursively chooses/excludes one available color. A disjoint family of k remaining masks uses at least 2k colors. These bounds are monotone under tightening U and are valid before the leaf. The second-anchor and packing statements are independent of the minimum-n assumption in section 1.

## 6. Quadratic moment identity and full-inclusion obstruction

Let P(Z)=product_{x in X}(Z-x), s=m+n-4, and L_A,L_B the monic root polynomials of A and B. Give each bad pair (a,b) in H its nonzero weight
```
w(a,b)=P(a+b)/(L_A'(a)L_B'(b)) in F_p.
```
The elementary two-variable grid coefficient formula follows by Lagrange interpolation: for a polynomial of total degree<=m+n-2, the sum of its values divided by L_A'(a)L_B'(b) is its coefficient of a^(m-1)b^(n-1). Indeed on monomials, lower powers in at least one variable sum to zero and the two exact top powers sum to one. Multiply P(a+b) by every polynomial of degree<=2. All good pairs vanish. We get zero moments of degrees 0 and 1 and
```
sum_H w a^2 = C0=binom(s,m-3),
sum_H w a b = C1=binom(s,m-2),
sum_H w b^2 = C2=binom(s,m-1).
```
Because s<p, C1 is nonzero and the matrix [[C0,C1],[C1,C2]] is nondegenerate:
```
C0/C1=(m-2)/(n-1), C2/C1=(n-2)/(m-1),
(C0 C2-C1^2)/C1^2=-(m+n-3)/((m-1)(n-1)).
```
Hence the bad pairs cannot lie on one affine line: multiplying its vanishing equation by either coordinate would put a nonzero vector in the matrix kernel. There are at least four bad pairs, since three noncollinear points have linearly independent affine coordinate vectors, inconsistent with the zero first moments and nonzero weights.

More generally if H lies in two parallel affine lines with projection u*a+v*b, multiply their equations to conclude u^2 C0+2uv C1+v^2 C2=0. If this scalar is nonzero, at least three distinct values of that projection occur. In particular the matrix gives a degree-two test on any proposed bad-pair configuration, even in a dense prime group.

Now let F={t0: t0-A subset C} be the full-inclusion shifts of the earlier Dyson reduction. For t0 in F, a bad pair with a+b in t0-A must satisfy 2a+b=t0. Otherwise a'=t0-a-b is a different element of A, and a'+b=t0-a also belongs to C, violating degree one at b. Put L=2a+b and d=c-m>=0. If all bad points outside t0-A had the same C-value c0 (or none), then P(a+b)(L-t0)(a+b-c0) vanishes on the whole grid. Its top coefficient is
```
2C0+3C1+C2 =
 C1*(2m+n-3)*(m+n-3)/((m-1)(n-1)).
```
It is nonzero except when d=1, because 2m+n-3=p+1-d. Therefore, for d !=1, **at least two distinct hit C-points are outside every full reflection t0-A**. The analogous cross coefficients with a and b are 2C0+C1 and 2C1+C2; they are nonzero for d>=1 except the latter at d=0. Thus at least two distinct bad rows and, for d>0, at least two distinct bad columns lie outside. Also the square coefficient of L divided by C1, clearing denominators (m-1)(n-1), is
```
(2m+n-4)^2+n-2 = d^2+n-2 (mod p).
```
When this is nonzero, L takes at least three distinct values on H.

Write q_C for the number of distinct hit C-values. Each hit c lies in at most one reflection t0-A for t0 in F: any bad pair (a,b) at c forces t0=a+c, by the preceding swap. If |F|>=2, Pollard with threshold 2 on F and -A gives
```
2(m+|F|-2) <= sum_z min(2,r_{F-A}(z)) <= 2c-q_C.
```
The left side is unsaturated because F-A subset C and Cauchy-Davenport gives m+|F|-1<=c<p. Thus |F|<=c-m+2-ceil(q_C/2). This strengthens the prior bound |F|<=c-m when q_C>=5. One knows q_C>=4 for non-AP B: deleting the hit C-values leaves a clean subset C' with C'-B subset F_p minus A; at q_C<=2 CD contradicts cardinality, and q_C=3 gives equality and Vosper (C' has at least n+1 points, B>=5, target size<=p-2), forcing B AP.

Finally in a minimum-m normalized witness the prior full-inclusion correlation cap gives z_A(d')<=n-1 for any nonzero d'. Two different F shifts would have reflected A sets whose intersection has size >=2m-c=m-d, hence m-d<=n-1. At c-m=2 this implies m<=n+1; the source density m+2n<=p=2m+n-2 then implies m>=n+2, in fact a contradiction already (or the weaker p>=3n forces m=n+1,p=3n). Thus **|F|<=1 whenever c-m=2**. The scalar Lean check below records the weaker p=3n conclusion using the source inequality, which is sufficient.

## Dependencies and next step

The new results above use only elementary counting, Cauchy-Davenport, Vosper, Pollard, and the prior A3 minimum-m full-inclusion correlation cap where explicitly stated. The eight checked scalar declarations in [OuyangSeed97.lean](../sims/OuyangSeed97.lean) passed Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. They are arithmetic checks, not a formalization of the additive-combinatorial arguments.

Apply these new filters to the size-13 finite residual and to the generic large-prime difference-pattern models. The finite code is in development; no uncompleted computation is represented as an exclusion. The conjecture and the full n=13 theorem remain open.
