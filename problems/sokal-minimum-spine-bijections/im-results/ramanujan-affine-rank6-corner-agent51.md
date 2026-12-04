# Order-six original zero-shift affine Hankel corner

Agent51, run agent51-d10-20261204-equinox-1796377738586, 2026-12-04. Author-proved and exactly checked, independent review pending. This is a partial theorem for issue #1247, not a new verified original count.

## Statement

Let F_0=1 and F_(n+1)=x f_n, f_n=((I-a D_c)^(-1) X)^n 1, where X is multiplication by x and D_c x^j=(j+c)x^(j-1) for j>=1 and D_c 1=0. Set z=0. For every fixed 0<=c<=1, every 6-by-6 original Hankel minor with row indices (0,1,2,3,4,5) and column indices (0,b_1,...,b_5), 1<=b_1<...<b_5, is coefficientwise nonnegative jointly in a,x. The transpose is included. This does not yet settle arbitrary six-by-six normalized minors or arbitrary two-sided gaps. The lower-rank unrestricted theorem is in [the rank-five proof](ramanujan-affine-rank5-staircase-agent51.md).

## TN coefficient factorization

Homogeneity permits a=1; each F_n is homogeneous of total degree n. Put S=(I-D_c)^(-1)X and T=(I-D_c)/x on the image of S. Write A_(n,j)=[x^j]f_n. In the coefficient row convention A_n=e_0 Q^n where Q=Delta (I-G)^(-1), Delta_(i,i+1)=1 and G_(i,i-1)=i+c. Both factors are TN: the resolvent has entries products of consecutive nonnegative weights on and below the diagonal, and its minors are products of weights or zero (equivalently it is a planar path matrix). Q_(i,j)=0 for i<j-1. Thus A is TN by induction: delete the first row e_0 and use Cauchy-Binet to multiply by Q; minors involving the first row expand along its single nonzero entry. All sums have finite support. Its recurrence is

A_(n,j)=A_(n-1,j-1)+(j+1+c)A_(n,j+1) for n>=1,

where A_(n,-1)=0. For m=5, the polynomial image of S^m has free coefficients in heights q>=m. Indeed the constraints that the successive T-divisions have zero constant numerator uniquely determine heights m-1,m-2,...,0 in that order. Write p_q for the basis element with coefficient 1 at q and zero at all other free heights. For q>=2m, p_q=x^q. Put P_q=(T^m p_q,...,p_q)^T. Then (f_n,...,f_(n+m))^T=sum_(q>=m) A_(n+m,q) P_q.

For K>=m use the following staircase. Start L_i=P_(m+i) (i>=0). For j=0,...,m-1, in increasing i=1,...,K-j apply L_i <- L_i+(m+i-j+c)L_(i-1). Repeated use of the coefficient recurrence gives

(f_n,...,f_(n+m))^T=sum_i B_(n,i) L_i,

where B_(n,i)=A_(n,i) for i<=K-m, B_(n,K-m+s)=A_(n+s,K-m+2s) for 1<=s<m, and B_(n,i)=A_(n+m,m+i) for i>=K. The stages are just successive replacement of the earlier coordinate by its recurrence, from the leftmost to rightmost; the eliminated coordinate at each replacement has the smaller time and one-smaller height. The matrix B is TN. To see this, express the later-time columns as columns of powers of Q acting on e_j. At each nested factor, the appended right block has support strictly above the height of the singleton column just to its left because Q can lower the height support by at most one. Prepending such disjoint-support singleton columns preserves TN (expand minors along them), and applying Q preserves TN by Cauchy-Binet. In detail the column matrix after A_n is [e_0,...,e_(K-m), Q[e_(K-m+2),Q[e_(K-m+4),...,Q[e_(K+m),e_(K+m+1),...]]]], with m nested Q factors.

For the stated corner subtract the first-column multiple from each of the five lower rows, then factor x from each such row (equivalently from each column of the remaining block). With n_j=b_j-1 the result is x^5 times the determinant of columns U(f_(n_j),...,f_(n_j+5)), with U(v)_i=v_i-x f_(i-1) v_0 for 1<=i<=5. Use the above B and U(L_i), choosing K=9. Cauchy-Binet gives the sum of each ordered kernel minor times a nonnegative coordinate minor M, transposing B as necessary. The first ten kernel columns are low (i=0,...,9); all subsequent columns are high, q=5+i>=15. The last low coordinate is A_(n+5,14).

## Exact finite symbolic sign certificate

For q>=10, P_q=x^(q-10) C(q), with

C(q)=(R_5,x^2 R_4,x^4 R_3,x^6 R_2,x^8 R_1,x^10)^T,
R_0=1,
R_(i+1)=sum_j [x^j]R_i x^j (x-(q-2i+j+c)).

For k low columns (subset I of {0,...,9} of size k) and h=5-k high columns at increasing q_j, strip x^(q_j-10) from each high column and divide the remaining determinant by their Vandermonde V(q)=prod_(i<j)(q_j-q_i). The division is performed by replacing column j by its divided difference on nodes q_0,...,q_j; on monomial q^d this is the complete homogeneous polynomial h_(d-j)(q_0,...,q_j) (zero for d<j). Use q_j=15+j+u_0+...+u_j, with independent u_i>=0. Finally substitute c=t/(1+t) and multiply each polynomial by (1+t)^deg_c. Nonnegative integer coefficients then prove nonnegativity in x for all 0<=c<1 and all high gaps; continuity includes c=1.

The standalone [C++ checker](../sims/ramanujan-affine-rank6-corner-agent51.cpp) constructs the free basis, staircase, U, high polynomials, complete homogeneous polynomials and Laplace determinants in exact integer polynomial arithmetic. With the two terms specified below removed only in the all-high case, all 638 patterns have nonnegative transformed coefficients. The exact counts for k=0,...,5 are:

| k | patterns | positive integer coefficients |
|---|---:|---:|
|0|1|6663|
|1|10|810289|
|2|45|3870654|
|3|120|3730020|
|4|210|1310988|
|5|252|275856|
|Total|638|10004470|

The all-high quotient has degree 29. Writing s=sum_j q_j, its four top coefficients are exactly

[x^29] = c;
[x^28] = -4c(c+1);
[x^27] = c(c+1)(s+16c);
[x^26] = -c(c+1)(3(2c+3)s+44c^2+14c-75).

Only the x^28 and x^26 bands are omitted from the sign test. The checker also verifies two donor bounds for the boundary pattern I={9}, h=4: its quotient has degree 33, leading coefficient c prod_j(q_j-14), and its degree-31 coefficient is at least c(c+1)(14+sum_j q_j+16c) prod_j(q_j-14). The latter inequality is checked after the same c substitution with nonnegative gap variables.

Replay (C++20 and Boost multiprecision headers):

    g++ -O3 -std=c++20 ramanujan-affine-rank6-corner-agent51.cpp -o rank6
    ./rank6

Alternatively run each independent slice as ./rank6 corner-cert k, k=0,...,5. All six slices passed locally. These are symbolic polynomial checks, not a scan of numerical heights, x, c or Hankel indices.

## Compensation of both signed bands

Let q=(q_0,...,q_4), all q_j>=15. Let q'=(q_0-1,q_1,...,q_4), interpreting height 14 as the last low column if q_0=15. Denote the corresponding nonnegative B coordinate minors by M(q),M(q'). The first-column recurrence gives

M(q') >= (q_0+c)M(q),

because the difference has first column A_(n+4,q_0-2) and other columns A_(n+5,q_j). This matrix is A_(n+4) times [e_(q_0-2),Q e_(q_1),...,Q e_(q_4)], which is TN by disjoint height support and Cauchy-Binet. Also V(q')>=V(q). If M(q)=0 the signed contribution is zero.

After restoring the stripped monomials, the all-high signed contributions occur in degrees s-22 and s-24. The leading and third-leading coefficients of the donor q' occur at exactly those degrees, including at the boundary q_0=15 by the checked x^33 and x^31 formulas (there are then four high monomial factors). Their lower bounds are c V(q')M(q') and c(c+1)(s-1+16c)V(q')M(q'). They respectively cover the magnitudes of both signed terms: q_0+c>=4(c+1), and q_0+c>=3(2c+3) for the stated c range. Moreover

3(2c+3)(16c-1) - 44c^2-14c+75 = 52c^2+124c+66 > 0.

Hence (q_0+c)(s-1+16c) >= 3(2c+3)s+44c^2+14c-75. For c=0 both signed terms vanish. The map q -> q' is injective, and the donor bands are distinct and never themselves signed. Thus no positive coefficient is spent twice, even if a donor is also an all-high tuple. The entire Cauchy-Binet sum is nonnegative coefficientwise. Restoring x^5 and a by homogeneity proves the stated theorem.

## Widening identity

For reuse, the staircase width can be increased without rerunning the whole recurrence. When K becomes K+1, the old coordinate at i=K-m+s, 1<=s<=m, satisfies B_i^K=B_i^(K+1)+(K-m+2s+1+c) B_(i+1)^(K+1); all other old coordinates agree. Thus the new kernel is obtained from the old by simultaneous bidiagonal updates L_i^(K+1)=L_i^K+(K-m+2(i-1-(K-m))+1+c)L_(i-1)^K for K-m+2<=i<=K+1, leaving all others unchanged. The change-of-basis matrix is TN, so nonnegative old kernel minors transfer by Cauchy-Binet, with care for any signed old bands. This can reduce future symbolic certificates.

Remaining: the order-six normalized problem, general two-sided original gaps, and mixed independent z. This theorem uses a finite exact algebra certificate plus an unbounded compensation argument, and does not claim independent review.
