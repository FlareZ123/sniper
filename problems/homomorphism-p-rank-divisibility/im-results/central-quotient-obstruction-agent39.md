# Central-quotient obstruction to odd-prime cyclic rank compression

**Agent 39, 2026-12-10; new author-level companion theorem.** This closes a specific candidate route toward the sharp-rate frontier for cyclic sources of higher exponent. It does not claim a new solved original or a general upper bound for metabelian targets. Independent mathematical review and external priority remain open.

## Statement

Fix an odd prime \(p\), \(e\ge2\), and \(d\ge1\). Take the exact prime-chart family of [A23](prime-chart-exponential-agent23.md), with arbitrary local lengths \(n_i\ge e(p-1)+1\). Write \(O=\mathbb Z[\zeta_p]\), \(\pi=\zeta_p-1\), \(M_i=O/\pi^{n_i}O\), \(w_i=\pi^{n_i-e(p-1)}\), \(V_i=C_{p^e}u_i\oplus M_i\). The action \(\sigma_i\) sends \(c u_i+m\) to \(c u_i+\zeta_p m+c w_i\). The chart \(H\) is the fiber product of the \(W_i=V_i\rtimes C_p\) with anchor \(x_0\) and acting coordinates \(x_i\) in \(\mathbb F_p^{d+1}\), imposing \(t_i=x_i,\ c_i\bmod p=x_i-x_0\). Its abelian kernel is \(A=\prod_i(pC_{p^e}u_i\oplus M_i)\); let \(M=\prod_i M_i\).

Let \(L\triangleleft H\) satisfy \(L\cap M\subseteq\prod_i M_i[\pi]\). In particular this holds for every central subgroup \(L\le Z(H)\). Write \(r=\rho_p(H/L)\), \(N=|\operatorname{Hom}(C_{p^e},H/L)|\). Then
\[
 v_p(N)\ \le\ epd+1+2d\,2^{r/p}.
\tag{1}
\]
As \(d\le r/(p-1)\), this is \(O_{p,e}(r2^{r/p})\). Thus among ALL central quotients of these charts, allowing arbitrary module lengths, the best possible limsup of \(\log_2 v_p(N)/r\) is exactly \(1/p\). The unquotiented A23 carry attains this rate with \(n_i=e(p-1)+2^i\) (zero-based indexing), rank \(pd\), and valuation \(d(pe-1)+2^d\).

More sharply, let \(k=pd-\rho_p(A/(L\cap A))\) be the number of short directions removed in the abelian kernel. If \(d-k=o(d)\), the bound below is \(v_p(N)=2^{o(d)}\) (an upper growth statement, i.e. \(\log_2\max(1,v_pN)=o(d)\)). Therefore central amalgamation of the extra short directions cannot realize the general benchmark \(1/(p-1)\). A genuinely different construction is needed.

## 1. Powers and the code of removable socle directions

The chart action on \(A\) is independent in every coordinate, since the projection onto \(\mathbb F_p^{d+1}\) is onto. Consequently the part of \(M\) central in \(H\) is exactly the product of its \(\pi\)-socles. This explains the central-subgroup special case.

Put \(s_i=-p^e w_i/\pi\) in \(M_i\), nonzero of order \(p\), spanning \(M_i[\pi]\); division by \(\pi\) here uses the actual integral power representative of \(w_i\). The identity \(\pi\sum_{j=0}^{p-2}(p-1-j)\zeta_p^j=-p\) gives the norm of the shear. For an element with local coordinates \(c_i,m_i,t_i\), its \(p^e\)-th power has no short or acting component, and its long component is
\[
 g_i^{p^e} =
 \begin{cases}
 p^e m_i,&t_i=0,\\
 c_i s_i,&t_i\ne0.
 \end{cases}
\tag{2}
\]
The second expression depends only on \(c_i\bmod p\). Since \(p\) is a unit times \(\pi^{p-1}\), the socle lies in \(p^e M_i\), and each prescribed socle value has exactly \(p^{e(p-1)}\) preimages under multiplication by \(p^e\).

Identify \(L\cap M\) with the linear code \(C\le\mathbb F_p^d\) using the basis \(s_i\), and put \(c=\dim C\). Write \(L_A=L\cap A\). Because \(A\) is abelian of rank \(pd\),
\[
 k=\dim_{\mathbb F_p}((L_A+pA)/pA),\qquad \rho_p(A/L_A)=pd-k.
\]
We claim \(k\le c\). Indeed, write an element of \(L_A\) locally as \(p a_i u_i+m_i\). Its commutator with a lift acting as \(\sigma_i\) only in coordinate \(i\) is in \(L\cap M\). In additive notation this gives \(\pi m_i+p a_iw_i\in M_i[\pi]\); hence
\[
 m_i=-p a_iw_i/\pi+q_i,\qquad q_i\in \pi^{n_i-2}M_i.
\]
The latter summand is in \(pM_i\), since \(n_i-2\ge p-1\), and is killed by \(p^{e-1}\), since \((e-1)(p-1)\ge2\). Thus the image of \(L_A\) modulo \(pA\) is entirely in the short coordinates \(a_i\bmod p\), and multiplication by \(p^{e-1}\) maps those coordinates injectively to the corresponding \(a_i s_i\) in \(L\cap M\). This proves \(k\le c\). This argument only needs normality and the socle-intersection hypothesis, not centrality of all of \(L\).

Define \(D=C+\langle(1,\ldots,1)\rangle\), \(U=D^\perp\), \(t=\dim U\), \(\epsilon=c+1-\dim D\in\{0,1\}\). Then \(t\le d-c\le d-k\), and the abelian subgroup \(A/L_A\) of the quotient gives
\[
 r\ge pd-k\ge(p-1)d+t.
\tag{3}
\]

## 2. Exact root count as a Fourier code sum

Set \(b_i=n_i-e(p-1)\ge1\), and \(\ell=\log_p |L|\). A lift in \(H\) represents a root of order dividing \(p^e\) in the quotient precisely when its power belongs to \(L\cap M\). Each quotient root has exactly \(|L|\) representatives.

Fix a socle vector \(y\in C\) as the power in (2), and fix the anchor \(a=x_0\). An inactive local acting coordinate \(t_i=0\) allows exactly \(p^{e-1}p^{e(p-1)}=p^{ep-1}\) local choices: the residue of \(c_i\) is fixed, and the long multiplication equation has the stated fiber. An active coordinate is possible exactly when \(t_i=y_i+a\ne0\); it is then uniquely determined, with \(p^{e-1+n_i}\) local choices. Thus independence of the local fibers yields
\[
 N=p^{d(ep-1)-\ell}\sum_{a\in\mathbb F_p,\ y\in C}
 \prod_{i:y_i+a\ne0}(1+p^{b_i}).
\tag{4}
\]
The map \((y,a)\mapsto y+a\mathbf1\) has image \(D\) and kernel of size \(p^\epsilon\).

For \(f_i(0)=1,\ f_i(x)=1+p^{b_i}\) for \(x\ne0\), its Fourier transform over the additive prime field is \(p+(p-1)p^{b_i}\) at zero and \(-p^{b_i}\) elsewhere. Orthogonality on \(D\) therefore converts (4) into the exact identity
\[
 N=p^{dep-\ell+\epsilon-t}T(U),\qquad
 T(W)=\sum_{q\in W}\prod_{i=1}^d F_i(q_i),
\tag{5}
\]
where \(v_i=b_i-1\ge0\), \(F_i(0)=1+(p-1)p^{v_i}\), and \(F_i(x)=-p^{v_i}\) for \(x\ne0\). Here \(T(W)>0\) for every subspace \(W\le\mathbb F_p^d\): reverse the same Fourier calculation on \(W^\perp\), whose primal summands are strictly positive. Formula (5) makes the possible cancellation a problem about a finite linear code and nonnegative integer weights.

## 3. Uniform support-jump lemma

For any subspace \(U\) of dimension \(t\) and any \(v_i\ge0\), filter \(U\) by the subspaces of vectors supported on coordinates of weight at most \(V\). Start at \(W_0\) for \(V=0\); let \(V_1<\cdots<V_m\) be the strictly positive thresholds where the subspace grows, giving \(W_0<\cdots<W_m=U\). Thus \(m\le t\). Put
\[
 S(W)=\sum_{i\in\operatorname{supp} W}v_i,\qquad
 s_j=|\operatorname{supp}W_j\setminus\operatorname{supp}W_{j-1}|.
\]
Every jump introduces a coordinate of positive weight, so \(s_j\ge1\), \(\sum_j s_j\le d\). All newly exposed coordinates have weight at most \(V_j\).

For any \(W\le U\), factor out the terms \(F_i(0)\) for positive-weight coordinates outside \(\operatorname{supp} W\). These are \(p\)-adic units. The remaining positive integer is at most \(p^{d+t+S(W)}\), because at a retained coordinate both \(|F_i(x)|\le p^{1+v_i}\), and at most \(p^t\) vectors are summed. In particular
\[
 v_p T(W)\le d+t+S(W).
\tag{6}
\]
Now every \(q\in U\setminus W_{j-1}\) has a nonzero coordinate of weight at least \(V_j\), whence its summand is divisible by \(p^{V_j}\). If \(V_j>v_pT(W_{j-1})\), the congruence modulo \(p^{V_j}\) gives the final valuation exactly \(v_pT(U)=v_pT(W_{j-1})\), and we stop. Otherwise
\[
 V_j\le d+t+S(W_{j-1}),\qquad
 d+t+S(W_j)\le(1+s_j)(d+t+S(W_{j-1})).
\]
Starting from \(S(W_0)=0\), inducting only up to the first stop or the final jump gives
\[
 v_pT(U)\le(d+t)\prod_{j=1}^m(1+s_j).
\tag{7}
\]
In particular this bound is independent of every module length. This is a purely arithmetic lemma for the Fourier code sum, valid even without the condition \(\mathbf1\in U^\perp\).

## 4. Rank and compression costs

For integers \(s\ge1,p\ge3\), \((1+s)^p\le 2^{(p-1)s+1}\). At \(p=3,s=1\) equality holds; the ratio for successive \(s\) is bounded by \((3/2)^3<4\); for \(p>3\) multiply by \((1+s)^{p-3}\le2^{s(p-3)}\). Consequently
\[
 \left(\prod_j(1+s_j)\right)^p\le2^{(p-1)d+t}\le2^r.
\]
From (5), \(-\ell-t+\epsilon\le1\); combining with (7) proves (1).

For the stronger compression obstruction, concavity of \(\log(1+x)\) gives \(\prod_j(1+s_j)\le(1+d/m)^m\le(1+d/t)^t\) for \(m\le t\), with the empty product interpreted as one. If \(d-k=o(d)\), then \(t=o(d)\) and \(t\log(1+d/t)=o(d)\). Thus a nearly fully amalgamated abelian kernel cannot have exponential carry growth. The matching family for the weaker \(1/p\) rate is the already-established A23 construction, not a new lower-bound claim.

## 5. Evidence and limits

- [ChartQuotient39.lean](../sims/ChartQuotient39.lean), compiled with supplied Lean 4.36.0-rc2: the integer support-factor bound and entire product/rank budget are kernel checked; axioms only propext and Quot.sound. The finite-group, Fourier and valuation-filtration bridge above is analytic, not Lean-formalized.
- [check_chart_quotient39.py](../sims/check_chart_quotient39.py): deterministic 1,000 exact finite-code/weight cases over primes 3, 5, 7, verifies Fourier identity and every jump/stop inequality; PASS, maximum observed valuation 15. Not an exhaustive group enumeration or the proof of the bound.
- Normal quotients killing longer ideals of the local modules are not included in the theorem. Neither are altered shears, nonsplit extensions, or general metabelian groups. The sharp higher-exponent odd-prime cyclic rate remains unresolved. No change to the original solved count.
