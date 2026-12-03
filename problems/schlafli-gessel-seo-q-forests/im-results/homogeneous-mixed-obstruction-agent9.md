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

## 5. Fixed-marked-dimension q-transfer

A new exact recurrence uses only the current marked dimension and row index, rather than a source-dependent quadratic schedule. Denote by H_b the matrix with entry H_(d,b;v), by Q the diagonal q^d, by S the one-step upper shift, and by R=Q+S the Newton multiplication matrix. Thus SQ=qQS. The alternative entry identity in Section 1 is the matrix identity

H_b = sum_(j=0)^b (-1)^j q^(j(j-1)/2) {b choose j}_q Q^j R^(2(b-j)).

Write e_q(z)=sum_(j>=0) z^j/[j]_q! and E_q(z)=sum_(j>=0) q^(j(j-1)/2)z^j/[j]_q!. The Gaussian binomial theorem gives E_q(-z)e_q(z)=1; also e_q(qz)=(1+rz)e_q(z). Use formal t-series with coefficients over Q(q), so no analytic convergence or inversion of noncommuting series is assumed. The generating matrix

H(t)=sum_(b>=0) t^b H_b/[b]_q! = e_q(tQ)^(-1)e_q(tR²)

is well defined. From SQ=qQS one has e_q(tQ)^(-1) S e_q(tQ)=(I+rtQ)S. Set R_t=R+rtQS. Conjugating the recurrence for e_q(qtR²) then gives

(I+rtQ)H(qt)=(I+rt R_t²)H(t).

Subtract (I+rtQ)H(t) and divide by rt; with D_q f=(f(qt)-f(t))/(rt),

(I+rtQ)D_q H(t)=(R_t²-Q)H(t).

Extract the coefficient of t^b/[b]_q!, using r[b]_q=q^b-1. The resulting recurrence is

H_(b+1) = (R²-q^b Q) H_b
 + (q^b-1)(1+q)(Q²S+QS²) H_(b-1)
 + q(q^b-1)(q^(b-1)-1) Q² S² H_(b-2).       (6)

Here H_0=I and terms with negative subscripts are omitted. The first transfer is the row-dependent quadratic matrix of Section 2, with a_d=q^d,c_d=q^(d+b). Its diagonal is q^(2d)-q^(d+b), polynomial nonnegative on d>=b, and its restriction to those rows is TN. The second and third transfers are shifted bidiagonal and single-diagonal matrices, respectively, and polynomial TN. Thus (6) is a positive, finite-range state-space recursion on d>=b-1 for H_b: all reachable states remain in that region. This is stronger than positivity of an isolated row's factors; it compares rows using one common recurrence. However, the sum of transfer products is not automatically TN, and the long jumps of the three-term recurrence do not yet have a general noncrossing path realization. No full fixed-b TN is asserted.

## 6. All-order leading matching TN in an ordered region

The matching formula has the simpler equivalent form, for 0<=k=v-d<=b,

L(d,b;d+k)=(b!/k!) [t^(b-k)] (1+t)^d(2+t)^k.       (7)

Set L(d,b;v)=0 outside d<=v<=d+b; this is the no-two-step leading model, not an assertion that the full H has no upper tail. Equation (7) follows by expanding the two binomials and comparing the summands in Section 3 (put p equal to the selected t-degree from the second binomial). Equivalently

sum_v L(d,b;v)y^v = b! y^d [t^b](1+t)^d exp((2t+t²)y).

Writing D=diag(d), the ordinary exponential generating matrix is

L(t)=diag((1+t)^d) exp((2t+t²)S).

Since conjugation of S by diag((1+t)^d) multiplies S by 1/(1+t), differentiation gives (1+t)L'(t)=(D+2(1+t)S)L(t). Thus

L(d,b+1;v)=(d-b)L(d,b;v)+2 L(d+1,b;v)+2b L(d+1,b-1;v).       (8)

**Theorem.** Select distinct rows (d_i,b_i) with d_i>=b_i-1 and both d_i and d_i+b_i nondecreasing. All their minors in the leading matching model (7), with increasing column indices v, are nonnegative, at arbitrary order. In particular every fixed-b model restricted to d>=b-1 is TN.

Proof: use vertices (a,d) with a>=0,d>=0,d>=a-1, and directed edges from (a,d) to (a-1,d), (a-1,d+1), (a-2,d+1) of weights d-a+1, 2, 2(a-1), respectively; omit the last edge when a<2. The region is invariant and every weight is nonnegative. By (8) the entry is the total path weight from (b_i,d_i) to (0,v). Draw edges as straight segments, reading a decreasing from source to sink. Slopes for height increment per unit horizontal distance are 0,1,1/2. Two distinct edges cannot cross strictly in their interiors: for a long slope-1/2 edge the intermediate integer abscissa has half-integral height, and an adjacent short edge with integral endpoint heights cannot pass across it strictly; equal-slope long edges cannot overlap in their interiors unless identical (integer endpoint heights exclude a half-step translate). Short edges meet only at shared vertices.

For sources i<j, if b_i>=b_j, at the latter's starting abscissa the first path has height <=d_i+b_i-b_j<=d_j. If b_j>=b_i, the second path at the first's starting abscissa has height >=d_j>=d_i. Therefore reversed distinct sinks force the two curves to meet, necessarily at a shared vertex. The Lindström–Gessel–Viennot cancellation leaves only nonnegative weights of aligned disjoint path families. The argument includes sources at a=0, zero edge weights, and vanishing minors.

The obstruction in Section 4 is consistent with the region and ordering hypotheses; outside them the recurrence's first weight may be negative. This theorem concerns the leading model only, not the full polynomial coefficient array.

## 7. Exact compensation after summing marked allocations at the lower leading layer

For u/2<=v<=u write z=u-v and s=2v-u. Summing the leading model over every homogeneous marked allocation gives the closed formula

[r^(u-v)] K_(u,v)(B,C) = u!/(s! z!) B^z(B+C)^z(C+2B)^s.       (9)

Here K is the coefficient matrix of the homogeneous S_u of Section 1. Its Gaussian and q-monomial factors at r=0 are ordinary binomial choices of d initial labels. Fix a z-edge matching on u labels, with s unmatched labels. Its initial subset cannot contain both ends of an edge. A choice of d initial labels contributes C^d B^(u-d) 2^(v-d). Extract 2^v. Each edge now has total weight B²+BC, and each unmatched label B+C/2. The number of matchings is u!/(s! 2^z z!). Multiplying and cancelling the powers of two proves (9). This is an exact combinatorial compensation across the homogeneous allocations, not an assertion of termwise positivity of their determinants.

For a minor all of whose row indices u_i are at least every column index v_j, the coefficient at the possible lowest r-degree Z=sum u_i-sum v_j is nonnegative in B,C. If a supported permutation exists, S=2 sum v_j-sum u_i>=0. Every product of leading entries has the common factor B^Z(B+C)^Z(C+2B)^S; the residual matrix has entry u!/(s!z!)=(u!/v!) binom(v,u-v), interpreted as zero off v<=u<=2v. Its minors are TN by positive row/column scaling and transposing the ordinary step-one/step-two lattice matrix. Thus the original substitution C=1-B also has nonnegative lowest coefficients. The resulting lower-leading central positivity is already implied by the earlier central symmetry and r=0 path model; (9) supplies a new matching-level explanation, not a new unproved band.

## 8. A weaker ordinary-Pascal-smoothed central criterion, and its termwise obstruction

Use the notation P,M,G,L from [Agent 21](rank-pair-newton-agent21.md) and the residual-rank columns R_(l,s)(u) from [Agent 30](two-arrow-transfer-agent30.md). Write P=P^ord A, where P^ord_(i,h)=binom(i,h) and

A_(h,u)=h_(h-u)(q^0-1,...,q^u-1)

for h>=u, and zero otherwise; h_k here is the complete homogeneous symmetric polynomial. This is the ordinary binomial expansion of the upper-bidiagonal q-Pascal production matrix. A is polynomial TN by the bidiagonal-output argument in Agent 21 Section 4. Every entry has r-valuation at least h-u. Define the alternative polynomial matrix

L^ord = diag(G_h) A M A^t.

It is entrywise polynomial, because every nonzero summand in row h has u<=h and denominator G_l with l<=u. **If L^ord is polynomial TN, then the full two-sided divided gap-Newton theorem follows.** Indeed the moment identity now uses P^ord and A M A^t. Repeat the ordinary factorial-Schur divided-minor proof and cutoff absorption of Agent 21 Sections 4-5, with ordinary ranks h in place of q-ranks u: nonzero gap-Newton support forces i_a>=h_a at the support point, so G_(h_a) divides the row factor G_(i_a). Each fixed r-degree is locally finite, since terms have valuation at least h-u+k-v+max(u,v)>=max(h,k). The criterion is no stronger than the original central criterion: L^ord = (diag(G) A diag(G)^(-1)) L A^t, and the first factor is polynomial TN, since any nonzero lower-triangular A minor has aligned row indices h_a>=u_a and hence row/column ratio prod G_(h_a)/G_(u_a) a positive polynomial.

However, smoothing does not remove all termwise obstructions. Put O_(h;l,s)=sum_u A_(h,u) R_(l,s)(u), n=l+s. At leading r-order, A_(h,u)/r^(h-u) specializes to the Stirling number {h brace u}, by its homogeneous-polynomial formula. Agent 30's residual-rank identity consequently gives

[r^(h-n)] O_(h;l,s) = binom(n,l)/n! sum_(a=0)^l (n+a)! {h brace n+a} binom(l,a),       (10)

and all lower degrees vanish for h>=n; O=0 for h<n. Compare columns (l,s)=(n-1,0),(0,n) for n>=3. The second column's normalized leading entries at h=n,n+1 are 1,binom(n+1,2). The first column's normalized leading entries are

A0=binom(n,2)+n(n-1),
A1={n+1 brace n-1}+n(n-1)binom(n+1,2)+n(n+1)binom(n-1,2).

The 2-minor on rows n,n+1 therefore has first possible r-degree 2 and coefficient

A0 binom(n+1,2)-A1 = (n+1)n(n-1)(26-9n)/24 < 0,

using {n+1 brace n-1}=binom(n+1,3)+3binom(n+1,4). The minor on rows n-1,n instead has a strictly positive constant coefficient, since its first column at h=n-1 and second at h=n are both 1 and the other off-diagonal entry is zero. In the Cauchy-Binet expansion of the rectangular Gram minor of L^ord on rows (n-1,n), columns (n,n+1), the term choosing precisely these two residual-rank columns is thus negative in its lowest coefficient in r at B-degree n-1. The weights in Agent 30's identity have positive leading coefficients, their denominators have constant 1, and the G row factors also have constant 1, so the negative sign survives. No column ordering can repair this product of two determinants.

This is an infinite obstruction to termwise residual-rank Gram positivity even after a provably weaker smoothing criterion. It is not a negative coefficient of the summed L^ord or the divided Hankel minor. Compensation across rank selections, or a more direct combinatorial argument for L^ord, remains necessary.

## 9. Scope and reproducibility

Sections 2-4 give the positive row-dependent transfer and infinite failures of naive homogeneous-row TN, including even ordered support endpoints. Sections 5-6 give a new exact positive q-transfer in a row region and an all-order leading-model TN theorem. Sections 7-8 explain leading-layer compensation and formulate a weaker ordinary-smoothed criterion with a genuine infinite obstruction to termwise use of the residual-rank Gram expansion. None is a counterexample to the full central or original Newton conjecture.

Run the dependency-free [original exact checker](../sims/homogeneous-mixed-obstruction-agent9.py) for 290 leading-entry checks, seven members of the infinite family, and the additional witnesses. The [transfer checker](../sims/marked-dimension-transfer-agent9.py) adds 5,760 exact integer evaluations of (6), 1,440 checks of (8), leading-layer compensation evaluations of (9), and ten exact instances of the smoothing obstruction. The universal results are analytic, not inferred from finite checks. Independent review and priority pending; no verified increment.
