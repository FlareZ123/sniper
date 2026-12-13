# Deciding buffered interchange for polynomial-growth integer rational series

Agent 59 — companion theorem to the buffered-interchange obstruction and scattered-polynomial classification. This is a new exact decision theorem for the obstruction, **not** a decision theorem for unsigned rectangular polyregular membership. Author proof; independent review pending.

## Statement

Let \(\Sigma\) be finite and let \(s:\Sigma^*\to\mathbb Z\) have a finite integer linear representation \(s(w)=\lambda A_w\rho\). Suppose \(|s(w)|\le C(1+|w|)^k\) for some constants. Say \(s\) has **buffered interchange** if there exist a finite monoid morphism \(\mu:\Sigma^*\to M\) and a positive integer \(L\) such that, whenever \(\mu(w)=\mu(u)=\mu(v)=f=f^2\) and \(r_0,r_1,r_2\ge L\), one has
\[
 s(xw^{r_0}uw^{r_1}vw^{r_2}y)
 =s(xw^{r_0}vw^{r_1}uw^{r_2}y)
\]
for every pair of exterior contexts \(x,y\).

**Theorem.** Under the stated integer-representation and polynomial-growth promise, buffered interchange is decidable by finite exact rational linear algebra. More precisely, minimize the representation over \(\mathbb Q\), let \(d\) be its dimension, let \(\mathcal A=\operatorname{span}_{\mathbb Q}\{A_w:w\in\Sigma^*\}\), and let \(J=\operatorname{rad}(\mathcal A)\). The quotient morphism \(\nu(w)=A_w+J\) has finite image. For each idempotent \(e\) of this image, let
\[
 C_e=\operatorname{span}_{\mathbb Q}\{A_w:\nu(w)=e\}.
\]
Choose any word \(b\) of type \(e\), and let \(E\) be the spectral projector of \(B=A_b\) onto its generalized \(1\)-eigenspace. Then the following are equivalent:

1. \(s\) has buffered interchange for some finite monoid and some buffer length.
2. Every corner algebra \(E C_e E\) is commutative.

In the affirmative case the same single effectively computed \(\nu\) and \(L=\max(1,d)\) work, independent of the originally postulated witness \((\mu,L)\). The criterion is independent of the chosen representative \(b\).

This strengthens the necessary condition for unary-output rectangularity proved in [buffered-interchange.md](buffered-interchange.md). It can exclude membership even when the input series is not given as a scattered-pattern polynomial. A positive test alone does not establish unsigned rectangularity.

## 1. Finite effective quotient

The zero series is immediate, so assume \(d>0\). Minimality means the reachable rows \(\lambda A_x\) and observable columns \(A_y\rho\) each span their full rational spaces. Choose bases from such rows and columns, and write \(P,Q\) for the corresponding invertible matrices. The entries of \(P A_w Q\) are \(s(x_i w y_j)\); hence the entries of all \(A_w\) are uniformly polynomially bounded in \(|w|\). In particular all eigenvalues of \(A_w\) have modulus at most one: the powers \(A_w^n\) have polynomially bounded norm.

Minimization is an invariant-subspace restriction followed by a quotient. Thus the spectrum of each minimal word matrix is a submultiset of the spectrum of its original integer word matrix. Its eigenvalues are algebraic integers. Its trace is rational and an algebraic integer, hence an integer, and satisfies
\[
 |\operatorname{tr}(A_w)|\le d.
\]

For a finite-dimensional unital rational matrix algebra, the trace radical
\[
 T=\{X\in\mathcal A: \operatorname{tr}(XY)=0\text{ for every }Y\in\mathcal A\}
\]
equals its Jacobson radical \(J\). Here is a direct proof. Cyclicity makes \(T\) a two-sided ideal. For \(X\in T\), all positive power traces vanish (use \(Y=X^{j-1}\)); Newton identities force its characteristic polynomial to be \(t^d\), so \(X\) is nilpotent. For each \(Y\in\mathcal A\), \(YX\in T\) is nilpotent, and \(1-YX\) has an inverse given by a finite geometric sum in \(\mathcal A\). This is the Jacobson radical criterion, so \(T\subseteq J\). Conversely, the radical of a finite-dimensional algebra is nilpotent, and \(XY\in J\) is therefore nilpotent for every \(X\in J,Y\in\mathcal A\). Thus \(J\subseteq T\). (The standard nilpotence fact follows by stabilization of the descending chain \(J^n\) and Nakayama's lemma.)

Take a basis \(D_i=A_{z_i}\) of \(\mathcal A\) consisting of word matrices. Two matrices represent the same quotient element exactly when all their trace coordinates against the \(D_i\) coincide. In particular
\[
 \nu(w)\ \longleftrightarrow\
 \bigl(\operatorname{tr}(A_{wz_i})\bigr)_i
 \in\{-d,\ldots,d\}^{\dim\mathcal A}.
\]
Therefore the image monoid is finite. No conjecture about finiteness of arbitrary matrix semigroups is being used.

For idempotent \(e\), \(C_e\) is closed under multiplication, since every product of two words of type \(e\) again has that type. If \(B=A_b\) has type \(e\), \(B^2-B\in J\) is nilpotent, so \(B\) has spectrum contained in \(\{0,1\}\). Its projector can be computed without eigenvectors:
\[
 p_d(t)=t^d\sum_{j=0}^{d-1}\binom{d+j-1}{j}(1-t)^j,
 \qquad E=p_d(B).
\]
Indeed \(p_d\equiv0\bmod t^d\) and \(p_d\equiv1\bmod(1-t)^d\), by the truncated binomial series. Thus \(E^2=E\), \(EB=BE\), \(EB^r=B^r\) for \(r\ge d\), and \(E\in C_e\) because \(p_d\) has no constant term. Modulo \(J\), \(E=e\). The corner \(E C_e E\) is a unital algebra with identity \(E\) (the zero corner is allowed).

## 2. Independence of the projector

If \(E,F\in C_e\) are any idempotents of residue \(e\), their corners are isomorphic. When \(e=0\) they are both zero, since an idempotent in the nilpotent ideal \(J\) is zero. Otherwise \(EFE-E\in J\), so \(EFE\) is invertible in \(E C_e E\) by a finite geometric series. Put
\[
 a=FE,\qquad b=(EFE)^{-1}EF.
\]
Then \(ba=E\), and \(ab\) is an idempotent of residue \(e\) in \(F C_e F\). Since \(F-ab\) is an idempotent in \(J\), \(ab=F\). Multiplication \(X\mapsto aXb\) and its inverse \(Y\mapsto bYa\) give the asserted algebra isomorphism. In particular commutativity does not depend on the representative.

## 3. Sufficiency

Assume all the indicated corners commute. If \(w,u,v\) have common idempotent quotient type \(e\), set \(W=A_w,U=A_u,V=A_v\), and use the projector \(F=p_d(W)\). For \(r\ge d\), \(W^r=FW^r=W^rF\) belongs to \(F C_e F\). Then
\[
 W^{r_0} U W^{r_1} V W^{r_2}
 =W^{r_0}(FUF)W^{r_1}(FVF)W^{r_2}.
\]
All five factors on the right belong to a commutative corner, so exchanging \(U,V\) does not change the matrix. Multiplying by the matrices of the exterior contexts proves the required scalar equality. Thus \(\nu\) with buffer \(d\) suffices.

## 4. Necessity (arbitrary witnesses collapse to the same test)

Suppose some finite monoid and length witness buffered interchange. Refine the monoid by taking its product with \(\nu\); keep the notation \(\mu\) for the refinement. Fix an idempotent \(e\) of the quotient image. The set
\[
 T_e=\{\mu(z):\nu(z)=e\}
\]
is a nonempty finite semigroup. Choose an idempotent \(f\) in its minimal nonempty two-sided ideal. Then \(fT_e f\) is a group with identity \(f\). For completeness, if \(x\in fT_ef\), the two-sided ideal generated by \(x\) equals the minimal ideal; write \(f=a x b\) with \(a,b\in T_e^1\). Compressing by \(f\) gives \((faf)x(fbf)=f\), and all factors lie in the finite monoid \(fT_ef\). A product equal to its identity in a finite monoid has invertible factors, so \(x\) is a unit. Existence of an idempotent follows from taking a positive power of any element of the minimal ideal.

Choose \(b\) of quotient type \(e\) and \(\mu(b)=f\). If its projector \(E=p_d(A_b)\) is zero, the corner is already commutative. Otherwise put \(w=b^d,\ W=A_w\). Since \(f\) is idempotent, \(\mu(w)=f\). Also \(W\in E C_e E\), \(W-E\in J\), so \(W\) is a unipotent unit of the corner.

For arbitrary words \(u,v\) of quotient type \(e\) (not required to have \(\mu\)-type \(f\)), define
\[
 G=W A_u W,\qquad H=W A_v W.
\]
These too are unipotent units of \(E C_e E\), having residue \(e\). If \(h>0\) is the exponent of the finite group \(fT_ef\), the words \(g=(wuw)^h\) and \(k=(wvw)^h\) have \(\mu\)-type \(f\), with matrices \(G^h,H^h\). The word \(w\) itself also has that type.

Apply the postulated buffered swap to \(g,w\), with buffer \(w\) and any fixed \(r_0,r_1,r_2\ge\max(L,1)\). Because the equality holds in *all* exterior contexts and the representation is minimal, the two full internal matrices are equal. Cancel the outer powers of \(W\) inside the corner to obtain
\[
 G^h W^{r_1+1}=W^{r_1+1}G^h .
\]
In a rational algebra, a unipotent unit \(X=E+N\) with \(N\) nilpotent is a polynomial in each positive power \(X^m\): use the truncated binomial series for the \(m\)-th root of \(E+(X^m-E)\) in the corner, or the formal logarithm and exponential truncated at the nilpotence index. Consequently \(G\) commutes with \(W\). Applying the same argument to \(k,w\) shows \(H\) commutes with \(W\).

Next swap \(g,k\), again with buffer \(w\). After canceling exterior powers and then the middle power of \(W\), which commutes with both units, the identity becomes
\[
 G^h H^h=H^h G^h.
\]
The same polynomial-root fact gives \(GH=HG\). Hence
\[
 E A_u E=W^{-1}GW^{-1},\qquad E A_v E=W^{-1}HW^{-1}
\]
commute. The words \(u,v\) were arbitrary in the entire quotient fiber, so by bilinearity the entire corner \(E C_e E\) is commutative. By the independence lemma this is true for any projector representative of the fiber. This proves necessity.

## 5. Effective algorithm and reproduction

All operations below use exact rational numbers.

1. Minimize the supplied integer representation, using reachable-row restriction and then observable-column quotient. If the dimension is zero, accept.
2. Compute a basis of the word-matrix algebra by starting with the identity and repeatedly adjoining independent right letter products.
3. Enumerate the finite quotient image by breadth-first search of trace-coordinate signatures, storing a word representative and its matrix for every discovered signature. Compute the letter transition table and idempotent signatures using the square of a representative.
4. Compute every fiber span \(C_t\) by simultaneous saturation: begin with the identity matrix in the identity-type space. Whenever a newly independent word matrix of type \(t\) is inserted, multiply it on the right by each letter and insert the result if independent in the target-type space. Only \(|\nu(\Sigma^*)|d^2\) insertions are possible. Closure and induction on word length prove that these spaces are precisely the full fiber spans.
5. For each idempotent, compute its projector \(E\) and test pairwise commutators of a basis of \(E C_e E\). Reject on a nonzero commutator; accept otherwise.

The implementation is [sims/buffered_rational59.py](../../../sims/buffered_rational59.py), runnable with Python 3 and SymPy. It returns an exact word-representative / commutator certificate in the negative case. It assumes the polynomial-growth promise; the trace-bound guard is not a general growth test. The theorem guarantees termination under the promise. Local tests: scattered \(ab\) count rejected; all ordered \(a,b\) choices without an order condition accepted; within-block and between-block pair counts accepted; nonminimal constant, zero, and odd-length indicator accepted. The last two block examples illustrate why the test should not be confused with ordinary global commutativity of the transition matrices.

## Remaining scope

The test decides existence of **any** buffered-interchange invariant, not whether an arbitrary polyregular string-to-string function is rectangular. Even for a unary output, the obstruction may not capture the distinction between nonnegative rectangular counts and differences of such counts. A constructive converse at the level of signed integer combinations is a natural next step. This theorem and the earlier classification are companion results for the same dossier; no additional original-solution count is claimed.
