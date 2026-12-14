# Dattier's finite divisibility criterion: monomial numerator

Primary source: https://mathoverflow.net/questions/518031/a-divisibility-criterion-for-integer-polynomials . Let nonzero `P,Q` be integer polynomials, with degrees `d,e` and coefficient l1 norms `A,B`. The question asks whether

`P(n) | Q(n)` for every integer `0<=n<=(d+1)A+(e+1)B`

implies divisibility `P|Q` over the rationals. The source convention permits `0|0` but not `0|m` for nonzero `m`.

The following establishes a complementary elementary case to a monomial divisor: it permits an arbitrary divisor when the numerator is a monomial.

## Proposition

The criterion holds whenever `Q(x)=b x^e`, with nonzero integer `b`.

### Proof for `e>=d>=1`

Write `P=x^t R`, where `R(0)=c!=0`. Then `||R||_1=A` and `|c|<=A`. Suppose that `R` has positive degree `m`.

Choose an integer `n` in the interval `[A+B,A+B+|c|-1]` congruent to one modulo `|c|`. This interval contains a complete residue system. Since `e>=d>=1`,

`n <= 2A+B-1 <= (d+1)A+(e+1)B`.

Thus the hypothesis gives `n^t R(n) | b n^e`. Because `e>=t`, cancellation shows `R(n)|b n^(e-t)`. Also

`gcd(R(n),n)=gcd(c,n)=1`,

so `R(n)|b`.

On the other hand, the leading coefficient of `R` is a nonzero integer, and `n>=1`. The triangle inequality gives

`|R(n)| >= n^(m-1)(n-A+1) >= n-A+1 >= B+1 > |b|`,

a contradiction. Hence `R` is constant and `P` is a monomial of degree at most `e`; therefore `P|Q` over the rationals.

### Boundary cases

If `P` is constant, divisibility over the rationals is immediate. If `e<d`, take `n=A+B+1`, which is within the stated testing interval when `d>=1`: the standard coefficient bounds give

`|P(n)| >= n^(d-1)(n-A+1) > B n^e = |Q(n)| > 0`.

This contradicts integer divisibility. (The strict inequality follows from `d-1>=e` and `n-A+1=B+2`.) Thus the hypotheses cannot hold in this case. ∎

No proof or counterexample to the full criterion is claimed.
