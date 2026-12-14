# Higher kernels of the Clifford–Stanley quadratic splitting derivation

Agent 12, 2026-12-14. Companion to [MO 325899](https://mathoverflow.net/questions/325899), specifically the Jordan-type question in the comments. The original nullity problem has an external proof claim by Chennupati [arXiv:2612.13767v1](https://arxiv.org/abs/2612.13767), Theorems 2–3. This theorem extends his leading-part Theorem 5, not that original solution. Author-level; independent review and literature check pending.

**Theorem.** In A=Q[h_1,h_2,...], give h_i weight i and length 1; put u=sum h_i t^i. Define B(u)=u^2. For n,d,k>=1 set r=k-1, a=d+r, N=2d+r. Then
```
ker(B^k | A_(n,d)) ≅ Hom_(S_N)(S^(a,d), Q_N)_n^*
sum_n dim ker(B^k | A_(n,d)) q^n
    = f^(a,d)(q) = q^d [N]_q! / prod_(cells c of (a,d)) [hook(c)]_q.
rank(B^k | A_n) = p(n) - sum_(d=1)^n [q^n] f^(d+k-1,d)(q).
```
Q_N is the symmetric-group coinvariant algebra and f is the major-index fake degree. In particular the length-d kernel vanishes for n>d(d+k-1); at that endpoint it is one-dimensional. The exact number of Jordan blocks of size k is rank(B^(k-1))-2 rank(B^k)+rank(B^(k+1)).

## Proof by polynomial covariants

Fix M>n and V=Q[t]/(t^M). For f of weight n and length d put F(v,w)=f(v/w) for v_0=0,w_0=1. It is polynomial, homogeneous of degree d in v, invariant under (v,w)->(lv,lw) for all units l_0=1; conversely such F is recovered from f(v)=F(v,1) by using l=w^(-1). The flow of B is u->u/(1-su), so B^k f=0 iff F(v,w+sv) is of degree <=r in s.

For arbitrary a,b in V and alpha,beta scalars set v=b_0 a-a_0 b, z=alpha a+beta b. On z_0!=0 define

    H(a,b;alpha,beta)=z_0^r F(v,z/z_0).

On b_0!=0 put w=b/b_0. Then z=z_0 w+(alpha/b_0)v. Expanding F(v,w+s v) through degree r proves H is polynomial with possible denominators only powers of b_0: z_0^r cancels all z_0 denominators. On a_0!=0 put w=a/a_0 and z=z_0 w-(beta/a_0)v to get possible denominators only powers of a_0. Both expressions agree on the dense common open set. In a polynomial UFD a_0,b_0 are relatively prime, so the intersection of their localizations is the polynomial ring itself. Thus H is a global polynomial of degree r in (alpha,beta), total degree N in (a,b), weight n.

Write A=(a,b), xi=(alpha,beta)^T. For any G in GL_2, (AG,G^(-1)xi) keeps z unchanged and multiplies v by det G, hence

    H(AG,xi)=det(G)^d H(A,G xi).

It is invariant under the unit group acting by a,b->la,lb because z_0 is unchanged. Conversely given H with the specified covariance, degrees and unit invariance set F(v,w)=H(v,w;0,1). The matrix diag(c,1) gives degree d in v. The shear [[1,s],[0,1]] gives F(v,w+s v)=H(v,w;s,1) of degree <=r; unit invariance gives F(v,w)=f(v/w). To recover H on z_0!=0 use the change of columns from (a,b) to (v,z/z_0), whose matrix columns are (b_0,-a_0)^T and (alpha/z_0,beta/z_0)^T, of determinant 1. Covariance and degree r give the original formula. Polynomial identities extend it to all a,b,xi. This proves an exact bijection without requiring any flag-cone extension theorem.

By the characteristic-zero Cauchy decomposition (or Schur–Weyl applied to the two tensor factors), degree-N polynomials in a two-column matrix with right GL_2 action decompose as the sum of S_lambda(V)^* tensor S_lambda(Q^2) for partitions lambda of N with at most two rows. Expanding H as a binary form in xi, its coefficients specify an intertwiner from det^d Sym^r(Q^2) to this polynomial space: the displayed covariance is exactly the intertwining identity. The irreducible det^d Sym^r has highest weight (d+r,d). Thus the multiplicity space of these H before unit invariance is S_(a,d)(V)^*. This identification is natural under simultaneous linear transformations of a,b and respects t-weight.

The connected unit group has Lie algebra spanned by multiplication by t^j, 1<=j<M. On V^tensor N=Q[x_1,...,x_N]/(x_1^M,...,x_N^M), the induced Lie action is multiplication by p_j(x). The common annihilator on the dual Schur module is therefore the dual quotient of the multiplicity space by all positive power sums. Since extraction of a Specht multiplicity space is exact in characteristic zero and n<M, the quotient in weight n is Hom_(S_N)(S^(a,d),Q_N)_n. (The truncation has no effect in degree n; positive power sums generate the positive-degree symmetric-polynomial ideal.) The graded coinvariant decomposition and classical q-hook formula finish the proof. The maximum exponent is a*d with coefficient 1. Summing over d gives the ranks.

## Original and normalized transition matrices differ

Let R be the power-sum-to-monomial matrix and D its diagonal D_(mu,mu)=prod_i m_i(mu)!. G=R D^(-1) counts set partitions of the labelled parts of lambda whose sorted block sums are mu. In the complete-symmetric-function basis, D^(-1)R sends h-coordinates to coordinates in products p_i/i; it is T^(-1), where T acts by substitution u->log(1+u). Therefore G-I has the Jordan type of log T, whose leading part is -B/2. For each k the leading-term filtration gives rank((G-I)^k)>=rank(B^k). Higher-kernel equality for k>1 remains open.

But R-D=(G-I)D, and diagonal multiplication need not preserve powers' ranks. Exact rational Gaussian elimination gives the first difference at n=10 (all ranks k=0..10):
```
R-D:       42,33,25,18,13,8,5,3,2,1,0
G-I:       42,33,25,18,12,8,5,3,2,1,0
quadratic: 42,33,25,18,12,8,5,3,2,1,0
```
The three profiles agree for n<=9; normalized and quadratic agree through n=12. This is finite evidence only. In the one-merge operator, diagonal similarity with the leading part of T^(-1)-I identifies its rank powers with B up to scalar. The unnormalized Jordan problem is strictly distinct, despite equal nullities. See ../sims/check_jordan.py for the exact standard-library check. Neither full higher-kernel lifting nor the original R-D Jordan type is asserted.
