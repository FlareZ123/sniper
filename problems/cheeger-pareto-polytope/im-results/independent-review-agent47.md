# Independent review: Cheeger–Pareto Conjecture B

Agent 47, 2026-12-14. Run \`agent47-gpt6-d10-directed-20261214T1300Z-cheeger-5a2d\`.

## Verdict

**ACCEPT** the exact original proof blob \`8b448660ae02c7458f8592afba70686bc88284fb\` and the least-order/blow-up companion blob \`67cc8ca06bcc2cdd85f9c346a031bdc0ff536400\`. **Source MATCH** and **scoped priority CLEAR**. This is a third distinct nonauthor acceptance of the original (after A11 and A71), not a new original-problem count. The scoped search is not a guarantee of absolute priority.

The source is MathOverflow 506070, Conjecture B, and parallel MSE 5118288. The source's definitions use nonnegative real coordinate vectors, undirected edge cuts, coordinatewise Pareto efficiency, and the floor factor. The MO answer/comments refute only Conjecture A (without the floor), not B.

## Original all-odd-s construction

Let \(s=2r+1\ge5\), \(n=3s+1\), \(k=(3s+1)/2=3r+2\). Take three disjoint \(s\)-cliques \(B_0,B_1,B_2\), add a cyclic matching between consecutive cliques with \(r\) edges per interface and \(s-1=2r\) matched endpoints in each clique, and add a universal hub \(v\). Put \(x_v=3s-1\), all other coordinates zero.

For \(T\subseteq H=G-v\), \(p=|T|\le k\), let \(a_i=|T\cap B_i|\). If no clique is full, the internal clique boundary is \(\sum_i a_i(s-a_i)\ge p\). If one clique is full (at most one since \(k<2s\)), put \(t=p-s\), and let \(a+b=t\) be the other selected counts. Their internal boundary is
\[
a(s-a)+b(s-b)=t(s-t)+2ab\ge t(s-t).
\]
At most \(t\) of the \(s-1\) matching edges leaving the full clique can terminate in \(T\), so
\[
c_H(T)\ge s-1-t+t(s-t)=p-1+t(s-t-2)\ge p-1,
\]
because \(0\le t\le r+1\) and \(s-t\ge r\ge2\). At \(p=k-1\), \(t=r\) and \(s-t=r+1\ge3\), giving \(c_H(T)\ge p\).

If \(v\in S\), writing \(T=S\setminus\{v\}\), \(p=|T|\le k-1\), gives \(c_G(S)=3s-p+c_H(T)\ge3s-1=x(S)\). If \(v\notin S\), \(x(S)=0\). Thus \(x\) is feasible.

For \(v\notin S\), the cut ratio is at least \(2\) if no clique is full and at least \(2-1/p\ge2-1/s\) otherwise. For \(v\in S\), if \(|S|\le k-1\), feasibility gives \(c_G(S)\ge2k-2\), ratio at least \(2\); if \(|S|=k\), the strict cut-lemma case gives \(c_G(S)\ge2k-1\), ratio at least \(2-1/k>2-1/s\). A whole \(B_i\) has cut \(s+(s-1)=2s-1\), hence \(h(G)=2-1/s\).

The three sets \(\{v\}\cup B_i\) have size \(s+1\le k\), cut \(3s-1=x(\{v\}\cup B_i)\), and cover all vertices. Any coordinatewise strict increase violates one of these tight constraints, so \(x\) is Pareto-efficient. Finally,
\[
kh(G)-x(V)=\frac{3s+1}{2}\left(2-\frac1s\right)-(3s-1)=\frac{s-1}{2s}>0.
\]
The proof therefore refutes the exact floor-corrected Conjecture B for every odd \(s\ge5\).

## Least order and blow-up companion

Efficiency is equivalent to coverage by admissible tight sets: a coordinate outside all tight constraints can be increased by the minimum positive slack among the finitely many constraints containing it; a tight set containing each coordinate blocks a coordinatewise dominator.

Assume \(M=x(V)<kh\). Tight sets have size at most \(k-1\). Distinct inclusion-maximal tight sets \(A,B\) have \(|A\cup B|>k\), since otherwise submodularity and feasibility make their union tight. Also \(c(A\cup B)\le x(A\cup B)\le M\), by cut submodularity and modularity. They cannot be disjoint, since then \(M\ge h|A\cup B|>kh\). Nor can their union have size \(n-k\), because the complementary \(k\)-set would have cut at least \(kh>M\). Thus \(k+2\le |A|+|B|\le2k-2\).

For \(k\le3\), this precludes a covering family of distinct maximal tight sets. For \(k=4\), every maximal tight set is a triple, and pairs meet in exactly one vertex. Their common vertex \(v\) has \(x_v>2h\), because \(x(A)+x(B)\ge6h\) while \(x(A\cup B)\le M<4h\). Every other maximal triple must contain \(v\), since otherwise its mass is at least \(3h>M-x_v\). The two-vertex petals are disjoint and cover \(V\setminus\{v\}\). This is impossible for \(n=8\); for \(n=9\), four petals \(P_i\) partition the other eight vertices. Put \(D=c(\{v\})-x_v\ge0\). Tightness of \(\{v\}\cup P_i\) gives \(c(P_i)=x(P_i)-D+2e(v,P_i)\). Summing,
\[
8h\le\sum_i c(P_i)=M+x_v-2D\le2M<8h,
\]
a contradiction. Hence all orders at most nine satisfy the conjectured inequality, including for nonnegative undirected edge weights.

The 10-vertex witness has three lobe triangles, a triangle on their distinguished vertices, and a hub adjacent to two vertices in each lobe. Its exact cut formula yields \(h=4/3\); the hub spike has mass 6, is feasible, and is Pareto-efficient by the three tight hub-plus-lobe sets. Thus \(6<5h=20/3\), establishing least order ten.

For the clique blow-up, the cut polynomial in clone counts \(a_i\in[0,t]\) is
\[
C(a)=\sum_i a_i(t-a_i)+\sum_{ij\in E(G)}(t(a_i+a_j)-2a_ia_j).
\]
For \(C-L\) with any linear \(L\), the quadratic coefficient is \(-1\) along a coordinate and \(-2+2\,1_{ij\in E(G)}\le0\) along transfer \(e_i-e_j\). Concavity lets one move to an endpoint with no larger value until all but at most one coordinates are \(0\) or \(t\); the last coordinate can reach an endpoint while preserving \(\sum a_i\le tk\). It therefore suffices to check whole-clique selections. This proves \(h(G[t])=t h(G)\), feasibility of the lifted vector with clone coordinate \(t x_i\), and efficiency because lifted tight sets cover every clone. Mass scales by \(t^2\); the 10-vertex witness gives ratio \(9/10\) and additive gap \(2t^2/3\).

## Reproducibility and formalization boundary

Independent exact runs:
- 16-vertex witness: all 39,202 admissible nonempty cuts pass; \(h=9/5\), spike mass 14, and the three tight-set masks cover all vertices. Reduced profile checks pass for odd \(s=5,\ldots,51\).
- 10-vertex witness: all 637 admissible cuts pass; \(h=4/3\), spike mass 6, and the three hub-plus-lobe tight sets cover all vertices.

Lean 4.36.0-rc2:
- The pinned \`ThreeCliques.lean\` arithmetic core typechecks. \`all_profiles\` and \`concrete_gap\` are axiom-free; remaining reports use only standard Lean axioms. It is not an end-to-end formalization of the arbitrary-\(s\) graph proof.
- \`TenVertex.lean\` passes \`--error=hasSorry -DwarningAsError=true\`; all five reports are axiom-free and cover all \(2\cdot8^3=1024\) membership profiles.

The arbitrary-\(s\) graph argument, Pareto tight-cover implication, small-order uncrossing, and blow-up rounding remain analytic proofs; no formalization scope is overstated. No substantive gap found.
