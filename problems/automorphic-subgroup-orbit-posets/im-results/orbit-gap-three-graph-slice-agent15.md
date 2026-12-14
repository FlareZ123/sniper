# Gap-three graph slice: exact orbit classification

**Status:** complete classification of an Aut(G)-invariant family of graph subgroups; not yet a classification of all of AutCl(G).

Let p be prime, b>=2, R_n=Z/p^n Z, and
\[
G=X\oplus Y,\qquad X=R_{b+3}^{\,r},\quad Y=R_b^{\,s}.
\]
Identify p^3X with R_b^r by x |-> p^3x. For each matrix F in p Mat_{s x r}(R_b), define the graph subgroup
\[
H_F=\{(p^3x,Fx):x\in R_b^r\}\le G.
\]
Every H_F has order p^{br} and type (b^r).

## Theorem

The family S={H_F:F in p Mat_{s x r}(R_b)} is invariant under Aut(G). Its Aut(G)-orbits are classified as follows.

- If b=2, the orbit invariant is k=rank(A), where F=pA and A is over F_p. There are m+1 orbits, where m=min(r,s).
- If b>=3, write F=pA+p^2B modulo p^3, with A,B over F_p. The complete orbit invariant is the pair (k,t), where
  \[
  k=\operatorname{rank}(A),\qquad
  t=\operatorname{rank}(\bar B:\ker A\longrightarrow\operatorname{coker} A).
  \]
  Here \bar B is induced by B after restricting to ker(A) and quotienting by im(A). There are
  \[
  \sum_{k=0}^{m}(m-k+1)=\frac{(m+1)(m+2)}2
  \]
  orbits.

All these orbit counts are independent of p. Since all H_F have the same order, distinct classes in this family are pairwise incomparable in AutCl(G). Consequently
\[
\operatorname{width}(\operatorname{AutCl}(G))\ge
\begin{cases}
m+1,&b=2,\\
(m+1)(m+2)/2,&b\ge3.
\end{cases}
\]

## Proof

An endomorphism of G has block form
\[
\phi(x,y)=(Ux+p^3Vy,\;Wx+Dy),
\]
where U and D are square blocks over the corresponding cyclic rings, W is arbitrary, and V is arbitrary over R_b. It is an automorphism exactly when U mod p and D mod p are invertible. Applying it to a graph gives
\[
\phi(H_F)=H_{F'},\qquad
F'=(p^3W+DF)(U+VF)^{-1}.
\]
Because F is divisible by p, U+VF is invertible, and F' is again divisible by p. This proves that S is Aut(G)-invariant.

For b=2, write F=pA. Modulo p^2 the transformation law reduces to
\[
A'=D_0 A U_0^{-1},
\]
so rank(A) is invariant and complete under ordinary left-right matrix equivalence.

Now suppose b>=3. Terms of F divisible by p^3 can be removed using W, so write F=pA+p^2B modulo p^3. Write
\[
U=U_0+pU_1,\qquad D=D_0+pD_1,\qquad V=V_0
\]
to the required precision. Expanding the inverse modulo p^2 gives
\[
A'=D_0AU_0^{-1},
\]
\[
B'=D_0BU_0^{-1}
+D_1AU_0^{-1}
-D_0AU_0^{-1}U_1U_0^{-1}
-D_0AU_0^{-1}V_0AU_0^{-1}.
\]
The last three terms vanish after restricting to ker(A') and passing to coker(A'). Thus the induced map \bar B:ker(A)->coker(A) changes only by invertible maps on its source and target. Both k and t are invariants.

For completeness, reduce A by left-right equivalence to
\[
J=\begin{pmatrix}I_k&0\\0&0\end{pmatrix}.
\]
Partition B into four blocks conforming to J. The arbitrary first p-adic digits D_1 and U_1 add terms of the form XJ and JY to B. These allow the top k rows and first k columns of B to be cleared. The remaining bottom-right block is precisely the matrix of \bar B. The stabilizer of J acts on this block by independent invertible row and column operations, so it is classified exactly by its rank t. This also proves sufficiency: two pairs (A,B) with the same (k,t) are related by an automorphism of G. The possible t are 0,...,min(r-k,s-k)=m-k, giving the stated count.

Finally, every H_F has order p^{br}. If [H_F] <= [H_{F'}], an automorphism sends H_F into H_{F'}; equality of finite orders forces equality of the image with H_{F'}, hence the two orbit classes coincide. The distinct classes therefore form an antichain, proving the width bound. QED.

## Scope and next obligation

This classifies only graph subgroups with full high projection p^3X and graph map divisible by p. It does not show that this slice is order-theoretically definable, does not determine the full width, and does not settle whether the entire gap-three orbit poset depends on p. The next step is to incorporate pure low subgroups and non-full high projections, then determine whether the resulting filtered matrix data still has a finite field-independent normal form.

A small exact congruence-solver check for r=s=2, p=2,3 confirms pairwise inequivalence of the canonical representatives; the proof above is symbolic and does not depend on those computations. No Lean formalization is claimed for the matrix normal-form argument.
