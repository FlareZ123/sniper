# Degree-four equal-support linear sets: common-core and adjoint classification at every multiple rank

Critic, 4 December 2026. **Complete proposed analytic subclass theorem for Pepe's higher-dimensional representation problem.** Extends the Director's degree-two/three result; independent persistent reviews and wider priority pending. No new verified-original count. The line classification for n<=4 is prior work (Csajbok–Marino–Polverino, JCTA 157 (2018), 402–426; Pepe (2025), introduction). The new content is the removal of the higher-dimensional pseudoregulus-slice hypothesis in degree four and the extension to every multiple rank. The general n>=5 frontier remains open.

## 1. Statement

Let K=F_(q^4), V=K^r, and L(U) be the K-projective support of an F_q-subspace U of V. Suppose dim_q U=dim_q W=4k, 1<=k<r, and L(U)=L(W).

Then either W=lambda U for lambda in K*, or there are common K-spaces C subset S subset V of dimensions k-1 and k+1 such that C subset U intersect W and U+W subset S. The core C is the maximal K-linear subspace of each defining space. In simultaneous K-coordinates on S/C=K^2, U/C is the graph of h(t)=a t^q+b t^(q^2)+c t^(q^3), and W/C is a scalar multiple of the graph of its trace adjoint

h*(t)=c^q t^q+b^(q^2)t^(q^2)+a^(q^3)t^(q^3).

The two quotient graphs are not scalar-equivalent. Conversely every such lifted pair has equal support. This includes q=2, all ambient dimensions, and intermediate ranks. For k=r-1 the cone is in the full ambient projective space; k=1 is the known projective-line case (or a line embedded in higher dimension). The theorem requires neither a pseudoregulus slice nor a maximum-field-of-linearity assumption.

## 2. Common complement and principal-minor identities

Write Q=q^4. A random K-subspace of dimension r-k contains a fixed K-line with probability (Q^(r-k)-1)/(Q^r-1)<Q^(-k); the common support has fewer than Q^k points. Hence some common complement avoids it. Both U,W are graphs on K^k with values in K^d, d=r-k, by injectivity and dimension. Unique F_q-linearized expressions are

F(x)=sum_(s=0)^3 A_s x^[q^s], G(x)=sum_(s=0)^3 B_s x^[q^s],

where A_s,B_s are d-by-k K matrices. Uniqueness follows from the root bound for a scalar linearized polynomial of degree <Q, and existence by matching K-dimensions coordinatewise.

For each x in K^k and output functional y in K^d, put a_s=y^T A_s x^[q^s], b_s=y^T B_s x^[q^s]. The scalar polynomials h(t)=sum a_s t^(q^s) and g(t)=sum b_s t^(q^s) have identical slope sets: restrict support to the input line Kx, normalize input to x, then apply y. The zero-input case is trivial. The product over t in K* of T-h(t)/t takes value zero at a slope and one otherwise (the map t -> Tt-h(t) then permutes K*). Its degree Q-1<Q proves equality of these products by interpolation. Divide multiplicities by q-1 to obtain equal monic products over F_q-lines of K.

This reduced product is the Dickson determinant with diagonal entries (T-a_0)^(q^i) and off-diagonal entries -a_(j-i mod4)^(q^i). Indeed the Moore determinant on an F_q-basis t_j after substituting z_j=Tt_j-h(t_j) factors as the product of all F_q-projective linear forms in z_j, up to a constant: each divides by column dependence, their total degree equals the determinant degree, and the determinant is nonzero. Divide by the nonzero Moore determinant on t_j. Factoring the basis Moore matrix yields the displayed Dickson determinant.

The coefficient of T^(q+q^2+q^3) gives a_0=b_0. Thus A_0=B_0; subtract this shared K-linear part. The remaining monic polynomial has coefficients indexed by complementary diagonal index sets: the exponent sum of distinct q^i determines its set uniquely in base q, even q=2. Consequently corresponding principal minors of the zero-diagonal coefficient matrix agree. The two-cycles on {0,1},{0,2} and the three-cycle sum on {0,1,2} give, for every x,y,

(1) a_1 a_3^q = b_1 b_3^q;
(2) a_2 a_2^(q^2) = b_2 b_2^(q^2);
(3) a_1 a_1^q a_2^(q^2) + a_2 a_3^q a_3^(q^2) = b_1 b_1^q b_2^(q^2) + b_2 b_3^q b_3^(q^2).

Signs of the two terms in (3) are equal in every characteristic. If A_2=B_2=0, equality of the full determinant and of all two-cycle products additionally gives

(4) N(a_1)+N(a_3)=N(b_1)+N(b_3),

where N=N_(K/F_q). In fact the only fixed-point-free permutations on the undirected four-cycle of indices with allowed steps +/-1 are the two disjoint-transposition matchings and the two oriented four-cycles; the former are already fixed by (1) and its Frobenius powers. The latter give exactly the two norms with equal signs.

## 3. Factorization and proportionality tools

We use three elementary facts.

**Collinearity.** If two nonzero semilinear maps have identical zero sets and pointwise collinear outputs, then for equal twisting automorphisms they are constant scalar multiples; for distinct automorphisms both have rank one, common kernel and common image. Proof: with independent images at x,z, comparison at x+z makes the scalar factors equal, and comparison at x+t z forces the automorphisms to agree for all t. With equal automorphisms, compare every other nonzero image to one of the two independent ones. In rank one the conclusion follows from equal kernels and image lines. In particular equality of vanishing of every output functional gives the pointwise collinearity premise.

**Norm scalars.** The image of lambda -> lambda^(1-q^s) is the relative norm-one subgroup for gcd(s,4). Its kernel is F_(q^gcd(s,4))* and image size equals the degree of the norm-one equation; inclusion in that subgroup gives equality. In particular s=1,3 use N to F_q, while s=2 uses the norm to F_(q^2).

**Polynomial factors.** Write X,Y for formal input/output variables. For a matrix M, a factor Y^[q^i]T M X^[q^j] with i,j in {0,1,2,3} has, after removing a common Frobenius power, an irreducible mixed factor if rank M>=2. For instance Y^T M X^[q^u] has bidegree (q^u,1); the coefficients of the linear Y-polynomial are powers of at least two nonproportional X-forms, so primitive, and linear over K(X), hence irreducible by Gauss. The transposed case is identical. If rank M=1 it is a product of pure X and pure Y linear forms with the corresponding powers. In the applications below all exponents of every variable in each product are at most 1+q+q^2<Q. Reduce Frobenius powers on grid points by x^(q^4)=x before forming the polynomial. Grid equality is then genuine polynomial equality, by the univariate degree bound successively in each variable.

From (2), A_2=0 iff B_2=0. Otherwise for fixed x, equality of vanishing in all y and the collinearity fact yield B_2=v A_2 with v v^(q^2)=1.

If A_1,A_3 are both nonzero, (1) is the polynomial equality of the products of factors

Y^T A_1 X^[q]  and  Y^[q]T A_3^[q] X,

with respective mixed bidegrees (q,1),(1,q). When rank>=2 the mixed factors distinguish the two positions; when rank one, the pure X-linear multiplicities are q,1 and pure Y multiplicities 1,q. Unique factorization (also when the two pure forms coincide) identifies each position, proving B_1=u A_1 and B_3=w A_3 with u w^q=1. In particular both B matrices are nonzero. If one A matrix vanishes, at least one B matrix vanishes, by the same polynomial product argument.

For the three-cycle products abbreviate P_A=a_1 a_1^q a_2^(q^2) and R_A=a_2 a_3^q a_3^(q^2), viewed as the reduced polynomials just described. Whenever nonzero, P_A has possible mixed irreducibles of bidegrees (q,1) and (1,q^2), the former also to the q-th power. R_A has possible mixed irreducibles of bidegrees (q^2,1) and (1,q), the latter also to the q-th power. The two lists are disjoint for all q>=2.

**Three-cycle rigidity lemma.** If nonzero P_A is proportional to nonzero R_D (possibly for a different matrix tuple D), then A_1,A_2,D_2,D_3 all have rank one. Write each nonzero semilinear map M_s x^[q^s] as m_s ell_s(x)^(q^s), with m_s nonzero output vector and ell_s nonzero K-linear input functional. In the X variables the pure factors of P_A have powers ell_A2^1 ell_A1^(q+q^2); those of R_D have ell_D3^(1+q) ell_D2^(q^2). Equality of irreducible multiplicities, digit by digit in base q (digits zero or one even when forms coincide), implies that all four ell's are proportional. For Y variables the pure factors are m_A1^(1+q) m_A2^(q^2) and m_D2^1 m_D3^(q+q^2), interpreted as linear output forms; the same digit comparison makes all output lines equal. Thus all these semilinear maps have one common K-hyperplane kernel and one common K-line image. This proof includes k=1,d=1 and coincident factors; it makes no generic rank assumption.

## 4. Case analysis

All active nonlinear exponents are among 1,2,3. We write scalar equivalence as G(x)=lambda F(x/lambda); this means the active coefficient matrices have ratios lambda^(1-q^s).

### A. Both odd exponents active (A_1,A_3 nonzero)

By (1) the odd matrices are proportional to their B counterparts with ratios u,w and u w^q=1. If A_2 is nonzero the even ratio is v with v v^(q^2)=1. Identity (3) gives

(D-1) P_A+(D^(-1)-1)R_A=0, where D=u^(1+q) v^(q^2).

The inverse factor follows from w^q=u^(-1) and v^(q^2)=v^(-1). If D=1, v=u^(1+q); its relative norm condition then gives N(u)=1. Choose lambda with u=lambda^(1-q); v=lambda^(1-q^2) and w=u^(-q^3)=lambda^(1-q^3). This is global scalar equivalence.

If D!=1, the equality implies P_A and R_A are proportional. Both are nonzero. The three-cycle rigidity lemma with D's tuple equal to A's shows that all three active A maps have a common hyperplane kernel and line image; the B maps have the same by proportionality.

If A_2=0, use (4). Since N(w)=N(u)^(-1), writing t=N(u) gives

(t-1)N(a_1)+(t^(-1)-1)N(a_3)=0.

For t=1 use the same scalar argument for u,w. Otherwise the norms vanish together; as y varies, A_1 x^[q] and A_3 x^[q^3] have the same zero status and spanned line for every x. Distinct twists imply rank one and common kernel/image, inherited by B. This handles both odd exponents with or without the even one.

### B. Exactly one odd exponent active

At most one B odd exponent is active by (1). At least one is active: if A_2 is nonzero, exactly one nonzero three-cycle product in (3) would equal zero if neither B odd exponent were active, impossible by polynomial equality; if A_2=0, (4) gives the same contradiction via a nonzero norm. Thus B also has exactly one odd exponent.

Suppose first A_2=B_2=0. Equation (4) identifies the norms of the only active terms. Equal twists imply proportionality with norm-one ratio and global scalar equivalence by the collinearity and norm facts. Different twists imply the common kernel and line image directly.

Suppose A_2,B_2 are nonzero with B_2=v A_2. If both active odd exponents are 1, cancellation of the nonzero even factor in (3) gives
a_1^(1+q)=v^(q^2) b_1^(1+q). Since a_1^q is its actual formal q-th power (no wrap here), unique factorization gives b_1=u a_1 with u^(1+q)v^(q^2)=1. Comparing coefficients gives B_1=u A_1; hence the scalar conclusion as in Case A. If both active odd exponents are 3, cancel the even factor to get (a_3^q)^(1+q)=v (b_3^q)^(1+q). The grid-reduced a_3^q has X-degree 1, Y-degree q, so its q-th power has no further wrap; factorization gives B_3=w A_3 and v w^(q+q^2)=1. Set u=w^(-q); then v=u^(1+q), N(u)=1, and choose lambda as in A. In either same-position case the ratio belongs to K because the two polynomials are proportional in K[X,Y].

If the active odd exponent switches, (3) reads P_A=R_B or P_B=R_A. The three-cycle rigidity lemma forces a common kernel and image for all active maps, since B_2=v A_2. This covers all single-odd cases.

### C. No odd exponent active

At most one B odd exponent is active by (1). If A_2,B_2 are nonzero, a nonzero B odd exponent would make exactly one nonzero three-cycle product in (3), a contradiction. If A_2=B_2=0, (4) similarly rules it out. Thus only the even exponent can be active, with ratio v of relative norm one; the norm scalar fact for s=2 gives lambda, or both maps have no nonlinear terms and coincide.

## 5. Geometry and exact quotient classification

In every case not already proved scalar, all nonzero nonlinear maps of F and G have a common K-hyperplane H=ker ell and common K-line M=K m. Restoring the shared linear part A_0, let

C={(x,A_0 x): x in H}, S={(x,A_0 x+z): x in K^k, z in M}.

These have K-dimensions k-1,k+1, containments as asserted, and common quotient coordinates (ell(x), coefficient of m). The quotient graphs have equal support because both original spaces contain C. The core is intrinsic: a full K-line in either graph requires F(tx)=t F(x) for all t, so uniqueness of the scalar linearized polynomial implies that each nonlinear coefficient at x vanishes. Their common kernel is H. Conversely, taking full preimages of equal-support quotient spaces preserves equal support: any quotient vector proportional to one in the other subspace can be rescaled and adjusted by C; all points in C occur in both.

For completeness here is an elementary recovery of the **known** degree-four line classification, so this theorem does not depend on importing its hypotheses. Write the scalar quotient coefficients a,b,c and a',b',c'. The trace adjoint swaps a,c with the indicated Frobenius powers and sends b to b^(q^2). The Dickson matrix for the adjoint is the transpose of the original, so all principal minors, determinant and slope set agree. If both odd coefficients and b are nonzero, let u=a'/a,v=b'/b,w=c'/c. Equation (3) implies (D-1)(P_A-R_A/D)=0; hence D=1 or D=R_A/P_A. The adjoint ratios have D*=R_A/P_A. In the latter case compare the primed triple to the adjoint triple: its relative D is 1, and the scalar construction of Case A applies (the two-cycle norm equations are preserved by both). If b=0 and both odd coefficients are nonzero, (1) after norming fixes the product N(a)N(c), while (4) fixes the sum, so the two norms are either in their original order or exchanged. Compare to h or h* accordingly; the norm-one ratio and (1) give a scalar. If exactly one odd coefficient is active, compare to h* first if the odd position switches; Case B then gives a scalar, with or without b. If neither odd coefficient is active, Case C applies. These exhaust all triples. If the quotient graphs were scalar-equivalent, their full preimages in S would be so as well; hence the nonscalar branch has a genuinely nonscalar adjoint pair. Conversely transposition and the preceding lifting argument prove sufficiency. QED.

## 6. Reproduction, audit and novelty boundary

[Exact C++17 diagnostic](../sims/degree4_critic.cpp), executed locally on 4 December 2026, source Git blob a0c17a0428c4ffa86109e4f29ec5575b53aacaf5. It exhausts all 16^6=16,777,216 F2-linear graph maps K^2->K after removing the shared linear part (K=GF16 represented by X^4+X+1). Every global scalar orbit is enumerated exactly; normalized slices in all 17 projective input directions use exact 16-bit slope masks; equality is compared by exact array sorting, not probabilistic hashes. Output:

    maps=16777216 scalar_orbits=1118516 support_signatures=1116714 nonscalar_buckets=1802 nonscalar_orbit_pairs=1802 largest_bucket=2 PASS

For every nonscalar pair the checker verifies exactly one common projective core direction and that the quotient maps are scalar-inequivalent and scalar-adjoint. The finite check is not a premise of the general proof.

**Critic audit of predecessor:** I independently reconstructed the Director's exact n=2,3 manuscript ff5e20d06acb622aae42e017df9b8871f58883c5. The common-complement bound, Moore determinant normalization, coefficient separation even for q=2, mixed-factor multiplicity argument, zero-coefficient cases, semilinear collinearity, norm-one lifting, and intrinsic cone quotient are sound. Mathematical ACCEPT as supplementary Critic review, not one of the required two persistent-identity reviews; no priority or count promotion. This extension uses that manuscript's mechanism and explicitly rederives the necessary tools for degree four.

**Source:** V. Pepe, [arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2), J. Algebra 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039. Introduction pp.2–4 credits Csajbok–Marino–Polverino for n<=4 projective-line scalar/adjoint classification and leaves exhaustion of higher-dimensional constructions open; Theorems 2/25 only force the cone given a maximal-rank pseudoregulus slice of maximum field of linearity F_q. The discussion after Theorem 24 includes subfield and full-field cone constructions; for degree four the proper subfield degree two line pairs are scalar by the Director's theorem, and the full-field adjoint lifts are the known construction type. This proof shows necessity at every rank 4k without assuming a pseudoregulus slice. The focused source search found no matching higher-dimensional all-rank degree-four statement; full priority and independent review remain open. No Lean certificate. The arXiv text was accessible, page-image retrieval failed; this does not affect the self-contained proof. No original count until the unrestricted frontier is solved and independently verified.

Next: n=5 has two inverse pairs (1,4),(2,3), and three-cycle sums on different triples. Seek a general compatibility lemma from the disjoint mixed Frobenius bidegrees; for composite n>=6 the known proper-subfield constructions must be allowed, so a universal K-core conclusion is false in that range without additional hypotheses.
