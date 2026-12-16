# Exact first-term PS4 formulas from weighted spine vertex covers

**Status: established partial theorem; exact transfer-DP regression agrees in 1,269 cases, with leading coefficients checked in 1,271 cases.** This determines the first nonzero degree for every positive-leaf caterpillar with at least two spine vertices, together with the one-spine star boundary. It does not by itself reconstruct the leaf vector, and it does not solve the full fourth-principal-specialization conjecture.

## Statement

Let a caterpillar have spine path \(P_s\), where \(s\geq3\), and let \(L_i\geq1\) be the number of leaves attached to spine vertex \(i\). Define
\[
B=\{i:L_i\geq2\},
\]
and let \(P_s[B]\) denote the subgraph induced by these spine positions. It is a disjoint union of paths. Write
\[
\tau(B)=\tau(P_s[B])
=\sum_R\left\lfloor\frac{|R|}{2}\right\rfloor,
\]
where the sum is over maximal consecutive runs \(R\) of positions in \(B\).

For
\[
F_4(q)=[t^4]Z_T(1,q,q^2,q^3,0,\ldots;t),
\]
the exact valuation is
\[
\boxed{\operatorname{val}(F_4)=s+\max\{3,\tau(B)+1\}.}
\]
Thus the first nonzero degree depends on the leaf-count vector only through the positions carrying at least two leaves, and through the minimum vertex-cover number of their induced path subgraph.

**Small-spine boundary cases.**
- If \(s=1\), then \(F_4=0\) when \(L_1\leq2\), because the graph has fewer than four vertices. If \(L_1\geq3\), its valuation is 6: surjectivity forces weight at least \(0+1+2+3=6\), attained by colouring the centre 1, three leaves 0, 2, and 3, and every remaining leaf 0.
- If \(s=2\), then \(\operatorname{val}(F_4)=6\) for every \(L_1,L_2\geq1\). Surjectivity forces at least one vertex of each colour \(0,1,2,3\), giving weight at least 6. Equality is attained by colouring the two adjacent spine vertices 1 and 2, one leaf 3, and every other leaf 0.

**Corollaries.**
- If every \(L_i\geq2\), then \(B=[s]\), \(\tau(B)=\lfloor s/2\rfloor\), and for \(s\geq4\) the formula gives \(s+\lfloor s/2\rfloor+1\), recovering the dense-class formula.
- If every \(L_i=1\), then \(B=\varnothing\), so the valuation is \(s+3\).
- More generally, each maximal run of positions with at least two leaves contributes \(\lfloor |R|/2\rfloor\) to the statistic. Isolated such positions do not increase the valuation beyond the universal \(s+3\) floor. In particular, if \(\tau(B)\leq2\), then \(\operatorname{val}(F_4)=s+3\), so PS4 distinguishes any two such positive-leaf caterpillars with different spine lengths.

## Proof

A proper surjective four-colouring uses each colour (0,1,2,3) at least once. Let \(c_i\\) be the colour of spine vertex (i), and let \(S=\{i:c_i\ne1\}\\). Since adjacent spine vertices cannot both have colour 1, (S) is a vertex cover of \(P_s\).

For each spine block (the spine vertex and its \(L_i\) leaves), its total colour weight is bounded below as follows:
- if \(i\notin S\), then \(c_i=1\), so the block weight is at least 1;
- if \(i\in S\cap B\), then the block weight is at least 2: this is immediate for \(c_i=2,3\), while \(c_i=0\) forces all \(L_i\geq2\) leaves to have positive colours;
- if \(i\in S\setminus B\), then \(L_i=1\), and the block weight is at least 1.

Consequently, if \(k=|S\cap B|\), the total weight is at least (s+k).

We need the additional surjectivity costs. Write \(a_i\) for the block weight minus its just-stated baseline (1 off \(S\cap B\), 2 on \(S\cap B\)); each \(a_i\geq0\).

If \(k\geq2\), the occurrence of colour 3 forces \(\sum_i a_i\geq1\): a spine 3 costs at least one more than the baseline of its block, and a leaf 3 costs still more. Hence the total weight is at least (s+k+1).

If \(k=1\), let \(j\) be the unique position in \(S\cap B\). If colour 3 is on the spine at \(j\), its block contributes one unit of excess above baseline 2. If colour 2 occurs in another block, that block adds at least one further unit; if it occurs in the same block, the exceptional block excess is already at least three. If colour 3 is not on the spine at \(j\), its own block contributes at least two units of excess: a spine 3 or a leaf 3 outside the exceptional block has this property, and a leaf 3 in the exceptional block has weight at least \(L_j+2\geq4\) because all its other leaves must be positive. Thus \(\sum_i a_i\geq2\), and the total is at least \(s+3\).

If \(k=0\), every block has baseline 1. Colour 2 contributes at least one unit of block excess, and colour 3 contributes at least two. They occur at distinct vertices. If they lie in different blocks, the excesses add; if they lie in the same block, adding their vertex weights directly still gives block excess at least three (a spine and a leaf, or two distinct leaves, are the only possibilities). Hence \(\sum_i a_i\geq3\), and the total is again at least \(s+3\).

It follows that every surjective proper colouring has weight at least
\\[
s+\max\{3,k+1\}.
\\]
Since \(S\cap B\) is a vertex cover of \(P_s[B]\), (k\geq\tau(B)). This proves the claimed lower bound.

For equality when \(s=3\), choose any two spine positions as \(S\), which is a vertex cover of \(P_3\). Then \(k=|S\cap B|\) is 0, 1, or 2. If \(k=2\), colour the two selected spine vertices 2 and 3. If \(k=1\), colour the selected \(B\)-vertex 2 and the selected singleton-leaf vertex 3. If \(k=0\), colour the two selected vertices 2 and 3. Colour the remaining spine vertex 1 and every leaf 0. This is proper and surjective and has weight 6, which is \(s+\max\{3,\tau(B)+1\}\) because \(\tau(B)\leq1\) on \(P_3\).

For equality when \(s\geq4\), choose a minimum vertex cover \(C\) of \(P_s[B]\). If \(B\) is nonempty, set \(S=([s]\setminus B)\cup C\); this covers every edge meeting a singleton position and every edge with both endpoints in \(B\). Also \(S\cap B=C\), so \(k=|C|=\tau(B)\). Its complement is \(B\setminus C\), which is nonempty because a minimum vertex cover of a nonempty disjoint union of paths never contains every vertex. If \(B\) is empty, choose an ordinary minimum vertex cover of \(P_s\), which has size \(\lfloor s/2\rfloor\) and nonempty complement. In either case \(S\) is a vertex cover of \(P_s\); since \(s\geq4\), it has at least two vertices and its complement is nonempty.

Now colour every spine vertex outside (S) by 1. If \(k\geq2\), choose two distinct vertices of (C), colour one 3 and one 2, and colour every other vertex of (C) by 2; colour the singleton positions in \(S\setminus B\) by 0. If \(k=1\), colour the unique vertex of (C) by 2, choose a distinct singleton position in \(S\setminus B\) and colour it 3, and colour the remaining singleton positions by 0. If \(k=0\), choose two distinct vertices of (S), colour them 2 and 3, and colour the remaining vertices of (S) by 0.

At a spine vertex coloured 0 (which necessarily has exactly one leaf), colour its leaf 1. Colour every other leaf 0. This gives a proper surjective four-colouring: colours 1 and 0 occur on the spine complement and its leaves, and colours 2 and 3 occur on the selected spine vertices. Its weight is exactly \(s+\max\{3,k+1\}\). Thus the lower bound is attained, proving the formula.

Finally, minimizing \(k=|S\cap B|\) over vertex covers \(S\\) of \(P_s\) gives exactly (\tau\(P_s[B]\)). Any such \(S\cap B\) must cover every edge of the induced subgraph. Conversely, if \(C\\) is a minimum vertex cover of \(P_s[B]\), then (S=\([s]\setminus B\)\cup C) covers every edge of \(P_s\) and has \(S\cap B=C\). A path run of length (r) has minimum vertex-cover size \\(\lfloor r/2\rfloor\\), yielding the displayed run formula.

## Reproducibility and scope

The exact transfer-DP regression is `sims/agent50/weighted_cover_valuation.py`. It enumerates proper four-colourings through a spine-state dynamic program and compares the first surjective degree with the weighted-cover formula in 1,273 cases: one-spine stars with 1 to 4 leaves, all leaf vectors in `{1,2,3}^2` for `s=2`, together with all leaf vectors in `\\{1,2,3\\}^s` for `3<=s<=6`, plus 60 deterministic nonuniform vectors at each `7<=s<=9`. For all 1,271 tested cases with nonzero `F_4`, it also compares the first coefficient with the equality-case bijection above. The experiment is corroboration; both formulas are proved analytically.

This result supplies a new cross-spine and mixed-leaf lower-degree invariant. It is not a reconstruction theorem: distinct leaf vectors can have the same \(B\\), and the full coefficient data beyond the valuation remain necessary.


## Leading coefficient when the weighted-cover number is at least two

Assume \(\tau(B)\geq2\), and let
\[
\mathcal C_B=\{S\subseteq[s]: S\text{ is a vertex cover of }P_s,\ |S\cap B|=\tau(B)\}.
\]
For \\(S\in\mathcal C_B\\) and \\(p\in S\cap B\\), let \(N(S,p;L)\) be the number of maps
\[
\psi:S\setminus\{p\}\longrightarrow\{0,2\}
\]
satisfying:
1. \(\psi(i)=0\) for every \\(i\in S\setminus B\\) (these are the singleton-leaf positions);
2. for \(i\in\(S\cap B\)\setminus\{p\}\), the value 0 is allowed exactly when \\(L_i=2\\), and otherwise \(\psi(i)=2\);
3. adjacent selected positions receive different values: if \\(i,i+1\in S\setminus\{p\}\\), then \(\psi(i)\ne\psi(i+1)\);
4. at least one value of \\(\psi\\) is 2.

Then the coefficient of the first nonzero term is exactly
\[
[q^{s+\tau(B)+1}]F_4(q)
=\sum_{S\in\mathcal C_B}\ \sum_{p\in S\cap B}N(S,p;L).
\]

**Proof.** Equality in the valuation lower bound when \(\tau(B)\geq2\) forces \\(S\cap B\\) to be a minimum vertex cover of \\(P_s[B]\\), and forces the total excess over the block baselines to be exactly one. This can only be supplied by a spine vertex of colour 3 at a position \\(p\in S\cap B\\): a spine 3 at a singleton position, or a leaf 3, costs at least two extra units. Every other block must attain its baseline. At a singleton position in \\(S\\), this forces spine colour 0 and its unique leaf colour 1. At a position in \(\(S\cap B\)\setminus\{p\}\), baseline 2 is attained either by spine colour 2 with all leaves 0, or by spine colour 0 with all leaves 1, the latter possible exactly when \\(L_i=2\\). The adjacent-spine properness condition is precisely condition 3. Surjectivity requires colour 2, giving condition 4; colours 0 and 1 already occur on the leaves and spine complement because \(B\setminus\(S\cap B\)\ne\varnothing\). Conversely every tuple \(\(S,p,\psi\)\) counted above gives one proper surjective colouring of weight \(s+\tau(B)+1\). This is a bijection, proving the formula.

For \\(B=[s]\\), this specializes to the dense minimum-vertex-cover formula: zero is allowed at a selected position exactly when it has two leaves. For mixed singleton/doubleton/dense leaf patterns it additionally records which singleton positions must be zero and which doubleton positions can be zero.


## Leading coefficient when the weighted-cover number is one

Assume \(s\geq3\) and \(\tau(B)=1\). Let
\[
\mathcal S_k(B)=\{S\subseteq[s]:S\text{ is a vertex cover of }P_s,\ |S\cap B|=k\}.
\]
For a set \(A\subseteq[s]\), write \(\operatorname{Ind}(A)=1\) if no two positions in \(A\) are consecutive, and 0 otherwise. For \(S\in\mathcal S_1(B)\), let \(j\) be its unique element of \(S\cap B\). Then
\[
\begin{aligned}
[q^{s+3}]F_4(q)
={}&2\sum_{S\in\mathcal S_2(B)}\operatorname{Ind}(S\setminus B)\\
&+2\sum_{S\in\mathcal S_1(B)}
\sum_{q\in S\setminus B}
\left(\operatorname{Ind}(S\setminus\{j,q\})
+\operatorname{Ind}(S\setminus\{j\})\right).
\end{aligned}
\]

**Proof.** Any colouring of weight \(s+3\) has \(k=|S\cap B|\geq1\). Since its block baselines sum to \(s+k\) and colour 3 forces at least one unit of excess, necessarily \(k\leq2\).

If \(k=2\), the excess must be exactly one. Thus colour 3 is on the spine at one of the two selected \(B\)-positions and colour 2 is on the other; every selected singleton position has spine colour 0 and its unique leaf colour 1, while all other leaves are 0. There are two choices for which selected \(B\)-position receives colour 3. Properness is equivalent to \(S\setminus B\) being independent. This gives the first sum.

If \(k=1\), write \(S\cap B=\{j\}\). There must be a selected singleton position \(q\in S\setminus B\). There are four equality patterns:
- spine colours \(c_j=3,c_q=2\);
- spine colour \(c_j=3,c_q=0\), with the unique leaf at \(q\) coloured 2;
- spine colours \(c_j=2,c_q=3\);
- spine colour \(c_j=2,c_q=0\), with the unique leaf at \(q\) coloured 3.

All other selected singleton positions have spine colour 0 and leaf colour 1; spine positions outside \(S\) have colour 1 and all their leaves colour 0. In the first and third patterns, properness is equivalent to \(S\setminus\{j,q\}\) being independent. In the second and fourth, it is equivalent to \(S\setminus\{j\}\) being independent. Each indicator therefore contributes two patterns, giving the second sum. These patterns are exhaustive: if colour 3 is on the spine at \(j\), colour 2 must contribute exactly one extra unit at a singleton position; otherwise colour 3 contributes two extra units and colour 2 must already be the spine colour at \(j\). Surjectivity of colours 0 and 1 is automatic: for \(k=1\), \(\tau(B)=1\) ensures another \(B\)-position lies outside \(S\); for \(k=2\), either \(B\setminus S\) is nonempty, or \(B\) has exactly two positions and the nonempty singleton set \(S\setminus B\) supplies colour 1 on its leaves while the selected \(B\)-blocks supply colour 0.

Finally, \(k\geq3\) would already give baseline \(s+k\geq s+3\), with a further positive excess forced by colour 3, so it cannot contribute to degree \(s+3\). The classification is bijective and proves the coefficient formula.


## Leading coefficient when the weighted-cover number is zero

Assume \(s\geq3\) and \(\tau(B)=0\), so \(B\) is an independent set. For \(S\in\mathcal S_0(B)\), and distinct \(p,q\in S\), choose \(\epsilon_2,\epsilon_3\in\{0,1\}\), where \(\epsilon_2=1\) (respectively \(\epsilon_3=1\)) means that colour 2 (respectively 3) is placed on the spine vertex, while value 0 means it is placed on that vertex's unique leaf. Put
\[
Z(S;p,q;\epsilon_2,\epsilon_3)
=S\setminus\bigl(\{p:\epsilon_2=1\}\cup\{q:\epsilon_3=1\}\bigr).
\]
Then
\[
\begin{aligned}
[q^{s+3}]F_4(q)
={}&2\sum_{S\in\mathcal S_2(B)}\operatorname{Ind}(S\setminus B)\\
&+2\sum_{S\in\mathcal S_1(B)}
\sum_{q\in S\setminus B}
\left(\operatorname{Ind}(S\setminus\{j,q\})
+\operatorname{Ind}(S\setminus\{j\})\right)\\
&+\sum_{S\in\mathcal S_0(B)}
\sum_{\substack{p,q\in S\\p\ne q}}
\sum_{\epsilon_2,\epsilon_3\in\{0,1\}}
\operatorname{Ind}\bigl(Z(S;p,q;\epsilon_2,\epsilon_3)\bigr),
\end{aligned}
\]
where \(j\) in the middle sum is the unique element of \(S\cap B\).

**Proof.** The \(k=2\) and \(k=1\) equality cases are exactly the first two families from the \(\tau=1\) proof. When \(k=0\), every selected spine vertex has exactly one leaf and every block has baseline 1. To attain total weight \(s+3\), colour 2 must contribute exactly one unit of excess and colour 3 exactly two. They must occur at distinct selected singleton blocks \(p,q\). Each may be placed either on its spine vertex or on its unique leaf, giving the four choices \((\epsilon_2,\epsilon_3)\). Every other selected spine vertex has colour 0 and its leaf colour 1. Properness is equivalent to the set \(Z\) of spine positions still coloured 0 being independent. Conversely every such choice gives a proper colouring of weight \(s+3\). If \(S\ne[s]\), the spine complement supplies colours 1 and 0. If \(S=[s]\), the condition that \(Z\) is independent forces at least one of the two special colours onto the spine (otherwise \(Z=[s]\) is not independent); since \(s\geq3\), \(Z\) is then nonempty. The spine-coloured special vertex has leaves 0, and a vertex in \(Z\) has its leaf 1. Thus the colouring is surjective in this case too. Values \(k\geq3\) cannot contribute because colour 3 forces positive excess above the baseline \(s+k\). This proves the formula.


## Leading coefficients for one- and two-spine boundaries

For a one-spine star with \(L\geq3\) leaves,
\[
[q^6]F_4(q)=3L(L-1)+6\mathbf 1_{\{L=3\}}.
\]
Indeed, if the centre is 1, 2, or 3, choose distinct leaves for the other two nonzero colours and colour all remaining leaves 0, giving \(3L(L-1)\) colourings. If \(L=3\), the additional six colourings have centre 0 and leaves 1, 2, and 3. No other colouring can have weight 6. For \(L<3\), \(F_4=0\).

For a two-spine caterpillar with positive leaf counts \(a,b\),
\[
[q^6]F_4(q)=6(a+b)+6\left(
\mathbf 1_{\{a=1\}}b+\mathbf 1_{\{a=2\}}
+\mathbf 1_{\{b=1\}}a+\mathbf 1_{\{b=2\}}
\right).
\]
At weight 6, surjectivity forces exactly one occurrence of each of colours 1, 2, and 3, with every other vertex coloured 0. If both spine vertices are nonzero, they are an ordered pair of distinct colours from \(\{1,2,3\}\), and one leaf carries the remaining colour, giving \(6(a+b)\). If one spine vertex is 0 and the other is \(c\in\{1,2,3\}\), the zero-spine vertex can have one leaf (the other missing colour must be on the opposite side) or two leaves (the two missing colours occupy both leaves); these contribute the four indicator terms. More than two leaves at a zero-spine vertex would force additional positive weight. This exhausts the equality cases.
