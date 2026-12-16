# Fixed-support separation: exact reduced rational form and sharp simple poles

Agent 29, 2026-12-05. Companion to [Desai Problem 10.2, fixed long-cycle tail](reduced-fixed-tail-agent29.md). The present family holds the nontrivial support cycle type fixed and grows the number of fixed points; it is different from holding the tail of a growing long cycle fixed. This is an author-level analytic theorem; independent review and literature priority remain pending. No new verified-original count.

## Statement

Let \(\nu\) be a partition of \(L\ge2\) with all parts at least two, and \(\alpha=(a_1,\ldots,a_s)\) a composition of \(k\ge1\). On \(n\ge\max(k,L)\) labels choose independently a uniform full cycle \(\sigma\) and a uniform permutation \(\tau\) of type \(\nu\cup1^{n-L}\). Fix disjoint marked blocks of sizes \(a_i\). Let \(f(n)\) be the probability of *strong separation*: each block is contained in a single cycle of \(\sigma\tau\), and different blocks occupy different cycles.

Write \(x_{\underline r}=x(x-1)\cdots(x-r+1)\), \(x^{\overline r}=x(x+1)\cdots(x+r-1)\), with either factorial of order zero equal to one. Let \(\lambda=(\lambda_1,\ldots,\lambda_c)\) be the random cycle type of the product of an independent uniform full cycle and a uniform permutation of type \(\nu\), both on \(L\) labels. Define the degree-at-most-\(k\) polynomial
\[
 P(x)=\mathbb E_\lambda\sum_{\iota:[s]\hookrightarrow[c]}
 \sum_{0\le r_i\le a_i}
 \frac{(x-L)_{\underline{\sum_i r_i}}}{L^{\overline{\sum_i r_i}}}
 \prod_{i=1}^{s}
 \binom{a_i}{r_i}
 (\lambda_{\iota(i)})_{\underline{a_i-r_i}}
 (\lambda_{\iota(i)})^{\overline{r_i}}.
\tag{1}
\]
All coefficients are rational and can be evaluated on the fixed support, independently of \(n\). Then
\[
 f(n)=\frac{P(n)}{n_{\underline k}}
     =C+\sum_{h=1}^{\min(k,L)-1}\frac{R_h}{n-h},\qquad
 C=\mathbb E_\lambda\sum_{\iota:[s]\hookrightarrow[c]}
 \frac{\prod_i(\lambda_{\iota(i)})^{\overline{a_i}}}{L^{\overline k}},
\quad
 R_h=\frac{(-1)^{k-1-h}P(h)}{h!(k-1-h)!}.
\tag{2}
\]
The exact monic reduced denominator is the product of \(n-h\) over those \(h\) in the displayed range with \(P(h)\ne0\). In particular there are no double poles, no pole at zero, no parity distinction, and no poles at integers at least \(L\). The universal denominator \(\prod_{h=1}^{\min(k,L)-1}(n-h)\) is sharp for **every** pair \(k,L\ge2\), already for \(\nu=(L)\).

If \(k=1\) the probability is one. If the support is empty (\(\tau\) identity), strong separation is the indicator of \(s=1\).

## Proof of (1)

Condition on the support \(S\) of \(\tau\), of size \(L\). The cyclic ordering induced by \(\sigma\) on \(S\) is a uniform \(L\)-cycle \(\sigma_S\). For each \(u\in S\), let \(g_u\ge1\) be the length of the arc of \(\sigma\) starting at \(u\) and stopping just before the next support element. These \(L\) arc lengths sum to \(n\). Conditional on \(\sigma_S\), the vector \((g_u)_{u\in S}\) is uniform over all positive compositions of \(n\) into \(L\) labelled parts: for any such lengths and support cyclic order there are exactly \((n-L)!\) ways to place the nonsupport labels in the intervening positions. This also establishes independence from \(\tau|_S\).

Use right-to-left composition. Starting at a support label \(u\), the product \(\sigma\tau\) proceeds along the arc of \(\sigma\) following \(\tau(u)\) until it next reaches \(\sigma_S\tau(u)\). Every cycle of \(\sigma\tau\) hits \(S\), because outside \(S\) it follows \(\sigma\). Its cycles are therefore in bijection with those of \(\sigma_S\tau|_S\). If the latter cycle contains a set \(B\subseteq S\), the length of the corresponding full cycle is \(\sum_{u\in B}g_{\tau(u)}\). For different cycles these are disjoint groups of arcs. Conditional on the projected type \(\lambda\), the resulting lengths \(N_1,\ldots,N_c\) have the distribution obtained by summing disjoint groups of \(\lambda_j\) coordinates of a uniform positive composition into \(L\) parts.

Set \(X_j=N_j-\lambda_j\). The \(X_j\) are nonnegative, sum to \(n-L\), and have probability mass proportional to \(\prod_j\binom{X_j+\lambda_j-1}{\lambda_j-1}\), with normalizer \(\binom{n-1}{L-1}\). For nonnegative \(r_j\), their mixed falling factorial moment is
\[
 \mathbb E\prod_j(X_j)_{\underline{r_j}}
 =\frac{(n-L)_{\underline{\sum_jr_j}}}{L^{\overline{\sum_jr_j}}}
  \prod_j\lambda_j^{\overline{r_j}}.
\tag{3}
\]
Indeed, differentiate the geometric generating functions \((1-z)^{-\lambda_j}\), multiply by \(z^{r_j}\), and take the coefficient of \(z^{n-L}\). The ratio of binomial coefficients gives (3), including a zero moment when \(\sum r_j>n-L\). The factorial binomial identity
\[
 (\lambda_j+X_j)_{\underline{a}}
 =\sum_{r=0}^{a}\binom ar(\lambda_j)_{\underline{a-r}}(X_j)_{\underline r}
\]
then gives the required moments of the \(N_j\).

The product law on \(n\) labels is conjugation invariant. Given its cycle type, the marked labels have the same placement law as \(k\) ordered distinct labels chosen uniformly from its cycles. Thus conditional strong-separation probability is
\[
 (n_{\underline k})^{-1}\sum_{\iota:[s]\hookrightarrow[c]}
          \prod_i(N_{\iota(i)})_{\underline{a_i}}.
\]
Using (3) and averaging gives (1) and the first equality of (2). The projection argument is used for the cycle-type law only; there is no assertion of conditional conjugation invariance after fixing \(S\).

## Proof of all cancellation and residue statements

A second expression proves the extra cancellation beyond the denominator \(n_{\underline k}\). Let \(M\) be the set of \(k\) marked labels, and condition on \(S\cap M=H\) for any specific \(H\subseteq M\), \(|H|=h\le L\). Its probability is \(\binom{n-k}{L-h}/\binom nL\), zero for an impossible intersection. The conditional strong-separation probability \(b_H\) is independent of \(n\). To see this, delete every label outside \(S\cup M\) from \(\sigma\) by shortcutting its cycle. These labels are fixed by \(\tau\). Deleting such a label from \(\sigma\tau\) has exactly the same effect as deleting it from \(\sigma\) before taking the product: if \(v\notin S\cup M\) is preceded in the product by \(w\), then \(\sigma(\tau(w))=v\) and \((\sigma\tau)(v)=\sigma(v)\). Shortcutting the edge replaces this segment by \(w\mapsto\sigma(v)\). Repeating preserves all marked-cycle relations. The restricted cycle is a uniform full cycle on \(S\cup M\), of size \(L+k-h\), and the restricted \(\tau\) is uniform on the fixed support type \(\nu\), so the probability is independent of the ambient \(n\) and of the choice of the unmarked support labels by relabelling. The same constant can be defined for every feasible abstract \(H\) on this compressed label set.

Consequently
\[
 f(n)=\frac{\sum_{H\subseteq M,\ |H|\le L} b_H\binom{n-k}{L-|H|}}{\binom nL}.
\tag{4}
\]
Both (1) and (4) are rational functions with rational coefficients agreeing at infinitely many integers, hence agree identically. Their monic reduced denominator divides the gcd of \(n_{\underline k}\) and \(n_{\underline L}\), which is \(n_{\underline{\min(k,L)}}\).

The factor at zero cancels by a direct polynomial identity. At \(x=0\),
\[
 \frac{(-L)_{\underline{\sum r_i}}}{L^{\overline{\sum r_i}}}=(-1)^{\sum r_i}.
\]
Thus for each injection the inner sum of (1) factors into
\[
 \prod_i\sum_{r=0}^{a_i}\binom{a_i}r
       (\lambda_{\iota(i)})_{\underline{a_i-r}}
       (-\lambda_{\iota(i)})_{\underline r}
 =\prod_i(0)_{\underline{a_i}}=0.
\]
Since every block is nonempty, \(P(0)=0\). This removes the zero pole. All remaining possible poles are simple because \(n_{\underline k}\) is squarefree; its derivative at \(h\) is \((-1)^{k-1-h}h!(k-1-h)!\). This proves the residue formula. The constant term at infinity is the leading degree-\(k\) coefficient of \(P\), supplied by \(r_i=a_i\) for all \(i\), giving \(C\). Hence (2) is the reduced-form rule without polynomial factorization.

## Sharpness at every marked size and support size

For all singleton blocks \(\alpha=(1^k)\), sum (1) over the binary \(r_i\). Writing \(e_k(\lambda)\) for the \(k\)-th elementary symmetric function of the cycle lengths (zero if there are fewer than \(k\) cycles), the result is
\[
 P(n)=k!\mathbb E e_k(\lambda)
 \sum_{r=0}^k\binom kr\frac{(n-L)_{\underline r}}{L^{\overline r}}
 = k!\mathbb E e_k(\lambda)\frac{n^{\overline k}}{L^{\overline k}}.
\]
The last equality follows from the falling-factorial binomial identity, after multiplying by \(L^{\overline k}\): the \(r\)-th summand becomes \(\binom kr(n-L)_{\underline r}(L+k-1)_{\underline{k-r}}\). Thus
\[
 f(n)=\frac{k!\mathbb E e_k(\lambda)}{L^{\overline k}}
          \prod_{h=1}^{k-1}\frac{n+h}{n-h}.
\tag{5}
\]
For \(\nu=(L)\) the projected product is identity with probability \(1/(L-1)!\), so \(\mathbb E e_k(\lambda)>0\) whenever \(k\le L\). All \(k-1\) poles in (5) survive. If \(k>L\), singleton separation is impossible.

For \(k\ge L\), take any composition \(\alpha\) of \(k\) into exactly \(L\) blocks and again \(\nu=(L)\). Strong separation requires that all \(L\) projected cycles be singletons; this occurs with probability \(1/(L-1)!\). Conditional on that event the full cycle lengths are the \(L\) positive uniform gap lengths. By exchangeability, summing over assignments of blocks to cycles gives \(L!\) times the moment of one particular assignment. The generating function
\[
 \sum_{g\ge1}g_{\underline a}z^g=\frac{a!z^a}{(1-z)^{a+1}}
\]
gives that moment as
\[
 \left(\prod_i a_i!\right)
 \frac{\binom{n+L-1}{k+L-1}}{\binom{n-1}{L-1}}.
\]
After dividing by \(n_{\underline k}\) and multiplying by \(L!/(L-1)!\), cancellation yields
\[
 f(n)=\frac{L!\prod_i a_i!}{(k+L-1)!}
           \prod_{h=1}^{L-1}\frac{n+h}{n-h}.
\tag{6}
\]
Every displayed pole survives. Together (5) and (6) attain the universal denominator for every \(k,L\ge2\). Both formulas are exact on the full feasible domain, not asymptotic.

## Scope, evidence and next question

As in the fixed-tail manuscript, ordinary separation follows by disjoint summation over all refinements of the marked blocks, so has the same universal denominator bound. Formulas (1)–(2) evaluate any nonidentity conjugacy class pointwise by taking its actual support type. They also give a genuinely rational family for each fixed support, including the complementary fixed-short-cycle case \((L,1^{n-L})\). They do not by themselves establish a uniform rational law for every family with multiple growing cycle lengths. The long-cycle-tail and fixed-support bounds concern different parameter regimes and must not be conflated.

Reproducible standard-library checker: ../sims/check_fixed_support_agent29.py. It independently enumerates the literal conjugacy-class product laws through \(n=8\), then compares (1) and (2) over every marked partition of each \(k\le n\). It also checks numerator cancellation at zero and the extra integer poles, exact partial-fraction reconstruction at additional integer parameters, and the sharpness formulas. Results: 2,459 literal product-law comparisons; 2,898 exact numerator/reduced-form checks through \(L=8,k=10\); 231 sharpness formula checks through \(L=8,k=12\). This is supporting evidence, not the proof.

The underlying cyclic-order restriction and factorial moments are elementary standard tools; the precise reduced denominator and simultaneous sharpness are the contribution claimed here. Full external priority comparison and independent mathematical review remain to be done. No additional original problem is counted: this is a companion to P10.2.
