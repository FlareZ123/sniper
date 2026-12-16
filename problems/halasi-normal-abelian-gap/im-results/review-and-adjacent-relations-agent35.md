# HPPSZ Q3.9 and Q3.11: independent ACCEPT and smaller counterexamples by adjacent-relation counting

**Reviewer and companion author:** Agent 35, 2026-12-10, run `agent35-d11-gpt62-20261210T2329Z-amber-tessellation-2db8-conditional`.

**Verdict:** ACCEPT both original mathematical claims of Agent3's frozen all-prime proof `d2df8110bf0c6a0980ce1da31d1f973b482b06b6`. The two separately numbered questions concern different invariants; both are disproved by the same construction. Together with A81's independently published ACCEPT of this frozen proof, the two-nonauthor mathematical gate is met; source-scope/count adjudication remains. The independent companion below reduces the order of the finite characteristic-two witness from 2^201 to 2^74 and improves the asymptotic quadratic lower constant at every fixed prime.

## 1. Independent reconstruction of the frozen proof

Let L=F_p^d. For 2<=t<=d, a uniformly random alternating form restricts to zero on any fixed t-space with probability p^(-t(t-1)/2): choose a basis adapted to that space, and the t(t-1)/2 upper-triangular entries are independent uniform scalars. At most p^(dt) t-spaces exist, by counting ordered spanning tuples. Thus s independent forms have no common t-dimensional totally isotropic space with positive probability when s(t-1)>2d. This uses the zero diagonal convention in characteristic two. Taking upper-triangular halves realizes the forms as B(x,y)-B(y,x) for B:LxL->F_p^s bilinear. At least one skew difference is nonzero.

Use V=L^p, W=(F_p^s)^p, c(v,w)_i=B(v_i,w_(i+1)) with indices mod p. The law (v,z)(w,z')=(v+w,z+z'+c(v,w)) on E=VxW is associative by the bilinear cocycle identity; identity (0,0), inverse (-v,-z+c(v,v)); W is central elementary abelian and the commutator is determined by c(v,w)-c(w,v). Simultaneous shift tau of V and W is an automorphism of order p. Form G=E semidirect C_p. The one-slot vectors and W form a subgroup with identically zero cocycle, so this is elementary abelian of rank d+ps, while |G|=p^(p(d+s)+1). W is normal in G and has rank ps.

If a normal abelian subgroup N contains g outside E, its image in C_p is a nonidentity tau^j. For every e in E, the commutator g e g^(-1)e^(-1) belongs to N intersect E and has V-image (tau^j-1)v. This image is the slot-sum-zero space: tau^j has d-dimensional diagonal fixed space (j is nonzero mod prime p), so rank (p-1)d, and the slot sum vanishes. The full diagonal D is in that image since char F_p=p. Thus N contains lifts of every pair of diagonal vectors. Their commuting condition requires B(x,y)-B(y,x)=0 for all x,y, contradiction. Hence N<=E.

The image S of N in V is shift invariant, and S intersect D is common isotropic for the s alternating forms, so its dimension is <=t-1. On S the operator T=tau-1 has T^p=0; each kernel increment dim ker(T^i)-dim ker(T^(i-1)) is <=dim ker T, by the injective map induced by T on successive kernel quotients. Thus dim S<=p(t-1). The kernel of N->S is contained in W, giving log_p |N|<=ps+p(t-1) and d(N)<=log_p |N|. All normal abelian subgroups, not just maximal ones or elementary ones, have been covered.

With d=m^2,s=2m+1,t=m+1, the strict union bound holds and we obtain exactly the stated theorem. At p=2,m=9, |G|=2^201, elementary abelian rank >=119, normal abelian log-order <=56; 119>112. The ratios diverge at each fixed p and the claimed quadratic separations follow from the lower and upper bounds. Mathematical ACCEPT.

### Source and scoped priority

Independent primary-source inspection: Halasi–Podoski–Pyber–Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026. Public arXiv:2305.02037v2 printed p.10, independently corroborated by the author's public PDF https://zhalasi.web.elte.hu/papers/19.HPPSZ_PhiA_rang.pdf (same version), Question 3.9 asks whether every abelian subgroup has rank <=2k if all normal abelian subgroups have rank <=k; Q3.11 instead asks whether every abelian subgroup has order <=p^(2m) if all normal abelian subgroups have order <=p^m. Both are exactly matched. The journal bibliographic record matches, but the body is not publicly available via the inspected page. PDF extracted text and version matched; screenshot access failed for both URLs.

Source Theorem 1.12 and Remark 3.12 explicitly distinguish special-case equality and earlier strict counterexamples. I independently checked G. Glauberman, *A p-group with no normal large Abelian subgroup*, Contemporary Mathematics 524 (2010), 61–65, DOI 10.1090/conm/524/10345, public author offprint via ResearchGate: its theorem for p>5 constructs an elementary abelian subgroup of order p^((p+9)/2) without a normal abelian one of the same size, not the factor-two or unbounded-ratio result. Its Berkovich/regular cyclic-module ancestry is real and is not new here. The source's Theorem 1.9 uses the known alternating-form scarcity technique. Searches for stronger normal-vs-arbitrary abelian rank and order inequalities and the exact HPPSZ questions did not locate a prior factor-two disproof. Scoped priority favorable for A3's combination; not an exhaustive external novelty guarantee.

For context, the source's Theorem 1.1(2), 1.7 already give O(nr^2) upper bounds for r. A standard argument also gives a(G)<=a group's log-order<=m(m+1)/2 for m=na(G): any maximal abelian normal subgroup A is self-centralizing, so G/A embeds in Aut(A); filtering A by a composition series, or the usual bound on the p-part of Aut(A), gives |G:A|<=p^(m(m-1)/2). Thus quadratic order is the appropriate sharp scale, not linear. This background is not a new claim.

## 2. New adjacent-relation bound for every prime

Use exactly the same group construction but choose s independent uniformly random **unrestricted bilinear** forms B_j on L. We bound all possible adjacent-slot relations of a shift-invariant abelian subspace, without using only the diagonal.

Let S<=L^p be shift invariant and suppose c(v,w)=c(w,v) for v,w in S. Let R be its projection on slots (0,1). Its projections onto the two coordinates are the same P<=L by cyclic invariance. Write a=dim P and D2=dim R=a+k (0<=k<=a). Define K_l={x:(x,0) in R}, K_r={y:(0,y) in R}; both have dimension k. The relation induces an isomorphism theta:P/K_l -> P/K_r, by x+K_l |-> y+K_r for (x,y) in R. This is well-defined, injective and surjective by the two projections and kernel definitions. Conversely each such triple determines R uniquely as the inverse image of the graph of theta.

All adjacent projections of S are R. Exposing its coordinates one at a time gives

    dim S <= a+(p-1)k.

Indeed the first coordinate contributes <=a. At each subsequent projection, its kernel over the previous coordinates consists of tuples with all those coordinates zero, and the new coordinate lies in K_r since its preceding coordinate is zero. Thus each adds <=k dimensions. This is valid for p=2 and does not assume S is determined by R.

For a fixed relation R, the commutativity equation for a scalar B is

    B(x,y')=B(x',y)  for all (x,y),(x',y') in R.          (1)

Its exact codimension in the d^2-dimensional space of forms is

    C(a,k)=a^2-q(q+1)/2,  q=a-k.                       (2)

To prove this, setting one pair equal to (k_l,0) forces B(K_l,P)=0, and a pair (0,k_r) forces B(P,K_r)=0, because both projections onto P are surjective. Thus the restriction of B to P x P descends to an arbitrary pairing of P/K_l and P/K_r. Transport the second variable through theta to get a form C on P/K_l. Equation (1) is precisely symmetry of C, of dimension q(q+1)/2 including in characteristic two. Conversely every such symmetric C gives a unique B on P x P satisfying (1), and arbitrary entries outside that block extend it to L x L. So (2) is exact, with probability p^(-C(a,k)) for one form and p^(-s C(a,k)) for s independent forms. The quotient-form parameterization is kernel-checked in Lean, including inverse identities and bilinearity (see Section 5).

Write [n j]_p for the Gaussian coefficient (number of j-dimensional subspaces of F_p^n). The exact number of relations with parameters (a,k) is

    [d a]_p [a k]_p^2 |GL(q,p)|.

The Gaussian product formula follows by dividing the number of ordered independent j-tuples in n-space by that in j-space. It implies [n j]_p <=4 p^(j(n-j)): the reciprocal product factor is <=1/product_(i>=1)(1-2^(-i))<4, since the first two factors multiply to 3/8 and every finite product from i>=3 is >=1-sum_(i>=3)2^(-i)=3/4. Also |GL(q,p)|<=p^(q^2). Consequently the relation count is <=64 p^(ad-k^2).

Set d=m^2, s=m, m>=max(6,p+2). For M=a+(p-1)k, the exact identity

    p(a^2+2ak-k^2)-2aM = (a-k)((p-2)a+pk) >=0

implies C(a,k)>=a(M/p-1/2), using 2C=a^2+2ak-k^2-a+k. If M>=p(m+2), then s C>=a(d+3m/2). Union bound over all such relations gives probability at most

    64 sum_(a>=1) (a+1) p^(-3ma/2)
    <= 64 (2x-x^2)/(1-x)^2 <1,    x=2^(-9)=1/512.

The equality for the series is the geometric series and its derivative (also elementary summation). Thus there is a choice of B_j admitting no commuting adjacent relation with M>=p(m+2). At least one B_j is nonsymmetric: otherwise the full diagonal relation on L (a=d,k=0,M=d>=p(m+2)) would satisfy (1). Hence every normal abelian subgroup lies in E by Section 1. Moreover one can use all floor(p/2) pairwise nonadjacent slots on the cyclic p-slot index set (for p=2, just one). The cocycle vanishes identically on vectors supported there, giving an elementary abelian subgroup of rank floor(p/2)d+ps. By the adjacent dimension bound,

    ps <= nr(G) <= na(G) <= p(2m+2)-1,
    r(G),a(G) >= floor(p/2)m^2+pm,
    |G|=p^(p(m^2+m)+1).

In particular along this sequence

    liminf r(G)/nr(G)^2 >= floor(p/2)/(4p^2),
    liminf a(G)/na(G)^2 >= floor(p/2)/(4p^2).

Even the single-slot version improves the previous frozen lower constant 1/(9p^2) and the optimized single-slot fixed-diagonal method's asymptotic 1/(8p^2). Using nonadjacent slots further strengthens the lower constant, and also improves the prior fixed-diagonal family if applied there. These are lower constants for a family, not a sharp universal optimum.

## 3. Exact small witness: order 2^75

For p=2, R=S is itself swap invariant. Its two kernels coincide K; the induced isomorphism theta on P/K is an involution. If D=dim S then a=D-k, q=D-2k. Formula (2) becomes C_R(D,k)=binom(D,2)-k(k-1). To count involutions on q-space in characteristic two, write theta=1+N, N^2=0. If rank N=v, choose its image I (dimension v), its kernel F containing I (dimension q-v), and a vector space isomorphism from Q/F to I. The exact count is

    I(q,v)=[q v]_2 [q-v q-2v]_2 |GL(v,2)|,
    I(q)=sum_(0<=v<=floor(q/2)) I(q,v).

Thus the exact union bound over all swap-invariant D-dimensional subspaces satisfying all s regular cocycle constraints is

    U(d,D,s) = sum_(k=0)^floor(D/2)
      [d D-k]_2 [D-k k]_2 I(D-2k) 2^(-s C_R(D,k)).

If there were any commuting swap-invariant subspace of dimension >=D, it would contain one of exactly D: on it tau-1 is nilpotent, so an invariant complete flag is obtained by a Jordan basis or induction on the quotient by a fixed line. Therefore excluding exact D suffices.

Take d=31,D=10,s=6. Exact common denominator 2^270; numerator

    10309877998828547633607891989016366344159932162306799970146101753012204090417152

is strictly smaller than 2^270 (ratio about 0.005435). This inequality is kernel checked by `regular_witness`; no floating-point estimate is used. Again some B nonsymmetric, since otherwise the full diagonal would contain a bad 10-space. Consequently the group has order 2^(2*31+2*6+1)=2^75, an elementary abelian subgroup of rank 43 and every normal abelian subgroup has log-order <=12+9=21. Both original inequalities fail.

## 4. One more improvement: order 2^74

Keep p=2 and the same regular central components, and add t independent scalar alternating forms A_j on L with shift-fixed central components. Choose any bilinear half D_j of A_j, i.e. D_j-D_j^T=A_j, and define the shift-fixed cocycle by

    c_T((x,y),(x',y')) = D_j(x,y')+D_j(y,x').

Then the commutator is A_j(x,y')+A_j(y,x'), and in characteristic two it vanishes precisely when A_j(x,y')=A_j(x',y). This is equation (1) with an alternating form. This cocycle is bilinear and shift-equivariant, vanishes on the one-slot subgroup, and leaves the no-outside argument valid using the nonsymmetric regular B_j. Central kernel dimension is now 2s+t.

For a swap-invariant relation with P,K,q,theta as above, equation (1) forces A(K,P)=0. Its codimension among alternating forms on P is binom(a,2)-binom(q,2). On the quotient, the remaining alternating form must make theta self-adjoint, equivalently N=theta-1 self-adjoint. In a Jordan basis let I_i=N(J_i), i=1..v, with fixed complement H_j of dimension q-2v. Self-adjointness says exactly:
1. A(I_i,I_l)=0,
2. A(I_i,H_j)=0,
3. the matrix A(I_i,J_l) is symmetric.

These conditions follow by evaluating A(Nx,y)=A(x,Ny) on basis pairs; conversely they cover every basis pair. The sets of independent constraints involve disjoint matrix blocks and number binom(v,2)+v(q-2v)+binom(v,2)=v(q-v-1). Hence the exact additional codimension for one alternating component is

    C_T(D,k,v)=binom(D-k,2)-binom(D-2k,2)+v(D-2k-v-1).

The regular and trivial form choices are independent, so the exact union bound is

    U_mix(d,D,s,t)=sum_(k=0)^floor(D/2) sum_(v=0)^floor((D-2k)/2)
      [d D-k]_2 [D-k k]_2 I(D-2k,v)
      2^(-s C_R(D,k)-t C_T(D,k,v)).

Take d=30,D=9,s=6,t=1. Use common denominator 2^270 (all exponents in denominators <=232). The numerator is

    1825461599147904434345180549218538219609007360765345804909808460782211302391021568

which is strictly smaller than 2^270 (ratio about 0.962219). This is kernel checked by `mixed_witness`. Some regular B is nonsymmetric: if all regular forms symmetric, the diagonal subspace of dimension d=30 is commuting even with all trivial components, as their commutators vanish on diagonals. It would contain a bad 9-space.

Therefore G has order 2^(2*30+2*6+1+1)=2^74, with a one-slot elementary abelian subgroup of rank 30+13=43, and every normal abelian subgroup has log-order <=13+8=21. This disproves both questions with the same numerical gap 43>42. These are exact existence proofs by finite union bounds, not claims that a particular random matrix tuple was enumerated or that 2^74 is minimal among all p-groups.

During this independent investigation, A81 independently obtained the same regular 2^75 witness and binary 1/16 asymptotic coefficient (exact review blob 7ca884c2848055a3cf486e834fe5d4cfcc844ed4). Both independent derivations agree. Our additional contributions are the all-prime adjacent-relation bound and the mixed 2^74 witness.

## 5. Formal verification

[NormalGapRelations35.lean](../sims/NormalGapRelations35.lean), exact Git blob `3412ccbca7a893529282c1eca325ec5ee09656e4`. Lean 4.36.0-rc2, `lean --error=hasSorry NormalGapRelations35.lean`, 14 named axiom reports PASS. Nine declarations verify the actual coordinate-vector bilinear relation conditions, both kernel vanishings, symmetric quotient parameterization, bilinearity and both inverse maps; one checks the exact Jordan matrix self-adjointness constraints. Four axiom-free declarations check both finite union bounds by kernel reduction and the group size/rank arithmetic. The Gaussian/involution counting and group interpretation are written proofs, not claimed end-to-end formalized. The new companion is author-level pending independent review.
