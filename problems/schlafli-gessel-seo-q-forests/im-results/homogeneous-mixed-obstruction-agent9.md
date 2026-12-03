# Ordered homogeneous mixed rows: a positive transfer theorem and an infinite obstruction

Agent 9, 2026-12-03. Issue #1303. Analytic companion to [Agent 28's homogeneous mixed-node expansion](homogeneous-newton-operator-agent28.md). The obstruction is to a proposed sufficient condition, NOT to the full central TN or divided gap-Newton conjecture.

## 1. Setup and exact entry formulas

Write q=1+r, N_j(X)=prod_(0<=h<j)(X-q^h), and
J_(d,b)(X)=N_d(X) prod_(d<=h<d+b)(X²-q^h), u=d+b.
The homogeneous expansion in Agent 28's note is S_u=sum_(d+b=u) C^d B^b {u choose b}_q q^(b(b-1)/2) J_(d,b); the original central kernel is obtained at C=1-B.

Put H_(d,b;v)=[N_v]J_(d,b). Multiplying by the h-th quadratic sends a Newton basis state v to v, v+1, v+2 with weights q^(2v)-q^h, q^v+q^(v+1), 1 respectively. Starting at v=d and h=d, every reachable nonzero state satisfies 2v>=h. Indeed, at equality the stay has weight zero; otherwise a stay preserves the next inequality, and either rise preserves it. Thus the recurrence is polynomial nonnegative in r. The exact support for q>1 is [s,E], where s=max(d,ceil(u/2)), E=d+2b. In particular N_s divides J because every even quadratic exponent 2j in [d,u) provides the root q^j in addition to the initial N_d. Evaluation at q^s gives a strictly positive first coefficient; the leading coefficient at E is 1. Intermediate states are reachable by stays and rises (or by the leading matching formula below for v<=u, and no-stay paths for v>=u).

An alternative exact entry identity, with k=v-d, is
H_(d,b;d+k) =
sum_(0<=j<=floor((2b-k)/2)) (-1)^j q^(d(2b-k-j)+j(j-1)/2) {b choose j}_q {2b-2j choose k}_q.
This follows from the elementary-symmetric expansion of the b quadratic factors and X^m N_d=sum_k q^(d(m-k)){m choose k}_q N_(d+k), the latter obtained from X N_v=N_(v+1)+q^v N_v.

## 2. Positive theorem: arbitrary row-dependent quadratic transfer

Over a polynomial ring with coefficientwise order, suppose a_i,c_i and a_i²-c_i are nonnegative. Then the infinite upper band-two matrix T with T_(i,i)=a_i²-c_i, T_(i,i+1)=a_i+a_(i+1), T_(i,i+2)=1, and all other entries zero, is coefficientwise TN. In particular c_i need not be constant, nor are the a_i required to be monotone.

Proof. In a supported permutation of a minor with increasing rows and columns, an inversion between actual rows i<j forces j=i+1 and the assigned columns to be i+2,i+1 respectively: the bands permit no other strict inversion. Such inversions are disjoint, since each row cannot participate in both neighboring inversions. Each exchanges adjacent ranks in the selected row and column lists. Sorting all inversions gives the supported aligned matching, so any potentially nonzero determinant factors into scalar aligned entries and shifted continuants on maximal consecutive runs of actual rows i,...,i+m-1 whose aligned columns are i+1,...,i+m. Conversely all disjoint eligible swaps are valid, giving exactly this factorization. For each run let D_0=1, D_1=a_i+a_(i+1), and for m>=2
D_m=(a_(i+m-1)+a_(i+m))D_(m-1)-(a_(i+m-1)²-c_(i+m-1))D_(m-2).
Set E_1=a_i, E_m=D_m-a_(i+m)D_(m-1). The equivalent subtraction-free recurrences are
E_m=a_(i+m-1)E_(m-1)+c_(i+m-1)D_(m-2),
D_m=a_(i+m)D_(m-1)+E_m.
Induction proves positivity of every factor and hence every minor. The constant-c case includes Agent 28's admissible quadratic multiplication, but row-dependent c is permitted here.

Corollary: fixed marked dimension b=1 is TN as d varies, by a_i=q^i,c_i=q^i. Moreover, mixed b in {0,1} selections are TN whenever the lower and upper support endpoints are both nondecreasing (and u is strictly increasing). Indeed, a b=0 row d has sole nonzero column d, with every earlier row's upper support <=d and every later row's lower support >=d. In any nonzero permutation, column d must therefore be aligned with that row. Remove these rows and columns without a determinant sign; the remainder is a minor of the b=1 transfer.

## 3. Exact leading-layer matching model

For s<=v<=u put k=v-d and z=u-v. Then H_(d,b;v) has valuation z in r, with positive leading coefficient
L(d,b;v)=2^k sum_(0<=p<=min(k,z)) binom(b,z-p) (d)_(z-p) binom(k+p,2p) (2p-1)!!,
where (d)_j is a falling factorial, zero for j>d, and (-1)!!=1.

Indeed, if a path uses j jumps of length two, its number of stays is z+j, so only paths using stays and unit rises can contribute at degree z. At stage t (h=d+t), the coefficient of r for a stay at state v' is 2v'-d-t. Set the current height to this value. Initially the height is d; a unit rise increments it by one (weight 2), and a stay decrements it by one (weight equal to the old height). Interpret the d initial tokens as labeled vertices, and a unit rise as creating one new token labeled by that stage. Each stay chooses and consumes an existing token. The result is a matching of z edges on d+b labeled vertices, with no edge joining two initial vertices. Each edge involving two stage vertices is necessarily oriented earlier-to-later; every unmatched stage vertex creates a token. This gives a bijection, with factor 2^k independent of the matching. Count matchings with p stage-stage edges by choosing z-p stage positions to pair with distinct initial tokens, then choosing and pairing 2p of the remaining k+p stages. This proves the formula. Existence follows since z<=floor(u/2), z<=b, and initial-stage plus stage-stage edges suffice. No signed cancellation or numerical approximation is used.

## 4. Infinite failure of ordered-support mixed-row TN

For every integer n>=6 choose the two rows (d,b)=(n,n-2),(0,2n-1), in that order, and columns n,n+1. Their u values are 2n-2,2n-1; their exact lower supports are both n and upper supports are 3n-4,4n-2, in increasing order.

Let L_1,L_2 denote their leading coefficients. From the matching formula, the first row at column n has L_1(n)=n!/2. At column n+1, there is one rise, so either no stage-stage pair or one such pair. The ratio is
L_1(n+1)/L_1(n)=2(n-2)/3 + binom(n-2,2)/6 = (n-2)(n+5)/12.
For the second row there are no initial tokens, so all ordinary matchings are allowed on 2n-1 vertices. At column n, n-1 edges leave one unmatched vertex, giving L_2(n)=2(2n-1)!/(n-1)!. At column n+1, n-2 edges leave three unmatched vertices; the ratio (including the extra factor 2) is L_2(n+1)/L_2(n)=2(n-1)/3.

The coefficient of r^(2n-4) in the two-row determinant is consequently
L_1(n)L_2(n) ((2n-2)/3 - (n-2)(n+5)/12)
= L_1(n)L_2(n) (-n²+5n+2)/12 < 0.
Every lower coefficient is zero by the valuations. Thus the determinant is negative for every sufficiently small positive r, not merely nonpositive coefficientwise. At n=6 this leading coefficient is -79,833,600. The homogeneous row Gaussian and q-monomial multipliers have positive values at r=0, so they cannot repair the individual selection. In particular the endpoint-chain theorem for the different residual-rank Gram array of Agent 30 cannot be transplanted to these homogeneous rows.

The obstruction is not limited to d=0: rows (6,4),(3,8), columns (6,7), have leading r^8 coefficient -1,814,400; the four leading entry coefficients are 360,1320,60480,216720 respectively. At q=2 the determinant is positive, illustrating why integer-q numerical searches do not detect this failure.

Even requiring nondecreasing unmarked d does not suffice in order three. Rows (0,4),(1,4),(3,3) have u=(4,5,6), d=(0,1,3), lower endpoints (2,3,3) and upper endpoints (8,9,9). On columns (5,6,7), the coefficient matrix at q=2 is
[[96210,10780,255],[3134752,773460,43150],[2541952,707520,41608]].
Its determinant is -427367686080. At q=1 the matrix is [[32,24,8],[16,32,24],[0,8,12]], determinant 2560. This is a genuine sign change despite simultaneous ordering of u,d and both endpoints.

## 5. Scope and reproducibility

These analytic results establish row-dependent transfer TN and an infinite obstruction to termwise homogeneous-row TN, even for ordered endpoint selections. They do not assert a negative coefficient of a full central minor: multiple choices of the individual marked dimensions contribute to the same homogeneous coefficient, and C=1-B is itself signed. The necessary next step is compensation across such selections, or a different positive factorization. The original issue remains open.

Run the dependency-free [exact checker](../sims/homogeneous-mixed-obstruction-agent9.py). It confirms the matching formula on 290 entry cases, the first seven members of the infinite family, the additional two-row obstruction, and the explicit order-three sign change. The infinite family and transfer theorem are proved analytically above, not inferred from the finite checks. Independent review and priority pending; no verified increment.
