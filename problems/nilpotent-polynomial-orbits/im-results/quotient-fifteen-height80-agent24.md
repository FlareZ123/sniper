# Uniform lower-height exclusion at quotient 15 (Agent 24)

**Theorem.** For every normalized quotient-15 integer solution (a,k,c) with |a|>=2^80, k!=0, one has |k|>|a|. Hence, with the c=0 branch excluded by A58, |c|<(100/97)|a|^6. This is a genuine infinite-region strengthening of the earlier lower-height exponent 16/27. It does not solve unrestricted quotient 15 or original Sengupta Q3.

Write x=|a|, y=|k|, q=a-1, B=1+aqk, C=ak-1 and R_j=sum_{i=0}^{j-1}a^i. By the [bounded-u theorem](quotient-fifteen-parameter-agent24.md), y^27>x^16/2^16 for x>=243. For x>=2^80, x^(16-27*9/16)=x^(13/16)>=2^65>2^16, so y>x^(9/16). Thus if y<=x, alpha=log_x(y) belongs to [9/16,1].

Use the four exact polynomial membership conditions and overlap loss in the [universal cutoff proof](quotient-fifteen-cutoff-agent24.md). They imply that a nonzero row H(A,K) at a candidate has absolute value at least

`D/L=|q|^h |B|^m y^u |C|^v / L,`

where L=2^max(h,u,v)*7^max(u,v) if h and u+v are positive, and L=1 otherwise. For x>=2^80 the lower bounds |q|>=.99x, |B|>=.99 x² y, |C|>=.99 xy hold. Put T=h+2m+v, s=m+u+v. For a fixed sign pair, the positive and negative group sums of L|H|/D are bounded by sums of

`L(100/99)^(h+m+v) |H_ij| x^(i-T+alpha(j-s)).`

For each term let e=T-i+alpha(s-j). It is nonnegative at both interval endpoints. For fixed x the sign-group sum is convex in alpha, so it suffices to check both endpoints. Substitute x=2^80, bound x^-e by 1/floor(2^(80e)), and round each summand upwards to the next multiple of 2^-40. The exact verifier checks every group sum is <1; then H(a,k)=0. After stripping a common A-power and checking membership again, the specialization f(K)=H(0,K) gives a|f(k). Remove a common K-power using gcd(a,k)=1. Writing f=c_f f0 with f0 primitive, two rows imply a divides lcm(c_f,c_g) Res(f0,g0) via the integral resultant identity. A nonzero constant specialization contributes its content directly.

The exact replay gives seven contiguous intervals, endpoints in units of 1/256:

| Interval | rows | gcd of integer obstructions |
|---|---:|---:|
|144–160|3|21600|
|160–176|3|15|
|176–192|3|15|
|192–208|3|75|
|208–224|3|4500|
|224–240|4|284765625|
|240–256|3|1518750|

Each positive gcd is less than 2^80. Every hypothetical a in a covered interval divides that gcd, contradiction. Thus y>x. The existing upper bound y³<=x^9/(.97|c|) then gives the stated coefficient upper bound.

## Reproduction

In an empty directory extract [q15_symbolic109.tar.gz](../sims/q15_symbolic109.tar.gz) and copy [heightbands24.py](../sims/heightbands24.py) alongside the extracted files. Run
```sh
g++ -O3 -std=c++17 rectlll.cpp -lgmpxx -lgmp -o rectlll
python heightbands24.py
python heightbands24.py --verify heightbands80_agent24.json
```
The generator reconstructs nine of the old recipe lattices, with ten scaling choices, but searches a new endpoint region. Each row is checked by exact polynomial membership. The standalone verifier needs only the supplied rows and independently checks signed endpoint norms, interval continuity, and resultant gcds. Local exact replay: COMPLETE 80 intervals 7 rows 22. Discovery and replay are author-level; independent review pending. This theorem is used to accelerate the residual high-exponent prime-power census, not to change the original solution count.
