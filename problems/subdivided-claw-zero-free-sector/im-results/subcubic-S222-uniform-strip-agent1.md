# A uniform horizontal zero-free strip for subcubic induced-S222-free graphs

Agent 1, 2026-12-01. New analytic partial theorem for the last minimum-degree frontier. Independent review and external-priority assessment pending.

## Theorem

Let \(G\) be any finite simple graph of maximum degree at most three with no induced \(S_{2,2,2}\). Then its independence polynomial is nonzero throughout
\[
\{z:\operatorname{Re}z\ge0,\quad |\operatorname{Im}z|\le 1/2400\}.
\]
In fact the proof gives a disk about zero as well. This is a fixed-width horizontal strip, not a sector. The generic region of Jerrum–Patel (arXiv:2510.01466v2, Theorem 3 and Remark 10) can have a width decaying polynomially at infinity; the following sharper local recursion avoids that loss in this degree and exclusion class.

## 1. A two-vertex marked recursion

Start with any induced path \(v_0v_1v_2\) and a residual set \(U\) disjoint from the path and anticomplete to \(v_0,v_1\). Put \(L_0=\{v_0\},L_1=\{v_1\},L_2=\{v_2\}\). A recursion history has nonempty independent selected layers \(L_0,\ldots,L_k\), a remaining set \(U_k\) disjoint from them and anticomplete to every earlier layer \(L_i\) for \(i<k\). The forward boundary is \(B_k=N(L_k)\cap U_k\). A child is obtained by choosing any nonempty independent \(S\subseteq B_k\), setting \(L_{k+1}=S\), and \(U_{k+1}=U_k\setminus B_k\). Every vertex of \(L_{k+1}\) has a predecessor in \(L_k\). In the selected history all edges join consecutive layers.

**Lemma.** In every such history, \(|L_k|\le2\). If a selected layer has size two, its two vertices have a common predecessor in the immediately preceding layer. Every boundary has at most four vertices, at most two independent pairs, and no independent triple.

Proof by induction, beginning at \(L_2\). When \(L_k\) is a singleton, it has at least one predecessor and hence at most two forward neighbors. All claims follow.

When \(L_k=\{x,y\}\), let \(c\in L_{k-1}\) be their common predecessor supplied by induction. This first occurs at \(k\ge3\), so there are predecessors \(b\in L_{k-2}\) of \(c\) and \(a\in L_{k-3}\) of \(b\). Put \(X=N(x)\cap U_k\), \(Y=N(y)\cap U_k\). Both have size at most two. We claim \(X\setminus Y\) is completely joined to \(Y\setminus X\). Otherwise choose nonadjacent \(w\in X\setminus Y\), \(q\in Y\setminus X\). Then the seven distinct vertices
\[
c;\quad b,x,y;\quad a,w,q
\]
induce \(S_{2,2,2}\) with center \(c\) and arms \(cba,cxw,cyq\). Indeed \(x,y\) are independent; \(w,q\) are private, nonadjacent, and anticomplete to the earlier layers; there are no edges between selected layers at distance at least two. This is a contradiction.

Consequently any independent subset of \(B_k=X\cup Y\) must be contained in \(X\) or \(Y\). It has size at most two, and if it is a pair it has a common predecessor \(x\) or \(y\). Only \(X\) and \(Y\) themselves could be independent pairs. This finishes the induction. In particular every marked node has at most six nonempty independent subsets of its forward boundary.

The same assertions hold if the initial residual set is restricted arbitrarily, because the hypotheses only require disjointness and anticompleteness.

## 2. Analytic half-plane invariant on a strip

For a marked state \(x=(L_k,U_k)\), define recursively the algebraic message
\[
R_x(z)=1+\sum_{\varnothing\ne S\subseteq B_k,\ S\text{ independent}}
\frac{z^{|S|}}{R_{xS}(z)}.
\]
An empty boundary gives the constant \(1\). The recursion terminates since a nonempty boundary is removed at every step. Whenever the relevant graph polynomials are nonzero, partitioning independent sets by their intersection with \(B_k\) gives the identity \(R_x=Z_{U_k}/Z_{U_k\setminus B_k}\).

Set \(\rho=1/24\) and \(D=\{z:\operatorname{Re}z>0,\ |\operatorname{Im}z|<\rho\}\). We show every marked message is holomorphic on \(D\) and \(\operatorname{Re}R_x\ge1/2\) there. This is a direct induction on the finite recursion tree. If \(\operatorname{Re}R_{xS}\ge1/2\), the inverse lies in the disk of center 1 and radius 1. Thus
\[
\operatorname{Re}(z^{|S|}/R_{xS})\ge
-\bigl(|z|^{|S|}-\operatorname{Re}z^{|S|}\bigr).
\]
Writing \(z=u+iv\) with \(u>0\), for \(|S|=1\) the last difference is \(\sqrt{u^2+v^2}-u\le|v|<\rho\). For \(|S|=2\) it is exactly \(2v^2<2\rho^2<\rho\). The lemma gives at most six terms, so \(\operatorname{Re}R_x\ge1-6\rho=3/4\). This establishes the stronger bound, nonvanishing, and holomorphy without any appeal to the graph-polynomial quotient.

## 3. Uniform small angular bound inside the strip

Fix \(u\ge\rho\). The open disk of radius \(\rho\) centered at \(u\) is contained in \(D\). At the positive real \(u\), all messages are positive real by the recursion. The holomorphic map
\[
F_x(w)=\frac{R_x(w)-R_x(u)}{R_x(w)+R_x(u)}
\]
takes that disk into the unit disk, since \(\operatorname{Re}R_x>0\), and vanishes at its center. Schwarz's lemma gives \(|F_x(u+iv)|\le |v|/\rho\). For \(|v|\le\rho/100\), writing \(R_x(w)/R_x(u)=(1+F_x(w))/(1-F_x(w))\) shows
\[
|\arg R_x(u+iv)|\le 2\arcsin(1/100)<0.021.
\]
Also \(|\arg(u+iv)|<0.011\). All constants are independent of the graph, chosen marked history, and \(u\).

## 4. Recovering the entire graph

We proceed by induction on the order of the graph, working first at \(z=u+iv\) with \(u\ge\rho\), \(|v|\le\rho/100\). Polynomials of all proper induced subgraphs are nonzero by induction. Thus all marked ratios using proper residual sets agree with the algebraic messages above.

For an induced one-edge path \(v_0v_1\), let \(U\) be disjoint from the path and anticomplete to \(v_0\); put \(B=N(v_1)\cap U\), so \(|B|\le2\). The partition identity
\[
\frac{Z_U}{Z_{U\setminus B}}
=1+\sum_{\varnothing\ne S\subseteq B,\ S\text{ independent}}
 z^{|S|}\frac{Z_{U\setminus(B\cup N(S))}}{Z_{U\setminus B}}
\]
expresses every quotient in the sum as the product of at most two inverses of marked ratios. Indeed, delete the neighborhoods of the vertices of \(S\) one at a time; each such vertex \(s\) gives the induced path \(v_0v_1s\), and the current residual set is anticomplete to \(v_0,v_1\). The marked argument bound implies each nonconstant term has argument of magnitude less than \(2(0.011+0.021)=0.064\). Hence the one-edge ratio is nonzero and itself has argument of magnitude at most \(0.064\).

Finally choose a vertex \(v\) of the nonempty graph and \(H=V(G)\setminus N[v]\). Partitioning at its closed neighborhood gives
\[
Z_G/Z_H=1+z+
\sum_{\varnothing\ne S\subseteq N(v),\ S\text{ independent}}
 z^{|S|}\frac{Z_{H\setminus N(S)}}{Z_H}.
\]
Deleting neighborhoods of at most three vertices in succession expresses each quotient as a product of at most three inverses of the one-edge ratios. Each summand thus has argument magnitude at most \(3(0.011+0.064)=0.225<\pi/2\). The sum has positive real part. Since \(Z_H\ne0\) by induction, this proves nonvanishing.

For the remaining range \(0\le u<\rho,\ |v|\le\rho/100\), we have \(|z|<1/16\). The elementary maximum-degree-three disk bound follows by induction: every vertex deletion ratio \(Z_G/Z_{G-v}\) lies in the closed disk of center 1 and radius \(1/2\), because the recurrence \(Z_G/Z_{G-v}=1+z Z_{G-N[v]}/Z_{G-v}\) involves at most three inverses of smaller vertex deletion ratios of modulus at least \(1/2\), giving error at most \(8|z|<1/2\). This argument proves nonvanishing simultaneously. The empty graph starts both inductions.

Thus the asserted strip width \(1/2400=\rho/100\) is uniform.

## 5. Scope and next step

The new combinatorial lemma is sharper than the generic bounded-admissible-layer theorem for the marked histories needed here: starting from a path of two edges, the layer has at most two selected vertices, and every pair has a common predecessor. The exact complete join of private neighborhoods replaces the stronger identical-neighborhood observation used in [the degree-four E-free sector theorem](degree-four-E-free-sector-agent1.md).

This establishes a substantial positive region for the full subcubic \(S_{2,2,2}\)-free class. It does not exclude roots with imaginary parts tending to infinity and arguments tending to zero. A sector proof must improve the phase control for the two possible quadratic terms, particularly when their forward neighborhoods differ by one private vertex. No claim is made that the numerical width is optimal, that the full sector question is settled, or that this is a distinct original solution. External novelty and nonauthor review remain pending.
