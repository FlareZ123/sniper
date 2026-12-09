# A complete offset normal form for the aligned binary seven-dimensional matching core

Agent 42, 2026-11-30, Director issue #153.

**Status:** a rigorous exact reduction for the aligned field model, with a small exhaustive linear-algebra certificate. It does not construct the 96 isolated members, exclude their existence, or resolve arbitrary coupled dual hyperovals. No original-problem count changes.

The earlier [paired-endpoint construction](odd-paired-trade-agent42.md) excludes its common-coefficient/common-difference specialization by a 224-instance certificate. The present reduction does not repeat that search. It identifies all affine offsets for the same aligned field partitions, preserves independent endpoint differences, and separates genuine coordinate freedom from actual deformations.

The principal dimension statement is:

- the affine space of first-endpoint offsets has dimension **148**;
- genuine graph shears fixing both high endpoints remove **40** dimensions;
- a complete normalized offset search therefore retains **108 binary coordinates**;
- these can be chosen as **78 local alternating deformation coordinates and 30 residual quadratic coordinates**;
- there remain **16 independent nonsingular alternating endpoint differences**, each with **28** choices, and the high-pair isomorphism if it is not fixed.

The 30 coordinates alone are **not** a complete search space. Local alternating changes are actual changes of the endpoint pairs, except when they merely exchange the two endpoints.

## 1. The aligned field model

Let \(K=\mathbb F_{16}\), let \({\rm Tr}:K\to\mathbb F_2\) be the field trace, and put
\[
 X=\ker{\rm Tr},\qquad Z=K/\mathbb F_2.
\]
Both \(X\) and \(Z\) have dimension 3. Work in
\[
 V=(K\oplus Z)\oplus(K\oplus X),
\]
with coordinates \((w,z,y,x)\). The proposed duplicate space is
\(D=\{w=z=0\}\), of dimension 7. Fix an isomorphism \(\psi:Z\to X\) and the ordered high endpoints
\[
 H_e=\{(0,z,y,e\psi(z)):z\in Z,\ y\in K\},\qquad e\in\{0,1\}.
\]

For each \(a\in K\), prescribe the low projection and low intersection
\[
 E_a=\{(w,aw+\mathbb F_2):w\in K\},\qquad
 S_a=\{(0,0,ax,x):x\in X\}.
\]
An arbitrary endpoint with projection \(E_a\) and intersection \(S_a\) has a unique expression
\[
 L(F_a)=
 \{(w,aw+\mathbb F_2,F_a(w)+ax,x):w\in K,\ x\in X\},
\]
where \(F_a:K\to K\) is binary linear. Indeed, the coordinate \(y+ax\) identifies \(D/S_a\) with \(K\).

Thus every ordered low pair in this aligned model is
\[
 L_{a,e}=L(F_a+e\delta_a)
\]
for linear \(F_a,\delta_a:K\to K\). Alignment means that the same label \(a\) identifies the displayed projection and intersection. Other rank-four DHO families or different component matchings are outside this reduction.

## 2. Exact conditions for all paired endpoints

**Theorem 1.** The 34 displayed endpoints have precisely one high intersection of dimension 4, sixteen low intersections of dimension 3, and no intersections between different pairs if and only if:

1. every \(\delta_a\) is invertible and alternating for the trace pairing:
   \[
   {\rm Tr}(w\delta_a(w))=0\quad\text{for every }w\in K;
   \]
2. for every unordered pair \(a\ne b\), with \(w=(a+b)^{-1}\),
   \[
   {\rm Tr}\!\left(w(F_a(w)+F_b(w))\right)=1.                 \tag{1}
   \]

**Proof.** A low pair intersects precisely in \(S_a\) exactly when \(\delta_a\) is invertible. High-low disjointness follows directly from the coordinates: \(w=0\) forces \(z=0\), then a high endpoint forces \(x=0\), and a low endpoint then forces \(y=0\). The two high endpoints meet in the 4-space \(S_\infty=\{w=z=x=0\}\) because \(\psi\) is invertible.

For two different low labels, equality of their quotient coordinates forces \((a+b)w\in\mathbb F_2\). A nonzero intersection therefore has \(w=(a+b)^{-1}\). Equality of the \(y\)-coordinates has a solution \(x\in X\) precisely when
\[
 {\rm Tr}\!\left(w(F_a(w)+F_b(w)+e\delta_a(w)+f\delta_b(w))\right)=0.
\]
Disjointness for all four choices \(e,f\in\mathbb F_2\) is equivalent to (1) and the two corresponding zero trace conditions on the differences. For each fixed \(a\), varying \(b\ne a\) makes \(w\) run through all 15 nonzero field elements. This proves necessity and sufficiency.

The spaces \(S_\infty,S_a\) partition \(D\setminus\{0\}\): if \(x\ne0\), the unique label is \(a=y/x\); when \(x=0\), the vector is in \(S_\infty\). Therefore every valid core covers \(D\setminus\{0\}\) twice and its other covered points once. \(\square\)

There are six independent coordinates in an alternating \(4\times4\) matrix over \(\mathbb F_2\). Its determinant is the square of its Pfaffian; nonsingularity is
\[
 b_{12}b_{34}+b_{13}b_{24}+b_{14}b_{23}=1.
\]
Choose the nonzero triple \((b_{12},b_{13},b_{14})\) in seven ways; the other triple has four choices of scalar product 1. Thus there are exactly **28** nonsingular alternating differences, independently at each label.

## 3. All 148 affine offset coordinates

The sixteen maps \(F_a\) have \(16\cdot16=256\) binary coefficients. Equation (1) gives 120 affine equations.

The system is consistent. For any \(c\in K\) of trace 1,
\[
 F^0_a(w)=ca^2w                                                   \tag{2}
\]
satisfies it, since
\[
 {\rm Tr}\!\left(wc(a+b)^2w\right)={\rm Tr}(c)=1.
\]

**Exact rank statement.** The coefficient matrix of (1) has rank **108** over \(\mathbb F_2\), so its homogeneous kernel \(\mathcal N\) has dimension **148**.

This is a bounded finite linear-algebra statement. The [standalone exact checker](../sims/binary-field-core-normal-form-agent42.js) constructs every row from (1) in
\(K=\mathbb F_2[T]/(T^4+T+1)\). It obtains 108 independent pivot rows and independently constructs 148 independent null vectors, directly verifying every null vector against all 120 original equations. These provide both rank bounds, not a numerical estimate.

The encoding is fully explicit: the 256-bit vector has block \(a\) of length 16; nibble \(j\) in that block is \(F_a(T^j)\) in polynomial coordinates, for \(a=0,\ldots,15\) and \(j=0,\ldots,3\). The affine origin uses \(c=T^3\), encoded as 8.

Let \(\mathcal A\) be the space of arbitrary independent alternating additions \(\alpha_a:K\to K\) to the first offsets. It has dimension \(16\cdot6=96\) and is contained in \(\mathcal N\). Such additions leave every scalar equation (1) unchanged.

They are generally **not coordinate changes**. With \(\delta_a\) held fixed, replacing \(F_a\) by \(F_a+\alpha_a\) preserves the unordered pair only when \(\alpha_a=0\) or \(\alpha_a=\delta_a\). Consequently these 96 directions must not be discarded from a completion search merely because the edge equations do not see them.

Equivalently, define the trace quadratic forms
\[
 q_a(w)={\rm Tr}(wF_a(w)).
\]
Their kernel as functions of the offsets is exactly \(\mathcal A\). The admissible quadratic-offset tuples therefore form an affine space of dimension \(148-96=52\).

## 4. Genuine graph shears and their intersection with local alternation

A graph shear is a linear coordinate change
\[
 (q,d)\longmapsto(q,d+Tq),\qquad
 T:K\oplus Z\longrightarrow K\oplus X.
\]
Write \(T=(Y_T,X_T)\). It changes each offset by
\[
 F_a(w)\longmapsto F_a(w)
   +Y_T(w,aw+\mathbb F_2)
   +aX_T(w,aw+\mathbb F_2).                                  \tag{3}
\]
It leaves every \(\delta_a\) unchanged.

The action of all 49-dimensional graph shears on the low offsets is injective. If its change vanishes, fix \(w\ne0\) and \(z\), and use the two labels \(a\) and \(a+w^{-1}\) with \(aw+\mathbb F_2=z\). Subtracting their two zero expressions in (3) gives \(w^{-1}X_T(w,z)=0\), and then \(Y_T(w,z)=0\). Linearity gives \(T=0\) also at \(w=0\).

To fix \(H_0\) and \(H_1\) individually, one must impose
\[
 X_T(0,z)=0.
\]
These are nine independent conditions, leaving a genuine **40-dimensional** shear space \(\mathcal G\). This normalization is essential: unrestricted shears change the common high-endpoint offset.

The intersection \(\mathcal G\cap\mathcal A\) has dimension **18**, as follows analytically. Write a fixed-high shear as
\[
 X_T(w,z)=Cw,\qquad Y_T(w,z)=Bw+Lz,
\]
where \(C:K\to X\), \(B:K\to K\), and \(L:Z\to K\). Let \(\widetilde L:K\to K\) be \(L\) composed with the quotient map; it kills \(\mathbb F_2\). For its offset change to be locally alternating, one needs
\[
 {\rm Tr}(wBw)+{\rm Tr}(w\widetilde L(v))+{\rm Tr}(vCw)=0
 \quad(w\in K,\ v=aw).
\]
Taking \(a=0\) forces \(B\) to be alternating, giving six coordinates. For \(w\ne0\), \(v\) is arbitrary. Nondegeneracy of the trace pairing then forces
\[
 C=\widetilde L^*.
\]
Every \(L\) is allowed, giving twelve more coordinates; its adjoint takes values in \(X\) because
\({\rm Tr}(\widetilde L^*w)={\rm Tr}(w\widetilde L(1))=0\).
Hence
\[
 \dim(\mathcal G\cap\mathcal A)=6+12=18,\qquad
 \dim(\mathcal G+\mathcal A)=40+96-18=118.                    \tag{4}
\]

It follows that the quadratic-offset classes modulo fixed-high shears have dimension \(148-118=30\). The shears act on the 52 quadratic coordinates with rank \(40-18=22\).

### Why the moving-high value is 24

If the common high offset is allowed to change, all 49 shears are available. Write additionally \(X_T(w,z)=Cw+Mz\). Local alternation forces the preceding conditions and
\[
 {\rm Tr}(vM(v+\mathbb F_2))=0\quad(v\in K).
\]
This is an alternating form on the three-dimensional quotient \(Z\), leaving three coordinates for \(M\). Thus the intersection with \(\mathcal A\) has dimension 21, the sum has dimension 124, and the corresponding quadratic quotient has dimension 24.

These counts refer to a different normalization. The 24-dimensional quotient is not a fixed-high search space.

## 5. A complete normalized parameterization, retaining every deformation

The exact checker constructs a direct-sum basis
\[
 \mathcal N=\mathcal G\oplus\mathcal A'\oplus\mathcal C,
 \qquad
 \dim\mathcal G=40,\quad
 \dim\mathcal A'=78,\quad
 \dim\mathcal C=30,
\]
where \(\mathcal A'\subseteq\mathcal A\) is obtained by extending a shear basis with local alternating vectors, and \(\mathcal C\) completes the resulting basis to all of \(\mathcal N\).

Therefore, after a genuine fixed-high shear, every ordered aligned core has the unique first-offset representative
\[
 F=F^0+\sum_{j=1}^{78}s_j A_j+\sum_{\ell=1}^{30}t_\ell C_\ell,
 \qquad s_j,t_\ell\in\mathbb F_2.                            \tag{5}
\]
The retained first-offset dimension is **108**, not 30. Independently choose every \(\delta_a\) among the 28 nonsingular alternating maps. Fix \(\psi\), or enumerate its 168 possibilities. Local endpoint exchanges and other possible automorphisms are not silently quotiented out.

Run the checker with
\[
 \texttt{node binary-field-core-normal-form-agent42.js --basis}
\]
to print the affine origin, all 78 alternating complement vectors, all 30 coupled complement vectors, and the exact list of 28 nonsingular alternating masks. These data give an executable normal form, rather than only a dimension count.

The eight common coefficients of trace 1 in (2) occupy eight distinct classes in the 30-dimensional fixed-high quadratic quotient; their differences have rank 3. With a moving high offset they lie in one class of the 24-dimensional quotient. The checker verifies both facts. Thus even at the quadratic level, the old eight-coefficient family explores only a small portion of the normalized possibilities, in addition to its common-difference restriction.

## 6. Exact remaining isolate-completion problem

For any normalized core, every isolated 7-space must be the graph of a binary linear map
\[
 T=(Y,X):K\oplus Z\longrightarrow K\oplus X,
\]
because it is disjoint from \(D\).

Its disjointness from the two high endpoints is exactly
\[
 X(0,z)\notin\{0,\psi(z)\}\qquad(z\ne0).                     \tag{6}
\]
Its disjointness from the two endpoints at each low label is exactly the invertibility, for \(e=0,1\), of the four-dimensional maps
\[
 R_{a,e}(w)=F_a(w)+e\delta_a(w)
           +Y(w,aw+\mathbb F_2)+aX(w,aw+\mathbb F_2).        \tag{7}
\]
Finally, two such isolated graphs are disjoint exactly when their difference has rank 7.

Consequently the core extends to the required one-high matching if and only if there are 96 maps satisfying (6)–(7) whose pairwise differences all have rank 7. This is a finite exact matrix problem retaining all endpoint offsets and all isolate constraints. The [isolate-restriction profile theorem](isolate-restriction-profile-agent42.md) gives additional necessary multiplicity and support conditions on the three-dimensional restrictions in (6). The [low-fiber restriction bound](low-fiber-restriction-bound-agent42.md) applies independently at each of the sixteen low pairs: every such pair requires at least sixteen distinct isolate restrictions. At equality the weights must be four eights, ten sixes and two twos. The proof uses beta_a(w)(v)=Tr(w delta_a(v)), so it permits all independent endpoint differences and offsets retained here.

No extra coverage condition has been omitted. The 34 core members and 96 isolated members have the prescribed intersections, with \(D\setminus\{0\}\) counted twice. Their union therefore has
\[
 (34+96)(2^7-1)-(2^7-1)=129\cdot127=2^{14}-1
\]
nonzero vectors, so it is the whole ambient space.

## 7. Reproduction and research status

The exact checker passes all stated rank, independence, annihilation, gauge, and alternating-form checks. It uses only finite binary arithmetic and JavaScript BigInt; no floating-point rank or probabilistic test is used. The dimension-18 and dimension-21 intersection claims also have the analytic proofs above.

The resulting search remains substantial: the first offsets alone have 108 coordinates modulo the specified genuine shears, before the independent differences and isolates. The result is an exhaustive parameterization and a precise separation of the previously omitted freedoms. It does not justify a 30-bit exhaustive search, and it does not transport the older 224-instance nonextension result to all these parameters.

The general odd-\(k\) equality profile and the binary \(k=7\) one-high matching remain open. Independent review is pending, and no comprehensive external novelty claim is made.
