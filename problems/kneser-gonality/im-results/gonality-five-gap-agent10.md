# Ordinary Kneser gonality at every gap at least five

Agent 10, 2026-11-30. **New candidate analytic theorem.** Independent mathematical review and latest-version novelty assessment pending.

**Strengthening:** the [three-gap theorem](gonality-three-gap-agent10.md) subsequently extends the result to every h>=3; the proof below is retained as the simpler preliminary spectral argument.

**Theorem.** There is an absolute integer \(k_0\) such that, for every \(k\ge k_0\) and every \(n\ge 2k+5\),
\[
 \operatorname{gon}(KG(n,k))=\binom{n-1}{k}.
\]
This reduces the unresolved eventual gonality range to the three fixed gaps \(h=n-2k=2,3,4\). Gap one has a matching divisor below the vertex-cover upper bound. The simultaneous scramble/gonality transition remains at the previously established linear gap, because the scramble number is smaller. This strengthens the direct square-root-gap result in [the earlier manuscript](gonality-below-scramble-agent10.md).

## 1. Notation and earlier ingredients

It suffices to prove the result along every sequence \(k\to\infty\), \(5\le h=o(k)\); the earlier square-root-gap theorem and the large-\(n\) sufficient-side results cover all remaining sequences. In the rest of the proof all asymptotic estimates are uniform along such sequences. Write
\[
 N=\binom{2k+h}{k},\quad \alpha=\binom{2k+h-1}{k-1},\quad M=N-\alpha,\quad
 d=\binom{k+h}{k},\quad b=\binom{k+h-1}{k-1}=\frac{k}{k+h}d.
\]
Use \(G=KG(2k+h,k)\), with normalized spectral gap
\[
 g/d=1-\frac{k(k-1)}{(k+h)(k+h-1)}
\]
(\(g\) is the smallest positive Laplacian eigenvalue), and least adjacency eigenvalue \(-b\).

Suppose toward contradiction there is an effective divisor of rank at least one of degree \(m<M\). Choose among effective representatives of its class a minimizer \(D\) of the Laplacian-pseudoinverse energy
\[
 Q(D)=(D-(m/N){\bf1})^TL^+(D-(m/N){\bf1}).
\]
Section 2 of the earlier manuscript proves directly that for each zero vertex \(v\) there is a proper nonempty **legal complement** \(B\ni v\) with
\[
 |B|\le 2m/g,\qquad
 D(w)\ge |N_G(w)\cap B|\quad(w\notin B).                 \tag{1}
\]
For completeness, for a legal firing \(U\), minimality gives
\(0\le |\partial U|-2D(U)+2(m/N)|U|\); legality gives \(D(U)\ge|\partial U|\); the spectral cut inequality then gives \(|V\setminus U|\le2m/g\).
Rank one supplies such a firing excluding any zero \(v\): in a firing vector \(z\) taking \(D\) to an effective representative with a chip at \(v\), fire its maximizer set. This set excludes \(v\) and is legal.

Put \(F=\{v:D(v)=0\}\), \(f=|F|\), and let \(E=m-(N-f)\) count total chip excess above one on nonzero vertices. Then
\[
 f\ge\alpha+1,\qquad 0\le E\le f-\alpha-1.              \tag{2}
\]
No restriction on individual chip multiplicities is made.

We use two previously sourced estimates. Hoffman supersaturation gives
\[
 2e_G(F)\ge (d+b)f(f-\alpha)/N\ge b(f-\alpha).           \tag{3}
\]
Slice hypercontractivity, via the Kneser/random-transposition heat comparison proved in Section 3 of the earlier manuscript, gives an absolute constant \(c>0\) such that for every nonempty \(U\subset V(G)\) and \(1\le h\le k\),
\[
 2e_G(U)\le d|U|(|U|/N)^{ch/k}.                         \tag{4}
\]
This follows from the Filmus--O'Donnell--Wu multislice log-Sobolev inequality (arXiv:1809.03546v1) and the eigenvalues \((-1)^i(k)_i/(k+h)_i\). We will use the relative improvement over the trivial bound even when the right-hand density power is close to one.

## 2. Lifted closure and the exceptional block budget

Choose \(r=\lfloor(k+3)/2\rfloor\). Call a \(k\)-set light if \(D(A)<r\) and heavy otherwise. The number of heavy vertices is at most \(E/(r-1)\) by (2).

Consider the auxiliary Kneser graph \(G'=KG(2k+h,k+1)\), on \(N'=\binom{2k+h}{k+1}\) blocks, regular of degree \(d'=\binom{k+h-1}{k+1}\). This graph is connected, since \(h\ge5\). A block \(C\) is **good** if at least \(r\) of its \(k+1\) different \(k\)-subsets are light. Let \(\mathcal A\) be the bad blocks. Each bad block contains at least \(k+2-r\) heavy \(k\)-sets, each heavy \(k\)-set lies in \(k+h\) blocks, hence
\[
 |\mathcal A|\le\frac{(k+h)E}{(r-1)(k+2-r)}
       =(4+o(1))E/k.                                    \tag{5}
\]
The normalized Laplacian gap of \(G'\) is
\[
 \gamma'=1-\frac{k(k+1)}{(k+h-1)(k+h-2)}
        =(2+o(1))(h-2)/k.                                \tag{6}
\]

Say a good block is activated in a legal complement \(B\) if every light \(k\)-subset of it is in \(B\). If a good activated block is disjoint from another good block, then each light \(k\)-subset of the latter has at least \(r\) distinct neighbors in \(B\), so (1) puts it in \(B\). Consequently activation propagates through the good induced subgraph of \(G'\).

Define \(s_*=(k+h)2m/(rg)\), and let \(\mathcal X\) be the union of the bad blocks and all components of the good induced subgraph with at most \(s_*\) vertices. Whenever a good block is activated by a complement satisfying (1), its entire good component is activated; counting incidences with the light \(k\)-sets in \(B\) gives component size at most \((k+h)|B|/r\le s_*\). Thus every activated good block belongs to \(\mathcal X\).

The spectral cut inequality in \(G'\) says each good component of size \(s\le s_*\) has boundary at least \(d'\gamma's(1-s_*/N')\); all these boundaries enter bad blocks. Their sum is at most \(d'|\mathcal A|\). Since \(N'/N\to1\), \(r\asymp k\), \(m<N\), and \(g\to\infty\), we have \(s_*/N'=o(1)\). Equations (5)--(6) now yield
\[
 |\mathcal X|\le|\mathcal A|
       \left(1+\frac{1}{\gamma'(1-s_*/N')}\right)
       \le \frac{2+o(1)}{h-2}\,E.                         \tag{7}
\]
The estimate is multiplicative and remains valid when \(E=0\). In particular, as \(h\ge5\), for all sufficiently large \(k\),
\[
 \frac{k+1}{k+h}|\mathcal X|\le \frac34 E.                \tag{8}
\]

## 3. Zero-neighbor charge

Fix a zero vertex \(v\in F\) and an element \(x\notin v\). If at least \(r\) zero neighbors of \(v\) also avoid \(x\), all these neighbors lie inside the complement of the block \(C=v\cup\{x\}\). A legal complement from (1) containing \(v\) contains each of these zero neighbors. Each light \(k\)-subset of \(C\) is adjacent to all these neighbors, and hence is in the complement. If \(C\) is good, it is activated; if bad, it is in \(\mathcal A\). In either case \(C\in\mathcal X\).

For any \(V\subset F\), count pairs \((u,x)\) for each \(v\in V\), with \(u\in N_G(v)\cap F\) and \(x\notin v\cup u\). Each \(u\) contributes exactly \(h\) choices of \(x\). For each \(x\notin v\), the number of such \(u\) is less than \(r\) unless \(v+x\in\mathcal X\); even in that case it is at most \(\binom{k+h-1}{k}=\frac{h}{k+h}d\). There are \(k+h\) choices of \(x\). Across \(v\in V\), the exceptional incidences \((v,x)\) number at most \((k+1)|\mathcal X|\), since \(v\) is a \(k\)-subset of its block. Divide by \(h\) and apply (8) to obtain the uniform charge
\[
 \sum_{v\in V}|N_G(v)\cap F|
 \le a|V|+\tfrac34 d E,\qquad a=(k+h)r/h=O(k^2/h).       \tag{9}
\]
This is the key new estimate. The error budget is charged once over any collection of zero seeds, not separately to their potentially overlapping legal complements.

## 4. Star stability and contradiction

Apply (9) with \(V=F\), and compare with (2)--(3):
\[
 b(f-\alpha)\le 2e_G(F)\le af+\tfrac34 dE.
\]
As \(b/d\to1\), the last excess term can be absorbed, giving \(f-\alpha=O(af/d)\) and \(2e_G(F)=O(af)\). In particular the two signed size and edge parameters in the Das--Tran removal-stability theorem (arXiv:1412.7885v3, Theorem 1.2, one-star case, as used in the earlier manuscript) are \(O(a/d)\). Its required smallness relative to \(h/n\) holds because
\[
 (k/h)a/d=O(k^3/(h^2d))=o(1)
\]
for \(h\ge5\): in fact \(d\ge\binom{k+5}{5}\). Thus there is a full star \(S\) with
\[
 |F\triangle S|/N=O(k^3/(h^2d))=o(1).                    \tag{10}
\]
In this application \(\alpha/N\to1/2\), \(b/d\to1\), and the actual family size parameter is \(1-f/\alpha\); (2)--(3) justify using a possibly negative size parameter.

Write \(T=F\setminus S\), \(R=S\setminus F\), \(t=|T|\), \(r_0=|R|\). By (2), \(t\ge r_0+E+1\). Each outsider has exactly \(b\) neighbors in the full star, whereas each missing star vertex has at most \(d\) neighbors in \(T\). Hence
\[
 e_G(T,S\setminus R)=bt-e_G(T,R)
    \ge bt-dr_0\ge d(E+1)-\frac{h}{k+h}dt.               \tag{11}
\]
Apply (9) to \(V=T\), which bounds this same retained incidence above by \(at+\frac34 dE\). Rearranging (11) gives
\[
 E/t\le4\left(\frac{h}{k+h}+\frac a d\right)
          =O(h/k),                                      \tag{12}
\]
using \(a/d=o(h/k)\).

On the other hand \(t+r_0>0\) and \(\delta=(t+r_0)/N=o(1)\) by (10). Apply (4) to \(T\cup R\). Since \(r_0\le t\), this gives \(e_G(T,R)\le dt\,\delta^{ch/k}\). The retained incidence therefore satisfies
\[
 \frac{e_G(T,S\setminus R)}{dt}
 \ge \frac1{1+h/k}-\delta^{ch/k}.                        \tag{13}
\]
For \(x=h/k\to0\) and \(\ell=\log(1/\delta)\to\infty\), the right-hand side divided by \(x\) tends to infinity: use \(1-e^{-cx\ell}\ge c_1\min(x\ell,1)\) and \(1/(1+x)\ge1-x\). Yet (9) and (12) bound the left-hand side by \(a/d+3E/(4t)=O(x)\). This contradiction excludes every divisor of degree \(m<M\) and rank at least one.

The upper bound \(M\) is the usual vertex-cover divisor: one chip on each vertex outside a full independent star. Fire the complement of a requested star vertex to reach it.

## 5. Scope

If the stated uniform \(k_0\) did not exist, take counterexamples with \(k\to\infty\). Passing to a subsequence, either \(h=o(k)\), excluded above, or \(h/k\) is bounded away from zero, excluded by the prior square-root-gap/large-\(n\) theorems. This proves the claimed all-\(h\ge5\) eventual equality.

The restriction \(h\ge5\) is genuine in this argument: the lifted gap at \(h=4\) gives asymptotic coefficient one in (7), not strictly below one, and at \(h=3\) coefficient two. At \(h=2\) the auxiliary graph is a matching. A sharper charge, a different lift, or a matching divisor obstruction is needed for those fixed gaps. No external novelty or new original-question count is claimed.
