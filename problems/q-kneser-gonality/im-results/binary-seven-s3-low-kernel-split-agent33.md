# Common-line saturated blocks: low-kernel splitting and dual derivative obstruction

Agent 33, 2026-12-01. Conditional on the common-line full-span case of the [high-kernel classification](binary-seven-s3-kernel-shapes-agent33.md) and its [mixed-slope parity theorem](binary-seven-s3-mixed-parity-agent33.md). Assume exactly two or four of the six saturated blocks are mixed. Independent review and scoped priority assessment remain pending.

## Result

Let \(T,p,R=\langle T,p\rangle,G_0,G_1\) have the meanings of the parity theorem: \(T\) has kernel \(E_0\), rank four, \(p,p+T\) are invertible, \(G_0,G_1\) are four-spaces with sole nonzero singular element \(T\), and their intersection is \(R\). Put \(G=G_0+G_1\), \(W=G/\langle T\rangle\), \(W_s=G_s/\langle T\rangle\), \(\bar p=p+\langle T\rangle\). Thus \(W\) has dimension five, the two three-spaces \(W_s\) meet in the line \(\bar p\), and \(G/R=V_0\oplus V_1\) consists of the two slope planes.

1. The seven high evaluation kernels \(K_x\) span \(G\). On \(W\), their two-space quotients have a union of 15 nonzero vectors. Exactly three occur in three kernels each, form a two-space \(J\), and all occur in a unique kernel \(K_{x_0}/\langle T\rangle=J\). Each of the remaining six kernels meets \(J\) in a line, and their projections to \(W/J\) are six distinct lines.
2. At every low input \(y\) and for each of its two active labels \(i\), let
   \[
     L_i(y)=\{M\in G:M y\in U_i(y)\}.
   \]
   Then \((L_i(y)+R)/R\) splits as the direct sum of its intersections with \(V_0,V_1\).
3. There is a concrete local rank restriction on the two matrix spaces. For each low label \(i\), choose the lift \(p_i\in\{p,p+T\}\) which switches that label, and normalize its local restriction \(N_i(p_i)=I\), with \(N_i=\delta_i^{-1}\pi_i(\,\cdot\,)|_{E_i}\). Write \(A_i=N_i(T)\). At \(0\ne y\in E_i\), the two images of \(N_i(G_s)y\) modulo \(\langle y,A_i y\rangle\) have zero intersection. If \(A_i y\notin\langle y\rangle\), their ordered dimensions are one of \((0,2),(2,0),(1,1),(0,1),(1,0)\). If \(A_i y\in\langle y\rangle\), their dimensions are \((0,2)\) or \((2,0)\).
4. In a mixed block, regard each of its two projected affine three-flat layers as four pairs along \(\bar p\). Write \(g_s(v)\in\mathbb F_2\) for the lift bit of that pair, meaning that its actual difference is \(p+g_s(v)T\). If the two four-bit words \(g_0,g_1\) have unequal Hamming weights in even one mixed block, then \(\operatorname{im}T=S_0\). Under normalization by \(p^{-1}\), this forces \(T\) to have nilpotent Jordan type \((3,2,2)\).

The low-kernel statement is an exact finite geometry theorem; the dual derivative obstruction is analytic. These do not yet exclude the remaining common-line branch.

## High-kernel geometry certificate

Use the rank-six mixed-block normal form in the preceding classification. In six-bit coordinates the sixteen projected points are
\[
  C=\{(u,z):u\in\mathbb F_2^4,\ z=(u_0,u_1)(u_2+u_3)\}.
\]
The two layer directions are \(\langle 1,2,12\rangle\) and \(\langle17,34,12\rangle\); their sum consists of the vectors with \(u_2+u_3=0\). Every high kernel is a two-space missing all nonzero differences of \(C\). In fact every vector outside this five-space is a cross-layer difference. Normalize the first high kernel to the vertical two-space \(\langle16,32\rangle\), as in the earlier classification.

The standalone exact Python certificate linked below reconstructs the admissible families without using stored enumeration output. There are 24 allowed two-spaces. A family consists of seven distinct such kernels, indexed by the nonzero vectors of a three-space. Kernels on each Fano line must have the same pairwise intersection; the common intersection of all seven is zero. A change of high input basis fixing the first point permits choosing the least remaining kernel for the second point and the least outside the first line for the fourth point. Enumerate these normalized choices. To test existence of a bilinear map, quotient the 18-dimensional tensor space by all relations \(x\otimes v=0\), \(v\in K_x/\langle T\rangle\). Each of the seven six-dimensional slices must have precisely the prescribed kernel. Finally test whether the quotient admits a further kernel of codimension four avoiding every nonzero vector in these seven slice images. This last finite test is equivalent to realizing the family with output dimension four. There are 49 normalized families, with 15 distinct unions. In each the union spans the five-space described above.

Compress that five-space to five-bit coordinates, preserving \(u_0,u_1,u_2,z_0,z_1\). Then \(\bar p=4\), \(W_0=\langle1,2,4\rangle\), \(W_1=\langle9,18,4\rangle\). The subscript on these compressed \(W_s\) denotes a slope, not the seven-dimensional high-restriction kernel in the earlier papers. The certificate enumerates the 155 three-spaces, 31 four-spaces, and one five-space of \(W\). For each family \(\mathcal K\) it proves the following assertions, by testing all subspaces and all 32 linear functionals \(l\) on \(W\):

* The only subspaces of dimension at least three disjoint from every member of \(\mathcal K\) off zero are \(W_0,W_1\).
* Consider \(B\subset\ker l\), \(\dim B\ge3\), with
\[
 \dim(B\cap K)=
 \begin{cases}
 1,&l|_K=0,\\
 0,&l|_K\ne0
 \end{cases}
 \quad(K\in\mathcal K).
\]
  If \(l=0\), exactly six possibilities occur: \(B\) has dimension four and contains one \(W_s\), meeting the other in dimension two. If \(l(\bar p)=1\), no possibility occurs. Otherwise, for \(l\ne0\) there is exactly one \(B\), of dimension three. If \(l\) vanishes on one slope three-space, \(B\) is that space. If it is nonzero on both, \(B=(W_0\cap\ker l)+(W_1\cap\ker l)\). In every case \(B\) contains \(\bar p\) and splits over the two slopes modulo \(\bar p\).
* The rank-one incidence assertion in part 1 holds in every family, including the six distinct quotient lines.

For the last assertion, a nonzero direction in \(W\) lies in three high kernels precisely when its restriction on \(E_0\) has rank one, in one when its rank is two, and in none when rank three. Consequently the restrictions of the two-space \(J\) have a common one-dimensional image \(\ell\subset S_0\) and their row functionals span \(x_0^\perp\subset E_0^*\). Indeed a two-space consisting of rank-one matrices has either a common image or common row line (otherwise the sum of two independent rank-one matrices has rank two). A common row line would make all three directions vanish at three distinct high inputs, contrary to the unique kernel containing \(J\). Thus this is a genuine rank-one normal form, not just an incidence count.

## Proof of low splitting

Fix a low \(y\) with active labels \(i,j\), and let \(\lambda_y\) annihilate \(H_y=U_i(y)+U_j(y)\). Put \(\phi=\lambda_y\operatorname{ev}_y|_G\). All \(K_x\) are contained in \(G\). By the high-low commuting-sums theorem, the rank of the map \(K_x\to D/U_i(y)\) is two when \(K_x(y)\subset H_y\), and three otherwise. The same holds for \(j\). In particular
\[
 \dim(L_i\cap K_x)=
 \begin{cases}
 1,&\phi|_{K_x}=0,\\
 0,&\phi|_{K_x}\ne0.
 \end{cases}
\]
Always \(\dim L_i\ge3\), and if \(\phi=0\) then \(\dim L_i\ge4\), since the target \(H_y/U_i(y)\) has dimension two.

If \(T\in L_i\), the displayed intersection condition forces \(\phi\) to vanish on all high kernels, hence on their span \(G\). The projection \(B=L_i/\langle T\rangle\) has dimension at least three and misses all high quotient kernels off zero. Thus \(B=W_s\) and \(L_i=G_s\).

If \(T\notin L_i\), projection to \(W\) is injective on \(L_i\). If \(\phi(T)=1\), then the intersection with every high kernel is zero; because each high kernel contains \(T\), its quotient meets the projected \(B\) only in zero. Therefore \(B=W_s\). In the remaining case \(\phi(T)=0\), \(\phi\) descends to \(l\) on \(W\). Since \(L_i\subset\ker\phi\), the projected \(B\) satisfies precisely the intersection conditions tested above, and splits over the slopes modulo \(\bar p\). This proves part 2 in all cases. It also shows that when \(\phi(T)=1\) the two active labels must choose different slopes \(s\): otherwise both \(L_i,L_j\) equal the three-dimensional kernel of \(\phi|_{G_s}\), whose evaluation injects into the two-dimensional \(U_i\cap U_j\), an impossibility.

For the local matrix interpretation, the [quotient-period lemma](binary-seven-s5-ten-constant-agent33.md) gives a switching lift \(p_i\) for each low label. In the normalized quotient output \(E_i\), \(L_i\) is exactly the kernel of \(M\mapsto N_i(M)y\bmod\langle y\rangle\). Passing further modulo \(\langle y,A_i y\rangle\) adds the whole pencil \(R\) to that kernel. Hence its kernel on \(G/R\) is \((L_i+R)/R\). A linear map on a direct sum has a split kernel exactly when the images of the two summands meet trivially. This proves the zero-intersection assertion. When \(A_i y\notin\langle y\rangle\), the classifications of \(B\) give dimensions \((0,2),(2,0),(1,1)\) for \(\dim B=3\) and \((0,1),(1,0)\) for \(\dim B=4\). When \(A_i y\in\langle y\rangle\), one has \(T\in L_i\), so \(L_i=G_s\) and the ranks on \(G/R\) are exactly \((0,2)\) or \((2,0)\). No rank-three image of a slope plane is asserted.

## Dual derivative obstruction

The high dual kernels of \(P\) (evaluation \(M\mapsto\alpha M\), \(0\ne\alpha\in S_0^\perp\)) have dimension three and lie in the seven-dimensional high-restriction kernel. This follows from dual saturation and from the invertibility of each nonzero high restriction in the Singer three-space. Suppose one such kernel \(K^*\) does not contain \(T\). Its projection \(\bar K^*\) modulo \(T\) is a three-space, missing both slope three-spaces \(W_s\) off zero because \(G_s\) has only one nonzero singular element \(T\). A three-space inside the five-space \(W\) must meet either \(W_s\), so \(\bar K^*\) has a two-space intersection with \(W\). Modulo \(\bar p\) that intersection is the graph of an isomorphism between the two slope planes: it misses each slope and has dimension two. Its four remaining vectors are in the other layer and, modulo \(\bar p\), project bijectively to the four points in each slope coordinate.

In a mixed block, each such cross-layer vector is therefore realized as the difference of two projected points, one in each layer, in exactly two ways (simultaneously translate the two points by \(\bar p\)). The four vectors of \(\bar K^*\) pair the four \(\bar p\)-pairs of one layer bijectively with those of the other. If the two lift bits for any matched pair differed, the two corresponding actual differences would be the two distinct lifts of the same projected vector. One is the lift belonging to \(K^*\), hence singular. This contradicts nonsingularity of every isolate difference. Thus the four-bit words must have equal Hamming weight, as claimed. If any mixed block has unequal weights, all high dual kernels contain \(T\), so \(\operatorname{im}T\subset S_0\), and rank four gives equality.

Finally normalize the invertible \(p\) to identity. The normalized \(S_0\) contains \(E_0\), since \(p\) has zero high restriction. Now \(T\) has kernel \(E_0\), image \(S_0\), and \(I+T\) is invertible. On the one-dimensional quotient \(S_0/E_0\) its induced map must be zero (otherwise \(1\) is an eigenvalue). Hence \(T^2\) has rank one and image in \(E_0\), and \(T^3=0\). The ranks \(7,4,1,0\) determine the nilpotent Jordan block sizes \(3,2,2\).

## Reproduction and scope

Run the [standalone checker](../sims/binary-seven-s3-low-kernel-split-agent33.py) with Python 3; it uses exact finite XOR arithmetic and no dependencies. All assertions passed locally. The certificate does not enumerate local four-by-four pencil pairs, nor does the splitting imply that the local restriction map on the six-space \(G\) is injective. Remaining work: couple the two local slope-space images with the actual good-matrix cosets and low-label bijection; analyze the six-mixed branch separately. No complete original-problem count change.
