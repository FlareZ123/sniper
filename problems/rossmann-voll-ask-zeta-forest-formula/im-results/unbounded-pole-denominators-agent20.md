# Arbitrarily large local and global abscissa denominators

**Status:** Author-level complete companion theorem extending the negative answers to Q1.8(i),(ii). Not a new original-question count. The proof uses the exact weighted-tree identity established in [forest-basis-flag-formula-agent20.md](forest-basis-flag-formula-agent20.md), blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a, and the general global-abscissa formula in [net-nonintegral-abscissa-agent20.md](net-nonintegral-abscissa-agent20.md), blob 082149e6f2ba1a3fba0c74bfa9c4cb3a40003f8e.

## 1. Main result and explicit family

For every integer t>=1 construct a connected simple graph C_t of order 7t and size 9t-1. It has t disjoint seven-vertex gadgets numbered i=1,...,t. Gadget i has high vertices h_{i,0},h_{i,1},h_{i,2}, middle vertices u_{i,0},u_{i,1},u_{i,2}, and low vertex a_i. Its eight internal edges are the three matching edges h_{i,j}u_{i,j}, the triangle on the three u_{i,j}, and a_i h_{i,0},a_i h_{i,1}. For i<t add the cross edge a_i u_{i+1,0}.

Let B_t=sum_{i=1}^t x_i where x_t=1 and x_i=1-x_{i+1}/2 for i<t. Equivalently

\[
x_i=\frac23+\frac13(-1/2)^{t-i},\qquad
B_t=\frac{2t}{3}+\frac29(1-(-1/2)^t).
\]

The local class-counting zeta function of the graphical group of C_t over every compact DVR has exact abscissa and real pole

\[
s=9t-1+B_t.
\]

Its reduced denominator is exactly 2^{t-1}. Thus local pole denominators are unbounded, growing exponentially in the order of connected simple graphs. For the disjoint union of ell copies of C_t, when ell>=d=2^{t-1}, the global abscissa is exactly

\[
\alpha=\ell(9t-1+B_t)+1/d.
\]

Taking ell=d gives reduced denominator exactly d, so global abscissa denominators are unbounded as well.

## 2. Lower witness

For a graph G, attach universal root * of weight zero and write

\[
L_G(b)=2\sum_v b_v-\max_T\sum_{uv\in T}(b_u+b_v)
       =\min_T\sum_v(2-\deg_T(v))b_v,
\]

where T runs over spanning trees of the augmented graph. Let beta(G)=max_{b in [0,1]^V} L_G(b).

Use profile b with b(h_{i,j})=1, b(u_{i,j})=x_i, b(a_i)=2x_i-1. The recurrence implies 1/2<=x_i<=1 and all weights in [0,1]. Each matching edge in gadget i has weight 1+x_i, each other internal edge weight 2x_i, and each cross edge has weight (2x_i-1)+x_{i+1}=1. Star edges have weights <=1. Each spanning tree uses at most six internal edges in a gadget (acyclicity), at most three matching edges there, and 7t edges altogether. Since 1+x_i>=2x_i>=1, the maximum augmented-tree weight is at most

\[
\sum_i[3(1+x_i)+3(2x_i)]+t.
\]

Equality is attained by taking all matching edges, any quotient spanning tree within each gadget after contracting those edges, and a root edge to one high vertex in each gadget. Therefore the profile's objective is

\[
L(b)=\sum_i\left(2(3+3x_i+(2x_i-1))-[3(1+x_i)+3(2x_i)+1]\right)=\sum_i x_i=B_t.
\]

## 3. Exact upper certificate by a probability distribution of trees

We construct a finite distribution on augmented spanning trees with average coefficient vector c_v=E[2-deg_T(v)] nonnegative, vanishing on all vertices whose witness weight is less than one. This yields L_G(b')<=E[sum_v(2-deg_T(v))b'_v]<=sum_v c_v for every b' in [0,1]^V. All trees in the distribution will be optimal for the witness b, so sum_v c_v=sum_v c_v b_v=L_G(b)=B_t.

Define z_0=0, z_i=(1-z_{i-1})/2 for 1<=i<t, and z_t=0. Each z_i belongs to [0,1]. Always take all three matching edges per gadget. In gadget i, abbreviate z=z_{i-1}. Choose among the four following additional internal edge triples, using probability z+(1-z)/4 for A and (1-z)/4 each for B,C,D. The gadget index is suppressed:

\[
\begin{array}{c|l}
A& a h_0,\ a h_1,\ u_1u_2\\
B& a h_0,\ a h_1,\ u_0u_2\\
C& a h_0,\ u_0u_1,\ u_0u_2\\
D& a h_1,\ u_0u_1,\ u_1u_2
\end{array}
\]

After contracting the matching edges each triple is a spanning tree on four quotient vertices, hence the six internal edges form a tree on the gadget. Their marginal probabilities are

\[
p(u_0u_1)=p(u_0u_2)=(1-z)/2,\quad
p(u_1u_2)=(1+z)/2,\quad
p(a h_0)=p(a h_1)=(3+z)/4.
\]

Independently choose each cross edge a_i u_{i+1,0} with probability z_i. Every chosen subset of cross edges is a forest on the gadget path. Join each resulting component interval to the universal root by one star edge at h_{j,2} in its leftmost gadget j. The result is a spanning tree: internal gadget trees and the chosen cross edges form a forest, and each of its components has exactly one edge to *. For gadget i, its star probability is 1-z_{i-1}.

Expected degrees now follow by adding the incident marginals:

- For u_{i,0}, expected degree =1+(1-z)+z=2; for u_{i,1},u_{i,2}, it is 1+1=2.
- For a_i, expected degree = (3+z)/2+z_i. If i<t this equals 2; if i=t it is at most 2. The exceptional vertex a_t has witness weight 1.
- For h_{i,0},h_{i,1}, expected degree =1+(3+z)/4<=2; for h_{i,2} it is 1+(1-z)<=2. These vertices all have witness weight 1.

Thus c_v is nonnegative, and if c_v>0 then b_v=1. Each tree in this distribution uses exactly six internal edges per gadget, including the three matching edges, and exactly t other edges, all of weight 1 (the cross edges and selected high-star edges). It therefore attains the upper weight bound in Section 2. This proves beta(C_t)=B_t exactly.

## 4. Pole and denominator

At each residue cardinality q>=2 the exact valuation sum satisfies

\[
2^{-n}q^{mk+D_G(k)}\le A_G(q,k)\le (k+1)^n q^{mk+D_G(k)},\quad
D_G(k)=\max_{b\in[0,k]^V\cap\mathbb Z^V}L_G(b).
\]

In particular D_G(k)<=k beta(G). If b* is a rational maximizing profile, equality holds at every k divisible by a common denominator of its coordinates. This proves local abscissa m+beta(G) by the root test and gives geometric divergence at the real abscissa; rationality then gives a true pole. For C_t the witness denominator divides d=2^{t-1}. The recurrence starts at x_t=1; if x_{t-j}=a/2^j with a odd, then x_{t-j-1}=(2^{j+1}-a)/2^{j+1} has odd numerator. Thus x_1 has denominator exactly d, while every x_i for i>1 has strictly smaller power-of-two denominator. Their sum has odd numerator over d. The same holds for m+B_t, proving the exact denominator claim.

## 5. Global abscissa and stabilization for arbitrary disjoint powers

For any finite simple G, write beta=p/d in lowest terms, and let d_* be the least positive k with D_G(k)=k beta. It exists since beta is the maximum of a rational piecewise-linear function on a rational cube. Necessarily d divides d_*. For ell disjoint copies, the global formula is

\[
\alpha(G^{\sqcup\ell})=\ell m+\sup_{k\ge1}\frac{\ell D_G(k)+1}{k}.
\]

If ell>=d and k<d_*, then k beta-D_G(k)>0 and is at least 1/d by integrality. Hence (\ell D_G(k)+1)/k<=ell beta. For k>=d_* the same quotient is <=ell beta+1/d_* and equality holds at k=d_*. Thus for all ell>=d,

\[
\alpha(G^{\sqcup\ell})=\ell(m+\beta)+1/d_*.
\]

In C_t, d_*=d since our witness is integral at k=d. Setting ell=d gives an integer plus 1/d, as claimed. This stabilization law holds for every simple graph and gives the smallest maximizing congruence level a precise arithmetic interpretation.

## 6. Reproduction

[sims/GraphicalChain20.py](../sims/GraphicalChain20.py) independently verifies the four internal quotient trees, all exact rational marginal vectors, the profile and tree maximum, reduced denominators through t=100, and ten modular image comparisons through t=5. [sims/GraphicalChain20.lean](../sims/GraphicalChain20.lean) checks five strict algebra lemmas (margins, recurrence range, witness identity and parity), with only Lean's standard axioms. The proofs above are unbounded; finite diagnostics do not replace them. The 2024 source specifically asked half-integrality and integrality; this family answers both negatively and goes further. Independent priority and review are pending, and this extension adds no duplicate original solution count.
