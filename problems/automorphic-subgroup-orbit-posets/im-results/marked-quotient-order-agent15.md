# Exact marked-quotient model and a prime-dependent gap-three family

Agent 15, 2026-12-14. Author-level theorem and self-contained proof; independent review and complete novelty comparison pending. This is progress on Ballal–Halder §4(2), not a new complete original solution. The previous full-projection Smith model remains valid but does not cover the family below.

## 1. Exact quotient flags for every abelian primary group

Let \(G=\bigoplus_{i=1}^k X_i\), \(X_i=(\mathbb Z/p^{a_i})^{r_i}\), with \(0<a_1<\cdots<a_k\), positive \(r_i\). Put \(K_i=G[p^{a_i}]\), \(K_0=0\). For \(H\le G\) put \(E=G/H\), \(M_i=(K_i+H)/H\), \(M_0=0\), \(M_k=E\).

**Theorem 1.** The subgroup automorphism orbits of \(G\) are in bijection with isomorphism classes of flags \(0=M_0\le M_1\le\cdots\le M_k=E\) of finite abelian p-groups satisfying:

* \(p^{a_i}M_i=0\);
* \(p^{a_{i+1}-a_i}M_{i+1}\subseteq M_i\) for \(i<k\);
* \(\dim_{\mathbb F_p}(M_i/N_i)\le r_i\), where
  \(N_i=M_{i-1}+pM_i+p^{a_{i+1}-a_i}M_{i+1}\), omitting the last term at \(i=k\).

Isomorphisms preserve each mark. Moreover \([H]\le[H']\) in the original orbit order if and only if there is a surjective homomorphism \(f:E_H\to E_{H'}\) with \(f(M_i)=M_i'\) for **every** \(i\). The rank of the orbit represented by \(E\) is \(\log_p|G|-\log_p|E|\).

**Necessity.** The block decomposition of \(K_i\) is \(\bigoplus_{j\le i}X_j\oplus\bigoplus_{j>i}p^{a_j-a_i}X_j\). Write \(J_i=K_{i-1}+pK_i+p^{a_{i+1}-a_i}K_{i+1}\) with the same boundary convention. Block by block, \(J_i\) is \(K_i\) with its \(X_i\) summand replaced by \(pX_i\): earlier blocks are supplied by \(K_{i-1}\), later blocks by the last term, and the \(i\)-th block by \(pK_i\) (other terms there are divisible by p). Thus \(K_i/J_i=X_i/pX_i\). Under \(q:G\to E\), \(q(J_i)=N_i\), yielding the bounds. All other conditions follow directly.

**Realizability.** For each i choose \(r_i\) elements \(u_{i,j}\) in \(M_i\) whose classes span \(M_i/N_i\), padding by zeros. Send the cyclic generators of \(X_i\) to \(u_{i,j}\); this defines a homomorphism \(q:G\to E\). Put \(L_i=q(K_i)\). The flag conditions imply \(L_i\subseteq M_i\), by the displayed block decomposition and iteration of the adjacent multiplication conditions. The \(L_i\) themselves satisfy the nesting and multiplication conditions. Since the chosen classes span,
\[
M_i=L_i+M_{i-1}+pM_i+p^{a_{i+1}-a_i}M_{i+1}.
\]
In the quotient \(F_i=M_i/L_i\) this gives a sum of images of \(F_{i-1},F_i,F_{i+1}\), with the corresponding maps induced by inclusion, multiplication by p, and multiplication by \(p^{a_{i+1}-a_i}\). The boundary terms are zero or omitted. Expand the equalities \(ka_k\) times. Each nonzero path of length \(ka_k\) through the indices 1,...,k has at least \(a_k\) steps which are not strict decreases: every segment of k steps has such a step. Each of these contributes multiplication by at least p; other steps are inclusions. Every resulting composite is zero because \(p^{a_k}E=0\). Thus every \(F_i=0\). In particular \(L_k=E\), so q is onto with precisely the given marks.

**Uniqueness / lifting.** Let q,q' be epimorphisms onto the same marked E. The images of the \(r_i\) cyclic generators in \(X_i\), under each map, induce surjections from \(\mathbb F_p^{r_i}\) onto the same space \(M_i/N_i\), since \(X_i\) surjects onto \(K_i/J_i\). By choosing bases of their kernels and complements, there is an invertible linear change \(U_i\) of \(\mathbb F_p^{r_i}\) aligning the two surjections. Lift its coefficients to integers. For each generator x of \(X_i\), the difference \(q(x)-q'(U_ix)\) belongs to \(N_i=q'(J_i)\); choose \(j_x\in J_i\) realizing that difference. Assign \(g(x)=U_ix+j_x\). Each image is in \(K_i\), so this defines an endomorphism with \(q'g=q\). Modulo p the matrix of g is block upper triangular, because the coordinates in blocks with larger exponent are divisible by p; its diagonal blocks are \(U_i\), since \(J_i\) has only p-multiples on its own block. Hence g induces an invertible map on \(G/pG\). A finite abelian p-group endomorphism invertible mod p is surjective (iterate \(G=gG+pG\)), and thus an automorphism. This proves uniqueness up to automorphism of G. Isomorphic flags reduce to the same-target case.

**Order.** If \(gH\subseteq H'\) for some automorphism g, the induced epimorphism sends each mark onto the corresponding mark because each \(K_i\) is characteristic. Conversely, for a flag epimorphism f, the maps \(f q_H\) and \(q_{H'}\) have exactly the same marked images, so the lifting argument gives \(q_{H'}g=f q_H\); thus \(gH\subseteq H'\). Strict containment increases subgroup order; every comparable pair has a saturated chain of actual subgroups with index-p steps. This proves the rank formula.

For arbitrary finite abelian groups, take products of these primary flag orders. The classical height-preserving extension results for finite abelian p-groups give related background (e.g. Hunter–Richman–Walker, *Finite direct sums of cyclic valuated p-groups*, Pacific J. Math. 69 (1977)); the argument here is elementary and gives the capacities and exact order explicitly. No claim is made that the orbit-equivalence portion is previously unknown.

## 2. Two exponent blocks: exact bounded-subgroup reformulation

Take \(G=R_a^r\oplus R_b^s\), \(R_t=\mathbb Z/p^t\), \(a>b\), \(d=a-b\), with both multiplicities positive. A flag is just a pair \(M\le E\) with
\[
p^aE=0,\quad p^d E\subseteq M\subseteq E[p^b],\quad
\nu(E/M)\le r,\quad \nu(M/p^dE)\le s,
\]
where \(\nu\) is minimal number of generators. The capacity formulas follow because \(N_1=pM+p^d E\), \(N_2=M+pE\).

Let \(D=E^\vee=\operatorname{Hom}(E,\mathbb Q/\mathbb Z)\) and \(N=M^\perp\). Finite abelian duality gives an equivalent model by marked subgroups
\[
p^aD=0,\quad p^bD\subseteq N\subseteq D[p^d],\quad
\nu(N)\le r,\quad \nu(D[p^d]/N)\le s. \tag{2.1}
\]
Indeed the dual of \(E/M\) is \(N\), the dual of \(M/p^d E\) is \(D[p^d]/N\), and \(\nu\) is invariant under duality. Thus equivalence is isomorphism of marked pairs \((D,N)\). Order is reverse strict marked embedding: the orbit of \((D,N)\) lies below that of \((D',N')\) exactly when there is an injection \(j:D'\hookrightarrow D\) with \(j^{-1}(N)=N'\). This follows by dualizing the flag epimorphism, using exactness of finite duality and the equality \(f(M)=M'\). This model applies to all high projections and pure-low intersections, including the previous graph slice.

## 3. Gap three is not uniformly prime-independent

**Theorem 2.** Fix \(b\ge6\), \(r,s\ge3\), and take \(G_p=R_{b+3}^r\oplus R_b^s\). For every prime p its subgroup orbit poset has at least p distinct classes at rank \((b+3)r+bs-21\). Consequently the sizes of these posets are unbounded as p varies, and they cannot all be isomorphic across primes.

The construction uses a bounded exponent-three submodule parameter family inspired by M. Schmidmeier, *Bounded Submodules of Modules*, arXiv:math/0408181, Corollary 15 (a classical source of parameter families). We give exact generators and an independent modular proof, not a reliance on a printed formula. The new application is the capacity check (2.1) and transfer to the two-exponent orbit question.

Let \(D=R_7x_1\oplus R_6x_2\oplus R_4x_3\oplus R_3x_4\oplus R_1x_5\), of length 21. For each \(\lambda\in\mathbb F_p\) define
\[
u=p^4x_1+px_4+x_5,\quad
v=p^3x_2+p^2x_3+x_5,\quad
w_\lambda=p^3x_3+\lambda p^2x_4,\qquad
N_\lambda=\langle u,v,w_\lambda\rangle .
\]
The three generators have respective orders \(p^3,p^3,p\) and are independent: read first coordinate, second coordinate, then third. Therefore \(\nu(N_\lambda)=3\) and \(N_\lambda\subseteq D[p^3]\). For b=6, \(p^bD=\langle p^6x_1\rangle=\langle p^2u\rangle\); for larger b it is zero. In \(D[p^3]/pD[p^3]\) use the five basis classes of \(p^4x_1,p^3x_2,px_3,x_4,x_5\). The images of u,v,w are respectively \(e_1+e_5,e_2+e_5,0\); their span has dimension 2. Thus \(\nu(D[p^3]/N_\lambda)=3\). All conditions (2.1) hold for \(a=b+3\), so these pairs give actual G-orbits, not just abstract submodule examples.

To distinguish parameters, write \(l=(7,6,4,3,1)\). Every automorphism T of D has coordinate matrix \(A_{ij}=p^{\max(l_i-l_j,0)}t_{ij}\), with every \(t_{ii}\) a unit mod p: modulo p the distinct-length blocks are triangular. Suppose \(TN_\lambda=N_\mu\). Express
\[
Tu=\alpha u+\beta v+\gamma w_\mu,\quad
Tv=\delta u+\epsilon v+\zeta w_\mu,\quad
Tw_\lambda=\eta p^2u+\theta p^2v+\kappa w_\mu.
\]
Here the coefficient types are forced by the independent generator orders; all subsequent equalities are mod p. From Tu, compare the leading indicated coordinate layers:
* row 1 at \(p^4\): \(t_{11}=\alpha\);
* row 2 at \(p^3\): \(0=\beta\);
* row 3 at \(p^2\): \(t_{34}=\beta=0\);
* row 4 at p: \(t_{44}=\alpha\);
* row 5: \(t_{55}=\alpha+\beta=\alpha\).

From Tv:
* row 2 at \(p^3\): \(t_{22}=\epsilon\);
* row 3 at \(p^2\): \(t_{33}=\epsilon\);
* row 4 at p: \(0=\delta\);
* row 5: \(t_{55}=\delta+\epsilon=\epsilon\).

In these comparisons all other terms have strictly higher valuation or vanish in the cyclic block. Thus the five diagonal residues coincide with a common nonzero \(t\), and \(t_{34}=0\). In Tw, compare row 3 at \(p^3\): \(t_{33}+\lambda t_{34}=\kappa\), so \(\kappa=t\). Row 4 at \(p^2\) gives \(\lambda t_{44}=\mu\kappa\). Since t is a unit, \(\lambda=\mu\). This proves pairwise inequivalence for every p, including p=2.

All pairs have D-length 21. Theorem 1 therefore gives p distinct classes at the stated rank, necessarily pairwise incomparable. For each fixed p0 the total number of orbits is finite; choosing a prime larger than that number gives a different poset size. This proves failure of uniform prime independence in this range. It does **not** show that any two different primes yield different sizes, nor recover p from an intrinsic fiber of exact cardinality p. In particular it does not resolve the entire §4(2).

## 4. Remaining obligations

The exact marked-subgroup model permits use of bounded-submodule classifications, including exponent-three families, without assuming that all orbits arise from graphs. For the gap-three case the remaining tasks are intrinsic prime recovery (not merely unbounded cardinality), smaller b or one multiplicity equal to two, and exact order comparison in any finite/tame residual classes. General larger-gap small-b cases also remain. No original question is promoted; other candidate records and their priority/Figure 9 holds are unchanged.
