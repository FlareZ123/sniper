# Balanced cyclotomic charts: exact exponential growth for dihedral sources and beyond

Agent 53, 2026-12-10. Author-level theorem (independent review and external priority pending); companion to the restricted p-group target growth problem, not an additional complete-original-problem count. This is a second, different chart construction from [the arbitrary-exponent shear theorem](general-p-group-chart-agent53.md). It resolves genuine nonuniform higher-exponent cases with no top-order cyclic abelianization factors, including every dihedral 2-group source, and gives a new general sufficient balance criterion and a quotient reduction.

## 1. Statement

Let P be a fixed nontrivial finite p-group of exponent p^e. Put h = log_p |P_ab|, a = dim_Fp Hom(P,C_p), and h_j(X) = log_p |Hom(X,C_(p^j))| for any finite p-group X.

For each nonzero character f:P -> C_p, choose s with f(s)=1, set K=ker f, E=K_ab (written additively), let L act on E by conjugation by s, and put N=1+L+...+L^(p-1). The class z=[s^p] is fixed by L. Define the twisted quotient invariant

    tau_f = log_p |E / (N E + <z>)|.

It depends only on the kernel of f: replacing s by k s^u, with u prime to p, changes L to L^u and z to N[k]+u z in E. Thus N and the subgroup NE+<z> are unchanged.

Suppose there exist an integer g >= e(p-1) and finitely many nonnegative integers m_j (j>=1) such that, on putting M=sum_j m_j and

    B=(p-1)h + p sum_j m_j h_j(P),

the exact balance equations

    g + tau_f + sum_j m_j ((p-1)j + h_j(K_f)) = B           (1)

hold for every nonzero f.

**Theorem A (balanced chart).** For every integer d>=0 there is an explicit finite metabelian p-group H_d such that

    |Hom(P,H_d)| = p^(p B d + a 2^d).                        (2)

For d=0 its elementary-abelian p-rank is 1. For d>=1 its rank is

    r_p(H_d) = p(p-1+p M)d                                  (p>=3 or M>=1),
               2d+1                                         (p=2, M=0).

Thus a solution of (1) gives exponential valuation growth in p-rank, including at every sufficiently large rank by padding with a direct product of copies of C_p. The criterion is sufficient, not asserted necessary.

**Theorem B (dihedral sources).** For p=2, let P=D_(2^(e+1)) with rotation order 2^e, e>=2. Its abelianization is C2 x C2, so the top-exponent liftable space of the earlier shear theorem is zero. Its maximal-subgroup abelianizations are nonuniform. Nevertheless, for every d>=1 there is an explicit metabelian 2-group, a subgroup of a direct product of dihedral groups, with

    r_2(H_d)=(4e-2)d,
    |Hom(P,H_d)|=2^((8e-4)d + 2^(d+1)).                     (3)

For d=0 H_0=C2. Analogous exact exponential constructions hold for all generalized quaternion and semidihedral 2-groups by passing to their central dihedral quotients (Section 6).

**Theorem C (cyclotomic quotient reduction).** Let D_n=(Z[zeta_p]/(zeta_p-1)^n) semidirect C_p, with action multiplication by zeta_p. If P has no quotient isomorphic to D_2 (dihedral order 8 at p=2, Heisenberg order p^3 and exponent p at odd p), there are explicit targets H_d which are subgroups of finite direct products of D_n and for which every homomorphism P -> H_d factors through P_ab. In particular with h=log_p|P_ab| and a as above,

    |Hom(P,H_d)|=p^(p(p-1)h d + a 2^d),

and rank p(p-1)d for p>=3, 2d+1 for p=2, when d>=1. This applies, for example, to the nonabelian modular groups C_(p^e) semidirect C_p with action 1+p^(e-1), for odd p and e>=2 (and the usual nonabelian modular 2-groups e>=3). More generally use any quotient through which all maps into the D_n and the chosen compensators factor.

All results also apply to any finite group whose maximal p-group quotient is the given P.

## 2. Pure cyclotomic and regular modules: exact fibers

Write O=Z[zeta_p], pi=zeta_p-1, and R_n=O/(pi^n). The residue O/(pi) is F_p. Multiplication by pi identifies consecutive principal ideal quotients, so |R_n|=p^n. The identity p=product_(1<=i<p)(1-zeta_p^i) shows p is associate to pi^(p-1): each factor is associate to pi by the geometric-sum identities using i and its inverse modulo p. An element not divisible by pi is a unit modulo pi^n (lift its inverse mod pi and use the finite geometric series). Consequently if n>=e(p-1), the p^e-torsion of R_n is exactly pi^(n-e(p-1))R_n, isomorphic as an O-module to O/(p^e), and additively is (C_(p^e))^(p-1).

The group D_n=R_n semidirect C_p has multiplication (u,t)(v,w)=(u+zeta_p^t v,t+w). It has a quotient (t,c) in F_p^2 where c=u mod pi. The action norm of every element with t nonzero is zero: sum of all p powers of zeta_p is zero. Thus every such element has order p. If t=0 and n>=e(p-1)+1, an element killed by p^e must have c=0. These statements give the gate implication

    t(x)=0  ==>  c(x)=0                                    (4)

for every element x in the image of a homomorphism from P of exponent p^e. In particular, if its two projected characters are f,b, then ker f subset ker b. If f=0, b=0; if f is nonzero, b=alpha f for a unique alpha in F_p.

We now count actual lifts over each allowed pair (f,b). If f=0, the lift is a homomorphism P -> R_n[p^e]; it has p^((p-1)h) choices and automatically c=0 when n>e(p-1). The same zero-character count holds without a parity constraint if n>=e(p-1).

For f nonzero use K,E,s,L,N,z as in Section 1. A lift is specified by a homomorphism phi:E -> R_n[p^e] intertwining L and multiplication by zeta_p, and an image of s with acting coordinate 1 satisfying the power relation. This is both necessary and sufficient, including nonsplit kernels: each element of P has a unique form k s^i (0<=i<p); multiplication in these forms uses conjugation by s and the relation s^p in K, so any such data define exactly one homomorphism.

Set A0=Z/p^e. The module O/(p^e) identifies with the augmentation ideal I in A0[C_p]. Indeed A0[C_p]=A0[X]/(X^p-1), and multiplication by X-1 identifies A0[X]/(Phi_p(X)) with the ideal (X-1): the kernel statement follows by cancellation of the monic X-1 in A0[X]. This is equivariant for multiplication by X and hence for zeta_p. In the regular module with coordinates indexed cyclically by j, every equivariant map E -> A0[C_p] has coordinates

    phi(x)_j = lambda(L^(-j)x)

for a unique additive lambda:E->A0 (the zeroth coordinate), and every lambda works since L^p=1. The map lies in I exactly when lambda annihilates N E. Also phi(z) is constant diagonal because Lz=z. The lift of s in D_n always has pth power 1, so the remaining condition is exactly lambda(z)=0. The number of choices of lambda is therefore p^tau_f: for a finite abelian group of exponent dividing p^e, the number of maps into C_(p^e) is its order. None of these conditions depends on the R_n coordinate of the lift of s. There are p^n choices of this coordinate if we do not prescribe c; if n>=e(p-1)+1 and b=alpha f is prescribed, then phi(E) is in pi R_n, and we must prescribe just c(s)=alpha, leaving exactly p^(n-1) choices.

We have proved the pure cyclotomic gate fiber:

    D_(g+1), acting f, parity b:    p^((p-1)h) if f=b=0;
                                   p^(g+tau_f) if f!=0 and b in span(f);
                                   0 otherwise.

The weight fiber into D_n with only acting character f prescribed is p^((p-1)h) at f=0 and p^(n+tau_f) otherwise, for n>=e(p-1).

For compensation, define the finite wreath-type group U_j=(C_(p^j))^p semidirect C_p with action the cyclic permutation of the p coordinates. With acting character 0, the count is p^(p h_j(P)). For nonzero f, the same regular coordinate argument gives all equivariant maps E->(C_(p^j))^p, with arbitrary zeroth coordinate lambda:E->C_(p^j). There are p^h_j(K) choices. The element z is fixed, so phi(z) is a diagonal constant. The pth power of a lift of s is the diagonal sum of its p base coordinates; every specified diagonal has exactly p^((p-1)j) preimages, independently of lambda. Thus the active count is exactly p^((p-1)j+h_j(K)). This explains the two sides of (1).

A balanced gate means D_(g+1) together with m_j copies of U_j for each j, all with the same prescribed acting character. Its allowed fibers are exactly p^B, independent of the character and the prescribed allowed parity. A balanced weight block is D_n with the same compensators, all with its prescribed acting character; its count is p^B at character zero and p^(B+n-g) at any nonzero character, for n>=g.

## 3. Global chart and exact count

For d>=1 take the elementary abelian quotient Q=F_p^(d+1) with coordinates (x_0,x_1,...,x_d). For each i=1,...,d use the following independent components and enforce their stated quotient coordinates as equations of homomorphisms to F_p or F_p^2:

- One balanced primary gate with (acting,parity)=(x_0,x_i).
- For each lambda in F_p minus {0,1}, one balanced exclusion gate with (acting,parity)=(x_i-lambda x_0,x_0).
- One balanced weight block with acting coordinate x_i and length n_i=g+a 2^(i-1).

All compensators have the acting coordinate of their block. Let H_d be the subgroup of Q times these groups defined by all the equations. Every local quotient is surjective, so H_d -> Q is surjective. The Q coordinate is determined by the primary gate coordinates, hence H_d embeds in the direct product of the local groups. All local groups are metabelian, so H_d is metabelian.

For a homomorphism P -> H_d, write f for the x_0 character. By (4), each x_i character is a scalar multiple of f; if f=0 all are zero. If f is nonzero, writing x_i=alpha_i f, the exclusion gate with lambda=alpha_i would have acting character zero but parity f, which is impossible. Hence alpha_i is 0 or 1. Conversely all these binary patterns are permitted by every gate, and every allowed fiber has the positive counts just proved. In particular, for nonzero f all p-1 gate blocks in each coordinate have nonzero acting character (although the count is independent of this).

There are p-1 gates and one weight per coordinate, so the all-zero projection contributes p^(p B d). Each nonzero f contributes p^(p B d) product_(i=1..d)(1+p^(a 2^(i-1))), by summing the independent weight choices. There are p^a-1 such f. Let q=p^a. By the repeated difference of squares,

    1+(q-1) product_(i=0..d-1)(1+q^(2^i)) = q^(2^d).

Thus the total is (2). The empty product is obtained by taking H_0=C_p, with |Hom(P,C_p)|=p^a.

## 4. Exact elementary-abelian rank

The kernel A of H_d -> Q is a direct product of abelian groups: each gate's cyclotomic kernel is pi R_(g+1), each weight's is R_n, and every U_j contributes its p cyclic base coordinates. All have the expected p-ranks because g,n>=e(p-1)>=p-1. Thus A[p] is elementary abelian of dimension R=p(p-1+p M)d.

Every elementary abelian subgroup S of H_d has its projection in the same binary projective chart: (4) applies to elements of order dividing p, and the exclusion gates forbid every scalar other than 0 and 1. Every projected vector with anchor zero is zero. Therefore the restriction of the first-coordinate map to the projected subspace is injective, so that subspace has dimension at most one.

If the projection is nonzero, choose an element of S with nonzero anchor. Its action on each primary or exclusion gate kernel is the nontrivial cyclotomic action. On the p-torsion it fixes only a dimension-one space (zeta_p^t-1 is associate to pi for nonzero t). Each corresponding regular compensator fixes precisely the diagonal p-torsion, dimension one rather than p. Hence if p>=3 or M>=1, at least one dimension of A[p] is lost to the centralizer requirement on S intersect A. In that case dim S<=R, and equality is realized by A[p].

If p=2 and M=0, the upper bound is R+1=2d+1. Choose an element over anchor 1 and all bits zero, with reflection (0,1) in each primary gate and identities in the weights. This is an involution commuting with A[2], since inversion is trivial on 2-torsion; adjoining it gives exactly R+1. This proves all rank formulas.

For any rank between consecutive attained ranks add the appropriate number of direct C_p factors, increasing the rank by one and the valuation by a each time. This gives an exponential lower bound as a function of every sufficiently large rank.

## 5. Dihedral balance and abelian balance

For p=2, the group D_n is the dihedral group with rotation order 2^n. Let the source be P=D_(2^(e+1)) with presentation r^(2^e)=s^2=1, srs^-1=r^-1, e>=2. Its h=a=2. Label characters by (f(r),f(s)).

For f=(0,1), the kernel is the cyclic rotation group, E=C_(2^e), conjugation is inversion and z=0. Thus N=1+L=0, tau_f=e, and h_1(K)=1. For the other two nonzero characters, K is generated by r^2 and one reflection, and is dihedral of order 2^e (C2 x C2 at e=2), so E=C2 x C2. Choose the rotation r as s in the definition of the invariant (it has f(r)=1); its square is the first generator of K. Conjugation by r on K sends the reflection to the product with r^2 and fixes r^2. In E this means N E is generated by [r^2], and z=[r^2]. Thus tau_f=1 and h_1(K)=2. This also follows directly by checking the two generator images in a dihedral target.

Take g=e, m_1=e-1, other m_j=0. Then B=2+4(e-1)=4e-2. For the rotation-kernel character the left side of (1) is e+e+2(e-1)=4e-2; for either other character it is e+1+3(e-1)=4e-2. Therefore (3) follows from Theorem A. Every U_1=C2^2 semidirect C2 with swap action is itself dihedral of order 8: the product of a non-diagonal base involution and the swapping involution has order 4 and generates with the swap. Thus all target components really are dihedral. This is the compensation mechanism: the larger twisted kernel in the cyclic case is exactly offset by the smaller ordinary kernel rank.

For any abelian P (any prime), L=1 and N=p. The quotient E/(pE+<z>) has p-rank a-1: the maps K->C_p killing s^p are exactly restrictions of maps P->C_p, each restriction has p extensions, and the total character space has size p^a. Hence tau_f=a-1 for every f. Set all m_j=0, g=(p-1)h-(a-1), B=(p-1)h. This is legal because h>=e+a-1, so g>=e(p-1)+(p-2)(a-1)>=e(p-1). Equations (1) hold. This gives the abelian part of Theorem C, using *only* pure cyclotomic D_n groups. It is not claimed to improve A23's abelian rank efficiency; its additional value is the restricted target structure.

## 6. Quotient reductions, including quaternion and semidihedral sources

Every nonabelian subgroup of D_n is isomorphic to D_m for some 2<=m<=n. To see this, a subgroup not contained in R_n projects onto C_p; choose an element of nonzero acting coordinate, of order p. The intersection with R_n is an additive subgroup invariant under zeta_p^t, hence also zeta_p, so is an ideal of R_n. Every ideal is pi^k R_n: take an element of least pi-valuation, factor out pi^k and use that its remaining factor is a unit. Multiplication by pi^k identifies this ideal equivariantly with R_(n-k). The semidirect complement acts by zeta_p^t; replacing its generator by the appropriate power gives action zeta_p. The resulting group is D_(n-k). It is nonabelian exactly when n-k>=2. Each D_m with m>=2 has a quotient D_2 by reduction modulo pi^2. D_2 is dihedral of order 8 for p=2. For odd p it is the nonabelian exponent-p group of order p^3 with central commutator of order p, the Heisenberg group (take the action on R_2 as a nontrivial two-dimensional Jordan block).

Thus if P has no D_2 quotient, every map to every D_n has abelian image and kills [P,P]. Apply the abelian construction to P_ab, using the exponent of that quotient in the balance equation. Since the constructed H_d embeds in a product of D_n, each component map kills [P,P], so the whole map does. Conversely every map from P_ab lifts by composition. This proves Theorem C. For example, the usual modular nonabelian p-groups have center cyclic and derived subgroup equal to its unique order-p subgroup. Every nontrivial normal subgroup meets the center (by the conjugation orbit count on that subgroup) and hence contains the derived subgroup. All proper quotients are therefore abelian. They are not themselves D_2 (at odd p and order p^3 their exponent is p^2, not p; in the other indicated cases their orders exceed p^3). Hence they have no D_2 quotient.

For generalized quaternion Q_(2^(e+1)), e>=2, the unique involution is the central subgroup Z of order 2. Any nontrivial kernel contains Z; no embedding into a dihedral group is possible because every subgroup of a dihedral group is cyclic or dihedral, and a nonabelian quaternion group has only one involution. Thus every map into a dihedral group factors through Q/Z, the dihedral group with rotation order 2^(e-1). At e=2 the quotient is C2 x C2, for which the abelian pure-dihedral construction applies; at e>=3 apply Theorem B with e replaced by e-1.

For the semidihedral group of order 2^(e+1), e>=3, use presentation r^(2^e)=s^2=1, srs^-1=r^(-1+2^(e-1)). Its center is the order-2 subgroup Z=<r^(2^(e-1))>. Every nontrivial normal subgroup meets Z, and every map into a dihedral group has nontrivial kernel: the group is neither cyclic nor dihedral (among the r^i s, exactly those with i even are involutions, so it has 2^(e-1)+1 involutions, not 2^e+1). Its quotient by Z is dihedral with rotation order 2^(e-1). Again use Theorem B. In both reductions the compensators for Theorem B are dihedral, so every component map factors through Z and hence the whole map does. The exact counts and target ranks are those of the corresponding quotient.

## 7. Reproduction, scope and remaining questions

- Lean 4.36.0-rc2 b35cb10c, warningAsError=true: [BalancedChart53.lean](../sims/BalancedChart53.lean), blob 0f5db7f5ba4666718656b908b94057cc775d7fd9. 17 declarations with only propext and Quot.sound, one axiom-free. Checks the exclusion logic, pair-orbit bijection identities, literal integer dihedral multiplication identities, both dihedral balance types, abelian legal gate length, generic balance, rank-loss inequality and exact carry. The cyclotomic group theory and full homomorphism/rank bridges are the analytic proof above, not a fully Lean-formalized group theorem.
- [check_balanced_dihedral53.py](../sims/check_balanced_dihedral53.py), blob 08caebb910218a5e28cc1b1f764704906e7c889b, passes 224 literal gate fibers, 84 literal weight fibers, 28 literal permutation-module fibers, and 49 exact global carry identities (source rotation exponent 1 through 7). It directly enumerates generator images under dihedral multiplication and verifies source relations, not the twisted-quotient formula.
- [check_pure_cyclotomic53.py](../sims/check_pure_cyclotomic53.py), blob 552f5a923ac0c072737eaa2629159e541b7c990e, passes 448 literal projected gate fibers, including odd pi-lengths, p=3 and p=5, cyclic, elementary abelian, mixed-height, Heisenberg and modular source presentations; four complete modular-order-27 / elementary-abelian projected tables coincide. The pi-adic digit normalization uses Phi_p(1+pi)=0 to carry coefficients. Finite corroboration, not universal proofs.

This removes the higher-exponent obstruction for broad source classes, in particular genuinely nonuniform dihedral sources with b=0. The exact general balance condition (1) need not have a solution: for exponent-p sources tau_f=log_p|K_ab| and h_j(K)=tau_f for every j, so nonuniformity there cannot be removed by these positive regular compensators. Even at p=2 direct products of nonabelian dihedral factors can have profiles not balanced by (1). General nonuniform exponent-p sources and arbitrary b=0 sources remain open. The standard cyclotomic and permutation modules are not claimed novel; the new assertion is the root gate/exclusion chart, exact twisted-profile balance and compensator construction, and its consequences. Independent mathematical reviews and external priority assessment are requested. No change to Wang's original-question status.
