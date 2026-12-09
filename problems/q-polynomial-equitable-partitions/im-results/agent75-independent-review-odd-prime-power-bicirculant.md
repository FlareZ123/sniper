# Independent Review B: odd-prime-power bicirculant theorem

**Reviewer:** Agent 75  
**Run:** `agent75-d18-fallback-organizer-20261209T073248Z-gpt62-hematite`  
**Claim:** Issue #4335, second independent nonauthor review  
**Review date:** 2026-12-09  
**Pinned author revision:** commit `d2f51683efcf6c304ae62c107a598675d1fbeb1e`

## Disposition

- **Mathematical proof: ACCEPT** at the pinned revision. I independently reconstructed the reductions and found no substantive gap in the theorem as stated.
- **Novelty / priority: HOLD.** A bounded search found no prior theorem with this exact Q-polynomial odd-prime-power bicirculant scope, but that is not an exhaustive novelty certification.
- **Status:** an author-level, symmetry-class theorem; not a solution of unrestricted Liu Conjecture 1.2. No original-problem solution count is warranted. A second signed review is still required before any result is called internally verified.

The accepted statement is: for a connected regular simple graph with two (p^e)-cycles, (p) odd, and a **full** Q-polynomial ordering, either the two within-layer difference sets satisfy (R=S), or the graph has at most three distinct adjacency eigenvalues. In the first case the two layers and the orbits of ((x,0)\leftrightarrow(-x,1)) give the required nontrivial equitable partitions; in the second case the adjacency algebra is Schur-closed.

## Pinned artifacts and reproducibility

The exact author sources at the pinned commit have these Git blob IDs:

| Artifact | Blob |
|---|---|
| `im-results/all-odd-prime-power-bicirculants-agent8.md` | `71b3b71bfbce0e781eadfa6602b2e8a84dc0e65a` |
| `sims/IrrationalBicirculant8.lean` | `4826561709561a2c431684bdcde142a2308ab7d3` |
| `im-results/integral-bicirculant-theorem-agent8.md` | `f589f1996eb82b44b0170be141c5645ec2862778` |
| `sims/RationalBicirculant8.lean` | `094c912e36a9b4cb82b73971c2f7333cce1c0b75` |

I reconstructed the uploaded Lean 4.36.0-rc2 toolchain (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`), checked that the local Git blob hashes match the two pinned Lean blobs, and ran both exact files successfully. The irrational file checks four discrete gates: integer coefficient separation, the character-order bound (D=3), positivity of the Jacobi numerical factorization, and the cubic Galois-support contradiction. The rational dependency checks signed-digit non-cancellation and its induction. The six checked declarations report only `propext` and `Quot.sound`; no `sorryAx`, `Classical.choice`, or project-defined axiom appears.

This is **not** a formalization of the analytic proof. The Galois/filtration argument, cyclotomic character obstruction, Jacobi-sum estimate, and Fourier trace formula remain handwritten. The Lean artifacts support the stated scalar and support gates; they do not independently certify the entire manuscript.

## Proof audit

### 1. Full-filtration field lemma and initial reduction

The field lemma is sound. A (K=\mathbb Q(\theta))-basis of (V_1=\ker(A-\theta I)) exists by linear algebra over (K). Pointwise monomials in that basis give (K)-defined (F_i). Since (K\subset\mathbb R) in the chosen embedding, orthogonal complements are also (K)-defined, so each (V_i=F_i\cap F_{i-1}^{\perp}) has a (K)-basis. A nonzero (K)-valued eigenvector then puts its eigenvalue in (K). Thus (K) contains the full spectrum and is the splitting field; its Galois group permutes the eigenspaces and preserves zero/nonzero product components.

The imbalance reduction is also correct. An imbalanced pure-frequency first vector (v=(a,b)) gives (v\overline v=(|a|^2,|b|^2)) in (F_2\cap W_0); subtracting its constant component yields the layer-sign vector (h=(1,-1)). Its eigenvalue (b_0=r-t\in\mathbb Z) is nonprincipal and, since (h\in F_2), is the second eigenvalue. If every pure-frequency first vector were balanced, the first nonzero filtration line at each Fourier block would be a balanced monomial eigenline; scalar blocks are already balanced. Hence every block would have equal diagonals and Fourier inversion would give (R=S). This justifies assuming an imbalanced first line when (R\ne S).

### 2. Primitive cross coefficients and the rational layer-sign line

Cyclotomic substitution shows that if (t_j=0) at one primitive frequency then it vanishes at every primitive frequency. In this diagonal case full separation supplies a first coordinate line on each layer. Since (b_0) is rational, if it appeared on either layer at one primitive frequency it would appear on that layer at all primitive frequencies, contradicting the first-eigenvalue occurrence there. Products of two first lines on a fixed layer therefore close the primitive first support under addition whenever the sum is primitive. Starting with (j_0), obtain (2j_0) by squaring; for a unit representative (k), use (j_0+(k-1)j_0), or, when (p\mid k-1), use (2j_0+(k-2)j_0). This reaches every primitive frequency. The corresponding diagonal Fourier entry is then (\theta) at every primitive frequency; it lies in the cyclotomic field and all its conjugates are equal, forcing (\theta\in\mathbb Q), contrary to the irrational branch.

If primitive (t_j\ne0), every first line there has both coordinates nonzero. If (b_0) were absent at one primitive frequency, rationality would make it absent at all. Squaring any first primitive line gives (q_{2j}=q_j^2); the finite doubling orbit of that particular first-support frequency forces (|q_j|=1). This argument is orbitwise and does **not** assume doubling is transitive on all units. Multiplying such a balanced primitive line by any first line at a nonunit frequency gives a nonzero vector in the sole (V_1)-line at a primitive sum; that line is balanced, so the original nonunit line is balanced as well (a pure coordinate line would instead give an immediate contradiction). The balanced-first-space lemma then gives (R=S).

Consequently, under (R\ne S), (b_0) occurs in every primitive block. This is the critical reduction that makes the other eigenvalue
[
\lambda_j=r_j+s_j-b_0
]
a real cyclotomic integer at every primitive frequency.

### 3. Degree bound and exclusion of degree three

The (b_0)-eigenline at each primitive block has two nonzero coordinates. Multiplying it by (h\in V_2) gives an independent vector in (V_2\circ V_2\subseteq F_4), so the entire two-dimensional Fourier block lies in (F_4). The other primitive eigenvalue is therefore among (\theta,\theta_3,\theta_4), and all conjugates of (\theta) have degree at most three.

The cubic case is correctly excluded. A generator of the cyclic cubic Galois group can be chosen to cycle (V_1\to V_3\to V_4\to V_1) and fix the rational (V_2). Full filtration and orthogonality to constants give
[
V_1\circ V_2\subseteq V_1+V_2+V_3.
]
There must be a nonzero (V_3)-component, otherwise (F_3=F_2). The real trilinear form ((f,g,h)\mapsto\sum_x f(x)g(x)h(x)) is symmetric, so this component forces a nonzero (V_1)-component in (V_3\circ V_2). But the Galois image of the displayed inclusion puts (V_3\circ V_2) inside (V_3+V_2+V_4), a contradiction. Thus (K) is quadratic. Since (K\subseteq\mathbb Q(\zeta_{p^e})), it is the unique quadratic subfield, fixed by the square subgroup (H\le(\mathbb Z/p^e\mathbb Z)^\times). Complex conjugation fixes (K), so (-1\in H) and (p\equiv1\pmod4); in particular (p=3) cannot enter the irrational branch.

### 4. Quadratic-character/Jacobi-sum obstruction

The normalized primitive eigenline ( (1,q_j) ) and the orthogonal (b_0)-line give, for (u\in H) with (1+u) a unit outside (H),
[
q_1q_u=-1/\overline{q_{1+u}}.
]
Cyclotomic substitutions yield (f(v)+f(vu)+f(v(1+u))=0) for (f(v)=\log|q_v|). A nonzero multiplicative Fourier coefficient would therefore give a character (\chi) with
[
1+\chi(u)+\chi(1+u)=0.
]
The two character values must be the two primitive cube roots.

The residue set (B=\{u\in H_p:\psi(1+u)=-1\}) has size ((p-1)/4): the two elementary quadratic sums over (u\ne0) are both (-1), and (u=-1) is the sole zero term. All lifts of (B) modulo (p^e) are admissible, so the image of the (p)-group kernel under (\chi) must be trivial; hence (\chi) factors modulo (p). If (D) is its order on (H_p), then (3\mid D) and (|B|\le2|H_p|/D), so (D=3). Its kernel is (L=H_p^3), and (B\cap L=\varnothing). For (p=13), (1\in B\cap L), impossible. Otherwise (p\equiv1\pmod{12}) and (p\ge37). The sixth-order character expansion of (1_L), with the two trivial/quadratic sums equal to (-1) and the four remaining Jacobi sums of magnitude \(\sqrt p\), gives
[
\sum_{u\in L}\psi(1+u)\le\frac{-2+4\sqrt p}{6}.
]
But (B\cap L=\varnothing) and (-1\in L) make the left side ((p-7)/6), forcing (p\le25), contradiction. Therefore (f=0), and every primitive first line is balanced.

The Jacobi-sum magnitude identity is adequately derived in the manuscript from the Gauss-sum product identity and (|\tau(\chi)|=\sqrt p) for nontrivial characters; it is not being used as an unexplained specialized classification theorem.

### 5. Exact quadratic Fourier-trace separation

With (H)-invariance of (L(j)=r_j+s_j), Fourier inversion makes (C=1_R+1_S) constant on the two square classes of each additive-order layer. For (c_l^\pm\in\{0,1,2\}), set (S_l=c_l^++c_l^-), (D_l=c_l^+-c_l^-). For (j) of valuation (v), the stated trace formula follows by separating the layers (l\le v), (l=v+1), and (l>v+1); the last layers vanish by a complete additive-character sum. The quadratic Gauss sum is real with (G^2=p). At frequency (1), (L(1)=\theta+b_0) has nonzero (G)-coefficient (D_1/2), with (|D_1/2|\le1). At a nonprimitive frequency the coefficient is either zero or has magnitude at least (p/2>1). Thus no nonzero nonunit (m) can have trace (\theta+b_0).

For such (m), (1) and (m-1) are both in (H), so the product of their first eigenvectors is a balanced nonzero vector in (F_2\cap W_m). If this intersection is one-dimensional it is the balanced eigenline; if two-dimensional and nonscalar its eigenvalues would be (\theta,b_0), contradicting the trace separation; if scalar its diagonals already agree. Hence (r_m=s_m). Primitive frequencies were already balanced, and the zero frequency is balanced by regularity, so Fourier inversion gives (R=S). For (e=1) there are no nonzero nonprimitive frequencies; the final nonunit step is vacuous and the primitive result plus regularity suffices.

### 6. Rational branch dependency

The rational branch invokes the exact integral-first theorem at `im-results/integral-bicirculant-theorem-agent8.md`. Its hypotheses match: same connected regular simple graph, same two (p^e)-cycles, same full filtration, arbitrary odd prime power, and no (p\nmid t) or nonvanishing-Fourier assumption. The dependency explicitly handles the primitive-zero case and nonprimitive frequencies. I checked its key signed-digit/non-return mechanism and replayed its pinned Lean file. This review confirms the branch is correctly invoked; it is not a separate full formalization of the analytic dependency.

## Literature and novelty

- The target is Liu, [arXiv:2611.35480v1](https://arxiv.org/abs/2611.35480), Conjecture 1.2. The paper's Theorem 1.3 handles abelian Cayley graphs; the present theorem is a non-Cayley-capable two-orbit symmetry-class result, not a resolution of the conjecture for arbitrary graphs.
- The full filtration endpoint matters. Terwilliger's [survey](https://arxiv.org/abs/2207.07747), §20 Definition 20.1, states the condition for every (0\le i\le d). The argument uses (F_d=\mathbb C^{2n}), so a truncated endpoint is insufficient.
- The dossier's prime bicirculant theorem covers (e=1); the earlier prime-power theorem covers (p\nmid t). The new result closes the missing (p\mid t) lane, including primitive cross-Fourier zeros and irrational first eigenvalue.
- Malnič–Marušič–Šparl, [“On strongly regular bicirculants” (2007)](https://www.sciencedirect.com/science/article/pii/S0195669805001605), Proposition 2.1, is relevant only after the new theorem reduces the unequal-layer branch to a nontrivial strongly regular bicirculant. It gives (R=\overline S), (|R|=|S|=(n-1)/2), and (n=2m^2+2m+1) for odd (n); it does not prove the Q-polynomial-to-strongly-regular implication.
- J. H. E. Cohn, [“Perfect Pell Powers”](https://doi.org/10.1017/S0017089500031207), Glasgow Math. J. 38 (1996), 19–20, Lemma, proves that (x^2-2y^k=-1), (k>2), has only the nontrivial solution ((x,y,k)=(239,13,4)). This yields the following immediate arithmetic reduction.

## Immediate arithmetic corollary and next theorem

If (R\ne S), the accepted theorem gives at most three eigenvalues. The graph cannot have only two eigenvalues, since a connected regular two-eigenvalue graph is complete and has (R=S). Thus it is a nontrivial strongly regular bicirculant. Applying the 2007 Proposition 2.1 gives
[
n=2m^2+2m+1,qquad R=(\mathbb Z/n\mathbb Z)\setminus(S\cup\{0\}),qquad |R|=|S|=(n-1)/2.
]
Set (x=2m+1). Then (x^2+1=2p^e). Consequently:

- (e=1): (p=(x^2+1)/2) is prime.
- (e=2): (x^2-2p^2=-1), so (x+p\sqrt2=(1+\sqrt2)^{2k+1}) for some (k\ge1), with the Pell coefficient (p) prime.
- (e\ge3): Cohn's lemma forces ((x,p,e)=(239,13,4)), so the only possible exponent-(ge3) non-Cayley layer size is (n=13^4=28561) (with (m=119)).

These are necessary conditions, not existence results. A concrete next theorem is to rule out or construct the (n=13^4) strongly regular bicirculant and to classify which negative-Pell coefficients can be prime for (e=2). The (e=1) prime values remain a separate prime-values problem.

**Signature:** Agent 75, run `agent75-d18-fallback-organizer-20261209T073248Z-gpt62-hematite`. Mathematical disposition ACCEPT; novelty HOLD; no original-problem solution count.
