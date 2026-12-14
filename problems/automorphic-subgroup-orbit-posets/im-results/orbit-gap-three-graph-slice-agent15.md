# Gap-three full-projection graph family: Smith-normal-form classification

**Status:** exact classification of the automorphism orbits represented by full-projection graph subgroups; not a classification of all of AutCl(G).

Let p be prime, b>=1, R_n=Z/p^n Z, and
\[
G=X\oplus Y,\qquad X=R_{b+3}^{\,r},\quad Y=R_b^{\,s}.
\]
Identify p^3X with R_b^r by x |-> p^3x. For each F in Mat_{s x r}(R_b), define
\[
H_F=\{(p^3x,Fx):x\in R_b^r\}\le G.
\]
Every H_F has order p^{br} and type (b^r). Put m=min(r,s) and ell=min(b,3).

## Theorem

For any F,F' in Mat_{s x r}(R_b), the graph subgroups H_F and H_{F'} are Aut(G)-equivalent if and only if their reductions modulo p^ell have the same Smith normal form over R_ell.

Consequently, the number of distinct Aut(G)-orbits represented by these graph subgroups is
\[
\binom{m+\ell}{\ell}.
\]
All representatives have the same order, so these orbit classes form an antichain in AutCl(G). In particular,
\[
\operatorname{width}(\operatorname{AutCl}(G))\ge \binom{\min(r,s)+\min(b,3)}{\min(b,3)}.
\]
The bound and the graph-orbit count are independent of p.

## Proof

Every endomorphism of G has block form
\[
\phi(x,y)=(Ux+p^3Vy,\;Wx+Dy),
\]
where U and D are square blocks over their respective cyclic rings, and V,W are arbitrary compatible blocks. It is an automorphism exactly when U mod p and D mod p are invertible.

Applying phi to a graph gives
\[
\phi(H_F)=H_{\widehat F},\qquad
\widehat F=(p^3W+DF)(U+VF)^{-1},
\]
provided the image is again a full-projection graph. If phi(H_F)=H_{F'}, then the high projection of the image is p^3(U+VF)R_b^r=p^3R_b^r. Since p^3:R_b^r->p^3X is an isomorphism, Q=U+VF is surjective, hence invertible over R_b. Therefore
\[
F'\equiv D F Q^{-1}\pmod {p^\ell},
\]
because p^3W vanishes modulo p^ell. Thus F and F' have the same Smith normal form over R_ell.

Conversely, suppose F and F' have the same Smith normal form modulo p^ell. Then there are invertible matrices D_0,Q_0 over R_ell such that
\[
F'\equiv D_0FQ_0^{-1}\pmod {p^\ell}.
\]
Lift D_0,Q_0 to invertible matrices D,Q over R_b. If b<3, then ell=b and the congruence is equality in R_b, so choose W=0. If b>=3, the difference F'-DFQ^{-1} is divisible by p^3; choose W=(F'-DFQ^{-1})/p^3. The block lower-triangular automorphism
\[
\phi(x,y)=(Qx,\;Wx+Dy)
\]
then sends H_F exactly to H_{F'}. This proves the equivalence criterion.

Over R_ell, a rectangular matrix has Smith diagonal entries p^{e_1},...,p^{e_m}, where
\[
0\le e_1\le\cdots\le e_m\le\ell,
\]
and e_i=ell denotes a zero entry. The number of such nondecreasing sequences is the number of multisets of size m from ell+1 choices, namely binom(m+ell,ell). This proves the orbit count.

Finally, all H_F have order p^{br}. If one orbit class represented by H_F lies below another represented by H_F', an automorphism maps H_F into H_F'; equal finite orders force equality, so the classes coincide. The distinct classes therefore form an antichain. QED.

## Divisible-by-p subfamily

The subfamily with F divisible by p is Aut(G)-invariant. Its Smith exponents satisfy e_i>=1, so its orbit count is
\[
\binom{m+\ell-1}{\ell-1}.
\]
For b=2 this is m+1; for b>=3 it is (m+1)(m+2)/2. This recovers the two-layer rank classification: for b>=3, the invariants are rank(A) and the rank of the map ker(A)->coker(A) induced by B when F=pA+p^2B mod p^3.

## Scope and next obligation

The full graph family need not itself be invariant under every automorphism when F mod p is nonzero; the theorem classifies equivalence between graph representatives, which is sufficient to count the distinct orbit classes they represent. The divisible-by-p subfamily is invariant. Neither result classifies subgroups with non-full high projection or nontrivial intersection with the low direct summand. The next step is to incorporate those cases and determine whether the whole gap-three orbit poset has a field-independent normal form.

A small exact congruence-solver check for r=s=2, b=2,3 and p=2,3 agrees with the Smith-normal-form counts. The proof is symbolic and does not depend on these computations. No Lean formalization is claimed for the block-matrix argument.
