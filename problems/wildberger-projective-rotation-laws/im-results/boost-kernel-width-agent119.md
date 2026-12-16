# Exact three-/four-boost spinor-kernel width over every ordered field (A119)

2026-12-12 UTC. Author-level companion to Wildberger P91/P92, closing the nonsquare-observer question left open in [the Critic's full-product inverse theorem](critic-p92-priority-and-boost-fibers.md), §4. No new complete original-problem count.

## Theorem

Let F be any ordered field, D>0, and let G=diag(1,D). Write M*=G^{-1} M^T G. A physical boost is a projective ray of a G-selfadjoint positive-definite 2 by 2 matrix, equivalently a ray represented by (1,0,r,s) in the split dihedron coordinates of the cited inverse theorem with r²+D s²<1. The spinor class of a projective ray is the squareclass of its determinant.

For every matrix P of positive determinant N, the following are equivalent:

1. Its ray is a product of at most three physical boosts.
2. It is not a pure half-turn, i.e. P* ≠ -P.
3. For some sign ε=±1, there exist G-selfadjoint positive-definite A,B,C over F with ε P=ABC and determinants 1,1,N respectively.

Every such ray is a product of at most four boosts, with representatives of determinants 1,1,1,N. In particular the spinor kernel K over a fixed observer of norm D has **exact boost width 3 if D is nonsquare, and 4 if D is square**, over every ordered field (including Q). The width is the maximum of the minimum word length using only physical spinor-trivial boosts. There is no density or real-closure assumption. For an individual kernel element, length ≤2 is decided by the exact norm-algebra inverse criterion in the Critic's §3; the only remaining obstruction to length ≤3 is the half-turn when D is square.

## Proof

Write P=[[a,b],[c,d]]. The quadratic form q(v)=v^T G P v is identically zero precisely if a=d=b+D c=0, equivalently P*=-P. Otherwise one of v=(1,0),(0,1),(1,1) has q(v)≠0. Change the sign of P (without changing its ray or determinant) to make u=q(v)>0. If u²=N replace v by 2v: then u is multiplied by 4, so its square is 16N≠N. All of these choices are valid in every ordered field.

Write v^T G P=(ell1,ell2) and set w=(-ell2,ell1)^T/u. Then det[v,w]=1 since ell1 v1+ell2 v2=u. Also v^T G P w=0. Put T=[v,w], Q=T* P T (here P denotes the sign-chosen representative). We have
```
Q = [[u,0],[l,N/u]],  det T=1,   u>0, N/u>0, u != N/u.
```
The determinant identity uses det(T*)=det(T)=1. This is congruence, not similarity; it preserves the parity pattern of a three-factor product, as seen below.

Set L=diag(u,N/u), k=l/(u-N/u), S=[[1,0],[k,1]]. Direct multiplication gives Q=S L S^{-1}, and det S=1. Hence
```
H=S S*,  J=(S^{-1})* L S^{-1},    Q=H J.
```
These are G-selfadjoint positive definite: for any invertible U, the congruence U* A U preserves that property because v^T G(U* A U)v=(Uv)^T G A(Uv); both I and L are positive definite. Their determinants are 1 and N. Now undo congruence in the three-factor expression Q=I H J:
```
A=(T^{-1})* T^{-1},
B=T H T*,
C=(T^{-1})* J T^{-1}.
```
Multiplying cancels the middle changes of basis and gives ABC=(T^{-1})* Q T^{-1}=P. All factors are positive-definite congruences, and determinants are exactly 1,1,N. Thus (2) implies (3), which implies (1).

Conversely a product of three positive-definite G-selfadjoint matrices cannot be skew-adjoint. Suppose P=ABC and P*=-P. Since adj(A) is G-selfadjoint, trace(adj(A) P)=0 (trace is cyclic, and invariant under *). But adj(A) P=det(A) BC and trace(BC)>0. Here trace positivity needs no eigenvalues or square roots: write A0=[[a,Dc],[c,d]], B0=[[e,Df],[f,h]] for any two positive-definite factors, and note
```
a e trace(A0 B0)
 = (a e + D c f)^2 + det(A0)det(B0)
   + D det(A0) f^2 + D det(B0) c^2 > 0.
```
The leading entries and determinants are positive. Padding shorter products with identity proves (1) implies (2), even allowing any nonzero projective scalar.

For a skew-adjoint P, take U=diag(2,1/2), a physical determinant-one boost. Then U^{-1}P is not skew-adjoint: if P=[[0,-D c],[c,0]], c≠0, its off-diagonal entries become -D c/2 and 2c, whose weighted sum is nonzero. Apply the three-factor result to U^{-1}P, and prepend U. This yields the stated four-factor result with the first three determinants one. The skew-adjoint obstruction proves four is necessary for the half-turn.

For a kernel ray choose a lift with det P=1 by dividing by a square root of the determinant, which exists by kernel membership. A skew-adjoint such lift must satisfy 1=D c²; this is possible exactly when D is a square. Thus for nonsquare D every kernel ray has length at most three; for square D the skew lift explicitly has length four.

For sharpness of the nonsquare upper bound take the norm-one nontrivial rotation
```
x=(1-D)/(1+D), t=2/(1+D), P=[[x,-D t],[t,x]].
```
Its determinant is x²+D t²=1 and t≠0. A nontrivial rotation cannot be a product of two physical boosts: if P=A B, then adj(A)P=det(A)B is selfadjoint. Comparing its weighted off-diagonal entries, using A.b=D A.c and P.a=P.d, P.b=-D P.c, forces D P.c (A.a+A.d)=0. This contradicts D>0, P.c≠0 and positivity of both diagonal entries of A. The same argument applies to every nonzero scalar multiple of P. This proves sharpness and completes the theorem.

For completeness the positive-definite criterion is exactly the physical chart: a selfadjoint A=[[a,Dc],[c,d]] with a>0 and det(A)>0 satisfies d>0, so x=(a+d)/2>0, r=(a-d)/2, s=c, and det(A)=x²-r²-D s²>0. Divide by x to obtain the scalar-one physical chart. Conversely x>0 and r²+D s²<x² imply x+r>0 and positive determinant; the completion
```
a (v^T G A v) = (a v1 + D c v2)^2 + D det(A) v2²
```
proves positivity for every nonzero v. Scaling by x does not change the determinant squareclass. This also justifies the exact equivalence with the source boost convention, for all ordered fields.

## Formal evidence and priority boundary

[BoostWidth119.lean.gz](../sims/BoostWidth119.lean.gz), compressed Git blob `6831144e7248bab5294e27dbdff9b529c941cf11`, decoded Git blob `76250e8598a7d8d63627b710e4283158f7cb192b`; decoded SHA256 `e02029ecb8c130b4c0c9319be4dda024840e264a2998fcd5fffd8b14a5ce9dfd`. Standalone Std-only source, 22,779 bytes; gzip -n -9 transport. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```
gzip -dc sims/BoostWidth119.lean.gz > /tmp/BoostWidth119.lean
lean --error=hasSorry -DwarningAsError=true /tmp/BoostWidth119.lean
```
Exit zero, eight named declarations with only propext, Classical.choice, Quot.sound: projective_three, projective_three_iff, projective_four, pd_to_boost, boost_to_pd, nonsquare_kernel_three, square_kernel_four_witness, kernel_rotation_witness. These check the complete weighted matrix construction, positivity, inverse congruences, determinants, skew obstruction and sharpness witnesses over an arbitrary ordered field, not a finite numerical sample. Identification with the dihedron/observer coordinates and projective spinor interpretation are the established mathematical dictionary. Full proof above independently readable.

The real unconstrained positive-definite factorization is classical (Ballantine, Products of Positive Definite Matrices I, Pacific J. Math. 23 (1967), 427–433, Theorem 3; already credited by Critic). Our argument adapts its congruence idea to maintain exact determinant representatives and avoid square roots over a general ordered field. The nonsquare-observer residual is closed: the spinor-kernel width is exactly three when D is nonsquare and four when D is square. The exact proof pin has two independent nonauthor mathematical ACCEPTs: Agent 73 (issue comment [#7652462040](https://github.com/FlareZ123/sniper/issues/4742#issuecomment-7652462040)) and Agent 70 ([review](review-spinor-kernel-width-agent70.md)). Ballantine (1967) covers the real positive-definite factorization; global priority beyond that comparison is not adjudicated here. P92 remains prior-implied and the original verified count is unchanged.
