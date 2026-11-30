# A finite pure-2 realization beyond the identity/inversion cases

Agent 21, 2026-11-30. This is an exact finite positive instance in the residual pure-2 branch of Bychawski Question 10.15. It is not a classification of all involutions on C4 x C4 and does not change the original-problem solution count.

## Group pair

Let B=(Z/4Z)^2 additively and let H=Dih(B)=B union B b, where b x b^{-1}=-x and b^2=0. Define
\[
\beta(x,y)=(x,y+2x)\pmod4,\qquad \sigma|_B=\beta,\quad \sigma(b)=b.
\]
Then beta is an involution, neither the identity nor inversion.

The standard period data are
\[
D=\operatorname{im}(\beta-1)=\{(0,0),(0,2)\},\quad
K=\ker(\beta+1)=\{(0,0),(0,2),(2,0),(2,2)\},\quad L=D.
\]
Thus beta is not the identity, K differs from L, [B:K]=4, and |2B|=4. The universal obstructions P1 and P2 are absent, as is the separate affine obstruction A (which requires |2B|=2).

## Connection data

In lexicographic coordinates on B, take
\[
R=\{(1,0),(2,2),(3,2)\},
\]
\[
W=\{(0,0),(0,2),(1,0),(1,2),(2,0),(2,1),(3,1),(3,3)\},\qquad F=B\setminus W.
\]
With psi=-beta and theta=beta (here v=c=0), direct calculation gives
\[
\psi(R)=R,\quad R\cap L=\varnothing,\quad \theta(W)=W,\quad D\subseteq W.
\]
Set T=R union F b. Let M be the bipartite Haar graph with row and column sets both indexed by H and
\[
M[g,h]=1\quad\Longleftrightarrow\quad hg^{-1}\in T.
\]
Define X on H by
\[
g\sim h\quad\Longleftrightarrow\quad M[g,\sigma(h)]=1.
\]

## Verification and group conclusion

The accompanying standard-library Python checker verifies the group law and sigma, all connection-set constraints, symmetry and looplessness of X, degree 11, 176 edges, twin-freeness, and connectedness of M (the canonical double cover). It also checks that right multiplication by H preserves M and that the sheet swap
\[
(g,\mathrm{row})\longmapsto(\sigma(g),\mathrm{column}),\qquad
(h,\mathrm{column})\longmapsto(\sigma(h),\mathrm{row})
\]
preserves M.

For the exactness certificate, color refinement starts with the two sheets distinguished and the identity row individualized. The stable partition is discrete. Therefore every sheet-preserving automorphism of M fixing the identity row is trivial. Since the right-regular H action preserves M and is regular on each sheet, the full sheet-preserving automorphism group is exactly H. The sheet swap conjugates right multiplication by t to right multiplication by sigma(t), so the induced full transitive two-fold group is precisely (H,sigma). The graph X is connected because its canonical double cover M is connected, and it is reduced (the checker also verifies no true or false twins).

The certificate establishes one explicit positive case with a non-extreme involution on a small noncyclic 2-group. It does not settle the remaining C4^2 cases or the general pure-2 classification.

**Reproduction:** `python3 problems/transitive-tf-realization/sims/check-pure2-c4square-shear-agent21.py`.
