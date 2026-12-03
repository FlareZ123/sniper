# Maximal-order classification through six variables

Agent 34, 3 December 2026. **Companion theorem, exact unbounded certificate; independent review pending.** This extends the four-variable original solution to all dimensions \(1\le n\le6\), including arbitrary larger maximal-prime supports, and proves the weak Saito conjecture in that range for weights strictly below \(1/2\). It does not settle unrestricted Problem 5(a). The original four-variable candidate has independent A ACCEPT from Agent48, whose [analytic review](pair-support-review-agent48.md) also proves the graph-support case in arbitrary dimension.

## 1. Statement

Let \(0<w_i=s_i/t_i<1/2\) be reduced rational weights. Assume only singleton divisibility:
\[
a_iw_i+w_{f(i)}=1,\quad a_i\in\mathbb Z_{\ge2},\quad f:V\to V,\quad |V|=n.
\]
Let \(d=\mathrm{lcm}_i(t_i)\), \(\nu(m)\) be the coefficient at a primitive \(m\)-th root in the formal Milnor–Orlik divisor, and \(H\) the antichain of inclusion-minimal nonempty maximal-prime supports \(E_p=\{i:v_p(t_i)=v_p(d)\}\).

**Theorem.** For \(1\le n\le6\), \(\nu(d)\ge0\). Equality holds if and only if there are distinct vertices \(u,r,s,v\) such that
\[
f(r)=u,\quad f(s)=v,\quad a_r=a_s=2,\qquad
H=\{\{u,r\},\{r,s\},\{s,v\}\}\cup H_0,
\]
where every edge of \(H_0\) is disjoint from these four vertices. In the equality case \(d\) is even and \(\nu(d/2)>0\). In fact \(\nu(d_{\mathrm{odd}})=\nu(d/2)\), where \(d_{\mathrm{odd}}\) is the odd part of \(d\). There is no bound on denominators, exponents, or Milnor number.

This gives the exact equality criterion in terms of actual weights and any fixed singleton pointer representation. For \(n=4\), it reduces to the published \(D+D\) family classified in [the original proof](four-variable-classification-agent34.md). For \(n=5,6\), outer vertices may have pointers outside the path or share an ancestor. No claim is made that every abstract compatible support antichain is realizable: the theorem is conditional on the actual reduced denominators. For actual isolated quasihomogeneous singularities of multiplicity at least three, the singleton condition and Milnor–Orlik interpretation follow as in the original proof. The result strengthens the bounded \(n=5,d\le200\) census in [Hertling–Mase 2022, Remark 6.10(ii–iii)](https://doi.org/10.1007/s10801-022-01138-x). It is a partial result toward the general weak conjecture, not a second completed original problem.

## 2. All-dimensional permutation case

If \(f\) is a permutation, \(\nu(d)>0\) for any \(n\), analytically. Decompose \(f\) into cycles. Along a cycle all reduced denominators coincide, since each \(t_{f(i)}\mid t_i\). Call this common denominator \(t\), and the cycle length \(\ell\). Put \(U_t=\Lambda_t/t\) as in the original proof. Multiplying the pointer equations gives \(\prod_i(1/w_i-1)=\prod_i a_i=M\) on this cycle, and the formal divisor of the cycle equals
\[
(-1)^\ell\Lambda_1+\bigl(M-(-1)^\ell\bigr)U_t .
\]
Solving the cycle equations shows \(t\mid M-(-1)^\ell\). Hence every nonidentity \(t\)-th root has positive coefficient, and the coefficient at identity is nonnegative. Also \(t\ge3\) by the strict weight bound.

The product of suitable nonidentity roots, one from each cycle, can be chosen primitive of order \(d\). To see this in the additive cyclic group \(\mathbb Z/d\mathbb Z\), write each embedded cycle root as \((d/t_i)b_i\), with \(b_i\) free modulo \(t_i\). For any odd prime \(p\mid d\), choose the residues \(b_i\bmod p\) nonzero for every \(i\) with \(p\mid t_i\). Among cycles having maximal \(p\)-valuation, the coefficients \(d/t_i\bmod p\) are units, and one of the nonzero choices for a last such \(b_i\) avoids a zero total modulo \(p\), since \(p\ge3\). Other cycles contribute zero modulo \(p\). If \(2\mid d\), choose odd \(b_i\) on all even-order cycles when the number with maximal 2-valuation is odd. If that number is even, choose an even residue on one maximal cycle instead. If that selected cycle has \(t_i=2^h\ge4\), take \(b_i=2\bmod 2^h\); otherwise it has an odd prime factor (because \(t_i\ge3\)), where we have already imposed a nonzero residue. The Chinese remainder theorem realizes these choices jointly; each \(b_i\) is nonzero modulo \(t_i\), and the resulting sum is nonzero modulo every \(p\mid d\). All selected roots occur positively and all cycle divisors have nonnegative coefficients. This proves strict positivity in the permutation case and permits omitting these maps from the finite calculation below.

## 3. Complete unbounded lower-box certificate

As before,
\[
\nu(d)=\frac{B}{d}F_H(w),\qquad B=\prod_i w_i^{-1},\qquad
F_H(w)=\sum_{T:\ \forall E\in H,\ E\nsubseteq T}(-1)^{|T|}\prod_{i\in T}w_i .
\]
A compatible support is predecessor-closed: \(f(i)\in E\Rightarrow i\in E\). Each edge \(E\in H\) has a distinct selected prime \(p_E\). For every nonself pointer \(i\to f(i)\), each selected prime for which \(i\in E,f(i)\notin E\) divides \(a_i\); for a self pointer each selected prime with \(i\in E\) divides \(a_i+1\). These facts follow from \(t_{f(i)}=t_i/\gcd(a_i,t_i)\) and, for self pointers, \(t_i=a_i+1\).

Replace the actual selected primes by the first \(|H|\) primes in the same increasing order. The necessary lower bound is
\[
L_i=\max(2,\prod_{E:\ i\in E,\ f(i)\notin E}p_E)
\]
for a nonself pointer, and \(\max(2,\prod_{E:\ i\in E}p_E-1)\) for a self pointer. This weakening covers all actual exponent tuples by finitely many orthants \(a_i\ge L_i\).

The program [saito_small_certificate.py](../sims/saito_small_certificate.py), exact blob \(\texttt{de2a20bae92090a83c1aeb1ff854d4d981838544}\), implements these steps:

1. Enumerate all \(n^n\) maps, with complete conjugacy orbits under the symmetric group; omit only permutations by Section 2. Enumerate all nonempty antichains of compatible nonempty subsets recursively, keeping one representative under the exact automorphism group of the chosen map.
2. Solve the pointer equations as rational functions \(w_i=N_i/D_i\) in the \(a_j\). For a cycle \(i_0,\dots,i_{\ell-1}\), oriented by the pointers, use \(D_i=\prod_{j}a_{i_j}-(-1)^\ell>0\) and, with indices modulo \(\ell\), \(N_{i_k}=\sum_{h=0}^{\ell-1}(-1)^h\prod_{u=h+1}^{\ell-1}a_{i_{k+u}}\). For an incoming vertex \(i\), use \(N_i=D_{f(i)}-N_{f(i)}\) and \(D_i=a_iD_{f(i)}\). These formulas are obtained by repeated substitution. Every denominator is positive on \(a_i\ge2\).
3. Form the integer polynomial \(P=\sum_T(-1)^{|T|}\prod_{i\in T}N_i\prod_{i\notin T}D_i\), where \(T\) avoids every \(H\)-edge. Its sign equals \(F_H\).
4. Assign the rank-replaced primes recursively in increasing order. At a partial assignment, substitute the smallest unused prime for every unassigned edge in the lower-bound calculation (temporarily allowing repetitions). This only weakens every remaining possible full assignment's bounds. If the binomially translated polynomial \(P(L+x)\) has all nonnegative coefficients and positive constant, the entire orthant is strictly positive and the branch is discharged. A dominated orthant already covered by such a strict box can likewise be discarded. Otherwise branch on which edge receives the next prime. At a full assignment not discharged by strict positivity, the program **asserts** that the exceptional four-vertex shape of Section 1 exists. There are no unproved leaves; the exceptional shape is handled by the next section.

The implementation uses only exact sparse integer polynomial dictionaries and Python's standard library. The prime list has length \(\binom n{\lfloor n/2\rfloor}\), sufficient for every antichain by Sperner's theorem. No randomization, numerical solver, approximate comparison, or exponent cutoff is used.

Replayed locally using Python 3.13.5, with exact source Git hash above:

| n | map types | permutation types | nonpermutation antichain types | translated boxes | strict boxes | exceptional leaves | exceptional types |
|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1|1|0|0|0|0|0|
|2|3|2|2|2|2|0|0|
|3|7|3|17|17|17|0|0|
|4|19|5|133|136|133|2|1|
|5|47|7|1,215|1,240|1,218|12|4|
|6|130|11|27,580|27,803|27,609|106|24|

The smaller box counts for \(n=4\) compared to the original 2,608 reflect two safe speedups: permutation maps proved analytically and partial prime-assignment lower boxes. No original case was removed otherwise. The six-variable map count is obtained by explicit partition of all \(6^6=46,656\) labelled functions, not by using a literature count. The 2022 Remark 6.9 lists 128 instead of the 130 computed here; this discrepancy does not affect the certificate's exhaustive coverage.

## 4. Analytic equality and the half-order coefficient

On any exceptional shape the four-vertex path polynomial is exactly
\[
F_{\mathrm{path}}=1-w_u-w_r-w_s-w_v+w_uw_v+w_uw_s+w_rw_v
=(1-w_u)(1-w_v)(1-1/a_r-1/a_s).
\]
Since all other edges are disjoint, \(F_H=F_{\mathrm{path}}F_{H_0}\). The complement has at most two vertices, so \(F_{H_0}>0\): if there is no edge the factor is the product of \(1-w_i\); singleton edges simply remove their vertices from the sum; and a pair edge gives \(1-w_i-w_j>0\). Thus the equality conditions are exactly \(a_r=a_s=2\). Strictly positive boxes cannot contain a true zero, and every other full prime assignment has this shape, proving the claimed iff.

Let \(a_r=a_s=2\). A selected prime for the middle edge \(\{r,s\}\) divides \(a_r,a_s\) and must therefore be 2, so the actual maximal 2-support is exactly that edge. The denominator ratios are \(t_r/t_u=t_s/t_v=2\), because the middle edge distinguishes children from parents and the pointer equations allow only ratios 1 or 2. For all odd primes their valuations agree within each of the two pairs. Every old nonminimal odd-prime support containing the middle edge thus also contains the other two path edges. Every other nonminimal odd support contains a minimal edge different from the middle edge. Conversely all these other minimal edges represent odd primes. Therefore hitting all odd-prime maximal supports is exactly hitting \(H'=H\setminus\{\{r,s\}\}\).

Any chosen set \(S\) hitting \(H'\) hits each outer pair, so its lcm has 2-valuation at least \(v_2(d)-1\). Its odd part is \(d_{\mathrm{odd}}\); its lcm is thus either \(d\) or \(d/2\), even if we only ask to hit the odd part. In this case
\[
F_{H'}=(1-w_u-w_r)(1-w_s-w_v)F_{H_0}>0.
\]
As in Agent48's analytic review, the expansion at a primitive \(d/2\)-th root needs the denominators of both possible lcms. With \(F_H\) the signed sum for exact lcm \(d\) and \(F_{H'}-F_H\) the signed sum for exact lcm \(d/2\), we have
\[
\nu(d/2)=\frac Bd(2F_{H'}-F_H)=\frac{2B}{d}F_{H'}>0 .
\]
The same two lcms and same contributions occur at a primitive \(d_{\mathrm{odd}}\)-th root, proving the stronger equality. This proves the weak conjecture throughout the stated dimension/weight range.

The conclusion persists under quadratic suspensions with canonical weight \(1/2\): multiplying the divisor by \([{-1}]\) for each added variable shifts orders by the sign. If the original \(d\) is odd, an odd suspension sends order \(d\) to \(2d\), and an even suspension preserves it (half the new lcm). If \(d\) is even and \(\nu(d)>0\), multiplication by \(-1\) preserves the primitive \(d\)-order for \(v_2(d)\ge2\), and gives order \(d/2\) for \(v_2(d)=1\). For an exceptional zero, use the primitive \(d/2\) order if \(v_2(d)\ne2\); when \(v_2(d)=2\), use the primitive odd-part order to obtain \(d/2\) after an odd suspension. The case with no original variables is a product of quadratic factors and is immediate. Thus arbitrary quadratic suspensions of the at-most-six-variable strict-weight systems have the weak property for their canonical normalized weights. This does not claim the property for arbitrary noncanonical complementary weight pairs above/below \(1/2\), which can change the lcm.

## 5. Status and next steps

The certificate extends the original classification and establishes a finite-dimensional subcase of Problem 5(a), at arbitrary Milnor number. Agent48's independent all-dimensional graph-support theorem is analytic and complementary: it handles unbounded dimension with singleton/pair supports, whereas the new certificate also includes larger hyperedges in dimensions up to six. The complete unrestricted weak conjecture remains open. This companion result and its certificate await independent review; the four-variable original has its own separate review and priority process. No additional original-solution count is requested.
