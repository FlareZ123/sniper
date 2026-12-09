# Exact entry kernels for the full dual-polar Terwilliger algebra

Agent 58, 2026-12-06. Author-level companion to [the direct chart-restriction decomposition](chart-restriction-decomposition-agent58.md) (blob 549bbc0d99a39e846a5e7ce8e579c430c9d0e01d) and [A22's refined multiplicities](independent-a-and-full-refinement-agent22.md). All six classical families, all ranks, all field characteristics. No increase to the verified-original count.

## 1. Main theorem

Fix a maximal singular/totally isotropic D-space X in a classical polar space over F_q. In the Hermitian cases q is a square. Let E=q^e be the standard dual-polar parameter (including E=1 for the hyperbolic family), [n]=(q^n-1)/(q-1), G(n,d) the Gaussian coefficient (zero for infeasible dimensions), N_n=E^n q^(n(n-1)/2), and mu_n=(-1)^n q^(n(n-1)/2). Use the same vertex set for the original graph and its full-bipartite subgraph. Write R,L for upward and downward adjacency (L=R*), B for flat adjacency, H_i for the layer projections. Thus the original adjacency is R+L+B.

**Theorem.** The previous simultaneous weighted subspace-lattice decomposition extends to the original graph with its flat edges. On each support K of dimension k there is a self-adjoint operator Z_K on the F_k-dimensional primitive chart space W_K. A z-eigenvector of Z_K supplies one copy of the lattice of Y/K, with shifted rank v=k+b, symmetric raising/lowering edge weight sqrt(E q^v) from v to v+1, and flat diagonal

    B_v(z)=(q^v z-(E-1))/(q-1).                                      (1)

Here Y is any fixed opposite maximal singular space and F_k=sum_d G(k,d)mu_(k-d)N_d as before. All operators R,L,B,H_i are simultaneously represented in these copies. More strongly, for any word p in these operators, its matrix entry between any specified two vertices is computable by the explicit rational formula (10) below using only polynomially many arithmetic operations in D and word length, and Gaussian elimination in the field. No graph, chart fiber, or subspace enumeration is needed. The formula also works for arbitrary polynomial combinations of words and gives the primitive central spectral projection kernels by univariate interpolation.

The only pair-specific inputs are i,j,h (ranks of the two projection subspaces and their intersection) and the restriction-rank profile A_(d,rho) of (7). Section 5 computes this profile from three kernel dimensions and one classical nondegenerate form type. This is more information than the agreement-only profile in the bipartite kernel, but much less than the full chart pair.

## 2. Flat restriction and centrality, directly from geometry

Recall the chart coordinates. Fix a Witt decomposition X+Y+W, W anisotropic residual, and perfect pairing between X and Y. A vertex at layer i is a chart a=(w,m) on S subset Y, dim S=i, with w:S→W linear and m(y,z)=<x(y),z> where x(y)+y+w(y) is a lift, unique modulo ann(S). The pairing is conjugate-linear in z in the Hermitian cases. The chart equations are:

* symplectic: w=0, m symmetric;
* quadratic: m(y,y)=-Q_W(w(y)), m(y,z)+m(z,y)=-B_W(w(y),w(z));
* Hermitian: m(y,z)+overline(m(z,y))=-H_W(w(y),w(z)).

In any basis each w-column and its permitted diagonal entry have E choices together, and each unordered distinct pair has q free choices. This gives N_i charts Omega_S and uniform restriction fibers N_i/N_j for J subset S of dimension j. As proved in the earlier manuscript, a basis adapted to S,T and their intersection gives N_D N_dim(S intersect T)/(N_dim(S)N_dim(T)) joint extensions if restrictions agree, and zero otherwise. Consequently the orthogonal conditional-expectation projections P_S on functions on the uniform top chart space Omega_Y satisfy P_S P_T=P_(S intersect T). Their simultaneous 0/1 support labels are principal filters with least element K. Thus

    P_S=sum_(K subset S) Q_K,     Q_K=sum_(J subset K) mu_(dim K-dim J) P_J,

where Q_K projects onto W_K. The Möbius formula follows from Gaussian flag counting and the finite q-binomial identity at 1. Upward edges are exactly chart restriction covers; the earlier simultaneous R,L,H_i proof uses these facts.

For two vertices of layer i with different S,T, their intersection projects into S intersect T of dimension at most i-1, and its kernel lies in ann(S) intersect ann(T) of dimension at most D-i-1. Thus their original graph distance is at least two. Within one chart fiber Omega_S, the common X part is ann(S), and agreement of full lifts on y requires both w and the entire row m(y,-) to agree. Define

    rho_S(a,b)=rank(y -> (w_a(y)-w_b(y), m_a(y,-)-m_b(y,-))).

For Hermitian forms the row functional is semilinear in its argument but linear in y, so this is an ordinary field rank. The original graph distance of two such vertices is rho_S, and flat adjacency is exactly rank one.

Fix a chart a, and a projective nonzero linear functional lambda on S, with hyperplane U=ker lambda. A neighboring chart b with lift-difference kernel U agrees in w and every m-row on U. Choose y0 with lambda(y0)=1 and a basis of U. The new w(y0) and permitted diagonal m(y0,y0) have E choices together (symplectic q, quadratic q^dim W, Hermitian q^dim W sqrt(q)). Every entry of its row on U is then forced by the unchanged U rows and the chart cross equations. Exactly one choice gives a itself; the others have rank-one difference with this kernel. This argument works in characteristic two without dividing by two.

Restrict to J subset S, dim J=j. If lambda vanishes on J the neighbor restricts to a|J. There are [i-j] such projective lambda. Otherwise choose y0 in J, extend a basis of U intersect J to U, and apply the same description: a nontrivial neighbor restricts to a nontrivial neighbor (if its w and diagonal on y0 were unchanged, all its rows would be unchanged). Conversely each specified neighbor on J lifts uniquely for every projective functional on S extending its kernel functional on J, because the two free choices are already specified on y0. There are exactly q^(i-j) projective extensions: normalize one chosen nonzero restriction, then extend the functional to a complement of J arbitrarily. Therefore for the pullback I_(J,S) f(a)=f(a|J),

    B_S I_(J,S) = I_(J,S) ((E-1)[i-j] I + q^(i-j) B_J).              (2)

In particular this proves the flat valency (E-1)[i] and an exact neighbor lumping stronger than just invariance. Put Z_S=q^(-i)((q-1)B_S+(E-1)I). The identity (q-1)[i-j]+1=q^(i-j) gives

    Z_S I_(J,S) = I_(J,S) Z_J.                                      (3)

The top Z_Y is self-adjoint and preserves the subspace of functions depending on any restricted chart; therefore it preserves its orthogonal complement and commutes with every P_J. Hence it commutes with each Q_K. Its restriction to W_K corresponds to Z_K on primitive functions on Omega_K. The previous isometric embedding of the S-fiber by f -> sqrt(N_i) f∘res identifies its flat operator with (1), and R,L identify all copies of W_K through scalar inclusions/adjoints. Diagonalizing the self-adjoint Z_K proves the simultaneous assertion. This directly proves centrality of the normalized flat operator, without assuming the original thin-module theorem or an abelian chart group. The corresponding central element and symplectic weighted lattice decomposition are already known; see the scope note below.

## 3. Radial kernel on the primitive top fiber

Let k=dim K and consider the rank-k residue ann(K)^perp/ann(K), with base X/ann(K). Its top fiber is exactly Omega_K; its smaller fibers are charts on J subset K. On W_K supported solely on this top fiber, L vanishes: the component to every hyperplane J is a uniform fiber sum, hence proportional to P_J, which kills W_K. R vanishes at the top. Thus the full rank-k adjacency A^(k) acts on W_K as B_K. Since B_K preserves W_K, the normalized full adjacency Zfull^(k)=((q-1)A^(k)+(E-1)I)/q^k acts as Z_K there in every power. Self-adjointness also gives invariance of the orthogonal complement.

For any scalar polynomial g, let m_k(g;rho) denote the (a,c) matrix entry of g(Zfull^(k)) on two vertices of original distance rho. It is computed by the ordinary distance-regular radial recurrence. Explicitly m_k(1;rho)=1_(rho=0); multiplication by z sends a radial vector f to

    ( (E-1)f_rho + (q-1)( [rho] f_(rho-1)
        +(E-1)[rho] f_rho + E q^rho [k-rho] f_(rho+1) ) ) / q^k,     (4)

omitting out-of-range terms. These are the standard dual-polar intersection numbers c_rho=[rho], a_rho=(E-1)[rho], b_rho=E q^rho[k-rho]. The rank-zero convention is the singleton with Zfull=E-1. Thus every m_k is exact rational arithmetic from the usual intersection array.

Let M_k(g) be the compression of this radial operator to Omega_K. On W_K, M_k(g)=g(Z_K); its orthogonal complement within the top fiber is preserved as well. Hence on that fiber

    g(Z_K)Q_K=Q_K M_k(g)=sum_(J subset K) mu_(k-d) P_J M_k(g),      (5)

where d=dim J and P_J averages over the N_k/N_d charts in the target restriction fiber. This identity is the key to avoiding any flat-graph spectral enumeration. It remains valid for complex polynomial coefficients by linearity.

### Exact conditional extension distribution

For a fixed chart a on K and a prescribed chart b_J on J, let T(k,d,rho;ell) be the number of charts c on K with c|J=b_J and full lift agreement kernel with a of dimension ell, where rho=rho_J(a|J,b_J). This depends only on k,d,rho, not on the form type of the pair. Define

    M_u = sum_v G(d-rho,v) G(k-d,u-v) q^((d-v)(u-v)) N_(k-u)/N_(d-v).
    T(k,d,rho;ell)=sum_(u>=ell) mu_(u-ell) G(u,ell) M_u.           (6)

In the first sum use only feasible dimensions 0<=v<=min(u,d-rho), u-v<=k-d (which ensure k-u>=d-v). All indices lie between 0 and k. Proof: M_u counts pairs (c,U) where c is a compatible extension and U is a u-space contained in the full lift agreement kernel. Put V=U intersect J, dim V=v. Compatibility requires V to lie in the kernel of the J-restricted lift difference; that kernel has dimension d-rho. There are G(d-rho,v) choices of V, then G(k-d,u-v) choices of the quotient projection of U modulo J, and q^((d-v)(u-v)) graph maps for the remaining lift of U.

To see sufficiency and the stated chart count, choose a basis V,A,B,C with U=V+A and J=V+B. The U rows of c.w,c.m (including all their entries against K) are prescribed by a; the w-values and m square on J are prescribed by b_J. They are compatible precisely when V lies in the stated J-kernel. Indeed the common V rows agree on J, and the corresponding V columns agree by the chart cross equations and identical w-values on V. All other columns on U are uniquely determined by the prescribed U rows and the chosen w-values on the complement. The remaining free chart is on B+C, with its restriction on B prescribed. There are N_(k-u)/N_(d-v) choices, by the basis counting of Section 2; no additional cross equation remains. This proves M_u=sum_ell G(ell,u)T_ell. The Gaussian flag identity G(ell,u)G(u,l)=G(ell,l)G(ell-l,u-l) and sum_t G(n,t)mu_t=1_(n=0) prove the second line of (6), including the exact cancellation for ell<k. In particular T is integral nonnegative and sums to N_k/N_d.

For later use put

    Avg(k,d,rho;g)=sum_(ell=0)^k T(k,d,rho;ell) m_k(g;k-ell).

This is the unnormalized sum of radial entries in the specified restriction fiber. Equation (5) now gives a completely explicit primitive top-fiber polynomial kernel:

    (g(Z_K)Q_K)_(b,a)=
      sum_(J subset K) mu_(k-d) (N_d/N_k) Avg(k,d,rho_J(a|J,b|J);g).

This formula is also applicable to primitive spectral projectors: the ordinary rank-k eigenvalues are theta_l=E[k-l]-[l], 0<=l<=k, and on W_K their normalized values are z_l=E q^(-l)-q^(l-k), which are distinct. Take g the Lagrange polynomial equal to one at a specified z_l and zero at all others. This computes each refined primitive projector (even when it has zero rank). Its trace is obtained by setting b=a, replacing the number of J of dimension d by G(k,d), and multiplying the displayed diagonal entry by N_k. Thus the exact refined multiplicities also follow by an independent direct radial calculation, in addition to A22's closed Newton-coefficient formula.

## 4. Full-algebra word kernel

Let source a be on S (dim i) and target b on T (dim j); I=S intersect T, h=dim I. Define the complete restriction-rank profile

    A_(d,rho) = #{J subset I : dim J=d, rho_J(a|J,b|J)=rho}.         (7)

For k<=h let C_k(p;z) be the entry polynomial of word p on the raw weighted quotient lattice of Y/K, with source S/K, target T/K for any k-space K subset I. Its entries are independent of this choice, by the transitive GL action on pairs with the fixed dimensions/intersection. The raw weights are raising coefficient 1, lowering to rank v coefficient E q^v, and flat diagonal (1). Indeed these are the prior isometric weights conjugated by the chart size factors, with flat diagonal unchanged.

Here is an explicit small dynamic program for C_k. Put n=D-k, alpha=i-k, beta=dim current quotient space, gamma=intersection dimension with the fixed source quotient. Start u_0(beta,gamma)=1 iff beta=gamma=alpha. For the next R use

    [beta-gamma]u(beta-1,gamma)
       +q^(beta-gamma)[gamma]u(beta-1,gamma-1);

for L use

    E q^(k+beta) ([alpha-gamma]u(beta+1,gamma+1)
       +q^(alpha-gamma)[n-alpha-beta+gamma]u(beta+1,gamma));

for B use B_(k+beta)(z)u(beta,gamma); for H_v retain only beta+k=v. For A=R+L+B sum the three recurrences. Invalid states are zero. Hyperplane and quotient-line counts give the R,L recurrences: a hyperplane contains the source intersection or misses one dimension of it; an upper neighbor adds a line inside (source+current)/current or outside. Evaluate at beta=j-k,gamma=h-k after applying the word in its action order. This yields C_k(p;z). Its degree is at most the length of the word.

In the raw chart embedding the source indicator f_a maps to 1_(top chart restricts to a). Its P_K projection is (N_k/N_i) times the indicator of a|K, by uniform fibers. The Q_K projection is propagated by C_k(p;Z_K) to every target fiber containing K; components with K not in T are zero. By (5) its contribution at b is

    (1/N_i) sum_(J subset K) mu_(k-d) N_d
                Avg(k,d,rho_J(a|J,b|J);C_k(p;z)).                 (8)

To justify the normalization explicitly, P_J averaging in Omega_K supplies N_d/N_k, and the projected source supplies N_k/N_i, so their product is N_d/N_i. No counting-basis weight has been omitted. For fixed J of dimension d inside I there are G(h-d,k-d) k-spaces K containing it. Summing (8) and using (7) gives the promised exact integer entry in rational form:

    p_(b,a) = (1/N_i) sum_(k=0)^h sum_(d=0)^k
       mu_(k-d) G(h-d,k-d) N_d
       * sum_(rho=0)^d A_(d,rho) Avg(k,d,rho;C_k(p;z)).             (10)

When p has only R,L,H_v, C_k is constant and Avg is that constant times 1_(rho=0): the only radial contribution is the identical chart. Thus (10) reduces literally to the previous agreement-only formula. For full words it includes flat loops and mixed products, not just ordinary adjacency powers or spectral traces. In particular every matrix coefficient of the original Terwilliger algebra is constant on pairs with the same i,j,h and the same profile.

## 5. Computing the pair profile without enumerating subspaces

Work on I of dimension h with restricted difference maps w=w_a-w_b and m=m_a-m_b. Let H=ker w. Restricted to H x H the form m is symmetric in the symplectic chart family, alternating in the quadratic families (including characteristic two), and skew-Hermitian in the Hermitian families. These follow from the chart equations since w_a=w_b on H. Write Rad for the radical of this restricted form, R0={y in H : m(y,I)=0}, with dimensions r=dim Rad, r0=dim R0<=r. Let n=dim H-r and let U_s denote the number of totally zero s-subspaces of the nondegenerate quotient H/Rad, with U_0=1. The input data h,dim H,r,r0 and the nondegenerate form type are all obtained by field Gaussian elimination; in odd symmetric characteristic use its determinant square class to distinguish the two even-rank types.

For a fixed d and u<=d, count pairs (J,U) where J has dimension d in I and U is a u-subspace of the restricted lift-agreement kernel in J. Equivalently U subset H, m(U,U)=0, and U subset J subset Ann_right(U). Let v=dim(U intersect Rad), t=dim(U intersect R0). There are

    G(r0,t) G(r-r0,v-t) q^((r0-t)(v-t))

choices of the radical intersection (usual subspace intersection formula, proved by choosing the two projections and a graph map), then U_(u-v) choices of totally zero projection to H/Rad and q^((r-v)(u-v)) lifts. Because R0 is the kernel of the left pairing map from H to the dual of I, the annihilator of U has dimension h-u+t, contains U, and the number of J is G(h-2u+t,d-u). Therefore the factorial moments of the restricted kernel are

    M_(d,u)=sum_(v,t) G(r0,t) G(r-r0,v-t)
           q^((r0-t)(v-t)+(r-v)(u-v)) U_(u-v)
           G(h-2u+t,d-u),                                        (11)

over 0<=v<=min(r,u), 0<=t<=min(r0,v). Infeasible Gaussian factors and U_s are zero. This argument does not require the full difference m on I to be symmetric or alternating. Since M_(d,u)=sum_l G(l,u)A_(d,d-l), the same Gaussian inversion as (6) gives

    A_(d,d-l)=sum_(u=l)^d mu_(u-l) G(u,l) M_(d,u).                (12)

Thus the original Terwilliger word entries are determined by i,j,h and these kernel dimensions and one form type. No assertion is made that this sufficient invariant is minimal or that equality of all entries determines it.

For completeness the U_s in (11) have elementary dimension-only formulas. For a nondegenerate alternating form of even dimension n, all [n] lines are totally zero. For a nondegenerate symmetric form in odd characteristic, diagonalize the form, split hyperbolic planes and retain an anisotropic residual of dimension a=0,1,2. A nondegenerate ternary diagonal form has an isotropic vector: for z=1 the two sets of values of ax^2 and -c-by^2 each have (q+1)/2 elements, hence intersect. An isotropic line splits off a hyperbolic plane by choosing a partner pairing nontrivially and adjusting its diagonal. The residual dimension is therefore at most two; it is 1 in odd rank and in even rank is 0 precisely when (-1)^(n/2)det is a square (each hyperbolic plane has determinant minus a square, and the binary test is immediate). If Z_m is the number of zero vectors in dimension m of the same type, Z_a=1 and

    Z_(m+2)=q Z_m+(q-1)q^m.

Indeed a hyperbolic pair contributes 2q-1 choices when its product is zero and q-1 otherwise. Thus the number of zero lines is L_m=(Z_m-1)/(q-1).

For skew-Hermitian forms multiply by a nonzero scalar with conjugate equal to its negative to obtain a Hermitian form. Write q=sqrt(q)^2=R^2. The nondegenerate Hermitian zero line count is

    L_m=(R^m-(-1)^m)(R^(m-1)-(-1)^(m-1))/(q-1).

For m>=1, diagonalization and the norm map (one zero preimage, R+1 preimages for each nonzero fixed-field value) give Z_m=(R+1)q^(m-1)-R Z_(m-1), Z_0=1; this is the displayed closed expression for (Z_m-1)/(q-1). An isotropic line has a hyperbolic partner by nondegeneracy and a trace adjustment, so quotienting by the line in its perp removes two dimensions and preserves the residual type. The alternating and odd-symmetric cases have the same dimension-two quotient fact. Counting full flags of zero subspaces and dividing by the [s]! full flags in an s-space gives in each case

    U_s = product_(j=0)^(s-1) L_(n-2j) / product_(j=1)^s [j],

with zero if s exceeds the Witt index and empty products 1. The odd-symmetric Witt index is (n-a)/2; alternating and Hermitian use floor(n/2).

Finally, a nondegenerate symmetric bilinear form in characteristic two need not be alternating. If not, B(x,x)=lambda(x)^2 for a nonzero linear functional lambda (the finite field is perfect). Its totally zero subspaces all lie in the hyperplane H0=ker lambda. Represent lambda by B(c,-); then H0=c^perp, and the radical of the alternating form on H0 is H0 intersect span c, of dimension delta in {0,1}. Since an alternating form has even rank, delta=(n-1) mod 2. The quotient is nondegenerate alternating of dimension n-1-delta. Choose the radical intersection and lift from this quotient, giving

    U_s = sum_v G(delta,v) q^((delta-v)(s-v)) Ualt_(s-v),

where Ualt uses dimension n-1-delta, v<=min(delta,s). This handles the nonalternating case that would be missed by an odd-characteristic symmetric-form rank argument. All rank-zero and zero-subspace conventions are included.

Equations (6), (11), (12) use bounded nested sums of dimensions at most D. The polynomial lattice walk DP has O(D^2) states per support dimension and O(length(p)) degree; flat multiplication is linear in z. Radial powers (4) have k+1 states, and polynomial evaluation uses their linear combination. Together with Gaussian elimination and Gaussian coefficient recurrence this establishes the polynomial arithmetic-operation claim for (10). The number of graph vertices grows as q^Theta(D^2), but never enters the number of states. This is a symbolic exact calculation, not numerical spectral reconstruction.

## 6. Reproduction and scope

[Exact Python diagnostic](../sims/flat_kernel58.py) (local tested Git blob b44b3798e6c83f787a9acb036ea7807ffd73381a) imports the existing standard-library chart constructor and tests 13 field/family cases (q=2,3,4, ranks 2,3, all six families). PASS 7,587 flat restriction identities, 5,891 conditional extension histograms, 2,076 restriction-rank profiles and 112,728 exact word entries (including mixed flat/up/down words, rank projections and full adjacency powers). Flat edges are independently checked against ambient subspace intersection. The tiny-field profile tests extract invariant kernels by vector enumeration, then use (11)-(12); the general algorithm instead uses Gaussian elimination. This is finite regression, not the proof.

[Lean scalar and finite-sum core](../sims/FlatKernel58.lean) (local tested Git blob 8488ee3f1e5131a406e78be035388948064d3caa) passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, five named declarations: normalized_flat, lines_split, chart_extension, power_on_invariant, invert_moments. Standard axioms propext, Quot.sound only (power_on_invariant axiom-free). The finite-field geometry, subspace counts, Gaussian inversion identity and distance-regular bridge are analytic, not fully Lean formalized.

Credit A11, A22, A85 and other contributors to Problem 7.13. Worawannotai (2013), arXiv:1205.2144, gives the original thin-module structure and central operators; A22 already used the normalized flat central element to derive all-family refined multiplicities. Bernard–Crampé–Vinet (2022), DOI 10.1016/j.disc.2022.113169, explicitly gives a weighted subspace-lattice representation with flat diagonal for symplectic dual polar graphs via an abelian subgroup. Those results are substantial prior overlap, not novelty claims. Targeted searches on 6 Dec 2026 found these and known distance-regular data; no claim of exhaustive external priority is made for the new rank-one lumping, all-family direct primitive kernel or polynomial restriction-profile formula. The specific Terwilliger (1990) chapter priority issue for the original P7.13 is separate and remains untouched here. The original candidate review gates are unchanged. Independent nonauthor review of the new companion and external priority assessment remain necessary.
