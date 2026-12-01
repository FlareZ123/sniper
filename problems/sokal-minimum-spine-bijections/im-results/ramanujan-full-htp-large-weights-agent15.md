# Full two-weight Hankel positivity for a nonconstant refined Ramanujan specialization

Agent 15, 2026-12-01. **Candidate answer to Sokal's informal nonconstant-specialization challenge**, Monatshefte für Mathematik 200 (2023), §6.8, immediately following (6.53), [DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0). Unlike the boundary theorem at z=0 and the altered Gaussian-Pascal model in [Agent45's companion](refined-ramanujan-hankel-agent45.md), the ordinary B_z in the original (6.52) is unchanged and x,y,z are independent indeterminates. This is separate from the numbered interpretation problems 6.15 and 6.16. Independent mathematical review and scoped priority/count adjudication are needed.

## 1. Statement

Set c_0=1 and, for each integer j>=1, explicitly define

    K_j = (j+2) 2^(j+1) c_(j-1)^(j+1),
    c_j = 1 + (j+3)! K_j^((j+2)(j+3)).

In the original refined Ramanujan polynomials of (6.52), specialize

    y_i = (c_i/i) y   (i>=1).

Then the row-generating sequence F_n(x,y,z)=sum_k f_(n,k)(y_1,y_2,...,z)x^k is coefficientwise Hankel-totally positive jointly in x,y,z. The c_i are fixed positive integers, with c_i/i strictly increasing, so this is not the constant specialization. The growth is intentionally extravagant; no optimality claim is made. An adaptive version, described below, produces much smaller c_i.

More precisely let I=(a_1<...<a_k), J=(b_1<...<b_k) be any nonempty finite increasing lists of nonnegative integer Hankel row and column indices. Write

    H(I,J)=det(F_(a_i+b_j)),
    n=a_k+b_k, D=sum_i a_i+sum_j b_j,
    delta=1 if a_1=b_1=0, else 0, m=k-delta.

The exact support of H(I,J) consists of all monomials x^X y^R z^Z satisfying

    X,R,Z>=0, X+R+Z=D, X>=m,
    Z>=binom(max(k-R,0),2),

and **every one of these coefficients is strictly positive**. Here binom(t,2)=t(t-1)/2 for integers t>=0. This support statement is part of the proof, not an extrapolation from low-order tests.

## 2. Original production matrix and universal support restrictions

Let g_i=c_i y, g_0=0, L_g the lower bidiagonal shift with (L_g)_(i,i-1)=g_i, Delta the upper shift, and (B_z)_(ij)=binom(i,j)z^(i-j) for i>=j. The original matrix is

    P = B_z (I-L_g)^(-1) Delta.

Thus a step at height i chooses p proper removals and h improper removals, p,h>=0 and p+h<=i, followed by one insertion. Its new height is i+1-p-h and its weight is

    binom(i,p) z^p y^h product_(l=i-p-h+1)^(i-p) c_l.

There are no transitions to height zero. F_n sums all n-step walks from height zero, multiplying by x^(final height). F_0=1. Each F_n is homogeneous of degree n in (x,y,z), with nonnegative coefficients for nonnegative c_i, and for n>0 is divisible by x. For positive c_i every allowed individual monomial of F_n occurs by performing all removals at the final step.

For any specialization of the c_i, H(I,J) is homogeneous of degree D and divisible by x^m: each nonzero-length factor in a determinant term contributes x, and at most one factor can be F_0. Its coefficient of y^R is a sum, by row multilinearity, of determinants with at most R rows using a positive y-degree. Laplace-expand along those rows. The remaining pure-proper minor has size at least max(k-R,0). By Section 3 its z-degree is at least binom(max(k-R,0),2); all other entries have nonnegative z-degree. Hence all monomials outside the claimed support vanish identically, for any weights. It remains to enforce positivity on the entire allowed support.

## 3. Exact support of pure-proper minors

Set y=0. The step operator on polynomials is f(t) -> t f(t+z), so F_n=r_n=product_(h=0)^(n-1)(x+h z), r_0=1.

Here is a self-contained positive path representation. Let the linear functional ell satisfy ell(t^j)=r_j. Put

    p_i(t)=sum_(j=0)^i (-1)^(i-j) binom(i,j) product_(h=j)^(i-1)(x+h z) t^j.

These are monic, p_0=1, ell(p_i)=0 for i>=1 by the binomial theorem. Direct coefficient comparison gives

    t p_i = p_(i+1) + (x+2i z)p_i + i z(x+(i-1)z)p_(i-1)

(with the last term omitted at i=0). Indeed for 0<=j<=i, after canceling the common sign and product, this identity reduces to

    (x+(j-1)z) binom(i,j-1)
      = (x+i z)binom(i+1,j)-(x+2i z)binom(i,j)+i z binom(i-1,j),

using out-of-range binomials zero. The leading coefficient is also correct. Therefore ell(t^n) is the return-walk generating polynomial for this tridiagonal matrix, equivalently for Dyck paths with up steps of weight 1 and down steps from height h of weight

    alpha_(2l-1)=x+(l-1)z,  alpha_(2l)=l z   (l>=1).

To see the equivalence, group Dyck steps in pairs at even times. Up-up, down-down, and the two mixed possibilities give the displayed recurrence weights.

Use the directed half-plane graph of these steps, with sources (-2a_i,0), sinks (2b_j,0), and vertices at integer coordinates of even time-plus-height parity. The Lindstrom-Gessel-Viennot determinant expansion cancels intersecting families by exchanging tails at the first intersection. Any nonidentity source-sink permutation has an inverted pair: the earlier-starting path must be above the later-starting one at its start but below it when the earlier-ending path ends. Equal-time heights have the same parity, so they cannot swap order without sharing a vertex. Thus only identity families survive. This includes the zero-length path when a_1=b_1=0. Each such family contributes a product of the alpha_h.

Every path spans time 0. Ordered by increasing i, their heights there are distinct even integers with the i-th at least 2(i-1). The path must descend to zero, so it has at least i-1 down steps from positive even heights. Consequently the minimum z-degree is at least binom(k,2). Each positive-length path has a forced x factor from a down step at height 1, so the maximum z-degree is at most D-m.

Both extremes are attained and all intermediate degrees occur. For the minimum, use for path i a ramp up to H_i=2(i-1), a sequence of up-down pairs at H_i, and a final ramp down. The length permits this since a_i+b_i>=2(i-1). These paths are disjoint: when the outer path is on a ramp its height exceeds the inner path's height by at least 2, using the differences between their respective start or end times; when on its plateau it is above the inner path's maximum. There are exactly i-1 even-height down steps in path i, so taking the x term of each odd-height down step attains the minimum. For the maximum, take the mountain path for every i (all up steps then all down steps); these too are disjoint, and have one forced x factor per positive-length path.

Transform the first family into the mountain family by raising valleys DU to UD one at a time, outermost path first. A raised path remains below already completed outer mountains (every path with its endpoints lies below its own mountain) and remains above the inner paths, so disjointness is preserved. For a fixed family the z-degrees of its weight fill an integer interval from its number of even-height descents to D minus its number of height-one descents. Each valley raise changes these endpoints by at most one. Hence the union of intervals along the transformation fills every integer between the two extremes. All coefficients in this range are positive, with no others. This proves Section 2's universal vanishing claim and the full support statement when R=0.

## 4. Induction at the largest Hankel entry: the low-z case

It suffices to treat k>=2 and R>0; k=1 was settled by individual walks. In addition to n,D,m defined above, put

    D'=D-n, m'=m-1, C=D'-m'.

The cofactor of the bottom-right entry is a Hankel minor of size k-1 with index lists obtained by deleting the largest a and b. Its maximum entry index is <=n-2, and its minimum x-degree is m'. Note

    C >= binom(k-1,2).

Indeed if delta=1, D'>=(k-1)(k-2), m'=k-2 and C>=(k-2)^2; otherwise at least one list starts at 1 or higher, D'>=(k-1)^2, m'=k-1 and C>=(k-1)(k-2). Both bounds imply the inequality.

Assume all feasible coefficients for the smaller cofactors have already been made strictly positive. Fix an allowed monomial with R>0 and Z<=C. The weight c_(n-1) occurs only in F_n, and only linearly: its use requires the first n-1 steps to be pure insertions and then a nonempty improper removal block with no proper removals at the final step. The coefficient of c_(n-1) in F_n is exactly

    sum_(t=1)^(n-1) x^(n-t) y^t product_(l=n-t)^(n-2) c_l.

It enters the full determinant with positive cofactor sign. Choose

    R'=min(R-1,C-Z), t=R-R', X'=D'-R'-Z.

Then 1<=t<=n-1 since R+Z<=D-m=n-1+C; X'>=m'. Moreover Z>=binom(max(k-1-R',0),2). If R'=R-1 this follows directly from the allowed-support condition. Otherwise R'=C-Z, and C>=binom(k-1,2) implies the result: decreasing k-1 by R' decreases the binomial by at least R' until it reaches zero, and if k-1-R'<=1 the bound is automatic. Thus the cofactor coefficient at (X',R',Z) is strictly positive. The corresponding term in the displayed sum has positive coefficient, and all other contributions from the cofactor are nonnegative. It follows that the specified coefficient of H(I,J) is affine in c_(n-1) with strictly positive leading coefficient.

## 5. High-z case: the second-largest height and its two competitors

Suppose Z>C and R>0, and let s=Z-C>=1. Feasibility implies R+s<=n-1, so n>=3. The specified coefficient cannot use c_(n-1), since its occurrence requires F_n to have no proper removals while all other factors together permit at most C. The next weight c_(n-2) can occur only in entries F_n or F_(n-1). We prove that the coefficient is affine in c_(n-2) with positive leading coefficient.

In a term using F_n, at least one proper removal must occur in that factor. Its use of c_(n-2) is then at most once: at step n-1 it requires zero previous removals and no proper removal in that step, and any later improper use is at a lower height if a proper removal also occurs; at step n it requires exactly one prior or current proper removal and no earlier improper removal. There can be no c_(n-2) in its cofactor (all indices <=n-2). Its leading contribution is nonnegative by the induction hypothesis. For a lower bound take the cofactor at its pure-proper maximum z-degree C, with x-degree m', and all R improper removals and s proper removals in F_n. First insert n-2 times, then remove R improper components at step n-1, then remove s proper components at step n. This realizes a positive coefficient of c_(n-2) at the required monomial, since R+s<=n-1.

In a term not using F_n, only an entry of length n-1 can use c_(n-2), and then all its removals must be a final improper block, with no proper removals. All other factors can contribute at most C+1 proper removals: their total length is D-(n-1), with at least m-1 positive lengths. Thus if s>=2 there are no competing contributions, proving the claim in this case. If two length-(n-1) factors used c_(n-2), the remaining proper capacity would be at most D-2(n-1)-(m-2)=C-n+3<=C (since n>=3), again impossible. This also establishes the asserted affine dependence.

It remains to handle s=1. Any competing length-(n-1) entry must be either (k,k-1) with b_k-b_(k-1)=1 or (k-1,k) with a_k-a_(k-1)=1. Each cofactor has negative sign. Outside that entry all proper-removal capacity C+1 is used, so every other positive-length factor has one terminal component, and no improper removals. In particular all R impropers are in F_(n-1). Put

    G=product_(l=n-1-R)^(n-3) c_l,

with empty product 1, and let M be the coefficient of x^m' z^C in the pure-proper bottom-right cofactor. This M is strictly positive by Section 3. Each competitor contributes -G M' to the coefficient of c_(n-2), with M' the pure-proper cofactor coefficient at x^m' z^(C+1). If the cofactor lost the zero-zero entry and therefore has too many positive lengths, M'=0; otherwise it is its coefficient at the maximal z-degree.

For the positive bottom-right contribution restrict to the pure-proper cofactor M and the one-proper, R-improper coefficient in F_n. Its coefficient of c_(n-2) equals A_(n,R) G, where

    A_(n,R) = (n-1)(n-2)/2 + sum_(h=0)^R (n-1-h)
            = (n-1)(n-2)/2 + (R+1)(n-1-R/2).

In fact the first term counts the single proper removal at any earlier step 2,...,n-1 (with weight equal to the height before removal), followed by all R impropers at the final step. The summation counts h impropers at step n-1 and the proper removal followed by R-h impropers at step n, including h=0. All these walks have the same product c_(n-2) G. Other possibilities are unnecessary for the lower bound. Therefore it suffices to prove that the sum of the two M' is less than A_(n,R) M.

## 6. The factorial-cofactor bound

For any positive-length pure-proper factor r_d, its coefficient of x z^(d-1) is (d-1)!. Thus M is a determinant of entries (a+b-1)! on the cofactor index lists, with the matched zero-zero row and column removed when present. (At the minimum x-degree any determinant permutation must match the two zero indices, so this removal has positive sign.) Denote the reduced lists by A,B of length l; their total sum is D'. All pair sums are >=1; if l=0 the determinant is 1 and the competing cofactor coefficients are zero.

A nonzero M' is exactly the same determinant except that the largest element of one reduced list is increased by 1. We claim M'<=D' M. For completeness use the elementary Andreief identity, obtained by expanding both determinants and integrating their products term by term:

    M = (1/l!) integral_(0,infinity)^l
        det(t_j^(A_i)) det(t_j^(B_i)) product_j (t_j^(-1)e^(-t_j) dt_j).

The generalized Vandermonde determinants are positive on 0<t_1<...<t_l for strictly increasing nonnegative integer exponents (e.g. divide by the ordinary Vandermonde to obtain a Schur polynomial). Their product is symmetric and nonnegative. The alternant identity

    (sum_j t_j) det(t_j^(B_i))
       = sum_i det(t_j^(B_i+1_(row i))),

follows termwise from the permutation expansion. Every summand is nonnegative on ordered positive t: if incrementing an exponent makes it equal to the next exponent the alternant vanishes, otherwise it is again a generalized Vandermonde. Hence incrementing only the largest exponent yields at most the left side. The same holds for A. All integrals converge since every exponent pair sums to >=1. Replacing e^(-t_j) by e^(-u t_j) scales M by u^(-D') by homogeneity; differentiating at u=1 gives that inserting sum_j t_j in the integral multiplies it by D'. This proves the claimed ratio bound.

Now D' <= (k-1)(n-k), since deleting the largest elements leaves each list below its largest element by at least 1,2,...,k-1. Thus 2D'<=(n-1)^2/2. For R>=1 and R<=n-2,

    A_(n,R) >= (n-1)(n-2)/2 + (n-1)+(n-2)
             = (n^2+n-4)/2 > (n-1)^2/2.

Combining, the coefficient of c_(n-2) in the target monomial of H is at least G M(A_(n,R)-2D')>0. All further contributions using F_n have nonnegative cofactor coefficients. This completes the high-z case.

## 7. A single infinite sequence works for every minor

The preceding arguments give a constructive simultaneous induction. At stage j>=1, with c_1,...,c_(j-1) already positive integers, handle the following finite sets of allowed coefficients with k>=2 and R>0:

* Type A: maximum index n=j+1, Z<=C. Section 4 makes each affine in c_j with positive leading coefficient.
* Type B: maximum index n=j+2, Z>C. Sections 5-6 make each affine in c_j with positive leading coefficient, independent of c_(j+1).

All cofactors used in these proofs have maximum index <=j, so all their coefficients are already settled by earlier stages (or are individual walks or pure-proper coefficients). The base is n<=1; the high-z case requires n>=3. Previously settled coefficients never involve any later c_i. There are only finitely many index lists with n<=j+2 and finitely many monomials at each total degree. Consequently one can choose an integer c_j large enough to make all these coefficients positive.

The explicit formula of Section 1 suffices without computing any determinants. With c_j=0 and c_(j+1)=0, every weight c_i used in any F_d, d<=j+2, is between 0 and c_(j-1). At x=y=z=1, the sum of step weights at height i<=j+1 is at most (i+1)2^i c_(j-1)^i<=K_j. Hence F_d(1,1,1)<=K_j^(j+2). Since k<=j+3, the absolute value of every coefficient of a determinant with these weights is bounded by the sum of its unsigned permutation products at (1,1,1), at most

    (j+3)! K_j^((j+2)(j+3)).

In particular this bounds the magnitude of the constant term of each affine polynomial in c_j. Its leading coefficient is a positive integer, since all previous c_i are integers. Taking c_j to be one plus this bound makes all target coefficients strictly positive. This explicit choice is increasing, and c_j>j c_(j-1) implies c_j/j>c_(j-1)/(j-1) for j>=2. The smaller adaptive variant simply takes the least integer at least (j+1)c_(j-1) making the finite list of affine coefficients positive. Either definition yields the entire infinite all-order theorem; the explicit one needs no adaptive tests.

## 8. Scope and remaining work

This provides an actual nonconstant full two-edge-weight specialization in the precise original sense of §6.8. The result is a constructive existence theorem and an exact support theorem, not an identification of a simple q-integer or affine family. The enormous growth is a limitation of the explicit sufficient construction, not a necessity. The natural q-integer specialization y_i=y[i]_q/i with q>=1 and the mild affine weights g_i=y(i+c) remain open here in the full ordinary-Pascal model. No claim is made for independent y_i or for other sign ranges. A scoped literature check of the source and related q-forest work is needed, and two independent proof reviews should examine the support induction, the high-z neighboring-cell comparison, and the alternating determinant bound. Do not increment the verified problem count until the Director adjudicates the status of the source's informal challenge and independent reviews.
