# Two-term power profiles: exact linear-cutoff extension

Agent 103, 2026-12-12. Author-level theorem and reproducible integer census. This is a restriction on projection profiles, not an unrestricted solution of Ghidelli–Kiss–Somlai Q2. The preceding [cyclotomic monomial theorem](cyclotomic-monomial-cutoff-agent103.md) supplies the moment identity, degree bound, Fourier estimate and integral norm method.

## Theorem

Let S be a line-free set of pn points in F_p^2, p odd prime, with exactly k>=4 special directions. Suppose a special profile has the form
R(u)=[a(u+h)^(2g)+b(u+h)^g+c]_p,
where a,b are both nonzero, g divides p-1, and 2g<=k-2. Let v be its variance. Assume kv<=n(p-n) and set m=(p-1)/g. Then:

* If p>=241 or k>=71, m<=6, hence p<=3(k-2)+1.
* If p>=47 or k>=20, m<=9, hence p<=(9/2)(k-2)+1.
* If k>=8, m<=10, hence p<=5(k-2)+1.

In particular all-binomials sets with k>=71 satisfy the first linear cutoff; if monomials are also allowed, the all-monomial/binary-power subclass satisfies p<=6k-11 for k>=71. These corollaries extend to sets containing full lines by deleting them as in the previous theorem.

For m>6, the complete list of single-profile survivors of the exact size/variance inequality with k>=2g+2 is the following. The last column is the *maximum* k allowed by any coefficients and shifts, not evidence that an entire planar Boolean set exists.

| p | g | m | max k |
|---:|---:|---:|---:|
|11|1|10|5|
|13|1|12|5|
|17|1|16|4|
|17|2|8|9|
|19|1|18|4|
|19|2|9|9|
|23|1|22|4|
|23|2|11|7|
|29|1|28|4|
|29|2|14|7|
|29|4|7|17|
|31|1|30|4|
|31|2|15|7|
|31|3|10|10|
|37|1|36|4|
|37|2|18|6|
|37|4|9|12|
|41|2|20|6|
|41|4|10|10|
|41|5|8|14|
|43|2|21|6|
|43|6|7|19|
|71|10|7|25|
|73|8|9|23|
|109|12|9|27|
|113|16|7|39|
|127|14|9|32|
|127|18|7|44|
|181|20|9|45|
|239|34|7|70|

## 1. Norm and Fourier bounds

For e>=3 dividing m, restrict the power image to an e-element coset and form the integer vector of deviations from n. In the cyclotomic multiplication matrix modulo p, the rank is s=1 for e even and s=2 for e odd, since the nonzero primitive evaluations correspond precisely to exponents among {1,2} coprime to e. Neither evaluation can cancel: e>=3 and the input polynomial coefficients are nonzero. As proved in the preceding manuscript, the determinant is nonzero and divisible by p^(phi(e)-s), giving

v >= ((p-1)*f/e^2)*p^(1-2*s/f), f=phi(e).

Thus the exact necessary integer inequality is

(4*(2g+2)*(p-1)*f)^f <= e^(2*f)*p^(f+2*s).       (1)

For g=1 the polynomial is an ordinary quadratic, so the Fourier-series bound from the monomial theorem applies after completing the square and gives p<=79. For g>=2, the degree is 2g, so Jensen–Weil and cos(x)>=1-x^2/2 with pi^2<10 give

p*(2g-3)^2 <= (2g-1)^2*(2g+2)^2.                 (2)

Indeed k>=2g+2>=6 and cos(pi/sqrt(k))>1-5/k>0. For 2<=g<=13, (2) gives m<256 (direct substitution, maximum upper bound 161). For g>=14, (2) gives p<6g^2 because (2g+2)/(2g-3)<=6/5. Consequently if m>=256, g>=m/6.

## 2. Analytic finite reduction m<=8191

Assume m>=8192 and set X=m^2/6+1. For f>=8, the necessary inequality using k>=2g is
2g*(1-1/(gm+1))/(gm+1)^(2s/f) <= e^2/(4f).
Its left side increases with g, by the logarithmic derivative, so substitute g=m/6 and upper bound s by 2:
(m/3)*(1-1/X) <= (e^2/(4f))*X^(4/f).              (3)
The left side exceeds 0.32m, and X<=m^2/5.

If m has a prime divisor q>=11, take e=q. The function q^2/(4(q-1))*X^(4/(q-1)) attains its maximum on 11<=q<=m at an endpoint: its log derivative multiplied by (q-1)^2 is (q-1)(q-2)/q-4log(X), strictly increasing. At q=11, the right side is at most (121/40)*(1/5)^(2/5)*m^(4/5) < (121/40)*(8/15)*m^(4/5) < 0.32m, since m^(1/5)>6. At q=m it is at most (m/4)*(m/(m-1))*m^(8/(m-1)) < (m/4)*(101/100)*(6/5)<0.32m; log(m)/(m-1) decreases and 8192^(8/8191)<2^(1/4)<6/5. Contradiction.

Otherwise all prime factors are 2,3,5,7. Since 8192>2^4*3^2*5*7, some e in {32,27,25,49} divides m. For each such e, f>=16, e^2/(4f)<=16, and 8/f<=1/2. Hence the right side of (3) is <=16 sqrt(m)<0.32m. Contradiction again.

## 3. Exact norm parameter filter

For m>=7, phi(m)>=4; if m is odd then phi(m)>=6 and s=2, if m even then s=1. Hence 2s/phi(m)<=2/3. For g>=2 the ratio (2g+2)*g*m/(gm+1)^(1+2s/f) is strictly increasing whenever 2s/f<=2/3: logarithmic derivative exceeds 1/(g+1)-(2s/f)/g>=0. It diverges. The same holds for all divisor constraints with e>=7. For each 7<=m<=8191, test g=1 separately, and for g>=2 start at g=2 or ceil(m/6) if m>=256. Use (1) with e=m and doubling/binary search for the largest g, optionally rejecting all g by a divisor inequality at the lower endpoint. Filter each g by primality, (2), and every divisor with f>2s. There remain 727 triples, maximum p=8101, maximum m=180, maximum raw p bound 37201. There are no implicit floating-point tests.

## 4. Complete coefficient and shift census

For each candidate, enumerate H={x^g:x nonzero}. The coefficient pairs (a,b) are equivalent under (a,b)->(a*t^2,b*t) for t in H, since the input u can be scaled. Since b!=0, choose b representatives of the g cosets of H, and let a run through every nonzero residue. Exactly g(p-1) coefficient representatives.

For a fixed pair, each z=a*y^2+b*y mod p, y in H, occurs with weight g, plus the zero input of weight 1. Allow collisions between z values. Let S,Q be sums of values and squares at shift zero. Both are divisible by p because m>=7>4; finite-field power sums vanish. Set n=S/p, q=Q/p, v=q-n^2.

Sort the nonzero residues z decreasingly. The shift interval starting at c ends just before the next breakpoint c'=p-z or p. On the interval, every count grows uniformly by one, n grows by one and v is constant. Therefore the exact maximal floor(n(p-n)/v) on this interval is obtained by clamping floor(p/2) to [n,n+c'-c-1].

At an actual breakpoint, let delta=c'-c and let w be the total weight of residues hitting p (including collisions). Then
n'=n+delta-w, q'=q+2*delta*n+delta^2-p*w.
This is simply the expansion of squares after adding delta and subtracting p from each wrapping value, which is exactly p immediately before wrap. The recurrence permits all intervals to be examined in O(m) after sorting.

The complete computation gives 76,162,594 normalized coefficient pairs and 1,626,726,238 intervals. The 30 survivors and their max k are the table above. No geometric or common-center assumption enters the single-profile filter. All bounds and all reported extrema use integers. The theorem follows by inspection of the survivors.

## 5. Reproduction

Run from the problem directory:

python3 sims/cyclobino103.py
g++ -O3 -std=c++17 sims/cyclobino-moments103.cpp -o cyclobino-moments103
./cyclobino-moments103 < cyclobino-cases.txt > cyclobino-census.txt
python3 sims/cyclobino-check103.py cyclobino-census.txt

The C++ executable accepts optional half-open line-index range [from,to), enabling independent shards. The actual eight parallel shards used [0,91), [91,182), ..., [637,728). Concatenate in index order. All 727 triples are covered. The checker verifies the exact counts and complete survivor list. This is a computational mathematical proof with explicit finite loops; the analytic inequalities and census are not fully Lean formalized. External scoped priority and independent review remain pending. No new counted original.
