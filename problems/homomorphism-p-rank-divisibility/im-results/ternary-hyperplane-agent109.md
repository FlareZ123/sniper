# Sharp ternary gain six and the complete three-variable hyperplane classification

## Statement

Let `V=F_3^3`, `P=Sym(V)=F_3[x,y,z]`, and let `q` be a nonzero quadratic. Put `S=(F_3 q)^perp` in the symmetric bilinear coefficient arrays, so `dim S=5`. A central actor power functional `alpha:S->F_3` is represented by a class `Q in P_2/<q>`. The exact shear tensor theorem identifies its gain with

\[
\delta(q,Q)=\dim P_3/\left(qV+\langle w^3+Qw:w\in V\rangle\right).
\]

Multiplication by nonzero q is injective on V, so `dim(P_3/qV)=10-3=7`. Define the F_3-linear map

\[
C_Q:V\longrightarrow P_3/qV,\qquad w\longmapsto w^3+Qw.
\]

Then `delta=7-rank(C_Q)=4+dim ker(C_Q)`.

**Classification theorem.** The maximum is 6. Equality holds if and only if

\[
q=\lambda l m,\qquad
Q\equiv-l^2-m^2\pmod q,
\]

where `lambda != 0` and l,m are independent F_3-linear forms. In this case `ker(C_Q)=<l,m>`. All equality pairs form a single orbit under `GL_3(F_3)`, with representative

\[
q=xy,\qquad Q=-x^2-y^2.
\]

Since every nonzero scalar of F_3 squares to 1, the stated Q-class is independent of the choices of signs of the two factors, or their interchange. A scalar change in q does not change S or the quotient.

## Proof of the equality classification

Write `K=ker(C_Q)`. Suppose `dim K>=2`. A two-dimensional F_3-subspace has four one-dimensional subspaces. At most two of these are linear factors of q. We may therefore choose independent `u,v in K` neither of which divides q. In the polynomial unique factorization domain, the relations

\[
q\mid u(u^2+Q),\qquad q\mid v(v^2+Q)
\]

imply `q|(u^2+Q)` and `q|(v^2+Q)`. Consequently

\[
q\mid u^2-v^2=(u-v)(u+v).
\]

Both sides have degree two. Since u,v are independent and the characteristic is not two, `u-v` and `u+v` are independent. Thus q has two distinct linear factors l,m, whose span is `<u,v>` and is contained in K.

The equations `C_Q(l)=C_Q(m)=0` now give

\[
m\mid(l^2+Q),\qquad l\mid(m^2+Q).
\]

Extend l,m to a basis l,m,z. Comparing coefficients after setting m=0 and l=0 yields

\[
Q=-l^2-m^2+c l m
\]

for some c in F_3. Conversely this class makes `C_Q(l)=C_Q(m)=0`. But

\[
C_Q(z)=z^3-l^2z-m^2z\notin(lm),
\]

as is evident from its `z^3` coefficient. Hence K is exactly `<l,m>`, the rank is one, and delta is six. In particular rank zero is impossible in this three-variable hyperplane class. If the equality condition fails, K has dimension at most one, so delta is four or five.

This proof does not use a characteristic-zero cubic polarization. The duality uses actual symmetric tensor coefficients, paired with ordinary monomials.

## Explicit tensor form

For `q=xy`, S is the five-dimensional space of symmetric coefficient arrays B satisfying `B(x,y)=0`. Thus it is supported on

\[
x^2,\ y^2,\ z^2,\ xz,\ yz.
\]

The prolongation consists of the seven free symmetric coefficients

\[
T_{xxx},T_{yyy},T_{zzz},T_{xxz},T_{yyz},T_{xzz},T_{yzz};
\]

the coefficients `T_xxy,T_xyy,T_xyz` vanish. Choose

\[
\alpha(B)=-B(x,x)-B(y,y).
\]

The ternary root equations at x and y vanish identically, while the equation at z is exactly

\[
T_{zzz}=T_{xxz}+T_{yyz}.
\]

This is one nonzero equation on seven coefficients, so the gain is six. For a symplectic shear extension with extraspecial half-rank `s>=3`, support this construction on any three-dimensional subspace. The shear theorem then gives

\[
|H|=3^{2s+6},\qquad c(H)=(-1)^s3^{s^2+6}.
\]

This is an infinite attainment family. The construction alone does not establish an unrestricted minimum over all finite groups. Any such claim needs the separate order exclusions.

## Every power class, with exact multiplicities

For each fixed q there are `3^5=243` Q-classes. The following counts are analytic, and the accompanying exact linear algebra program independently reproduces all of them.

| Quadratic q, up to scalar and GL_3(F_3) | delta=4 | delta=5 | delta=6 |
|---|---:|---:|---:|
| Double line `x^2` | 222 | 21 | 0 |
| Distinct split lines `xy` | 217 | 25 | 1 |
| Irreducible rank two `x^2+y^2` | 230 | 13 | 0 |
| Rank three `x^2+y^2+z^2` | 230 | 13 | 0 |

These are the four projective quadratic types over F_3: diagonalization applies in odd characteristic, rank-two forms are split or anisotropic, and the two discriminant classes in odd rank are identified by scaling q.

Here is a direct count that avoids relying on the census for the theorem. A projective vector `[w]` lies in the projectivized kernel precisely when `q|w(w^2+Q)`.

**Irreducible q.** All w are coprime to q, so each of the 13 projective vectors specifies the single class `Q=-w^2 mod q`. These classes are distinct: a collision would force the irreducible q to divide `(w-v)(w+v)`. Thus 13 classes have a one-dimensional kernel, and the other 230 have zero kernel. The argument applies to either irreducible quadratic type.

**Double line `q=l^2`.** For the factor direction `[l]`, the condition is `l|Q`. Modulo `l^2`, this is the nine-element subspace `Q=l(am+bz)`. For each of the other 12 projective vectors the class is `Q=-w^2 mod l^2`. All 12 are distinct, because two independent linear factors cannot have product divisible by `l^2`; none belongs to the preceding nine classes. Thus there are 21 classes of kernel dimension one and 222 of dimension zero.

**Distinct lines `q=lm`.** The factor direction `[l]` is killed for exactly the nine Q-classes

\[
Q\equiv-l^2+m(am+bz)\pmod {lm}.
\]

The factor direction `[m]` gives another nine-element affine plane. Their intersection is the unique equality class `Q=-l^2-m^2`. Their union therefore has 17 elements. The two remaining projective directions inside `<l,m>` specify that same equality class. Each of the nine projective directions outside `<l,m>` specifies a new, distinct class `Q=-w^2 mod lm`; no such class lies in either affine plane. Consequently the nonzero-kernel union has 26 elements: one of kernel dimension two and 25 of dimension one. The remaining 217 have zero kernel.

## Exact reproducibility

[`ternary_hyperplane109.py`](../sims/ternary_hyperplane109.py) uses only Python's standard library. It enumerates one representative of every Q-class by setting a pivot coefficient of Q to zero modulo q, forms the three rows `q*x_i` and the three rows `x_i^3+Q*x_i`, and computes their exact rank over F_3. The four distributions above, including the unique maximizer for `q=xy`, are asserted. All 972 cases pass.

The finite calculation checks the coefficient-array model independently of the factorization proof. It is not a classification of all finite groups or of all five-dimensional shear spaces in arbitrary ambient dimension. The general upper bound for arbitrary ambient dimension is the separate Gotzmann argument; combined with this witness, that bound is sharp at actor cost five.
