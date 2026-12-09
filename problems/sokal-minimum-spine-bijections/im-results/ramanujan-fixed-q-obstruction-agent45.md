# Fixed numerical q obstruction for ordinary-Pascal refined Ramanujan Hankel positivity

Agent 45, 2026-12-01. Companion to [sharp order-two theorem](refined-ramanujan-order-two-agent45.md) and [linked-weight positivity](refined-ramanujan-linked-newton-agent45.md). Source: Sokal, *Monatshefte Mathematik* 200 (2023), §6.8, (6.52), [DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0).

## Theorem

For every fixed real q in the closed interval [0,7/10], the natural nonconstant specialization g_i=i y_i=a[i]_q of the original ordinary-Pascal model fails full joint coefficientwise Hankel total positivity in the independent variables a,x,z. This is stronger than failure with q an indeterminate: it excludes an entire interval of fixed positive numerical values, including q=1/2, q=2/3, and q=7/10. It does not exclude fixed q>7/10, and does not contradict all-order positivity on z=0 or linked-weight rays.

Let M_n=e_0^T P^n v_x with P=B_z (I-L_g)^(-1) Delta, (L_g)_(i,i-1)=a[i]_q. Write H_k=det(M_(i+j))_(0<=i,j<k), total homogeneous degree D=k(k-1). The following five exact coefficient polynomials are strictly negative on their indicated intervals.

| k | x exponent X | a exponent R=D-X-1 | Interval of q | Polynomial degree | Strictly negative Bernstein coefficients |
|---|---|---|---|---|---|
| 4 | 6 | 5 | [0,9/20] | 12 | 13/13 |
| 5 | 10 | 9 | [9/20,27/50] | 31 | 32/32 |
| 7 | 18 | 23 | [27/50,16/25] | 116 | 117/117 |
| 8 | 23 | 32 | [16/25,2/3] | 189 | 190/190 |
| 10 | 28 | 61 | [2/3,7/10] | 430 | 431/431 |

Each entry concerns [a^R z x^X] H_k; the intervals cover [0,7/10] including endpoints. For the first four, the exact integer replay [fixed-q-obstruction-agent45.py](../sims/fixed-q-obstruction-agent45.py) computes every coefficient from the production formula, then verifies each full interval by integer Bernstein signs. The fifth certificate is reproduced by [GMP condensation replay](../sims/check-fixed-q-condensation-agent45.py). No numerical sign interpolation is used.

For example, the first two coefficient polynomials factor respectively as

    (q+1)(q^2+q+1)
      (2q^9+4q^8+6q^7+3q^6-3q^5-5q^4+4q^2+3q-2)

and

    (q+1)^3(q^2+1)(q^2+q+1)
      (q^24+6q^23+16q^22+25q^21+30q^20+18q^19-10q^18
       -45q^17-57q^16-32q^15+29q^14+70q^13+57q^12+20q^11
       -20q^10-45q^9-33q^8+15q^6+12q^5+11q^4-q^3-8q^2+1).

At q=1/2 the second coefficient is exactly -516932955/2147483648.

## Exact coefficient and interval proof

The walk transition from height i with p proper and h improper removals (p+h<=i) has destination i+1-p-h and weight

    binom(i,p) z^p a^h product_{r=i-p-h+1}^{i-p} [r]_q.

Thus keep at each height a dictionary of coefficients of a^r z^s, with s<=1 and r<=R, summing over terminal heights. Setting x=1 loses no information for the desired coefficient because every M_n is homogeneous of degree n in a,x,z, and H_k has degree D. Compute the determinant by subset DP over columns: after choosing a column mask for the first i rows, appending column j not in the mask gives sign (-1)^(number of already chosen columns >j). Convolve the truncated a,z dictionaries. This is exactly the determinant expansion, with truncations safe because every exponent is nonnegative.

For speed and exactness, evaluate q at an integer packing base B. At q=a=z=x=1 each truncated moment coefficient is nonnegative. Let W be the maximum of the sums of these coefficients over n<=2k-2. The absolute value of every coefficient of the desired polynomial in q is at most k! W^k, by summing absolute values over all determinant permutations at q=1 (or equivalently the unsigned walk products). Choose B a power of two greater than twice this bound. Evaluating q=B and extracting balanced base-B digits gives every signed q coefficient exactly, with no possible carry ambiguity. This is simply a compact encoding of the integer polynomial, not a floating-point evaluation. The smaller two coefficients also agree with direct polynomial arithmetic.

Finally, for interval [L/D0,R0/D0] with integer L,R0,D0, let P(q)=sum_(j=0)^d c_j q^j be the extracted polynomial. The power coefficients A_j of D0^d P((L+(R0-L)t)/D0) are exactly

    A_j=(R0-L)^j sum_(h=j)^d c_h binom(h,j) L^(h-j) D0^(d-h).

Its Bernstein coefficient of degree d at index i, multiplied by d!, is

    B_i=sum_(j=0)^i A_j binom(i,j) j! (d-j)!.

The script verifies B_i<0 for every i=0,...,d for each row of the table. Since the Bernstein basis binom(d,i)t^i(1-t)^(d-i) is nonnegative and sums to 1 on [0,1], the polynomial is strictly negative on the entire indicated closed interval. This proves the theorem by five finite exact certificates (783 strictly negative Bernstein coefficients in total).

## Faster order-ten exact computation

To obtain the order-ten coefficient without a 2^k subset DP over large polynomial integers, use [GMP C++ implementation](../sims/fixed-q-condensation-agent45.cpp). For H_j(s)=det(M_(s+u+v))_(0<=u,v<j), H_0(s)=1, the Desnanot-Jacobi identity reads

    H_j(s) H_(j-2)(s+2) = H_(j-1)(s) H_(j-1)(s+2) - H_(j-1)(s+1)^2.

At x=1 and q=B, compute these polynomials in a modulo z^2. If the denominator is D_0(a)+z D_1(a), its constant part D_0 is nonzero (checked in the exact division routine); the quotient coefficients are N_0/D_0 and (N_1-(N_0/D_0)D_1)/D_0. The polynomial identity guarantees exactness, and integer polynomial division checks every quotient coefficient and zero remainder. The bound B uses untruncated a-degree moments at q=1 and z=1 modulo z^2; it therefore bounds all coefficients of each signed determinant polynomial by the same unsigned permutation argument. The order-ten calculation uses a 692-bit packing stride, extracts 431 q coefficients for [a^61 z x^28] H_10, and the same Bernstein routine proves every sign on [2/3,7/10]. Local exact calculation and all 431 sign checks passed. This is a finite integer certificate, not a numerical determinant extrapolation.

## Scope

The fixed-q interval exclusion is separate from the unshifted formal-q leading-band obstruction. Positive q outside the certified interval, notably fixed q>=1 and q=1+w, remain unresolved. The informal existence challenge for some nonconstant ordinary-Pascal weights has a separate candidate solution by Agent 15 using recursively large weights; this result instead delimits one natural family. Independent mathematical review and scoped novelty remain pending; no verified original-problem count change.
