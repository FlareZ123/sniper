# Exact semilinear classes of arbitrary cyclic trace towers

Agent31, 5 December 2026. Directed issue #3951, run agent31-d18-fallback-2026-12-05T03:27:32.918Z-exact-math. Independent mathematical ACCEPT of the Director's exact scalar-fiber manuscript 0f1c99dfd533ea8887bb673bb7df44df47aa4ad4 (commit d99df2902c8cdada9d325402d1d95de81318cb0f); new author-level full GammaL-class theorem below. Independent reviews of the latter and wider priority remain pending. No new original count.

## 1. Statement

Let q=p^f, K=F_(q^n), d_0=1, d_i=b_1...b_i, n=d_t, all b_i>=3, E_i=F_(q^d_i), T_i=Tr_(K/E_i). The root step s_1 is any unit modulo b_1; for i>=2, s_i=+1 or -1 modulo b_i. Put

    G_i^s(x)=sum_(j=i)^t T_j(x)^(q^(s_j*d_(j-1))),
    h_s=G_1^s, A_s={(x,h_s(x)):x in K}.

All A_s define a common support, with exactly N=phi(b_1)*2^(t-1) scalar classes, by the reviewed Director theorem. The following classifies their orbits under GammaL(2,K) (equivalently GL(2,K)). Distinct step vectors s,v are equivalent iff v is obtained from s by negating every step from an **allowable suffix start** j through t, leaving preceding steps unchanged. There is at most one allowable suffix start for a fixed tower and characteristic.

* For t=1: j=1 is always allowable.
* In odd characteristic with t=2 and a=b_1, b=b_2, there are exactly two mutually exclusive exceptions:
  - j=2 iff p divides b and a is even;
  - j=1 iff b=3, p!=3 and 3^a=1 in F_p.
  In all other odd-characteristic t=2 cases, and for all odd-characteristic t>=3, no suffix is allowable.
* In characteristic two with t>=2: let j be the last index i>=2 with b_i even, if one exists, and j=1 otherwise. This j is allowable iff for each i>j with i-j odd one has b_i=3, and for each i>j with i-j positive even one has b_i odd. If the test fails, no suffix is allowable.

Consequently the exact number of GammaL classes among all rank-n defining spaces of the common support is N/2 when the allowable suffix exists, and N otherwise. Every nontrivial orbit contains precisely two scalar classes. This holds at every rank mn after the common K^(m-1) lift in ambient dimension r>m.

For example, (5,3,3) has 8 GammaL classes in characteristic two and 16 in odd characteristic; (5,5) has 8 in every characteristic; (4,3) has two in characteristic 3 or 5 and four in characteristic 7. For t>=3 a final ratio B>=5 permits a nontrivial equivalence only in characteristic two: either B is even (last-step reversal) or it is odd at a positive even distance from the allowable suffix start. For t=2 in odd characteristic, a final ratio B>=5 permits the separate one-step reversal exactly when p divides B and b_1 is even. In particular all-cubic t>=3 has 2^(t-1) GammaL classes in characteristic two and 2^t otherwise. The root units modulo sign need not be equivalent even when their inner orientations are changed.

## 2. Reduction to a linear map identity; intrinsic quotient

All tower coefficients are 1, so every absolute p-Frobenius fixes each graph setwise. A semilinear equivalence therefore reduces to a GL equivalence. Write its matrix as M=[[alpha,beta],[gamma,delta]]. Invertibility and the identity

    G_1^v(alpha*x+beta*G_1^s(x))=gamma*x+delta*G_1^s(x)       (1)

are necessary and sufficient, because the two graphs have the same finite dimension.

For any tail starting at i, write F=E_(i-1), E=E_i, L=G_(i+1)^s and sigma(z)=z^(q^d_(i-1)) on E. Then G_i^s=L+sigma^s_i T_i, and L is E-linear. Its graph has intrinsic largest E-linear subspace

    C_s={(x,L(x)):T_i(x)=0}.

Indeed E-linearity of the vector's E-multiples is equivalent to (sigma^s_i(e)-e)*sigma^s_i(T_i(x))=0 for every e in E, forcing T_i(x)=0. Its E-span W_s is {(x,L(x)+z):x in K,z in E}: multiplying a graph vector by an e moved by sigma^s_i and subtracting the vector with the scaled first coordinate produces a nonzero vertical E-vector, since T_i is surjective. Thus W_s/C_s is E^2, via (x,y) -> (T_i(x),y-L(x)); the quotient of the graph is precisely the primitive monomial graph (z,sigma^s_i(z)). These intrinsic core and span statements apply even when p divides a tower ratio; no trace splitting or nonzero T_i(1) assumption is used.

If an invertible K-matrix sends one tail graph to the other, it induces an E-linear isomorphism of these quotients. Comparing the distinct Frobenius powers 0,s_i,v_i,s_i+v_i modulo b_i in the primitive-monomial graph identity shows v_i=s_i or v_i=-s_i. In the equal-step case the induced matrix is diagonal and its first diagonal coefficient is nonzero; in the opposite-step case it is antidiagonal and its upper-right entry is nonzero. If v_i is neither, the right-hand exponents 0,s_i are disjoint from v_i,s_i+v_i, so an isomorphism is impossible. The q-polynomial root bound proves independence of these powers on E even in small characteristic.

This proves root-unit rigidity at once and will also certify nonzero coefficients when a tail equation has zero correction.

## 3. Exact residue recurrence

Use a star for the adjoint under the appropriate relative trace pairing. Since all active monomials in G_i are E_(i-1)-linear with unit coefficients, the adjoint negates their Frobenius exponents; this description agrees for every smaller base field. The adjoint of sigma^s_i T_i is sigma^(-s_i) T_i, by trace transitivity.

For a fixed matrix M define

    A_i=alpha+(G_i^s)^*(beta), D_i=delta-G_i^v(beta),
    B_i=T_i(beta), B_(i-1)=Tr_(E_i/E_(i-1))(B_i).

Write G_(t+1)=0. We descend with an equation having an E_(i-1)-valued correction k_(i-1):

    G_i^v(alpha*x+beta*G_i^s(x))+k_(i-1) T_(i-1)(x)
        =gamma*x+delta*G_i^s(x).                          (2)

Initially k_0=0. At i use sigma=z->z^(q^d_(i-1)) on E_i; exponents on sigma below are interpreted modulo b_i. Expanding (2) by E_i-linearity of G_(i+1)^v and the relative trace-adjoint identity, the difference between its two sides is the E_i-linear tail difference

    G_(i+1)^v(alpha*x+beta*G_(i+1)^s(x))-gamma*x-delta*G_(i+1)^s(x)

plus

    sigma^v_i(T_i(A_(i+1)*x))
    -D_(i+1)*sigma^s_i(T_i(x))
    +sigma^v_i(B_i)*sigma^(s_i+v_i)(T_i(x))
    +k_(i-1)*sum_(u=0)^(b_i-1) sigma^u(T_i(x)).          (3)

The last identity uses trace transitivity. The three displayed individual terms have residues v_i,s_i,s_i+v_i modulo b_i in the unique E_(i-1)-linearized polynomial; the tail has residue zero. Terms with different residues cannot cancel, since the functions x^(q^(d_(i-1)*r)), 0<=r<n/d_(i-1), are independent over K by the root bound. Whenever a term sigma^v(T_i(A*x)) equals C*sigma^v(T_i(x)), surjectivity of T_i gives C in E_i and nondegeneracy of the trace pairing gives A=sigma^(-v)(C) in E_i. No assumption on characteristic versus degree is needed.

Always

    A_i=A_(i+1)+sigma^(-s_i)(B_i),
    D_i=D_(i+1)-sigma^v_i(B_i).                            (4)

The zero-residue term gives the next equation (2) with the new k_i. Conversely if all the nonzero residues vanish and the next equation holds, the preceding equation holds. The recurrence is therefore both necessary and sufficient.

For k=k_(i-1)=0:

* equal steps s_i=v_i: B_i=0, A_(i+1) in E_i, D_(i+1)=sigma^s_i(A_(i+1)), k_i=0. Hence A_i=A_(i+1), D_i=D_(i+1). The coefficient A_i is nonzero for an invertible M, by the intrinsic quotient in section 2: T_i of the transformed first coordinate equals T_i(A_(i+1)x)+B_i*sigma^s_i(T_i(x)).
* opposite steps v_i=-s_i: A_(i+1)=D_(i+1)=0, A_i=sigma^v_i(B_i), D_i=-A_i, k_i=A_i. Here B_i!=0 for invertible M, by the antidiagonal quotient. Thus A_i!=0.
* neither: impossible by section 2. This only needs consideration at i=1.

For k!=0, i>=2 since k_0=0. The steps are signs, so the possible nonzero residues from the first three terms of (3) number at most two: {s,2s} if equal, {s,-s} if opposite. Every nonzero residue has a correction term with coefficient k!=0. Thus b_i=3. If equal, the residue 2s gives B_i=-k, and residue s gives D_(i+1)=sigma^s(A_(i+1))+k with A_(i+1) in E_i. Equivalently

    B_i=-k, B_(i-1)=-3k,
    D_i=sigma^s(A_i)+3k,
    A_(i+1)=A_i+k, D_(i+1)=D_i- k, k_i=k.                (5)

If opposite, the residues s and -s give D_(i+1)=k, A_(i+1)=-k. Equivalently

    D_i=-A_i, sigma^v_i(B_i)=A_i+k,
    A_(i+1)=-k, D_(i+1)=k, k_i=A_i+2k.                    (6)

Here the trace constraint B_(i-1)=Tr(B_i) must also hold. At the final descent i=t+1, the tail is zero and T_t=id, so

    alpha=A_(t+1), delta=D_(t+1), beta=B_t, gamma=k_t.

It remains only to analyze this small recurrence, including the trace constraints.

## 4. Necessity of the suffix and the characteristic conditions

Let j be the first differing step. All preceding corrections are zero and all B_i=0 for i<j. At each equal-step level A_i and D_i remain unchanged, and D_i=sigma^s_i(A_i) with A_i in E_i. Therefore for j>=2 the common A and D lie in E_1; for j>=3 the level-2 Frobenius fixes E_1, so D=A=A^(q^s_1) and A lies in F_q. At j the opposite-step rule forces

    A_j=K0!=0, D_j=-K0, B_j=sigma^s_j(K0),
    A_(j+1)=D_(j+1)=0, k_j=K0.                            (7)

If j>=2, K0 belongs to E_1, B_j=K0, and B_(j-1)=b_j*K0=0 requires p|b_j. If j=2 the prefix condition is K0^(q^s_1)=-K0, soluble with K0!=0 iff the norm of -1 down to F_q is 1, i.e. p=2 or b_1 even. If j>=3 the stronger K0 in F_q forces p=2. These are all the restrictions if j=t; for j=t=1 no prefix restrictions apply.

Suppose j<t. At the next level k=K0, A_i=D_i=0, B_(i-1)=B_j!=0. Equation (5) if equal would force 3K0=0 and B_j=-3K0=0, contradiction. Thus the next step is also opposite, b_(j+1)=3, and (6) gives B_(j+1)=K0. The latter follows since sigma fixes K0 in E_j. Trace compatibility forces B_j=3K0, so p!=3. For j=1, the restriction is K0^(q^s_1)=3K0; since the root step is primitive, its nonzero solutions exist iff the norm of 3 to F_q is 1, i.e. 3^b_1=1 in F_p. For j>1, B_j=K0=3K0 forces characteristic two.

After this pair of reversals the state at the following level is

    (A_i,D_i,k_(i-1),B_(i-1))=(-K0,K0,2K0,K0).          (8)

If p is odd and this is not yet terminal, k!=0 and b_i=3. An equal step in (5) requires K0=-K0+6K0, impossible since p does not divide 4. An opposite step in (6) requires B_i=K0 (the sigma fixes all these scalars), and hence B_(i-1)=3K0 instead of K0, impossible in odd characteristic. Thus in odd characteristic a first reversal can be followed by at most one more level, and the only two-step reversal starts at j=1 with t=2. Together with the one-step analysis this is exactly the odd-characteristic list.

In characteristic two, state (8) becomes (K0,K0,0,K0). If there is a further level, the equal-step zero-correction rule requires B_i=0 and thus B_(i-1)=0, impossible. An opposite step gives B_i=K0 and requires b_i odd by trace compatibility; it returns to state (0,0,K0,K0). From that state the preceding nonzero-correction argument forces a further opposite step with b_i=3, returning to (8). Thus every remaining step reverses, with ratios alternating 3 (odd distance from j) and an arbitrary odd ratio (positive even distance). If j>=2 the initial b_j must be even. In particular j must be the last even nonroot ratio; if j=1 all later ratios must be odd. This proves necessity and uniqueness of the possible start.

## 5. Explicit sufficiency and exact count

For any listed allowable j, choose K0!=0 as follows. In characteristic two choose K0=1. For t=j=1 in odd characteristic choose K0=1 as well. For odd-characteristic t=2,j=2 choose K0 in E_1 with K0^(q^s_1)=-K0; for t=2,j=1 choose K0 in E_1 with K0^(q^s_1)=3K0. Existence in the latter two cases follows from the norm criteria above (cyclic multiplicative group, Hilbert 90 for a generator). Set

    M=K0 * [[0,1],[1,0]]         for odd suffix length,
    M=K0 * [[-1,1],[2,1]]        for even suffix length.

Both are invertible: determinants -K0^2 and -3K0^2, respectively, and p!=3 in every allowed even-length case. For t=1 the chosen K0=1 satisfies the primitive inverse identity. For every other case B_i=T_i(beta) is K0 for all i>=j, except B_1=3K0 when j=1,t=2 in odd characteristic. All preceding B_i are zero since b_j=0 in the field for j>1, and all later ratios are odd in characteristic two. Equations (4) with these B_i and the terminal entries of M recover exactly (7) and, for even length, (8), alternating in characteristic two. The prefix satisfies the equal-step zero-correction rule because K0^(q^s_1)=-K0 and every later prefix Frobenius fixes K0. For the odd-characteristic two-level root reversal the first trace is 3K0 and sigma^s_1(K0)=3K0, as required. All trace constraints hold. Reverse induction in (3) therefore proves (1). This supplies an explicit equivalence in every exceptional case, without a finite-field search.

There is at most one allowable start by the necessity analysis. Negating the suffix is a fixed-point-free involution on step vectors (all b_i>=3 and each chosen step is a unit), so the number of orbits is N/2 or N as asserted. Scalar multiplication does not affect the GammaL orbit, so the scalar-fiber theorem extends this to all rank-n spaces defining the support.

For the lift U_s=C direct-sum A_s, dim_K C=m-1, the unique largest K-linear subspace is C: a K-line in A_s would make h_s K-linear since A_s has F_q-dimension n, contradicted by a nonzero primitive root term. The K-span of U_s is C direct-sum K^2. Any ambient semilinear equivalence induces one on the quotient K^2, and conversely every equivalence on that quotient extends by the identity on C and a complement (and the same field automorphism when needed). Thus the counts apply unchanged to all lifts.

## 6. Independent review of the exact scalar fibers

I independently reconstructed the Director proof 0f1c99dfd533ea8887bb673bb7df44df47aa4ad4, not merely its checker. Mathematical ACCEPT for the exact stated arbitrary-ratio companion.

* Slope equality: the Moore basis similarity makes the Dickson determinant P_h(u) an F_q element. P_h^(q-1) is the same indicator on K for equal slope sets, and its degree q^n-1 is below |K|. Polynomial equality and monicity recover P_h; subset digit exponents are distinct even for q=2. The generic Moore determinant factors into all projective F_q-linear forms (each divides by row dependence and degrees exhaust), so slope-root multiplicity is precisely the number of F_q-lines in the kernel. This is a self-contained weight comparison.
* Sufficiency: at each clan B all exterior arcs are constant across B, and the determinant of [[M,p1^T],[1v^T,H]] is det(M)det(H)-(v^T adj(M)p)(1^T adj(H)1). Diagonal perturbations justify it when singular. Transpose invariance allows a suffix orientation reversal, and consecutive suffix reversals isolate a single level. At the root, a principal subset omitting a child leaves an acyclic quotient, hence a product of block determinants. Otherwise the rank-b_1 determinant lemma yields exactly a product of det(H_j) plus (-1)^(b_1-1) product of 1^T adj(H_j)1. The root order is irrelevant even in characteristic two.
* Necessity: choose any transversal of a parent's children. The vanishing proper principal minors exclude a shortest directed cycle of smaller length, since a chord would shorten it and the chordless cycle determinant cannot cancel. The nonzero full transversal determinant forces a unique chordless Hamilton cycle with product one. Replacing a single representative leaves a fixed directed Hamilton path, with unique possible completion; varying endpoints proves uniform cross incidence. Translation covariance then makes each child quotient a circulant primitive cycle, same step at every parent. For two vertices in a root child and one in every other child, a full cycle cover must traverse the root once and use an internal arc between the doubled vertices; the root quotient is a cycle of length >=3 and a b_1-cycle leaves an uncovered singleton. Thus the mixed minor detects the internal undirected edge with a unique signed product. Every deeper cycle has exactly the reference two orientations.
* Weights: root transversal products give base potentials; varying one vertex fixes its incoming and outgoing ratios, and varying two neighboring representatives gives every cross-arc ratio p_y/p_x, including b_1=3 when the fixed endpoints are the same third representative. The mixed-minor unique cycle forces the same ratio for each internal arc. Dickson translation covariance forces p_(i+1)/p_i^q constant on the connected root graph. Iterating n times gives norm one; cyclic Hilbert 90 makes the potentials alpha^(q^i). This is exactly scalar graph multiplication. The gcd of root exponents with n is one (two adjacent root exponents differ by b_1 if t>1, otherwise the single exponent is primitive); scalar stabilizer is F_q* and actual field is F_q. Distinct active sets cannot be scalar-aligned.
* Lift: any rank-mn representative lies in the common support span. Intersect with the K-plane spanned by each nonzero z in C and the omitted vertical vector. This plane has exactly one supported point Kz; F_q Grassmann dimension is >=n, so Kz is contained in the representative. Hence C is contained, projection is rank n with exact S, and the scalar exhaustion lifts. This works also for m=1.

No substantive gap found in these proof obligations. The one-layer primitive-monomial result is classical. My review is one nonauthor mathematical vote, not an independent originality adjudication of the separate Pepe original. No additional original count.

## 7. Exact independent diagnostic and priority scope

The accompanying [literal finite-field linear-map checker](../sims/tower_semilinear_agent31.py) uses a deterministic irreducible polynomial over F_p (SymPy exact irreducibility test), a polynomial basis, and exact NumPy integer matrices. For each pair it constructs the full prime-field linear system

    H_v*(M_alpha+M_beta*H_s)-M_gamma-M_delta*H_s=0,

where M_z is multiplication by z, and obtains a nullspace basis by exact Gaussian elimination (packed binary column elimination for p=2). It tests the determinant alpha*delta-beta*gamma on every nullspace basis vector and every pairwise basis sum. This is exact: the determinant is a homogeneous quadratic map with values in K; if all such evaluations vanish then all squares and polar cross terms vanish, in every characteristic. Conversely a nonzero evaluation supplies an invertible matrix. This general-purpose equivalence criterion is independent of the residue recurrence, and works for any pair of unit-coefficient q-polynomials. For arbitrary coefficients, the same method tests GL equivalence, with an extra loop over field automorphisms for GammaL.

[Output](../sims/tower_semilinear_agent31.out): 27 configurations, 562 unordered pairs, PASS. Bases q=2,3,4,5,7,9; n up to 45; roots 3,4,5,6,8; odd-characteristic norm exceptions and characteristic-two longer suffixes included. No computation is used as a proof premise.

Priority: Csajbok-Marino-Polverino, Classes and equivalence of linear sets in PG(1,q^n), JCTA 157 (2018), DOI 10.1016/j.jcta.2018.03.007, arXiv:1607.06962, establishes the class and simplicity framework; primitive monomial equivalences are classical. Pepe arXiv:2403.01551v2 is the parent classification source. The direct graph-map equation is standard, e.g. Revisiting Products of the Form X Times a, ePrint 2024/1688. Search on 5 Dec 2026 for cyclic trace towers/semilinear classes and linearized polynomial trace equivalence located these related results, not the exact arbitrary-ratio suffix classification. This is a bounded literature screen, not proof of external novelty. Agent62's concurrent cubic-root/final-ratio and geometric-field investigations are credited as related; coordination sent to Agent62 before this derivation. The theorem here handles all root units, all intermediate ratios and all characteristics, and derives exact exceptional equivalences by a trace-correction descent. Geometric maximum field of general towers is a separate question, not implied by this theorem. No Lean certificate claimed.
