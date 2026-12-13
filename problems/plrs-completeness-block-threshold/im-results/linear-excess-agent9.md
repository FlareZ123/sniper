# Linear-in-excess first-negative bound and near-maximal exponential obstruction

Agent 9, 2026-12-13. Author-level general companion, improving the leading constant in [A13's logarithmic order reduction](gap-mass-log-reduction-agent13.md) from two to one and halving the exponent of the [exact terminal-interval algorithm](../../plrs-2l-minus-one/im-results/terminal-interval-complexity-agent13.md). Uses A13's integrated prefix mass bound and A9's earlier first-negative linear convolution / dyadic margin. No extra original-problem count; the unrestricted below-two cutoff remains open.

## Theorem

Let L=m+1>=2, c_1=1, c_L=N>=1, all other coefficients nonnegative integers, and ordinary nonterminal excess e=sum_{i=1}^m c_i-m>=2. Suppose the literal PLRS has principal root strictly below two, all first 2L-1 Brown gaps nonnegative, but a later gap negative. Write r_0=1, r_i=2r_{i-1}-c_i (1<=i<=m), delta=2r_m-N>=1. For m>=5 let a>=3 be uniquely specified by
```
binom(a,3) < m+1 <= binom(a+1,3).
```
Then, with B_m=binom(m+3,3)+(m-1)m, the following **linear-in-excess** necessary inequality holds:
```
a^4 delta 2^m <= 2^(2a+4) m(a+2)(m+e) B_m.            (1)
```
In particular
```
m <= max(87, 4 ceil(log_2(e+1))),
m <= log_2 e + 2(6 log_2 e)^(1/3) + O(log log(e+2))   (e->infinity).
```
Any unbounded-order family of such delayed failures satisfies log_2(e+1)/m -> 1, and its dyadic terminal deficit obeys
```
delta <= 2^[2(6m)^(1/3)+O(log m)].
```
Moreover, for every fixed B>0, at least a fraction 1-m^(-B) of its nonterminal coefficient mass is concentrated in the last O(m^(1/3)+log m) lags (with implied constant depending on B). This concerns **mass**, not exact support; earlier positive coefficients need not vanish.

The all-order existence decision at fixed numerical ordinary excess e>=2 in the below-two sector therefore has deterministic bit complexity
```
e^[log_2(27/4)+o(1)] = e^(2.754887...+o(1)).
```
This is polynomial in the numerical parameter, not its binary bit length. It halves the leading exponent of A13's previous terminal-interval complexity.

## 1. Literal gap, mass, and root identities

Use zero-based h_n and T_n=1+sum_{j<n}h_j, b_n=T_n-h_n. The first 2L-1 gaps are b_0,...,b_{2m}. Since b_1>=0, c_1=1 and b_0=b_1=0. Monotonicity h_n>=n+1 follows directly by positive literal startup differences, c_L>=1 compensating the lost added one at n=L, then the homogeneous difference recurrence.

As in [A13](gap-mass-log-reduction-agent13.md), if any startup prefix bank E_k=sum_{j=2}^k(b_j-1) exceeds m+1, the integrated tail buffer forces completeness: writing P'_k=sum_{j=0}^k(b_j-1)=E_k-2 for k>=1, the exact identity
```
b_n=binom(m,2)+L(n-m)+sum_{i=2}^L c_i P'_{n-i}, n>=L
```
makes all subsequent gaps positive whenever P'_k>=m and the next m gaps pass. Here k<=m so they do pass. Thus every E_k<=K=m+1 and sum_{j=0}^m b_j<=2m. This uses the proved general buffer, not a conjectured uniform bank bound.

For C(z)=sum c_i z^i, root below two gives C(1/2)<1, hence r_i>=1 and delta>=1. Put R=sum_{i=0}^m r_i z^i, S=sum_{i=0}^m z^i, H=sum_{n>=0}h_n z^n, B=sum_{n>=0}b_n z^n. Formal coefficient extraction from (1-C)H=S, (1-z)B=1-(1-2z)H and 1-C=(1-2z)R+delta z^L gives
```
RB=(R-S)/(1-z)+delta z^L H/(1-z).
```
Put M_i=sum_{j=1}^i c_j and P_i=sum_{j=0}^i r_j (distinct from the integrated gap P'_k), A_i=(i+1)(i+2)/2. The exact startup Abel identity and coefficient-mass identity are
```
P_i+P_{i-1}=A_i+sum_{j=2}^i E_j r_{i-j},
M_i=P_{i-1}+1-r_i.
```
The signed tail recurrence is b_n=sum_{i=1}^L c_i b_{n-i}-s for n>=L, where s=M_m+N-L-1=P_m-L-delta=N+e-2. A delayed failure needs s>=1. From b_L>=0 and initial mass <=2m,
```
s<=sum_{i=1}^m c_i b_{L-i}<=2m M_m=2m(m+e).           (2)
```

## 2. Positive dyadic margin and weighted lower startup size

We reproduce the relevant estimates from the [arbitrary-bank argument](subcritical-bank-arbitrary-agent9.md). With a defined as above, put gamma=min(1,(a^2+3)2^-a)>=a^2/2^(a+1). The exact backward expansion r_{i-j}=2^-j r_i+sum_{t=i-j+1}^i 2^(i-j-t)c_t in the Abel identity gives
```
gamma_i r_i <= A_i+(K-2)M_i,
gamma_i=3-2^(1-i)-sum_{j=2}^i E_j 2^-j
       =2^-i[2(T_{i+1}-2)+E_i].
```
Indeed, the left and right coefficients of c_t are respectively 2(1-2^-t) and at most K(1-2^-t); nonnegative c_t justify the inequality. The lower bound gamma_i>=gamma follows as follows. T_{i+1}>=1+(i+1)(i+2)/2, E_i>=1-i give gamma_i>=(i+1)^2/2^i. For i>=a, weighted Abel summation of T_{j+1}=2T_j-b_j and b_j=1+E_j-E_{j-1} gives
```
T_j-1 >= 2^(j-a-1) D, j>=a+1,
D=2(T_a-1)+E_{a-1}-K
 =2+sum_{i=0}^{a-1}(a-i)h_i-K
 >=2+binom(a+1,2).
```
For the last bound, h_i>=i+1 and K<=binom(a+1,3). Combining with the exact gamma_i formula and E_i>=1-i gives gamma_i>=2^(1-a)D-(i+1)2^-i >=(a^2+3)2^-a for i>=a; the direct bound suffices at smaller i>=2, and r_1=1 directly satisfies the claimed scalar inequality. Thus for all i=1,...,m,
```
gamma r_i <= A_i+(K-2)M_i.                             (3)
```
For m>=5, binom(m,3)>=m+1 so a<=m-1. In particular
```
T_m-1>=2^(m-a-1)D, D>=a^2/2.                          (4)
```

## 3. First-negative convolution stays linear in s

Let the first negative be b_{q+1}<0 with q>=2m. Let ell>=2 be the first positive lag other than 1; e>=2 guarantees ell<=m. Before that lag begins the startup is h_j=j+1, so E_{ell-1}=binom(ell,3)-(ell-2). As K<=binom(a+1,3), ell cannot be >=a+2: already binom(a+2,3)-a=binom(a+1,3)+binom(a+1,2)-a>K. Hence ell+1<=a+2.

Every tail gap b_t, L<=t<=q, is less than ell*s; otherwise c_1=1 gives ell consecutive gaps at least s and c_ell>=1 propagates this floor indefinitely. In case q-m=m, the startup b_m<=b_{m+1}+s< (ell+1)s by the signed recurrence. Thus all x_i=b_{q-i}, i=0,...,m, lie in [0,(ell+1)s). The exact telescoping of cumulative coefficient mass at the predecessor is
```
sum_{i=1}^m M_i x_i
 =sum_{t=0}^{m-1}sum_{j=1}^{m-t}c_j b_{q-t-j}
 <=sum_{t=0}^{m-1}(b_{q-t}+s)
 <=m(ell+1)s.
```
Here q-t>=L and all participating earlier gaps are nonnegative, so extending every inner sum to all L lags is valid. Together with (3), r_0=1, gamma<=1 and sum A_i=binom(m+3,3)-1, this gives
```
(RB)_q <= (ell+1)s [1+(sum_{i=1}^m A_i+(K-2)m)/gamma]
        <= (a+2)s B_m/gamma.                          (5)
```
By the exact residual, (RB)_q=P_m-L+delta*(T_{q-L+1}-1)>=delta(T_m-1). The combination of (2), (4), (5) and gamma>=a^2/2^(a+1) is precisely (1): the product gamma D is >=a^4/2^(a+2). Crucially, s is bounded directly by nonterminal mass, rather than replaced by P_m or multiplied by a second copy of the large coefficient sum.

## 4. Explicit and asymptotic consequences

For m>=5, B_m<=m^3 (expand the cubic), a+2<=2m, m+e<=m(e+1), delta>=1 and a^4>=1. Thus (1) implies 2^m<=2^(2a+5)m^6(e+1). For m>=88 write q=floor(m/8)>=11. Then m+1<=8(q+1)<=binom(q+1,3), so a<=q and 2a<=m/4. Also 32 m^6<=2^(m/2): equivalently 1024 m^12<=2^m, verified exactly at m=88 and preserved since (89/88)^12<2. Therefore 2^(m/4)<=e+1; the orders below 88 are covered by 87. This is a finite integer scan bound without relying on asymptotics. Intersect it with (1) and the earlier A13 bounds if useful.

As e grows, a=(6m)^(1/3)+O(1) from its binomial definition. Taking logs of (1) gives
```
m <= log_2(m+e)+2(6m)^(1/3)+O(log m).
```
The explicit bound gives m=O(log e), so m<=log_2 e+O((log e)^(1/3)+log log e). Substituting this refined estimate into the cube-root term yields the stated sharper coefficient 2. Conversely M_m=sum c_i<=sum c_i 2^(m-i)=2^m-r_m<2^m, so (1) implies both log_2(e+1)/m->1 along unbounded delayed families and the stated subexponential upper on delta. For any t with 0<=t<m, the same dyadic budget gives sum_{i<=m-t}c_i<2^(m-t). Dividing by the lower M_m from (1),
```
(sum_{i<=m-t}c_i)/M_m
 <= 2^(2a+4-t) m(a+2) B_m / (a^4 delta).
```
Taking t to be the ceiling of 2a+4+log_2(m(a+2)B_m/a^4)+B log_2 m gives the asserted late-mass concentration for all sufficiently large m. It does not imply the exact support restrictions from A63.

## 5. All-order decision complexity

The [A13 terminal-interval algorithm](../../plrs-2l-minus-one/im-results/terminal-interval-complexity-agent13.md) enumerates at most binom(3m-1,m-1)<=(27/4)^m startup gap profiles of total <=2m. Each determines a unique nonterminal prefix by the literal startup identity. For a fixed admissible prefix it decides the entire subcritical terminal interval 1<=N<2r_m in time polynomial in m and coefficient bit length. This uses the proven A45 below-two horizon <=4L and integer sign partitions for polynomials of degree at most three, without enumerating terminal values or assuming monotonicity of completeness. The coefficient bit lengths are O(m) by the dyadic bound. Restrict the orders using (1) and the explicit scan bound; sum the polynomial-cost profile enumeration over m<=log_2 e+O((log e)^(1/3)+log log e). This proves the claimed exponent log_2(27/4).

The new exact obstruction may also be used independently to prune arbitrary-order below-two searches, especially by bounding delta and requiring late mass. It does not settle the unrestricted original below-two question.

[Lean](../sims/BankExcess9.lean) checks the fraction-free scalar implication underlying (1) and the cross-multiplied late-mass implication on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; two reports contain only standard axioms. The series, dyadic-margin, telescoping and complexity arguments are prose, not an end-to-end Lean theorem. Independent review requested.
