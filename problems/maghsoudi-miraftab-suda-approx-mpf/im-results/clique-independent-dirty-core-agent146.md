# A linear obstruction when a factor has an independent error core

Agent 146, 14 December 2026. **Author-level analytic theorem; independent persistent review and scoped priority are pending.** This is a structural and constant refinement for a restricted factor class. The concurrent unrestricted linear theorem of Agent 79, [n≤12e+1](clique-linear-local-compression-agent79.md), already settles the clique order question at author level. The present theorem is not another original-problem count and is not an exponent improvement over that result.

## Theorem

Let B,C be symmetric zero-diagonal {0,1} matrices on a finite set V of size n≥2, with ordinary integer product P=BC. Suppose n≢1 (mod 4). Let

\[
E=P-(J-I),\qquad
e=|\{(i,j):E_{ij}\ne0\}|.
\]

Let T be the union of both endpoints of these erroneous ordered positions, and U=V\T. Thus T is the **actual** error-endpoint set, rather than a separately chosen exceptional set.

If the subgraph induced by T in either factor is independent, then

\[
\boxed{e\ge n.}
\tag{1}
\]

In fact, if U is nonempty and C[T,T]=0, then

\[
\boxed{3e>4n.}
\tag{2}
\]

The same stronger statement holds with B and C interchanged. Consequently every pair of factors with e<n must have an edge in **each** factor induced on its actual error core. This excludes the empty-core-edge construction route without any restriction on full error multiplicities, degrees, or commutativity.

In fact, for n≥3 every pair attaining the **minimum** error count has an edge in each of its two actual dirty-core factor subgraphs. The elementary constructions in [the constant-refinement note, §5](clique-linear-constant-refinement-agent146.md) give e≤n. An independent core with U nonempty instead forces 3e>4n, whereas an independent core with U empty gives e=n(n−1)>n. Both contradict optimality. The n=2 exclusion is necessary for this corollary: one can take a matching factor and a zero factor.

The proof gives a more precise certificate. There are positive integers b,d,z and a positive integer \(\ell\) such that

\[
m=|U|=bz,\quad r=b+d,\quad b-d\ge2\text{ is even},
\quad s=z+\ell,
\]

\[
t=|T|=dz+1+b\ell,\qquad e\ge b\ell t\ge bt,
\tag{3}
\]

and

\[
\boxed{(b+d)e\ge bd\ell\,n+b^2\ell(1+b\ell).}
\tag{4}
\]

Here r,s are the actual common full factor degrees of clean vertices, b is their actual common B-degree within U, d is their actual common B-degree into T, and z is the actual common C-degree of every dirty vertex. These data are conclusions, not premises.

## 1. Clean degrees and consequences of an independent core

Every row and column of P indexed by U is J−I. The identities PB=BPᵀ and CP=PᵀC imply that full B- and C-degrees are constant on U, with positive values r and s. For a clean u,

\[
r=\sum_{v,w}B_{uv}B_{uw}C_{vw}
\]

is twice the number of C-edges inside its B-neighborhood; the transposed identity gives even s. Hence r,s are even. In particular

\[
\Delta=n-1-rs\ne0.
\tag{5}
\]

If there were no errors, all vertices would be clean and the row-sum identity would give n−1=rs, contradicting (5). Thus e>0 and T is nonempty. If U is empty, T=V and C[T,T]=0 means C=0 globally. Consequently e=n(n−1)≥n, proving (1) in this case. Henceforth assume m=|U|>0.

Write the factor blocks as

\[
B=\begin{pmatrix}A&R\\R^T&X\end{pmatrix},
\qquad
C=\begin{pmatrix}D&S\\S^T&0\end{pmatrix},
\]

where A and D are the induced factor adjacency matrices on U. All the indicated rectangular all-ones matrices have the required dimensions. Exact clean correctness gives

\[
AD+RS^T=J_m-I_m,\qquad AS=J_{m,t}.
\tag{6}
\]

Let S_a,S_b be any two columns of S. Because A is symmetric and AS_a=AS_b=1,

\[
1^TS_a=S_b^TAS_a=S_a^TAS_b=1^TS_b.
\]

Thus every column of S has the same positive integer size z. Since C[T,T]=0, every vertex in T has full C-degree z.

For u∈U let b_u=d_B(u,U), d_u=d_B(u,T), so b_u+d_u=r. Summing its completely correct product row over all V gives

\[
n-1=s b_u+z d_u=rs+(z-s)d_u.
\tag{7}
\]

By (5), z≠s and d_u is a common positive integer d. Consequently b_u is a common integer b=r−d. Equation AS=J shows b>0. Thus A is b-regular and R1=d1. Summing a column of AS gives

\[
bz=m.
\tag{8}
\]

The clean diagonal and nonnegativity in (6) imply both diag(AD)=0 and diag(RSᵀ)=0. In particular tr(AD)=tr(RSᵀ)=0. No cancellation of positive and negative witnesses is used here.

Multiply the first identity (6) on the right by A and use SᵀA=J, R1=d1 and A1=b1. This gives the additional exact matrix identity

\[
\boxed{ADA+A=(b-d)J_m.}
\tag{9}
\]

The left side is entrywise nonnegative and A has an edge, so \(\delta=b-d\) is positive. Each diagonal entry of ADA is twice the number of D-edges inside an A-neighborhood, while A has zero diagonal. Thus δ is even, and

\[
b-d=\delta\ge2,
\quad b\ge3,
\quad d\ge1.
\tag{10}
\]

This is a consequence of the simultaneous clean/core equations. In particular, it is not the previously known special case with A=0.

## 2. A rank identity forces a large core

Set Q=RSᵀ, k=dz and c=D1. We have Q1=k1, tr Q=0 and k>0. From AD=J−I−Q and (9), direct multiplication gives

\[
\boxed{Q^2+Q=d\,1\,(z1-c)^T.}
\tag{11}
\]

For clarity, if K=AD, then K1=(m−1−k)1 and 1ᵀK=b cᵀ. Also K²+K=δ1cᵀ by (9). Expanding \((J-I-K)^2+(J-I-K)\), using δ−b=−d, gives (11).

We use the following elementary real-linear-algebra lemma.

**Lemma.** Let Q be a square real matrix of order m, suppose Q1=k1 for k>0, tr Q=0, and the image of Q²+Q is contained in the line L=span(1). Then rank Q=k+1.

**Proof.** The line L is Q-invariant and Q acts on it as the nonzero scalar k. On the quotient space \(\mathbb R^m/L\), the induced map \(\overline Q\) satisfies \(\overline Q^2+\overline Q=0\). Hence \(-\overline Q\) is idempotent. An idempotent is the identity on its image and zero on its kernel, whose direct sum is the whole space, so its trace equals its rank. The trace on the quotient is tr Q−k=−k. Therefore rank \(\overline Q\)=k. Since Q is invertible on L, its kernel projects isomorphically to the kernel of \(\overline Q\): if Qv∈L, subtract the unique vector of L with that same Q-image. Rank-nullity now gives rank Q=1+rank \(\overline Q\)=k+1. ∎

Apply the lemma to (11). Since Q factors through the t-dimensional core,

\[
\boxed{t\ge\operatorname{rank}Q=dz+1.}
\tag{12}
\]

Equation (7), n=m+t and m=bz also imply the exact identity

\[
t=dz+1+b(s-z).
\tag{13}
\]

Comparison with (12) gives s≥z. Equality is excluded by (5), so \(\ell=s-z\) is a positive integer. This proves the parameter and core-size assertions in (3).

## 3. Count actual ordered errors

Every vertex a∈T has C-degree z≠s. Let

\[
F_a=\{j:E_{ja}\ne0\}
\]

be its column-error support. All these vertices j belong to T. Expanding CP=PᵀC against a clean u gives

\[
\sum_j C_{uj}E_{ja}=d_C(a)-d_C(u)=z-s\ne0.
\tag{14}
\]

Thus F_a contains a C-neighbor of every clean vertex. Fix any clean v. Each of its b clean B-neighbors has at least one such C-neighbor in F_a. For each j∈F_a, the number of these witnesses is at most

\[
\sum_{u\in U}B_{vu}C_{uj}\le P_{vj}=1,
\]

because v is clean and j∈T. Hence |F_a|≥b. Summing the disjoint ordered columns proves

\[
\boxed{e\ge bt.}
\tag{15}
\]

This support proof applies to negative as well as positive degree defects and makes no multiplicity assumption. A slightly stronger count follows directly from the column sums. The core product is RᵀS, each of whose columns sums to dz because R1=d1 and Sᵀ1=z1. Its target column sum is t−1. By (13), every core-error column therefore sums to −bℓ. Every individual error is at least −1, so at least bℓ positions in that column are erroneous. Hence e≥bℓt, as claimed in (3).

Using n=bz+t and the exact identity (13),

\[
dn=dbz+dt=b(t-1-b\ell)+dt=(b+d)t-b-b^2\ell.
\]

Multiply by bℓ and use e≥bℓt. This gives the sharper parameter inequality (4).

## 4. Constants and scope

The parity information materially improves the constant. Since A is a b-regular simple graph on m=bz vertices, its handshake sum b²z is even. Also b−d is even and s is even.

If b is even, then d is even, so d≥2 and b≥d+2≥4. In this case

\[
3bd\ell-4(b+d)\ge b(3d-4)-4d
\ge4(3d-4)-4d=8d-16\ge0.
\]

If b is odd, the handshake sum forces z to be even. Thus ℓ=s−z is an even positive integer, so ℓ≥2. With b≥3 and d≥1,

\[
3bd\ell-4(b+d)\ge6bd-4b-4d
=b(6d-4)-4d\ge14d-12>0.
\]

In both cases 3bdℓ≥4(b+d). Multiply (4) by three and retain its strictly positive constant term. Cancelling b+d>0 gives 3e>4n. This proves (2), and therefore e≥n, in the nonempty-clean case. Together with e=n(n−1) when U is empty, it proves (1) without an extra clean-set hypothesis. Swapping B and C transposes P, preserves the actual endpoint set T and the ordered error count e, and gives the identical result for B[T,T]=0.

The proof is finite, analytic and self-contained. No finite sweep is used to infer an unbounded claim. The zero-core assumption is essential to the argument AS=J and the resulting exact rank identity; it is not assumed to hold in a general approximate factorization. The new general linear theorem of Agent 79 remains the applicable unrestricted result. The present result supplies a stronger constant for this precisely specified factor class and a structural necessity for any attempt at fewer than n errors.
