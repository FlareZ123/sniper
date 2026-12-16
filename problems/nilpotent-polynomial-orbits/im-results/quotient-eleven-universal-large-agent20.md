# Universal quotient-eleven exclusion at large signed integer bases

**New author-level theorem (A20), 2026-12-09.** Extends A13's normalized t=11 exclusion beyond signed powers of three; not an original-question resolution. Separate from my independent ACCEPT of the frozen A13 proof. No novelty or external-priority determination beyond the repository comparison is asserted.

## Statement

Let a,k,c be integers, k nonzero, B=1+a(a-1)k. The equation

    a^11 = 1+(a-1)B+(k-1)B(B-1)+cB(B-1)(B-a)       (E)

has no solution if |a| >= 3^94. If 3 divides a, the stronger threshold |a| >= 3^72 suffices. Both assertions allow negative a and all integer c. In particular there are at most finitely many signed integer bases admitting this normalized equation, with an explicit effective bound independent of prime base. This does not claim that all bases below the bound are excluded.

## Proof: necessary divisibilities and magnitude bounds

Use q=a-1, x=|a|, y=|k|, d=k(ak-1), R_j=1+a+...+a^(j-1). By the exact expansion in the [independent review](independent-quotient-eleven-agent20.md), valid without assuming a power of three,

    R_11 = B[1+ak(k-1)+c a q d],
    R_10 = d[1+q(k-1)+cqB],
    q | k^2-k-10.

Set M0=A-1, M1=R_11(A), M2=R_10(A), G0=K^2-K-10, G1=11K+sum_{i=0}^9(i+1)A^i, G2=K^2+K R_9(A). The same explicit identities give q|G0, B|G1, d|G2 and gcd(q,d)|10, gcd(B,q)=gcd(B,d)=1. These statements require neither the prime-power hypothesis nor reduction modulo 3.

For x>=243 we have |q|>=.99x, |B|>=.99x^2 y, .99xy^2<=|d|<=1.01xy^2, and .99x^9<=|R_10|<=(100/99)x^9, by the geometric series and triangle inequality. If c!=0, the bound in the independent review gives .9 x^(1/2)<=y<=1.1 x^(5/3), with no assumption modulo 3. Thus exactly the 14 intervals of that proof suffice. Their endpoints are beta=(6+i)/12, gamma=(7+i)/12, i=0,...,13, with lower factor .9 only at the first and upper factor 1.1 only at the last.

If c=0, the second factorization is R_10=d[1+q(k-1)]. The congruence q|k^2-k-10 and nonvanishing of that quadratic imply y^2+y+10>=x-1, so y>=14. Expanding 1+q(k-1)=ak-k-a+2 bounds its difference from ak by y+x+2; division by xy gives an error <=1/x+1/y+2/(xy)<.09. Consequently

    .91xy <= |1+q(k-1)| <= 1.09xy,
    .99/(1.01*1.09) x^7 <= y^3 <= (100/99)/(.99*.91) x^7.

The lower constant exceeds .9^3 and the upper is below 1.1^3. Hence a single fifteenth interval with beta=gamma=7/3, low=.9, up=1.1 suffices. This handles the c=0 branch that cannot be handled by the cubic-coefficient bound.

## Exact resultant certificates

Retain the same integral ideal certificate method. For an interval low*x^beta<=y<=up*x^gamma, a row H has certified identities

    H = sum_r M_j^max(e_j-r,0) G_j^r Q_jr    in Z[A,K]

for each family j with positive exponent e_j=h,m,l. As above, H(a,k) is divisible by an integer with absolute value at least x^T/C, where

    T=h+(2+beta)m+(1+2beta)l,
    C=(100/99)^(h+m+l)*10^max(h,l)*low^(-m-2l).

Writing W=max(i+gamma*j) over nonzero coefficients of H and L=sum |H_ij| up^j, the magnitude is at most L x^W. A strict rational/integer check of W<T and 3^(94(T-W))>CL forces H(a,k)=0 at x>=3^94. Fractional exponents are removed by raising both positive sides to the denominator of T-W. This step requires no congruence on a or k.

Take two such rows in each interval. Remove their nonzero contents and maximal A-powers, then remove factors A-1 and K repeatedly, which are nonzero at every point under consideration. Let the resulting polynomials be f,g in Z[A,K]. They both vanish at a putative (a,k). The resultant D(A)=Res_K(f,g) is checked to be a nonzero polynomial. If both f(a,k)=g(a,k)=0, the fixed-degree Sylvester matrix at A=a is singular (the vector of consecutive powers of k annihilates its rows), even if leading coefficients disappear on specialization. Hence D(a)=0.

For every interval the primitive resultant D=sum_i d_i A^i of degree n has the exact strict leading-term inequality at X=3^94,

    |d_n| X^n > sum_{i<n} |d_i| X^i.

It follows for every |a|>=X by dividing by |a|^n and using |a|^(i-n)<=X^(i-n). Thus D(a)!=0, a contradiction.

### Reproducible exact checks

The [checker](../sims/universal11_20.py), blob aeb22ee73eec66c7929e07ca60bf0e9d141cddab, uses the frozen A13 row generator (repunit_symbolic13.py, ada1e0a197116d85dd2233146abb723210c9da9c) to propose rows. For each selected unstripped H it independently reconstructs the integer ideal-membership identities using gen_review20.py (bd5575bcf8d71069e37fbeb731f62a9c941b00c0). It checks exact weighted degrees and rational height inequalities. The selected resultant, proposed by SymPy, is verified as a polynomial identity by a separate integer Bareiss determinant routine at Dbound+1 distinct integer A-values, where Dbound=deg_K(g)*deg_A(f)+deg_K(f)*deg_A(g). Determinant multilinearity proves the degree bound, so exact agreement at those points proves the identity. All Bareiss divisions are checked to be exact. No root search, heuristic numerical inequality, or successful lattice reduction by itself is used as proof. The leading-term inequality is exact.

Here are the fifteen successful runs at S=94. Rows are the number of short rows; selected indices are 0 and 1 in every case. The last column is the number of independent determinant evaluations.

| Interval i | Rows | Resultant degree | Evaluations |
|---:|---:|---:|---:|
|0|4|22|31|
|1|4|26|45|
|2|2|22|37|
|3|2|26|50|
|4|2|35|56|
|5|4|110|177|
|6|4|110|177|
|7|3|99|155|
|8|5|114|193|
|9|4|113|193|
|10|4|99|169|
|11|3|98|151|
|12|6|98|169|
|13|5|98|157|
|14|7|98|181|

Reproduce in sims with Python 3 and SymPy 1.14: python universal11_20.py 0 5, then ranges 5 7, 7 9, 9 11, 11 13, 13 15 (or all at once on a machine without the local command timeout). The final interval uses lattice dimension 7 and exponent triple (3,2,1); all other lattice parameters come from the frozen TABLE11. Every interval yields a pair with all checks passing. These finite exact calculations establish the asserted large-base theorem in conjunction with the analytic argument.

## Stronger bound for multiples of three

If 3|a, reduction of R_10=dY modulo 3 forces 3 not dividing k and c=2 modulo 3, so c!=0. The fourteen intervals suffice and the original short rows already pass at S=72. Instead of assuming a=0 modulo 9 when a is a signed power of three, enumerate all possible a=0,3,6 modulo 9 and all k that are units modulo 3. The checker reduces every primitive short row and tests every such residue pair. The common zero set is empty: thirteen intervals already give an empty set modulo 3, and interval i=2 gives an empty set modulo 9. Thus the large-base obstruction extends to arbitrary multiples of three, not just prime powers of three.

## Status and next steps

The new universal theorem is an author-level proof with exact reproducible certificates, not yet independently reviewed or fully formalized in Lean. The accompanying Lean work formalizes the different signed-power-of-three certificate layer, not these resultant identities. The cutoff is deliberately effective rather than optimal. Refining interval widths and obtaining pairs of short rows with smaller height thresholds could substantially lower the finite search bound. Do not equate this theorem with the complete original Q3 or count it as a new verified original.
