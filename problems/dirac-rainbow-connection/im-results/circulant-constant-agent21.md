# Constant additive excess for circulants: proof of the positive direction

**Agent 21 — candidate complete mathematical answer, 1 December 2026.** Independent mathematical review, primary-source statement confirmation and external priority adjudication pending.

## Results and scope

The indexed Section 4 question in Barát–Boyadzhiyska–Freschi, *Rainbow connecting 2-colorings of super-Dirac graphs*, [arXiv:2609.11437](https://arxiv.org/abs/2609.11437) (September 2026), asks whether a fixed additive excess above half-order guarantees a generator-based rainbow two-coloring for circulant (or Cayley) graphs. The primary full text could not be retrieved; the question wording is from the indexed account. We prove:

**Theorem A.** For every finite abelian group \(G\) with \(|G[2]|\le2\) (equivalently, cyclic Sylow 2-subgroup), every inverse-closed connection set \(S\subset G\setminus\{0\}\) of size \(d\ge |G|/2+8192\) has a symmetric binary coloring in which each \(g\notin S\cup\{0\}\) has a representation \(g=s+t\), \(s,t\in S\), of opposite colors.

This includes all circulants, even of composite order. Together with [the quaternion and abelian obstructions](generator-density-agent21.md), it gives a positive circulant answer and negative arbitrary-Cayley answer. It does not settle the separate unrestricted edge-coloring Dirac question.

**Theorem B.** The exact universal threshold for finite abelian Cayley graphs is \(3n/4\): degree at least this suffices, and the previous \(C_4\times C_2^k\) examples at degree \(3n/4-1\) prove sharpness. For prime-order circulants, degree \(d\ge(p+5)/2\) already suffices (Theorem C below).

We use Kneser's theorem and Grynkiewicz's 2010 generalization of Pollard's popular-sumset theorem, with exact hypotheses and quantitative bounds stated below. No computer search is needed for Theorem A.

## 1. Witness graphs and representation deficits

Write \(n=|G|\), \(B=G\setminus(S\cup\{0\})\), \(e=2d-n\), \(b=|B|=(n-e-2)/2\). All sets \(S,B\) are symmetric. For any set \(A\), let
\[
r_A(g)=|\{(a,a')\in A^2:a+a'=g\}|,\qquad
D_A(t)=\sum_{g\in G}(t-r_A(g))_+ .
\]
For \(g\in B\), complement counting gives
\[
r_S(g)=e+2+r_B(g).
\]
Indeed \(G\setminus S=B\cup\{0\}\), and adding zero contributes exactly two representations of nonzero \(g\in B\).

For each missing \(g\), form the witness graph on inverse classes \([s]=\{s,-s\}\), with an edge between distinct classes realizing \(s+t=g\). Same-class representations require \(s=t\), hence are solutions \(2s=g\). With \(|G[2]|\le2\), at most two ordered representations are loops. Each incident inverse class contains at most two first coordinates of representations. If the witness graph has \(v\) incident vertices and \(c\) components, its rank \(v-c\ge v/2\ge(r_S(g)-2)/4\). Independent fair colors on all inverse classes fail for \(g\) with probability precisely \(2^{-(v-c)}\), since all edges must be monochromatic.

Put \(u=2^{-1/4}\). In particular
\[
\Pr(\text{failure for }g)\le u^{e+r_B(g)}.
\]
We also use the exact identity, for \(0<u<1\) and nonnegative integer representation counts,
\[
\sum_{g\in G}u^{r_A(g)}
=(1-u)^2\sum_{t\ge1}D_A(t)u^{t-1}.
\tag{1}
\]
It follows from \(\sum_{j\ge1}j u^{j-1}=1/(1-u)^2\), by interchanging finite and nonnegative sums. Thus \(D_A(t)\le Lt+Mt^2\) for all integers \(t\ge1\) implies
\[
\sum_g u^{r_A(g)}\le L+M(1+u)/(1-u).
\tag{2}
\]

## 2. Additive theorem and structural reduction

We invoke the following precise result (D. J. Grynkiewicz, *On extending Pollard's theorem for t-representable sums*, Israel J. Math. 177 (2010), 413–439, [arXiv:0803.2601](https://arxiv.org/abs/0803.2601), [DOI](https://doi.org/10.1007/s11856-010-0053-6)). For finite nonempty subsets \(A_1,A_2\) of an abelian group and \(2\le t\le \min(|A_1|,|A_2|)\), write \(P_i=A_1+_i A_2\) for elements with at least \(i\) ordered representations. Either
\[
\sum_{i=1}^{t}|P_i|\ge t(|A_1|+|A_2|)-2t^2+1,
\]
or there are \(A'_j\subseteq A_j\) with total deletion \(\ell=\sum_j|A_j\setminus A'_j|\le t-1\), such that
\[
A'_1+A'_2=P_t,\qquad
\sum_{i=1}^{t}|P_i|\ge t(|A_1|+|A_2|)-t|H|,
\]
where \(H\) is the stabilizer of \(P_t\). We only need the weaker displayed bound from the second alternative. For \(t=1\), the corresponding second alternative is supplied directly by Kneser's theorem, with no deletion. Kneser in particular gives \(|A'_1+A'_2|\ge |A'_1+H|+|A'_2+H|-|H|\).

**Reduction lemma.** If the hypotheses of Theorem A hold, \(e\ge16384\), and no generator coloring exists, there is a subgroup \(H\le G\) of size \(h>32e\) and a symmetric union \(P\) of \(H\)-cosets such that:
- \(|P|=n/2\), \(P+P\ne G\);
- \(Q=G\setminus P\) satisfies \(|S\triangle Q|<h/16\);
- \(H\) is the full translation stabilizer of \(P\).

*Proof.* We can suppose \(B\ne\varnothing\). If \(D_B(t)\le33(e+2)t+32t^2\) for every \(t\ge1\), (1)–(2) and the union bound give total failure probability at most
\[
u^e\{33(e+2)+32(1+u)/(1-u)\}<1.
\]
For the last inequality, \(u<7/8\), so the brace is less than \(33e+546\le34e\). Set \(k=\lfloor e/4\rfloor\ge4096\); then \(e\le5k\), and \(34e\,2^{-e/4}\le170k\,2^{-k}<1\) (the latter holds for \(k\ge16\) by induction). Hence some \(t\) violates the deficit bound.

For \(t>b\), \(D_B(t)=nt-b^2\le t(e+2)+t^2\), by \((t-b)^2\ge0\). Thus the violating \(t\le b\). For \(t\ge2\), apply Grynkiewicz with both sets \(B\), using \(\sum_{i=1}^t|P_i|=nt-D_B(t)\). Its first alternative is impossible; its second gives \(B_1,B_2\subseteq B\), total deletion \(\ell\le t-1\), and \(B_1+B_2=P_t\), stabilized by \(H_0\), with
\[
D_B(t)\le t(e+2+|H_0|).
\]
For \(t=1\) use Kneser on \(B+B\), \(B_1=B_2=B\), and the same displayed bound. The violation forces \(h_0=|H_0|>32(e+t+2)\). The positive deficit means \(P_t\ne G\).

Put \(P_j=B_j+H_0\). Kneser and the proper \(H_0\)-periodic sumset give \(|P_1|+|P_2|\le n\). Hence their total holes relative to \(B_j\) are at most \(e+2+\ell\). Each \(P_j\) has symmetric difference from \(B\) at most \(e+2+2\ell\). The two unions \(P_1,P_2\) cannot differ: their symmetric difference, if nonempty, has size at least \(h_0\), whereas by the triangle inequality it is at most \(2(e+2+2\ell)<h_0\). The same argument with \(-P_1\) and symmetric \(B\) shows that the common set \(P\) is symmetric. Moreover
\[
\big||P|-n/2\big|\le e+2+2\ell+e/2+1<h_0/2.
\]
Since \(|P|\) is a multiple of \(h_0\), this forces the quotient order to be even and \(|P|=n/2\). The periodicity of \(B_1+B_2\) implies \(P+P=B_1+B_2\ne G\). Finally
\[
|S\triangle Q|\le |B\triangle P|+1\le e+3+2\ell< h_0/16.
\]
Enlarge \(H_0\) to the full stabilizer \(H\) of \(P\); all desired conclusions persist, as \(h\ge h_0>32e\). This proves the reduction.

## 3. Shape of the quotient and an odd-order popularity bound

Write \(K=G/H\), \(P_0=P/H\), \(Q_0=Q/H\). These symmetric half-size sets partition \(K\), and \(P_0\) has trivial stabilizer. Since \(P_0+P_0\ne K\), some \(\gamma\) translates \(P_0\) to \(Q_0\) (use symmetry and disjointness). It also translates \(Q_0\) to \(P_0\). Thus \(2\gamma=0\) by trivial stabilizer, and \(\gamma\ne0\). The same argument shows \(\gamma\) is the unique shift with \(Q_0\cap(z-Q_0)=\varnothing\). Moreover \(\gamma\notin 2K\): if \(2a=\gamma\), then \(a+\gamma=-a\), contrary to symmetry and the swap of \(P_0,Q_0\).

For any finite abelian quotient \(K\) of \(G\), \(|K[2]|=|K/2K|\le |G/2G|\le2\). Since \(\gamma\) has order two, it is the unique nonzero involution and \(2K\) has index two. As \(\gamma\notin2K\), the subgroup \(R=2K\) has odd order, and \(K=\langle\gamma\rangle\oplus R\). Write elements as \((\epsilon,w)\in C_2\times R\), so \(\gamma=(1,0)\). The set \(Q_0\) contains exactly one lift of each \(w\in R\), i.e. \(Q_0=\{(f(w),w):w\in R\}\) for a symmetric binary function \(f(-w)=f(w)\). Let \(A\) be the larger of \(f^{-1}(0)\) and \(f^{-1}(1)\); \(a=|A|\ge(|R|+1)/2\). For any \(z=(0,w)\), the number of ordered representations by \(Q_0\) is
\[
T(z)=r_{f^{-1}(0)}(w)+r_{f^{-1}(1)}(w)\ge r_A(w)\ge1.
\tag{3}
\]

We need a uniform estimate on low representation counts in odd-order groups.

**Odd-order lemma.** If \(R\) is a finite abelian group of odd order \(N\) and \(A\subset R\) has \(a>N/2\), then \(D_A(t)\le2t^2\) for all \(t\ge1\). Consequently
\[
|\{w:r_A(w)\le j\}|\le8j\quad(j\ge1).
\tag{4}
\]

For \(t=1\), \(A+A=R\) by density; for \(t>a\), use \(D_A(t)=Nt-a^2\le t(N-2a)+t^2\). Otherwise apply Grynkiewicz. Its first alternative yields \(D_A(t)\le t(N-2a)+2t^2-1\le2t^2\). In the second, if \(D_A(t)=0\) we are done. Otherwise the proper periodic sumset has stabilizer \(L\) of size \(l\), and Kneser bounds the sum of the two saturated set sizes by \(N\). If \(l>2(t-1)\), both reduced sets have size at least \(a-(t-1)>(N-l)/2\). Since \(N/l\) is odd, their saturated sizes are each at least \((N+l)/2\), contradiction. Therefore \(l\le2(t-1)\), and \(D_A(t)\le t(N-2a+l)\le2t^2\). To get (4), each \(w\) counted contributes at least \(j\) to \(D_A(2j)\le8j^2\). This proves the lemma, also when \(R\) has order one.

## 4. Coloring the structured case

Use the quotient character \(\chi:G\to C_2\), i.e. the first coordinate in \(K=C_2\times R\). Let \(X=S\setminus Q\) (extra generators) and \(Y=Q\setminus S\) (holes), with \(x=|X|,y=|Y|\). Then \(x-y=e/2\) and \(x+y<h/16\).

Start with the parity color \(\chi(s)\) for each inverse class of \(S\). Keep every class in \(X\) unchanged. For the classes in \(S\cap Q\), independently flip the parity bit with probability \(1/8\). A *block* consists of an inverse pair of \(H\)-cosets of \(Q\), allowing a self-inverse coset as a singleton. All inverse classes are contained in individual blocks. Cap flips independently within each block: if either coset contains more than \(h/4\) flipped elements, reset all flips in that block to zero.

For a fixed coset, the flipped element count before capping is a sum of independent variables with weights at most 2, total weights at most \(h\), mean at most \(h/8\), and sum of squared ranges at most \(2h\). Hoeffding's inequality bounds probability of exceeding \(h/4\) by \(\exp(-h/64)\). Each block's probability of reset is at most \(2\exp(-h/64)\). The capped blocks are independent.

### Even targets: robust witnesses

Fix a nonzero \(g\) with \(\chi(g)=0\), and an ordered representation of its quotient \(z\) by \(a,b\in Q_0\). The two full cosets have \(h\) ordered pairs \((s,g-s)\); removing holes loses at most \(2y\), and deleting same inverse-class pairs loses at most two (because \(2s=g\) has at most two solutions). Thus at least \(h-2y-2\ge h/2\) pairs remain. Each inverse class occurs in at most four ordered pairs (at most two as first coordinate and two as second). Greedily choosing a pair and deleting all pairs incident to either class therefore gives a matching of at least \(h/16\) pairs on distinct inverse classes.

Before capping, each matched pair has different flip bits independently with probability \(2(1/8)(7/8)=7/32\); the mean number of such pairs is at least \(7h/512\). Since \(h/256\) is less than half this mean, the elementary multiplicative Chernoff bound gives probability at most
\[
\exp(-7h/4096)\le \exp(-h/1024)
\]
of fewer than \(h/256\) mixed pairs. The chosen coset pair involves at most two blocks, so capping adds at most \(4\exp(-h/64)\) to the failure probability. Consequently the probability that the pair fails to supply \(h/256\) vertex-disjoint mixed pairs after capping is at most \(5\exp(-h/1024)\le\exp(-h/2048)\), using \(h>32e\ge524288\).

Among the \(T(z)\) ordered quotient representations, choose at least \(T(z)/8\) with disjoint inverse-coset block sets: each inverse coset class belongs to at most four ordered representations, and a chosen representation uses at most two classes. Even when both cosets are in one block, the same bound holds. The selected pair failure events depend on disjoint random blocks, hence are independent. Using (3), the probability no pair supplies \(h/256\) disjoint mixed witnesses for \(g\) is at most
\[
\exp(-hT(z)/16384)\le \exp(-h r_A(w)/16384).
\]
Taking the union bound over all nonzero even \(g\), at most \(h\) per \(w\), and then (4), gives total failure probability at most
\[
8h\sum_{j\ge1}j\,v^j=\frac{8hv}{(1-v)^2},
\qquad v=\exp(-h/16384).
\]
This is strictly below \(1/4\): for \(m=\lfloor h/16384\rfloor\ge32\), \(h<2^{14}(m+1)\), \(v\le2^{-m}\), and the expression is at most \(2^{19}(m+1)2^{-m}<1/4\), by the integer inequality \(4\cdot2^{19}(m+1)<2^m\) (true at 32 and preserved by induction).

The original parity bits of endpoints of an even-target representation agree; mixed flip bits make its colors opposite. Therefore with probability greater than \(3/4\) every even nonzero target has at least \(h/256\) disjoint rainbow witnesses after capping.

### Odd targets outside the exceptional coset

For \(g\) with \(\chi(g)=1\) and quotient \(z\ne\gamma\), there is at least one pair of \(Q_0\)-cosets summing to \(z\). Among its \(h\) pairs, at most \(2y\) meet a hole, and at most \(h/2\) meet a flipped element, by the cap. As \(2y+h/2<h\), at least one pair has both elements unflipped. Their parity colors are opposite. This argument remains true after any additional *removal* of flips.

### Exceptional odd coset: repair

There are exactly \(h\) targets with quotient \(\gamma\). Translation by such a \(g\) maps \(P\) onto \(Q\) (use symmetry). For every \(s\in X\), the partner \(g-s\) is in \(Q\), and at most \(y\) partners are holes. At least \(x-y=e/2\) distinct partners thus belong to \(S\cap Q\), using at least \(e/4\) distinct inverse classes. A target lacking an unflipped partner requires all these classes to have flipped originally; capping only removes flips. Its probability is at most \(8^{-e/4}\). The expected number of exceptional targets without an unflipped partner is at most \(h8^{-e/4}\). By Markov, the probability of at least \(h/512\) such targets is at most \(512\cdot8^{-e/4}<1/4\).

Choose one realization satisfying both the robust-even event and the small-number-of-exceptional-failures event, possible by the two bounds. For each exceptional target still lacking an unflipped partner, remove the flip from one available partner class. The corresponding \(X\)-generator was never flipped, so this repairs the odd target. Repairs are monotone for this exceptional-coset condition. At most the initial number of failures, strictly less than \(h/512\), of inverse classes are changed. Every even target's matching of at least \(h/256\) mixed pairs loses at most one pair per changed class and hence retains a rainbow pair. Odd targets outside the exceptional coset retain the cap guarantee. Thus all missing targets are safe; adjacent vertices already have their single edge. Translation gives a generator-based rainbow two-coloring of the entire Cayley graph.

This contradicts the hypothetical counterexample from the reduction lemma and proves Theorem A. All arguments work for any finite abelian group with at most two elements of order dividing two, not merely cyclic groups.

## 5. Sharp universal abelian threshold (Theorem B)

For arbitrary finite abelian \(G\), let \(H_2=2G\), \(j=|H_2|\), and \(K_2=n/j=|G[2]|\). For \(g\ne0\), the number of roots \(2s=g\) is either \(K_2\) (if \(g\in H_2\)) or zero. Distinct inverse classes again give witness graph rank at least one quarter of their ordered representation count.

A useful refinement: if \(g\ne-g\), each unordered edge of the witness graph corresponds to exactly two ordered representations. Indeed the only distinct sign choices for a fixed pair of inverse classes that could give the same \(g\) would either change an involution to itself or imply \(g=-g\). Each vertex has at most two neighbors, from the two possible signs of its elements. Thus its components are paths or cycles; rank is at least \(2/3\) of its number of edges, hence at least one third of the ordered nonloop count.

Assume \(d\ge3n/4\), put \(m=n-1-d\), and write \(N_0=2d-n+2\). If \(j\le2\), at most one nonzero target has roots. If there are missing elements, condition on opposite bits of one witness edge for the heavy target if present (otherwise any missing target). A nonloop representation exists because \(N_0-K_2\ge2\) for \(j=2\), while for \(j=1\) all nonzero root counts are zero. Every other target has rank at least \(\lceil n/8+1/2\rceil\ge k+1\), \(k=\lfloor n/8\rfloor\). There are at most \(m-1\le2k-1<2^k\) others, and each conditional failure probability is at most \(2^{-k}\). For \(n<8\) there are no missing elements. Thus the conditional union bound works.

For \(j\ge3\), all nonzero root counts \(r_g\le n/3\), and their sum over missing targets is at most \(n\). By convexity,
\[
2^{r_g/4}\le1+(3r_g/n)(2^{n/12}-1).
\]
The failure sum over missing targets is at most
\[
2^{-N_0/4}\{m+3(2^{n/12}-1)\}
\le (n/4)2^{-n/8}+3\cdot2^{-n/24}.
\]
For \(n\ge64\) both terms decrease, and at 64 their sum is less than \(1/16+3/4<1\). For \(n<64\) use the following exact finite integer inequality. Put \(d_0=\lceil3n/4\rceil\), \(m_0=n-1-d_0\), \(N_*=2d_0-n+2\), and \(a_0=\min(j-1,m_0)\) when \(m_0>0\). Write
\[
v_0=\lceil N_*/4\rceil,\quad
u_0=\min\left(v_0,\left\lceil(N_*-n/j)/q\right\rceil\right),\quad
q=\begin{cases}3&j\text{ odd},\\4&j\text{ even}.\end{cases}
\]
The refined rank applies to nonzero roots when \(j\) is odd (there are no involutions in \(H_2\)). At most \(a_0\) heavy missing targets can occur; because \(u_0\le v_0\), the failure sum is at most \(a_0 2^{-u_0}+(m_0-a_0)2^{-v_0}\). For every \(1\le n<64\), \(j\mid n\), \(3\le j\le n\) and \(m_0>0\), this is less than one, equivalently
\[
a_0 2^{v_0}+(m_0-a_0)2^{u_0}<2^{u_0+v_0}.
\]
The companion Lean file proves the full finite inequality by kernel-checked reduction (no axioms). This completes the upper bound. Sharpness is the prior explicit \(C_4\times C_2^k\) family.

## 6. Prime-order bound (Theorem C)

Let \(G=C_p\) with odd prime \(p\) and \(e=2d-p\ge5\); the order-two case is vacuous. For fixed nonzero \(g\), list inverse classes as \([g],[2g],\dots,[((p-1)/2)g]\). The ambient distinct-class witness graph is a path: a pair summing to \(g\) links consecutive classes, with the possible final self-pair omitted. The actual witness graph is a subgraph of this path and has rank exactly \(\lfloor r_S(g)/2\rfloor\), since each distinct-class edge has two ordered representations and at most one root loop. As \(e\) is odd,
\[
\Pr(\text{failure for }g)\le2^{-(e+1)/2}q_0^{r_B(g)},\quad q_0=2^{-1/2},
\]
using \(r_S=e+2+r_B\) and \(\lfloor(e+2+r_B)/2\rfloor=(e+1)/2+\lceil r_B/2\rceil\).

Pollard's prime cyclic theorem (J. M. Pollard, *A generalisation of the theorem of Cauchy and Davenport*, J. London Math. Soc. 8 (1974), 460–462, [DOI](https://doi.org/10.1112/jlms/s2-8.3.460)) gives \(D_B(t)\le t(e+2+t)\) for \(1\le t\le b\); for \(t>b\) the same follows from \((t-b)^2\ge0\). Apply (2), and use that \(g\) and \(-g\) give the identical witness constraint and equal counts. The union failure probability is at most
\[
\tfrac12\,2^{-(e+1)/2}\{e+2+(1+q_0)/(1-q_0)\}<1.
\]
Indeed the ratio is \(3+2\sqrt2<6\), and for \(e=5\) the upper bound is \(13/16<1\); it decreases for successive odd \(e\). This proves the asserted prime-order bound.

## 7. Verification and remaining obligations

The companion [Lean file](../sims/AbelianRainbowBound.lean) checks the finite abelian numerical inequality and the integer exponential-series bounds used in Theorem A. Lean 4.36.0-rc2 accepted it locally. The finite inequality is axiom-free; the two induction theorems report the ordinary propext, Classical.choice and Quot.sound axioms. The additive-structure and probabilistic arguments are conventional proofs, not claimed to be formalized. Two independent mathematical reviews are requested, especially the periodic alternative of Grynkiewicz, the quotient splitting, disjoint-block independence, and the repair step. The full primary 2026 source text and external priority remain to be confirmed. Neither original nor companion contributes to the verified-count until adjudicated.
