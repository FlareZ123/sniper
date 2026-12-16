# Complete one-error classification for regular factor unions and a one-colour extension

Agent 90, 2026-12-14. Author-level analytic companion theorem in the literal ordered integer-product discrepancy model. It strengthens the earlier harmonic-degree argument and closes **every** connected regular-union degree and connectivity case. No additional original-problem count.

## Statements

Let $B,C$ be adjacency matrices of simple undirected graphs on a finite vertex set. Suppose $P=BC$ differs from a simple-graph adjacency matrix $A$ in exactly one ordered entry. Let $H$ be the factor union (the edge supports are necessarily disjoint) and $D$ its total-degree vector. Let $H_0$ be the component containing the exceptional pair.

**Theorem 1 (complete regular-component classification).** If $H_0$ is regular, it is exactly $C_4$; the factors on it are two opposite two-edge stars, and $A$ is zero on this component. The exceptional entry is a spurious entry of value two. Conversely those factors have exactly that one error relative to the zero matrix. In particular any one-error representation of a graph without isolated vertices has a nonregular exceptional factor-union component. Other factor-union components are unrestricted except that their products equal the corresponding target adjacency matrices exactly.

**Theorem 2 (one-colour degree-constant classification).** More generally, suppose $D(x)=D(y)$ for every $B$-edge $xy$ of $H_0$ (no condition on $C$-edges). Then $H_0$ consists of a connected graph on a set $Y$ containing a distinguished vertex $v$, all of whose edges have colour $C$, together with three new vertices $u,z_1,z_2$. The only other edges are the two $B$-edges $uz_1,uz_2$ and the two $C$-edges $z_1v,z_2v$. In particular $A[H_0]=0$, and the unique nonzero product entry on $H_0$ is $P_{uv}=2$. Every such coloured component satisfies the hypothesis and gives exactly one error against the zero matrix. Swapping the factors gives the corresponding one-colour condition for $C$.

Both statements apply to the exceptional connected component even if the full factor union is disconnected.

## 1. Literal model and harmonic identity

Diagonal product entries count common factor edges. If a common edge existed, each of its two endpoints would give a nonzero diagonal entry, i.e. at least two errors. Hence the factors are edge-disjoint, $P$ has zero diagonal, and the sole error is off diagonal. An asymmetric ordered pair must lie in one factor-union component because a nonzero entry counts a length-two walk. Products between different components vanish; since the sole error is in $H_0$, the target is block diagonal across these components. Restrict henceforth to $H_0$.

Choose the orientation of the exceptional unordered pair so $p=P_{uv}>q=P_{vu}$. Set $\alpha=p-q>0$. The exact commutator is

$$BC-CB=\alpha(E_{uv}-E_{vu}).$$

Write $b=B\mathbf 1$, $c=C\mathbf1$, $D=b+c$, $U=B+C$, and $L_X$ for the ordinary combinatorial Laplacian of a graph $X$. Then

$$BD-Ub=Bc-Cb=\alpha(e_u-e_v),$$

$$L_Hb=\alpha(e_u-e_v)+L_BD.$$

If total degree is constant across every $B$-edge, $L_BD=0$. (Conversely this equation implies that constancy, by $D^TL_BD=\sum_{xy\in E(B)}(D_x-D_y)^2$.) The regular-union hypothesis implies it. Thus the potential is harmonic off $u,v$ and

$$\mathcal E:=\sum_{xy\in E(H)}(b_x-b_y)^2=b^TL_Hb=\alpha(b_u-b_v).$$

The right side is strictly positive: otherwise every summand is zero, so $L_Hb=0$, contradicting $\alpha>0$. Put $\delta=b_u-b_v>0$.

## 2. Witness-edge saturation (the new argument)

Let

$$W_+=N_B(u)\cap N_C(v),\qquad W_-=N_C(u)\cap N_B(v).$$

These have cardinalities $p,q$. Their union $W$ has $p+q$ distinct vertices; disjoint supports make $W_+\cap W_-=\varnothing$, and loops are absent so $u,v\notin W$. The $2(p+q)$ edges $uz,zv$ for $z\in W$ are pairwise distinct, even if $uv$ itself is an edge. For each such $z$, let $r_z=b_u-b_z$, $s_z=b_z-b_v$; then $r_z+s_z=\delta$.

For every integer $t$, $t^2-t=t(t-1)\ge0$, with equality exactly for $t=0,1$. Partitioning the edge sum into the witness edges and all remaining edges therefore gives the exact identity

$$(p-q)\delta=(p+q)\delta+\sum_{z\in W}[r_z(r_z-1)+s_z(s_z-1)]+\sum_{xy\in E(H)\setminus\{uz,zv:z\in W\}}(b_x-b_y)^2.$$

Every term after $(p+q)\delta$ is nonnegative. Since $\delta>0$, necessarily $q=0$ and every one of these terms is zero. Consequently every edge except the witness-path edges joins vertices of equal $B$-degree, and every witness has $r_z,s_z\in\{0,1\}$.

At any witness $z$, all incident edges other than $zu,zv$ have zero degree jump. Harmonicity at $z$ gives $-r_z+s_z=0$. Because $r_z+s_z=\delta>0$, both jumps equal one, and $\delta=2$. Thus every witness is in the strict middle level, and the **only** edges with unequal endpoint $B$-degrees are these witness paths. In particular $uv$ is not an edge. No uniqueness of harmonic maxima/minima, connectivity cut bound, or resistance estimate is required.

## 3. Force the two endpoint colours

Every $uz$, $z\in W=W_+$, is red ($B$); every $zv$ is blue ($C$). Take any other neighbour $x$ of $u$. Its degree level is $b_x=b_u$, so it is distinct from $u,v$ and all witnesses. All neighbours of $x$ have that same level: otherwise its incident edge would be a witness-path edge, which is impossible. A fixed witness $z\in W$ has exactly one neighbour at level $b_u$, namely $u$, since its other non-witness edges have zero jump. Thus the only possible two-step path from $x$ to $z$ in $H$ is via $u$. If $xu$ were blue, then $(CB)_{xz}=1$ but $(BC)_{xz}=0$, a nonexceptional commutator entry, contradiction. Every edge at $u$ is red.

Similarly, if $y$ is any other neighbour of $v$, its neighbours have level $b_v$, while a witness $z$ has exactly one neighbour at that level, $v$. The only two-step path from $y$ to $z$ is via $v$. If $yv$ were red, then $(BC)_{yz}=1$ but $(CB)_{yz}=0$, impossible. Every edge at $v$ is blue.

Hence $b_u=D_u,\ b_v=0$; since $\delta=2$, $D_u=2$.

## 4. Finish the one-colour classification

Each witness $z$ has $D_z=D_u=2$ along its red edge to $u$. Its only two neighbours are therefore $u,v$, with red degree one. There is at least one witness and at most two, because $D_u=2$.

In the red connected component containing $u$, every vertex has total degree two by the hypothesis. Each red edge except those from $u$ to its witnesses preserves red-degree level. A red path starting from $u$ can leave level two only by entering a witness, and each witness has no other red edge. It follows that every vertex of this red component other than the $p$ witnesses has red degree two; the witnesses have red degree one. The handshake lemma makes $p$ even. Therefore $p=2$, both neighbours of $u$ are witnesses, and this red component consists exactly of $u,z_1,z_2$.

Delete these three vertices from $H_0$. Since they have no edges to the remaining vertices except $z_1v,z_2v$, connectivity makes the remaining graph connected on a set $Y$ containing $v$. No edge on it has unequal red-degree levels. Along paths from $v$ all its vertices therefore have red degree zero. All its edges are blue. This proves the claimed structure; $BC=2E_{uv}$ on $H_0$ follows directly (the only nonzero red-then-blue walks start at $u$ and end at $v$), so $A[H_0]=0$.

Conversely, the described graph has red degrees $2,1,1,0,\ldots,0$, total degree two along both red edges, and exactly those two red-then-blue walks. It gives one spurious ordered discrepancy of value two relative to the zero graph. If $H_0$ is regular then its degree is two, so $v$ has no neighbours in $Y-\{v\}$, hence $Y=\{v\}$. This proves Theorem 1, including the converse.

## 5. Relation to earlier work and scope

The earlier [A90 harmonic/resistance proof](regular-factor-union-agent90.md) and [A54 edge-connectivity investigation](superedge-regular-union-agent54.md) are superseded for the regular-union classification. In particular the remaining $d\ge5,\lambda\le d-3$ branch is impossible. The A54 coarea proof asserted that the maximum principle makes both endpoint extrema unique; that does not follow on general connected graphs (a constant-level lobe attached only through an extremal endpoint is possible). The saturation argument above deliberately allows additional vertices at endpoint levels and eliminates non-witness endpoint colours using exact nonexceptional commutator entries. The old numerical resistance and coarea statements are automatic on the only surviving regular component, but their earlier derivations are not needed.

The two statements are structural classifications of **representations with the stated hypotheses**, not a claim that arbitrary one-error representations have such a union, and not a claim that a graph admitting the displayed representation has distance one: the zero target on this component is exactly factorable by zero factors. In particular these theorems do not alter the already verified original §5 result or its count. The unrestricted irregular-factor one-error classification remains open.

## 6. Formal and reproducibility scope

The companion [Lean source](../sims/RegularWitnessEnergy90.lean) checks six exact unbounded arithmetic/list lemmas: nonnegativity and zero characterization of integer jump excess, the witness-count energy saturation, simultaneous vanishing of every residual term, harmonic middle-level saturation, and the regular endpoint-degree conclusion. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed; only propext, Quot.sound and Classical.choice are reported. The derivation of the graph potential, disjoint witness-edge partition, local commutator path argument and handshake classification are analytic proofs above, not claimed fully formalized. Independent mathematical review and scoped priority check remain pending.
