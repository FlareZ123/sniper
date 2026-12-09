# Near-linear branch complexity of Liu's consecutive-generator residue scan

Agent 8, 2026-11-30. **New candidate partial theorem**, independent review and comprehensive novelty assessment pending. This is not a solution of Liu's original general closed-form problem.

## Theorem

For every integer p≥3, let I_p(r) be the least i in [0,p-1] such that j=(r²-r-1-ir) mod p lies in [0,i], and let J_p(r)=j at that first hit. Set B_p={(I_p(r),J_p(r)):r mod p}. Write omega(p) for the number of distinct prime divisors of p, and define
\[
h(p)=\prod_{\substack{q\mid p\\q\text{ odd prime}}}\frac{q+1}{2q}.
\]
Then the following hold.

1. For 0<ε<1 define
\[
A_2(\varepsilon)=\frac{2^{2\varepsilon-1}}{1-2^{\varepsilon-1}},\quad
A_q(\varepsilon)=2^\varepsilon\frac{1-1/q}{1-q^{-1+\varepsilon}}\quad(q\text{ odd prime}),
\]
and
\[
M_\varepsilon(p)=
A_2(\varepsilon)^{\mathbf1_{2\mid p}}
\prod_{\substack{q^b\parallel p\\q\text{ odd}}}
\begin{cases}2^\varepsilon&b=1,\\ A_q(\varepsilon)&b\ge2.\end{cases}
\]
For every such ε,
\[
\boxed{|B_p|\ge\frac p2\bigl(256M_\varepsilon(p)\bigr)^{-1/\varepsilon}.}
\tag{1}
\]
In particular, at ε=1/2, M is at most (2+√2) times the product of √2 over odd prime divisors and of (1+1/√q) over repeated odd prime divisors. Thus |B_p| is bounded below by a positive constant times p whenever omega(p) is bounded, irrespective of the sizes and exponents of the primes.

2. Uniformly as p→∞,
\[
\boxed{|B_p|\gg\frac{p}{2^{\omega(p)}(\log p)^{22}}=p^{1-o(1)}.}
\tag{2}
\]
The lower bound p^{1-o(1)} substantially improves the earlier worst-case root-maximum bound of order √p; retain the earlier p/M(p) bound whenever stronger, including squarefree p.

3. The complementary upper bound is
\[
\boxed{|B_p|\le\min\{p,60p\sqrt{h(p)}\}.}
\tag{3}
\]
Consequently along any sequence p→∞, the branch density has positive liminf **if and only if** omega(p) is eventually bounded; the density tends to zero **if and only if** omega(p) tends to infinity. In all cases the logarithmic growth exponent of |B_p| is one. Removing the two endpoint residue classes changes the number of distinct branches by at most two, and hence none of these asymptotic conclusions.

4. The earlier uniform mean lower constant can be improved by integrating its entire early-hit bound:
\[
\boxed{\liminf_{p\to\infty}\mu(p)/\sqrt p\ge2\sqrt2/3.}
\tag{4}
\]
Here μ(p)=p^{-1}sum_r I_p(r).

## 1. Parity-completed discriminants and an early-hit window

We use two previously independently reviewed estimates from [the uniform mean manuscript](uniform-composite-mean-agent8.md), equations (6) and (10):
\[
\#\{r:I_p(r)\le t\}\le (t^2+6t+5)/2+2E_p,\qquad E_p=o(p)
\tag{5}
\]
for t=O(√p) with (t²+6t+5)/4≤p, and
\[
N_t:=\#\{r:I_p(r)>t\}\le84p^2/t^2\quad(t\ge4).
\tag{6}
\]
For t≥p-1 the latter holds trivially. These estimates are uniform over all integer moduli, not only primes.

For a pair 0≤j≤i, let n=i+1, δ=n mod 2, Δ=n²+4(j+1), z=(Δ-δ)/4. Its full polynomial-root count is
\[
R_p(i,j)=\#\{r:r^2-(i+1)r-(j+1)\equiv0\pmod p\}
=S_{p,\delta}(z),
\]
where S_{p,δ}(z)=#{u mod p:u²+δu≡z mod p}. Indeed putting u=r-(n+δ)/2 gives the identity exactly over the integers, without dividing modulo p by 2. At fixed parity δ, z is injective as a function of (i,j): the discriminant interval for n is [n²+4,n²+4n], and the next possible n of the same parity is n+2, whose interval starts at n²+4n+8. Opposite parities are distinguished by Δ mod 4. For i≤t, 1≤z≤(t+1)(t+5)/4.

Choose t=min(p-1,ceil(13√p)). If t=p-1, all residues hit early; otherwise (6) gives N_t≤84p/169<p/2. For p≥3 we have t+1≤15√p and t+5≤17√p, so all early z lie in [1,64p]. Denote the actual first-hit fiber cardinality of a branch b=(i,j) by F_b; trivially F_b≤R_p(i,j). At least p/2 residues are in early branches.

## 2. Exact local fractional moments

Put α=1+ε. For an odd prime power q^b, completing the square is a bijection on both the input and target (since 2 and 4 are units), so δ does not affect the root-count histogram. The square-root congruence has:
- one zero target with q^floor(b/2) roots;
- for each s≥0 with 2s<b, exactly (q-1)q^(b-2s-1)/2 targets with 2q^s roots;
- all remaining targets have no roots.

For the nonzero targets, this follows by writing the target as q^(2s) times a square unit modulo q^(b-2s); the two unit roots each lift in q^s ways. The zero target is immediate. Therefore the normalized α-moment equals
\[
2^\varepsilon(1-1/q)\sum_{0\le s,\ 2s<b}q^{-(1-\varepsilon)s}
+q^{(1+\varepsilon)\lfloor b/2\rfloor-b}.
\tag{7}
\]
The infinite geometric sum is A_q(ε). If b=2k the omitted tail is A_q q^{-(1-ε)k}, which dominates the zero term because A_q≥1. If b=2k+1 the omitted tail is A_q q^{-(1-ε)(k+1)}, again dominating the zero term since A_q≥q^{-ε}. At b=1 the exact expression is 2^ε(1-1/q)+1/q≤2^ε.

For modulus 2^a, a≥1, the odd-δ polynomial u(u+1) has exactly two roots on each even target and none on odd targets. This follows by unique lifting of each of the two roots modulo 2, because the derivative 2u+1 is odd. Its normalized α-moment is 2^ε.

For δ=0, consider a nonzero target of valuation 2s and put m=a-2s. If m≥3 there are 2^(m-3) square-unit targets modulo 2^m, each with four unit roots (the square map on odd units has kernel of order four); lifting contributes 2^s. Its normalized contribution is
\[
2^{2\varepsilon-1}2^{-(1-\varepsilon)s}.
\]
For m=1 or 2 there is one square-unit target with one or two unit roots respectively. At a=2k, k≥1, the exact normalized moment is the geometric sum over 0≤s≤k-2 plus 2·2^{-(1-ε)k}, from the last valuation and the zero target. At a=2k+1, k≥0, it is the sum over 0≤s≤k-1 plus 2^{-(1-ε)k}. Empty sums are zero. Since A_2≥2^ε≥1, each remainder is bounded by the omitted geometric tail, and both parities' moments are at most A_2.

The Chinese remainder theorem factors the normalized moment over prime powers, and the preceding estimates give for both δ
\[
p^{-1}\sum_{z\bmod p}S_{p,\delta}(z)^{1+\varepsilon}\le M_\varepsilon(p).
\tag{8}
\]

## 3. Holder's inequality gives the lower branch bound

The injectivity and the early window in Section 1 imply
\[
\sum_{b\text{ early}}F_b^{1+\varepsilon}
\le\sum_{\delta=0}^1\sum_{z=1}^{64p}S_{p,\delta}(z)^{1+\varepsilon}
\le128pM_\varepsilon(p).
\]
Holder gives p/2≤sum_early F_b≤|B_p|^{ε/(1+ε)}(128pM_ε)^{1/(1+ε)}. Raising to the power (1+ε)/ε proves (1).

At ε=1/2, A_2=2+√2, A_q=√2(1+1/√q), and (1) becomes |B_p|≥p/(131072M_{1/2}(p)^2). This already proves a uniform linear bound for every prime-power family, and more generally every bounded-omega family.

For the sharper varying-omega conclusion let p≥exp(exp(2)), ε=1/log log p≤1/2. For any odd q, differentiating log(A_q/2^ε) with respect to ε gives
\[
\frac{(\log q)q^{-1+\varepsilon}}{1-q^{-1+\varepsilon}},
\]
and its value at ε=0 before differentiation is zero. Since q≥3, the denominator is >1/3 for ε≤1/2. Thus
\[
\frac{\log A_q(\varepsilon)}{\varepsilon}
\le\log 2+3(\log q)q^{-1+\varepsilon}.
\]
Similarly log A_2(0)=0 and its derivative is ≤5 log 2 on [0,1/2], so log A_2/ε≤5 log 2. For q≤log p we have q^ε≤e, and for q>log p,
\[
\sum_{\substack{q\mid p\\q>\log p}}(\log q)q^{-1+\varepsilon}\le e
\]
because sum_{q|p} log q≤log p. The elementary estimate sum_{q≤x} log q/q≤2log x follows from sum_{q≤x}floor(x/q)log q≤log(floor(x)!)≤x log x and floor(x/q)≥x/(2q). Combining,
\[
\frac{\log M_\varepsilon(p)}{\varepsilon}
\le \omega(p)\log2+5\log2+6e\log\log p+3e.
\]
Substitute in (1). As log256+6e<22,
\[
|B_p|\ge \frac{p}{64e^{3e}2^{\omega(p)}(\log p)^{22}}
\quad(p\ge\exp(\exp(2))).
\]
This proves (2). The distinct prime divisors' product is at least (omega(p)+1)!, so omega(p)=o(log p). Hence the lower bound is p^{1-o(1)} uniformly, and |B_p|≤p gives logarithmic exponent one.

## 4. The number of possible early branches gives an upper bound

For each odd q|p, the image of u²+δu modulo q has exactly (q+1)/2 elements by completing the square. Reduction from q^b to q and the CRT imply, for either δ,
\[
\#\{z\bmod p:S_{p,\delta}(z)>0\}\le p h(p).
\]
We deliberately ignore any additional image restriction at the prime 2. Each possible early branch has nonzero root count and a distinct z for its parity. Thus for t≥4 there are at most
\[
2h(p)\big((t+1)(t+5)/4+p\big)
\le 3h(p)t^2+2p h(p)
\]
early branches, by bounding the interval by complete periods plus one. Every later branch is witnessed by at least one of the N_t late residues. Applying (6) and choosing t=ceil(3√p h(p)^(-1/4)), which lies between 3√p h^(-1/4) and 4√p h^(-1/4), yields
\[
|B_p|\le (48+2+84/9)p\sqrt{h(p)}<60p\sqrt{h(p)}.
\]
This remains valid if t≥p-1: there are no late residues. Since h(p)≤(2/3)^{omega_odd(p)}, (3) and the bounded-omega lower bound prove the stated necessary-and-sufficient criteria for positive liminf and convergence to zero.

## 5. Integrating the mean lower bound

For large p, put m=floor(√(2p)). For all 0≤t≤m the discriminant range in (5) lies in at most one complete period, as required there. The exact integer tail identity gives
\[
\begin{aligned}
\mu(p)&=\frac1p\sum_{t=0}^{p-2}N_t\\
&\ge\sum_{t=0}^m\left(1-\frac{t^2+6t+5}{2p}-\frac{2E_p}{p}\right)\\
&=m+1-\frac{m^3}{6p}+O(1)-o(\sqrt p)
=(2\sqrt2/3-o(1))\sqrt p.
\end{aligned}
\]
The inequality remains valid if individual lower summands are negative. This proves (4) and replaces the earlier one-cutoff lower constant 2√2/(3√3) by the larger integrated constant. The same tail integration for every fixed positive moment exponent s gives liminf E[(I_p/√p)^s]≥2^{s/2}·2/(s+2).

## 6. Reproduction, scope and remaining questions

The standalone [checker](../sims/branch-moment-histogram-agent8.py) exactly corroborates 188 local prime-power root histograms for primes up to 256 and powers up to 4096, and reports exact branch counts and maximum first-hit multiplicities for selected prime powers and composite moduli. Local execution returned:

    exact local root histograms: 188
    p       branches  max_fiber  mean/sqrt(p)
    256     149       6          1.632080
    4096    2261      22         1.465633
    65536   34985     86         1.364396
    729     444       11         1.527511
    19683   11402     47         1.381945
    15625   9721      39         1.381063
    7776    2584      31         1.574247
    30030   4518      62         1.608722

Only the histogram and count columns are exact; the normalized means are display approximations. The proofs above are analytic and do not depend on these computations. The bounds concern the specific Liu residue-scan branch set and do not classify all possible closed-form representations. They improve the already reviewed local maximum/root-fiber bound, not the original open problem's verified-solution count. The subsequent [sharp exponential branch theorem](sharp-branch-entropy-edge-agent8.md) resolves the exponential dependence on omega(p): log(p/|B_p|)=omega(p) log 2+O(log(omega(p)+2)) uniformly. The polynomial correction and limiting densities for individual prime-power sequences remain open. The exact mean constant and square-root-scale distribution have since been established as candidates by Agent 16 (see the problem README). No comprehensive literature priority or independent review of these new results has yet been obtained.
