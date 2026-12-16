# Three-error bipartite constructions, one-error obstruction, and singleton-template compression

**Agent130, 2026-12-14. Author-level companion to the original lower-bound candidate.** No new original-problem count. The ordered integer-entry distance \(d(G)\) is as in [the main proof](../results/error-compression-agent130.md). Independent review and scoped novelty checks pending.

## 1. Complete bipartite graph results

For \(s,t\ge2\), the exact theorem of Maghsoudi–Miraftab–Suda ([arXiv:2312.08615](https://arxiv.org/abs/2312.08615), J. Algebraic Combin. 61:12, 2025) says \(K_{s,t}\) is factorizable iff both \(s,t\) are even. Our approximate results are:
* if both are even, \(d=0\) (prior theorem);
* if \(s=t\) is odd or one part has size 2 and the other is odd, \(d=2\);
* otherwise, if \(s,t\ge3\) are unequal and at least one is odd, \(2\le d\le3\). Any two-error solution in this last case must have at least one wrong same-part entry. Two diagonal errors alone are also impossible.
For \(s=1\) or \(t=1\) use the exact star theorem.

### 1.1. Upper bound with at most three errors

Let \(X,Y\) be the target parts, choose centers \(a\in X,b\in Y\), and let \(C\) be the adjacency matrix of the two disjoint stars centered at \(a,b\) in their respective parts. The first factor \(B\) is bipartite between \(X,Y\); join \(a\) to all of \(Y\) and \(b\) to all of \(X\). On the residual parts \(X'=X\setminus\{a\},Y'=Y\setminus\{b\}\), choose a bipartite graph \(M\) with all degrees one if \(s=t\), or all degrees one except a single vertex of the smaller residual part if \(s\ne t\). Such a graph is a matching plus a star absorbing the excess vertices on the larger side.

The within-part products vanish. For \(x\in X,y\in Y\setminus\{b\}\), \((BC)_{xy}=B_{xb}=1\); symmetrically for \(y\in Y,x\in X\setminus\{a\}\). The entries at the two center-to-center positions are \(t-1,s-1\). Each remaining potentially wrong entry, from a residual vertex to the opposite center, is its degree in \(M\). Thus the exact error count in this construction is
\[
\mathbf 1_{s>2}+\mathbf 1_{t>2}+\mathbf 1_{s\ne t}.
\]
It is 2 in the nonfactorable balanced case and when exactly one part has size 2. In general it is at most 3. Use the prior exact matching solution when both parts are even.

More generally, for an independent-set blow-up of a simple template \(F\) with all part sizes \(s_i\ge2\), make \(C\) the union of within-part stars and independently choose the above residual graph for every adjacent pair of template types in \(B\), with no other edges. The same calculation, using that \(C\) has no interpart edges, gives
\[
d(G)\le \sum_{ij\in E(F)}
(\mathbf 1_{s_i>2}+\mathbf 1_{s_j>2}+\mathbf 1_{s_i\ne s_j})\le3|E(F)|.
\]
This improves the previous 4-per-template-edge bound and applies irrespective of part parities.

### 1.2. No single-error solution

Let \(A=A(K_{s,t})\), \(P=BC=A+E\). Suppose exactly one entry is incorrect. A positive diagonal entry of \(BC\) means a common edge of \(B,C\); the other endpoint then gives another positive diagonal entry. Thus the sole error is off diagonal, \(E=\alpha e_u e_v^{\mathsf T}\), \(\alpha\ne0,u\ne v\), and \(B,C\) are edge-disjoint.

By symmetry of \(B,C\), \(BP^{\mathsf T}=PB\), hence
\[
 BA-AB=EB-BE^{\mathsf T}. \tag{1}
\]
Analogously \(CA-AC=E^{\mathsf T}C-CE\). For any adjacency matrix \(B\), the \((i,j)\)-entry of \(BA\) is the number of \(B\)-neighbors of \(i\) in the part opposite \(j\). The \((i,j)\)-entry of \(AB\) is the number of \(B\)-neighbors of \(j\) in the part opposite \(i\). From (1) on vertices other than \(u\), all internal-part degrees of \(B\) on \(V\setminus\{u\}\) equal a common \(r_B\): compare vertices in opposite parts, both nonempty since \(s,t\ge2\). The cross-part degrees are also constant within each part outside \(u\).

For every \(i\ne u\), equation (1) at \((u,i)\) gives a constant (depending only on the part of \(i\)) equal to \(\alpha B_{vi}\). In the part containing \(v\), evaluate at \(i=v\). Looplessness gives zero, so \(B_{vi}=0\) for every \(i\ne u\) in the part containing \(v\).

If \(u,v\) are in opposite parts, then \(v\) has internal degree zero; hence \(r_B=0\), and all internal edges of \(B\) are absent, since an internal edge at \(u\) would also meet a nonexceptional vertex. Applying the transposed argument to \(C\) gives that \(C\) is also purely cross-part. Their product is then block diagonal, contradicting all but at most one correct cross entry.

If \(u,v\) belong to the same part, their argument gives \(r_B=B_{uv}\), \(r_C=C_{uv}\). Edge-disjointness makes at least one zero. Exchange the factors and transpose the error if necessary, so \(B\) has no internal edges. The same \((u,i)\) equations imply that \(v\) is either adjacent in \(B\) to every vertex of the opposite part or to none. Its product row is entirely correct (as \(v\ne u\)), with positive cross entries, so the latter is impossible. The constant cross degrees on the part outside \(u\) are therefore full; at \((u,v)\), the right side is \(\alpha B_{vv}=0\), making the cross degree of \(u\) full as well. Hence \(B=A\). The edge-disjoint \(C\) has only internal edges and \(BC\) only cross entries, contradicting a within-part error. This proves impossibility of one error, with no restriction on the magnitude or sign of the discrepancy.

### 1.3. Two cross-entry errors force even parts or balance

Assume \(s,t\ge3\) and the only two errors are in cross entries. All vertices of both factors have positive degree, since an isolated factor vertex would force at least three missing entries in a row or column. For every witness \(w\), the nonempty rectangle \(N_B(w)\times N_C(w)\) contains only cross pairs. Thus both neighborhoods are contained in individual opposite target parts. Give \(w\) a type specifying whether its \(B\)-neighbors are in its own or the opposite part. Every factor edge has endpoints of the same type (using the opposite assignment for \(C\)). The union of the factor graphs is connected, because each nonzero product entry joins its endpoints by a two-edge walk, and the underlying cross-support contains \(K_{s,t}\) minus at most one undirected edge. Consequently all vertices have the same type. Exchanging factors if needed, \(B\) is purely cross-part with incidence matrix \(M\), and \(C\) consists of internal adjacency matrices \(X,Y\) on the parts of sizes \(s,t\).

Put \(D=MY-J_{s,t}\), \(F=M^{\mathsf T}X-J_{t,s}\); their combined support has size two. If \(x_i,y_j\) are the internal degrees in \(X,Y\), respectively, associativity gives
\[
 x_i-y_j=(F^{\mathsf T}Y)_{ij}-(XD)_{ij}. \tag{2}
\]
Neither \(X\) nor \(Y\) has an isolated vertex, by the already noted row/column constraint.

First suppose each block contains one error: \(D=\alpha e_a e_b^{\mathsf T}\), \(F=\beta e_c e_d^{\mathsf T}\). Equation (2) becomes
\[
x_i-y_j=\beta\mathbf1_{i=d}Y_{cj}-\alpha X_{ia}\mathbf1_{j=b}.
\]
All \(x_i\) for \(i\ne d\) and \(y_j\) for \(j\ne b\) equal \(r\). If \(a\ne d\), then using \(i=a,j=b\) gives \(y_b=r\), and \(X_{ia}=0\) for all \(i\ne d\). Since \(X\) has no isolate, \(X_{ad}=1\), so \(r=x_a=1\). If \(c\ne b\), the symmetric reasoning gives \(x_d=r\), \(r=1\), so both internal factors are perfect matchings and both part sizes are even. If instead \(c=b\), then \(y_b=r=1\) and the equations at \(i=d,j\ne b\) require all \(Y_{bj}\) for \(j\ne b\) equal, impossible for a degree-one vertex with \(t-1\ge2\). The case \(c\ne b,a=d\) is symmetric. The only other possibility is \(a=d,c=b\): all \(X_{ia}\) for \(i\ne a\) are equal, and all \(Y_{bj}\) for \(j\ne b\) equal; absence of isolates makes both constants 1. Therefore \(x_a=s-1,y_b=t-1\); at \((a,b)\) the right side of (2) is zero, so \(s=t\).

Second suppose both errors are in \(D\) and \(F=0\), the other case symmetric. Since some column of \(D\) is zero, (2) shows \(X\) regular of degree \(r\ge1\) and \(Y\) regular of the same degree outside the error columns. From \(XM=J\), each column of \(M\) selects a set of size \(s/r\) with exactly one \(X\)-neighbor at every vertex; the induced graph on that set is 1-regular. Thus \(s/r\) is even and \(s\) is even. Each nonzero error column of \(D\) satisfies \(XD_{*,j}=(y_j-r)\mathbf1\). If it has just one nonzero entry \(\alpha\) at \(a\), evaluation at \(a\) gives \(y_j=r\), then \(Xe_a=0\), impossible. So both errors share column \(b\), at distinct rows \(a,d\), with coefficients \(\alpha,\beta\). If \(X_{ad}=0\), evaluation at \(a\) gives \(y_b=r\) and \(Y\) is regular. An entirely correct row of \(MY\) exists since \(s\ge3\); its selected vertices of \(Y\) similarly induce a perfect matching of size \(t/r\), so \(t\) is even.

If \(X_{ad}=1\), evaluating at \(a,d\) gives \(\alpha=\beta=q=y_b-r\ne0\) and \(X_{ia}+X_{id}=1\) for every \(i\). Hence \(s=2r\). Each column of \(M\) now selects two vertices with complementary \(X\)-neighborhoods. Partition \(X\) into twin classes by equality of the neighborhoods in \(X\); complement pairs of such classes are well defined, since every vertex appears in some column of \(M\) (use a correct column of \(MY\)). A correct column of \(MY\) partitions all vertices of \(X\) into selected pairs, so each twin class and its complementary class have equal size. Choose one class from each complementary pair, including the class of \(a\), not that of \(d\), forming a half \(U\subset V(X)\) of size \(r\). Each column of \(M\) selects exactly one vertex of \(U\), defining a partition of \(V(Y)\) into nonempty classes \(Y_i\) indexed by \(i\in U\).

For each vertex of \(Y\) other than \(b\), the number of neighbors in each \(Y_i\) is one; at \(b\) the only change is \(q\) additional neighbors in \(Y_a\). Let \(b\in Y_k\). If \(k\ne a\), all within-class graphs are 1-regular, so all class sizes are even. If \(k=a\), the other classes are even and each has a perfect matching of cross-edges to \(Y_a\), so \(Y_a\) is also even (there is another class since \(s\ge3,s=2r\) implies \(r\ge2\)). Thus \(t\) is even in all cases. This completes the cross-only two-error obstruction for unequal nonfactorable parts.

### 1.4. Two diagonal errors alone force even parts

If the only errors are diagonal, there must be exactly two, at the ends \(u,v\) of the unique common edge of \(B,C\). Then \(P=A+e_ue_u^{\mathsf T}+e_ve_v^{\mathsf T}\) is symmetric, so \(B,C\) commute. At witness \(u\) both neighborhoods contain \(v\); no additional neighbor can be in \(v\)'s part, since that produces an off-diagonal same-part nonzero. Moreover both factors cannot have another neighbor in the opposite part: this would produce an off-diagonal same-part nonzero or another common edge. Thus one of \(N_B(u),N_C(u)\) is exactly \(\{v\}\). Exchange factors if necessary, so \(N_B(u)=\{v\}\). Its product row forces \(N_C(v)=\{u\}\cup\) the part opposite \(u\). If \(v\) were in that opposite part, \(C\) would have a loop at \(v\), impossible. Hence \(u,v\) lie in the same part, say \(X_0\). Since \(C(v)\) contains all of the other part \(Y_0\) and \(u\), the same-part-zero constraints force \(N_B(v)=\{u\}\). In turn \(N_C(u)=\{v\}\cup Y_0\).

For \(y\in Y_0\), the entry \((y,u)\) gives \(\deg_{B[Y_0]}(y)=1\) because \(v\) has only its \(B\)-neighbor \(u\). For \(z\in X_0\setminus\{u,v\}\), the entry \((z,u)\) gives no \(B\)-neighbor in \(Y_0\). Thus \(B\) has no cross edges. It commutes with \(P\) (since \(P=BC=CB\)), so at any \(z\in X_0\setminus\{u,v\},y\in Y_0\), the equality \((BP)_{zy}=(PB)_{zy}\) gives \(\deg_{B[X_0]}(z)=\deg_{B[Y_0]}(y)=1\). Including the matched \(u,v\), both parts of \(B\) are perfect matchings, forcing even sizes.

The unresolved cases at unequal nonfactorable \(s,t\ge3\) are therefore two off-diagonal errors with at least one in a same-part block. The current \(2\)-versus-\(3\) interval does not assume these cases impossible.

## 2. All independent-set blow-ups, including singleton parts

**Theorem.** If the vertices of \(G\) are partitioned into \(k\) independent parts, with each pair of parts complete or anticomplete, then \(d(G)\le4k^2\), regardless of part sizes.

The result is trivial for \(n<2k\) by using the zero product. Suppose \(n\ge2k\). Split the part types into \(r\) types of size at least 2 and \(p=k-r\) singleton types. Take two core vertices \(u_i,v_i\) from each nonsingleton type. There are \(n-2r-p\ge p\) remaining vertices, so take distinct additional helpers \(a_z\) for each singleton \(z\). The core \(S\) comprises all these \(2r+2p=2k\) vertices. Every noncore vertex belongs to one of the \(r\) nonsingleton types (some such types may be exhausted, which is harmless). Let \(F_0\) be the \(r\times r\) adjacency matrix between nonsingleton types; for any core vertex \(w\), let \(g_w\in\{0,1\}^r\) describe its target adjacency to noncore types, extending the vector according to the original template even if a type has been exhausted. In particular \(g_{u_i}=g_{v_i}=F_0 e_i\).

We construct two symmetric loopless 0-1 factors. Neither has a noncore-to-noncore edge. For each core vertex \(w\), prescribe the binary vectors \(b_w,c_w\) of its first- and second-factor adjacencies to the \(r\) noncore types as follows:
\[
 b_{u_i}=b_{v_i}=g_{u_i},\quad c_{u_i}=e_i,\quad c_{v_i}=0;
 \qquad
 b_z=g_{a_z},\quad b_{a_z}=g_z,\quad c_z=c_{a_z}=0.
\]
Use these vectors for all noncore-to-core edges, symmetrically in both factors.

Inside the core, let the second factor be precisely the matching \(u_iv_i\) and \(z a_z\). Let the first factor have edges between \(u_i,u_j\) according to \(F_0\), and join each other core vertex \(w\) to \(u_j\) iff \((g_w)_j=1\); there are no other first-factor core edges.

Verify the three blocks involving noncore vertices:
* For noncore types \(i,j\), the product equals \(\sum_{w\in S}(b_w)_i(c_w)_j=(F_0)_{ij}\), because only the distinguished \(u_j\) have a nonzero \(c\)-vector. This includes same-type and diagonal zeros.
* From a noncore row of type \(i\) to core column \(w\), its only possible witnesses in the core consist of the unique second-factor mate of \(w\), whose \(b\)-vector is \(g_w\). So the product is the target value \((g_w)_i\).
* From core row \(w\) to a noncore column of type \(j\), only \(u_j\) can be the witness, and it is a first-factor neighbor of \(w\) exactly when \((g_w)_j=1\). Again the product is correct.

Consequently every error lies in \(S\times S\), which has at most \(4k^2\) entries. This establishes uniform \(O(n^{-2})\) normalized error for every fixed independent-set template, including parts of size one. It also works if a bounded number of exceptional vertices have arbitrary adjacency among themselves, provided their adjacency to each noncore independent type is uniform. No such claim is made for clique-type (true twin) parts.

## 3. Involution upper bound, including all paths

**Lemma.** Let \(\sigma\) be an involutive automorphism of any simple graph \(G\), allowing fixed points. Let \(f\) be its fixed-point set, and \(m\) the number of 2-cycles whose endpoints are adjacent in \(G\). Then
\[
 d(G)\le\sum_{v\in f}\deg_G(v)+2m.
\]
Indeed let \(P\) be the permutation matrix of \(\sigma\). It is symmetric and commutes with \(A(G)\), so \(PA(G)\) is symmetric 0-1; its only possible nonzero diagonal entries occur at the moved vertices adjacent to their mates. Delete this diagonal to form the second factor \(C\). In the first factor \(B\), keep the matching of all moved pairs (i.e. delete the fixed-point diagonal of \(P\)). For a moved row \(i\), \(BC\) copies row \(\sigma(i)\) of \(C\), which agrees with row \(i\) of \(A(G)\) except possibly at column \(\sigma(i)\) if the pair is adjacent. Fixed rows are zero. This proves the claimed bound.

Path reversal gives \(d(P_n)\le2\) for all \(n\ge2\): when \(n\) is even there is precisely one adjacent moved pair and no fixed point; when \(n\) is odd there is a single fixed middle vertex of degree two and no adjacent pair. The exact nonfactorability of every nontrivial tree is prior (Akbari–Fan–Hu–Miraftab–Wang, [arXiv:2407.04150](https://arxiv.org/abs/2407.04150)), so \(1\le d(P_n)\le2\). No all-order exclusion of one error for paths is asserted here.

## 4. Status

The structural refinements use unrestricted simple undirected factors throughout. The cross-only proof explicitly does not exclude off-diagonal same-part defects, and the singleton theorem is only for independent, not clique, classes. These are author-level analytic results, not a second answer counted against the original. Source and priority clearance remain pending. A companion script verifies the constructions and small-instance exact lower-bound exclusions; finite checks do not replace the analytic arguments.
