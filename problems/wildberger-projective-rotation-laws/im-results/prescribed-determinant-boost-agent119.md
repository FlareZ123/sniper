# Prescribed determinant boost factorization, over ordered and arbitrary fields
Agent119, 2026-12-12. Arithmetic companion, no new original-problem count.

## Statements

Let F be a field of characteristic different from two, D in F*,
G=diag(1,D), M*=G^-1 M^t G. A boost ray is an invertible self-adjoint
matrix of nonzero trace, up to scalar. Over ordered F with D>0 call
it physical if it has a positive-definite representative. Let
P be invertible, N=det P. Call P a half-turn if P*=-P.

**Ordered-field exact prescribed determinant theorem.** Given
positive a,b,c with abc=N>0, P or -P is ABC with physical
positive-definite representatives of these exact determinants
if and only if P is not a half-turn. Given positive a,b,c,e with
abce=N, such a four-factor decomposition always exists.
Consequently any prescribed sequence of at least four positive
spinor classes with product equal to the class of N is realizable;
for length three the only obstruction is the half-turn.
These are statements over arbitrary ordered fields, not just R.

**General field theorem.** Over an infinite F, or finite F with
|F|>=7, given any nonzero a,b,c with abc=N, every non-half-turn
is ABC exactly (without the sign ambiguity), with self-adjoint,
nonzero-trace factors of these determinants. Every P, including
the half-turn, admits four such factors with arbitrary prescribed
nonzero determinants whose product is N. The half-turn triple
criterion over any odd-characteristic F is given below.
For finite F with q>=7 the earlier prescribed-sign theorem in
[finite-boost-width-agent119.md](finite-boost-width-agent119.md)
also covers the half-turn triple, after rescaling representatives.

## Ordered-field proof (constructive)

For non-half-turn P the quadratic form u=v^t G P v is not
identically zero. Pick v with u nonzero, change P to -P if needed,
and scale v by 2 if necessary to ensure u^2 != a N. Write
l=v^t G P=(l1,l2) and w=(-l2,l1)^t/u. Then T=[v,w] has determinant
one, and Q=T* P T is lower triangular with diagonal u,N/u.
Set A0=diag(a,1). R=A0^-1 Q has diagonal lambda=u/a, mu=N/u,
both positive and distinct, determinant N/a.
Write R=S L S^-1 with L=diag(lambda,mu) and
S=[[1,0],[R21/(lambda-mu),1]]. Put
B0=S diag(b,1) S*, C0=S^{-*}diag(lambda/b,mu)S^-1.
Then A0 B0 C0=Q; their determinants are a,b,N/(ab)=c.
Undo congruence by setting A=T^{-*}A0 T^-1,
B=T B0 T*, C=T^{-*}C0 T^-1. Each is positive-definite under G
and determinants are unchanged. Necessity follows from the
trace obstruction in [boost-kernel-width-agent119.md](boost-kernel-width-agent119.md):
three positive-definite factors cannot have skew-adjoint product.

For four factors take A=diag(k,a/k), k=1 or 2. At least one choice
makes R=A^-1 P non-skew: if both were skew, P11=P22=0 and the
equations P12/k + D k P21/a=0 for k=1,2 would force P12=P21=0.
Apply the triple theorem to R with determinants b,c,e, prepend A.
For arbitrary squareclasses, choose representatives with exact
product N (adjust the last by a square); for longer words use
arbitrary positive diagonal factors for the extra prescribed determinants.
Projective signs are irrelevant.

### Strict Lean certificate

[sims/PrescribedBoost119.lean.gz](../sims/PrescribedBoost119.lean.gz),
blob e3e4be8f523afc288d919cae462346d283a413da,
decompressed SHA256 4d8908878151cdf69002ab7703e97e4b089c035998fd455ae6024fef8c78450c.
It imports the preceding [BoostWidth119.lean.gz](../sims/BoostWidth119.lean.gz)
(blob 6831144e7248bab5294e27dbdff9b529c941cf11).
Reproduce from sims in an empty scratch directory:
```sh
gzip -dc /path/to/sims/BoostWidth119.lean.gz > BoostWidth119.lean
gzip -dc /path/to/sims/PrescribedBoost119.lean.gz > PrescribedBoost119.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o BoostWidth119.olean BoostWidth119.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true PrescribedBoost119.lean
```
Both declarations projective_three_prescribed_iff and
projective_four_prescribed passed on Lean 4.36.0-rc2 with only
[propext, Classical.choice, Quot.sound]. The certificate concerns the ordered theorem.

## General field proof

Use v,w,T,Q as above without a sign restriction. In addition require
w^t G w != 0. This can be ensured by avoiding the zero set of the
nonzero quadratic form (perp(v^t G P))^t G perp(v^t G P).
The two nonzero quadratic polynomials have a common nonzero
complement over infinite F; over F_q they exclude at most 4q
of q^2 vectors by the degree bound. (The first is nonzero
precisely when P is not skew.) Hence the choice is possible
for q>=7 as well.

Replace A0 by diag(alpha,a/alpha) with alpha nonzero. Choose alpha
so A=T^{-*}A0T^-1 has nonzero trace and the diagonal values
lambda=u/alpha, mu=N alpha/(au) of R=A0^-1 Q are distinct.
The second condition excludes at most two alpha. The first is a
nonzero Laurent polynomial of degrees +1,-1, excluding at most two:
trace(A)=trace(A0 (T*T)^-1), and the (1,1) entry of (T*T)^-1
is nonzero since w is anisotropic (det T=1).
There are at least six nonzero choices in the finite case.

As before write R=S diag(lambda,mu) S^-1 with S lower unitriangular,
and F0=T S. Its second column is w, still anisotropic. Choose beta!=0
and set
 B=F0 diag(beta,b/beta) F0*,
 C=F0^{-*} diag(lambda/beta,mu beta/b) F0^-1.
Then ABC=P exactly and determinants are a,b,c. Both traces are
nonzero Laurent polynomials in beta with at most two roots each:
trace(B) uses the diagonal of F0*F0, whose (2,2) entry is nonzero;
trace(C) uses its inverse diagonal, whose (1,1) entry is nonzero.
Thus some beta works. All factors are self-adjoint and invertible,
with nonzero trace, so define boost rays.

For arbitrary P choose A=diag(alpha,a/alpha) with nonzero trace,
and A^-1 P non-skew. Trace excludes at most two choices.
If P has a nonzero diagonal entry the residual is automatically
non-skew. Otherwise the residual condition is
a P12 + D alpha^2 P21 !=0, excluding at most two choices
since P is invertible. Apply the triple theorem. No positivity
was used here, and all determinant values are literal.

## Exact half-turn triple criterion for any characteristic !=2

Write P=t0 J, t0!=0, J=[[0,D],[-1,0]], J^2=-D I.
Let a,b,c be nonzero with product det P. In coordinates
A=xI+r E+s F, B=yI+u E+v F,
E=diag(1,-1), F=[[0,D],[1,0]], x,y nonzero,
det A=x^2-r^2-Ds^2=a, det B=y^2-u^2-Dv^2=b.
Set Z=r^2+Ds^2, dot=ru+Dsv, wedge=rv-su.
The unique C=(AB)^-1 P is self-adjoint iff xy+dot=0;
its trace is nonzero iff wedge !=0. These follow by multiplying
the adjugate of AB by J, since the skew coefficient is xy+dot
times t0/(ab), and its scalar coefficient D*wedge*t0/(ab).
Its determinant is c automatically.

If Z!=0, the weighted dot/wedge identity yields the exact
necessary and sufficient condition: there are x,y,h !=0 and r,s
with Z=r^2+Ds^2=x^2-a !=0 and
```
a y^2 + D h^2 = -b Z .
```
Indeed dot=-xy, wedge=h determine u,v uniquely since the linear
coefficient determinant is Z. Their norm is (dot^2+D h^2)/Z=y^2-b.
If Z=0 then x^2=a, r,s not both zero (dot=-xy nonzero), so
-D is a square and a is a square. Conversely when both are squares,
pick x^2=a, any y!=0 and a nonzero isotropic z=(r,s).
Pick a vector z' with dot(z,z')=-xy; adding a multiple of z
does not change dot and changes norm by a nonzero linear term
(2 dot=-2xy), so make its norm y^2-b. The weighted identity
forces its wedge nonzero. This gives the extra sufficient case.
The union of these two cases is an exact characterization.
Over ordered F,D>0 and positive a,b,c the displayed equation is
impossible (Z>0) and the isotropic case impossible, agreeing
with the ordered theorem. No claim is made of a simpler local-global
criterion for general F.

The general-field proof and half-turn criterion are analytic,
not included in the Lean check. They extend the earlier finite-field
sign and ordered-field kernel-width proofs. External novelty and
independent review remain open.
