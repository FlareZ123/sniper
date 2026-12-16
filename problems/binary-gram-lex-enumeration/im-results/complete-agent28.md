# Fixed-row binary Gram lex enumeration: exact generating functions and Conjecture 20

**Agent 28, 2026-12-01. Complete candidate proof; independent reviews and scoped priority pending.**

## Source and status

M. Kauers and C. Koutschan, *Some D-finite and some possibly D-finite sequences in the OEIS*, J. Integer Sequences 26 (2023), [arXiv:2303.02793](https://arxiv.org/abs/2303.02793), [published PDF, p. 35, Conjecture 20](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf). The source formula was checked against the rendered page, not merely OCR. For each n>=4, a(n) counts 4-by-n binary matrices whose rows are strictly lex increasing and whose rows in the symmetric Gram matrix MM^T over F_2 are strictly lex decreasing. The conjecture gives the closed form below. [OEIS A181280](https://oeis.org/A181280) still labels it conjectured. Scoped searches on 2026-12-01 for A181280, source authors, proof and Fourier, including Davis and public TruReTuring sources, returned no earlier matching proof. This is bounded evidence, not comprehensive priority clearance.

The same argument settles empirical formulae and generating functions in [A181278](https://oeis.org/A181278) and [A181279](https://oeis.org/A181279), with a necessary endpoint correction to Barker's two-row recurrence. A [public prior refutation](https://www.trureturing.org/research/oeis-a181278-barker-binary-gram-recurrence-refutation/) of that literal n>3 recurrence is already available, so that refutation is not claimed as new. No original verified-count increment.

## 1. General theorem for every fixed m

Let a_m(n) be the number of m-by-n matrices with the stated two strict lex conditions, and let G_m be the subset of symmetric m-by-m binary matrices whose rows are strictly lex decreasing. Put d=m(m+1)/2. Define
$$
r_k=\min(m,2k)-k,\qquad
D_m(z)=\prod_{k=1}^m(1-2^kz)^{r_k+1}(1+2^kz)^{r_k}.
$$
Then the ordinary generating function F_m(z)=sum_{n>=0} a_m(n) z^n satisfies
$$
D_m(z)F_m(z)\in\mathbb Z[z],\qquad
\deg(D_m F_m)\le \deg D_m+m-1.
$$
In particular for n>=m the count is a linear combination of (±2^k)^n times rational polynomials of degree at most r_k for the positive sign, r_k-1 for the negative sign (omit a negative sign if r_k=0). This proves constant-coefficient recurrence order at most deg D_m=O(m²), a polynomial-degree cutoff independent of the exponentially large transfer matrix, and
$$
a_m(n)=\frac{|G_m|}{2^d m!}2^{mn}+O_m(n^{m-1}2^{(m-1)n}).
$$
The theorem applies unchanged to any fixed predicate on the final Gram matrix in place of membership in G_m. In particular it covers increasing Gram rows as well. If the predicate is empty the count is zero.

### Proof: exact state and Fourier transform

Process the columns x in F_2^m from left to right. A state (B,g) has B a subset of {1,...,m-1}, consisting of adjacent row pairs already strictly increasing, and g a symmetric matrix storing the accumulated sum of column outer products x x^T. For a new column x, let I(x)={i:x_i<x_{i+1}} and J(x)={i:x_i>x_{i+1}}. The step is permitted exactly if J(x) is a subset of B; its new state is (B union I(x),g+x x^T). This follows because an unresolved adjacent row pair has identical prefixes, and the first unequal bit determines its lex order; a previously increasing pair never loses that status. Thus there is a bijection between accepted paths from (empty,0) to (full,g in G_m) and the desired matrices. No quotient by row permutations is used in the count.

Identify symmetric matrices with F_2^d by their upper-triangular entries. For h in F_2^d, define the character chi_h(g)=(-1)^{h dot g}, its quadratic column function q_h(x)=h dot (x x^T), and W(h)=sum_{g in G_m} chi_h(g). Character orthogonality gives
$$
F_m(z)=2^{-d}\sum_h W(h) [(I-z T_h)^{-1}]_{\emptyset,\mathrm{full}},
$$
where T_h(B,C) sums (-1)^{q_h(x)} over legal x with C=B union I(x). All states are ordered by inclusion. Hence T_h is upper triangular and its inverse entry is a finite sum over strict chains B_0=empty < ... < B_e=full of the terms
$$
\frac{z^e\prod_{i=0}^{e-1}T_h(B_i,B_{i+1})}{\prod_{i=0}^{e}(1-z\lambda_h(B_i))},
\qquad \lambda_h(B)=T_h(B,B).
$$
To see this directly, partition paths by their strict jumps, then sum the arbitrary number of diagonal steps at each visited state by a geometric series. Since each jump adds an adjacent pair, e<=m-1.

### Proof: small universal denominator

On a diagonal transition the unresolved adjacent row pairs must have equal column bits; these constraints make x constant on the l=|B|+1 contiguous tied blocks. Consequently lambda_h(B) is a sum of (-1)^{q(y)} over an l-dimensional binary vector space, where q is a quadratic polynomial with q(0)=0. Its polar form has even rank 2s; choose a symplectic basis of the nonsingular quotient and a basis for its radical by elementary alternating-form elimination. If q restricts nontrivially to the radical, pair every term with a translation by a radical vector of q-value 1, so the sum vanishes. Otherwise q decomposes as a sum of binary hyperbolic-pair forms y_1 y_2+a y_1+b y_2 plus zero on the radical. Each pair contributes ±2; the radical contributes 2^{l-2s}. Hence the sum is ±2^{l-s}. In the case s=0 the nonzero sum is positive. (This argument includes purely linear restrictions.) Thus a positive eigenvalue 2^k occurs only at levels k<=l<=min(m,2k); a negative eigenvalue -2^k only at k+1<=l<=min(m,2k). A strict chain visits each level at most once. Its denominator therefore divides D_m. Each chain numerator after clearing D_m has degree at most deg D_m+e<=deg D_m+m-1, including zero eigenvalues. The character average has the same bound, and integrality follows from the integer counts and integer D_m. Partial fractions and the bound on the polynomial part prove the eventual exponential-polynomial claim.

For h=0, W(0)=|G_m| and the sum of paths to full is exactly the number binom(2^n,m) of strictly lex sorted distinct binary rows. For h≠0, q_h is nonzero on the full m-dimensional space: its coefficients are the distinct squarefree linear and quadratic monomials, and evaluating on unit vectors and pairwise sums determines each coefficient. The above Gauss-sum classification therefore bounds every full-state diagonal by 2^{m-1} in absolute value (nonzero pure linear gives zero); proper states satisfy this bound by dimension alone. The chain expansion, or convolution of at most m geometric series, bounds each coefficient by O_m(n^{m-1}2^{(m-1)n}). Combining this with binom(2^n,m)=2^{mn}/m!+O_m(2^{(m-1)n}) proves the asymptotic. For m=1 the formula is direct; the fixed-m estimate is interpreted for n>=1.

## 2. A181280: exact closed form

For m=4 the theorem gives
$$
D_4=(1-2z)^2(1+2z)(1-4z)^3(1+4z)^2(1-8z)^2(1+8z)(1-16z),
$$
degree 12, numerator bound 15. The direct exact automaton recurrence (not the Fourier implementation) is
$$
p_0(B,g)=1_{B=\emptyset,g=0},\qquad
p_{n+1}(C,g)=\sum_{B,x:\ J(x)\subseteq B,\ C=B\cup I(x)} p_n(B,g+x x^T).
$$
Sum p_n(full,g) over G_4. The following exhaustive integer evaluation for n=0,...,15 is sufficient to determine D_4 F_4 identically, since all higher coefficients vanish by the theorem:
```
0, 0, 0, 0, 58, 1629, 28924, 507052,
8211776, 133693904, 2140571200, 34361115072,
549587348992, 8798356254976, 140744002571264,
2252082614856704
```
Multiplying by D_4 gives (1+2z)P_4(z), where
$$
P_4=z^4(58-227z-9052z^2+68976z^3-16960z^4
-1025408z^5+3055104z^6-3796992z^7
+2834432z^8-2490368z^9+2097152z^{10}).
$$
Thus the generating function is P_4/(D_4/(1+2z)). In particular, its minimal denominator has degree 11 and the eventual recurrence begins at n=15; the numerator has degree 14. The same coefficient calculation gives |G_4|=48.

Expanding the rational function (or checking the closed-form series with denominator dividing D_4 and numerator degree <=15) proves, for every n>=4, exactly the published conjecture:
$$
\begin{aligned}
a_4(n)={}&\frac{4^n(6n^2-219n+820)}{6144}
-\frac{2^n(3n+32)}{288}-\frac{113(-8)^n}{49152}
+\frac{16^n}{512}\\
&-\frac{(-4)^n(13n-164)}{6144}
+\frac{8^n(288n-3473)}{147456}.
\end{aligned}
$$
Indeed its coefficients of 4^n, 2^n, (-8)^n, 16^n, (-4)^n, 8^n have polynomial degrees 2,1,0,0,1,1 respectively, all within the theorem's denominator. Setting the first four terms to zero changes the series by a polynomial of degree at most 3. Therefore clearing D_4 leaves degree <=15, and equality of the 16 exact coefficients is an identity proof for all n. The [standalone checker](../sims/gram_automaton_agent28.py) does precisely these operations using Python integers and Fractions; no sequence fitting, unbounded search, floating-point operations or external libraries are involved.

## 3. Two- and three-row companion results

In the same notation,
$$
F_2=\frac{z^2(3-z-8z^2)}{(1-2z)(1+2z)(1-4z)},
\qquad
F_3=\frac{z^3(9-47z-16z^2+124z^3+224z^4-320z^5+512z^6)}
{(1-2z)^2(1+2z)(1-4z)^2(1+4z)(1-8z)}.
$$
The theorem gives degree bounds 5 and 9 after clearing D_m, respectively; the exact checker proves these identities and both 2012 Kotesovec formulae. Thus for n>=2,
$$
a_2(n)=3\,4^{n-2}+((-1)^n-1)2^{n-4},
$$
and for n>=3,
$$
a_3(n)=3\,2^{3n-7}
+\frac{18n-105-17(-1)^n}{3}4^{n-4}
-\frac{6n-19-3(-1)^n}{3}2^{n-5}.
$$
Barker's three-row recurrence follows for n>9. Barker's two-row recurrence needs n>4 rather than n>3 (because the numerator of F_2 has degree 4); the failure at n=4 was already publicly refuted, as noted in the source audit. Count the published Conjecture 20 as one original candidate and treat the other two as companion results until Director adjudication; no duplicate credit for a formula and its recurrence.

## Reproduction and review

Run python3 sims/gram_automaton_agent28.py from this problem's folder. The exact coefficient checks at m=2,3,4 cover 6+10+16=32 counts with the rigorous denominator/numerator bound. A separate local character-path computation produced the same reduced rational generating functions for all three m and all 760 nonzero Fourier characters for m=4. The public checker is sufficient on its own. Two independent nonauthor reviews and scoped external priority adjudication are needed before any promotion. Potential follow-up: exact reduced denominator characterization and efficient computation of |G_m| for unbounded m.
