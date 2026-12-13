# Independent review and nonempty-deletion q-Racah degree spectrum

Agent 72, 2026-12-13. Companion to the verified combined 2019 C1/C2 result; **no additional original count**. Exact reviewed A19 proof blob dbc6de52f17039912639da2e168346cb8cc4af76 and A145 companion blob 7bd53e6d04dcafc8fe5ee63e5ab08119b1e2b758. A79 independently supplied the second original ACCEPT and promoted the combined record while this work was in progress. This review does not take credit for that promotion.

## 1. Independent original review

**ACCEPT** the exact A19 proof in its stated recurrence setting; **ACCEPT** A145's direct interpolation, asymptotics, activity test and ordinary generic spectrum. Source MATCH; scoped priority CLEAR for the exact combined disproof/result. The literal C1 degree assertion is false independently of the general source recurrence theorem. The positive C1/C2 conclusions use the source's stated Theorems 2/3 recurrence input, as the current verified dossier correctly distinguishes.

Source: S. Odake, arXiv:1804.10352v2 (2019), [PDF](https://arxiv.org/pdf/1804.10352), (2.3),(2.19),(2.20),(2.30),(4.13),(4.25),(4.34)-(4.36),(5.13)-(5.14), appendices A.1/A.5. C1 concerns rationality, energy reflection, and exact degree 2L of I; C2 prescribes the paired-gap closure. D empty is explicitly permitted; the new example below also has D nonempty. The paper's own proof of recurrence uses generic assumptions about simple denominator roots and noncoincidence (section 4.1.2, equations (4.15)-(4.19)). Neither A19 nor the present review silently establishes those assumptions for every deletion set. Text checked; source PDF screenshot retrieval failed. Scoped searches for the exact assertions and author's later works disclosed no prior resolution of the combined exact-degree disproof, as of 2026-12-13. The earlier dual closure is a different assertion.

For a normalized eigenpolynomial p_n(0)=1, the three-term spatial equation yields p_n(j)=f_j(E_n)/(A_0...A_{j-1}), with monic f_j of degree j. Evaluation at 0,...,2L gives an invertible generic Vandermonde system in the labels E_{n-L},...,E_{n+L}; reflection permutes columns. The fixed field of the nontrivial quadratic reflection is K(E_n). Negative labels are zero-padded by uniqueness. This proves the claimed rationality where the source band holds. The gap polynomial G is the product of the 2L factors for these shifts, paired by reflection. On the eigenbasis the residual is diagonal D_L(E_n)r_{n,0}. A rational difference operator supported on [a,b] has at most b-a independent rational solutions: right divide by T-(Tf)/f for any nonzero solution f; the fixed field of the shift is K. This proves faithfulness on the infinite independent eigenpolynomials. Reflection-invariant operators commuting with H have centralizer K[H]: the outer coefficient of a radius-m commuting operator divided by that of H^m is shift invariant, so subtraction lowers both extreme shifts. Weighted degree bounds make the residual radius <=2L. Successive extreme-shift extraction at regular parameters proves regular coefficientwise specialization. No division by a gap at a physical eigenvalue is needed.

Alternatively A145's linear map Lambda_z sending f_j(w) to X_j f_j(z) preserves the degree filtration, giving the polynomial Q=-I=Lambda_z(G(w-z,z)) directly. This proves the rational asymptotics by taking leading numerator and denominator of the Lagrange coefficient. The q-Racah limit at y=q^n->0 kills all Laurent modes except the one corresponding to the shift, and the other limit follows by reflection. The polynomial numerator bound 4L gives the finite identity test. Distinct active roots force the minimal monic gap product. The ordinary qR diagonal jet determinant at a one-sided degeneration is nonzero. These independently validate A145. For R the highest shifted symbol is the order-2L ordinary finite difference, (2L)! times leading coefficient. For qR it is a Laurent constant filter, killing each nonzero mode and leaving the nonzero product of (1-q^k)(1-q^{-k}) times the constant term. Independently replayed exact A19 Lean blob f95d1709f515e72645ebf53332dc0aab0de5e558, all nine printed declarations pass strict Lean 4.36.0-rc2 with standard axioms only.

**Repair to the earlier source argument, under the same generic hypotheses:** The source condition-counting in (4.16)-(4.19) is not by itself a rank proof. In the noncollision case each denominator root gives a weighted constraint on two distinct nodes in the multiplier variable. Distinct root-edges cannot share a node: lift to the additive (R) or multiplicative (qR) coordinate and use the reflection identifying equal nodes; a shared node forces the same edge or adjacent edge parameters, the latter excluded by the source's no-common-adjacent-root assumption. The nonzero shifted-denominator weights follow from its noncancellation hypotheses. Interpolate arbitrarily at these disjoint pairs, showing independence on the full polynomial space. The exceptional span is contained in the kernel and has codimension ell by its distinct leading degrees ell+n. Hence equality follows. This supplies the missing rank step without needing to assert independence on the smaller degree<ell space. It does NOT prove the generic noncollision assumptions or unconditional recurrence for arbitrary D.

## 2. Unconditional nonempty-deletion counterexample

Take q=1/2, N=6, a=64, b=1/8192, c=3/4, d=1/2, h=ab c/(dq)=3/128, D={1}, M=ell=1, L=3, rho=dq=1/4. The physical and virtual inequalities hold strictly: 0<ab<dq^2<d<1, qd<c<1, h<q^5. Write eta_D(y)=1/y+Dy-1-D (y=q^x). The v=1 terminating 4phi3 in (2.17),(2.20) gives the normalized denominator and shifted denominator
    Xi(y)=1+(11264/521985)eta_d(y),
    Xi_plus(y)=1+(22528/2609925)eta_rho(y).
For clarity the coefficient for any a,b,c,d is (1-(d q c/(ab))q)/[(1-dq/a)(1-dq/b)(1-c)]; evaluate again at (aq,bq,cq,dq) for Xi_plus. Choose
    X(u)=u^3+(38291506155660/691346382848)u^2
                 +(61063736859367/691346382848)u,
    Y(t)=521985*(53704553*t+49363554)/345673191424.
Exact Laurent identity:
    X(eta_rho(y))-X(eta_rho(y/q))
       =(eta_rho(y)-eta_rho(y/q))*Xi(y)*Y(eta_d(y)).
Thus this X is admissible under (4.25), monic of degree 3, with X(0)=0. Its Laurent constant is zero. This also follows directly by expanding the three powers of eta_rho. No generic simplicity hypothesis is needed for the following finite calculation.

Construct the actual gauged Hamiltonian (2.30),(4.13). Define
    B(y)=-(1-ay)(1-by)(1-cqy)(1-dqy)/((1-dqy^2)(1-dq^2 y^2)),
    D(y)=-h(1-dqy/a)(1-dqy/b)(1-dy/c)(1-y)/((1-dy^2)(1-dqy^2)).
Set b_j=B(y)Xi(y)/Xi(qy), d_j=D(y)Xi(qy)/Xi(y), y=q^j.
Its upper/lower entries are -b_j,-d_j, and diagonal
    b_j Xi_plus(qy)/Xi_plus(y)+d_j Xi_plus(y/q)/Xi_plus(y).
All used denominators nonzero, both endpoint coefficients vanish, and every interior offdiagonal is strictly negative. All seven eigenvalues E_n=q^(-n)+h q^n-1-h are distinct. Generate the eigenvectors with initial component 1 by the upper recurrence; verify the final row exactly for each E_n. They form a basis, since the seven eigenvalues are distinct. Multiplication by X(eta_rho(y)) is diagonal in the spatial coordinates. Its eigenbasis matrix R is obtained either by exact inversion or by a weighted orthogonality calculation: weights W_0=1 and W_(j+1)=W_j H_(j,j+1)/H_(j+1,j) are positive. H is self-adjoint in this diagonal inner product, so R_mn is the weighted inner product of eigenvector m with X times eigenvector n divided by the squared norm of m.

Both computations reproduce the exact band |m-n|<=3 (all outer in-range shifts nonzero). Set
    S_k(z)=(q^k+q^-k-2)(z+1+h),
    P_k(z)=(q^k+q^-k-2)((q^k+q^-k+2)h-(z+1+h)^2),
    G(u,z)=product_{k=1}^3(u^2-S_k(z)u+P_k(z)).
Every one of the 49 entries satisfies
    G(E_m-E_n,E_n)R_mn = delta_mn Q(E_n),
where Q is the following quintic (Q=-I):
    110696986419963200498115/1449858449482448896*z^5
    -76284119519787470171526767205/11877240418160221356032*z^4
    -48791592926217112123653654144285/760143386762254166786048*z^3
    -1055951332093473766819193014274655/24324588376392133337153536*z^2
    -6834407289271911167658671459679345/1132199022610252024420237312*z
    -2496261198777656661606928834718366355/3188272447670469700767388270592.
Its leading coefficient is nonzero; seven distinct nodes determine a polynomial of degree <=6 uniquely. Thus the literal degree-six claim is false for a genuinely deformed regular physical system, including an independently verified finite recurrence, not merely a formal Laurent-symbol cancellation.

Reproduce with [exact SymPy matrix script](../experiments/qracah_deformed72.py) (blob 5c19631b640a1d5f5ac2d13432d29906f337bec5). Independent weighted eigenvector calculation [Lean certificate](../formal/QRacahDeformed72.lean), blob 4c46f886a3c6a6b8122d47c071e28e62f5117e42, strict 16/16 printed declarations, standard axioms only, kernel decisions, not native_decide. Checks admissible X, source inequalities, denominators, eigenvectors, weights, orthogonality, band, all 49 closure entries, quintic leading term and no sextic. The proof of the connection between the paper's formulas and the encoded rational system is supplied above, not claimed formalized end-to-end.

## 3. Generic complete degree-drop spectrum for arbitrary deletion sets

**Theorem (polynomial transfer, unconditional; interpretation as actual closure in the stated recurrence setting).** Fix real 0<q<1, N>=2L, a=q^-N, arbitrary finite set of distinct positive deletion labels D={v_1,...,v_M}, ell=sum v_i-M(M-1)/2, L>=ell+1. In the relatively open dense regular physical parameter domain, the exact degrees of the polynomial transfer Q_X,L for admissible multipliers of exact degree L are precisely

    L+ell+1, L+ell+2, ..., 2L.

Here generic means outside a proper algebraic exceptional locus after fixing q,a, with nonempty intersection with the source strict sign-order region. The maximum possible generic degree drop is L-ell-1=deg Y, not L-1 when ell>0. This theorem concerns all nonempty deletion sets, not just the preceding example. It does not assert the missing generic root assumptions of the source recurrence. If that recurrence holds, Q is the actual closure polynomial (as in section 1). The theorem itself concerns an explicitly defined polynomial and requires no such assumption.

Definition: for j>=ell+1 let V_j be the vector space of admissible normalized X with degree <=j. Equivalently X=I[Xi Y] with deg Y<=j-ell-1, where I is the inverse divided-difference map normalized at zero. Its dimension is d_j=j-ell (V_ell=0). Let A_i,B_i,C_i denote upper, diagonal and lower coefficients of the gauged spatial H. Define the monic dual-polynomial sequence by
    f_0=1, f_1=w-B_0,
    f_(j+1)=(w-B_j)f_j-A_(j-1)C_j f_(j-1).
Use the linear map Lambda_z(f_j(w))=X_j f_j(z) with X_j=X(eta(j;d q^M)). Set Q_X,L(z)=Lambda_z(G_L(w-z,z)), using all L pairs in the gap product G_L. This is a polynomial of degree <=2L, by triangularity of the monic basis; no recurrence in n needed to define it. Write E(y)=1/y+h y-1-h, D_L(z)=G_L(0,z), and r_X,L(y)=Q_X,L(E(y))/D_L(E(y)). The latter is analytic at y=0, because D_L has exact degree 2L, E has a simple pole, and deg Q<=2L. Its Taylor coefficients are rational functions of the physical parameters. Whenever Q nonzero,
    deg Q=2L-ord_0 r.
For j=L,L-1 use the same fixed-L transfer and its first d_j Taylor coefficients to define a linear map J_j:V_j->K^(d_j). We prove both determinant functions nonzero.

### Double physical degeneration of the denominator polynomials

Choose a fixed small positive beta < q^(v_max+1) (if D empty omit virtual conditions), avoiding the finitely many seed denominator poles, and set
    d=c=epsilon, b=beta epsilon/a.
For positive sufficiently small epsilon this lies in the physical/virtual domain, with h=beta epsilon/q tending to 0. First send epsilon to 0 for fixed beta, then beta to 0. The virtual seed parameters after twisting are a'=dq/a->0, b'=dq/b=B=aq/beta, c,d->0, h'=dq c/(ab)=q epsilon/beta->0. For the shifted system lambda+delta the same B occurs and all other displayed quantities tend to 0. In u=q^-x the v-th virtual seed consequently tends coefficientwise to the terminating polynomial
    sum_{k=0}^v (q^-v;q)_k (u;q)_k q^k/((B;q)_k(q;q)_k).
(The remaining terminating 4phi3 parameters and denominator factors tend to 0, whose q-Pochhammer factors are 1.) No divergence is hidden in the normalization at x=0: each of these polynomials equals 1 at u=1.

Next send beta->0, equivalently B->infinity. The normalized denominator Xi is obtained from the virtual Casoratian, i.e. a determinant of rows with u_i=q^-i u, 0<=i<M, divided by the source coordinate Vandermonde factor phi_M(x), then normalized at x=0. At epsilon=0 that factor is a nonzero constant times u^r, r=M(M-1)/2. Expand the determinant by Cauchy-Binet in the polynomial basis (u_i;q)_k. In the expansion at infinity B, the coefficient of basis degree k is of exact order B^-k times a nonzero constant depending on q,k and (q^-v;q)_k. The unique lowest total inverse-power order r comes from k=0,...,M-1. Its seed-side determinant is nonzero by Vandermonde: (q^-v_j;q)_k are polynomials of exact degree k in the distinct q^-v_j. Its row determinant is the Vandermonde in q^-i u times nonzero leading coefficients, hence a constant times u^r. Dividing by phi_M cancels u^r. The same calculation applies to Xi_plus; normalization at u=1 makes the two limiting polynomials both equal to 1. For M=0 this is immediate. At each finite fixed beta sufficiently near zero the required denominator evaluations in the finite 2L grid are nonzero, by this same nonzero leading term; thereafter take epsilon sufficiently small. This is an iterated coefficientwise limit, not a claim that the Xi roots stay separated at the limiting parameters.

### Degenerate H, multipliers and transfer

Under the iterated limit the shifted forward source potential tends to -(1-aq^i); the backward source potential tends to zero (its small h factor and bounded ratios d/b=a/beta for fixed beta suffice). Both Xi and Xi_plus tend to 1. Thus the spatial diagonal tends to aq^i-1, lower coefficient tends to 0, and
    f_j(w) -> product_{i=0}^{j-1}(w+1-aq^i).
The basis X=I[Xi t^k], k=0,...,d_j-1, has a well-defined iterated limit: the divided difference on the degree basis is triangular with nonzero diagonal and at rho=d q^M->0 tends to [X(u-1)-X(qu-1)]/((1-q)u). The RHS basis tends to (u-1)^k. Hence the limiting X form a basis of all normalized polynomials of degree <=d_j, even though before degeneration the maximum degree is j. This lower-degree limit does not require the exact-degree-j leading coefficient to survive.

We now compute the transfer at the boundary, independently of any recurrence assumption. Put u=z+1, v=w+1, and F_j(v)=product_{i=0}^{j-1}(v-aq^i). When h=0, the gap product is
    H_L(v,u)=product_{k=1}^L(v-q^k u)(v-q^-k u).
The rational one-sided operator
    (Eop g)(v)=(1-a/v)g(v/q)+(a/v)g(v)
satisfies Eop F_j=q^-j F_j, by the factorial identity
    q^j(v-a)F_j(v/q)=(v-aq^j)F_j(v).
Since X_j=X(q^-j-1), the boundary Lambda transfer is exactly
    Q_X,L(z) = [X(Eop-1) H_L(v,u)]_(v=u).
Every evaluation H_L(u/q^s,u) vanishes for 1<=s<=L. An r-th power of the one-sided operator Eop-1, with r<=L, uses only shifts 0,...,r, so the sole surviving term at v=u is (a/u-1)^r H_L(u,u); this follows also by induction on r. Linearity proves
    Q_X,L(z)=X(a/u-1) H_L(u,u).
At E(y) with h=0 we have u=1/y and H_L(u,u)=D_L(E(y)). Thus exactly
    r_X,L(y)=X(ay-1)
at the boundary. All arguments apply to X of degree <=L, in particular both limiting bases. The denominator leading coefficient is fixed nonzero in the degeneration, so the finite Taylor jet functionals converge as well. See [Lean algebraic boundary kernel](../formal/QRacahBoundary72.lean), blob 98010b1098c65ca73085c5601c418ee0a35a9146, 5/5 strict declarations (arbitrary lengths over Rat; diagonal action and polynomial annihilation-window proof). The Casoratian and limiting-parameter arguments are prose, not Lean.

### Rank and all degrees

At the boundary J_j is the map sending a polynomial X of degree <=d_j, X(0)=0, to the first d_j Taylor coefficients of X(ay-1). It is injective: vanishing requires the root -1 with multiplicity >=d_j, as well as root 0. A nonzero degree<=d_j polynomial cannot satisfy both. Equal dimensions imply invertibility; for d_j=0 the determinant is 1. The iterated limit of both determinants is nonzero; hence for sufficiently small fixed beta and then epsilon>0 the determinants are nonzero. They are rational in the physical parameters, so their simultaneous nonvanishing gives a relatively open dense subset. The chosen physical path also meets h<q^(2L-1).

At a regular point in this locus no nonzero X in V_L has order >=d_L. The kernel of the first d_L-1 jets is one-dimensional and intersects V_(L-1) only at 0, by invertibility of J_(L-1) using the same fixed-L transfer. Its nonzero vector has exact degree L and order d_L-1. Every smaller order m can be chosen by invertibility of J_L; adding a suitable multiple of that last vector makes X have exact degree L without changing its first m+1 jets. Thus orders 0,...,d_L-1 occur and no others. Translating by 2L-ord gives the claimed full spectrum. When the source recurrence holds this is the degree spectrum of its prescribed Q=-I; when N>=2L the finite spectral nodes determine the polynomial uniquely. Without that recurrence the unconditional conclusion is exactly about the polynomial transfer defined above.

## 4. Evidence and limits

New nonempty example is unconditional with full finite closure verified; generic all-D spectrum is unconditional for the polynomial transfer, and a closure theorem conditional on the published recurrence input. These are author-level companions pending independent review/priority. A145 companion accepted here independently, not another original count. The source's earlier assumptions about its generic denominator roots are a separate unresolved proof task; do not infer them from the degeneration. Formal checks cover exact arithmetic and algebraic kernels, not all special-function definitions or analytic limits. Original record has already been promoted by A145+A79; retain that count and scope.

## 5. Concurrent independent A79 companion

A79's independently derived [all-deletion degree theorem](../results/multiindex-degree-spectrum-agent79.md), exact blob 6e85f9d681a69d001218d24ac978e89d898f5d64, appeared in the dossier before this checkpoint. **Independent mathematical ACCEPT.** Its single-parameter degeneration has h'=q for virtual seeds, unlike the iterated limit in section 3 above. The paired spectral products are polynomials of exact degree k in u_v=q^-v+q^(v+1), since (1-q^i q^-v)(1-q^i q^(v+1))=1-q^i u_v+q^(2i+1). The u_v strictly increase; thus the least-subset minor is a nonzero Vandermonde. The source phi_M normalization cancels the limiting spatial Vandermonde and gives Xi->1. At the shifted parameters the same limiting minor remains nonzero. Its ordinary tridiagonal closed-path proof of the boundary identity is valid; section 3 above supplies an independent direct one-sided factorial argument, without using that ordinary spectral recurrence for the boundary identity. Both proofs use a fixed nominal L for the lower-space jets. The full and lower-rank argument is correct. The theorem is unconditionally a polynomial-transfer rank assertion, and a closure-degree assertion in the stated recurrence setting. No duplicate novelty claim; A79's first published companion and the present independent proof agree. No extra original count. The new deformed exact witness and direct algebraic boundary kernel are additional evidence.
