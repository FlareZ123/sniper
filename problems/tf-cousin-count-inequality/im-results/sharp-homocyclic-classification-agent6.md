# Complete homocyclic-kernel extremizer classification

Agent 6, 30 November 2026. **Candidate analytic classification theorem.** This builds on the accepted unrestricted bound and the candidate [equality quotient rigidity](unrestricted-sharp-review-and-rigidity-agent6.md). No assertion of external priority or independent acceptance of this new theorem. The displacement subgroup is denoted K; pairs (P,x) are identified only by group isomorphisms intertwining the involutory automorphisms.

## Theorem

Suppose P is a finite 2-group, x an exterior involution in G=P semidirect <x>, F=|C_P(x)|, N the number of P-conjugacy classes of exterior involutions, and K=<[p,x]:p in P> is homocyclic of type (C_(2^e))^d with e>=2 and d>=1. Then N=1+F^2/4 holds if and only if (P,x) is one of the following fiber-product pairs.

Let Q=F2^d and let ell:Q->F2 be a nonzero linear functional. Write u_i(q)=q_i. For each coordinate i:
* If u_i=ell, take a cyclic factor P_i=<p_i> of order 2^(e+1), K_i=<p_i^2>, quotient u_i, and automorphism inversion.
* Otherwise take the dihedral factor P_i=<t_i,s_i : t_i^2=s_i^2=1, (t_i s_i)^(2^(e+1))=1>, K_i=<(t_i s_i)^2>, and automorphism conjugation by t_i. Identify its quotient P_i/K_i with F2^2, t_i mapping to (1,0), s_i to (0,1). The prescribed quotient of q is (ell(q),u_i(q)).

The fiber product consists of tuples (q,g_1,...,g_d) with each g_i in the prescribed quotient coset; x acts coordinatewise and fixes q. It has K=product K_i, F=2^d, and N=1+2^(2d-2). Two choices of ell are isomorphic as pairs precisely when the numbers of nonzero coordinates of ell coincide. Thus there are exactly d isomorphism types for fixed e,d. For e=1 the earlier elementary-kernel rigidity gives one type, not d.

The proof is all-rank and all-exponent; [finite corroboration](sharp-homocyclic-check-agent6.py) is not a dependency.

## 1. Equality gives sign projections and an ideal condition

By the preceding equality rigidity, Q=P/K is elementary abelian, c:Q->A=K/2K (the crossed displacement modulo 2) is a linear isomorphism, Q acts trivially on A, F=h=|A|=2^d, and the square map of P/2K is S(q)=ell(q)q after identifying A and Q by c. Here ell is a nonzero linear functional. Let W=ker ell. For every q outside W all h/2 possible classes occur, and the only other eligible fiber is q=0 (one class). We use right conjugation J_q on K, and additive notation in K.

For q outside W choose an exterior involution y above q. Its K-conjugacy classes in yK are a torsor for V_q=ker(1-J_q)/(1+J_q)K. Both images (1+J_q)K and (1-J_q)K lie in 2K and their sum is 2K. Counting kernels shows
    |V_q| = h / |(1+J_q)K intersect (1-J_q)K|.
Every P-orbit of these classes has at least two elements, since its projection to A is translated by q when conjugated by a lift of q. Equality thus requires |V_q|=h and every orbit has exactly two classes. On the A projection the translation by r is ell(r)q (the polar of S is B(q,r)=ell(q)r+ell(r)q). Therefore r in W acts trivially on each such class: a nontrivial motion inside the same A projection, together with the translation by q, would give at least four classes in the orbit. In particular J_r acts as identity on the linear space V_q.

Because K is homocyclic, J_q is identity on K[2] (it is identity modulo 2). The maps E_q^plus/minus:2K->2K, defined by E_q^plus/minus(2k)=(1+/-J_q)k, are well-defined. Their sum is identity and their images are complementary by |V_q|=h, so they are complementary idempotent projections. Choose a basis of the free Z/(2^(e-1))-module 2K adapted to the two summands; such bases exist for complementary direct summands, by lifting bases modulo 2 and comparing sizes. Lifting its generators from 2K to K gives a basis of K. Generators of the plus summand are fixed by J_q and generators of the minus summand are inverted. Thus each eligible J_q individually has an exact sign decomposition K=K_+ direct sum K_-.

For every r, J_r commutes with J_q, so its blocks between K_+ and K_- have image killed by 2. In this basis V_q=(K_+/2K_+) direct sum K_-[2]. The trivial action of W on V_q forces the plus-to-minus block of J_r to vanish for r in W (a negative-coordinate torsion component cannot be removed by (1+J_q)K=2K_+). The same holds for all r since Q=W union (q+W). In every reduction K/2^k K, 2<=k<=e, the individual sign decomposition persists, and W still acts trivially on the corresponding V_q: the plus-to-minus block is zero, the diagonal actions are identity modulo 2, and the minus-to-plus block kills negative torsion. This last assertion follows directly from its image being killed by 2 and k>=2; when k<e it already vanishes in the reduction.

## 2. The intrinsic Boolean algebra modulo 4

On A identify 2K/4K with A by doubling, possible canonically because e>=2 and all factors have the same order. Write J_q=I+2A_q modulo 4, with A_q a binary endomorphism. The map q->A_q is linear because J is an action of elementary Q.

Write d(p)=[p,x] in K. The crossed identity d(pr)=J_r d(p)+d(r), together with d(k)=-2k, gives
    2p^2=-(1+J_q)d(p),
    2[p,r]=(J_q-1)d(p_r)-(J_r-1)d(p)
where p represents q and p_r represents r (in the second formula [p,r] denotes [p,p_r]). Reduction modulo 4, then division by 2, and the known square map/polar yield
    A_q q=(1+ell(q))q,
    A_q r+A_r q=ell(q)r+ell(r)q.
(The displayed commutator identity has the stated sign by comparing d(p p_r) and d(p_r p [p,p_r]); signs disappear after division modulo 2.)

Define q*r=L_q r=A_q r+ell(q)r. This is a bilinear commutative product on A, with q*q=q. For q outside W, L_q=I+A_q is idempotent by the sign decomposition, and im L_q=ker A_q is an ideal: all L_r preserve it by the plus-to-minus vanishing from Section 1.

We prove that these conditions force associativity. Choose a outside W, split A=I_a direct sum J_a with I_a=im L_a, J_a=ker L_a, and write
    L_a=diag(I,0),  L_w=[[P_w,R_w],[0,S_w]] (w in W).
The lower-left zero follows from the ideal condition. Expanding L_(a+w)^2=L_(a+w) gives L_w^2+L_w=[L_a,L_w] (in characteristic 2 the commutator is a sum). Comparing this for w,v,w+v shows [L_w,L_v]=0 for every w,v in W. Also S_w is idempotent.

For w,v in W, the ideal im L_(a+v) is preserved by L_w; writing E=L_(a+v), this says E L_w E=L_w E, hence [L_w,E]E=0. As [L_w,E]=[L_w,L_a] has only the upper-right block R_w, we get R_w S_v=0 for all w,v. Every j in J_a lies in the image of some S_v: if j in W then L_j j=j gives S_j j=j; otherwise j=a+v and L_a j=0, so L_v j=j and S_v j=j. Thus R_w=0 for all w. All L_w now commute with L_a and with each other, hence all multiplication operators commute. By commutativity of the product,
    (q*r)*s=L_s L_q r=L_q L_s r=q*(r*s).
So A is an associative commutative binary algebra with every element idempotent. The commuting idempotent operators L_q can be simultaneously diagonalized over F2 (split their 0- and 1-eigenspaces recursively). Their representation is faithful, since L_q q=q. Its image has dimension d in the d-dimensional algebra of diagonal matrices, hence is the full diagonal algebra. This is the Boolean ring F2^d with coordinatewise product. Its primitive idempotents form an intrinsic unordered basis. In that basis,
    A_q=diag(u_i(q)+ell(q)).
Consequently modulo 4 the action on coordinate i is multiplication by (-1)^(u_i(q)+ell(q)).

## 3. Simultaneous diagonalization at every exponent

Lift the Boolean basis to a basis of K. Suppose its action is sign diagonal modulo 2^(k-1), for k>=3. In K/2^k K write
    J_q=D_q+2^(k-1)T_q,   D_q=diag((-1)^(u_i(q)+ell(q))).
Here T_q is binary and linear in q: D is a representation and reduces to identity modulo 2. Put alpha_i=u_i+ell and beta_ij=u_i+u_j.

For q outside W, the complementary projection (1-J_q)/2 on 2(K/2^k K) is idempotent. Its matrix modulo 2^(k-1) is diag(alpha_i(q))-2^(k-2)T_q. The square of the perturbation vanishes modulo 2^(k-1) even for k=3. Idempotency gives T_ij(q)=0 whenever alpha_i(q)=alpha_j(q). In particular all T_ii vanish on the spanning affine hyperplane outside W, hence everywhere. For i!=j and beta_ij != ell, the set {ell=1,beta_ij=0} spans ker beta_ij. Thus the linear functional T_ij is a multiple of beta_ij.

If beta_ij=ell, choose q with ell(q)=1,u_j(q)=1,u_i(q)=0, so coordinate j has positive sign and i negative. The idempotency condition just proved says every nonzero T entry for this q joins opposite signs. Conjugate the entire action in this reduction by C=I+2^(k-2)B, taking B's opposite-sign entries equal to T_q to diagonalize J_q exactly. Indeed the commutator D_r C-C D_r is divisible by 2^(k-1), and multiplication by C^-1 does not change it at that precision, so the resulting perturbation at entry i,j is
    T'_ij(r)=T_ij(r)+beta_ij(r)B_ij.
For r in W and beta_ij=ell this entry is unchanged. By the reduced V_q trivial-action property in Section 1, the plus-to-minus entry of J'_r is zero, forcing T_ij(r)=0 for r in W. Hence this functional also is a multiple of beta_ij.

We have proved T_ij(q)=b_ij beta_ij(q) for every off-diagonal entry, and zero diagonals. A single basis change I+2^(k-2)(b_ij) therefore removes every perturbation at once, lifting to an automorphism of the original K (its reduction modulo 2 is identity). Induction gives an exact diagonal action in K at exponent e. The argument does not assume diagonalizability of arbitrary commuting involutions over Z/(2^e); equality and the W-action condition are essential.

## 4. Standard pairs and their class counts

In the fiber product of the theorem, let k_i be the square of the rotation p_i (in the dihedral case p_i=t_i s_i). Every coordinate's displacement of the prescribed representative g_i(q) is -u_i(q) k_i, using representatives 1,t_i,s_i,p_i for the four dihedral cosets and 1,p_i in the cyclic case. Indeed t_i acts by inversion on p_i, fixes t_i, and sends s_i to s_i p_i^-2. The sign action on K_i is (-1)^(ell(q)+u_i(q)), including the dependent cyclic case where it is always positive. The basis displacements generate K, since their mod-2 images are the coordinate basis. The only fixed quotient coset is zero, where x acts by inversion, so F=2^d. The actual square of the prescribed representative p_*(q) in K is exactly ell(q) sum_i u_i(q) k_i.

For q outside W, p_*(q) is inverted by x coordinatewise (t_i is an involution and fixed, p_i inverted), giving an exterior involution y_*=x p_*(q). For r in W, the prescribed coordinate representatives are either 1 or s_i. They commute with y_* in the exterior extension: in the dihedral factor x t_i is central because x acts as conjugation by t_i, and y_* is either x t_i or (x t_i)s_i. Thus W fixes each K-conjugacy class of that fiber (its sign actions are identity on V_q). All eligible sign decompositions have |V_q|=2^d. A lift of q translates their A projection by q, so every orbit of Q has two elements and the fiber has 2^(d-1) classes. The base fiber has one class since c is onto, and every nonzero r in W is noneligible by the necessary quotient square condition S(r)=c(r). This proves sharpness.

## 5. All remaining central extension corrections are removable

Now consider an arbitrary equality pair in the sign-diagonal basis from Sections 2-3. Identify K and Q with those of the corresponding standard pair. Choose a section p(q) with p(0)=1 and displacement exactly -sum_i u_i(q) k_i for all q. This is possible independently in each coset by multiplying on the right by a K element: d(p k)=d(p)-2k, and the desired equality is already true modulo 2. The standard representatives of Section 4 have these same displacements.

Write the two factor sets by p(q)p(r)=p(q+r)b(q,r) and the corresponding formula for the standard section. The crossed identity implies that their difference tau(q,r) lies in K[2] (twice the difference is zero). The same action J is used in both groups, and K[2] is central, so associativity implies tau is an ordinary normalized central 2-cocycle on Q. Its square correction delta(q)=tau(q,q) is a K[2]-valued quadratic map whose alternating bilinear polar B_delta(q,r)=tau(q,r)+tau(r,q) is the commutator correction. This follows also by constructing the central extension of Q by K[2] using tau.

Identify each torsion coordinate with F2. For q outside W, the exterior square of y=x p(q) is precisely delta(q), since the standard square is zero and displacements/actions agree. The exterior square of y k changes by (1-J_q)k. On coordinate i, q_i=1 means positive sign, so actual eligibility forces delta_i(q)=0 there. If q_i=0 the sign is negative; choose a correction k with 2k_i=delta_i(q) on those coordinates to make y k an involution (possible since e>=2).

For r in W, conjugation by p(r) must fix the K-class of y k. The commutator [y,p(r)] equals -J_q d(p(r))+[p(q),p(r)]; in the standard pair it is zero by Section 4. Thus in the actual pair it is B_delta(q,r). The repair k adds (J_r-1)k. On any negative-sign coordinate of q, the norm (1+J_q)K is zero, so the correction must vanish exactly there, yielding
    delta_i(q)=0                   if ell(q)=u_i(q)=1,
    B_delta_i(q,r)=u_i(r)delta_i(q) if ell(q)=1,u_i(q)=0, r in W.
Positive-sign coordinates impose no further condition because the torsion corrections and action differences lie in 2K_i. These conditions are necessary; the proof below shows they already remove all twists.

Fix i and abbreviate u=u_i. We claim every scalar quadratic delta with delta(0)=0 satisfying those conditions is
    delta(q)=(1+u(q))lambda(q)
for a linear functional lambda. If u=ell, write coordinates (u,w); vanishing on u=1 says the quadratic part on W equals an affine linear function, and delta(0)=0 makes that function linear. Thus delta=(1+u)lambda(w). If u and ell are independent, choose a,w0 with (ell,u)=(1,0),(0,1) and Z=ker ell intersect ker u. For q=a+z and r in Z the second condition gives B_delta(a+z,r)=0; taking z=0 and varying z gives B_delta(a,Z)=B_delta(Z,Z)=0. Hence delta(a+z)=delta(a)+delta(z) with delta|Z linear. With r=w0 the condition gives B_delta(a,w0)=delta(a), B_delta(z,w0)=delta(z). Finally delta(a+z+w0)=0 by the first condition, so delta(w0)=0. This proves the claimed formula in coordinates (ell,u,z), with lambda=ell delta(a)+delta(z). The converse follows by expanding the polar.

For every coordinate choose such lambda_i. Write top torsion as 2^(e-1) times a binary vector. For each basis j choose a_j in K with 2a_j=2^(e-1)sum_i lambda_i(e_j)k_i (here the displayed coefficient means the integer multiple of k_i; thus a_j can use coefficients 2^(e-2)). Replace the basis k_j by k'_j=k_j+2a_j and the section by
    p'(q)=p(q)+a(q) on the right, a(q)=sum_j u_j(q)a_j.
This is a basis because its reduction modulo 2 is unchanged, and the diagonal action is unchanged because every 2a_j is fixed by all J and has order <=2. The new displacement is -sum_j u_j(q)k'_j.

In the old coordinates the actual square of p'(q) is changed by (1+J_q)a(q); the standard target square in the new basis is changed by ell(q)2a(q). Therefore the new coordinate square correction equals
    delta_i(q)+(1+u_i(q)+ell(q))lambda_i(q)+ell(q)lambda_i(q)
       =delta_i(q)+(1+u_i(q))lambda_i(q)=0.
Every square now agrees exactly with its standard counterpart, not only modulo 2. The new central cocycle difference still takes values in K[2], by the common displacement identities. Its associated central extension is elementary abelian because its square map is zero. It splits by choosing a binary linear complement to its kernel. Thus the difference is a coboundary; modifying the section by torsion values makes the factor sets identical, without changing displacements. The resulting identification of normal forms is a group isomorphism commuting with x. This proves completeness of the classification.

## 6. Isomorphism types

The intrinsic A=K/2K, c, ell, and A_q defined by the canonical doubling identification determine the Boolean product in Section 2. Hence any isomorphism of pairs preserves the product and carries ell to ell'. A Boolean ring automorphism permutes its primitive idempotents, so the number of coordinates with ell(e_i)=1 is invariant. Conversely permutations of the coordinates with the same support size give explicit fiber-product isomorphisms. All d nonzero support sizes occur. For d=1 this is the cyclic inversion pair C_(2^(e+1)); the elementary exponent e=1 case has one type by the earlier quotient theorem.

## 7. Exact finite corroboration and scope

The companion checker independently enumerates all commutative bilinear products with idempotent elements in ranks 1-3: 1, 4, 512 candidates; precisely 1, 3, 28 Boolean products per nonzero ell pass the projection-and-ideal conditions. It exhausts the scalar quadratic correction conditions through rank 4 (2, 72, 3136, 230400 checks of a quadratic and a pair ell,u), confirming exactly 2^(d-1) distinct acceptable maps for each pair. The explicit fiber-product groups were checked by twisted-conjugacy BFS for 26 rank/exponent/support configurations (393400 group elements). All 388 central twists of the rank <=2 exponent 2 or 3 models (61488 group elements) were checked as well; exactly 26 are extremal, all exactly as the scalar conditions predict. These tests are independent corroboration, not an enumeration cutoff.

The theorem currently assumes homocyclic K. For mixed cyclic orders the intrinsic doubling map on K/2K is not an isomorphism to 2K/4K, and the lifting/classification needs additional arguments. The previous arbitrary-exponent existence theorem remains valid for all abelian K. The unrestricted bound is a companion to the already-disproved linked Bychawski questions; no extra original-problem count. Independent review of this new classification is requested. No Lean certificate or external novelty claim.
