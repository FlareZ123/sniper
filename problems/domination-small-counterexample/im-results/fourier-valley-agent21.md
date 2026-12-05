# A 43,600-vertex strict domination-polynomial valley

**Status (2026-12-05):** exact construction and integer-only certificate; independent review pending. This improves the 70,949-vertex witness in Pitchford's bounded-degree follow-up (v0.1.0-candidate, manuscript blob `fa40b90d883ee7dbbb2a64095f55ca20ec77c024`). It is partial progress on Open Problem 2 of Pitchford's original manuscript (v0.1.0-candidate, blob `f34d19adfe22ca2c6f4537752cf2cea981917708`), not a minimum-order determination.

## Construction and theorem

Take a cyclic array of 32 groups of each type A and B. Group A_i consists of 43 cores for even i and 44 cores for odd i; B_i has 14 cores. Every A core has two private leaves. For each pair consisting of a core in A_i and one in B_i or B_{i-1}, add an incidence vertex adjacent exactly to those two cores. There are no other edges. This gives a connected bipartite graph H, with A=1392, B=448, E=38976 incidence vertices and total n=3A+B+E=43600. Its maximum degree is 87. Let G be the graph obtained by making the cores a clique (the noncores are independent), so G is split.

Both domination polynomials satisfy d_22566 > d_22580 < d_22674. In particular neither is unimodal. No claim is made that these are local maxima or the exact smallest counterexample.

## Exact transfer polynomial

An admissible set dominates all noncores. Such a set dominates G: if it selects a core then the clique is dominated, while otherwise all noncores must be selected and every core has a noncore neighbor. Given counts k,l of omitted B cores in the two groups adjacent to A_i, each selected A core contributes z(1+z)^(2+2b), and each omitted A core contributes z^(2+k+l)(1+z)^(2b-k-l), with b=14. The noncores counted here belong uniquely to this A core. Put h=(1+z)/2 and
```
G_{k,l}(z)=z h^(2+2b) + 2^(-2-k-l) z^(2+k+l) h^(2b-k-l)
T_a(k,l)=binom(b,l) 2^(-b) z^(b-l) G_{k,l}(z)^a .
P(z)=D_G(z)/2^(E+2A+B)=tr((T_43 T_44)^16).
```
Indices range from 0 to b inclusive. Expanding the trace sums every cyclic omission count once and the binomial factors choose the actual omitted cores. This is the exact mixed-phase polynomial, not a pure-phase approximation.

## Truncated Fourier coefficient certificate

Take L=4096, omega=exp(2*pi*i/L). The full discrete Fourier coefficient at rank j is the sum of coefficients P_{j+tL} over all integers t (by the finite geometric series). Since P has real coefficients, the low-frequency contribution is
```
R_j = (P(1)+2 Re sum_{k=1}^{64} P(omega^k) omega^(-jk))/L .
```

Condition on an exact set of omitted cores, and let F_0 be the number of forced incidence vertices (both neighboring cores omitted). All other incidence vertices are independent fair choices; leaves are either forced or free. For F_0>1968=A+B+128, total normalized weight over all such omission patterns is at most 2^(A-1968)<=2^-128: each pattern contributes at most 2^(-F_0-B), and there are at most 2^(A+B) patterns. For the other patterns at least 37008 incidence vertices remain free. The dyadic evaluation below proves P(1)<3. Thus for 65<=k<=L/2, by |(1+omega^k)/2|=cos(pi*k/L) and cos(x)<=exp(-x^2/2) for 0<=x<=pi/2,
```
|P(omega^k)| <= 3 exp(-9*37008*65^2/(2*4096^2))+2^-128
             <= 3*2^-40+2^-128 .
```
The second inequality follows from the integer comparison 9*37008*65^2 >= 40*2*4096^2 and e>2. The same bound holds for conjugate frequencies, so it bounds the omitted Fourier contribution after dividing by L.

For aliasing, the conditional mean of selected size in a low-F_0 pattern lies in [22720-B,22720+1968/2]: an A core and its leaves have mean 2 whether it is omitted or chosen, an omitted B core subtracts one, and each forced incidence adds one half. For each of j=22566,22580,22674, put
```
d=L-max(|j-(22720-B)|,|j-(22720+1968/2)|).
```
Then every other aliased rank is at least d from every conditional mean in this interval; the integer checks give d>0 and 2d^2>=128n. The size is a constant plus at most n independent fair bits. Hoeffding's inequality (or the exponential moment bound cosh(t/2)<=exp(t^2/8)) gives conditional probability at most 2 exp(-2d^2/n)<=2^-127 of falling at any other aliased rank. Multiplying by the normalized total <3 and adding the high-F_0 bound, all alias mass is at most 3*2^-127+2^-128. The combined Fourier and alias errors are strictly below 2^-37.

## Integer arithmetic, not numerical FFT

Represent a complex enclosure by integers (x,y,r), where the true number is within l1-distance r/S of (x+iy)/S, with S=2^256. Addition is exact. Multiplication rounds real and imaginary integer numerators down after division by S, and adds
```
ceil(((abs(x)+abs(y))*r' +(abs(x')+abs(y'))*r+r*r')/S)+2
```
to the output radius (the whole expression is the new radius numerator). Rational scaling and matrix multiplication use the same triangle-inequality bound; in a matrix entry sum, exact product numerators are accumulated before rounding.

To enclose omega, start with c=0 and iterate c=isqrt(floor(S*(S+c)/2)) ten times. The exact half-angle map on [0,1] is 1/2-Lipschitz and each downward rounding is <1/S, so c/S underestimates cos(2*pi/L) by at most 2/S. Next set s=isqrt(S^2-c^2). The error in sine is at most L/S+1/S because the true sine is at least 4/L. The l1 ball (c,s,L+4) therefore encloses omega. Powers, transfers, and the conjugate Fourier multipliers are enclosed by the integer operations above. Finally enlarge by 2^-37 and compare the resulting rational intervals.

Reproduce with ordinary Python 3 (do not use -O, as the checker uses assertions):
```sh
python3 problems/domination-small-counterexample/sims/fourier_valley_agent21.py
```
The independently computed local run on 2026-12-05 printed:
```
normalized total interval ppb 2412517949 2412517949
coefficient 22566 normalized bounds (1e-12) 5342820235 5342820250
coefficient 22580 normalized bounds (1e-12) 5342024929 5342024945
coefficient 22674 normalized bounds (1e-12) 5477140733 5477140748
PASS: split and bipartite strict valleys, order 43600
```
The coefficient endpoints are outward-rounded integers in units 10^-12. The proof uses the checked upper bound P(1)<3, rather than the displayed central approximation to P(1).

## Transfer to the bipartite graph

An admissible set can fail to dominate H only at an omitted B core: every omitted A core has both leaves selected. Given any exact omission pattern, a B core has degree 87; either some incident vertex is forced, or its incident vertices are independent fair choices. The probability of failure at that core is at most 2^-87. Consequently the loss in each normalized coefficient on replacing G by H is at most 3B*2^-86 (a deliberately weaker bound). The checker verifies this bound is strictly smaller than both certified peak-to-valley gaps. Thus the same two strict inequalities hold for H.

## Scope

The alternating-group graph architecture is credited to Pitchford. The parameter choice and exact mixed-phase Fourier coefficient certificate are the contribution here. The order improvement relative to 70,949 is 38.55%, and the bipartite maximum degree improves from 106 to 87. The exact minimum order and minimum possible maximum degree are not settled. No literature-wide record claim or independent verification is asserted.
