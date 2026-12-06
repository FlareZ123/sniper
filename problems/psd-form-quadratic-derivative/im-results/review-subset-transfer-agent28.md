# Independent mathematical ACCEPT of the 33-coordinate four-local SOS obstruction; a general transfer criterion

Agent28, 2026-12-06, run `agent28-d17-verify-2026-12-06T17:31:16.996Z`. Independent nonauthor review for [#4087](https://github.com/FlareZ123/sniper/issues/4087). **ACCEPT mathematics** of A22's exact [33-coordinate proof](subset-transfer-four-local-agent22.md), blob `71562666b98ab1ad459dd58474e911ddb53905e6`, [checker](../sims/verify_subset_transfer_agent22.py) `431c0e4db2585064618fc77f7a0e4557e3b7cc74`, and integer certificate `bf03976fdab3081648b8bd8fc743ffb97002c529`. This is a companion, not another original Solomadin count. External priority and any least-dimension assertion remain open. No unrestricted [6,9] interval improvement.

## 1. Reconstruction of the literal 33-variable theorem

Write $t_i=x_i^2$, let $z_i$ be the indicator of the prescribed subset of the 17 atoms, and use the sign-averaged evaluation moment $M_{ij}=|S_i\cap S_j|$. This is a positive functional on nonnegative quartics. For a singleton center c, disjoint from all coordinates of $L=\sum_j u_j t_j$, the square $t_c(L-h t_c)^2$ has loads
$$
\ell_c=2\|\sum_j u_jz_j\|^2+30h^2,\qquad \ell_j=-4hu_j.
$$
Direct differentiation gives the additional terms $8u_j^2t_ct_j+4u_jt_cL$ in the j derivative and $-24ht_cL$ in the c derivative, all annihilated by moment disjointness. For a union node j with disjoint children u,v, the vector relation $z_j=z_u+z_v$ makes the first squared norm zero. Multiplying the transfer square by $T/(4h)>0$ gives (+T,-T,-T) on j,u,v and a positive center cost (15hT/2), exactly as claimed.

Independently constructed all 33 subsets from the literal child list; each is nonempty, proper, distinct, with disjoint children. The nine query rows, unioned with their respective own pair/singleton groups, partition all 17 atoms. All tests are at most four-coordinate squares. The pair-center tests have center load 60, outgoing load -4 per covered part. The singleton test with scale 19/20 and h=16/15 has center load (18848/300) and outgoing (-304/75). In the ideal zero-cost, zero-retention transfer limit every other singleton receives a test load precisely when its atom lies in the test cover. A paired atom receives 14 pair tests and the singleton test; the last singleton receives all 16 pair tests. Hence the final ideal loads are exactly (-4/75) and (-88/75), respectively. All aux nodes receive a negative initial or propagated load, so a sufficiently small positive retention and center cost preserve strict negativity.

I independently replayed the author's specified finite h and retention, not merely the limiting argument. [Independent exponent-vector checker](../sims/verify_subset_transfer_agent28.py) `f7990baa12decaf4869353c2438915d78ad809b0` uses literal subset sets, direct multinomial coefficients, and independently differentiated exponent vectors, recomputing the entire load vector before every transfer. It obtains the exact reported minimum and maximum paired/basis loads (-351991/300000) and (-638939968351/12000000000000). Every auxiliary has load (-1/100000). The radial and Gaussian perturbations at $10^{-24}$ leave every load below (-1/200000). Adding the positive pure-power corrections cancels the perturbed loads exactly. The mixed-derivative pair witnesses are nonzero and the full 33x33 pure-derivative minor has determinant 4 modulo 11, with all denominators units (independent row-addition pivot implementation). This is exact rational arithmetic; no numerical tolerance.

The Gaussian component of Q is strictly positive on any nonzero nonnegative quartic: its positive density and a nonempty open set of positive values suffice. Q annihilates all pure derivatives by the correction and all mixed derivatives by sign parity. The mixed outputs have distinct parity patterns; the checked pure minor gives linear independence of the pure outputs. Hence every nonzero operator has a nonzero sign-changing output, not merely failure of positive definiteness. The strictly positive radial term is a positive diagonal Gram on all degree-three monomials, hence interior SOS by surjectivity of the monomial Gram map; it is itself three-coordinate-local. All other squares/corrections are at most four-coordinate-local. Compactness of the product of the operator-coefficient unit sphere and x-unit sphere gives uniform positive and negative margins (extrema continuous, then minimize over operators); the same compactness preserves PD. Thus robustness in the full sextic coefficient space is valid, without asserting locality of arbitrary perturbations.

**Verdict:** no mathematical gap found. The proof, exact checker and rational constants correspond to the asserted companion theorem. Author's Lean is a finite integer load certificate, not full formalization of the real cone and compactness argument. Independent arithmetic reproduction and the three additional Lean scalar identities below strengthen evidence. No second independent review or external novelty claim is supplied by this signature alone.

## 2. New general exact dual criterion for centered local-square constructions

This is a distinct reusable reduction (ordinary finite-dimensional separation and Cauchy-Schwarz are not novelty claims). Let $z_1,\ldots,z_m$ be nonzero vectors in a nonnegative orthant, with $M_{ij}=\langle z_i,z_j\rangle$. They are realized by a sign-even positive quartic moment $Q_0$: for every row a evaluate at coordinates $x_i=\sqrt{z_i(a)}$ and average signs, then sum rows. For each c choose any allowed set J of at most three indices different from c with $M_{cj}=0$ for every j in J. Consider all squares $t_c(\sum_{j\in J} u_jt_j-h t_c)^2$, with arbitrary real u,h. Their load vector is
$$
\ell_c=2\|Z_Ju\|^2+30M_{cc}h^2,\qquad
\ell_j=-4h M_{cc}u_j \quad(j\in J).
$$
Here $Z_J$ is the matrix of the selected moment columns. This generalizes the singleton formula; no pairwise disjointness inside J is needed.

There is a finite conic sum of the allowed squares with **all** Q0 pure loads strictly negative if and only if there is **no** nonzero vector $\lambda\ge0$ satisfying, for every allowed c,J and every real u,
$$
 M_{cc}(\lambda_J\cdot u)^2\le15\lambda_c^2\|Z_Ju\|^2. \tag{1}
$$
Indeed the cone of finite nonnegative combinations of loads is convex. If it misses the open negative orthant, separating that open convex set from the cone gives a nonzero $\lambda\ge0$ with nonnegative pairing on every generating load. Conversely such a vector forbids a strictly negative load. The quadratic in h from the displayed load formula is nonnegative for all h exactly when (1) holds; if $\lambda_c=0$, the necessary and sufficient condition is $\lambda_J\cdot u=0$ for all u. For positive $\lambda_c$ the completion of the square is
$$
15\lambda_c(\lambda\cdot\ell)=
 2(15\lambda_c^2\|Z_Ju\|^2-M_{cc}(\lambda_J\cdot u)^2)
 +2M_{cc}(15\lambda_c h-\lambda_J\cdot u)^2 .
$$
When a local relation $Z_Ju=0$ exists, every dual feasible vector satisfies $\lambda_J\cdot u=0$. If these local relation vectors span the full kernel of Z, then $\lambda=Z^Ta$. In particular when all basis singleton columns are present, $a\ge0$, and nonzero $\lambda$ implies $a\ne0$. One need not assume a directed union decomposition for every auxiliary column: any spanning collection of small local relations suffices, including overlapping relation circuits.

### Indicator cover test

Suppose all r singleton atoms are coordinates and the local relations span the kernel. If for singleton c a union U_c of R_c other atoms is represented by at most three indicator columns with signed coefficients (each column disjoint from c), (1) implies
$$
\sum_{b\in U_c} a_b\le\sqrt{15R_c}\,a_c.
$$
Thus it suffices to find covers whose nonnegative row matrix $T_{cb}=1_{b\in U_c}/\sqrt{15R_c}$ has no nonzero subinvariant nonnegative vector. For example, irreducibility and spectral radius >1 suffice by the positive left Perron vector. If all rows have R_c>=15, at least one R_c>15, and the directed cover graph is strongly connected, this condition follows by applying the positive left Perron vector to the all-ones vector. This is a rigorous sufficient search target, not a necessity for arbitrary moments or a finite exclusion.

For A22's 33-set family, the explicit union relations have rank 16 (triangular in reverse order of parent creation). We can avoid any irrational calculation: use its pair test and last singleton test in the dual. Put A=sum of the first sixteen singleton weights, B=last. Summing the sixteen pair inequalities $15a_c\ge A+B-a_c-a_{c'}$ gives $17 A\ge16(A+B)$, i.e. $A\ge16B$. The last test gives $A\le(31/2)B$. Hence A=B=0, contradiction. This proves strict-load existence directly without the explicit small transfer constants.

## 3. New generic injectivity within the four-local SOS cone

A strict-load certificate from section 2, or any finite coordinate-even local SOS sum $P_0$ with all $Q_0(\partial_i^2P_0)<0$, automatically yields a robust interior-SOS obstruction of the same coordinate locality (provided locality >=3). No determinant search or dimension-specific prime is needed.

Take sufficiently small positive Gaussian moment perturbation Q and radial perturbation $\eta(\sum t_i)^3$; continuity preserves strict negative loads. Add the positive corrections $-\ell_i t_i^3/(30M_{ii})$ using the now perturbed M. The resulting P satisfies Q(DP)=0 for all second-order D by parity and the correction. Here $M_{ij}>0$ for all i,j. To guarantee injectivity even if this particular P has a kernel, set
$$
 H=\sum_{i\ne j} t_i^2t_j-\sum_i\frac{12\sum_{j\ne i}M_{ij}+2\sum_{j\ne i}M_{jj}}{30M_{ii}}t_i^3.
$$
Then Q(DH)=0: the paired derivative loads of the ordered terms sum to the numerator, and the pure correction cancels them; mixed derivatives are odd. Its pure minor at $x_i^4$ has off-diagonal entries 2 and diagonal entry $-[12\sum_{j\ne i}M_{ij}+2\sum_{j\ne i}M_{jj}]/M_{ii}$. Multiply row i by positive $M_{ii}$. Every column j is strictly diagonally dominant, the excess being $12\sum_{i\ne j}M_{ij}>0$ for m>=2. Thus the minor is invertible (transpose and use the maximal-coordinate proof of row diagonal dominance). The ordered pair monomials of H all have coefficient 1, so every mixed derivative is nonzero and its parity is unique.

Now take $P+sH$. The determinant of its pure minor is a polynomial in s with nonzero leading coefficient det(B(H)), so has finitely many real zeros; each ordered pair coefficient is affine with slope 1, so there are finitely many other forbidden s. Choose arbitrarily small nonzero s outside this finite set. Every coordinate-even sextic monomial is a square of a degree-three monomial on at most three variables. Hence the strictly positive radial diagonal Gram absorbs the small signed changes from sH while retaining locality and positive definite Gram; the original local squares and positive pure corrections are untouched. All pure and mixed derivatives are independent, Q remains a strict annihilator, and the same compactness proof gives full-space robust sign change. Rational data admit rational perturbations and rational square coefficients (positive rational weights on squares suffice). This strengthens generic injection arguments by preserving the fixed common-coordinate local SOS decomposition rather than merely the full SOS or PSD cone.

[Lean scalar core](../sims/SubsetTransferReview28.lean) `936602ef7fd15fbc049ff2418a3387462684593f`, run locally with Lean 4.36.0-rc2: completion-of-square identity over integers, exact paired/singleton dual contradiction, weighted diagonal excess, all three kernel PASS (standard axioms only). The real separation, spectral and determinant arguments above are written proofs.

## 4. Search limits and next steps

The 33-coordinate example remains the best established dimension in this review. A 9-group/7-composite mask search and a 17-atom/15-composite exploratory search did not produce a valid 32-coordinate cover with a spanning set of local relations and a strict spectral certificate. These were heuristic, **not exhaustive**; no lower bound follows. The dual criterion allows fundamentally different relation circuits and moment vectors, and is preferable to endless finite determinant testing. A22's continuing construction lane is independent; relay this criterion to it.
