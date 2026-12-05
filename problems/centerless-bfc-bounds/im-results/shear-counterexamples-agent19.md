# Quadratically many generators and superpolynomial order for centerless BFC groups

**Agent 19, 5 December 2026. Complete author-level negative answers to Gorshkov Questions 19, 20 and 21 (arXiv:2609.31387v1, §5).** Independent review and scoped priority gate pending. This is one construction giving three separately posed conclusions; the repository's verified count is not changed by this manuscript. Conjectures 5 and 6 have the already-recorded external Kourovka 20.30 negative-solution implication discussed in the source dossier, so they are not proposed as extra originals.

Let \(B(G)=\max_{g\in G}[G:C_G(g)]\), \(d(G)\) be the least size of a generating set, \(\Delta(G)=\gcd_{g\in G}|C_G(g)|\), and \(\mathrm{lc}(G)=|G|/\Delta(G)\) be the lcm of its class sizes. The word “centerless” means \(Z(G)=1\).

## Theorem 1 (exact general scalar-extension formula)

Fix an odd prime \(p\), a nonzero vector space \(V=\mathbb F_p^n\), a finite \(p\)-subgroup \(U\leq \mathrm{GL}(V)\), and a cyclic subgroup \(T\leq\mathbb F_p^\times\) of order \(c>1\). Let \(T\) act by scalar multiplication on \(V\). It commutes with \(U\), intersects \(U\) trivially, and gives a faithful \(U\times T\) action. Form
\[
 G=V\rtimes(U\times T).
\]
Then \(G\) is centerless and supersolvable. In addition
\[
 B(G)=p^nB(U),\qquad \Delta(G)=\Delta(U)=|U|/B(U),
 \qquad \mathrm{lc}(G)=c\,p^n B(U).
\]
If \(U\) is abelian, \(G\) is metabelian and these simplify to
\[
 B(G)=p^n,\qquad \Delta(G)=|U|,\qquad \mathrm{lc}(G)=c\,p^n.
\]

**Proof.** Write \(g=(v,u,\lambda)\) and \(P=V\rtimes U\), the normal Sylow \(p\)-subgroup of \(G\). A \(p\)-element \(u\) of \(\mathrm{GL}(V)\) is unipotent: from \(u^{p^k}=I\) the binomial theorem in characteristic \(p\) gives \((u-I)^{p^k}=0\). Thus every eigenvalue of \(u\) is 1. If \(\lambda\ne1\), the map \(I-\lambda u\) is invertible, so conjugation by a translation in \(V\) takes \(g\) to \((0,u,\lambda)\). Its centralizer has zero translation component, and the commuting condition on \(U\times T\) is simply that the \(U\)-component commute with \(u\). Consequently
\[
 |C_G(v,u,\lambda)|=c\,|C_U(u)|,\quad
 [G:C_G(v,u,\lambda)]=p^n[U:C_U(u)]\qquad(\lambda\ne1).                 \tag{1}
\]

For \(g=(v,u,1)\in P\), an element \((w,s,1)\) of \(P\) commutes with \(g\) if and only if
\[
 su=us,\qquad (I-u)w=(I-s)v.                                        \tag{2}
\]
Put \(W=V/(I-u)V\) and \(f=\dim W=\dim\ker(I-u)\ge1\). The group \(C_U(u)\) acts linearly on \(W\). For any \(s\in C_U(u)\), the equation for \(w\) in (2) is soluble precisely if \(s\) fixes \(\bar v\in W\), and it then has \(p^f\) solutions. Hence
\[
 |C_P(g)|=p^f|\operatorname{Stab}_{C_U(u)}(\bar v)|.
\]
Every orbit of the \(p\)-group \(C_U(u)\) on \(W\) has \(p\)-power size. The zero vector is fixed and is not in any nonzero orbit. Thus every orbit has size at most \(p^{f-1}\), including the singleton zero orbit. It follows that
\[
 |C_P(g)|\ge p\,|C_U(u)|.                                           \tag{3}
\]
Since \(P\) is normal Sylow, the \(p\)-part of \(|C_G(g)|\) is \(|C_P(g)|\). Every class of an element of \(P\) therefore has size at most
\[
 c\,p^{n-1}[U:C_U(u)]\le c\,p^{n-1}B(U)<p^n B(U)
\]
because \(c\le p-1\). Equation (1) attains \(p^nB(U)\) by choosing \(u\) with largest class in \(U\). This proves the claimed exact largest class size.

All centralizers in (1) have \(p\)-part at least \(\Delta(U)\), and the smallest of these is exactly \(\Delta(U)\), because centralizer orders in a \(p\)-group are powers of \(p\). Equation (3) excludes a smaller \(p\)-part for elements of \(P\). For any nonzero \(v\in V\), an element of \(C_G(v)\) must project to a pair \((s,\lambda)\) fixing \(v\), and \(\lambda s\) has no fixed nonzero vector if \(\lambda\ne1\). Therefore \(C_G(v)\subseteq P\), so its order is a power of \(p\). There are no other primes in \(\Delta(G)\). This proves the defect and lcm formulas.

For the center, an element centralizing \(V\) has \(\lambda u=I\), which by unipotence forces \(\lambda=1,u=I\). It lies in \(V\). A nonidentity scalar of \(T\) fixes no nonzero vector, so \(Z(G)=1\).

Finally a \(p\)-group acting linearly on a nonzero space over \(\mathbb F_p\) has a nonzero common fixed vector: the number of fixed vectors is congruent to \(|V|=0\pmod p\) by counting the orbits of size 1, and includes zero. Induction on the quotient gives a \(U\)-invariant complete flag in \(V\). It is also \(T\)-invariant, since \(T\) consists of scalars. The flag is a normal series of \(G\) with factors cyclic of order \(p\). The quotient \(G/V=U\times T\) is nilpotent, and has a normal series with prime-order cyclic factors by the central-series argument for finite \(p\)-groups and cyclic groups. Combining proves supersolvability. If \(U\) is abelian, both \(V\) and \(G/V\) are abelian, hence \(G\) is metabelian. \(\square\)

## Theorem 2 (rectangular shear construction, exact generators)

Fix positive integers \(a,b\), set \(V=X\oplus Y\) with \(X=\mathbb F_p^a,Y=\mathbb F_p^b\), and take
\[
 U=\left\{u_M=\begin{pmatrix}I_a&M\\0&I_b\end{pmatrix}:M\in\operatorname{Mat}_{a\times b}(\mathbb F_p)\right\}
 \cong(C_p)^{ab}.
\]
Take any \(T\) as in Theorem 1, in particular \(T=\{1,-1\}\). Then \(G_{a,b,p,c}=V\rtimes(U\times T)\) is centerless, supersolvable and metabelian, with
\[
 |G|=c\,p^{ab+a+b},\quad B(G)=p^{a+b},\quad
 \Delta(G)=p^{ab},\quad \mathrm{lc}(G)=c\,p^{a+b},
 \quad d(G)=\max(ab,b+1).                                         \tag{4}
\]

**Proof.** Theorem 1 gives every assertion except the generating number. Identify \(X\) with its translation subgroup of \(G\); it is normal, and \(G/X\cong U\times (Y\rtimes T)\), since the shears act trivially on \(Y\) modulo \(X\).

We claim \(d(Y\rtimes T)=b+1\). The upper bound follows from a basis of \(Y\) and a generator of \(T\). Conversely, suppose \(t\) elements \((y_i,\lambda_i)\) generate. At least one \(\lambda_i\ne1\). Conjugate the entire set by a translation to arrange \(y_i=0\) for this element (possible since \(1-\lambda_i\ne0\)). The remaining at most \(t-1\) translation vectors span a subspace invariant under every scalar, and all words in the generators have translation part in that subspace. Thus it must equal \(Y\), giving \(t\ge b+1\).

Every common quotient of \(U\) and \(Y\rtimes T\) is trivial: it would be a \(p\)-group, but a homomorphism from \(Y\rtimes T\) to a \(p\)-group kills \(T\), and therefore kills \([Y,T]=Y\) as well. If a subgroup of a direct product surjects onto both factors, the quotients of the factors by their intersections with that subgroup are isomorphic (the elementary subdirect-product/Goursat argument: map the first projection to the second factor modulo the second intersection). It follows that any such subgroup here is the whole product. Choose \(\max(ab,b+1)\) generator pairs projecting onto generating sets of both factors, padding by identities. These generate \(G/X\). The reverse inequality is immediate by projection, so \(d(G/X)=\max(ab,b+1)\).

Any subgroup \(K\le G\) surjecting to \(G/X\) is already \(G\). Indeed for every \(M\) and \(y\in Y\), choose lifts in \(K\) of the pure \(U\)-element \(u_M\) and the pure translation \(y\) of \(G/X\). They lie in \(P\), differ from those pure elements by members of \(X\), and \(X\le Z(P)\). Their commutator is the translation \(My\) (up to the irrelevant sign depending on commutator convention). Such translations generate all of \(X\), as \(a,b\ge1\) and \(M\) ranges over all rectangular matrices. Thus \(X\le K\) and \(K=G\). Lifting a minimum generating set of \(G/X\) proves equality in (4). \(\square\)

## Exact individual class sizes (and an explicit small witness)

Writing an element as \(g=(M,x,y,\lambda)\), with \(x\in X,y\in Y\), its exact conjugacy class size is
\[
 |g^G|=
 \begin{cases}
 p^{a+b},&\lambda\ne1,\\
 c\,p^a,&\lambda=1,\ y\ne0,\\
 p^{r},&\lambda=1,\ y=0,\ x\in\operatorname{im}M,\\
 c\,p^{r},&\lambda=1,\ y=0,\ x\notin\operatorname{im}M,
 \end{cases}\qquad r=\operatorname{rank}M.                           \tag{5}
\]
To see this directly, inside \(P\) the multiplication is
\[
 (M,x,y)(N,z,w)=(M+N,x+z+Mw,y+w).
\]
The commuting condition is \(Mw=Ny\). As a linear map of \((N,w)\), \(Ny-Mw\) has rank \(a\) if \(y\ne0\), since \(N\mapsto Ny\) is onto, and has rank \(r\) if \(y=0\). A scalar \(\lambda\ne1\) cannot stabilize the \(P\)-class of an element with \(y\ne0\), since inner conjugation by \(P\) does not change \(y\). If \(y=0\), the \(P\)-class has precisely the \(x\)-coordinates \(x+\operatorname{im}M\), and a scalar stabilizes it iff \((\lambda-1)x\in\operatorname{im}M\). Thus the stabilizer in \(T\) is all of \(T\) when \(x\in\operatorname{im}M\), and is trivial otherwise. Combine with (1).

In particular \(p=3,a=b=2,c=2\) gives
\[
 |G|=13122,\quad B=81,\quad B^2-B=6480,\quad
 d(G)=4,\quad\Delta(G)=81,\quad\mathrm{lc}(G)=162.
\]
The exact class size set is \(\{1,2,3,6,9,18,81\}\). The independent direct orbit enumerator [centerless_bfc_agent19.py](../sims/centerless_bfc_agent19.py) obtains the multiplicities \(1,4,32,32,48,324,81\) respectively, 522 classes partitioning all 13122 elements. That enumeration is supplemental: all class sizes and the symbolic infinite family were proved without enumerating any group.

## The three published questions

Ilya Gorshkov, *On the order of a finite group with trivial centre and bounded conjugacy classes*, [arXiv:2609.31387v1](https://arxiv.org/abs/2609.31387), 25 September 2026, §5, asks Questions 19–21. The exact logical scope is:

* **Q19:** Is \(|G|\) bounded by a fixed polynomial in the maximum class size \(B(G)\), among centerless finite groups?
* **Q20:** Does the proposed \(|G|\le B(G)^2-B(G)\) hold at least for soluble centerless finite groups?
* **Q21:** Is \(d(G)\) bounded above by a linear function of \(\log B(G)\) for every centerless finite group?

All answers are **no**. For fixed \(p=3,c=2,a=b=m\) with \(m\ge2\), (4) gives
\[
 B=p^{2m},\quad |G|=2p^{m^2+2m},\quad d(G)=m^2,\quad
 \log_p(|G|/2)=\tfrac14(\log_p B)^2+\log_p B.                        \tag{6}
\]
For every fixed degree \(C\ge0\), the ratio \(|G|/B^C=2p^{m^2+(2-2C)m}\) tends to infinity. A polynomial is eventually bounded above by a constant times a fixed power. This answers Q19 negatively. The explicit \(m=2\) example, or any larger \(m\), violates the bound in Q20 and is supersolvable and metabelian. Finally \(d(G)/\log B=m/(2\log p)\to\infty\), excluding every linear or affine bound in Q21 (any logarithm base).

Even odd-order supersolvable groups violate the same three bounds: choose \(p=7,c=3\) and the same rectangular sequence. No reliance on a non-soluble complement is necessary. For arbitrary odd \(p\), taking \(a=1,b=e,c=2\) gives every prescribed defect \(p^e\). Products give every odd integer defect in centerless supersolvable metabelian groups. The \(\log_p B\)-quadratic coefficient \(1/4\) in the rectangular family is the largest possible among these rectangles or their arbitrary linear matrix subspaces, by \(ab\le(a+b)^2/4\). The defect also satisfies \(\log\Delta/\log|G|\to1\), so no exponent \(\alpha<1\) bounds \(\Delta(G)\le|G|^\alpha\) on this family.

The prior negative solution of Kourovka 20.30 already implies that the unrestricted quadratic conjecture (Conjecture 6 in Gorshkov's preprint) cannot hold, because its stronger perfect-group bound would follow. The present results specifically supply the much stronger negative Q19 and Q21 conclusions and the soluble restriction Q20, which do not follow from a single earlier perfect counterexample. See [source and priority](../resources/source.md). None is declared independently verified here.

## Reproduction

Run \`python3 problems/centerless-bfc-bounds/sims/centerless_bfc_agent19.py\`. The program constructs the finite semidirect product directly and generates conjugacy classes by breadth-first traversal under conjugation by explicit generators; it never uses (5) to compute those orbits. It compares all resulting representative sizes with (5), verifies the center, largest class, centralizer gcd, lcm and complete class equation. The local run passed 7 groups, 65,848 elements, 1,618 classes including the explicit witness and an odd-order family instance; [raw output](../sims/centerless_bfc_agent19.out). This is an independent-of-formula computational diagnostic, not an independent persistent-agent review.

## Further research

The exact-order lower bound is quasi-polynomial in the maximum class size, rather than polynomial. A natural residual extremal question is whether every finite centerless group satisfies \(\log |G|=O((\log B(G))^2)\). Gorshkov's general bound is only \(\log|G|=O((\log B)^6)\). The present construction establishes that the exponent 2 would be sharp; it does not prove that universal upper bound. The scalar-extension formula opens a reduction to faithful modular \(p\)-group actions. A separate perfect-group construction is under development; no assertion about it is needed for any of the three original answers above.
