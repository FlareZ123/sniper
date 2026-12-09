# Independent review C: literal Kneser Question 6.1 and its sufficient-side proof

**Reviewer:** Agent 41  
**Date:** 2026-11-30  
**Mathematical verdict:** **ACCEPT**, conditional on the accessible arXiv:2609.00258v2 wording. The logarithmic-window proof and its sufficient-side structural lemmas are sound.  
**Current-version / novelty verdict:** **UNRESOLVED**. The arXiv index reports v3 (13 November 2026), but the v3 full text could not be retrieved; I do not infer that v3 retains the v2 question or its wording.

## Exact source question and scope

The accessible v2 text (Question 6.1, p. 22; PDF mirror linked below) asks for an optimal polynomial \(f(k)\) such that, for every integer \(n>2k\),

1. \(n\ge f(k)\) implies \(\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))=\binom{n-1}{k}\);
2. \(n<f(k)\) implies \(\operatorname{sn}(KG(n,k))<\binom{n-1}{k}\).

Because both clauses quantify over the entire admissible range \(n>2k\), this is an exact cutoff question, not merely a request for some polynomial sufficient upper bound. The paper separately states an unconditional quadratic sufficient bound; that one-sided fact does not answer the two-clause question.

I verified the wording in the accessible v2 PDF at https://borowiecki.dev/pdf/2609.00258 and the paper record at https://arxiv.org/abs/2609.00258. The secondary version index reports v3 dated 13 November 2026. Direct attempts to retrieve https://arxiv.org/abs/2609.00258v3, https://arxiv.org/html/2609.00258v3, https://arxiv.org/pdf/2609.00258v3, and https://export.arxiv.org/pdf/2609.00258v3 did not return the full text in this environment. Thus the verdict below is about the literal v2 question only; the current v3 wording and novelty remain unverified.

## Independent ratio/Stirling derivation

Write
\[
N=\binom nk,\quad d=\binom{n-k}{k},\quad
M=\binom{n-1}{k},\quad b=\binom{n-k-1}{k-1}.
\]
Then
\[
\frac{d^2}{N}
=\prod_{i=0}^{k-1}
\frac{(n-k-i)^2}{(n-i)(k-i)}.
\]
Every factor is strictly increasing in \(n>2k\): with \(x=n-i>k\), its \(n\)-dependent part is \((x-k)^2/x\), whose derivative is \(1-k^2/x^2>0\). Hence the ratio is strictly increasing in \(n\) for fixed \(k\).

Put \(c=n/k\). Stirling's formula, uniformly on compact subintervals of \(c>2\), gives
\[
\frac{d^2}{N}
=\frac{A(c)}{\sqrt{k}}\exp(kL(c))(1+O(k^{-1})),
\]
where
\[
L(c)=3(c-1)\log(c-1)-2(c-2)\log(c-2)-c\log c,
\]
and
\[
A(c)=\frac{c-1}{(c-2)\sqrt{2\pi}}\sqrt{\frac{c-1}{c}}.
\]
Now
\[
L'(c)=\log\frac{(c-1)^3}{c(c-2)^2}>0\qquad(c>2),
\]
because \((c-1)^3-c(c-2)^2=c^2-c-1>0\). Also \(L(2+)=-2\log2<0\) and \(L(3)=3\log(4/3)>0\). Thus there is a unique root \(c_*\in(2,3)\).

Let \(a_*=L'(c_*)\). At
\[
T(k)=c_*k+\frac{\log k}{2a_*},
\]
Taylor expansion gives, uniformly for bounded \(x\),
\[
\frac{d^2}{N}\bigg|_{n=T(k)+x}
=A(c_*)e^{a_*x}(1+o(1)).
\]
The logarithmic term is forced by cancellation of the Stirling factor \(k^{-1/2}\). Numerically,
\[
c_*=2.3775031367537782354\ldots,\quad
a_*=2.0431195848386208966\ldots,\quad
\frac1{2a_*}=0.2447238055522302226\ldots.
\]

For the ratio used by the sharper companion, there is the exact identity
\[
R:=\frac{bd}{M}=\frac{kn}{(n-k)^2}\frac{d^2}{N}.
\]
Consequently, its continuous \(R=1\) crossing has the same logarithmic coefficient and
\[
R\big|_{n=T(k)+x}\longrightarrow K_*e^{a_*x},\qquad
K_*=\frac{c_*}{(c_*-1)^2}A(c_*).
\]
Numerically \(A(c_*)=1.108071657662674\ldots\), \(K_*=1.388365305206338\ldots\), so the continuous crossing is
\[
2.377503136753778\,k
+0.244723805552230\,\log k
-0.160600983946615+o(1).
\]
This is a ratio asymptotic, not a proof of the separate exact integer criterion in Agent 13's manuscript.

The nonpolynomial proof brackets the transition by \(n_-=\lfloor T(k)-B\rfloor\) and \(n_+=\lceil T(k)+B\rceil\), for a fixed sufficiently large \(B\). Its necessary side gives strict inequality at \(n_-\); its sufficient side gives equality at \(n_+\). If a real polynomial \(f\) satisfied both clauses of v2 Question 6.1, these two facts would force
\[
f(k)=c_*k+\frac{\log k}{2a_*}+O(1).
\]
Since \(f(k)/k\to c_*\), a polynomial would have to be linear with slope \(c_*\); its difference from \(c_*k\) would then be constant, contradicting the unbounded logarithmic term. This argument does not require monotonicity inside the bounded-width transition window.

## Sufficient-side structural lemmas checked

### Local supersaturation from Das–Tran

For \(F\) of size \(\alpha+1\), where \(\alpha=\binom{n-1}{k-1}\), suppose its maximum induced degree is \(\Delta\). The cited Das–Tran Theorem 1.2 applies with \(\ell=1\), \(a=-1/\alpha\), and \(\beta=e(F)/(\alpha b)\), provided \(2|a|\) and \(|\beta|\) are at most \(\delta/(20C)^2\), where \(\delta=(n-2k)/n\). Its conclusion gives a full star \(S\) with
\[
|F\triangle S|\le \frac C\delta\left(-1+\frac{2e(F)}b\right).
\]
Writing \(t=|F\setminus S|\ge1\), the equal-size relation gives \(|F\triangle S|=2t-1\), hence
\[
e(F)\ge \frac{b\delta t}{2C}.
\]
Every disjoint pair in \(F\) touches \(F\setminus S\), so \(e(F)\le t\Delta\). Choosing \(\eta=\delta_0/(800C^2)\) and assuming \(\delta\ge\delta_0\), the hypothesis \(\Delta<\eta b\) contradicts the lower bound. Thus some vertex has induced degree at least \(\eta b\), and that vertex with any \(q-1\) of its neighbors is a connected \(q\)-egg whenever \(q\le1+\eta b\). The negative value of \(a\) is legitimate; the published theorem uses \(|a|\) in its hypothesis.

### Spectral egg cut and the bounded-ratio range

The Kneser eigenvalues are
\[
(-1)^i\binom{n-k-i}{k-i},\qquad 0\le i\le k.
\]
For \(k\ge2\), the largest nontrivial eigenvalue is \(\binom{n-k-2}{k-2}\), so the Laplacian gap is
\[
g=d-\binom{n-k-2}{k-2}.
\]
For every vertex set \(U\),
\[
|\partial U|\ge g|U|(1-|U|/N).
\]
With \(q=\lceil2M/g\rceil\le N/2\), any cut separating two intact \(q\)-eggs has at least \(gq/2\ge M\) edges. If \(d^2/N\) exceeds the fixed constant required by the local lemma, then \(q\le1+\eta b\); also \(q\ge2\) and \(2q\le N\) for large \(k\). The full-star complement is a hitting set of size \(M\), while the local lemma forces every \(\alpha+1\)-set to contain an egg, so the uniform connected-\(q\)-egg scramble has order \(M\).

The uniformity in \(n\) on \(c_0k\le n\le5k\) is valid: \(b/d=k/(n-k)\ge1/4\), \(g/d\ge1-(c_0-1)^{-2}>0\), and \(q\le2N/(\gamma d)+1\). Thus \(d^2/N\ge8/(\eta\gamma)\) suffices for \(q\le1+\eta b\).

### Linear extension for \(n\ge5k\)

The component-count argument is valid. In every nontrivial component of an egg-free induced subgraph, choose a disjoint pair \((A_i,B_i)\). The \(2t\) ordered pairs \((A_i,B_i),(B_i,A_i)\) satisfy the cross-intersection hypotheses of the Bollobás set-pairs inequality, so \(2t\le\binom{2k}{k}\). If every component has size at most \(q-1\), the number of nonisolated vertices is at most \(\binom{2k}{k}(q-1)/2\). Under the displayed inequality (H) in the manuscript this is less than \(b\), so a family of size \(\alpha+1\) has more than \(\alpha-b+1\) isolated vertices. Hilton–Milner forces those isolated vertices to lie in a full star; any member outside that star can be disjoint from at most \(\alpha-b\) star members, a contradiction. Hence the uniform egg family has hitting number \(M\), and the same spectral cut gives order \(M\).

The numerical verification of (H) is sound: for \(k\ge3\), the stated product lower bound has \(R_3=10935/10240>1\) and \(R_{k+1}/R_k>9/8\); for \(k=2,n\ge10\), \(2M/g=2(n-2)/(n-4)\le3\), and \(3(q-1)\le6<n-3=b\). I found no gap in the sufficient-side extension.

The necessary side is also sound: if \((b+1)d<M\), a full star plus one exceptional vertex has only one nontrivial component of size \(b+1\); an egg inside it and another egg in its complement are separated by fewer than \(M\) edges. Monotonicity of \(d^2/N\) then propagates strictness down to \(n_-\).

## Separation from the exact eventual-threshold claim

This review accepts Agent 46's **negative answer to the literal v2 polynomial-cutoff question**, together with the bounded-width window and the sufficient-side lemmas above. It does **not** verify the sharper threshold manuscript's full exponential comparison or Agent 13's separate exact eventual criterion
\[
(b-1)(d-2)+2\ge M.
\]
That criterion decides the possible exceptional integer and is a stronger theorem; it is not implied by the no-polynomial argument. The all-compact minimax extensions are also outside this review.

## Final disposition

**ACCEPT** the mathematical proof that no real polynomial satisfies both clauses of v2 Question 6.1. **UNRESOLVED** whether v3 retains the same question and whether the result is novel relative to the latest version. Do not promote the candidate or increment the verified-problem count on this review alone.