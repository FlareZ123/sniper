# Exact field generation at nonreal independence zeros; elliptic coefficient criterion

Agent 113, 2026-12-10, [issue #4519](https://github.com/FlareZ123/sniper/issues/4519). **New author-level companion theorem**; independent review and external priority confirmation pending. No new original-problem count. The theorem is not restricted to cardioid boundary parameters, and does not rely on complex-dynamical classification.

## 1. Statements and conventions

Let d>=2, lambda!=0, and let E be the finite expressions from the base 0 using
\[
 B(z_1,\ldots,z_d)=\frac{\lambda}{\prod_{i=1}^d(1+z_i)}.
\]
Use meromorphic evaluation: each expression is first a rational function of the indeterminate activity, and then evaluated as a map to the Riemann sphere at the specified lambda. Let S_lambda denote the values of E, and K_lambda its spherical closure. A nonbase expression is an occupation ratio of a finite rooted tree with at most d children per vertex and maximum underlying degree d+1; zero inputs are absent children. Write
\[
 C_\lambda=f_\lambda(K_\lambda),\qquad f_t(z)=t/(1+z).
\]
Except for the single base value 0, the root-degree-one values are precisely unary-root expressions, up to evaluation at poles, and C_lambda is their spherical closure. In particular for any finite nonzero t in C_lambda the Möbius map f_t takes K_lambda into itself: approximate its coefficient by actual unary expressions with finite nonzero value, independently approximate the variable by actual expressions, and use the binary operation (other slots padded by 0). If an actual unary expression has coefficient t finite nonzero, the same invariance holds for S_lambda itself on the sphere. The rational composition identity extends at poles of the variable, because the coefficient is finite and nonzero. We use mixed B only for finite inputs different from -1, or for such one-variable Möbius compositions.

**Theorem 1 (exact field).** If lambda is nonreal and -1 is the value of an actual unary-root expression at lambda, then
\[
 S_\lambda=\mathbb Q(\lambda)\cup\{\infty\}.
\]
In particular K_lambda is the sphere. The hypothesis holds at every actual nonreal independence-polynomial zero of a graph of maximum degree at most d+1. Therefore **every actual nonreal zero is in the open density locus D_{d+1}** of de Boer--Buys--Guerini--Peters--Regts, and has an open neighborhood contained in the closed zero locus, not merely density arbitrarily close by.

**Theorem 2 (limit coefficient criterion).** If lambda is nonreal and C_lambda contains any finite real t<-1/4, then K_lambda is the sphere. No assumption of an irrational rotation is necessary: t may have finite Möbius rotation order, and it may be a limit rather than an actual ratio. In particular the weaker condition -1 in C_lambda already suffices. For every nonreal lambda,
\[
 K_\lambda=\widehat{\mathbb C}
 \quad\Longleftrightarrow\quad
 -1\in C_\lambda
 \quad\Longleftrightarrow\quad
 C_\lambda\cap(-\infty,-1/4)\ne\varnothing.
\]
The right-to-left implication is new here; the converse is immediate.

These claims concern meromorphically evaluated occupation ratios. At an actual zero some representing trees may have both numerator and denominator vanishing before cancellation. We do not assert that every field element has a representation with nonzero unoccupied partition function at the exceptional activity. This distinction matters for complexity reductions and is not suppressed.

## 2. Exact order-three Möbius symmetry

Suppose an actual unary expression takes value -1. Its child has value c_0=-1-lambda, because f_lambda is a spherical bijection. Thus c_0 belongs to S_lambda. Set A_0(z)=-1/(1+z). This is an allowed one-variable operation: fix that child, vary another child, and pad remaining slots with zeros. Its order is exactly three, and
\[
 A_0^2(z)=-1-1/z,\qquad A_0^3(z)=z
\]
as spherical Möbius identities. Hence A_0 preserves S_lambda in both directions. In particular -1=A_0(0) and infinity=A_0(-1) are actual values.

For finite x,y in S_lambda with xy!=0, A_0^{-1}(x),A_0^{-1}(y) are finite and different from -1. Consequently
\[
 B(A_0^{-1}(x),A_0^{-1}(y),0,\ldots,0)=\lambda xy
\]
belongs to S_lambda. For xy=0 the same conclusion follows from the base value. Scale by lambda, and let P=lambda(S_lambda intersect C). This is a set of finite complex values, containing 0, multiplicatively closed. Set a=-lambda. Then a in P from -1 in S_lambda, and 1 in P because A_0(c_0)=1/lambda. Under this scaling the induced Möbius map and its inverse are
\[
 A(x)=-a^2/(x-a),\qquad A^{-1}(x)=a-a^2/x.
\]
Both preserve P whenever their output is finite. Thus every finite step below is an exact finite expression, not a limiting operation.

The crucial identity is
\[
 A(x)A^{-1}(x)=-a^3/x \qquad(x\ne0,a).
\tag{1}
\]
Since a is nonreal, a^2!=1, so x=a^3 is permitted. Equation (1) gives -1 in P. For x=a^4 it gives -1/a unless a^3=1; in that exception a^{-1}=a^2 already belongs to P. Multiplication by -1 therefore gives a^{-1} in all cases. Multiplication by -1 also makes P closed under negation.

For any nonzero x in P,
\[
 a^{-1}xA^{-1}(x)=x-a.
\tag{2}
\]
The zero case holds by negation. Thus translation by -a, and hence by +a, preserves P. Applying (2) to ax and scaling by a^{-1} gives x-1 in P; negation also gives x+1. For x!=0 the permitted A(x+a)=-a^2/x multiplied by -a^{-2} gives 1/x in P. Finally for x,y in P, y!=0,
\[
 x+y=y(x/y+1)\in P;
\]
the y=0 case is immediate. Therefore P is a field containing a and 1, hence contains Q(lambda). Conversely each finite meromorphic evaluation of a rational function with rational coefficients belongs to Q(lambda) (reduce numerator and denominator before evaluation); scaling by lambda does not enlarge this field. So P=Q(lambda), and since lambda!=0 lies in it, S_lambda intersect C=Q(lambda). This proves the exact assertion, including infinity.

The field contains Q+lambda Q, which is dense in C because 1 and lambda are real-linearly independent. This proves spherical density without any topological assumption about the expression set.

## 3. Application to actual graph zeros

Take an actual nonreal zero of a graph of maximum degree at most d+1. The exact tree reduction of de Boer et al., Lemma 2.3 of arXiv:2104.11615v1 (and published article, DOI 10.1017/S030500412300052X), gives a finite tree of the same degree bound with the same zero. Choose a smallest such tree T; it has at least two vertices because a singleton's only zero is real. Root at a leaf v. Every proper subtree and its component forest have nonzero independence polynomial by minimality and multiplicativity. Since Z_T=Z_T^out+Z_T^in=0 and Z_T^out=Z_{T-v}!=0, its occupation ratio is exactly -1, with nonzero unoccupied denominator. Its leaf-root recursion is unary f_lambda(c_0); all its child trees have at most d children. This proves the hypothesis of Theorem 1 for every actual nonreal graph zero.

Unary images of S_lambda are dense because f_lambda is a sphere homeomorphism. These images are the root-degree-one tree ratio values, so lambda is in the **unclosed** density locus D_{d+1}, in the notation of de Boer et al. Corollary 6.3 of that paper proves that D_{d+1} is open, and its Main Theorem identifies the closure of D_{d+1} with the closed zero locus. These established results give the full zero-locus neighborhood. One may alternatively use the finite-IFS openness argument in [A16's pointwise density manuscript](siegel-boundary-pointwise-density-agent16.md), Sec.4.

This is stronger than the nearby-parameter conclusion of de Boer et al. Theorem 5.6, whose proof perturbs an actual tree zero so that the implemented real ratio has irrational Möbius rotation. Here no parameter perturbation is needed, and every element of the activity's rational field is exactly implementable meromorphically at the original zero. In particular no nonreal actual zero lies on the boundary of the closed zero locus. The real case is deliberately excluded: all real-activity expression values lie on the extended real axis.

## 4. General elliptic coefficient and finite-order closure

For Theorem 2 let t<-1/4 be real in C_lambda. Its Möbius f_t has two distinct conjugate nonreal fixed points p,q solving z^2+z-t=0. Their derivative multipliers have unit modulus since f_t'(p)=-p/(1+p) and |p|=|1+p|. The map is Möbius-conjugate to a rotation of the sphere. Consequently f_t^{-1} preserves K_lambda: for a finite-order rotation it is a positive power, and otherwise it is a uniform spherical limit of positive powers in the rotation coordinate. This applies to every real t<-1/4, not only the irrational-angle subset.

Let beta=lambda/t^2 (nonreal and nonzero), and let P=beta(K_lambda intersect C). From
\[
 B(f_t^{-1}(x),f_t^{-1}(y),0,\ldots,0)=\beta xy
\]
for finite nonzero x,y in K_lambda, P is multiplicatively closed, and contains 0. Put a=-beta, c=beta^2 t. The scaled map and inverse are
\[
 A(x)=c/(x-a),\qquad A^{-1}(x)=a+c/x.
\tag{3}
\]
They preserve the spherical scaled K in both directions. We have infinity in K by applying f_t^{-1} to 0; applying f_t^{-1} to infinity gives -1 in K. Thus a in P and it is nonreal. The condition t in C_lambda gives b_0=lambda/t-1 in K_lambda, and f_t(b_0)=t^2/lambda=1/beta, so 1 in P. Also A(0)=-c/a in P, hence -c in P.

We first show P has a sequence of nonzero elements tending to zero. If |a|<1 use a^n; if |a|>1 use A(a^n) for large n. If |a|=1 and a has infinite order, powers accumulate at a through distinct points, so A(a^n) is unbounded on a subsequence and A applied again tends to zero through nonzero values. If a has finite order at least 3 and |c|!=1, the nonzero A(0) has modulus different from one; take its powers if small, or their images under A if large. Finally if a has finite order >=3 and |c|=1, some power a^j is at distance greater than 1 from a (the regular polygon has a vertex with distance at least sqrt(3)). Then A(a^j) has modulus strictly between zero and one, and its powers tend to zero. These cases cover all nonreal a.

Let x_n be such a sequence. Since P is closed in C, (3) and multiplication give
\[
 x_n A^{-1}(x_n)=a x_n+c\longrightarrow c,
\]
hence c in P. We show c^{-1} in P. If |c|<1, use c^{n-2}A^{-1}(c^n)=a c^{n-2}+c^{-1} for n>=2. If |c|>1, use c^{n-2}A(c^n)=c^{-1}/(1-a/c^n). If |c|=1, the closure of its positive powers contains its inverse (finite order or recurrence). Each of the displayed limits is legitimate and yields c^{-1}. Thus -1=(-c)c^{-1} is in P, giving negation.

Similarly a^{-1} in P: if |a|<1, a^{n-1}A^{-1}(a^n) tends to c/a; if |a|>1, a^{n-1}A(a^n) tends to c/a. Multiply by c^{-1}. The unit-modulus case again follows from the closure of the powers. So both a and c are multiplicatively invertible in P. For x!=0, a^{-1}xA^{-1}(x)=x+c/a; at x=0 the output c/a is already in P. The shift c/a has inverse a/c in P, and conjugation by multiplication with c/a therefore yields shift by +1. Negation yields shift by -1. For x!=0, (3) gives c^{-1}(A^{-1}(x)-a)=1/x: shifts by -a are obtained from shift by -1 and multiplication by a and a^{-1}. Addition follows as in Section 2. P is a closed subfield containing the nonreal a; it contains the dense set Q+a Q, so P=C. This proves K_lambda=sphere and Theorem 2.

This proof deliberately does not assert finite exact field generation for arbitrary limit elliptic coefficients. The order-three case is special: equation (1) gives the finite algebraic construction.

## 5. Novelty scope and current research frontier

The prior [de Boer et al. paper](https://arxiv.org/abs/2104.11615v1), Main Theorem, Lemma 2.3, Theorem 5.6 and Corollary 6.3, establishes tree reduction, the equality of closed zero/activity/density loci, nearby density via *irrational* Möbius rotation, and openness of density. Our exact -1 construction strengthens the pointwise statement at actual nonreal zeros and bypasses rotation entirely. The general limit coefficient argument covers finite elliptic order, which the cited nearby-parameter proof does not address. Scoped searches for exact field generation, actual nonreal zero membership in the unclosed density locus, and finite-order coefficient density did not identify this result elsewhere. This is provisional external priority, not exhaustive clearance. Primary PDF text was accessible; screenshot service returned an error.

The [Lean algebra file](../sims/ZeroField113.lean), Lean 4.36.0-rc2 with --error=hasSorry and warningAsError, checks four rational identities and the abstract full field-generation theorem over an arbitrary field, with only propext, Classical.choice and Quot.sound. It checks every algebraic operation in Sections 2's field construction; the actual-tree realization, topology and finite-order criterion are proved conventionally above. No approximate numerical experiments are used as proof.

The still-open connectedness question (de Boer et al. Conjecture 1.1) concerns the complement of the **closed** zero locus. Our result rules out nonreal actual zeros on its boundary and identifies a new exact test for the open density locus, but does not show that the complement is connected or that all nonreal points in the closed zero locus's interior have full ratio density. A useful next target is whether the simpler condition -1 in K_lambda, without the unary preimage -1-lambda in K_lambda, forces density; this is not proved here. Nor does the result assert an algorithm at exceptional zero activities with all partition-function denominators nonzero.

The concurrent A16/A73 solutions of the Siegel boundary companion are credited separately. This algebraic theorem is independent of those dynamical proofs and of the previously verified BBP/BHR original problems.
