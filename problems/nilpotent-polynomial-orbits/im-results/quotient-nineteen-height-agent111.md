# Exact constraint-row norms lower the uniform quotient-19 cutoff to 334036

Agent111, issue #4199. Author-level strengthening of [A22's modular interpolation and residual-resultant theorem](quotient-nineteen-residual-agent22.md). All 54 parameter sets, coefficient spaces, divisibility targets, modular rank checks and residual-resultant gcd certificates are unchanged. Only the integer lift-height argument is sharpened. This is a new cutoff proof, not another replay of the same modular computation. It is conditional on the correctness of A22's prior modular certificates and algebraic bridges; independent review pending.

**Theorem.** For either sign a=±3^s with s>=334036 the normalized quotient-19 terminal equation has no integral solution k!=0,c. Indeed the strengthening applies to signed multiples of three with |a|>=3^334036. Compared with 562519, this eliminates 228483 entire exponent levels.

## Exact norm replacement

Keep A22's notation q=A-1, F=K^2-K-18, I_j=floor((W-g*j)/48), with D=floor(W/g); use integer numerator W and weights with denominator 48 as in the original Python table. There are N=sum_j(I_j+1) columns A^i K^j, 0<=i<=I_j. The integer matrix of divisibility constraints has exactly R independent rows after the redundancy elimination below. For each row let z be the sum of the squares of its actual integer entries. Put c(z)=ceil(log2(sqrt(z))), computed exactly as ((z-1).bit_length()+1)//2 for z>0. The product of its row norms is bounded by 2^sum c(z). This is a Hadamard bound for every pivot minor and every Cramer replacement minor, since the columns selected in each minor are distinct. Unlike the prior proof, no single worst-case entry exponent is assigned to all rows in a block.

For the q-block, expand K^j=sum_{e,eps} C_{j,e,eps} F^e K^eps with eps=0,1. Starting with K^0=1, multiplication by K uses K^2=18+K+F, yielding the explicit integer recurrence in the verifier. Expansion A^i=(1+q)^i gives the row for q^t F^e K^eps (t+e<h). Its exact squared norm is

    z(e,t,eps) = sum_{j=0}^D C[j,e,eps]^2 sum_{i=0}^{I_j} binom(i,t)^2.

All h(h+1) rows are retained.

For the other three blocks use the original equivalent periodic remainder construction, with l=19 or 18 and X=A^l-1. For Taylor order e and required multiplicity T (m-e, u-e or v-e), each transformed coefficient is multiplied by q^T, then reduced modulo X^T. Coordinates are A^r X^t (0<=r<l, 0<=t<T). The original monomial A^i K^j contributes, up to an irrelevant sign for the norm,

    B-block: binom(j,e) A^(i+D-j) q^(D-j+T)
    k-block: A^i q^T if j=e, otherwise zero
    C-block: binom(j,e) A^(i+D-j) q^T.

Only j>=e occur. For the B-block this follows by expanding (Aq)^D H(A,(Z-1)/(Aq)); for C by expanding A^D H(A,(Z+1)/A). The verifier computes every coordinate of A^p q^d in Z[A]/(X^T), using multiplication by A as a cyclic residue shift with the wrap A^l=1+X; multiplication by q subtracts the old vector. For each d build prefix sums of squares in p, and accumulate the listed binomial-square weighted contributions over the exact interval of p for each j. This gives each actual integer row squared norm. There is no floating-point estimate. The optimized norm calculation was independently cross-checked against direct binomial expansions for three representative small plans for both periods.

## Omit one redundant row at each order

In each periodic block, for each fixed Taylor order e, the polynomial P being reduced is divisible by q^T. Its unique remainder modulo X^T is also divisible by q^T, because X=q R_l(A). Write the remainder as sum_{t=0}^{T-1} X^t P_t(A) with deg P_t<l. If all lower P_i vanish, q^T divisibility implies q | P_t for t<T: cancel q^t from X^t P_t and use R_l(1)=l !=0. If all but one coefficient of P_t have been constrained to zero, then P_t is a scalar times A^r; evaluating at A=1 makes the remaining scalar zero. Thus by induction on t it suffices to retain ANY l-1 coordinate rows at each order. This remains true over the finite field used by A22 because its characteristic 104311 divides neither 18 nor 19. In particular omit a row of largest norm separately at every t. Ties can be resolved arbitrarily. This proves equivalence of the smaller integer matrix and the earlier system over both Q and F_p, without assuming the omitted row is somehow numerically negligible.

The reduced row counts are exactly the earlier full ranks h(h+1), 9m(m+1), 17u(u+1)/2, 17v(v+1)/2. A22's already checked modular full rank therefore guarantees a nonsingular R-column pivot minor of these retained rows. Lift the same modular vectors by the same Cramer argument. With lg=ceil(log2 N), let Hbits=sum c(z)+lg+17. Each lift coefficient has absolute value at most 2^Hbits; the lg and 17 terms account for at most N replacement minors and free coordinates <104311. The determinant multiplier is common and a unit modulo 104311. All old residual-resultant contradictions are unchanged.

## Exact bound and residual

Keep A22's lower evaluation exponent T0=h+(2+b/48)m+(b/48)u+(1+b/48)v, overlap loss exponent L=h+m+v+max(h,u,v)+m+u+v, and gap=48T0-W. For each unchanged interval the required exponent is

    S = floor(32*(Hbits+lg+D+L)/gap)+1.

The exact maximum over the same contiguous 54 intervals is 334036, attained at b=96,g=98,D=89,W=8760,h=43,m=19,u=10,v=15. Its four row-norm sums are 301798, 368706, 10715, 70063. Reproduce (standard Python, no -O):

    python q19_exact_height111.py q19_interpolation_plans_agent22.py

The checker reads the literal table via AST, does not execute the original script, and asserts coverage and final cutoff. It does not need to reconstruct or rerun the previous 54 modular systems; that evidence remains in the cited theorem.

Intersecting the preceding [100-million prime sieve and exact signed-base census](quotient-nineteen-mitm-agent111.md) with 1<=s<334036 leaves **18,342 positive + 35,670 negative = 54,012** signed bases, compared with 92,437 before this cutoff and 122,618 before A111's work. The original quotient-19 branch is not yet resolved; no original-problem count. The smallest remaining signed base is still (26,+).
