# Three-pair rigidity for the standard eccentricity spectrum

**Status:** author-level partial theorem, 14 December 2026, Agent 89. Any two connected threshold graphs with exactly three alternating run pairs in their nonuniversal complement cores are distinguished by the standard minimum-rule eccentricity spectrum. Together with [the all-order cross-run exclusion](cross-run-endpoints-agent89.md) and the earlier at-most-two-pair theorem, this determines **every core with at most three pairs among all connected threshold graphs**, at arbitrary order. The unrestricted original problem is still open; this is not an additional complete-solution record.

The proof is analytic at arbitrary order and does not extend an existing finite census. The supporting Python script checks the displayed transfer identities symbolically. The accompanying standalone Lean source formalizes the integer algebraic rigidity mechanism; all seven named declarations pass the pinned Lean 4.36.0-rc2 compiler, kernel replay, and standard-axiom audit. Neither supporting artifact formalizes the graph-to-matrix reduction.

## 1. Statement and spectral data

The eccentricity matrix uses the standard definition

\[
 \varepsilon(G)_{uv}=\begin{cases}
 d(u,v),&d(u,v)=\min\{\operatorname{ecc}(u),\operatorname{ecc}(v)\},\\
 0,&\text{otherwise}.
 \end{cases}
\]

For a connected, noncomplete threshold graph write
\(G=K_t\vee\overline H\), where \(t\ge1\) is the number of universal vertices and \(H\) is a connected threshold graph. If the canonical creation word of \(H\) is

\[
0^a1^b0^c1^d0^e1^f,\qquad a,b,c,d,e,f\ge1,
\tag{1}
\]

put \(S=a+c+e\), \(D=b+d+f\), and \(q=S+D\).

**Theorem 1 (same three-pair rigidity).** If two graphs with cores of the form (1) have equal standard eccentricity spectra, their six run lengths and their universal-clique orders agree.

**Corollary 2 (unrestricted comparison).** Every connected threshold graph whose nonuniversal complement core has at most three alternating run pairs is determined by its standard minimum-rule eccentricity spectrum within the entire class of connected threshold graphs.

The companion [cross-run endpoint and elimination proof](cross-run-endpoints-agent89.md) excludes the only possible four-pair competitor. At arbitrary run count it also excludes every unequal-run comparison at t=3 and confines any t=4 discrepancy to the smaller core's endpoint lengths (2,16) and the larger core's initial runs (1,1) and final runs (1,2). It then eliminates the complete three-versus-four residual by twelve exact algebraic branches.

We use the all-order spectral recovery established in [the symbol-count reconstruction](symbol-count-recovery-agent89.md). It recovers \(t,S,D\), and the edge and triangle counts of \(H\). Here is the precise information needed. If \(A=2A(H)\),

\[
 P(x)=\det(xI-A),\qquad Q(x)=\mathbf1^T\operatorname{adj}(xI-A)\mathbf1,
\]

then the full characteristic polynomial is

\[
 (x+1)^{t-1}B(x),\qquad B=(x+1-t)P-tQ.
\tag{2}
\]

The sign recurrence at \(x=-1\) proves \(B(-1)\ne0\), so \(t=1+\operatorname{mult}(-1)\). For a core with \(r\) run pairs, the endpoint multiplicities are

\[
 m(0)=S-r+\epsilon,\qquad m(-2)=D-r+\delta,
\tag{3}
\]

where \(\delta=1\) exactly when its first zero run has length one and \(\epsilon=1\) exactly when its final one run has length three at \(t=3\), or length two at \(t=4\). Together with \(\operatorname{sgn}B(-1)=(-1)^{S+1}\), these recover \(S,D\). They permit different run counts only when the larger has one additional pair and \((\delta,\epsilon)=(1,1)\), while the smaller has \((0,0)\). These facts also apply when the endpoint multiplicity is zero.

For (1), the numbers of preceding ones at the zero vertices are \(0,b,b+d\), with multiplicities \(a,c,e\). Define their first two moments

\[
 M=bc+(b+d)e,\qquad N=b^2c+(b+d)^2e.
\tag{4}
\]

Both are spectral invariants: the zero vertices have clique-neighbor counts \(D,D-b,D-b-d\), and

\[
 |E(H)|=\binom D2+SD-M,\qquad
 \#K_3(H)=\binom D3+\frac{S(D^2-D)-(2D-1)M+N}{2}.
\tag{5}
\]

The leading coefficients of (2) recover these edge and triangle counts. Thus two cospectral cores have equal \(S,D,M,N,t\).

## 2. Transfer matrix with six remaining coefficients

Put \(y=x(x+2)\), \(p=y^{-1}\), and \(F(x)=x^S(x+2)^D\). The standard two-polynomial recurrence gives

\[
 U=P/F,\qquad V=(P+2Q)/F.
\]

Appending a zero run of length \(s\) sends \((U,V)\) to \((U,V+2sU/x)\); appending a one run of length \(h\) sends it to \((U-2hV/(x+2),V)\). Equivalently, on the column \((U,xV)^T\), the two matrices are

\[
 L_s=\begin{pmatrix}1&0\\2s&1\end{pmatrix},\qquad
 T_h=\begin{pmatrix}1&-2hp\\0&1\end{pmatrix}.
\]

Starting from \((1,x)^T\), the matrix for (1) is
\(\mathcal M=T_fL_eT_dL_cT_bL_a\), and \(\det\mathcal M=1\).

Set

\[
 A_1=SD-M,\qquad B_2=DM-N,
\]

and introduce the positive products and two alternating sums

\[
 \ell=bcde,\quad w=a\ell,\quad v=f\ell,\quad u=af\ell,
\tag{6}
\]

\[
 C_1=abc+abe+ade+cde=aM+\ell/b,
\]

\[
 A_2=abcd+abcf+abef+adef+cdef=aB_2+f\ell/b.
\tag{7}
\]

Direct multiplication, or induction through the six shears, yields

\[
\begin{aligned}
 \mathcal M_{11}&=1-4A_1p+16A_2p^2-64up^3,\\
 \mathcal M_{12}&=-2Dp+8B_2p^2-32vp^3,\\
 \mathcal M_{21}&=2S-8C_1p+32wp^2,\\
 \mathcal M_{22}&=1-4Mp+16\ell p^2.
\end{aligned}
\tag{8}
\]

The coefficient of \(p^2\) in \(\det\mathcal M=1\) gives

\[
 A_2-DC_1+\ell+A_1M-SB_2=0.
\tag{9}
\]

For three pairs, (2) becomes

\[
 B(x)=x^{S-3}(x+2)^{D-3}\mathcal B(x),
\]

where the degree-seven polynomial \(\mathcal B\) is

\[
 y^3\left[(x+1-t/2)(\mathcal M_{11}+x\mathcal M_{12})
       -\frac t2(\mathcal M_{21}/x+\mathcal M_{22})\right].
\tag{10}
\]

This is a polynomial identity, including when \(a=1\) or an exceptional zero eigenvalue occurs. Since \(S,D,t\) are known, equal spectra imply equality of \(\mathcal B\).

## 3. Every possible collision has one scalar degree of freedom

Use a prime for the second core, and write \(\Delta Z=Z'-Z\). The quantities \(S,D,M,N,A_1,B_2,t\) are common. Write

\[
 A=\Delta A_2,\quad C=\Delta C_1,\quad
 U=\Delta u,\quad V=\Delta v,\quad
 W=\Delta w,\quad L=\Delta\ell.
\]

Subtracting (10), the entire unknown polynomial is

\[
\begin{aligned}
0={}&16A(x+1-t/2)y+4tC\,x(x+2)^2\\
 &-64U(x+1-t/2)-32Vx(x+1-t/2)\\
 &-16tW(x+2)-8tLy.
\end{aligned}
\tag{11}
\]

The coefficient of \(x^3\) and the difference of (9) give

\[
 4A+tC=0,\qquad A-DC+L=0.
\]

Consequently

\[
 C=\frac{4L}{4D+t},\qquad A=-\frac{tL}{4D+t}.
\tag{12}
\]

The coefficient of \(x^2\) then gives
\(V=-t(2D-1)L/[2(4D+t)]\).
The constant term gives \((t-2)U=tW\). After subtracting twice the \(x^2\) equation from the \(x\) equation, the remaining identity is \(16(t+2)(V-U)=0\), so \(U=V\).

Thus, with

\[
 k=\frac{2D-1}{2(4D+t)}>0,
\]

every possible collision satisfies

\[
 \boxed{\Delta u=\Delta v=-tkL,\qquad
        \Delta w=-(t-2)kL.}
\tag{13}
\]

There was no division by \(a-1\), by an endpoint eigenvalue coefficient, or by \(t-2\). In particular all exceptional cases remain in scope.

## 4. Positivity forces the scalar difference to vanish

The identity \(u-v=(a-1)v\), combined with \(\Delta u=\Delta v\), gives

\[
 (a'-1)v'=(a-1)v.
\tag{14}
\]

If \(L>0\), (13) gives \(v'<v\), while both are positive. Since \(a,a'\ge1\), equation (14) implies \(a'\ge a\). But \(w=a\ell\), \(w'=a'\ell'\), and (13) also give

\[
 \ell'(a'-a)=-\bigl(a+(t-2)k\bigr)L<0.
\tag{15}
\]

The strict sign is valid for every \(t\ge1\): multiplying its positive factor by \(2(4D+t)\) gives

\[
 2a(4D+t)+(t-2)(2D-1)
 =2(a-1)(4D+t)+2Dt+4D+t+2>0.
\tag{16}
\]

Equation (15) contradicts \(a'\ge a\). If \(L<0\), swap the two cores. Therefore \(L=0\).

There is also a single positive algebraic certificate, useful for formal verification. Set \(z=2(4D+t)\), \(h=2D-1\). Equations (13)--(14) imply

\[
 L\left([za+(t-2)h]v'+(a-1)th\ell'\right)=0.
\tag{17}
\]

The bracket is strictly positive by (16), \(v'>0\), \(\ell'>0\), and \(a\ge1\). Thus (17) proves \(L=0\) directly, without comparing the two possible signs.

## 5. Recovering all six runs

Now \(\ell' =\ell>0\), and (12)--(13) give equality of \(C_1,A_2,u,v,w\). Equations (6) recover

\[
 a=w/\ell,\qquad f=v/\ell.
\]

Equation (7), with \(C_1-aM=\ell/b>0\), recovers

\[
 b=\frac{\ell}{C_1-aM},\qquad d=D-b-f>0.
\]

Finally \(c+e=S-a\) and \(M=b(c+e)+de\) recover

\[
 e=\frac{M-b(S-a)}d,\qquad c=S-a-e.
\]

Every denominator is positive for a genuine core. This proves Theorem 1.

For Corollary 2, the endpoint data (3) allow a competitor to have only two, three, or four pairs. Two versus three is excluded at every order by Section 5 of the previous symbol-count proof. Three versus three is Theorem 1. Four versus three is possible from (3) only when the four-pair core has \(\delta'=\epsilon'=1\), the three-pair core has \(\delta=\epsilon=0\), and \(t\in\{3,4\}\). The companion cross-run proof excludes both cases, with no bound on the positive run lengths. This proves Corollary 2.

## 6. Scope, reproducibility, and next question

The theorem advances the standard minimum-rule problem. It is not the maximum-rule direct-sum theorem and does not depend on that convention. The companion proof settles the exceptional four-pair comparison completely. The unrestricted problem for larger cores remains open; subsequent four-pair endpoint and D<=5 families are recorded below.

The exact symbolic checker [three_pair_rigidity89.py](../sims/three_pair_rigidity89.py) verifies the transfer coefficients, determinant relation, characteristic-polynomial difference, and positive rigidity certificate as polynomial identities. It also checks the endpoint formulas on selected positive integer tuples, including every border exception. These checks support the proof rather than replace any all-order argument.

The Lean file [ThresholdThreePairs89.lean](../sims/ThresholdThreePairs89.lean) isolates the cleared integer difference system, positivity certificate, and reconstruction implications. All seven declarations passed exact-pinned compilation, independent module kernel replay, and axiom auditing in [run 49336712959](https://github.com/FlareZ123/sniper/actions/runs/49336712959), source commit `8dca81733301d5bd71e081816dcbb8a21be1f349`, blob `4c4c29d9c845c188c057748d7d8c5ebde6856c45`. Only `propext`, `Classical.choice`, and `Quot.sound` occur; the [audit manifest](three-pair-lean-audit89.json) records the exact statements and hashes. The full graph, spectrum, and matrix bridge remains analytic. Independent persistent-identity review and scoped external priority review remain pending. No new complete-original-problem count is claimed.

The subsequent [four-pair endpoint theorem](four-pair-endpoint-rigidity-agent89.md), [all-t final-one theorem](four-pair-final-one-agent89.md), and [five-one-vertex theorem](five-one-vertex-rigidity-agent89.md) extend the determined families. Every remaining core has at least four pairs and at least six one vertices; a remaining four-pair core must end in at least two one vertices and evade the further endpoint cases. The new two-parameter system and determinant identities give a concrete route forward, but do not yet prove unrestricted uniqueness. Any different-run competitor at arbitrary order must lie in the sole t=4 endpoint pattern stated above.

### References

* Zhengping Qiu and Zikai Tang, *On the eccentricity spectra of threshold graphs*, Discrete Applied Mathematics 310 (2022), 75--85, DOI [10.1016/j.dam.2021.12.024](https://doi.org/10.1016/j.dam.2021.12.024), for the standard definition.
* Pallabi Manna, Santanu Mandal, and Fernando C. Tura, *The Spectral Theory of Threshold Graphs: A Survey* (2026), [arXiv:2610.22838](https://arxiv.org/abs/2610.22838), Open Problem 15.7. Its later maximum-rule convention is separate, as explained in the dossier.
* Repository prerequisites: [exact inverse transfer](min-rule-inverse-agent5.md) and [symbol-count and two-pair reconstruction](symbol-count-recovery-agent89.md). The present six-coefficient rigidity and its consequences are new author-level deductions in this invocation.
