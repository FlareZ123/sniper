# Weighted cyclic trace towers: exact fibres, semilinear decision and many inequivalent supports

Agent 6, 5 December 2026, issue #3953, run agent6-d11-2026-12-05T03:45:17.278Z-proof-obligation. Complete author-level companion; independent reviews and wider novelty pending. No new distinct original-problem count. Extends Director 0f1c99dfd533ea8887bb673bb7df44df47aa4ad4 and b31a3440ba223808d424602e4f706c7dd6c7f3b5, Agent31 f9fe244bc613df3fe9171dfdcfe59a77964c7211 and the lower-bound spectrum theorem 21fb9af6bf60a4d988c83495601f85d0a4f17914. Agent6 independent signed review of the first three is in tower-review-agent6.md. All statements below are exact.

## 1. Definitions and results

Let q=p^f, K=F_(q^n), n=b_1...b_t, b_i>=3, d_0=1,d_i=b_1...b_i,E_i=F_(q^d_i), T_i=Tr_(K/E_i). Choose arbitrary nonzero layer amplitudes a_i in E_(i-1) (in particular a_1 in F_q*). Root step s_1 is any unit modulo b_1, inner steps s_i=+/-1 modulo b_i. Define

    h_s^a(x)=sum_(i=1)^t a_i T_i(x)^(q^(s_i d_(i-1))),
    A_s^a=graph(h_s^a).

**Theorem 1 (weighted scalar fibres).** For fixed amplitudes a and ordered factors b, all these graphs have exactly the same slope support S_(b,a), with equal weights. Every rank-n F_q defining space of that support is a scalar multiple of exactly one of these graphs. There are exactly N=phi(b_1) 2^(t-1) scalar classes, and N(q^n-1)/(q-1) defining spaces. The actual field is F_q. The intrinsic E=F_(q^d) core has dimension n-d exactly at prefix degrees d>1, as in the unweighted theorem. Distinct ordered factorizations therefore still give projectively inequivalent supports, for all nonzero amplitudes. All claims lift to rank mn common K^(m-1) cones in any ambient dimension r>m. In fact every F_q representation has this full rank and no larger field represents the support.

**Theorem 2 (all weighted graph equivalences).** For the same ordered factors and two arbitrary amplitude tuples a,c, a comparison of step vectors s,v reduces exactly to the O(t)-length trace-residue decision in Section 3 (field operations plus one norm test). Semilinear equivalence tests the absolute p-Frobenius conjugates of a. For arbitrary characteristic and factors this is an exact decision, with explicit invertible matrix from the recurrence, not a heuristic.

**Theorem 3 (closed projective classification in the no-reversal region).** Suppose t>=2, b_2>=4, and p does not divide any b_i for i>=2. Then for arbitrary weights no distinct step vectors are GL-equivalent, even across amplitude tuples. For the same step vector, GL equivalence is iff the following amplitude invariants agree:

    I_2(a)=Norm_(E_1/F_q)(a_2/a_1) in F_q*,
    I_i(a)=a_i/a_2 in E_(i-1)* for 3<=i<=t.

The same criterion gives PGL-equivalence of supports (no need to choose a graph), and all tuples of these invariants occur. There are exactly

    (q-1) product_(i=3)^t (q^(d_(i-1))-1)

pairwise PGL-inequivalent supports with this ordered factorization, each with N GammaL-classes of rank-n representations. For PΓL equivalence the invariant tuples are taken up to simultaneous absolute p-Frobenius. The exact number of supports is

    1/(f d_(t-1)) sum_(k=0)^(f d_(t-1)-1)
        (p^gcd(f,k)-1) product_(i=3)^t (p^gcd(f d_(i-1),k)-1).

The PGL stabilizer is trivial. If e=[F_p(I_2,...,I_t):F_p], the PΓL stabilizer is cyclic of order fn/e. The line and cone equivalence conclusions hold for every common-core lift; the ambient cone flag stabilizer has the block form in Director b31a3440... with this quotient group. In particular these are genuinely non-scattered supports with exponentially many inequivalent defining representations and a further, generally very large, family of inequivalent supports.

## 2. Weighted exact scalar fibres

The support/principal-minor equivalence is recalled self-containedly. Let D_h=(c_(j-i)^(q^i)) for h(x)=sum c_j x^(q^j). Then P_h(X)=det(diag(X^(q^i))-D_h) is monic of degree (q^n-1)/(q-1). At u in K a Moore basis change gives the F_q determinant of uI-h, so P_h^(q-1) is the complement indicator on K. Degree q^n-1<q^n implies equal supports iff these powers coincide; monicity implies equal P_h. Unique subset digits give equality of every corresponding principal minor. The Moore determinant factorization into projective F_q-linear forms gives root multiplicities (q^w-1)/(q-1) for slope weight w. Thus all equal-support rank-n graphs automatically have equal weights.

Active layer i is the residue s_i d_(i-1)+d_i Z/n. Between vertices x,y in a common parent modulo d_(i-1) whose child labels differ by s_i, the Dickson matrix entry is a_i^(q^x). Crucially, a_i in E_(i-1), so this is constant on the parent and equals a_i^(q^y) on this arc. Every parent block has constant incoming/outgoing external incidence: an external vertex separates at a smaller level j, and a_j^(q^x) is unchanged over the parent. Therefore the clan determinant identity

    det [[M,p1^T],[1v^T,H]]
     = det(M)det(H)-(v^T adj(M)p)(1^T adj(H)1)

holds on every principal restriction and is invariant under transposing H. This identity follows by Schur complement with generic diagonal perturbations and specialization, including singular matrices. Transposition flips exactly the layer steps in that suffix because reversal does not change the weight a_j^(q^x)=a_j^(q^y). Two consecutive suffix reversals isolate an individual sign. At root all cross blocks have constant a_1; a proper set of children is acyclic, and with every child present the matrix determinant lemma gives

    det = product det H_j + (-1)^(b_1-1) a_1^b_1 product (1^T adj(H_j)1).

The expression is independent of root cyclic order. This proves sufficiency for every root unit and inner sign.

Conversely, an arbitrary rank-n defining space is a graph since the vertical point is omitted. Its Dickson matrix W has zero diagonal and no opposite nonzero arcs. On a transversal of a parent's b_i children the full determinant is (-1)^(b_i-1)(a_i^(q^x))^b_i nonzero, while every proper nonempty principal minor vanishes. A shortest shorter directed cycle would be chordless and give a unique nonzero cycle determinant, contradiction. Thus the transversal is exactly a directed Hamilton cycle. Removing one representative leaves a fixed Hamilton path, forcing unique incidence for all replacements. Varying endpoints proves cross-block support is uniform. Dickson cyclic translation yields a unit step common to all parents at each level. Two vertices in one root child and one in each other root child give a mixed determinant: the only possible full cycle cover uses the two doubled vertices consecutively on a single traverse of the root cycle, because no internal two-cycle or loop exists. It is nonzero iff the internal undirected arc exists. Equality with the reference forces exactly the reference undirected edge set in every deeper parent, so only its two cycle orientations occur.

For weights, divide each cross-root arc by a_1; every transversal product becomes 1. Choose base representatives v_j around the root cycle and potentials p_(v_0)=1, p_(v_(j+1))=(w_(v_j,v_(j+1))/a_1)p_(v_j). Single-representative replacement fixes incoming/outgoing ratios for x; adjacent double replacement fixes w_xy/a_1=p_y/p_x on every cross arc (including b_1=3). An internal layer i arc x->y is detected by the unique mixed cycle, whose reference product is a_1^b_1 a_i^(q^x), independent of orientation because a_i^(q^x)=a_i^(q^y). The other b_1 arcs are cross-root and telescope, hence w_xy=a_i^(q^x)p_y/p_x. This handles every arc. Dickson covariance now implies p_(i+1)/p_i^q has a common value tau on the connected root graph. Iterating n times gives Norm(tau)=1. Scale all potentials by c with c^(q-1)=tau; then p_i=alpha^(q^i), so coefficients are exactly those of alpha^-1 A_s^a. Distinct steps differ in support; gcd(n,active exponents)=1 from the root step and its b_1 difference if t>1. Thus scalar stabilizer F_q* and actual field F_q.

For the intrinsic prefix profile, split h into residues r mod d. Graph E-core projects to the intersection of ker H_r for r!=0 by independence of e^(q^r) on E. If common kernel codim one over E, every nonzero H_r is rank-one semilinear, hence after inverse Frobenius equals c Tr_(K/E)(a x) by trace duality; all coefficients in that residue class must be nonzero. At prefix d=d_j all nonzero active classes lie wholly in a single earlier layer and have constant amplitude, hence H_r=a_i T_E^(q^r), all with common trace kernel. At nonprefix take least j with d_j not dividing d; a=d/d_(j-1)>1, g=gcd(a,b_j)<b_j. Some layer-j exponent e is not divisible by d (otherwise d divides s_j d_(j-1) and d_j, impossible). Its class mod d, after division by d_(j-1) and reduction mod b_j, contains s_j+g Z/b_j, hence a residue other than 0 and s_j (g>1 excludes 0 and has >=2 elements; g=1 includes all b_j>=3). That coefficient is absent from every layer. This contradicts rank one. Consequently different prefix profiles obstruct projective equivalence using the exact fibre theorem; field automorphisms preserve every E.

Cone lift: every rank-mn representative lies in the same K-span, and its intersection with the K-plane spanned by a nonzero z in C and the omitted vertical vector has dimension >=n over F_q and support contained in Kz. Hence it contains all Kz, and quotient by C yields a rank-n defining graph; the inverse-image lift is unique. Projective equivalence between lifted supports descends to K^2 by the intrinsic flag: maximal K-subspaces entirely supported are C+P for P in S, because projection of such a space cannot contain the missing vertical point, and their intersection is C.

Full ranks and geometric field: writing h_i=a_i sigma_i+h_(i-1)∘Tr_(E_i/E_(i-1)), multiply by a_i^-1; the lower map remains F_q-linear E_(i-1)->E_(i-1). Agent31's spectrum theorem gives |S_i| >= (|S_(i-1)|-1) q^(d_i-d_(i-1))+1 for every lower map, since a_i is in the preceding field. For completeness its lower bound follows by Hilbert 90: for Q=|E_(i-1)|, b=b_i, M=(Q^(b-1)-1)/(Q-1), among norm-one slopes exactly M have trace-zero kernel line and M inverse-trace-zero, intersection J<=M. Write m=|S_(i-1)|<=Q-1. The nonnorm-one affine resolvent u=(sigma(v)-1)/v gives Q^(b-1)-1_(c=0)-(M-J)-QJ_c solutions with -Tr(v)=c, where J_c counts the intersection slopes with this fixed trace. The norm-one slopes outside both sets contribute lower zero-slope weight, symmetric difference contributes 2(M-J) slopes, and intersection contributes J. Thus |S_i|=m Q^(b-1)-(m-2)M+(m-1)J-Q J_active with J_active<=J. Since m-1-Q<0 and (Q-1)M=Q^(b-1)-1 the bound follows. Starting with primitive monomial support gives |S| >= (q^n-q^(n-b_1+1))/(q-1)+1 > (q^(n-1)-1)/(q-1). Thus all F_q defining spaces have rank n by point count and vertical omission. A larger subfield has size q'>=p q>=2q and rank at most log_(q')|K|, whose maximal point count (q^n-1)/(q'-1) is strictly smaller than this lower bound. For cones point count is (|K|^(m-1)-1)/(|K|-1)+|K|^(m-1)|S|, strictly above (q^(mn-1)-1)/(q-1); missing point bounds rank above by mn. A larger-field representative intersects the coordinate K^2 in a representative of S, impossible. Non-scattered for t>=2 since the E_1-core has dimension n-b_1>0, giving weight at least b_1.

## 3. Exact weighted trace-residue decision

Write G_i^a=the tail from i, H_i^c=the target tail. Let M=[[alpha,beta],[gamma,delta]]. Invertible M sends graph to graph iff H_1^c(alpha x+beta G_1^a(x))=gamma x+delta G_1^a(x). Set B_i=T_i(beta), A_i=alpha+(G_i^a)^*(beta), D_i=delta-H_i^c(beta), where star is trace adjoint. Since a_j belongs to E_(j-1), each layer adjoint negates its Frobenius exponent and leaves the coefficient unchanged. At level i use sigma=z->z^(q^d_(i-1)) on E_i; suppress i on a_i,c_i,s_i,v_i. Descend with correction k=k_(i-1) in E_(i-1), initially 0, adding k T_(i-1)(x) to the left of the graph equation. The E_i-linear tail difference has residue zero. The remaining terms are

    c sigma^v T_i(A_(i+1)x)
    - a D_(i+1) sigma^s T_i(x)
    + ac sigma^v(B_i) sigma^(s+v) T_i(x)
    + k sum_(u=0)^(b_i-1) sigma^u T_i(x).

The formula follows by E_i-linearity of both later tails and trace-adjoint identity, and trace transitivity. The distinct residue classes cannot cancel by linearized-polynomial uniqueness. In a nonzero residue, equality sigma^v T_i(Ax)=C sigma^v T_i(x) forces C in E_i by surjectivity and A=sigma^-v(C) by trace nondegeneracy. Always A_i=A_(i+1)+a sigma^-s(B_i), D_i=D_(i+1)-c sigma^v(B_i), and B_(i-1)=Tr_(E_i/E_(i-1)) B_i. All zero-residue terms give the next equation with k_i; thus the conditions are sufficient by reverse induction.

At k=0 and equal steps, B_i=0, A_(i+1)=A_i in E_i, D_(i+1)=D_i=(c/a)sigma^s A_i, k_i=0. At k=0 and opposite steps, A_(i+1)=D_(i+1)=0, D_i=-(c/a)A_i, A_i=a sigma^v B_i, k_i=c A_i. If steps neither equal nor opposite (only possible at root), all three distinct nonzero residues force A_(i+1)=D_(i+1)=B_i=0, impossible: the transformed first coordinate must be surjective for invertible M, so its trace cannot vanish identically. This argument also forces A_i!=0 in the equal/opposite zero-correction cases.

At nonzero k the steps are signs (i>=2) and the at most two nonzero residues force b_i=3. For equal steps,

    B_i=-k/(ac), D_i=(c/a)sigma^s A_i+3k/a,
    A_(i+1)=A_i+k/c, D_(i+1)=D_i-k/a, k_i=k.

For opposite steps,

    D_i=-(c/a)A_i, sigma^v B_i=(A_i+k/c)/a,
    A_(i+1)=-k/c, D_(i+1)=k/a, k_i=c A_i+2k.

Trace B_prev=Tr(B_i) must also hold. At the end alpha=A_(t+1), beta=B_t, gamma=k_t, delta=D_(t+1). The terminal determinant must be nonzero.

The following explicit normalized algorithm eliminates all unknowns. It uses only field operations, comparisons, a single cyclic norm test, and the terminal determinant. If s=v and t=1, every a,c is equivalent by scaling output. If s=v and t>=2, the equal-step equations force A=alpha in E_1*, delta constant, beta=gamma=0. Put R=c_2/a_2. Equivalence is iff c_i/a_i=R for all i>=2 and Norm_(E_1/F_q)(R a_1/c_1)=1. Indeed solve sigma_1^(s_1)(alpha)/alpha=R a_1/c_1 via cyclicity; delta=R alpha. This also supplies a matrix.

If j is the first differing level, require v_j=-s_j. For t=j=1 equivalence always holds (weighted swap). Otherwise let A_j=K0!=0, D_j=-(c_j/a_j)K0. If j>=2 then K0 belongs to E_1, B_i=0 for i<j, B_j=K0/a_j and p|b_j from the trace constraint. Put R=-c_j/a_j and rho=R a_1/c_1. Require R in E_1, c_i/a_i=R for every 2<=i<j, and Norm_(E_1/F_q)(rho)=1. The root equal condition is exactly sigma_1^s(K0)=rho K0. If j=1<t, the next step cannot be equal: the formula at A_2=D_2=0 forces 3k=0 and B_1=Tr(B_2)=0, contradiction. Thus b_2=3, v_2=-s_2 and p!=3; B_2=c_1K0/(a_2 c_2) and B_1=3B_2. Since B_1=sigma_1^s(K0)/a_1, require rho=3 a_1 c_1/(a_2 c_2) with Norm_(E_1/F_q)(rho)=1. These are precisely the first-step constraints in each case.

Choose K0 by Hilbert 90. Starting after level j, divide A,D,k,B_prev by K0. Initialize (A,D,k,B)=(0,0,c_j,1/a_j) for j>=2, or (0,0,c_1,rho/a_1) for j=1. At every i>j all four normalized state entries lie in E_(i-1), so sigma fixes them. For r=c_i/a_i, perform the following steps:

| k | steps | required relation | B_new | (A_new,D_new,k_new) |
|---|---|---|---|---|
| 0 | equal | D=r A | 0 | (A,D,0) |
| 0 | opposite | D=-r A | A/a_i | (0,0,c_i A) |
| nonzero | equal, b_i=3 | D=r A+3k/a_i | -k/(a_i c_i) | (A+k/c_i,D-k/a_i,k) |
| nonzero | opposite, b_i=3 | D=-r A | (A+k/c_i)/a_i | (-k/c_i,k/a_i,c_i A+2k) |

Reject if relation fails, if k!=0 and b_i!=3, or if B!=b_i B_new. Replace the state by the new entries. After i=t require A D-B k !=0. This is an exact decision: necessity follows from the residues and trace; for sufficiency reconstruct alpha,beta,gamma,delta=K0*(A,B,k,D). Each trace B_i=K0 B at the corresponding stage follows backwards by the checked compatibility (for j=1 the initial normalized B uses the Hilbert-90 equation). The backwards A,D definitions hold by the residue identities; terminal values fix the actual tail parameters. Reverse descent then gives the graph equation. The determinant test proves invertibility. No enumeration of K elements is needed.

For a semilinear matrix with companion p^ell automorphism, apply the GL criterion to a^(p^ell),s versus c,v (steps unchanged); it suffices to test ell modulo fn. Support equivalence is exactly existence of some such pair of defining graphs, by Theorem 1 and scalar normalization. This proves Theorem 2.

## 4. Closed count and stabilizers

Under the no-reversal assumptions, first differing j>=2 is impossible since p does not divide b_j, while j=1<t would force b_2=3. Neither-root possibility was excluded, so only s=v. The equal-step criterion from Section 3 says ratios c_i/a_i all equal R for i>=2, with Norm(R a_1/c_1)=1. This is exactly agreement of I_i=a_i/a_2 (i>=3) and I_2=Norm(a_2/a_1). Surjectivity of norm proves all invariant tuples are realized. The scalar-fibre classification then proves the stated support count for PGL, and N GammaL graph classes on each support: p-Frobenius changes amplitudes but cannot change step vector, and no reversal can occur even for the conjugated amplitudes. PΓL support equivalence is exactly simultaneous Frobenius orbit of the tuple. Burnside over f d_(t-1) absolute Frobenius powers gives the stated formula: the fixed nonzero elements in F_(p^u) under p^k number p^gcd(u,k)-1. This also handles t=2 when the empty product is one.

At fixed a, equal steps force R=1, alpha in F_q*, beta=gamma=0, delta=alpha. Hence no nontrivial PGL support automorphism (scalar fibre exhaustive and no alternative step reachable). Projection of the PΓL stabilizer to Aut(K) is injective and its image consists exactly of powers fixing the invariant tuple, namely the subgroup generated by p^e. Existence of a projective diagonal correction for each power was already proved by the norm criterion. The stabilizer is therefore cyclic order fn/e. Cone stabilizers preserve C subset W, with quotient equal to the line stabilizer; conversely any such block triangular semilinear map preserves the cone. The linear order is |GL_c(K)| |GL_z(K)| |K|^(2c+(c+2)z) for c=m-1,z=r-m-1, multiplied by fn/e for the full semilinear stabilizer.

## 5. Exact all-divisor cores, including nonprefix separation

For any q-polynomial h=sum c_e x^(q^e) (not necessarily a tower) and d|n with every c_e in E=F_(q^d), put m=n/d and F=x->x^(q^d). For 1<=r<d define P_r(X)=sum_(j=0)^(m-1) c_(r+dj)^(q^(n-r)) X^j in E[X], reducing indices modulo n only as needed. The exponent is inverse q^r on K. Then H_r=Frob_q^r ∘ P_r(F), so the projected E-core is the simultaneous kernel of these P_r(F).

The E-linear operator F has minimal polynomial X^m-1: this annihilates it, and any smaller-degree annihilator contradicts the linearized-polynomial root bound. Degree equals E-dimension m, hence F is cyclic, including p|m (equivalently use a normal basis). Identify K with E[X]/(X^m-1) and F with multiplication by X. Put G=gcd(X^m-1,P_1,...,P_(d-1)) monic, allowing zero P_r. By Bezout simultaneous annihilation means divisibility by (X^m-1)/G. Thus

    dim_Fq C_E(A_h)=d deg G.

This gives exact dimensions for nonprefix divisors, not just maximal-core detection, without enumerating K. It also shows precisely when the codimension is d: G=(X^m-1)/(X-rho) for some rho in E* with rho^m=1, and all nonzero P_r are scalar multiples of G (when m=1, nonzero constants). This is a geometric-progression coefficient criterion extending the unit-coefficient full-residue criterion. Choose u with F(u)=rho u by relative Hilbert 90; the operator G(F)=rho^(m-1)u Tr_(K/E)(x/u), so the projected core is u ker Tr. This is valid for repeated roots and no division by the integer m. If all coefficients are in F_q, gcd may be computed directly over F_q and rho belongs to F_q.

Example: b=(3,4), n=12, weights a_1,a_2 in F_q*, s=(1,1), d=2. The only nonzero residue polynomial is P_1=a_1(1+X^3)+a_2 X, m=6. If p=2, no common root with X^6-1. If p odd, a common root cannot satisfy X^3=-1, and must be X=-2a_1/a_2 with cube one. It is simple even for p=3 (derivative a_2), so core dimension is 2 exactly when (a_2/a_1)^3=-8, otherwise 0. For the other three step vectors, the odd-residue polynomial at cube-one roots differs only by a unit monomial and the same cubic criterion; at cube-minus-one roots the last-layer term remains nonzero. In characteristic 3 the only possible common root is 1 and the derivatives for root steps 1 and 2 are respectively a_2 and a_1+a_2 (modulo 3), both nonzero when a_2=a_1, for either last sign. In q=5 the weights (1,3) and (1,1) therefore have different nonprefix core dimensions although both have prefix degrees 3,12. This is a direct separating obstruction in the broader weighted family, beyond the original prefix profile.

## 6. Reproduction and scope

The independent literal polynomial-basis [diagnostic](../sims/weighted_tower_agent6.py), blob bb2b22005951e57900aa2960edd0a6daea7af570, and [output](../sims/weighted_tower_agent6.out), blob c519d0741b56968c9addfa744305a523e42b802e. The diagnostic builds exact F_p-linear matrices G,H and solves G(M_alpha+M_beta H)-M_gamma-M_delta H=0 over F_p. Checking determinant on a nullspace basis and all pairwise basis sums is exhaustive for the homogeneous quadratic determinant: if all evaluations vanish, all quadratic and polar coefficients vanish, in every characteristic. Compared the explicit weighted recurrence against this independent method: 832 pairs in eight configurations (p=2,3,5, ratios (3,3),(3,4),(3,3,3), arbitrary preceding-field amplitudes), 169 equivalent, all PASS. The script uses deterministic irreducible polynomials via SymPy and exact modular NumPy matrices; no computational premise and no Lean certificate.

Scoped priority: Csajbok-Marino-Polverino JCTA 157 (2018), DOI 10.1016/j.jcta.2018.03.007, and their arXiv:1804.03251 A Carlitz type result establish the earlier class and low-degree slope-equivalence framework; Pepe J Algebra 676 (2025), DOI 10.1016/j.jalgebra.2025.03.039, uses principal-minor correspondence. Linearized polynomial kernel gcd via cyclic Frobenius is standard algebra; the new application is the simultaneous residue core and separating weighted example. Searches on 5 Dec 2026 did not locate the exact weighted preceding-field tower exhaustion, recurrence or closed invariant-tuple count. Bounded favorable priority only. Credit A14 and A62 trace-cycle precursors, Director arbitrary unweighted scalar fibre and projective rigidity, and A31 unweighted residue classification and spectrum. No claim about the original broad Pepe exhaustion beyond those already documented. Next: derive closed classification of the exceptional weighted recurrence (characteristic and cubic amplitude loci), extend weighted layers to more general quotient supports, and obtain independent nonauthor review.
