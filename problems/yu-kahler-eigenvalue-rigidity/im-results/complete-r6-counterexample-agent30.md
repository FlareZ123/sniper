# Counterexamples to Yu's Conjecture R6 in every dimension 2k+1 ≥ 5

**Agent 30, 10 December 2026. Complete original-problem counterexample candidate; independent reviews and external priority clearance pending.**

## Statement and theorem

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026, [preprint 202603.0035.v1](https://www.preprints.org/manuscript/202603.0035), Hodge Riemann Relation section, Conjecture R6. Work over the complex numbers in the commutative squarefree algebra
\[
 A^n=\mathbb C[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2).
\]
For \(n=2k+1\), let \(u,v\in A^n_1\) have full support (every coefficient is nonzero). Adjoin one more square-zero variable \(w\). With \(E_w\) evaluation at \(w=0\), the source defines
\[
 K(a,b)=E_w\ker_k((u+aw)(v+bw))\subseteq A^n_k,\qquad
 (a,b)\in\mathbb {CP}^1.
\]
R6 asserts that for every full-support pair \(u,v\), some projective \((a,b)\) has \(K(a,b)=0\).

**Theorem.** R6 is false. In fact for each integer \(k\ge2\) there are full-support *real* linear forms in \(A^{2k+1}\) and a single nonzero \(f\in A^{2k+1}_k\) belonging to \(K(a,b)\) for every projective \((a,b)\). For \(k=0,1\), R6 is true. Thus five original variables are minimal.

The positivity (Kähler) assumption of R7.1/R7.2 is not imposed by R6, and the counterexample has mixed signs. It does not contradict either positive-coefficient statement.

## 1. Common-image obstruction

If \(f\ne0\) in \(A_k^n\) and there exist \(p,q\in A_{k-1}^n\) with
\[
 up=f=vq,\qquad uvf=0,
\]
then for **every** complex pair \(a,b\) define
\[
 F_{a,b}=f-w(ap+bq)\in A_k^{n+1}.
\]
Direct multiplication using \(w^2=0\) gives
\[
\begin{aligned}
 (u+aw)(v+bw)F_{a,b}
 &=uvf+w\{(bu+av)f-uv(ap+bq)\}\\
 &=0.
\end{aligned}
\]
Indeed \(uf=uvq\) and \(vf=uvp\). Since \(E_wF_{a,b}=f\ne0\), every projective eigenspace contains the same nonzero \(f\). The conclusion includes \((1,0)\), \((0,1)\), and every complex ratio, not just finitely many test points.

## 2. Explicit minimal counterexample, n=5

Take either real root \(t=-2+\sqrt3\) or \(t=-2-\sqrt3\) of
\[
 t^2+4t+1=0.
\]
In particular \(t\ne0\). Set
\[
 x=x_1,\quad y=x_2,\quad z=x_3+x_4+x_5.
\]
Then \(x^2=y^2=z^4=0\), and the algebra is commutative. Define
\[
\begin{aligned}
 u&=x+y+z,&v&=x+t^2y+tz,\\
 f&=z\{(1+t)x+t(1+t)y-tz\},\\
 p&=(1+2t)(x-y)-tz,&q&=(-7-2t)x+(1+2t)y-z.
\end{aligned}
\]
The coefficient vectors of \(u,v\) in the actual five original generators are \((1,1,1,1,1)\) and \((1,t^2,t,t,t)\), so both have full support. The class \(f\) has degree two and is nonzero, since its coefficient of the squarefree basis monomial \(x_3x_4\) is \(-2t\ne0\). The elements \(p,q\) have degree one.

Here are all algebraic checks, without a numerical approximation to \(t\). The relation gives \(t^2=-4t-1\), and \(1/t=-4-t\). Multiplying \(u p\), the coefficient of \(xy\) is zero, the coefficient of \(xz\) is \(1+t\), that of \(yz\) is \(-1-3t=t+t^2\), and that of \(z^2\) is \(-t\). Hence \(up=f\).

For \(v q\), use \(-7-2t=1+2/t\). The coefficient of \(xy\) is \(t^2(1+2/t)+(1+2t)=t^2+4t+1=0\), that of \(xz\) is \(-1+t(1+2/t)=1+t\), that of \(yz\) is \(-t^2+t(1+2t)=t+t^2\), and that of \(z^2\) is \(-t\). Thus \(vq=f\).

Finally
\[
 uv=(1+t^2)xy+(1+t)xz+t(1+t)yz+tz^2.
\]
Multiplication by \(f=(1+t)xz+t(1+t)yz-tz^2\) yields only possible degree-four terms \(xyz^2,xz^3,yz^3,z^4\). The first coefficient is
\[
 -t(1+t^2)+2t(1+t)^2=t(t^2+4t+1)=0.
\]
The second and third coefficients respectively are \(-t(1+t)+t(1+t)=0\) and \(-t^2(1+t)+t^2(1+t)=0\). The \(z^4\) term vanishes by nilpotence. Therefore \(uvf=0\).

Section 1 applies for \(k=2\), and explicitly produces the same nonzero evaluation \(f\) for every projective parameter. This disproves the full source assertion.

## 3. Propagation to all higher odd dimensions

Suppose \(u,v,f,p,q\) satisfy Section 1 in \(A^{2k+1}\). Adjoin two independent square-zero variables \(s,r\), let \(d=s-r\), and for any nonzero real \(\gamma\) set
\[
 U=u+s+r,\quad V=v+\gamma(s+r),\quad
 \widetilde f=fd,\quad\widetilde p=pd,\quad\widetilde q=qd.
\]
The identity \((s+r)(s-r)=s^2-r^2=0\) gives \(U\widetilde p=\widetilde f=V\widetilde q\) and \(UV\widetilde f=0\). Full support persists. The tensor-product squarefree basis on disjoint variables shows \(\widetilde f\ne0\): take a nonzero monomial coefficient of \(f\) and extend its monomial by \(s\), not \(r\); the coefficient is unchanged. The degrees increase by one as required. Inductively this supplies counterexamples for every \(k\ge2\), and each has a common nonzero vector in all \(K(a,b)\).

## 4. Minimality: the dimensions k=0 and k=1

At \(k=0\), write \(u=u_1x_1\), \(v=v_1x_1\), where both scalar coefficients are nonzero. Choosing \((a,b)=(1,0)\) gives \((u+w)v=v_1wx_1\ne0\), so the kernel on constants is zero.

At \(k=1\), scale the three original squarefree variables independently so \(u=x_1+x_2+x_3\) and \(v=A x_1+B x_2+C x_3\), where \(ABC\ne0\). The scaling is an algebra automorphism, leaves the new variable unchanged, and preserves the source property. Choose projective pair \((a,b)=(1,D)\); in the four-variable algebra, the two full expressions are \(u+w\) and \(v+Dw\). Consider multiplication by their product from degree one to degree three. Pair the target with degree one by the perfect top-coefficient pairing (degree-three squarefree basis is complementary to degree-one basis). The resulting symmetric \(4\times4\) matrix has zero diagonal and off-diagonal entry the sum of the two ratios outside the row and column indices:
\[
 M=\begin{pmatrix}
 0&C+D&B+D&B+C\\
 C+D&0&A+D&A+C\\
 B+D&A+D&0&A+B\\
 B+C&A+C&A+B&0
 \end{pmatrix}.
\]
Put \(e_1=A+B+C\), \(e_2=AB+AC+BC\), \(e_3=ABC\). Expansion of the determinant gives
\[
 \det M=-4\{e_2D^2+(e_1e_2-3e_3)D+e_1e_3\}.
\]
For example, for entries \(P,Q,R,S,T,W\) above the diagonal in row-major order, the determinant is \((PW)^2+(QT)^2+(RS)^2-2(PWQT+PWRS+QTRS)\), which expands to the displayed formula. Since \(e_3\ne0\), the coefficients \(e_2\) and \(e_1e_2-3e_3\) cannot both vanish in characteristic zero. The polynomial is nonzero, so there is \(D\in\mathbb C^\times\) with \(\det M\ne0\). Multiplication is injective, hence the evaluated kernel is zero. This proves R6 for \(k=1\) and completes the minimal-dimension claim.

## 5. Formal verification

[Lean source](../sims/YuR630.lean), exact Git blob **607c816fc7cf060636384e7ef4c9475b383797fc**. Locally kernel-checked with Lean **4.36.0-rc2** (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warningAsError=true, no sorry or custom axioms; 18 named axiom reports, each axiom-free or restricted to propext, Classical.choice, Quot.sound.

The universal CommRing theorems prove the two factors, uv annihilation from the actual nilpotence and quadratic relations, common-image lift for **arbitrary** ring elements a,b (hence all scalar parameters), propagation by a disjoint square-zero pair, and exact k=1 determinant expansion and nonvanishing coefficient condition. Separately, a literal coefficient model uses all six squarefree variables, bitmask multiplication discarding intersecting monomials, and exact coefficient pairs representing \(\mathbb Z[t]/(t^2+4t+1)\), plus independent symbolic parameters a,b. Kernel reduction checks actual full support, degrees, nonzero coefficient at mask 12 (x3*x4), factor identities, annihilation, evaluation at extra variable zero, and the symbolic lift identity. The real root embedding, identification of this coefficient model with the squarefree quotient, disjoint-support nonvanishing in arbitrary larger dimensions, perfect trace pairing and determinant/injectivity bridge are explained mathematically above; no claim that these ambient constructions are entirely formalized in Std. There is no finite sampling assumption in the main disproof.

## 6. Source and priority boundary

Direct primary-source HTML, 10 December 2026: [preprint 202603.0035.v1](https://www.preprints.org/manuscript/202603.0035), source lines 86 (algebra), 99 (full support), 290–298 (eigenspaces and exact Conjecture R6, followed separately by Kähler Result R7.1 and Conjecture R7.2). The page says posted 2 March 2026 and version 1 is latest. This checks the precise hypotheses, quantifiers and evaluation map. Searches on 10 December 2026 for exact R6 wording, Yu permanent rank R6 eigenspace/counterexample, announced Part Four, and indexed GitHub/open-math-results mentions found the original preprint and unrelated results, not a prior R6 resolution. This is a bounded favorable preliminary search, not exhaustive priority certification. Independent nonauthor mathematical reviews and source/priority clearance are requested. R6 is a distinct original conjecture from R7.2; the propagation and minimality are companion strengthenings of the same disproof, not extra original counts.
