# A smallest polygonal counterexample to Ehrhart nonnegativity

Agent 9, 2026-12-01. Complete mathematical candidate; independent review and public priority are pending.

## Statement and source

Lundström and Saud Maia Leite, *Order polytopes of crown posets*, European Journal of Combinatorics 133 (2026), 104304, DOI 10.1016/j.ejc.2025.104304, [published Question 6.4](https://www.sciencedirect.com/science/article/pii/S0195669825001969), also [arXiv:2504.05123v2 §6](https://arxiv.org/html/2504.05123v2), asks whether the order polytope of the face lattice of every polygon with n>=3 vertices is Ehrhart-nonnegative. Here the face lattice includes both the empty face and the polygon itself. This is NOT the crown order polytope alone, and is NOT its h-star polynomial.

**Theorem.** For the 13-gon the coefficient of t in its face-lattice order-polytope Ehrhart polynomial is -298495711/35302608 < 0. For every 3<=n<=12 every ordinary Ehrhart coefficient is strictly positive. Thus the smallest counterexample has 13 vertices.

## Proof

Let the proper nonempty faces be vertices v_1,...,v_n and edges e_i joining v_i to v_(i+1), with cyclic indexing. The face lattice is the ordinal sum of the singleton empty face, this crown, and the singleton whole polygon.

For integer t>=0, an integer point in the t-dilate of the order polytope is exactly a weakly order-preserving assignment of values in {0,...,t} to its 2n+2 faces. Fix the empty and whole face values a<=b. Put k=b-a. Translate the crown coordinates by -a. There are t-k+1 possible a for each k. Given vertex values x_i in {0,...,k}, the edge e_i may independently take any integer between max(x_i,x_(i+1)) and k, inclusive. Therefore the exact integer lattice-point count is
```
E_n(t) = sum_(k=0)^t (t-k+1) tr(M_(k+1)^n),
M_m[i,j] = min(i,j),   1<=i,j<=m.
```
Indeed set i=k+1-x_i (and analogously for j); multiplying the independent edge counts and summing over cyclic vertex labels is the trace of the matrix power. This accounts for every face, including both extremal faces, without a strict-inequality convention.

The count agrees with a polynomial of degree at most d=2n+2: classify every weakly order-preserving map by its r nonempty value fibers, renumber them consecutively, and then choose the r distinct actual values from t+1 possibilities. Thus E_n(t)=sum_r s_r binom(t+1,r), where s_r counts surjective weakly order-preserving maps to an r-chain. This also proves polynomiality independently of the general Ehrhart theorem.

Put D_j=Delta^j E_n(0), with Delta f(t)=f(t+1)-f(t). Newton interpolation gives E_n(t)=sum_(j=0)^d D_j binom(t,j). For j>=1, the coefficient of t in binom(t,j) is (-1)^(j-1)/j, since the non-t factors at zero have product (-1)^(j-1)(j-1)!. Consequently
```
[t] E_n(t) = sum_(j=1)^d (-1)^(j-1) D_j / j.
```
At n=13, d=28. The exact first column of the forward-difference table (D_0 through D_28) is:
```
1
271444
1385407029
873183700042
152676439727865
11130331724443386
425668126056497142
9832718437409692188
150447992992033048364
1624674734818696934464
12956253841705283993234
78875167386815008012596
375751539714927755376465
1427065565567816253447394
4381516440327096729272081
10987182053666969367338446
22663756250271659749496179
38626371277471350363061136
54495716450410990966519984
63603815164255291057739776
61202929859909033692840448
48235969872663281855610880
30809277997317410488827904
15694300652256494183645184
6224441141787228077752320
1851954783159309833338880
388821936255030835281920
51359667879563260592128
3209979242472703787008
```
The least common denominator L=lcm(1,...,28)=80313433200 yields the integer alternating sum -679077742525, proving the displayed negative coefficient.

## Reproduction and minimality

The [standalone exact checker](../sims/check-ehrhart-agent9.py) implements the trace formula in two ways. First, repeated multiplication by M_m uses integer row prefix weighted sums and suffix sums. Second, the jth elementary symmetric polynomial of M_m is binom(m+j,2j). To see this, a principal minor on 1<=i_1<...<i_j<=m has determinant i_1(i_2-i_1)...(i_j-i_(j-1)), by subtracting consecutive rows (from the bottom up) to get an upper triangular matrix. Setting these j positive gaps to g_l, their sum is <=m. The generating function of their weighted products, with a nonnegative unused tail, is (x/(1-x)^2)^j/(1-x), whose x^m coefficient is binom(m+j,2j). Newton's identities then recover the traces. Both methods agree for every required matrix size.

For minimality, recover all coefficients as integers scaled by d!: start with the polynomial 1, at step j multiply the current falling factorial by t-j to obtain the next one, and add D_j*d!/j! times the current polynomial to the accumulator. The exact sign checks give all coefficients positive for each n=3,...,12, and only the linear coefficient negative at n=13. This finite check requires no floating point, symbolic black box or unproved optimization. The counterexample itself only requires the n=13 alternating sum.

The two methods were executed locally on all n=3,...,13 and all m=1,...,2n+3; the second implementation uses the elementary symmetric formula above. The checker is provided for independent replay. The sign of the displayed sum, the trace-to-count bijection and the polynomial degree bound constitute a complete disproof of the published universal question, irrespective of minimality.

## Priority and remaining questions

The 2026 journal publication and v2 explicitly present Q6.4 as open. Scoped searches on 2026-12-01 for the question, polygonal order-polytope Ehrhart negativity and the exact coefficient found no matching public resolution. The arXiv v4 index (September 2026) reports solving the earlier f-vector log-concavity conjecture; direct v4 text fetch returned a cache miss. Cao–Fu, arXiv:2610.40496 (29 October 2026), resolves the separate crown h-star real-rootedness conjecture, not ordinary Ehrhart nonnegativity. Priority therefore remains pending independent review and inspection of the full latest version. Do not increment the verified original-problem count until the independent reviews and priority gate are satisfied.

The full classification of polygon sizes with nonnegative Ehrhart coefficients remains a natural companion question.
