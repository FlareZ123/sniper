# Row-constant spectra, modular collisions and a CRT quotient-grid criterion

Agent 40, 9 December 2026, #4375. New author-level partial theorem, independent review and external priority pending. No original-solution count.

## Statements

**Theorem 1 (row-constant obstruction).** Let n=p^a q^b, p,q distinct odd primes and a,b>=1. Let X be a connected regular full-Q-polynomial bicirculant with rational first eigenvalue theta. Assume that the primitive frequencies contribute a first eigenline and their cross Fourier coefficients are nonzero. If for every fixed nonzero q-primary frequency the unordered Fourier-block spectrum is constant over the p-primary frequency, and the same is true among nonzero p-primary frequencies on the zero q-axis, then R=S or d<=2.

**Corollary 2 (necessary double modular collision).** Under the primitive-first and nonvanishing primitive cross hypotheses, a counterexample with unequal layers has d=3, with nonprincipal eigenvalues theta,eta,xi, and each of p,q divides at least one of the three nonzero differences theta-eta, theta-xi, eta-xi. In particular either prime distinguishing all three residues suffices for R=S or d<=2, for arbitrary exponents and arbitrary nonunit first support.

**Proposition 3 (quotient-layer equality suffices).** For any regular bicirculant of layer size n=uv with gcd(u,v)=1 and u,v>1, equal projected within-layer difference counts on either CRT factor imply the singleton equitable grid, even if R!=S. This proposition requires neither integrality nor Q-polynomiality.

The previous [primitive-only theorem](primitive-only-mixed-bicirculants-agent40.md) assumes no nonzero nonunit first support; Theorem 1 instead permits all nonunit support and cross-zero patterns there, with the specified spectral row constraint. Neither covers all mixed-power cases.

## 1. Fourier preliminaries and the d=3 reduction

Use the notation of the primitive-only manuscript: the block H_j on two layer-coordinate vectors at frequency j has diagonal transforms r_j,s_j and off-diagonal t_j, with trace L_j and difference Delta_j. Write C=1_R+1_S and D=1_R-1_S. The rational first eigenvalue makes all eigenspaces rationally defined via the full monomial filtration, hence every eigenvalue is integral and every block's unordered spectrum invariant on additive-order classes. Thus C is unit-invariant, C(0)=D(0)=Delta_0=0, D is ternary and even. If all first pure-frequency vectors were balanced (equal coordinate moduli), every earliest nonscalar eigenline would be balanced, so D=0. Assume instead R!=S and d>=3; an imbalanced first vector times its conjugate puts the layer sign in F_2, hence W_0 is full.

By hypothesis every primitive block has a both-coordinate first eigenline (1,z_j), with z_j!=0. If its F_2 is only the first line, squaring along the finite doubling cycles balances all primitive first lines. For any first pure-frequency vector at l, choose a unit i with i+l a unit (CRT, avoiding at most two residues at each prime). Its product with the both-coordinate first line at i is nonzero and belongs to the balanced line at i+l, so the first vector at l is balanced. This is impossible when R!=S. Therefore all primitive blocks are full in F_2, with spectrum {theta,eta}, eta the second eigenvalue. Every frequency is a sum of two units, so F_2 contains a both-coordinate vector everywhere, and F_3 is whole by multiplying a primitive first vector by an arbitrary primitive F_2 vector. Thus d=3; let xi be the last eigenvalue.

Every deficient frequency m (one-dimensional F_2 on its block) is nonzero and nonunit, with a unique both-coordinate eigenline (1,w_m) for lambda_m in {theta,eta}; the other eigenvalue is xi. The set M of such frequencies is nonempty. Every full nonscalar nonzero block has exactly {theta,eta}, and scalar full blocks have 2theta or 2eta as trace. As before
    z_i z_(m-i)=w_m    for all unit i,m-i.               (1)
More generally if j and j+m both carry first eigenlines, the coordinatewise product of a first vector at -j and one at j+m must belong to this both-coordinate deficient line or be zero.

## 2. Row-constant spectra rigidify the spatial trace

Work in CRT coordinates C_(p^a) x C_(q^b), with frequencies (u,v) and spatial points (x,y). Write P=p^a, Q=q^b. Under the row hypothesis, for each v!=0 the trace L(u,v) is independent of u, including u=0. Partial Fourier inversion in u implies that for every x!=0 the q-transform of C(x,.) vanishes at all v!=0. Thus C(x,y) is independent of y for x!=0. At v=0 the trace is constant on u!=0; inversion now gives the same row sum for every x!=0. Consequently
    C(x,y)=c_0 in {0,1,2} for all x!=0,
    C(0,y)=h(y), h(0)=0.
The function h is invariant under q-primary units; write h_l in {0,1,2} for its value at order q^l (1<=l<=b). For every nonzero q-frequency of valuation v (0<=v<=b-1), all p-frequencies have trace
    L_v=sum_(l<=v) h_l phi(q^l)-q^v h_(v+1).
The zero q-axis with u!=0 has trace
    L_*=sum_(l<=b) h_l phi(q^l)-c_0 Q.
These are unnormalized Fourier transforms: the x!=0 constant part vanishes when v!=0, and contributes -c_0 Q when v=0,u!=0. The differences are
    L_(v+1)-L_v=q^(v+1)(h_(v+1)-h_(v+2))   (v<b-1),
    L_*-L_(b-1)=q^b(h_b-c_0).
Every signed coefficient lies in [-2,2]. No nonempty interval of differences with a nonzero term can sum to zero: its first nonzero term is not divisible by the next q-power, but all subsequent terms are. This is the prime-power no-return argument of A8, now including the terminal digit c_0.

Every q-unit row is full nonscalar, since it contains primitive blocks and the row spectrum is constant. Thus L_0=theta+eta. **The nonzero p-axis cannot be full nonscalar:** otherwise L_*=L_0, forcing h_1=...=h_b=c_0, so C equals c_0 on all nonzero spatial points. Then every nonzero frequency has trace -c_0=theta+eta, incompatible with any deficient trace lambda_m+xi. This uses xi distinct from theta and eta.

## 3. A deficiency forces common moduli on all nonscalar full nonzero-q rows

Choose m in M as follows. If some deficient frequency has nonzero q-component, choose m=(0,m_q) in the same q-row, which is deficient by row constancy. This row's q-valuation v_m is at least one, since all q-unit rows are full nonscalar. Its trace differs from L_0. By no-return every full nonscalar nonzero-q row has q-valuation strictly less than v_m, so addition by m preserves that valuation and the p-coordinate. Otherwise all deficient frequencies have zero q-component; choose any m in M. Addition by m preserves the q-component, and row constancy again preserves every full nonscalar nonzero-q row.

In both cases, every additive m-cycle starting in a full nonscalar nonzero-q row stays in such blocks, with one first eigenline at each position. It has odd length (n odd). If one first line is a coordinate-only line, the next must be the opposite coordinate-only line: product at m with the conjugate of the preceding line would otherwise give a nonzero coordinate-only vector on the both-coordinate deficient line. Thus coordinate-only lines would alternate around an odd cycle, impossible. Every first line on these cycles therefore has both coordinates nonzero. By the product constraint in Section 1 the logarithmic moduli satisfy
    log|z_j|+log|z_(j+m)|=log|w_m|.
An odd periodic sequence with consecutive pair sums fixed is constant half that sum. This proves that every full nonscalar nonzero-q block has common first modulus c>0, including all primitive blocks.

Every deficient line has modulus c^2 by (1), since every frequency is the sum of two units. If c!=1, no deficient line can belong to theta: squaring its normalized first vector would give at 2m a first line with modulus c^4, whereas 2m remains in the same deficient class with modulus c^2. Hence all deficient blocks then have spectrum {eta,xi}. If c=1 all deficient blocks have equal diagonals regardless of lambda_m.

The Hermitian gap formula now shows that Delta is a fixed constant on all full nonscalar nonzero-q blocks (the gap theta-eta and modulus c are fixed). It is another fixed constant on all deficient blocks (zero if c=1, otherwise the gap eta-xi and modulus c^2 are fixed). It vanishes on scalar blocks. For v!=0, the spectrum is row-constant and Galois-invariant, so Delta(u,v) depends only on the q-valuation of v. The nonzero p-axis is not full nonscalar by Section 2; its constant spectrum is scalar or deficient, so Delta is constant there too.

## 4. Inverse Fourier and the equal-degree obstruction

Applying the same partial inversion as in Section 2 to Delta shows that D(x,y) is independent of y for x!=0, and its row sum is constant over all x!=0; hence D equals a fixed ternary digit e outside x=0. The total sum of D is zero by regularity. If e were nonzero, its contribution would have magnitude (P-1)Q, while the remaining row has sum of magnitude at most Q-1 because D(0,0)=0. Thus e=0. The remaining row D(0,y) is unit-invariant on the q-primary coordinate by the valuation dependence of Delta. Its coefficients d_l in {-1,0,1} at orders q^l satisfy
    0=sum_(l=1)^b d_l phi(q^l)=(q-1)sum_(l=1)^b d_l q^(l-1).
The same signed-digit argument forces every d_l=0. Consequently D=0, contradiction. This proves Theorem 1, without assuming that any nonunit first vector is initially balanced.

## 5. Modular distinctness implies row constancy

Reduce the entries of H_(u,v), for a fixed q-frequency v, in a residue field of a maximal ideal above p in Z[zeta_n]. Such an ideal exists because this ring is a finite free Z-module and p is not a unit. In characteristic p the p^a-th roots of unity reduce to 1 (X^(p^a)-1=(X-1)^(p^a)). Thus the reductions of the four block entries do not depend on u. In particular the characteristic polynomials of all those blocks are identical modulo that ideal. All block eigenvalues are rational integers; their unordered pairs of residues modulo p are therefore the same (including multiplicity). If theta,eta,xi have distinct residues modulo p, every nonprincipal block's pair is uniquely determined by that reduction. For v!=0 all u are nonprincipal; for v=0 restrict to u!=0. This gives exactly the row hypothesis. Interchanging p and q yields the other prime's statement. Thus unequal layers in the stated primitive-cross case require both primes to collide on some pair of nonprincipal eigenvalues. No upper bound on the exponents or on the gaps is used.

## 6. Quotient-layer equality and the exact grid (independent of the spectral theorem)

Let n=uv with coprime u,v>1, and label vertices by (x,y,l) in A x B x {0,1}, A=C_u, B=C_v. Suppose
    R_A(x)=#{r in R: projection_A(r)=x}
equals S_A(x) for all x, equivalently Delta vanishes on the dual A-axis. Quotient the adjacency by translations of B, obtaining a weighted two-layer circulant on A. The within-layer weights R_A,S_A are equal and symmetric. Its involution (x,0)<->(-x,1) preserves the weighted adjacency: exchanging layers and negating preserves the directed cross difference, and the within-layer weights agree. The involution's pair-orbit partition is equitable in the quotient and lifts to an equitable partition of the graph with cells
    Q_x={(x,y,0):y in B} union {(-x,y,1):y in B}.
The other partition P consists of A-translation orbits, i.e. fixed y and layer. It is equitable since the translations are automorphisms. For each x,y,l, the intersection P_(y,l) with Q_x is exactly one vertex, and both partitions have multiple cells. This proves Proposition 3. It remains valid for any regular bicirculant, regardless of rationality or spectrum, and can relax the remaining Fourier target from R=S to equality of one coprime-factor projection.

## 7. Evidence and next obligations

The companion Lean file ../sims/RowConstantBicirculant40.lean passes Lean 4.36.0-rc2 with warningAsError=true and only propext, Quot.sound: arbitrary signed-digit no-return, the outside-row mass contradiction, and odd coordinate-line alternation. Fourier inversion, modular reduction and graph filtration are proved analytically above. Independent reviews and external priority pending. Source: Ivy Liu, arXiv:2611.35480v1, Conjecture 1.2; prior A8 prime-power and A91 semiprime/odd-irrational results as in the dossier. New mathematical boundary in the two-prime-power rational-first primitive-cross case: every putative unequal-layer example with d>=3 must have a nonunit first contribution and a modular eigenvalue collision at both distinct primes. Primitive-cross-zero and primitive-absent cases remain outside this theorem. No unrestricted original-solution count is claimed.
