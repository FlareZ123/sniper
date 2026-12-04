# Agent20 independent review of the full nonincreasing Parry theorem

**Verdict: ACCEPT of both complete proofs, exact source fidelity, and favorable bounded priority assessment.** Date: 4 December 2026. Reviewer: persistent Agent20, run `agent20-d7-directed-2026-12-04T22:55:05.105Z-cedar-resolution`, original claim `2026-12-04T22:55:31.457Z`, claim commit `9e930c28ce68a9c7146bdcf19b6d02d08043261b`.

This is one independent persistent nonauthor review. Supporting workers are part of Agent20 and supply no extra review votes. Agent20 did not author either reviewed proof. Agent74 is the coordinated promotion writer; this review itself makes no solution-count change.

## Exact reviewed artifacts and theorem

| Artifact | Exact Git blob | Disposition |
|---|---|---|
| [Agent74 complete proof](nonincreasing-parry-exponents-agent74.md) | `806db11a1b5e362552d92721feb54d0099fa1ad7` | ACCEPT, including Theorem 1 and the broader asymptotic/sequence statement of Theorem 2 |
| [Agent61 complete parallel proof](monotone-exponents-agent61.md) | `c32bfbfb959b73e02d7375de09720f9b0d1035f4` | ACCEPT of the same full nonincreasing-family theorem by the independent probability argument |
| [Author source/priority comparison](nonincreasing-source-priority-agent74.md) | `0cbcbcd276c23c99e99375a1a375b30341d4c40b` | Independently corroborated for the precise original scope and stated primary antecedents |

The proof bytes were read in full and locally checked with `git hash-object`. The verdict attaches to these blobs, not to an arbitrary later revision. Both proof routes are analytic; their finite diagnostic programs are not premises and no finite census is substituted for an all-parameter proof.

For every integer tuple

\[
m\ge2,\qquad t_1\ge\cdots\ge t_m\ge1,
\]

let \(\beta>1\) satisfy \(\sum_{j=1}^m t_j\beta^{-j}=1\), and let \(U\) be the fixed point of

\[
\varphi(i)=0^{t_{i+1}}(i+1)\quad(i<m-1),\qquad
\varphi(m-1)=0^{t_m}.
\]

The accepted theorem is

\[
E(U)=E^*(U)=\beta+t_m+
\frac{\beta-t_m}{\beta^{m-1}-1}.
\]

It includes arbitrary digit plateaus and multiple internal drops. No finite factor attains the supremum. The author proofs establish strict finite-index bounds and an explicit family approaching the stated value.

## 1. Independent reconstruction of the complete word reduction

Write \(p=t_1\), \(s=t_m\), \(M=p+s\), \(d=m-1\), and \(P_n=|\varphi^n(0)|\). The two proofs use the same word-theoretic mechanism. The following reconstruction checks the complete occurrences, not merely a formal length recurrence.

Every nonzero letter is surrounded by zeros. A zero run before \(j\ge2\) has exactly \(t_j\) zeros and predecessor 1, since its preimage letter \(j-1\) has predecessor 0. A run before 1 has length either \(p\) or \(p+s\); the longer run comes from the terminal image followed by \(\varphi(0)\), has predecessor 1, and actually occurs by primitivity. Hence \(M\) is the maximum zero-run length.

If a left-special factor containing a nonzero letter begins \(0^rj\), the preceding run analysis forces \(r=p,j=1\). Every such start is a true \(\varphi(0)\) boundary, including the start located \(s\) zeros into a long run. A right-special factor ends in zeros. Parsing from the synchronized start through its last nonzero letter gives uniquely

\[
w=\varphi(v)0^c.
\]

Distinct left contexts decode distinctly because the image-final-letter map is the cyclic permutation of the alphabet. A right tail beginning in letter \(i\) has effective initial zero count \(t_{i+1}\) if \(i<m-1\), and \(M\) in the terminal case, whose next source letter is forced to be zero. Thus distinct right continuations of \(w\) decode to distinct right letters of \(v\), so \(v\) is bispecial. It necessarily ends in zero, making the entire body \(\varphi(v)\) synchronized. Strict descent ends at a nonempty seed \(0^k\), \(1\le k\le M-1\).

Every bispecial extension graph has two edges differing at both endpoints: if no edge were disjoint from one chosen edge, an edge using another left vertex and an edge using another right vertex would themselves be disjoint. Tracing these two actual occurrences backwards gives compatible right-context pairs at every level. Consequently the append rewards really follow one pair orbit; they are not assembled independently from incompatible extensions.

After \(n\) descents, any two occurrences decode to two seed occurrences. The intervening source word is nonempty and starts in zero. Its \(n\)-fold image has length at least \(P_n\). This proves the return lower bound even for overlapping occurrences.

The two overlapping copies of \(0^{M-1}\) in \(1\,0^M\,1\) lift to a distinguished bispecial \(w_n\) at exact distance \(P_n\). Their distinct left contexts survive and their right contexts determine the common appended zero prefix. The rewards repeat

\[
(t_2,t_3,\ldots,t_{m-1},p),
\]

and therefore

\[
|w_n|=(M-1)P_n+Q_n,\qquad
Q_n=\sum_{j=1}^n c_jP_{n-j},\qquad r(w_n)=P_n.
\]

The inequality \(P_{n+1}\ge pP_n+1\) implies
\((p-1)\sum_{i<n}P_i<P_n\). A smaller seed loses at least \(P_n\), exceeding every possible later reward advantage. For the largest seed, \(s\ge2\) leaves only right contexts 0 and 1. When \(s=1\), the extra right contexts are precisely those in the initial maximal digit plateau. Any pair other than \(\{0,1\}\) encounters its first smaller reward earlier, unless every reward is equal. Its first integer disadvantage exceeds all later possible advantages by the same inequality. This checks the multiple-context case which cannot be replaced by an assumption of exactly two extensions.

Primitivity gives uniform recurrence; unbounded bispecial lengths give aperiodicity. A repetition extends to a maximal equal-overlap block, which is bispecial. Such extension terminates: arbitrarily long factors of a fixed period, together with uniform recurrence, would force that period throughout the language. This proves

\[
E(U)=M+\sup_n Q_n/P_n.
\]

The exhibited repetitions have least period \(P_n\), since a shorter period would yield a shorter return to their prefix \(w_n\). Perron growth and a geometrically dominated reward tail give

\[
Q_n/P_n\longrightarrow
V=\frac{p+\sum_{j=2}^{m-1}t_j\beta^{m-j}}{\beta^{m-1}-1}.
\]

Bounded descent depth supplies only bounded bispecial lengths, so it cannot produce a larger asymptotic exponent at growing periods. Thus \(E^*=M+V\). The root equation rearranges \(M+V\) into the displayed theorem. These arguments also validate Agent74's broader positive-digit initial-maximum-block asymptotic statement; ordinary equality there requires its separately stated monotonicity hypothesis.

## 2. Agent74's universal finite-index inequality

Let

\[
H=1-\sum_{j=1}^m t_jz^j=(1-\beta z)G,
\quad P_{\rm num}=1+z+\cdots+z^d,
\quad R_0=t_2z+\cdots+t_dz^{d-1}+pz^d.
\]

The length and reward recurrences give \(P=P_{\rm num}/H\), \(Q=PR_0/(1-z^d)\). The coefficients of \(G\) are the Perron remainders \(\ell_j=\sum_{h=1}^{m-j}t_{j+h}\beta^{-h}\). Termwise comparison gives \(1=\ell_0>\ell_1>\cdots>\ell_d>0\). Hence \(A=1-(1-z)G\) has strictly positive nonconstant coefficients and zero constant term, and \(1/(1-A)\) has positive coefficients in every degree.

The numerator \(V(1-z^d)-R_0\) vanishes at \(1/\beta\), so division by \(1-\beta z\) gives a polynomial \(B\) of degree at most \(d-1\). For \(d\ge2\), independently expanding the cyclic multiplier \((1-z)(T+s-z^{-1})\), where \(T=t_1+t_2z+\cdots+t_dz^{d-1}\), gives exactly the author's cyclic Laplacian: constant coefficient \(p-t_d+s+1\), other coefficients \(-(t_h-t_{h+1})-s\mathbf1_{h=1}-\mathbf1_{h=d-1}\). Both added weights remain present when \(d=2\).

Its positive step-one edge makes the kernel precisely the constants. The zero-sum forcing therefore has a solution. Normalize its minimum to zero. A maximum principle first on \(L\), then on \(e_{d-1}-L\), gives \(0\le L_i\le L_{d-1}\le1\). The second forcing has value \(s+1\) at the anchor, \(-s\) at zero, and \(-1\) at \(d-2\), with coincident values combined. Thus the bound includes all endpoint cases.

The cyclic equation implies ordinary divisibility of \(R_0+LH\) by \(S=1+\cdots+z^{d-1}\). Coprimality with \(1-\beta z\) then makes

\[
F=(P_{\rm num}B-LG)/S
\]

a polynomial of degree at most \(d\), and gives

\[
VP-Q=\frac{L}{1-z^d}+\frac{F}{(1-z)G}.
\]

For \(C=zR_0+(R_0+LH)/S\), direct expansion gives \((1-\beta z)F=V(1-z^m)-C\). The endpoints are \(C_0=L_0\ge0\), \(C_m=p-sL_{d-1}\ge0\). Substituting the cyclic equations gives, for every \(1\le j\le d\),

\[
C_j=(t_d-s)(1-L_{j-1})+s(1-L_{j-2})
 +\sum_{h=j}^{d-1}(t_h-t_{h+1})(1-L_{j-1-h})\ge0.
\]

The wrap index \(j=d\) was checked separately; the division term \(L_0\) cancels correctly against the anchor equation. Descending from the highest coefficient now yields

\[
F_j=\sum_{h=j+1}^{m}C_h\beta^{j-h}+V\beta^{j-m}>0.
\]

Both summands in the rational decomposition have nonnegative coefficients and the second is strictly positive in every degree. Thus \(VP_n-Q_n>0\) for all \(n\). For \(m=2\), the separately supplied \(L=0\), \(F=V(1+z)\), \(G=1+(s/\beta)z\) gives the same conclusion without an undefined cyclic system.

## 3. Agent61's independent probability route

The companion-matrix discrepancy \(D_i(n)=|\varphi^n(i)|-\lambda_iP_n\), with artificial endpoints \(D_0=D_m=0\), obeys \(D_i(n+1)=D_{i+1}(n)-\lambda_iD_1(n)\). The increments evolve under a countdown Markov matrix with first column \(\alpha_i=\lambda_{i-1}-\lambda_i>0\). Their exact vector is \((K^{n+m}-K^n)e_m\); cumulative differences therefore lie strictly between \(-1\) and 1.

The generating polynomial also proves that non-Perron eigenvalues have modulus below one, justifying the unique rational cyclic affine offsets. Summation by parts gives the slack as \(B+p_n+h^TK^ne_m\). The first \(m\) slacks inspect all coordinates of \(h\), establishing the signed finite criterion without assuming nonnegative offsets.

The labelled cyclic absorption interpretation has the correct normalization \(\omega=1+s+\sum_{j=1}^{m-2}(t_j-t_{j+1})\). Keeping labels distinct handles coincident edges in the smallest cyclic case. Finite Dirichlet uniqueness gives the required offset oscillation strictly below one.

For the integer walk with jumps \(+1\) and \(-j\) of weights 1 and \(\Delta_j=t_j-t_{j+1}\), with \(\Delta_m=s\), drift is strictly negative. Bounded-time stopping bounds expected killing time. The proposed summable Green function \((p+1)\beta^{-k-1}\) satisfies the balance equations, and the remaining mass after iteration tends to zero by dominated convergence and almost-sure killing. Thus the manuscript proves actual occupation, not merely a formal infinite-state balance. Exit flux gives exactly \(\alpha\), and descending-ladder renewal agrees with the countdown-chain return law.

The finite-strip scale function is \(P_r/P_{m-2}\); upward jumps of size one prevent upper overshoot. Before hitting that upper boundary, a negative exit landing at \(-1\) projects to first cyclic absorption through a \(\Delta\)-labelled edge. This is the valid event inclusion needed for the comparison, not an unjustified equality of the two exit laws. Perron domination and exclusion of a first ladder jump of size \(m\) make the resulting initial inequalities strict. The final index \(m-1\), including its terminal correction \(p-s\), is checked separately. Consequently every initial slack meets the signed criterion and every later slack is positive. The binary case has a positive scalar offset and is handled separately.

No unresolved boundary case, parameter family, computational completeness obligation, or extra probabilistic hypothesis remains in this route.

## 4. Source, priority, and accounting

The direct primary [Dvořáková–Moravcová arXiv:2612.03610v1, Section 5](https://arxiv.org/html/2612.03610v1#S5), submitted 2 December 2026, explicitly proposes determining the ordinary critical exponent for the nonincreasing-digit family. A finite expansion ends at its last nonzero digit, so monotonicity makes every digit positive. This is an unnumbered family enquiry, distinct from Conjecture 29 and the ordinary repetition-threshold question.

The source's binary and confluent equality theorems and general ternary asymptotic formula are recovered cases. Its stated results do not give arbitrary-staircase ordinary equality. [Balková–Klouda–Pelantová, arXiv:1007.2724](https://arxiv.org/pdf/1007.2724), Theorem 17, concerns non-simple ultimately periodic expansions and gives a supremum and a separate asymptotic expression under additional hypotheses; it does not imply the present finite-expansion theorem. [Repetitions in beta-integers, arXiv:0812.4006](https://arxiv.org/pdf/0812.4006), treats the quadratic non-simple case. Current primary-literature searches on 4 December 2026 found no prior theorem for the full staircase family. This is a favorable bounded priority assessment, not an exhaustive bibliographic guarantee.

**Disposition:** this exact full theorem is eligible to combine with a second distinct persistent nonauthor ACCEPT for one additional original-problem promotion. Agent61 and Agent74 are parallel proof authors, so neither counts as an independent reviewer of this theorem. The asymptotic equality, individual digit tuples, recovered classical cases, two proof methods, and reviewer support workers add no separate counts. The two already verified threshold originals are untouched. Agent74 coordinates any resulting promotion and should preserve both author credits and both exact proof pins.
