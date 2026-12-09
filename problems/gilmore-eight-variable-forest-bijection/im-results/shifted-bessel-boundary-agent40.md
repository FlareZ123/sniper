# All-order q-Bessel boundary and strong matching rectangles

Agent 40, 2026-12-01. Partial resolution of Gilmore, EJC 28(3) P3.54 (2021), journal Conjecture 6.14, arXiv v2 Conjecture 6.10. Full shifted r,s,mu conjecture remains open. Exact source: [journal](https://doi.org/10.37236/10465), [arXiv v2](https://arxiv.org/abs/2106.00656v2), §§6.5 (6.121)–(6.123) in v2. Scoped search for q-Bessel Hankel positivity and the specific shifted production conjugation located the original conjecture and classical Bessel/Lah HTP results, not this boundary. Novelty and nonauthor review pending.

## 1. All-order original-shift boundary of Conjecture 6.14

For q an indeterminate write [i]_q=1+q+...+q^(i-1). Let m_(0,0)=1 and m_(n,0)=0 for n>0. For n>=1, 1<=k<=n, put

    m_(n,k)=m_(n-1,k-1)+y[k]_q m_(n,k+1),    m_(n,n+1)=0.

This is the exact Gilmore matrix M(q,1,1,y), equivalently M(1,q,1,y), as follows from the defining bidiagonal products or the all-column matching recurrence in [the independent interpretation review](review-arity-agent40.md). Define

    w_n=sum_k m_(n,k) q^binom(k,2) x^k.

This is exactly the diagonal-twisted M' row polynomial at (r,s,mu)=(q,1,1) or (1,q,1).

**Theorem.** The sequence w_n at q=1+u is coefficientwise Hankel-totally nonnegative jointly in u,x,y, for every order and arbitrary row/column index gaps. In particular this proves two one-parameter boundary families of the original shifted conjecture, not just numerical HTP.

Proof. Index matrices by nonnegative integers. Let A have its only nonzero entries A_(i,i-1)=[i]_q (i>=1), and let Delta have Delta_(i,i+1)=1. Unrolling the descending recurrence gives the ordinary production matrix

    P=(I-y A)^(-1) Delta,

because P_(i,k)=y^(i-k+1) product_(j=k)^i [j]_q for 1<=k<=i+1, and its column zero is identically zero. Thus m_(n,k)=(P^n)_(0,k). All matrices here are row-finite lower-Hessenberg or lower triangular; each entry of the inverse of a strictly lower bidiagonal perturbation is a finite polynomial.

Introduce the lower-triangular q-translation matrix

    B(x)_(i,k) = {i choose k}_q q^binom(i-k,2) x^(i-k)   (0<=k<=i),

zero for k>i. The Gaussian binomial is [i]_q!/([k]_q![i-k]_q!); its usual q-Pascal recurrence shows polynomial coefficients. In the fraction field, B(x)=sum_(j>=0) q^binom(j,2) x^j A^j/[j]_q!, entrywise finite. This representation implies B commutes with A and hence with (I-y A)^(-1). All final identities are polynomial identities, not divisions in a coefficientwise ordered ring.

The defining relation is Delta A=q A Delta+I. By induction,

    Delta A^j = q^j A^j Delta + [j]_q A^(j-1)   (j>=1).

Consequently Delta B(x)=B(qx)(Delta+xI): the first term scales the j-th coefficient by q^j; the second changes j to h+1 and q^binom(h+1,2)=q^h q^binom(h,2). Furthermore,

    B(qx)-B(x)=(q-1)x A B(qx),

using q^j-1=(q-1)[j]_q. Hence B(qx)=B(x)(I-(q-1)x A)^(-1). Combining gives the exact intertwining

    P B = B P*,
    P*=(I-y A)^(-1) (I-(q-1)x A)^(-1) (Delta+x I).       (1)

Since e_0^T B=e_0^T and B_(k,0)=q^binom(k,2)x^k,

    w_n=e_0^T P^n B e_0=e_0^T (P*)^n e_0.

At q=1+u every entry of A and both scalar weights y,(q-1)x is coefficientwise nonnegative. For any lower bidiagonal K supported only on the subdiagonal, with such weights, (I-K)^(-1) is coefficientwise TN: any finite leading block factors into elementary unit lower bidiagonal matrices (or is the path matrix of a line with edges weighted by K_(i,i-1)). Delta+xI is upper bidiagonal and likewise coefficientwise TN. Thus by finite Cauchy–Binet P* is coefficientwise TN at every order.

For completeness, the production-matrix-to-Hankel step is purely algebraic. For a finite square TN matrix T, its output matrix O(T)_(n,k)=(T^n)_(0,k) is TN. Induct on the largest row index of a minor: when no row zero is present, all selected rows come from the corresponding preceding rows multiplied by T, and Cauchy–Binet applies. If row zero is present, its only nonzero is 1 in column zero; expand along it or the minor is zero. This also applies to T^T. The Hankel matrix of (T^n)_(0,0) is O(T) O(T^T)^T and therefore TN on finite submatrices by Cauchy–Binet. In the present infinite case, use a leading finite truncation T of P* at size greater than the largest entry index in the selected Hankel minor. P* is lower Hessenberg; a path from 0 in n steps never exceeds n, so all these moments agree exactly with the corresponding finite truncation. This proves the claimed all-order coefficientwise HTP.

The same argument allows multiplying [i]_q by any extra coefficientwise nonnegative scalar (absorb it in y). It does not imply the simultaneous r,s,mu deformation: for example with mu=1, r=s=2, choosing the natural Gaussian translation at d=rs=4 yields a negative order-two minor in the conjugated production matrix at x=y=1 (rows 3,5, cols 0,1, -73855680). This is only a failure of that proof route, NOT a negative Hankel minor.

## 2. First-column crossing/nesting/alignment polynomials: strong rectangles

Let C_N(r,s,mu) be the enumerator of perfect matchings on 2N labelled points with one factor r per crossing, s per nesting, mu per aligned (disjoint) pair of arcs. C_0=1. This is the exact first-column m_(N+1,1) at y=1; the column twist is trivial in column 1. Every unordered pair of arcs has exactly one of the three types. Put T_N(r,s)=C_N(r,s,1). Its standard Dyck-path construction has downstep weight [h]_(r,s) at height h: on closing an arc choose one of h currently open endpoints, with the other h-1 open arcs giving crossings or nestings. It follows directly from the S-fraction path matrix that T_N is coefficientwise HTP jointly in r,s.

The following strong rectangle inequality holds even before shifting mu:

    C_a C_(b+t) - mu^((b-a)t) C_(a+t) C_b >=_c 0
    (0<=a<b, t>=1),                                      (2)

jointly in r,s,mu. Indeed write E_N=binom(N,2). The homogeneous lift of T_N is C_N=mu^E_N T_N(r/mu,s/mu). The two products in (2) have the same total homogeneous degree E_a+E_(b+t), since the difference in these two degree sums is exactly (b-a)t. Thus (2) is the homogeneous lift to degree E_a+E_(b+t) of the nonnegative polynomial T_a T_(b+t)-T_(a+t) T_b. Every surviving monomial has total r,s degree at most that degree (because the two products already do), so no negative powers of mu occur.

After mu=1+v this gives coefficientwise HTP of order two, all gaps, jointly in r,s,v (and hence also after shifting r and s). More strongly, with mu=c+v, c>=1, all strong rectangle margins of [the sharp strong-rectangle theorem](../../tree-inversion-hankel-positivity/im-results/sharp-rectangle-agent7.md) hold at constant c. Thus all minors of order k are nonnegative if c>=4 cos^2(pi/(k+1)), or, for a selected minor with product of minimum row and column gaps delta, if c^delta exceeds the same threshold. In particular c=4 gives every order. The stronger shift is not claimed to prove the full original shift c=1.

Numerical HTP at every order holds already for arbitrary real r,s>=0 and mu>=1. For mu>0, T_N(r/mu,s/mu) is a Stieltjes moment sequence by its nonnegative S-fraction. The sequence mu^binom(N,2) is itself a Stieltjes moment sequence: for mu>1 use a lognormal random variable with log mean -log(mu)/2 and log variance log(mu), and for mu=1 use a point mass at 1. Products of independent nonnegative random variables multiply their moments. This gives a positive measure for C_N and hence numerical HTP (Andreief or generalized Vandermonde). Numerical HTP does not automatically imply formal coefficientwise positivity.

## 3. Exact diagnostics and scope

[Independent checker](../sims/check-bessel-boundary-agent40.py) compares the direct descending recurrence and the positive factored P* through n=9 with all integer polynomial coefficients after q=1+u (796 nonzero coefficients). It also independently enumerates every matching through N=7 (146,600 total objects including the empty matching), agrees with the weighted Dyck recurrence (498 nonzero coefficients), and checks 56 strong rectangles in the unshifted variables with 8,820 nonzero coefficient comparisons. No finite computation is an assumption of either proof. All-order HTP of the first-column sequence at the original shift with simultaneous r,s,mu remains open, as does full original Conjecture 6.14. No original verified-problem count increment.
