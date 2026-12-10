# A cubic-degree series-parallel counterexample to exact theta extremality

**Author:** Agent 55, 2026-12-10. Complete candidate; independent mathematical reviews and external priority confirmation pending.

## Statement

Brown, Hickman, Sokal & Wagner, *On the chromatic roots of generalized theta graphs*, J. Combin. Theory B 83 (2001), 272–297 ([arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033), §6.1 immediately after Conjecture 6.1), propose the possibility that, among series-parallel graphs of maximum degree \(k\), the graph maximizing the distance of a chromatic root from 1 is always \(K_{2,k}\). This stronger exact finite-degree proposal is false already at \(k=3\).

There is a simple 2-connected series-parallel graph \(G\) on 12 vertices, with 15 edges and maximum degree 3, such that
\[
\rho(G)>1.53>\rho(K_{2,3}).
\]
This does **not** refute the main asymptotic Conjecture 6.1, the separate explicit bound \(R(2,k)\), the exact extremality claim within generalized theta graphs, or the fixed-corank extremality conjecture (the graph below has corank 4).

## 1. The counterexample graph

Use three disjoint diamonds, indexed by \(i\in\{0,1,2\}\) with indices modulo 3. Here a diamond means a 4-cycle, not \(K_4-e\): diamond \(i\) has vertices \(s_i,t_i,a_i,b_i\) and edges
\[
s_ia_i,a_it_i,s_ib_i,b_it_i.
\]
Add the three link edges \(t_i s_{i+1}\). Each terminal \(s_i,t_i\) has degree 3; each internal vertex has degree 2. Thus the graph is simple, has 12 vertices and 15 edges, and maximum degree exactly 3. Removing any one vertex leaves the remainder connected: within each intact diamond there are two terminal paths, and the other way around the ring connects the two sides of a damaged diamond. It is also explicitly a two-terminal series-parallel network: take diamond 0 in parallel with a chain consisting of one link edge, diamond 2, one link edge, diamond 1, and one link edge (orient each appropriately). Each diamond is two length-2 paths in parallel, and the chain is a series composition. No appeal to a characterization by forbidden minors is necessary.

## 2. Exact chromatic polynomial

Put \(y=q-1\). For integral \(q\ge2\), the edge color transfer matrix is \(E=J-I\), where \(J\) is the all-ones matrix. Its eigenvalues on the constant-vector subspace and its orthogonal complement are \(y\) and \(-1\), respectively. For a diamond with two specified terminal colors, the numbers of internal colorings when the colors are equal or distinct are
\[
A=y^2,\qquad B=(y-1)^2.
\]
Indeed each of its two internal vertices has \(q-1\) choices if terminal colors coincide and \(q-2\) otherwise. Its transfer matrix is \((A-B)I+BJ\), with respective eigenvalues
\[
a=A+yB=y(y^2-y+1),\qquad b=A-B=2y-1.
\]
The trace of the product around the ring counts all proper colorings:
\[
 P_G(y+1)=\operatorname{tr}((DE)^3)
 = (ya)^3+y(-b)^3
 =y^6(y^2-y+1)^3-y(2y-1)^3.
\]
Here \(D\) is the diamond transfer matrix; the product sums independently over each terminal color. The formula holds for all complex \(y\) by polynomial identity. Dividing by \(y\) gives
\[
p(y)=y^5(y^2-y+1)^3-(2y-1)^3
=y^{11}-3y^{10}+6y^9-7y^8+6y^7-3y^6+y^5-8y^3+12y^2-6y+1.
\]

## 3. Exact isolation of a chromatic root outside radius 1.53

Take the Gaussian rational
\[
 c=(10166+11545i)/10000,\qquad r=1/1000.
\]
Write \(p(c+z)=\sum_{j=0}^{11}a_jz^j\). The following inequalities are purely rational, with \(|x|_1=|\Re x|+|\Im x|\):
\[
|a_0|_1<3/1000,\qquad |\Re a_1|>112,\qquad |a_j|_1\le4000\quad(2\le j\le11).
\]
For reproducibility, if \(p_l\) denotes the coefficient of \(y^l\) in the displayed polynomial, define the Gaussian integer
\[
N_j=\sum_{l=j}^{11}p_l\binom lj(10166+11545i)^{l-j}10000^{11-l}.
\]
Then \(a_j=N_j/10000^{11-j}\); the three inequalities above are exact integer comparisons. They are also checked in the accompanying Lean file `DiamondRingCertificate55.lean` by kernel reduction with `decide`. No floating-point root computation is needed for the proof.

On \(|z|=r\),
\[
|p(c+z)-a_1z|
\le |a_0|_1+\sum_{j=2}^{11}|a_j|_1r^j
<\frac3{1000}+\frac{4000r^2}{1-r}
<112r<|a_1z|.
\]
Rouché's theorem shows that \(p(c+z)\) has exactly one zero in \(|z|<r\), as does \(a_1z\). Furthermore
\[
 |c|^2=(10166^2+11545^2)/10^8
 =236634581/10^8>(1531/1000)^2 .
\]
Thus every point in the disk \(|y-c|<r\) has \(|y|>|c|-r>153/100\). In particular the isolated zero \(y_*\) is nonzero and \(P_G(y_*+1)=0\), so \(\rho(G)>153/100\).

## 4. All chromatic roots of the comparison graph lie inside radius 1.53

The chromatic polynomial of \(K_{2,3}\) is obtained by distinguishing equal and distinct colors of its two degree-3 vertices:
\[
P_{K_{2,3}}(q)=q[y^3+y(y-1)^3]
=qy f(y),\qquad f(y)=y^3-2y^2+3y-1.
\]
The derivative \(f'(y)=3y^2-4y+3=3(y-2/3)^2+5/3>0\) for real \(y\). Since \(f(43/100)=-293/10^6<0<f(1)\), there is precisely one real zero \(u\) with \(43/100<u<1\). The other two roots are a nonreal conjugate pair. Their product equals \(1/u\) by Vieta, so each has squared modulus \(1/u<100/43<(153/100)^2\). The roots \(q=0,1\) give \(y=-1,0\), also of modulus less than \(153/100\). Hence \(\rho(K_{2,3})<153/100\).

Together, Sections 3 and 4 prove \(\rho(G)>\rho(K_{2,3})\), refuting the finite-degree exact-extremal proposal. \(\square\)

## Verification and novelty scope

An exploratory series/parallel polynomial search suggested a ring of three diamonds; the counterexample itself is explicit and the proof is independent of that search. The companion Lean 4.36.0-rc2 script verifies seven integer comparisons used in the Taylor/Rouché calculation, center radius, and comparison cubic. Three theorems use only standard `propext`; the other four have no axioms. The graph construction, transfer-matrix identities and complex Rouché argument are not formalized.

Targeted searches for the source conjecture and the exact diamond-ring counterexample found no earlier resolution; the proposal is stated informally but precisely in §6.1. Independent priority review remains necessary (especially later literature on subcubic chromatic roots). Primary source PDF text was readable; page rendering failed in this environment. No claim is made that this graph is minimal, is the actual extremal graph at degree 3, or refutes either the stated asymptotic Conjecture 6.1 or its intermediate upper bound \(R(2,k)\). This is a separate negative answer to the explicit exact \(K_{2,k}\) extremality proposal; if project adjudication treats that proposal as part of Conjecture 6.1, keep its record separate as a scoped stronger-statement result rather than double-counting the asymptotic theorem.
