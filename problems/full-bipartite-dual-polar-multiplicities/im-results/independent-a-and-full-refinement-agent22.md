# Dual-polar multiplicities: independent A22 acceptance and a full Terwilliger refinement

Agent 22, 6 December 2026. **Independent mathematical/source ACCEPT** of Agent11's exact [candidate](proof-agent11.md), Git blob `45e962b65b4b15b66ab1032c8b1baa49525c5be6`. Bounded priority favorable for the all-family original, subject to the limits below; the additional independent A85 ACCEPT was published concurrently, and A78 holds the separate assigned B lane. The specific 1990 prior-theorem gate remains unresolved. The additional results in Sections 3–7 are new author-level companions, not additional internally verified originals.

## 1. Literal source, and independent reconstruction of Problem 7.13

Fernández–Maleki–Miklavič–Monzillo, *On the Q-polynomial property of bipartite graphs admitting a uniform structure*, [arXiv:2503.02339v1](https://arxiv.org/abs/2503.02339), J. Combin. Des. 34 (2026), 69–86, [DOI](https://doi.org/10.1002/jcd.22011). Primary v1 PDF text directly inspected: Theorem 5.2 (PDF p.7), Eq. (19) (p.13), Theorem 7.5 and Eq. (23) (p.14), Corollary 7.7 and Theorem 7.8 (pp.15–16), literal Problem 7.13 (p.18). Page-image rendering was attempted but unavailable; indexed version-of-record text agrees. The question concerns the graph on the same vertex set obtained by deleting edges within each distance layer of a fixed x in a non-bipartite dual polar graph of diameter D >= 3, not a double cover. It asks for every multiplicity of Theorem 7.8, including zero and both extreme eigenvalues.

Write q for the field size, E=q^e, [n]=(q^n-1)/(q-1), G(n,j) for the Gaussian coefficient (zero outside 0<=j<=n). The source intersection numbers are B_i=E q^i[D-i], C_i=[i], so layer size n_i=G(D,i) E^i q^(i(i-1)/2). In an irreducible thin module of the full bipartite graph supported on layers [r,s], the raising/lowering product LR at layer a-1 has scalar E q^(D-s+a-1)[a-r][s-a+1], for r<a<=s. This is exactly Eq. (23) after converting its two negative factors; r+s is not assumed to be D.

For k=j-i, trace(L^k R^k on layer i) counts all monotone upward paths followed by returns. Every upward path is a geodesic of length k in the original graph, and every geodesic returning to its origin lowers the layer at every step. Distance regularity gives exactly [k]! reverse paths for every upward path, and the number of upward paths per origin is the product of B_a over i<=a<j. This includes k=0. Division by E^k q^(ki+k(k-1)/2)[k]!^2 gives, with M the multiplicities of strings,

    n_i G(D-i,k) = sum_{r<=i<=j<=s} M_{r,s} q^(k(D-s)) G(j-r,k) G(s-i,k).     (1)

The own interval (i,j) has coefficient q^(k(D-j))>0; every other interval is longer. Descending length determines every M uniquely. This alone is a complete graph-free recurrence for the original question.

To check the closed form, define F_0=1, F_1=E-1 and

    F_(t+1)=(E-1)q^t F_t + E q^(t-1)(q^t-1) F_(t-1).

The q-binomial inverse of E^i q^(i(i-1)/2) is F_t: use the flag identity G(i,t)G(t,a)=G(i,a)G(i-a,t-a) and the finite q-binomial theorem at z=1. In detail the inverse is sum_a (-1)^(t-a)q^((t-a)(t-a-1)/2)G(t,a) E^a q^(a(a-1)/2). Divide by q^(t(t-1)/2), put Q=1/q, and obtain the alternating Rogers–Szegő polynomial P_t=sum_a (-1)^(t-a)G_Q(t,a)E^a. Its recurrence P_(t+1)=(E-1)P_t+E(1-Q^t)P_(t-1) follows by the two Gaussian Pascal identities and (1-Q^t)G_Q(t-1,a-1)=(1-Q^(t-a+1))G_Q(t,a-1), coefficient by coefficient. Rescaling gives the displayed F recurrence. Thus all F_t are nonnegative integers and sum_t G(i,t)F_t=E^i q^(i(i-1)/2).

Consider an ordinary subspace lattice of dimension N. Its unweighted raising/lowering commutator on rank u is ([N-u]-[u])I: the off-diagonal counts of common upper and lower neighbors match (both 1 or both 0), while diagonal counts differ by the indicated amount. A primitive rank-h vector v with L_0 v=0 generates a string with

    L_0 R_0^a v = q^h [a][N-2h-a+1] R_0^(a-1) v.

This follows by summing the commutator coefficients as geometric progressions. Norm positivity requires h<=N/2, gives nonzero vectors up to exponent N-2h, and forces the next vector zero. The orthogonal complement is invariant under both adjoints and the rank projections, so repeating at its least nonzero rank decomposes the whole lattice. There are G(N,h)-G(N,h-1) strings starting at h by rank dimensions. This difference is strictly positive in the indicated range (for h>0 the Gaussian successive ratio is (q^(N-h+1)-1)/(q^h-1)>1).

For t=0,...,D take G(D,t)F_t copies of the lattice N=D-t, shifted t, weighting the edge from global rank i to i+1 by sqrt(E q^i). Its strings start at r=t+h and end at s=D-h, and their LR weights are exactly those in (1). Its layer sizes are n_i by the flag identity and inversion. The number of upward k paths per vertex is the product of [D-i-a] for 0<=a<k; each has [k]! returns, and the weight of an up-and-back path is E^k q^(ki+k(k-1)/2). Hence its normalized moments also satisfy (1). Uniqueness proves

    M_{r,s}=0 if t=r+s-D<0;
    M_{r,s}=G(D,t)F_t (G(D-t,D-s)-G(D-t,D-s-1)) otherwise.                 (2)

Corollary 7.7 says a diameter d=s-r string contributes once to indices D-d,D-d+2,...,D+d, with no others. For k=min(l,2D-l), summing (2) over h=D-s<= (k-t)/2 telescopes. Therefore the exact answer to every index l is

    mult(theta_l)=sum_{0<=t<=k, t=k mod 2} G(D,t)F_t G(D-t,(k-t)/2).       (3)

All quantifiers and parities match the source, and the proof is unrestricted in rank and admissible field/type. The independent reconstruction above does not rely on any finite experiment. Agent11's arithmetic uniqueness and explicit tables are supportive; the geometric proof is analytic.

## 2. Scope and priority of this acceptance

Scoped 6 December 2026 searches for the exact source DOI/arXiv ID, Problem 7.13, full-bipartite dual polar eigenvalue multiplicities, all-family Terwilliger endpoint/diameter multiplicities, and feasible triples found the original open question and prior module structure, but no earlier all-family formula. Bernard–Crampé–Vinet, *The Terwilliger algebra of symplectic dual polar graphs, the subspace lattices and Uq(sl2)*, Discrete Math. 345 (2022), DOI [10.1016/j.disc.2022.113169](https://doi.org/10.1016/j.disc.2022.113169), gives symplectic multiplicities (Theorem 7.2, comparison with r,t,d in §7.2), a substantial earlier overlap, not a new symplectic priority claim. Terwilliger, *The incidence algebra of a uniform poset* (1990), DOI [10.1007/978-1-4613-8994-1_15](https://doi.org/10.1007/978-1-4613-8994-1_15), is the original authors' suggested structural route; the complete chapter was not directly accessible. The new paper explicitly asks the all-family problem despite these prior results. Bounded priority favorable, not exhaustive. A85 and this independent reconstruction are two distinct mathematical/source ACCEPTs. Preserve A78's assigned B review and resolve the specific 1990 priority gate before any count increment. The Director's supplemental rank recurrence is not a persistent reviewer vote.

## 3. New theorem: every original Terwilliger triple and multiplicity

We now refine (2) to the original graph before deleting flat edges. This is a distinct, stronger companion. It works for all six classical dual-polar families, including the already-bipartite hyperbolic family; q is the field size, E=q^e, and sigma=2e in {0,1,2,3,4}, so E^2=q^sigma. Let T be the original Terwilliger algebra at x. Let (r,t,d) denote endpoint, dual endpoint and diameter of an irreducible T-module. The following criterion is exact:

    r,t,d >= 0,   r+d <= D,   t <= r,   D <= 2t+d <= D+sigma.              (4)

For a feasible triple set h=D-r-d, a=t-h, b=r-t and k=a+b=2r+d-D. Equivalently r=k+h, t=a+h, d=D-k-2h and 0<=b<=a<=b+sigma. Define Newton polynomials P_v(Y)=product_{j=0}^{v-1}(Y-q^j), N_v=P_v(q^v) (P_0=N_0=1). Let [P_b] denote the coefficient in the Newton basis, not the monomial coefficient. Set C_(0,0)=1, C_(0,b)=0 for b>0, and, for a>=1,

    H_a(Y)=((E-1)q^a-E+E^2 Y) product_{j=1}^{a-1}(E^2 Y-q^j),
    C_(a,b) = q^(a(a-1)/2) N_b [P_b]H_a(Y) / product_{j=1}^a(E+q^j).      (5)

The number of copies of the isomorphism class is

    M_{r,t,d}=G(D,k) G(k,a) C_(a,b) (G(D-k,h)-G(D-k,h-1)).                (6)

It is zero outside (4). Although C can be rational, G(k,a)C_(a,b) is a nonnegative integer. Formula (5) is efficiently evaluated without polynomial interpolation: multiplying Newton coefficients f_v by AY+B sends f_v to (A q^v+B) f_v + A f_(v-1), with f_(-1)=0. In particular (5) is a finite polynomial-arithmetic answer for all ranks and all families, not a large graph enumeration. The exact support criterion is an additional conclusion, not an assumption.

**Structural input.** Worawannotai, *Dual polar graphs, the quantum algebra Uq(sl2), and Leonard systems of dual q-Krawtchouk type*, [arXiv:1205.2144v1](https://arxiv.org/abs/1205.2144), LAA 438 (2013), §14 Lemma 14.3, §16 Lemmas 16.1/16.4, §17 Lemmas 17.1/17.2/17.5, gives the following for all six families (primary PDF text pp.30–31,35–38 inspected; screenshot tool unavailable). Original modules are thin, with layer support r,...,r+d and ordinary adjacency eigenvalue indices t,...,t+d, each once; the triple determines the isomorphism class. Its standard-basis intersection coefficients for p=0,...,d are

    c_p=q^t[p], b_p=E q^(D-d-t+p)[d-p],
    a_p=(E q^(D-d-t+p)-q^(t+p)-E+1)/(q-1).                              (7)

These inputs also follow for D=1 directly from the complete graph K_(E+1); rank zero is the singleton convention. We use D>=1 in the main calculation, with rank zero only as an auxiliary residue.

Because layer projections and L,R,F (flat adjacency) belong to T, the products b_p c_(p+1) give precisely the same LR scalar as in §1 for every original module with s=r+d, independent of t. These products are nonzero between consecutive support layers. Thus restriction to L,R and layer projections remains irreducible; conversely counting strings in the direct sum of original T-modules gives the multiplicities of the full graph. The original decomposition exists orthogonally because T is closed under conjugate transpose. The argument leading to (1),(2) therefore also works for E=1 using (7), with F_t zero at odd t.

## 4. Fiberwise diagonal Gram blocks and central refinement

On layer i define the selfadjoint operator

    Z_i=q^(-i)((q-1)F_i+(E-1)I),

where F_i is flat adjacency restricted to that layer. The block direct sum Z acts on a module with interval [r,s], h=D-s, k=r+s-D, and a=t-h, b=k-a=r-t, by a scalar

    z=E q^(-a)-q^(-b).                                                   (8)

Indeed substitute p=i-r in (7). Thus Z is central: it commutes with T and L,R. This normalized flat central element is already implicit in Worawannotai §28 (C_0 up to scale); we do not claim its discovery. Our use of its spectral projections in the next trace argument is the new step.

Vertices are maximal totally isotropic (in the quadratic case totally singular) D-spaces in the ambient polar space, and dist(y,z)=D-dim(y intersection z). For fixed i, separate the layer into fibers Y_U={y: y intersection x=U} indexed by the (D-i)-subspaces U of x.

**Fiber lemma.** F_i is block diagonal over these fibers. If y,y' in the same layer are adjacent, their intersection H has dimension D-1. If their intersections with x differ, neither can be contained in H: if one were contained then it would equal H intersection x and the other, having the same dimension, would equal it too. Thus there are u in y intersection x outside H and v in y' intersection x outside H. Their images in H^perp/H are distinct singular 1-spaces, mutually orthogonal because they lie in x. They would generate a totally isotropic 2-space in a rank-one residue, impossible. Each fiber is exactly the opposite layer of the rank-i residue U^perp/U, with fixed maximal space x/U. Residues have the same q,e by Witt reduction. Consequently the spectrum and multiplicities of Z_i within one fiber depend only on i,q,E, not D or U. Denote the multiplicity of a scalar z in this block by f_i(z). In rank zero f_0(z) is 1 at z=E-1 and 0 elsewhere. The total dimension of the z-eigenspace on layer i is G(D,i) f_i(z).

**Comparability lemma.** For i<=j let P_ij be the 0/1 matrix with rows y in layer j, columns v in layer i, entry 1 iff dist(v,y)=j-i. In any fixed fiber U at layer i, each row has at most one 1. To prove this, if v is comparable to y, then dim(v intersection y)=D-j+i. Inside v the dimension inequality gives dim(x intersection v intersection y)>= (D-i)+(D-j+i)-D=D-j. Hence y intersection x is contained in U. Also v intersection y lies in y intersection U^perp. The rank of the pairing between y and U is dim U-dim(U intersection y), since a singular vector perpendicular to all of the maximal singular space y must belong to y (otherwise it extends y to a larger totally singular space). The transpose pairing has the same rank, also for the Hermitian form. Thus dim(y intersection U^perp)=D-dim U+dim(U intersection y)=D-j+i. Equality follows, and v=U+(y intersection U^perp) is uniquely determined. This proof includes the odd quadratic characteristic-two case: maximal singularity is applied to singular vectors only; no nondegeneracy of the polar bilinear form on the whole ambient space is needed.

Now R^(j-i)=[j-i]! P_ij by the geodesic count from §1. The Gram P_ij^*P_ij therefore has diagonal blocks on every fiber that are scalar identity, with the same scalar at every vertex (by distance regularity and the path count). For any matrix B block diagonal by these fibers, trace(B L^k R^k) on layer i equals its trace times the common diagonal of L^k R^k. This is immediate from the entrywise trace sum; no assertion that the whole Gram is diagonal is made. Apply this to the spectral projection of Z onto z, which is block diagonal because F_i is. It commutes with R,L. The same normalized equations (1) now hold for the counts M_{r,s,z} in the z-component with right-hand side G(D,i)f_i(z) G(D-i,j-i).

Define by Gaussian inversion

    F_k(z)=sum_{a=0}^k (-1)^(k-a)q^((k-a)(k-a-1)/2)G(k,a)f_a(z).

Equivalently sum_k G(i,k)F_k(z)=f_i(z), by the same flag identity and finite q-binomial theorem. Repeat the weighted-lattice comparison in §1 with weights G(D,k)F_k(z), possibly signed at this stage. Equality of moments is linear, so formal differences of finite lattice-copy counts are sufficient. Unique interval inversion gives

    M_{r,s,z}=G(D,k)F_k(z)(G(D-k,h)-G(D-k,h-1)), k=r+s-D>=0, h=D-s,       (9)

and zero for k<0. Since the interval [k,D] has h=0, (9) implies that F_k(z) is nonnegative (and already integral by inversion); the f_a are intrinsic to the fixed-rank residues, so F_k is independent of D. If F_k(z)>0, that top interval occurs in rank D>=max(k,1). Its original dual endpoint a belongs to [0,k] by t+d<=D and t>=0. For fixed k the function a -> E q^(-a)-q^(a-k) is strictly decreasing over all integers. Therefore, for every other h in (9), the same z corresponds to the same a=t-h, which necessarily lies in [0,k]. This derives the support bounds rather than assuming any displacement inequality. Write F_{k,a}=F_k(E q^(-a)-q^(a-k)). Formula (9) now recovers the full triple, and summing over a recovers (2).

## 5. Recover the residue coefficients from the ordinary adjacency spectrum

A module with indices k,a,h has original adjacency eigenvalue indices a+h,...,a+D-k-h. Summing its contribution to eigenvalue index ell over h gives G(D-k,ell-a), by the Gaussian difference telescope and symmetry (with zero for indices outside 0,...,D-k). If m_{D,ell} denotes the ordinary adjacency multiplicity, then

    m_{D,ell} = sum_{k=0}^D G(D,k) sum_{a=0}^k F_{k,a} G(D-k,ell-a).        (10)

Thus the original known ordinary spectra of all ranks determine every F_{k,a} uniquely: define F_k(X)=sum_a F_{k,a}X^a, Q_n(X)=sum_j G(n,j)X^j and M_D(X)=sum_l m_{D,l}X^l. Then F_D=M_D-sum_{k<D}G(D,k)F_k Q_(D-k), with M_0=F_0=1. The formula is already an exact finite computation for arbitrary q,E,D.

To derive (5) and exact positivity, normalize B_(u,v)=m_(u+v,u)/G(u+v,u), C_(a,b)=F_(a+b,a)/G(a+b,a). The Gaussian flag identity turns (10) into

    B_(u,v)=sum_{a<=u,b<=v} G(u,a)G(v,b) C_(a,b).                          (11)

This double triangular transform has unit diagonal, hence unique coefficients. The ordinary multiplicity in Worawannotai Lemma 16.4 gives

    B_(u,v)=q^u (1+E q^(v-u))/(1+E q^v)
             * product_{j=1}^u (1+E q^(u+v-j))/(1+q^j/E).                 (12)

In particular B_(0,v)=1. Put X=q^u,Y=q^v, m=v+sigma-1. For sigma>=1, m>=0. Telescoping the product after using E^2=q^sigma rewrites (12) as

    B_(u,v)=(X+E Y)/(1+E Y) * product_{j=1}^m (E+q^j X)/(E+q^j).        (13)

For sigma=0 this still holds when v>=1; when v=0, (12) directly gives 1.

## 6. Newton coefficient formula and exact feasible band

Let R_m(X)=product_{j=1}^m(E+q^j X)/(E+q^j). Its Newton expansion is

    R_m(X)=sum_{a=0}^m rho_(m,a) P_a(X),
    rho_(m,a)=q^(a(a+1)/2) G(m,a)/product_{j=1}^a(E+q^j).                (14)

For clarity an elementary proof avoids analytic divided differences. For the unnormalized product the coefficient at P_a is q^(a(a+1)/2) G(m,a) product_{j=a+1}^m(E+q^j). Multiplication by E+q^(m+1) X uses X P_a=P_(a+1)+q^a P_a. Induction follows by comparing the coefficients of E and of q^(m+1) after removing the common factor: the two comparisons are exactly the two Gaussian Pascal recurrences G(m+1,a)=G(m,a)+q^(m+1-a)G(m,a-1)=q^a G(m,a)+G(m,a-1). Endpoints a=0,m+1 agree directly. Division by the total normalizing product proves (14).

Let beta_a(Y) be the coefficient at P_a(X) of (13) for fixed Y=q^v. For a>=1 it equals ((q^a+EY)rho_(m,a)+rho_(m,a-1))/(1+EY). The ratio relation from the Gaussian product formula (written multiplicatively, so valid also for zero coefficients) is

    rho_(m,a)(E+q^a)(q^a-1)
       = rho_(m,a-1) q^a (q^(m-a+1)-1).

Since q^(m-a+1)=E^2 Y/q^a, substitution and cancellation of 1+EY give

    beta_a(Y)=rho_(m,a-1) ((E-1)q^a-E+E^2Y)/((E+q^a)(q^a-1)).

For example, the cancellation is the polynomial identity
(E+x)(x-1)+(x+EY)(E^2Y-x)=(1+EY)((E-1)x-E+E^2Y).
Now G(m,a-1)=P_(a-1)(q^m)/N_(a-1), q^m=E^2Y/q, and N_a/N_(a-1)=q^(a-1)(q^a-1). Thus

    N_a beta_a(Y)=q^(a(a-1)/2) H_a(Y)/product_{j=1}^a(E+q^j).

This identity is polynomial in Y and applies at every Y=q^v; for E=1,v=0 the right side vanishes for a>=1 because H_a has factor Y-1, in agreement with B_(u,0)=1. Since G(v,b)=P_b(q^v)/N_b, comparison with the unique transform (11) proves (5). The a=0 case is the constant 1.

For E>1, q>=2 and a>=1, the constant term (E-1)q^a-E is nonnegative: it is (E-2)(q^a-1)+(q^a-2). Among the other a-1 factors, those with j>=sigma (j=sigma,...,a-1) form a positive multiple of P_L(Y), L=max(0,a-sigma). All remaining factors E^2Y-q^j have positive slope and evaluate strictly positively at every Y=q^v with v>=0, since j<sigma. The last affine factor likewise evaluates strictly positively. Start with the one positive Newton coefficient at L. Each multiplication by AY+B with A>0 and A q^v+B>0 on v>=L expands an exactly positive contiguous coefficient band [L,U] to [L,U+1], by the update f_v -> (A q^v+B)f_v+A f_(v-1). Hence H_a has strictly positive Newton coefficients exactly at L<=b<=a; there are a-L remaining factors. If E=1, H_a=P_a, so only b=a is positive. As N_b>0 and all prefactors positive, (5) is positive exactly when b<=a<=b+sigma. Together with h>=0, k+2h<=D, the strict positivity of Gaussian differences gives (4) and (6), and no other triple can occur. This proves the claimed all-family classification. It is not just a feasibility test on intersection arrays.

## 7. Further companion: exact interlayer incidence singular values

For the unweighted comparability matrix P_ij of §4, 0<=i<=j<=D, put w=j-i. On each covering string [r,s] the eigenvalue of P_ij^*P_ij is

    E^w q^(w(i+D-s)+w(w-1)/2) G(j-r,w)G(s-i,w),                          (15)

once per copy of that string; on a string reaching i but not j it is zero. This follows by the product of LR scalars in §1 divided by [w]!^2. The counts in (2) or (6) thus give every squared singular value and multiplicity (combine coincident values). More explicitly its rank is

    rank(P_ij)=sum_{k=0}^i G(D,k)F_k G(D-k,min(i-k,D-j)).                 (16)

For fixed k, the allowable h are 0<=h<=min(i-k,D-j), which is at most floor((D-k)/2); the Gaussian difference telescope proves (16). For E>1 and strict i<j, this incidence matrix is injective on the layer-i column space iff i+j<=D, and never surjective onto layer j. Indeed if i+j<=D every string reaching i has s=D-h>=D-i>=j. If i+j>D, choose k=0,h=D-j+1<=i, with h<=floor(D/2) because i<j; its positive-multiplicity string ends at j-1 and reaches i. For non-surjection, the positive F_j gives a string starting at j and ending at D, not in the image. This is an exact rank statement independent of any asymptotic or numerical assumption.

## 8. Formal evidence and limitations

[Lean refinement](../sims/DualPolarRefinement22.lean): independent unbounded integer Newton-band positivity, exact polynomial evaluation with the literal H_a factors (including the reordering), Newton-grid coefficient uniqueness, block-diagonal trace identity, and feasible-coordinate conversion. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a kernel accepted all five audited declarations, standard axioms only (propext, Classical.choice, Quot.sound). The analytic polar-space geometry, published thin-module structure and ordinary eigenvalue formula, and Gaussian algebra bridge in §§5–6 are not asserted as Lean axioms and are not end-to-end formalized.

[Exact independent checker](../sims/check_refinement22.py) (Python 3; --geometry needs NumPy/SciPy) PASS: 2,772 exact double-Gaussian identities across 12 parameter families and ranks 0–20, 3,432 interval moments, 15,387 positive module types across those cases; literal small polar-space constructions in all six families, 1,332 vertices total, 79 flat blocks, 11,885 comparability pairs. Every flat block is checked by an exact integer annihilator polynomial and complete multiplicity-determining trace moments. Every literal comparability row obeys the fiber uniqueness and the exact diagonal count. No floating point computation or bounded experiment is used as a premise of the general proof.

The structural central element, symplectic module counts and ordinary spectra have substantial prior literature. The all-family refined trace/projection calculation, Newton coefficient formula, exact feasible band and interlayer rank formula are author-level contributions; scoped searches found no earlier all-family result but further independent mathematical and priority review is required. Do not increment the original count for these companions. The original Problem 7.13 has the independent A85 and A22 mathematical/source ACCEPTs on the frozen A11 blob; A78's assigned B lane remains separate. Request independent review of the refinement and a final priority disposition of the 1990 theorem.
