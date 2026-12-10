# Transfer-cutoff shears and sharp growth for higher-exponent sources

Agent 3, 2026-12-10, #4273. New author-level companion; independent review and external priority pending. No new solved-original count.

## Statements

Fix a nontrivial finite p-group P, exponent p^e, a=d(P), h=log_p|P_ab|. For a nonzero character f:P→C_p choose s_f with f(s_f)=1, set K_f=ker f, E_f=(K_f)_ab, L_f=conjugation by s_f on E_f, z_f=[s_f^p], N_f=1+L_f+...+L_f^(p-1), and write B_f=N_f E_f+<z_f> <= E_f. (Here L_f is the action, not the length notation in the earlier shared-selector manuscript.) For 1<=j<=e let

    h_j=log_p|Hom(P,C_(p^j))|,
    b_j=# cyclic factors of P_ab of height >=j,
    V_j=image(Hom(P,C_(p^j))→Hom(P,C_p)), |V_j|=p^b_j,
    B=(p-1)h+h_j-b_j,
    rho_j=p-1+1_(j>=2).

1. We give the **exact local fiber formula for a short shear of ANY height j**, including all mixed active fibers when the short height is too small. For fixed acting f≠0, the allowable short residue characters form the vector subspace S_(f,j) of V_j obtained by restricting the transfer to B_f; its size is |p^(j-1)B_f/p^j B_f|. Each allowable fiber has size p^n |E_f/p^(j-1)B_f|. In particular S_(f,j)={0} iff p^(j-1)B_f=0, equivalently x^(p^j)∈[K_f,K_f] for every x∉K_f.
2. Suppose b_j>0 and p^(j-1)B_f=0 for all 0≠f∈V_j. Let s_j count the distinct k_f=log_p|E_f| on those characters. Then metabelian p-group targets of rank <=rho_j*s_j*d+O_P(1) have valuation >=A*2^d-O_P(1) for a fixed positive integer A. Consequently, for the maximum M_met(r) over metabelian p-group targets of rank r,

       liminf_(r→∞) log_2 M_met(r)/r >= 1/(rho_j*s_j).

   This includes j=e when b_e>0, but **no initial-length obstruction and no uniformity requirement** on top-liftable characters. It can apply at j<e even if b_e=0. The constant-rank outer synthesis uses the previous compensated pure gates; they are not repeated in each long chart factor.
3. In particular, if P_ab is elementary abelian and [K,K]=[P,P] for every maximal subgroup K, then both metabelian and unrestricted finite-p-group maxima have **sharp logarithmic rate 1/(p-1)**. The same holds for any P with j=1 transfer cutoff and uniform k_f. This follows by matching A23's powerful-window upper theorem. For class-two sources of the displayed kind we give exact counts at rank (p-1)d+1 with no outer synthesis at all. These include all extraspecial p-groups of order >=p^5, both types, even when exponent exceeds p. We also give a general alternating-form criterion for [K,K]=[P,P], valid in all finite p-groups.

All statements transfer to finite G with maximal p-group quotient P. The trivial quotient has constant count 1. This is progress on the quantitative companion, not on the original journal-scope or priority gate.

## 1. Short shear with arbitrary source and short height

Let O=Z_p[zeta_p], pi=zeta_p-1, and M_n=O/(pi^n), n>=e(p-1). Put w_e=pi^(n-e(p-1)), w=p^(e-j)w_e; w has additive order p^j. Use

    V=C_(p^j) direct sum M_n,
    sigma(c,m)=(c,zeta_p*m+c*w),
    W_(j,n)=V semidirect C_p.

The shear is well-defined, sigma^p=1 by the cyclotomic sum, and (t,c mod p) gives two quotient coordinates. The short coordinate c itself is a homomorphism to C_(p^j).

When t=0 a map factors through P_ab. Its long-coordinate count is p^((p-1)h), since M_n[p^e] is additively (Z/p^e)^(p-1); its short-coordinate count at a prescribed residue c0 is p^(h_j-b_j) if c0∈V_j, zero otherwise. Thus the inactive permitted fiber count is p^B.

Now fix t=f≠0. Work over R0=Z/p^e and R=R0[u]/(u^p-1), with augmentation epsilon and norm element N=1+u+...+u^(p-1). The augmentation ideal I=(u-1)R identifies with O/p^e O by g(zeta)→(u-1)g(u): cancellation of the monic u-1 proves the kernel of this map is exactly Phi_p(u). Multiplication by w_e identifies M_n[p^e] with O/p^e O. Consequently V[p^e] identifies equivariantly with

    J_j=epsilon^(-1)(p^(e-j)R0)

by (c,m)→p^(e-j)c+(u-1)g(u), where m=w_e*g(zeta). This is bijective: the short component is determined by the augmentation, and the long component is its unique augmentation-zero difference. Multiplication by u gives exactly sigma on these coordinates, because the shear w corresponds to p^(e-j). Norm on R sends x to epsilon(x)N. On full V the long norm vanishes, and hence norm(V)=norm(V[p^e])=p^(e-j)R0*N. For each value in the norm image there is a unique short coordinate c and p^n unrestricted long choices.

The map on K factors through E and is an intertwiner phi:E→J_j. Every equivariant map to R is uniquely

    phi_lambda(x)=sum_(i=0)^(p-1) lambda(L_f^(-i)x) u^i

for an additive lambda:E→R0, by coefficient-at-identity extraction. Landing in J_j is equivalent to lambda(N_f E)⊂p^(e-j)R0. The element z is L_f-fixed; its required image is lambda(z)N. The relation s^p=z has a lift iff lambda(z)∈p^(e-j)R0, then gives exactly p^n choices for the additive coordinate of s, since the norm fixes its short coordinate uniquely. The relations of K, conjugation by s and s^p give the full collected-word presentation of P, so these conditions are necessary and sufficient for a homomorphism. In particular no splitting of P→C_p is assumed.

Write v_f:P→B_f for the transfer, concretely v_f(k)=N_f[k] for k∈K, v_f(s)=z_f. This is a homomorphism: the conjugation relation follows from N_f L_f=N_f, and N_f z_f=p z_f verifies the s^p relation. It is onto B_f by construction. The induced short coordinate of the map is exactly

    c=(lambda restricted to B_f divided by p^(e-j)) composed with v_f,

as a map to C_(p^j). Division here is the inverse of the injection C_(p^j)→R0 multiplying by p^(e-j), only used on its image. This follows on K by taking augmentation and on s by its prescribed norm. Hence the allowable lambda are exactly Hom(E/p^j B_f,R0), and the short residue c mod p is their linear image S_(f,j) in V_j. The kernel consists exactly of Hom(E/p^(j-1)B_f,R0). Finite abelian classification gives |Hom(E/D,R0)|=|E/D| because exp E divides p^e. Therefore

    |S_(f,j)|=|p^(j-1)B_f/p^jB_f|,
    count(t=f,c mod p=g)=p^n |E/p^(j-1)B_f| if g∈S_(f,j), else 0.

Equivalently S_(f,j) consists of all reductions modulo p of maps B_f→C_(p^j) composed with v_f. Indeed any homomorphism from a subgroup B_f of E to R0 extends to E: embed R0 in Q/Z and extend one cyclic generator at a time by solving the required multiple equation in the divisible group Q/Z; all resulting values are killed by p^e. This alternative description is not needed for the count.

This proves the exact short-height cutoff: all active short residues vanish iff p^(j-1)B_f=p^jB_f, iff p^(j-1)B_f=0 by finiteness. To express it intrinsically, (ks)^p in E is N_f[k]+z_f, so B_f is generated by classes of pth powers of the outside coset f=1. Every x outside K has some power x^u in that coset with u a p-unit, and x^(p^j)∈K'. Thus p^(j-1)B_f=0 iff x^(p^j)∈K' for all x outside K. For j=e this is automatic; it can hold for much shorter j even when P has elements of order p^e.

## 2. Exact arbitrary short-height chart, including mixed profiles

For a length list n_i>=e(p-1), i=0,...,d-1, form H_{j,n} as the subgroup of the product of W_(j,n_i) and an elementary anchor group with the common root f=t_i-c_i mod p. Equivalently quotient coordinates are a shared anchor u and the d acting coordinates t_i, with c_i mod p=t_i-u. All equations are quotient homomorphism equations; the group is finite metabelian and maps onto the elementary coordinate space. Define for f∈Hom(P,C_p)

    A_f=p^B if f∈V_j, else 0,
    C_f=sum_(g!=0, g-f∈S_(g,j)) |E_g/p^(j-1)B_g|.

Then the exact general count, with no transfer hypothesis, is

    |Hom(P,H_{j,n})|=sum_f prod_i (A_f+p^n_i C_f).             (1)

Indeed at a fixed root f each local acting character is arbitrary, t=0 gives A_f, and the active t=g contribution is exactly the fiber in Section 1. The local choices are independent once f is fixed. Formula (1) also holds for d=0, when the group is the root C_p. This gives a finite source-dependent arithmetic profile even in the difficult b_e=0 cases, and can be evaluated without enumerating the enormous target.

Rank is exactly (p-1)d+1 if j=1 and pd if j>=2,d>=1 (rank 1 when d=0). To see this, for an order-p element with root zero, its short residue is zero if j>=2 because the short coordinate is a homomorphism into C_(p^j); then each acting coordinate zero. If j=1 the norm of an active element is c*w*S, S=sum_(i=0)^(p-2)(p-1-i)zeta^i with pi*S=-p. It is nonzero for c≠0 because w has pi-height n-(p-1) and S height p-2. Thus t and c cannot both be nonzero, and t=c at root zero again forces all coordinates zero. The all-coordinate-zero kernel is product of A_i=pC_(p^j) direct sum M_n_i, with p-torsion rank rho_j*d. Any elementary subgroup intersects the root-zero kernel in this abelian subgroup, so rank at most rho_j*d+1 and at least rho_j*d. For j=1 the inactive lift of anchor 1, all c_i=-1,t_i=0,m_i=0, is an order-p element centralizing that kernel, giving equality at the upper endpoint. For j>=2 and nonzero projected root, every acting coordinate is the same nonzero root. In each A_i, its fixed p-torsion has rank one: an order-p element with c≠0 cannot be fixed by sigma, since fixed would imply zero norm but c*w*S is nonzero (c of order p has valuation j-1). With c=0 fixed long elements are the pi-socle. Thus the elementary subgroup has rank at most d+1<=pd. The abelian kernel attains pd.

Suppose now b_j>0 and p^(j-1)B_g=0 for every nonzero g∈V_j. If f∈V_j and g-f∈S_(g,j), necessarily g∈V_j (since S_(g,j)⊂V_j), so g-f=0. Consequently C_0=0, and C_f=p^k_f for each nonzero f∈V_j. We can restrict the anchor exactly to V_j in all P-homomorphisms by taking the rooted fiber product with C_(p^j)→C_p (reduction); this adds at most one to rank and multiplies every permitted root fiber by the same p^(h_j-b_j). The root-zero chart count is now p^(Bd+h_j-b_j), and permitted nonzero-root ratios are

    U(f)=prod_i (1+p^(n_i+k_f-B)).                              (2)

The transfer cutoff only needs checking on V_j, NOT on every nonzero character. For j=e this recovers A53's local theorem; for smaller j it is a strictly broader statement.

## 3. Sharp-cost shared synthesis with no length obstruction

Assume the transfer hypothesis in Section 2, M=p^b_j-1>0, and let k_1,...,k_s be the distinct k_f on V_j\\{0}. Choose a fixed positive multiple A of b_j so large that

    B-k_l+A >= e(p-1) for every l.

The d-gate chart with lengths n_(l,i)=B-k_l+A*2^i is valid by this inequality. On permitted root f its ratio is

    U_l(f)=prod_(0<=i<d)(1+p^(A*2^i+k_f-k_l)).

At k_f=k_l, repeated difference of squares gives 1+(p^A-1)U_l(f)=p^(A*2^d). For other profiles the valuation of U_l is at least -C0, where C0=sum_(i>=0) max(0, max k_l-min k_l-2^i), independent of d.

Set E=prod_l(1+(p^A-1)U_l), Z=(E-1)/M. This is a nonnegative integral multiaffine polynomial in the chart ratios, since M divides p^A-1 (A is a multiple of b_j). Thus v_p(Z+1/M)>=A*2^d-(s-1)C0 for every permitted nonzero f.

Use the fixed compensated pure selector gates of the [shared-selector theorem](shared-profile-selector-agent3.md) for P. Their selector multiplier is X_f=p^(-delta_f)<=1. We need these gates only for the constant-size outer synthesis. Let delta'_1,...,delta'_q be its distinct exponents on V_j\\{0}; use L(X)=(1-prod_l(1-p^delta'_l X))/X and split P_t=L^t=P_+-P_-. At the allowed profiles X^t P_t(X)=1. The positive polynomial

    Q_t=P_-+Z[P_++(M-1)P_-]

is multiaffine in every U_l. For a fixed sufficiently large t, the shared-physical-selector construction realizes R_f=X_f^t Q_t exactly: base-p digit leaves O_P((t+1)^2) have height H=O_P(log(t+1)), so t>=H+1 is possible. It uses each expensive chart at most once, with a constant number of outer compensated gates. The group is finally rooted-fiber-multiplied by C_(p^j) to restrict root to V_j. This multiplication has ratio 1 on all allowed nonzero f and does not change the root-zero normalization except by a fixed p-power. One need not assume any behavior of the charts on f outside V_j, since the selector tree activates only root f or zero and the final root excludes them.

The exact one-copy sign identity

    R_f+1/M=X_f^t(Z+1/M)[P_++(M-1)P_-]

gives v_p(R_f+1/M)>=A*2^d-O_P(1), since the degree and valuations of the remaining factors are fixed. The normalized total is 1+sum_(0!=f∈V_j) R_f=sum_(0!=f∈V_j)(R_f+1/M); ultrametric inequality proves the asserted lower valuation. The zero fiber is a positive integral power of p (all gate coordinates zero there). The order-p root-zero property holds for the short-height charts by Section 2 and for the pure selectors by their construction. Thus in the final group the elementary rank is at most rho_j*s*d+O_P(1), since each physical long shear costs rho_j and the outer synthesis and root restriction are fixed. Pad by C_p factors to every sufficiently large rank exactly, which adds a per factor to valuation. This proves Statement 2. If multiple j satisfy the criterion, use the best rate.

For s=1 and A=b_j already legal, no outer sign correction is needed: the single chart directly restricted by C_(p^j) has exact count

    p^(Bd+h_j-b_j+b_j*2^d).

For j=1 the restriction is vacuous (rooted product with C_p identity), so its exact rank is (p-1)d+1. For j>=2 the restriction adds at most one to pd. The full rank formula in Section 2 pertains to the unrestricted elementary-root chart.

## 4. A general commutator criterion and sharp higher-exponent families

For any finite p-group P, let Phi(P)=P^p[P,P], V=P/Phi(P) and W=P'/([P',P](P')^p). These are elementary abelian. The commutator induces a surjective alternating bilinear map beta: V wedge V→W: modulo [P',P] and pth powers of P', commutators are central and killed by p, so pth powers and P' in either argument vanish. For a maximal subgroup K with H=K/Phi(P) a hyperplane of V, the image of K' in W is exactly beta(wedge^2 H). We claim

    K'=P' for all maximal K
       iff every nonzero lambda∈W* gives an alternating form lambda beta of rank >=4.

First K' is normal in P (K is normal and K' characteristic). If its image in W is full, put A=P'/K'. If A were nontrivial, its nonzero Frattini quotient A/Phi(A) would be a nonzero F_p-module for the finite p-group P/K'. Such a module has nonzero coinvariants: the augmentation ideal of the group algebra of a finite p-group over F_p is nilpotent (e.g. induction by a central order-p subgroup and its nilpotent augmentation generator), so a module equal to its augmentation image is zero. But fullness says A=[A,P/K']A^p, making those coinvariants zero, contradiction. Thus K'=P'. The converse is immediate. Therefore K'≠P' for some K iff some nonzero lambda kills beta(wedge^2 H). A nonzero alternating form of rank 2m has maximum totally isotropic dimension dim V-m: modulo its radical this is the symplectic dimension bound with a Lagrangian attaining it. It vanishes on a hyperplane iff m<=1, and m>=1 because beta is onto and lambda≠0. This proves the equivalence, including the vacuous abelian case W=0.

Now if P_ab has exponent p and all K'=P', then every outside pth power belongs to P'=K', since P_ab is elementary. Therefore the cutoff holds at j=1 on ALL nonzero characters. Every k_f=log_p|K/P'|=h-1 is the same. Statement 2 gives lower logarithmic rate 1/(p-1). A23's upper theorem gives upper bound O_(P,p)(r^2 log(r+1) 2^(r/(p-1))) over arbitrary finite p-group targets, hence the upper logarithmic rate 1/(p-1). Both maxima exist by this bound and agree in logarithmic rate. No assumption on exp P is needed. More generally if P_ab has exponent p^j (j=e_ab) and all K'=P', the cutoff holds at j on V_j, still with uniform k_f, yielding lower rate 1/p when j>=2, even if exp P exceeds p^j and b_e=0.

For class-two P with elementary abelianization and K'=P' for all maximal K, exp P divides p^2: commutators are central and [x,y]^p=[x^p,y]=1, so P' is elementary and x^p∈P'. Let a=h. In the nonabelian case a>=4 by the alternating form criterion. In the abelian case e=1. At j=1, B=(p-1)a, k=a-1, b_1=a, so lengths

    n_i=(p-2)a+1+a*2^i

satisfy n_i>=e(p-1) (already n_0=(p-1)a+1). The unrestricted chart has exact count

    |Hom(P,H_d)|=p^((p-1)a*d+a*2^d),
    rho_p(H_d)=(p-1)d+1.                                       (3)

This includes all extraspecial p-groups of order p^(2m+1), m>=2: W=P' is order p and the commutator form on V=P/P' is symplectic of rank 2m>=4. Both exponent types are included, notably the exponent-4 binary groups and the exponent-p^2 odd-prime extraspecial groups, for which b_e=0. The result is not merely the elementary abelian source theorem: these sources are nonabelian and can have strictly larger exponent than their abelianization.

There are many more class-two examples. On V=F_(p^m)^2 and W=F_(p^m), m>=2, use beta((x,y),(x',y'))=xy'-x'y. Every nonzero lambda∈W* gives a nondegenerate alternating F_p-form, since for nonzero (x,y) the second argument can produce every W-value. For odd p choose a nonzero linear map q:V→W as p-power map; on V x W use the group law with central cocycle B(v,v')+sum_i floor((v_i+v'_i)/p) q(e_i), where coordinates use integers 0,...,p-1 and B is an F_p-bilinear form with B-B^T=beta. The coordinate carry is a cocycle (ordinary integer addition), and B is a cocycle by bilinearity. The commutator is beta, pth power is q(v) (bilinear contribution killed by p(p-1)/2 for odd p), so P'=W, abel V, exponent p^2 and the criterion holds. For p=2 take B with B+B^T=beta; square gives its quadratic refinement, not identically zero because beta≠0, so exponent 4. Formula (3) applies. Direct products of groups satisfying K'=P' for every maximal K also satisfy it: if f is supported on just one factor use that factor's maximal subgroup; if supported on at least two, each factor projects surjectively from K and pairs of lifts can have other coordinates in a fixed cyclic subgroup of a different supported factor, giving each single-factor commutator in K'. Thus the property is stable under finite direct products.

## 5. Formal and literal computational evidence

[TransferCutoff3.lean](../sims/TransferCutoff3.lean), blob 751fe519cbea89add3763ad317df1081b965ab7c, compiled locally with supplied Lean 4.36.0-rc2 b35cb10c and warningAsError. Nine named checks passed, only standard propext, Quot.sound, Classical.choice. They check the cyclic divisibility cutoff, logical dual-separation implication, transfer scalar equivalence, shear coordinate identity, exact scalar fiber count, larger-base divisibility and rank/length inequalities. The coinduced finite-group argument, duality and structural commutator criterion are analytic, not end-to-end Lean-formalized.

[check_transfer_cutoff3.py](../sims/check_transfer_cutoff3.py), blob 3b27779ca69c79b3dfb8fa257e3905b5cc0788f2, independently enumerates literal generator images in W_(1,n), using actual multiplication tables, power and commutator relations of both extraspecial binary groups of order 32 and an extraspecial exponent-9 group. All 1536 binary fibers (n=2,3,4, both types) and 405 ternary fibers (n=4, five acting profiles) passed, including every short residue in those cases. D8 negative control exhibits 16 mixed active maps at each acting character (1,0) and (1,1), confirming the short-height criterion is substantive and not automatic when b_e=0. These finite checks are corroboration only; the general proof is Sections 1–4.

Dependencies: A53 [general source chart](general-p-group-chart-agent53.md) (dad994b73b07a3a400781c5a417d53b3c484223d); A39 universal selectors; A3 [shared physical synthesis](shared-profile-selector-agent3.md) (dfb0ce371aa2b60c108d842f2d18115cb853b8f3); A23 [powerful-window upper](powerful-window-sharp-upper-agent23.md). New theorem gives sharp rate for a large higher-exponent nonabelian class and much better rate whenever the transfer cutoff is satisfied at some liftable height. Formula (1) is exact even when it fails. Sharp rate for general nonuniform profiles, odd-prime higher-exponent cyclic sources, and arbitrary b_e=0 sources not meeting the criterion remains open. No external-priority verdict or original Wang solution increment.
