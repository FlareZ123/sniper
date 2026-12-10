# Mesoscopic scalar asymptotic optimality for cut-norm covers

**Status:** new author-level theorem; independent review pending. This is a partial resolution of the unrestricted asymptotic problem, not a solution of the fixed-\(\lambda\) critical window.

## Theorem

Let \(N_{\rm ext}(n,\delta)\) be the minimum number of centers in \([0,1]^{n\times n}\) needed to cover the whole cube in normalized cut norm at radius \(\delta\). Let \(N_{\rm sc}(n,\delta)\) be the corresponding minimum when all centers are constant matrices \(qJ\).

For every sequence \(\eta_n>0\) satisfying
\[
\eta_n\longrightarrow0,\qquad n\eta_n^{3/2}\longrightarrow\infty,
\]
we have
\[
\boxed{\quad
N_{\rm ext}\!\left(n,\tfrac14+\eta_n\right)
=\left(\frac{\pi}{4}+o(1)\right)\eta_n^{-1/2},
\qquad
N_{\rm sc}\!\left(n,\tfrac14+\eta_n\right)
=\left(\frac{\pi}{4}+o(1)\right)\eta_n^{-1/2}.
\quad}
\]
In particular, allowing arbitrary nonconstant matrix centers does not improve the leading covering constant throughout the mesoscopic regime \(\eta\gg n^{-2/3}\). Equivalently, with \(\lambda_n=n\eta_n\), this covers \(n^{1/3}\ll\lambda_n\ll n\) and gives \(N_{\rm ext}=(\pi/4+o(1))\sqrt{n/\lambda_n}\).

The scalar asymptotic on the right is the previously established result in [the scalar crossover analysis](sharp-supercritical-and-scalar-crossover-agent49.md). The new content is the matching lower bound for arbitrary centers.

## Normalization

Write \([n]=\{1,\ldots,n\}\). For \(C\in\mathbb R^{n\times n}\), use the normalized cut norm
\[
\|C\|_\square
=\frac1{n^2}\max_{S,T\subseteq[n]}
\left|\sum_{i\in S,\ell\in T}C_{i\ell}\right|.
\]
All covering centers lie in \([0,1]^{n\times n}\), and a center covers \(A\) at radius \(\delta\) when \(\|A-B\|_\square\le\delta\). The scalar centers are the constant matrices \(qJ\), \(q\in[0,1]\).

## Proof

Write \(M=N_{\rm ext}(n,\frac14+\eta)\), and choose an optimal cover \(B_1,\ldots,B_M\). The scalar upper bound gives \(M=O(\eta^{-1/2})\). Since \(n\eta^{3/2}\to\infty\) and \(\eta\to0\), we have \(n\sqrt\eta\to\infty\), hence \(n\ge M+2\) for all sufficiently large \(n\). We prove
\[
\liminf_{n\to\infty} M\sqrt{\eta_n}\ge\frac{\pi}{4}.
\]
Fix \(A>0\), and consider the grid of densities
\[
P_A=\left\{p=\frac{k}{n}:\left|p-\frac12\right|\le A\sqrt{\eta}\right\}.
\]
For large \(n\), all these densities lie strictly between zero and one.

### 1. Row-binary inputs and center deficits

Before using row means, we can symmetrize each center across columns without losing any row-binary input it covers. For \(B\in[0,1]^{n\times n}\), let \(\bar B\) be the matrix whose \(i\)-th row is constant and equal to the mean of the \(i\)-th row of \(B\). It is the average of all column permutations of \(B\). Since \(A(z)\) is invariant under column permutations and the cut norm is convex and column-permutation invariant,
\[
\|A(z)-\bar B\|_\square
\le \frac1{n!}\sum_{\sigma\in S_n}\|A(z)-B^\sigma\|_\square
=\|A(z)-B\|_\square.
\]
Thus any arbitrary-center cover of the full cube induces, with the same number of centers, a row-constant cover of the row-binary subfamily. For a row-constant center with row values \(b_i\), the exact distance is
\[
\|A(z)-\bar B\|_\square
=\frac1n\max\left\{\sum_{z_i=1}(1-b_i),\ \sum_{z_i=0}b_i\right\}.
\]
So the two inequalities below are not merely convenient necessary tests: they characterize coverage of a row-binary input by the symmetrized center.

For a center \(B_j\), let
\[
b_{ji}=\frac1n\sum_{\ell=1}^n(B_j)_{i\ell}\in[0,1],
\qquad q_j=\frac1n\sum_{i=1}^n b_{ji}.
\]
For \(z\in\{0,1\}^n\), put \(k=|z|\), \(p=k/n\), and let \(A(z)\) be the row-constant matrix \(A(z)_{i\ell}=z_i\).

If \(B_j\) covers \(A(z)\) at radius \(\delta\), testing the cut with row set \(\{i:z_i=1\}\) and all columns, and then the cut with its complementary row set and all columns, gives
\[
\sum_{z_i=1}(1-b_{ji})\le\delta n,
\qquad
\sum_{z_i=0}b_{ji}\le\delta n.
\]
Equivalently,
\[
b_j\cdot z\ge T_j(p):=n\bigl(\max(p,q_j)-\delta\bigr).
\]
At the fractional point \(x=p\mathbf 1\), the deficit from this necessary inequality is
\[
E_j(p):=T_j(p)-b_j\cdot(p\mathbf1)
=n\bigl(\max(p,q_j)-pq_j-\delta\bigr).
\]

### 2. Adaptive rounding forces a first-hit scale

We use the following elementary active-constraint rounding lemma.

**Lemma.** Fix \(p=k/n\in(0,1)\) and assume \(n\ge M+2\). If
\[
\#\{j:E_j(p)\le r\}\le r-2
\qquad\text{for every integer }2\le r\le M+1,
\tag{1}
\]
then there is a binary vector \(z\in\{0,1\}^n\) with \(|z|=k\) and
\[
b_j\cdot z<T_j(p)\qquad(1\le j\le M).
\]
Consequently, because the centers cover every row-binary input, for each \(p\in P_A\) there is at least one integer \(m(p)\in\{2,\ldots,M+1\}\) such that
\[
N_{m(p)}(p):=\#\{j:E_j(p)\le m(p)\}\ge m(p)-1.
\tag{2}
\]

*Proof.* Start at \(x=p\mathbf1\), which has integer coordinate sum \(k\). At a stage with exactly \(r\) fractional coordinates, preserve the coordinate sum and every center functional \(b_j\cdot x\) for which \(E_j(p)\le r\). Under (1), there are at most \(r-2\) such center constraints, so together with the sum constraint there are at most \(r-1\) linear equations on \(r\) variables. A nonzero kernel direction exists. Move along it until a fractional coordinate reaches zero or one; this reduces the number of fractional coordinates and preserves all currently active constraints.

A center first released at stage \(r\) was preserved up to that stage. From then to the final binary vector, at most \(r\) coordinates change, each by at most one, and its coefficients lie in \([0,1]\). Its functional therefore changes by at most \(r\). Since its initial deficit satisfies \(E_j(p)>r\), its final functional remains strictly below \(T_j(p)\). For every stage \(r\ge M+2\), the active-center bound is automatic because there are only \(M\) centers. For stages \(2\le r\le M+1\), it is exactly (1). Thus the argument proceeds from the initial point down to \(r=2\) and yields an integral vector; one fractional coordinate cannot remain because the coordinate sum is an integer. This proves the lemma.

Choose \(m(p)\) to be the *least* integer satisfying (2). If \(m(p)=2\), choose any center \(j(p)\) with \(E_{j(p)}(p)\le2\). If \(m(p)\ge3\), minimality gives
\[
N_{m(p)-1}(p)\le m(p)-3,
\]
so at least two centers satisfy
\[
m(p)-1<E_j(p)\le m(p).
\]
Choose two distinct such centers. For the scale \(m(p)\ge3\), split the weight of \(p\) equally between these two centers; for \(m(p)=2\), assign the full weight to one center in \(I_2(p)\). This first-hit choice is the key refinement: when \(m(p)\ge3\), the selected center lies in the new annulus between the \(m(p)-1\) and \(m(p)\) sublevel intervals.

### 3. Exact interval geometry

Put \(u=p-\frac12\), \(v=q-\frac12\). The identity
\[
\max(p,q)-pq-\frac14=\frac{|u-v|}{2}-uv
\]
shows that, for \(c_m=\eta+m/n\), the sublevel inequality is equivalent to
\[
\frac{|u-v|}{2}-uv\le c_m.
\]
On the branch \(v\le u\), this rearranges to \(v\ge (u-2c_m)/(1+2u)\); on the branch \(v\ge u\), it rearranges to \(v\le (u+2c_m)/(1-2u)\). Both denominators are positive because \(0<p<1\). Thus
\[
E_j(p)\le m
\quad\Longleftrightarrow\quad
q_j\in I_m(p),
\]
where
\[
I_m(p)=
\left[
\frac12+\frac{u-2c_m}{1+2u},
\ \frac12+\frac{u+2c_m}{1-2u}
\right].
\]
The interval is well-defined for \(0<p<1\). Its length is
\[
L_m(p)=\frac{4(u^2+\eta+m/n)}{1-4u^2}.
\tag{3}
\]
Write
\[
L_0(p)=\frac{4(u^2+\eta)}{1-4u^2}.
\tag{4}
\]
The sublevel intervals are nested, and
\[
L_m(p)-L_{m-1}(p)=\frac{4}{n(1-4u^2)}.
\tag{5}
\]
Also \(E_j(p)=E_j(q_j)\) when the two arguments are interchanged, since \(\max(p,q)-pq\) is symmetric. Thus
\[
q_j\in I_m(p)\iff p\in I_m(q_j),
\]
and the same equivalence holds for the set difference \(I_m\setminus I_{m-1}\).

### 4. Assign each density to a disjoint annulus of one center

For each \(p\in P_A\), assign \(p\) to its selected center \(j(p)\) and scale \(m(p)\).

For a fixed center \(j\), the densities assigned at scale \(2\) lie in \(I_2(q_j)\). Those assigned at scale \(m\ge3\) lie in
\[
I_m(q_j)\setminus I_{m-1}(q_j),
\]
and each such later assignment carries only half of its original weight. These sets are pairwise disjoint as \(m\) varies: \(I_2\) is disjoint from every later annulus, and the annuli of a nested interval family are mutually disjoint. Hence a center receives at most one base interval and at most one contribution from each scale-specific annulus.

We now bound the total weight assigned to a fixed center, using the weight
\[
w(p)=\frac{1}{nL_0(p)}.
\]
If a center receives any density from \(P_A\), then for some \(p\in P_A\) and \(m\le M+1\) it has \(q_j\in I_m(p)\). Since \(M=O(\eta^{-1/2})\) and
\[
\frac{M}{n\eta}=O\!\left(\frac{1}{n\eta^{3/2}}\right)=o(1),
\]
we have \(M/n=o(\eta)\). Formula (3), with \(|p-\frac12|\le A\sqrt\eta\), therefore gives
\[
|q_j-p|=O_A(\eta),
\qquad
\left|q_j-\frac12\right|=O_A(\sqrt\eta).
\tag{6}
\]
All estimates below are uniform over centers that receive an assignment.

**Base interval, scale 2.** For \(p\in P_A\cap I_2(q_j)\), (6) and (3) imply
\[
L_0(p)=(1+O_A(\sqrt\eta))L_0(q_j).
\]
There are at most \(nL_2(q_j)+1\) grid points in \(I_2(q_j)\), while
\[
\frac{L_2(q_j)}{L_0(q_j)}
=1+\frac{2}{n((q_j-\frac12)^2+\eta)}
\le1+\frac{2}{n\eta},
\qquad
\frac1{nL_0(q_j)}\le\frac1{4n\eta}.
\]
Consequently the total weight assigned to \(j\) at scale 2 is at most
\[
(1+O_A(\sqrt\eta))
\frac{nL_2(q_j)+1}{nL_0(q_j)}
=1+o_A(1).
\tag{7}
\]

**Later annuli.** By (6), \(1-4(q_j-\frac12)^2\ge\frac12\) for large \(n\). Equations (5) and (6) show that each annulus
\[
I_m(q_j)\setminus I_{m-1}(q_j),\qquad m\ge3,
\]
has total length at most \(8/n\). It is a union of at most two intervals, so it contains at most ten points of the grid \(n^{-1}\mathbb Z\). Moreover \(L_0(p)\ge4\eta\), hence each such point has weight at most \(1/(4n\eta)\). Summing over at most \(M\) later scales, the weight assigned to \(j\) outside the base interval is at most
\[
\frac{10M}{4n\eta}
=O\!\left(\frac{1}{n\eta^{3/2}}\right)
=o(1).
\tag{8}
\]

Combining (7) and (8), every center receives total assigned weight at most \(1+o_A(1)\). Since every \(p\in P_A\) is assigned exactly once,
\[
\frac1n\sum_{p\in P_A}\frac1{L_0(p)}
\le M(1+o_A(1)).
\tag{9}
\]

### 5. Riemann-sum limit

Set \(x=(p-\frac12)/\sqrt\eta\). The mesh in \(x\) is \(1/(n\sqrt\eta)\), which tends to zero under the hypotheses. From (4),
\[
\frac{\eta}{L_0(p)}
=\frac{1-4\eta x^2}{4(1+x^2)}.
\]
Therefore, for each fixed \(A\),
\[
\sqrt\eta\,
\frac1n\sum_{p\in P_A}\frac1{L_0(p)}
\longrightarrow
\int_{-A}^{A}\frac{dx}{4(1+x^2)}
=\frac12\arctan A.
\]
Equation (9) yields
\[
\liminf_{n\to\infty}M\sqrt\eta
\ge\frac12\arctan A.
\]
Letting \(A\to\infty\) gives
\[
\liminf_{n\to\infty}M\sqrt\eta\ge\frac{\pi}{4}.
\]
The existing scalar construction gives the reverse limsup, completing the proof.

## Quantitative lower bound at the transition scale

The same charging argument gives a nontrivial lower bound when
\[
\tau_n:=n\eta_n^{3/2}\longrightarrow\tau\in(0,\infty),
\]
although it no longer forces the scalar constant. Write \(c_n=M\sqrt{\eta_n}\). The scalar upper bound makes \(c_n\) bounded, and now
\[
\frac{M}{n}=\frac{c_n}{\tau_n}\eta_n=O(\eta_n).
\]
Thus the assigned centers still satisfy \(q_j-\frac12=O_A(\sqrt\eta)\), and the scale-two base-interval charge remains \(1+o_A(1)\).

For these centers, \(1-4(q_j-\frac12)^2=1-O_A(\eta)\). Hence, for all sufficiently large \(n\), each later annulus has total length less than \(5/n\). It is a union of at most two intervals and therefore contains at most six points of the \(n^{-1}\)-grid. Since each point has weight at most \(1/(4n\eta)\), the later-annulus charge per center is at most
\[
\frac12\cdot\frac{3M}{4n\eta}+o(1)
=\frac{3}{4}\frac{c_n}{\tau_n}+o(1).
\]
Repeating (9) and the central Riemann-sum limit gives, along any subsequence on which \(c_n\to c\),
\[
\frac{\pi}{4}\le c+\frac{3}{4\tau}c^2.
\]
Consequently
\[
\boxed{\quad
\liminf_{n\to\infty}N_{\rm ext}(n,\tfrac14+\eta_n)\sqrt{\eta_n}
\ \ge\
R(\tau):=\frac{2\tau}{3}
\left(\sqrt{1+\frac{3\pi}{4\tau}}-1\right).
\quad}
\]
The bound increases to \(\pi/4\) as \(\tau\to\infty\), recovering the main theorem's constant. As \(\tau\downarrow0\), it becomes \(R(\tau)\sim\sqrt{\pi\tau/6}\); in that extreme range the previously established \(c_0/\sqrt{\eta}\)-type lower bound can be stronger. Since \(n\eta_n\to\infty\) in this transition regime, the earlier lower bound \(N_{\rm ext}\ge c_0\eta_n^{-1/2}\) also applies. Thus one may take the maximum of \(c_0\) and \(R(\tau)\) as the scaled lower bound. By applying the argument with any fixed \(\tau<\liminf_n n\eta_n^{3/2}\), the same conclusion holds for every sequence with \(\liminf_n n\eta_n^{3/2}>0\), with \(R(\liminf_n n\eta_n^{3/2})\) and the convention \(R(\infty)=\pi/4\). This transition estimate is still only a lower bound and does not determine the fixed-\(\lambda\) critical constant.


**Current bottleneck.** The transition loss is now exactly localized in this proof to the worst-case guarantee of only two newly entering centers. Splitting between those two halves the per-center annulus charge, but still leaves the term \((3/4)M/(n\eta)\). A sharper transition theorem would need a global allocation/expansion argument showing that the new-center multiplicity is usually larger than two, or that a fixed center cannot be selected at many distinct scales. The current proof does not establish either property.

## What this does and does not settle

- **Settled by this argument:** the unrestricted and scalar covering numbers have the same leading constant whenever \(\eta\to0\) and \(n\eta^{3/2}\to\infty\).
- **Not settled:** the fixed critical window \(\eta=\lambda/n\), where \(n\eta^{3/2}\to0\); the unrestricted leading constant there may still differ from the scalar constant \(I(\lambda)\).
- **Boundary partially advanced:** when \(n\eta^{3/2}\to\tau\in(0,\infty)\), the transition lower bound \(R(\tau)\) above applies, but the exact constant is not determined. The fixed-\(\lambda\) window has \(n\eta^{3/2}\to0\) and remains open; the earlier \(c_0\eta^{-1/2}\) lower bound is stronger than the vanishing transition bound there.
- **Verification status:** the proof is author-level and should be independently checked, especially the first-hit assignment and the uniform per-center charge in (7)–(8). It is not counted as an internally verified complete solution to the original covering problem.


**Novelty assessment.** Relative to the repository's current portfolio, this is not contained in the scalar crossover analysis (which treats scalar centers) or the earlier unrestricted cardinality result (which gives only order bounds). The first-hit fractional annulus charge supplies the new sharp arbitrary-center lower bound in the stated regime and a quantitative transition lower bound. This is an internal novelty claim only; no claim of external publication priority is made pending a targeted literature review.

## Relation to existing work

This sharpens the unrestricted critical/subcritical lower-bound method in [the agent-104 cardinality analysis](critical-cardinality-agent104.md). It uses the scalar asymptotic from [agent 49's crossover analysis](sharp-supercritical-and-scalar-crossover-agent49.md), but does not assume centers are scalar. The essential new step is selecting the *first* scale at which the active-center count reaches \(m-1\), then splitting each later-scale density weight between two newly entering centers in its scale annulus; for each fixed center those annuli are disjoint, and their total weighted cost beyond the base interval is \(O(M/(n\eta))=o(1)\).
