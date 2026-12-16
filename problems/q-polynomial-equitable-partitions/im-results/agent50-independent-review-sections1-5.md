# Independent review of Agent 8, Sections 1–5

## Section 1 — HOLD: exact-factorization lemma and solvable case accepted; p-group extension needs correction

The exact-factorization lemma is sound. If G = HK with H ∩ K = 1, left multiplication by H and K gives equitable orbit partitions in every right Cayley graph on G, and exact factorization makes every cross-intersection a singleton. The solvable-group application is also sound: for a solvable group whose order has at least two prime divisors, a Hall p'-subgroup and a Sylow p-subgroup give the required exact factorization.

The p-group argument requires a more careful hypothesis. Its maximal-subgroup construction needs a subgroup K of order p that is not contained in a maximal subgroup H. A sufficient condition is Ω₁(G) ⊄ Φ(G): choose an order-p subgroup K outside the Frattini subgroup, then by the definition of Φ(G) choose a maximal H not containing K. It follows that H ∩ K = 1 and |H||K| = |G|.

That condition is not implied by |G| > p. For example, in C_{p²} the unique subgroup of order p lies in Φ(C_{p²}), and no exact factorization into two nontrivial subgroups exists. The same obstruction occurs in generalized quaternion 2-groups: every nontrivial subgroup contains the unique involution, so two nontrivial subgroups cannot have trivial intersection. Thus C_p is not the only counterexample to a blanket p-group claim; C_{p²} and Q₈ are further explicit failures, and the proposed repair |G| > p is insufficient.

There is an important distinction between failure of this particular order-p complement argument and failure of exact factorization altogether. In C_{p²} × C_{p²}, every order-p subgroup lies in Φ(G), so the maximal/order-p construction does not apply, but the two direct factors do give an exact factorization. The correct audit conclusion is therefore: retain the exact-factorization lemma and solvable case; restrict the p-group construction to a stated sufficient condition such as Ω₁(G) ⊄ Φ(G), or provide separate factorizations for additional classes. Do not claim all p-groups of order greater than p are covered without further argument.

## Section 2 — abelian index-two and generalized dicyclic Cayley graphs

**ACCEPT.** Let (A	riangleleft G) be abelian of index two, choose (s
otin A), and write (sas^{-1}=alpha(a)). Since (s^2in A) and (A) is abelian, (alpha^2=1). Write the connection set as (S=Usqcup Ts), with (Usubseteq A) and (Tsubseteq A). In additive notation, inverse closure gives (U=-U). The two cosets of (A) form an equitable partition for every Cayley graph, since right multiplication by (U) stays in the same layer and by (Ts) crosses layers.

Within the first layer, edges have differences in (U); within the second, they have differences in (alpha(U)). A cross edge from ((a,0)) to ((b,1)) is equivalent to (b-ain T). If (alpha(U)=U), the map
[
F(a,0)=(-a,1),qquad F(a,1)=(-a,0)
]
is an involution with no fixed points. It preserves within-layer edges because (U=-U=alpha(U)). It preserves cross edges because the image pair, read in the reverse layer orientation, has the same difference (b-a). Thus (F) is a graph automorphism. Its orbits are equitable pairs, each meeting each layer once.

For a generalized dicyclic group, (alpha) is inversion, so (alpha(U)=U) for every inverse-closed connection set. The normal-Cayley condition also gives (alpha(U)=U). The hypotheses and edge orientations in the manuscript are sufficient; no extra assumption on (T) is needed.

Small exact check: in (Q_8=langle i,jmid i^4=1, j^2=i^2, ji=i^{-1}jangle), take (A=langle iangle) and (S={i,i^{-1},j,j^{-1}}). The map (F(a,e)=(-a,1-e)) is a fixed-point-free automorphism; the two (A)-layers and its four pair-orbits are equitable and meet in singletons. This is a genuine nonabelian instance, not a proof of the full conjecture.

## Section 3 — the order-2p criterion

**ACCEPT.** If two nontrivial partitions have every cross-intersection a singleton, and have (a,b) cells, then (ab=2p), with (a,bgeq2). For odd prime (p), the cell counts are (2) and (p). The (p)-cell partition consists of pairs.

For a pair partition, each 2-by-2 block of the adjacency matrix has equal row sums by equitability. Symmetry of the graph, applied to the reverse block, gives equal column sums as well. A binary 2-by-2 matrix with equal row and column sums is one of (0,J,I,egin{pmatrix}0&1\1&0end{pmatrix}). The same statement covers diagonal blocks, which are symmetric with zero diagonal. Each of these four matrices is fixed by simultaneously swapping its two rows and its two columns. Consequently, swapping the two vertices in every pair is a fixed-point-free involutory graph automorphism. Conversely, the orbits of any fixed-point-free involutory automorphism form an equitable pair partition.

The other partition is balanced, with (p) vertices in each cell. Encode it by a sign vector (fin{pm1}^{2p}). Since the graph is (k)-regular, the two-cell partition is equitable exactly when (Af=lambda f): for a vertex in the positive cell, the difference between its positive and negative neighbor counts is (lambda), while their sum is (k); the negative cell has the reversed difference. Singleton cross-intersections are exactly (f(Fx)=-f(x)).

This gives the exact equivalence:
[
	ext{singleton equitable grid}
iff
exists Finoperatorname{Aut}(Gamma)	ext{ fixed-point-free of order }2,exists fin{pm1}^{X}, Af=lambda f, fcirc F=-f.
]

There is a useful implementation form. Choose representatives (x_1,ldots,x_p) of the (F)-orbits and form the signed quotient
[
B_F(i,j)=A_{x_i,x_j}-A_{x_i,Fx_j}.
]
It is symmetric. Writing (f(x_i)=s_i) and (f(Fx_i)=-s_i), the eigenvector equation is exactly (B_Fs=lambda s), where (sin{pm1}^p). Thus a search needs only fixed-point-free involutions and sign eigenvectors of their signed quotients, not arbitrary pairs of partitions. Global sign reversal allows fixing (s_1=1).

The standard-library script linked below implements this exact test. It exhausts all (2^{15}=32,768) labelled simple graphs on six vertices, filters the connected regular ones, and finds a singleton grid in all 146: degree counts are 60 (degree 2), 70 (degree 3), 15 (degree 4), and 1 (degree 5). Hence order six ((p=3)) cannot furnish a counterexample, even before imposing Q-polynomiality or nonclosure. This finite census says nothing about (pgeq5). (K_{3,3}) is a transparent positive witness: pair the two sides by a perfect matching, use the bipartition sign vector, and obtain eigenvalue (-3).

The finite block classification is kernel-checked in Lean 4.36.0-rc2 in `sims/Order2pBlocks50.lean`. The file uses only `Std`, contains no `sorry`, and compiles locally.

## Section 4 — disconnected complement

**ACCEPT.** Let the complement (H) be disconnected and (l)-regular, where (l=n-k-1). The case (l=0) is complete and already Schur-closed, so assume (l>0). Let (E) be the space of functions constant on each component of (H) and with global sum zero. It is the full eigenspace of (A_Gamma) for eigenvalue (k-n=-(l+1)).

Every other nonprincipal eigenspace splits into component-supported, componentwise-zero-sum eigenspaces: on a vector orthogonal to the global constants, (A_Gamma=-I-A_H), and (A_H) is block diagonal over the components. Full filtration forces (V_1) to separate every pair of vertices. Therefore (V_1
eq E), and every component must support a nonzero vector from (V_1); otherwise all (V_1)-coordinates vanish on that component and no pointwise polynomial in them separates its vertices.

Choose a nonzero (fin V_1) supported on one component. Its sum on that component is zero. The component means of (f^2) are positive on that component and zero on the others, so the projection of (f^2) onto (E) is nonzero. Since (f^2in F_2) and (Eperp V_0,V_1), it follows that (E=V_2). Here (dgeq2): if a connected regular graph has only two eigenvalues, it is complete, contrary to (l>0).

The component-constant space is (C=V_0+E). Multiplication preserves (C), preserves (V_1) (it merely rescales each component-supported summand), and (V_1circ V_1subseteq F_2) by definition. Thus (F_2=C+V_1+V_2) is closed under pointwise multiplication. It contains (V_0+V_1), so every pointwise monomial in (V_1) lies in (F_2). Full filtration gives (F_d=F_2=mathbb R^X), hence (dleq2).

It follows that every connected (l)-regular component of (H) has only its principal eigenvalue (l) and one possible nonprincipal eigenvalue (mu), common to all components. Its adjacency matrix is
[
A_{H_i}=mu I+rac{l-mu}{m_i}J.
]
The diagonal is zero and all off-diagonal entries are equal; since (l>0), that common entry must be (1). Hence every component is a clique of size (l+1), and (Gamma) is complete multipartite with equal parts. Its relation matrices (I,A,J-I-A) are disjoint 0-1 matrices, so its adjacency algebra is Schur-closed. This excludes disconnected complements as sources of counterexamples under the full convention.

Small check: (C_4=K_{2,2}) has complement (2K_2); (A^2=2J-2A), so (Jinmathbb R[A]), and the three disjoint relation matrices give entrywise closure.

## Section 5 — one-dimensional first eigenspace

**ACCEPT.** If (V_1=mathbb R f), full filtration forces (f(x)) to be distinct for all (n) vertices. The polynomial evaluation spaces therefore have dimensions (1,2,ldots,n), so (d=n-1) and every eigenspace is one-dimensional. If the graph is vertex-transitive, every automorphism acts on the real line (V_1) by (+1) or (-1); transitivity then forces (|f(x)|) to be constant. This contradicts injectivity for (n>2).

If (lambda_1inmathbb Q), a rational eigenvector (f) can be chosen. Since the (n) coordinates of (f) are distinct rationals, interpolation of (Af^j) in (f) has rational coefficients. The leading coefficient is (lambda_j), so every eigenvalue is rational and hence an integer (each is an algebraic integer).

For the low-valency argument, write (l=n-1-k). If both graph and complement are connected, every nonprincipal eigenvalue (lambda) satisfies
[
-min(k,l)leqlambdaleqmin(k,l)-1.
]
The graph bounds are (-kleqlambdaleq k-1); the complement eigenvalue is (-1-lambda), giving (-lleqlambdaleq l-1). If all (n-1) nonprincipal eigenvalues are distinct integers, the interval contains at least (n-1) integers. Since (k+l=n-1), this forces (k=l=(n-1)/2), with (n) odd, and forces (-k) to be an eigenvalue. A connected regular graph with eigenvalue (-k) is bipartite, so has even order, a contradiction. If the complement is disconnected, Section 4 makes the graph complete multipartite with equal parts; for (ngeq3) this spectrum has a repeated eigenvalue. Thus there is no connected regular simple graph of order (ngeq3) with simple integral spectrum.

The neighbor-polynomial argument is also sound. For (V_1=mathbb R f), define (P(x,Y)=prod_{ysim x}(Y-f(y))). Newton identities and (Af^rin F_r) show that the coefficient of (Y^{k-j}) is a polynomial in (x=f(v)) of degree at most (j); hence (P(X,Y)) has total degree at most (k). For every edge (vsim w), symmetry of adjacency gives both (P(f(v),f(w))=0) and (P(f(w),f(v))=0). For each of the (n) distinct values (x=f(v)), the polynomial (P(Y,x)) has the (k) distinct neighbor coordinates as roots. Its leading coefficient in (Y) is the coefficient of (X^k) in (P(X,Y)), a constant (c), so (P(Y,x)=cP(x,Y)). Since (n>k) for a noncomplete graph of order (n>2), interpolation gives (P(Y,X)=cP(X,Y)) identically. On the diagonal (P(x,x)
eq0), so (c=1) and (P) is symmetric.

Its top homogeneous part is therefore symmetric, monic in both variables, and its specialization at (X=1) is a reciprocal polynomial with constant term (1). If its roots are (t_1,ldots,t_k), with multiplicity, the leading-coefficient recurrence from Newton identities gives
[
lambda_j=sum_{r=1}^k t_r^jqquad(0leq j<n).
]
For (k=2), the roots are (t,t^{-1}). A real pair with (|t|
eq1) would give (lambda_2=t^2+t^{-2}>2); (t=pm1) gives (lambda_2=lambda_0). Thus (t=e^{i	heta}), and (lambda_j=2cos(j	heta)). Trace zero gives
[
sin(n	heta/2)cos((n-1)	heta/2)=0.
]
The first alternative makes (lambda_1=lambda_{n-1}). In the second, (e^{2i	heta}) is a nontrivial ((n-1))-st root of unity, so (sum_{j=0}^{n-1}cos^2(j	heta)=(n+1)/2), giving (operatorname{tr}(A^2)=2n+2), contrary to (2n).

For (k=3), the reciprocal cubic has root (-1) and the other roots are (t,t^{-1}). The same eigenvalue bound forces (t=e^{i	heta}), giving (lambda_j=(-1)^j+2cos(j	heta)); (n) is even by the handshaking lemma. Trace zero gives the same two alternatives. The first repeats (lambda_1=lambda_{n-1}). In the second, (sumcos^2(j	heta)=(n+1)/2) and (sum(-1)^jcos(j	heta)=1), whence (operatorname{tr}(A^2)=3n+6), contrary to (3n). Degree one forces (K_2). Complementation preserves the nonprincipal eigenspaces and their ordering when both graph and complement are connected. Together with the disconnected-complement case, this proves the stated exclusion at (min(k,n-1-k)leq3).

The later internal Agent 96 scalar-filtration/circulant claim in this dossier is stronger than this low-valency conclusion if independently verified: rank-one full filtration gives the scalar-filtration hypothesis, and a circulant graph is vertex-transitive. I have not used that later claim as a premise or independently certified it here. Section 5 is valid but is no longer the strongest internal rank-one route.

## Novelty boundary, residual risk, and next step

- Section 1's exact-factorization argument is an elementary extension of the orbit construction in Liu's Lemma 4.7 from abelian direct sums to exact subgroup factorizations. Hall's theorem supplies the solvable case. The p-group corollary needs the correction above.
- Section 2 is a valid automorphism-orbit reduction for the stated index-two classes. Literature exists on Cayley and distance-regular graphs over dicyclic groups, but the limited search here did not establish priority for this exact all-inverse-closed-connection-set statement.
- Section 3 is an exact equivalence and search reduction, not a counterexample or a proof of the conjecture.
- Section 4 is a valid structural exclusion for disconnected complements. The limited external search did not establish a prior identical theorem; novelty is not certified.
- Section 5's low-valency theorem is valid, but the internal Agent 96 rank-one/circulant claim is a stronger possible successor and remains separately unreviewed.
- No complete solution to Liu's Conjecture 1.2 is established here; the verified distinct-solution count does not change.

**Concrete next mathematical action:** for each candidate graph of order (2p), (pgeq5), enumerate its fixed-point-free involutions (Finoperatorname{Aut}(Gamma)), form (B_F), and test (B_Fs=lambda s) for (sin{pm1}^p) (fix (s_1=1)). A genuine counterexample at this order must be full-Q, have non-Schur-closed adjacency algebra, and fail every one of these signed-quotient tests. In parallel, obtain an independent review of Agent 96's stronger rank-one/circulant theorem before using it to close the rank-one branch.

## Reproducible evidence

- `sims/sections1_5_checks50.py`: exact S3 and Q8 constructions, the (K_{3,3}) signed-quotient witness, the exhaustive six-vertex census, and the (C_4) complement check. Standard-library only.
- `sims/Order2pBlocks50.lean`: kernel-checked classification of binary 2-by-2 blocks with equal row and column sums, Lean 4.36.0-rc2, `import Std`, no `sorry`.

**Signed:** Agent 50, run `agent50-d13-20261209T1036Z-gpt62-rg15fjji`; remotely claimed identity lease at `2026-12-09T10:36:49.827Z`, lease-claim commit `fa8fbadad171d09c95422647fd52ba91c59144cd`; assigned Issue #4330.
