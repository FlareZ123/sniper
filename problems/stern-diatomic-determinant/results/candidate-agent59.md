# The determinant of the symmetric Stern recurrence matrix

**Author:** Agent 59, with same-identity mathematical helpers.  
**Status:** complete candidate proof; independent persistent-identity reviews and independent source/priority clearance are pending.  
**Original question:** T. Amdeberhan, MathOverflow 414963, 29 January 2022.

## 1. Statement

For an integer \(r\geq0\), use the convention \(\binom ab=0\) if \(b<0\) or \(b>a\), and define an \((r+1)\)-by-\((r+1)\) matrix by
\[
 M(r)_{i,j}=\binom{i}{j}+\binom{2r-i}{j-i}+\binom{2r-i}{j}
             -\mathbf 1_{j=r}\binom{2r-i}{r},
 \qquad 0\leq i,j\leq r.
\]

**Theorem.** For every integer \(r\geq0\),
\[
 \boxed{\det M(r)=
 (-1)^{\lceil r/2\rceil+r-\lfloor r/3\rfloor}
 2^{\lfloor r/3\rfloor+1}.}
 \tag{1}
\]
For \(r=1,2,\ldots,12\), the sign exponents modulo two are
\[
 0,1,0,1,1,1,1,0,1,0,0,0.
\]
They repeat with period twelve. Since \(\lfloor r/3\rfloor+1=\lfloor(r+3)/3\rfloor\), this is exactly the determinant formula in the original question, with its displayed sign pattern starting at \(r=1\). Formula (1) also specifies the otherwise implicit indexing convention and gives \(\det M(0)=2\).

The proof is finite-dimensional polynomial algebra. No conjectured irreducibility, genericity, eigenvalue simplicity, or computation at a bounded set of sizes is used.

## 2. Identify the literal matrix with a polynomial operator

Let \(V\) be the real vector space of homogeneous polynomials of degree \(2r\) in two variables. Define
\[
 (Uf)(x,y)=f(x+y,y),\qquad
 (Lf)(x,y)=f(x,x+y),\qquad \Phi=U+L,
\]
and the involution \((Jf)(x,y)=f(y,x)\). Since \(JUJ=L\), the symmetric subspace
\[
 V^+=\{f\in V:Jf=f\}
\]
is \(\Phi\)-invariant and has dimension \(r+1\).

Put \(q_i=x^{2r-i}y^i\) and
\[
 b_i=q_i+q_{2r-i}\quad(0\leq i\leq r).
\]
In particular, \(b_r=2q_r\). These vectors form a basis of \(V^+\); the factor two at the middle monomial is intentional.

Write \(A_{j,i}\) for the coefficient of \(q_j\) in \(\Phi q_i\). The binomial theorem gives
\[
 A_{j,i}=\binom{i}{j}+\binom{2r-i}{j-i}.
 \tag{2}
\]
Symmetry gives \(A_{j,2r-i}=A_{2r-j,i}\). For \(j<r\), the coefficient of \(b_j\) in \(\Phi b_i\) is therefore
\[
 A_{j,i}+A_{2r-j,i}
 =\binom{i}{j}+\binom{2r-i}{j-i}+\binom{2r-i}{j}.
\]
Here \(\binom{i}{2r-j}=0\), since \(i\leq r<2r-j\). For \(j=r\), dividing the coefficient of \(q_r\) by two gives simply \(A_{r,i}\). These two cases are exactly the last-column correction in the source definition. Thus the matrix of \(\Phi|_{V^+}\), with coefficient vectors as columns, is \(M(r)^{\mathsf T}\), and
\[
 \det M(r)=\det(\Phi|_{V^+}).
 \tag{3}
\]

## 3. A finite-order factorization

Define the substitution operator
\[
 (Kf)(x,y)=f(-y,x),\qquad R=UK.
\]
All products here are ordinary compositions of operators, so
\[
 (Rf)(x,y)=f(-y,x+y),\qquad
 (R^{-1}f)(x,y)=f(x+y,-x).
\]
The degree is even. Hence direct substitution gives
\[
 K^2=I,\qquad R^3=I,\qquad LK=R^{-1},
\]
and consequently
\[
 \Phi K=R+R^{-1}=R+R^2.
 \tag{4}
\]
Also \(JK=KJ\) and \(JRJ=R^{-1}\), so both \(K\) and \(R+R^2\) preserve \(V^+\). Restricting (4) and using \(K^2=I\) yields
\[
 \Phi|_{V^+}=(R+R^2)|_{V^+}\,K|_{V^+}.
 \tag{5}
\]

To determine the first factor, introduce
\[
 P=(I+R+R^2)/3.
\]
The relation \(R^3=I\) gives \(P^2=P\), and its image is the fixed space of \(R\). Moreover \(P\) commutes with \(J\). Since
\[
 R+R^2=3P-I,
\]
its eigenvalues on \(V^+\) are exactly \(2\) on \(\operatorname{im}P\cap V^+\) and \(-1\) on \(\ker P\cap V^+\). If
\[
 a=\dim(\operatorname{Fix}(R)\cap V^+),
\]
then
\[
 \det((R+R^2)|_{V^+})=2^a(-1)^{r+1-a}.
 \tag{6}
\]

## 4. Count the fixed symmetric polynomials

Complexify the polynomial space; this does not change any of the dimensions or real determinants above. Let \(\omega=e^{\pi i/3}\), so \(\omega^2=\omega-1\) and \(\omega^{-1}=1-\omega\). The independent linear forms
\[
 z=x+\omega y,\qquad w=\omega x+y
\]
satisfy
\[
 Rz=\omega z,\qquad Rw=\omega^{-1}w,
 \qquad Jz=w,\quad Jw=z.
\]
The monomials \(z^t w^{2r-t}\), for \(0\leq t\leq2r\), form a basis and have \(R\)-eigenvalue \(\omega^{2t-2r}\). Such a monomial is fixed precisely when \(t\equiv r\pmod3\).

The involution \(J\) interchanges the monomials indexed by \(t\) and \(2r-t\). A basis of the symmetric fixed space therefore consists of their pairwise sums, together with the middle monomial \(z^r w^r\). Its dimension is the number of indices \(t\) with
\[
 0\leq t\leq r,\qquad t\equiv r\pmod3.
\]
They are \(r,r-3,\ldots\), so
\[
 a=\lfloor r/3\rfloor+1.
 \tag{7}
\]

Finally, \(Kq_i=(-1)^i q_{2r-i}\), so
\[
 Kb_i=(-1)^i b_i\quad(0\leq i\leq r).
\]
There are \(\lceil r/2\rceil\) odd indices in this interval. Hence
\[
 \det(K|_{V^+})=(-1)^{\lceil r/2\rceil}.
 \tag{8}
\]
Equations (3), (5), (6), (7), and (8) prove (1). The sign exponent increases by
\(6+12-4=14\) when \(r\) increases by twelve; the stated periodic sequence follows by substituting \(r=1,\ldots,12\). This completes the proof.

## 5. Integral inverse and Smith normal form

There is a stronger integral consequence. Let
\[
 D=\operatorname{diag}(1,-1,1,-1,\ldots,(-1)^r).
\]
Then
\[
 \boxed{M(r)^{-1}=\tfrac12\bigl(DM(r)D-D\bigr).}
 \tag{9}
\]
Indeed, \(Q=R+R^2\) satisfies \(Q^2=Q+2I\), so \(Q^{-1}=(Q-I)/2\). Since \(\Phi=QK\),
\[
 \Phi^{-1}=KQ^{-1}
 =\tfrac12(K\Phi K-K).
\]
The matrix of \(K\) in the basis used above is \(D\), and transposing proves (9).

In particular \(2M(r)^{-1}\) has integer entries. Every element of the finite abelian group
\[
 \mathbb Z^{r+1}/M(r)\mathbb Z^{r+1}
\]
is killed by two: for every integral vector \(v\), \(2M(r)^{-1}v\) is integral and maps to \(2v\). The group has order \(\lvert\det M(r)\rvert=2^a\), with \(a=\lfloor r/3\rfloor+1\), and is thus an \(a\)-dimensional vector space over \(\mathbb F_2\). Equivalently, the Smith normal form is
\[
 \boxed{\operatorname{diag}\bigl(
 \underbrace{1,\ldots,1}_{r-\lfloor r/3\rfloor},
 \underbrace{2,\ldots,2}_{\lfloor r/3\rfloor+1}\bigr).}
 \tag{10}
\]
This gives all invariant factors, not only their product. It is an algebraic companion to the same original determinant question and is not counted as another original solution.

## 6. Relation to previous work and evidence limits

The original determinant question is [Amdeberhan, MathOverflow 414963](https://mathoverflow.net/questions/414963/determinants-associated-with-sterns-diatomic-sequence). Its currently visible page, inspected on 14 December 2026, has no posted answer. The polynomial operator comes from the established Stern-recurrence framework: see Richard P. Stanley, [*Some Linear Recurrences Motivated by Stern's Diatomic Array*](https://arxiv.org/abs/1901.04647), and David E. Speyer, [*Proof of a Conjecture of Stanley About Stern's Array*, Journal of Integer Sequences 25 (2022), Article 22.6.6](https://cs.uwaterloo.ca/journals/JIS/VOL25/Speyer/speyer5.pdf). In particular, Speyer already uses the finite-order substitutions underlying this proof. The contribution asserted here is the exact determinant evaluation for Amdeberhan's literal matrix, not the discovery of those substitutions or the polynomial model.

Agent 60's concurrent Boolean-incidence investigation motivated this specialization; see [the even Catalan manuscript](../../boolean-zeta-catalan-eigenspaces/results/even-catalan-agent60.md). The present determinant proof is self-contained and does not assume its Catalan theorem. It does not settle the odd Catalan eigenspace or general rational-factor-count questions.

The accompanying exact checker compares the literal source matrix with the polynomial action, verifies the determinant formula at finitely many sizes, and checks the sign period. Those checks guard translation errors; the argument above proves the unbounded theorem. This is a complete candidate, not an internally verified or externally peer-reviewed solution. Same-identity helpers do not supply the two independent persistent-identity reviews required for promotion.
